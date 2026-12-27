// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:async';
import 'dart:io';

import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new/return_code.dart';
import 'package:path_provider/path_provider.dart';

import 'video_source.dart';

/// Macht Videos ladbar, in deren Dateikopf keine Dauer steht.
///
/// Das betrifft vor allem WebM aus der `MediaRecorder`-Funktion von Browsern,
/// Mitschnitte von Livestreams und abgebrochene Aufnahmen: Die Dauer steht am
/// Dateianfang, ist aber erst am Ende bekannt und wurde nie nachgetragen. Bild
/// und Ton sind in Ordnung.
///
/// Die Datei wird dafür ohne Umwandlung neu verpackt. Nur die Dauer aus dem
/// letzten Zeitstempel zu lesen, wäre ohne Kopie gegangen, aber solchen
/// Dateien fehlen auch die Sprungmarken (Cues): ExoPlayer kann dann nicht
/// spulen, und Trimmen ginge nur blind.
class VideoDurationRepair {
  const VideoDurationRepair._();

  /// Matroska als Ziel, weil es fast jeden Codec aufnimmt, auch H.264 in
  /// WebM, wie Chrome es schreibt. Drehung und HDR-Angaben bleiben erhalten
  /// (gegen FFmpeg 8 geprüft). Untertitel- und Datenspuren fallen weg, sie
  /// könnten das Verpacken scheitern lassen.
  ///
  /// [inputArg] kommt fertig angeführt aus [VideoSource.ffmpegArgument].
  static String command({
    required String inputArg,
    required String outputPath,
  }) =>
      '-y -i $inputArg -map 0:v:0 -map 0:a? -c copy -f matroska "$outputPath"';

  /// Pfad der neu verpackten Kopie oder null, wenn es nicht ging (Datei
  /// beschädigt, Speicher voll). Die Kopie liegt in einem eigenen Ordner im
  /// Cache, den der App-Start wie die Kopien der Videoauswahl abräumt.
  static Future<String?> remux(String source) async {
    Directory? dir;
    try {
      final cacheRoot = await getTemporaryDirectory();
      dir = await cacheRoot.createTemp('remux_');
      final outputPath = '${dir.path}/video.mkv';
      final returnCode = await _run(
        command(
          inputArg: await VideoSource.ffmpegArgument(source),
          outputPath: outputPath,
        ),
      );
      if (ReturnCode.isSuccess(returnCode)) return outputPath;
    } catch (_) {}
    await _delete(dir);
    return null;
  }

  /// Wie die Konvertierungen über executeAsync, hier mit Warten aufs Ende.
  static Future<ReturnCode?> _run(String command) async {
    final done = Completer<ReturnCode?>();
    await FFmpegKit.executeAsync(
      command,
      (session) async => done.complete(await session.getReturnCode()),
    );
    return done.future;
  }

  /// Löscht eine Kopie aus dem Cache samt ihrem eigenen Ordner, aus [remux]
  /// wie aus `GalleryService.copyVideoToCache`.
  static Future<void> discard(String copyPath) =>
      _delete(File(copyPath).parent);

  static Future<void> _delete(Directory? dir) async {
    try {
      await dir?.delete(recursive: true);
    } catch (_) {}
  }
}
