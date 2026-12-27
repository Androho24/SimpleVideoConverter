package com.androho.simplevideoconverter

import android.app.Activity
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.provider.DocumentsContract
import android.provider.MediaStore
import android.provider.OpenableColumns
import android.system.ErrnoException
import android.system.Os
import android.system.OsConstants
import android.util.Log
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.IOException
import java.util.UUID

/**
 * Videoauswahl über die Dateiauswahl des Systems (SAF) und „Original löschen“.
 *
 * Bewusst nicht der Photo Picker (über image_picker): Der liefert als Namen nur
 * eine Nummer („45677.mp4“), und seine URI lehnt `createTrashRequest` ab
 * („All requested items must be referenced by specific ID“). SAF liefert den
 * echten Namen, und `MediaStore.getMediaUri` macht aus dem Dokument einen
 * MediaStore-Eintrag, den der Papierkorb-Dialog annimmt. Gerätetest
 * 2026-09-27, Pixel 10. Keiner der Wege braucht Medien-Leserechte: Die Auswahl
 * selbst gibt Zugriff auf genau diese eine Datei.
 *
 * Videos auf dem Gerät werden nicht kopiert, sondern direkt gelesen (Vorschau
 * per `content://`, FFmpeg per `saf:`): Das Kopieren war bei großen Videos
 * die ganze Ladezeit und belegte den Speicher doppelt. Nur Cloud- und andere
 * Anbieter, deren Datenstrom keine echte Datei ist, laufen weiter über die
 * Kopie im Cache.
 */
class OriginalVideoPicker(private val activity: Activity) {

    companion object {
        private const val TAG = "OriginalVideoPicker"
        private const val REQUEST_PICK = 7301
        private const val REQUEST_TRASH = 7302
        private const val REQUEST_FOLDER = 7303

        // Obergrenze der Batch-Auswahl. Jedes direkt gelesene Video belegt
        // eine dauerhafte URI-Berechtigung, Android erlaubt 128 (ab Android 11
        // 512) pro App. Darüber scheitert takePersistableUriPermission, und
        // jedes weitere Video liefe still über eine Kopie im Cache.
        const val MAX_VIDEOS = 100

        // Bis Android 10 blendet der System-Dialog den internen Speicher aus
        // (nur „Downloads“ und Medien-Wurzeln), bis man ihn im ⋮-Menü
        // einschaltet. Das Extra zeigt ihn gleich. Nicht öffentlich
        // (DocumentsContract.EXTRA_SHOW_ADVANCED ist @hide), aber seit Android 5
        // verbreitet; Geräte, die es nicht kennen, ignorieren es.
        const val EXTRA_SHOW_ADVANCED = "android.content.extra.SHOW_ADVANCED"

        // Der Standardpuffer von copyTo (8 KB) bedeutet bei Dateien aus dem
        // MediaStore einen FUSE-Aufruf pro 8 KB — bei einem 1-GB-Video über
        // 130.000 Stück. 1 MB bündelt das.
        private const val COPY_BUFFER_BYTES = 1024 * 1024

        // Anbieter, deren Dokumente echte Dateien auf dem Gerät sind. Bei
        // allen anderen (Drive, OneDrive, …) kann der Datenstrom eine Pipe
        // sein, in der FFmpeg nicht springen kann, oder bei jedem Öffnen einen
        // Download auslösen, der offline scheitert.
        private val LOCAL_AUTHORITIES = setOf(
            "com.android.providers.media.documents",
            "com.android.externalstorage.documents",
            "com.android.providers.downloads.documents",
            MediaStore.AUTHORITY,
        )
    }

    private var pendingResult: MethodChannel.Result? = null

    /**
     * Kopierfortschritt 0.0–1.0, auf dem Main-Thread, höchstens einmal pro
     * Prozentpunkt. Bleibt stumm, wenn der Anbieter keine Dateigröße nennt.
     * Bei mehreren Videos der Fortschritt über alle, siehe [progressOffset].
     */
    var onCopyProgress: ((Double) -> Unit)? = null

    // Rechnet den Kopierfortschritt eines Videos auf die ganze Auswahl um:
    // Video i von n meldet (i + Anteil) / n. Nur vom Hintergrund-Thread der
    // Auswahl benutzt, eine Auswahl läuft immer allein (claim).
    @Volatile private var progressOffset = 0.0
    @Volatile private var progressScale = 1.0

    /**
     * Öffnet die Dateiauswahl, lange drücken wählt mehrere Videos. Ergebnis:
     * null bei Abbruch, sonst `videos` (je `source` — die `content://`-URI bei
     * Dateien auf dem Gerät, sonst der Pfad der Kopie im Cache mit echtem
     * Namen —, `displayName` und `trashUri`, die MediaStore-URI des Originals,
     * nur ab Android 11 und nur für Dateien aus dem MediaStore), `failed`
     * (nicht lesbare Videos) und `truncated` (über [MAX_VIDEOS] gewählt).
     */
    fun pickVideos(result: MethodChannel.Result) {
        if (!claim(result)) return
        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "video/*"
            putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true)
            putExtra(EXTRA_SHOW_ADVANCED, true)
        }
        try {
            activity.startActivityForResult(intent, REQUEST_PICK)
        } catch (e: Exception) {
            // Geräte ohne Dateiauswahl (manche TV-Boxen, abgespeckte Builds):
            // Ohne das Zurücksetzen bliebe pendingResult belegt, und jeder
            // weitere Versuch endete mit „busy“.
            Log.w(TAG, "Dateiauswahl nicht verfügbar", e)
            pendingResult = null
            result.error("no_picker", e.message, null)
        }
    }

    /**
     * Legt die Originale über den System-Dialog in den Papierkorb, mehrere
     * mit einer einzigen Rückfrage. Ergebnis: bestätigt ja/nein.
     */
    fun trashOriginals(uris: List<String>?, result: MethodChannel.Result) {
        if (uris.isNullOrEmpty() || Build.VERSION.SDK_INT < Build.VERSION_CODES.R) {
            result.success(false)
            return
        }
        if (!claim(result)) return
        try {
            val request = MediaStore.createTrashRequest(
                activity.contentResolver, uris.map { Uri.parse(it) }, true
            )
            activity.startIntentSenderForResult(request.intentSender, REQUEST_TRASH, null, 0, 0, 0)
        } catch (e: Exception) {
            Log.w(TAG, "createTrashRequest abgelehnt", e)
            pendingResult = null
            result.error("trash_failed", e.message, null)
        }
    }

    /**
     * Gibt alle dauerhaften Berechtigungen frei außer denen für [keep] (die
     * URIs der gerade geladenen Videos und ein laufender Zielordner, leer für
     * alle). Android begrenzt sie auf 128 bzw. ab Android 11 512 pro App.
     */
    fun releaseAccess(keep: Collection<String>) {
        val resolver = activity.contentResolver
        for (permission in resolver.persistedUriPermissions) {
            if (permission.uri.toString() in keep) continue
            releasePermission(permission.uri, permission.isWritePermission)
        }
    }

    /** Gibt den Zielordner aus [pickOutputFolder] wieder frei. */
    fun releaseFolderAccess(uri: String?) {
        if (uri == null) return
        releasePermission(Uri.parse(uri), true)
    }

    private fun releasePermission(uri: Uri, write: Boolean) {
        val flags = Intent.FLAG_GRANT_READ_URI_PERMISSION or
            (if (write) Intent.FLAG_GRANT_WRITE_URI_PERMISSION else 0)
        try {
            activity.contentResolver.releasePersistableUriPermission(uri, flags)
        } catch (e: Exception) {
            Log.w(TAG, "Freigabe abgelehnt: $uri", e)
        }
    }

    /**
     * Lässt einen Ordner wählen, in den eine Batch-Konvertierung ihre
     * Audiodateien legt — statt eines Speichern-Dialogs pro Datei. Ergebnis:
     * die Baum-URI oder null bei Abbruch. Braucht keine Speicherberechtigung,
     * auch nicht unter Android 10. Die Berechtigung wird dauerhaft gemacht,
     * weil die Konvertierung die Activity überleben kann; freigegeben über
     * [releaseFolderAccess], spätestens beim nächsten Start über [releaseAccess].
     */
    fun pickOutputFolder(result: MethodChannel.Result) {
        if (!claim(result)) return
        try {
            val intent = Intent(Intent.ACTION_OPEN_DOCUMENT_TREE)
                .putExtra(EXTRA_SHOW_ADVANCED, true)
            activity.startActivityForResult(intent, REQUEST_FOLDER)
        } catch (e: Exception) {
            Log.w(TAG, "Ordnerauswahl nicht verfügbar", e)
            pendingResult = null
            result.error("no_picker", e.message, null)
        }
    }

    /**
     * Kopiert [path] als [displayName] in den Ordner [folder] aus
     * [pickOutputFolder]. Einen vorhandenen Namen benennt der Anbieter selbst
     * um („Name (1).mp3“). Ergebnis: true oder ein Fehler.
     */
    fun saveToFolder(
        folder: String?,
        path: String?,
        displayName: String?,
        mimeType: String?,
        result: MethodChannel.Result,
    ) {
        if (folder == null || path == null || displayName == null) {
            result.error("invalid_args", "folder, path und displayName erforderlich", null)
            return
        }
        Thread {
            val error = try {
                val tree = Uri.parse(folder)
                val parent = DocumentsContract.buildDocumentUriUsingTree(
                    tree, DocumentsContract.getTreeDocumentId(tree)
                )
                val target = DocumentsContract.createDocument(
                    activity.contentResolver, parent, mimeType ?: "audio/*", displayName
                ) ?: throw IllegalStateException("createDocument lieferte null")
                activity.contentResolver.openOutputStream(target).use { output ->
                    requireNotNull(output) { "Kein Datenstrom für $target" }
                    File(path).inputStream().use { it.copyTo(output, COPY_BUFFER_BYTES) }
                }
                null
            } catch (e: Exception) {
                Log.w(TAG, "Speichern im Ordner fehlgeschlagen", e)
                e
            }
            activity.runOnUiThread {
                if (error == null) {
                    result.success(true)
                } else {
                    result.error("save_failed", error.message, null)
                }
            }
        }.start()
    }

    /** @return true, wenn der Request hierher gehörte. */
    fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != REQUEST_PICK && requestCode != REQUEST_TRASH &&
            requestCode != REQUEST_FOLDER
        ) {
            return false
        }
        val result = pendingResult ?: return true
        pendingResult = null
        if (requestCode == REQUEST_TRASH) {
            result.success(resultCode == Activity.RESULT_OK)
            return true
        }
        if (requestCode == REQUEST_FOLDER) {
            result.success(if (resultCode == Activity.RESULT_OK) takeFolder(data?.data) else null)
            return true
        }
        val picked = pickedUris(data)
        if (resultCode != Activity.RESULT_OK || picked.isEmpty()) {
            result.success(null)
            return true
        }
        resolveAllInBackground(picked, result)
        return true
    }

    private fun takeFolder(uri: Uri?): String? {
        if (uri == null) return null
        return try {
            activity.contentResolver.takePersistableUriPermission(
                uri,
                Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION
            )
            uri.toString()
        } catch (e: SecurityException) {
            Log.w(TAG, "Keine dauerhafte Berechtigung für Ordner $uri", e)
            null
        }
    }

    /** Mehrfachauswahl kommt als ClipData, eine einzelne Datei als data. */
    private fun pickedUris(data: Intent?): List<Uri> {
        if (data == null) return emptyList()
        val clip = data.clipData
        if (clip != null && clip.itemCount > 0) {
            return (0 until clip.itemCount).mapNotNull { clip.getItemAt(it).uri }.distinct()
        }
        return listOfNotNull(data.data)
    }

    /**
     * Wie [resolveInBackground] für die ganze Auswahl. Ein nicht lesbares
     * Video fällt heraus, statt die Auswahl scheitern zu lassen; erst wenn
     * keines lesbar ist, kommt ein Fehler.
     */
    private fun resolveAllInBackground(uris: List<Uri>, result: MethodChannel.Result) {
        val accepted = uris.take(MAX_VIDEOS)
        Thread {
            val videos = mutableListOf<Map<String, Any?>>()
            var failed = 0
            var firstError: Exception? = null
            for ((index, uri) in accepted.withIndex()) {
                progressOffset = index.toDouble() / accepted.size
                progressScale = 1.0 / accepted.size
                try {
                    videos.add(resolvePicked(uri))
                } catch (e: Exception) {
                    Log.w(TAG, "Video nicht lesbar: $uri", e)
                    if (firstError == null) firstError = e
                    failed++
                }
                if (accepted.size > 1) reportProgress((index + 1.0) / accepted.size, scaled = false)
            }
            progressOffset = 0.0
            progressScale = 1.0
            activity.runOnUiThread {
                if (videos.isEmpty()) {
                    result.error(errorCode(firstError), firstError.toString(), null)
                } else {
                    result.success(
                        mapOf(
                            "videos" to videos,
                            "failed" to failed,
                            "truncated" to (uris.size > accepted.size),
                        )
                    )
                }
            }
        }.start()
    }

    /**
     * Macht aus [uri] das Ergebnis wie bei [pickVideo]. Geteilte Videos landen
     * meist in der Kopie, weil sich ihre Berechtigung nicht dauerhaft machen
     * lässt (siehe [canReadDirectly]).
     *
     * Große Videos zu kopieren dauert, und auch das Öffnen zur Prüfung geht
     * über den Anbieter — nicht auf dem Main-Thread.
     */
    fun resolveInBackground(uri: Uri, result: MethodChannel.Result) {
        replyInBackground(result) { resolvePicked(uri) }
    }

    /**
     * Kopiert ein Video, das eigentlich direkt gelesen wird, doch in den Cache:
     * Rückfall, wenn FFprobe über `saf:` nichts damit anfangen kann
     * (video_loader.dart). Ergebnis: Pfad der Kopie.
     */
    fun copyInBackground(uri: String?, result: MethodChannel.Result) {
        if (uri == null) {
            result.error("invalid_args", "uri erforderlich", null)
            return
        }
        replyInBackground(result) {
            val source = Uri.parse(uri)
            val (displayName, totalBytes) = queryNameAndSize(source)
            copyToCache(source, displayName, totalBytes)
        }
    }

    private fun replyInBackground(result: MethodChannel.Result, work: () -> Any) {
        Thread {
            var error: Exception? = null
            val reply = try {
                work()
            } catch (e: Exception) {
                Log.w(TAG, "Video nicht lesbar", e)
                error = e
                null
            }
            activity.runOnUiThread {
                if (reply == null) {
                    result.error(errorCode(error), error.toString(), null)
                } else {
                    result.success(reply)
                }
            }
        }.start()
    }

    /**
     * Für die Meldung auf der Dart-Seite (VideoLoadException): Ein voller
     * Speicher ist kein Lesefehler.
     */
    private fun errorCode(error: Throwable?): String {
        val noSpace = generateSequence(error) { it.cause }.any {
            it is NoSpaceException || (it is ErrnoException && it.errno == OsConstants.ENOSPC)
        }
        return if (noSpace) "no_space" else "copy_failed"
    }

    private class NoSpaceException(message: String) : IOException(message)

    /**
     * Gerät, SD-Karten und USB-Sticks für das Fehlerdetail. Das
     * Dateisystem steht dabei, weil Hersteller für exFAT und NTFS eigene
     * Treiber mitbringen und Android 9 Dateien von der Karte direkt darüber
     * öffnet, nicht über /storage. Ohne Karten-ID, die geht niemanden etwas an.
     */
    fun describeDevice(): String {
        val volumes = try {
            File("/proc/self/mounts").readLines()
                .map { it.split(' ') }
                .filter { it.size > 2 && it[1].startsWith("/mnt/media_rw/") }
                .map { "${volumeKind(it[0])}: ${it[2]}" }
                .distinct()
        } catch (e: Exception) {
            emptyList()
        }
        return "${Build.MANUFACTURER} ${Build.MODEL}, " +
            "Android ${Build.VERSION.RELEASE} (API ${Build.VERSION.SDK_INT})\n" +
            volumes.joinToString().ifEmpty { "SD/USB: none or hidden" }
    }

    /**
     * SD oder USB nach derselben Regel wie Androids vold: MMC ist eine
     * SD-Karte (im Emulator virtio), alles andere USB. Die Quelle heißt dort
     * `/dev/block/vold/public:<Major>,<Minor>`; bei anderem Aufbau (eigener
     * Treiber des Herstellers) bleibt die Art offen.
     */
    private fun volumeKind(source: String): String {
        val major = source.substringAfterLast(':', "").substringBefore(',').toIntOrNull()
        return when (major) {
            null -> "SD/USB"
            179, in 240..254 -> "SD"
            else -> "USB"
        }
    }

    private fun claim(result: MethodChannel.Result): Boolean {
        if (pendingResult != null) {
            result.error("busy", "Eine Auswahl läuft bereits", null)
            return false
        }
        pendingResult = result
        return true
    }

    private fun resolvePicked(uri: Uri): Map<String, Any?> {
        val (displayName, totalBytes) = queryNameAndSize(uri)
        val source = if (canReadDirectly(uri)) {
            uri.toString()
        } else {
            copyToCache(uri, displayName, totalBytes)
        }
        return mapOf(
            "source" to source,
            "displayName" to displayName,
            "trashUri" to mediaStoreUri(uri)?.toString(),
        )
    }

    /**
     * Direkt lesbar, wenn das Dokument von einem lokalen Anbieter stammt, als
     * echte Datei geöffnet wird (FFmpeg muss darin springen können, etwa zum
     * moov-Atom am Dateiende) und die Leseberechtigung dauerhaft wird.
     *
     * Dauerhaft, weil die normale Berechtigung aus der Auswahl an der Activity
     * hängt, die Flutter-Engine aber länger lebt: Nach Zurück und erneutem
     * Öffnen wäre das Video noch geladen, aber nicht mehr lesbar. Freigegeben
     * wird über [releaseAccess].
     */
    private fun canReadDirectly(uri: Uri): Boolean {
        if (uri.authority !in LOCAL_AUTHORITIES) return false
        val isRegularFile = try {
            activity.contentResolver.openFileDescriptor(uri, "r")?.use {
                OsConstants.S_ISREG(Os.fstat(it.fileDescriptor).st_mode)
            } ?: false
        } catch (e: Exception) {
            Log.i(TAG, "Nicht direkt lesbar: $uri: $e")
            false
        }
        if (!isRegularFile) return false
        return try {
            activity.contentResolver.takePersistableUriPermission(
                uri, Intent.FLAG_GRANT_READ_URI_PERMISSION
            )
            true
        } catch (e: SecurityException) {
            Log.i(TAG, "Keine dauerhafte Berechtigung für $uri: $e")
            false
        }
    }

    /**
     * Kopiert wie image_picker nach `cache/<UUID>/<Name>`. Den UUID-Ordner räumt
     * der App-Start wieder ab (`_cleanAppCache` in converter_screen.dart).
     * @return Pfad der Kopie.
     */
    private fun copyToCache(uri: Uri, displayName: String?, totalBytes: Long?): String {
        // Nur was als Dateiname im Cache nicht geht; die Bereinigung für den
        // Ausgabenamen macht OutputFileName auf der Dart-Seite.
        val safeName = displayName
            ?.replace(Regex("[\\u0000-\\u001f/]"), "_")
            ?.trim()
            ?.takeIf { it.isNotEmpty() && it != "." && it != ".." }
            ?: "video.mp4"
        // Vorher prüfen statt minutenlang zu kopieren und dann zu scheitern.
        val free = activity.cacheDir.usableSpace
        if (totalBytes != null && totalBytes > free) {
            throw NoSpaceException("ENOSPC: $totalBytes bytes needed, $free free")
        }
        val dir = File(activity.cacheDir, UUID.randomUUID().toString()).apply { mkdirs() }
        try {
            copyInto(File(dir, safeName), uri, totalBytes)
        } catch (e: Exception) {
            // Sonst belegt die halbe Kopie den Speicher bis zum nächsten Start.
            dir.deleteRecursively()
            throw e
        }
        return File(dir, safeName).path
    }

    private fun copyInto(target: File, uri: Uri, totalBytes: Long?) {
        activity.contentResolver.openInputStream(uri).use { input ->
            requireNotNull(input) { "Kein Datenstrom für $uri" }
            target.outputStream().use { output ->
                val buffer = ByteArray(COPY_BUFFER_BYTES)
                var copied = 0L
                var lastPercent = -1
                while (true) {
                    val read = input.read(buffer)
                    if (read < 0) break
                    output.write(buffer, 0, read)
                    copied += read
                    if (totalBytes != null && totalBytes > 0) {
                        val percent = (copied * 100 / totalBytes).toInt().coerceAtMost(100)
                        if (percent != lastPercent) {
                            lastPercent = percent
                            reportProgress(percent / 100.0)
                        }
                    }
                }
            }
        }
    }

    private fun reportProgress(fraction: Double, scaled: Boolean = true) {
        val callback = onCopyProgress ?: return
        val overall = if (scaled) progressOffset + fraction * progressScale else fraction
        activity.runOnUiThread { callback(overall) }
    }

    /** Name und Größe in Bytes; beides null, wenn der Anbieter sie nicht kennt. */
    private fun queryNameAndSize(uri: Uri): Pair<String?, Long?> = try {
        activity.contentResolver
            .query(
                uri,
                arrayOf(OpenableColumns.DISPLAY_NAME, OpenableColumns.SIZE),
                null, null, null
            )
            ?.use {
                if (!it.moveToFirst()) return@use null to null
                val name = if (it.isNull(0)) null else it.getString(0)
                val size = if (it.isNull(1)) null else it.getLong(1)
                name to size
            }
            ?: (null to null)
    } catch (e: Exception) {
        null to null
    }

    /** Null, wenn das Dokument nicht aus dem MediaStore stammt (z. B. Cloud-Anbieter). */
    private fun mediaStoreUri(documentUri: Uri): Uri? {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.R) return null
        return try {
            MediaStore.getMediaUri(activity, documentUri)
        } catch (e: Exception) {
            Log.i(TAG, "Kein MediaStore-Eintrag für $documentUri: $e")
            null
        }
    }
}
