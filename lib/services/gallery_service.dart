// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:io';

import 'package:flutter/services.dart';
import 'package:gal/gal.dart';

/// Bridge zur nativen Galerie-Integration auf Android.
///
/// `viewSavedVideo` queryt MediaStore nach dem zuletzt gespeicherten Video
/// und öffnet es per ACTION_VIEW. Im Vergleich zu `Gal.open()` (das nur die
/// Standard-Galerie-App startet, oft auf dem "Photos"-Tab) zeigt das die
/// Datei direkt mit Album-Context — unabhängig vom OEM-Galerie-UI.
class GalleryService {
  static const _channel = MethodChannel(
    'com.androho.simplevideoconverter/gallery',
  );

  static void Function(double fraction)? _onCopyProgress;
  static void Function()? _onSharedVideoAvailable;

  /// Öffnet das gespeicherte Video mit dem angegebenen Dateinamen
  /// (DISPLAY_NAME aus MediaStore).
  ///
  /// Liefert `true`, wenn die Galerie/ein Player gestartet wurde,
  /// sonst `false` (z. B. Eintrag nicht in MediaStore, kein Handler).
  /// Aufrufer kann bei `false` auf `Gal.open()` als Fallback ausweichen.
  static Future<bool> viewSavedVideo(String displayName) async {
    try {
      final ok = await _channel.invokeMethod<bool>('viewSavedVideo', {
        'displayName': displayName,
      });
      return ok ?? false;
    } catch (_) {
      return false;
    }
  }

  /// Speichert ein Video nach `Movies/Video Converter` (ab Android 10, siehe
  /// VideoGallerySaver.kt). Gal kann das nicht: Mit Album legt es Videos
  /// unter `Pictures/` ab. Unter Android 10 und auf iOS bleibt es deshalb bei
  /// Gal, weil das Speichern dort eine Berechtigung braucht, die Gal abfragt.
  /// Wirft bei einem Fehler.
  static Future<void> saveVideo(String path) async {
    if (Platform.isAndroid) {
      final saved = await _channel.invokeMethod<bool>('saveVideo', {
        'path': path,
      });
      if (saved ?? false) return;
    }
    // Muss zu GALLERY_ALBUM in MainActivity.kt passen.
    await Gal.putVideo(path, album: 'Video Converter');
  }

  /// Öffnet die Dateiauswahl des Systems (SAF). Videos auf dem Gerät kommen
  /// als `content://`-URI zurück und werden direkt gelesen, andere (Cloud)
  /// werden in den Cache kopiert. Null bei Abbruch, wirft bei einem
  /// Lesefehler.
  ///
  /// Android statt image_picker, weil dessen Photo Picker nur eine Nummer als
  /// Namen liefert und keinen Verweis, der sich in den Papierkorb legen lässt
  /// (siehe OriginalVideoPicker.kt).
  ///
  /// [onCopyProgress] erhält den Kopierfortschritt 0.0–1.0. Der erste Aufruf
  /// heißt auch: Die Auswahl ist zu, das Kopieren läuft. Ohne bekannte
  /// Dateigröße oder beim Direktlesen kommt keiner.
  ///
  /// Lange drücken wählt mehrere Videos (Batch). [onCopyProgress] meldet dann
  /// den Fortschritt über alle. Nicht lesbare Videos fallen heraus und
  /// zählen in [PickedVideos.failedCount]; erst wenn keines lesbar ist, wirft
  /// die Auswahl.
  static Future<PickedVideos?> pickVideos({
    void Function(double fraction)? onCopyProgress,
  }) async {
    _onCopyProgress = onCopyProgress;
    _ensureHandler();
    final Map<String, Object?>? result;
    try {
      result = await _channel.invokeMapMethod<String, Object?>('pickVideos');
    } finally {
      _onCopyProgress = null;
    }
    if (result == null) return null;
    final videos = (result['videos'] as List<Object?>? ?? const [])
        .map((v) => PickedVideo._fromMap((v! as Map).cast<String, Object?>()))
        .toList();
    if (videos.isEmpty) return null;
    return PickedVideos(
      videos: videos,
      failedCount: (result['failed'] as int?) ?? 0,
      truncated: (result['truncated'] as bool?) ?? false,
    );
  }

  /// [onAvailable] läuft, sobald ein Video über „Teilen“ eintrifft, während
  /// die App schon läuft. Beim Kaltstart kommt kein Hinweis, dort fragt der
  /// Aufrufer selbst mit [hasSharedVideo] nach. Null beendet das Zuhören.
  static void listenForSharedVideos(void Function()? onAvailable) {
    _onSharedVideoAvailable = onAvailable;
    _ensureHandler();
  }

  static Future<bool> hasSharedVideo() async {
    try {
      return await _channel.invokeMethod<bool>('hasSharedVideo') ?? false;
    } catch (_) {
      return false;
    }
  }

  /// Holt das geteilte Video ab und kopiert es bei Bedarf. Null, wenn keines
  /// wartet, wirft bei einem Lesefehler. Siehe [pickVideos].
  static Future<PickedVideo?> takeSharedVideo({
    void Function(double fraction)? onCopyProgress,
  }) => _resolveVideo('takeSharedVideo', onCopyProgress);

  static Future<void> discardSharedVideo() async {
    try {
      await _channel.invokeMethod<void>('discardSharedVideo');
    } catch (_) {}
  }

  static Future<PickedVideo?> _resolveVideo(
    String method,
    void Function(double fraction)? onCopyProgress,
  ) async {
    _onCopyProgress = onCopyProgress;
    _ensureHandler();
    final Map<String, Object?>? result;
    try {
      result = await _channel.invokeMapMethod<String, Object?>(method);
    } finally {
      _onCopyProgress = null;
    }
    if (result == null) return null;
    return PickedVideo._fromMap(result);
  }

  /// Kopiert ein direkt gelesenes Video doch in den Cache und liefert den Pfad
  /// (Rückfall von VideoLoader). Der Name bleibt erhalten, die Kopie liegt in
  /// einem eigenen Ordner. Wirft mit `no_space`, wenn der Platz nicht reicht,
  /// sonst mit `copy_failed`.
  static Future<String> copyVideoToCache(
    String source, {
    void Function(double fraction)? onCopyProgress,
  }) async {
    _onCopyProgress = onCopyProgress;
    _ensureHandler();
    try {
      final path = await _channel.invokeMethod<String>('copyVideoToCache', {
        'uri': source,
      });
      return path!;
    } finally {
      _onCopyProgress = null;
    }
  }

  /// Gerät, Android-Version und Dateisystem angeschlossener SD-Karten und
  /// USB-Sticks für das Fehlerdetail. Null, wenn die Plattform nichts liefert.
  static Future<String?> describeDevice() async {
    try {
      return await _channel.invokeMethod<String>('describeDevice');
    } catch (_) {
      return null;
    }
  }

  /// Einmal gesetzt und nicht wieder entfernt: Der Hinweis auf geteilte Videos
  /// muss auch zwischen zwei Auswahlvorgängen ankommen.
  static void _ensureHandler() {
    _channel.setMethodCallHandler((call) async {
      switch (call.method) {
        case 'pickProgress':
          _onCopyProgress?.call((call.arguments as num).toDouble());
        case 'sharedVideoAvailable':
          _onSharedVideoAvailable?.call();
      }
    });
  }

  /// Gibt die dauerhaften Berechtigungen direkt gelesener Videos (und eines
  /// liegengebliebenen Batch-Zielordners) frei, außer denen für [keep] (die
  /// Quellen der geladenen Videos). Fehler sind unkritisch: Übrige
  /// Berechtigungen räumt der nächste Aufruf ab.
  static Future<void> releaseVideoAccess({
    Iterable<String> keep = const [],
  }) async {
    try {
      await _channel.invokeMethod<void>('releaseVideoAccess', {
        'keep': keep.toList(),
      });
    } catch (_) {}
  }

  /// Legt das Original über den Papierkorb-Dialog von Android ab (ab
  /// Android 11, 30 Tage wiederherstellbar). True, wenn der Nutzer bestätigt
  /// hat; wirft, wenn Android den Verweis ablehnt.
  static Future<bool> trashOriginal(String trashUri) =>
      trashOriginals([trashUri]);

  /// Wie [trashOriginal] für mehrere Originale mit einer einzigen Rückfrage.
  static Future<bool> trashOriginals(List<String> trashUris) async {
    final ok = await _channel.invokeMethod<bool>('trashOriginals', {
      'uris': trashUris,
    });
    return ok ?? false;
  }

  /// Ordnerauswahl des Systems für die Audiodateien einer Batch-Konvertierung
  /// (ein Speichern-Dialog pro Datei wäre bei zwölf Dateien unzumutbar).
  /// Liefert die Baum-URI, null bei Abbruch. Danach mit
  /// [releaseFolderAccess] wieder freigeben.
  static Future<String?> pickOutputFolder() =>
      _channel.invokeMethod<String>('pickOutputFolder');

  /// Kopiert die Datei [path] als [displayName] in [folder]. Wirft bei einem
  /// Fehler.
  static Future<void> saveToFolder({
    required String folder,
    required String path,
    required String displayName,
    required String mimeType,
  }) => _channel.invokeMethod<bool>('saveToFolder', {
    'folder': folder,
    'path': path,
    'displayName': displayName,
    'mimeType': mimeType,
  });

  static Future<void> releaseFolderAccess(String folder) async {
    try {
      await _channel.invokeMethod<void>('releaseFolderAccess', {
        'folder': folder,
      });
    } catch (_) {}
  }
}

class PickedVideo {
  /// `content://`-URI des Originals oder Pfad der Kopie im Cache (benannt wie
  /// das Original). Für FFmpeg über `VideoSource.ffmpegPath` auflösen.
  final String source;

  /// Dateiname des Originals, null wenn der Anbieter keinen nennt.
  final String? displayName;

  /// MediaStore-Verweis auf das Original für „Original löschen“. Null unter
  /// Android 11 oder wenn die Datei nicht aus dem MediaStore stammt.
  final String? trashUri;

  const PickedVideo({required this.source, this.displayName, this.trashUri});

  factory PickedVideo._fromMap(Map<String, Object?> map) => PickedVideo(
    source: map['source']! as String,
    displayName: map['displayName'] as String?,
    trashUri: map['trashUri'] as String?,
  );
}

/// Ergebnis von [GalleryService.pickVideos], mindestens ein Video.
class PickedVideos {
  final List<PickedVideo> videos;

  /// Gewählte Videos, die sich nicht lesen ließen.
  final int failedCount;

  /// Mehr als die Obergrenze gewählt (OriginalVideoPicker.MAX_VIDEOS), der
  /// Rest wurde ignoriert.
  final bool truncated;

  const PickedVideos({
    required this.videos,
    this.failedCount = 0,
    this.truncated = false,
  });
}
