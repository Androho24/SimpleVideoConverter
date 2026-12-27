// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:math';

import 'package:ffmpeg_kit_flutter_new/ffprobe_kit.dart';

import 'video_source.dart';

/// Sucht den Keyframe, an dem ein kopiertes Video beginnen muss.
///
/// Ohne Neukodierung lässt sich ein Video nur an einem Keyframe schneiden.
/// Überlässt man das FFmpeg, beginnt das Bild früher als Ton und Untertitel,
/// und MKV zeigt den Vorlauf auch noch an (gemessen: 2 s bei Keyframes alle
/// 5 s). Deshalb rückt die App den Startpunkt selbst zurück und schneidet
/// alle Spuren dort.
class KeyframeFinder {
  const KeyframeFinder._();

  /// Beim zweiten Versuch so weit vor dem Start suchen. Kameras und
  /// Streaming-Dienste setzen Keyframes alle 1–10 s.
  static const _windowSeconds = 20.0;

  /// Zeit des letzten Keyframes bei oder vor [startSec], gezählt ab Beginn des
  /// Videos. Null, wenn er sich nicht finden lässt; dann schneidet FFmpeg.
  /// [sourceStartSec] ist der erste Zeitstempel der Datei: FFprobe rechnet
  /// ihn mit, FFmpegs `-ss` nicht (MPEG-TS beginnt oft bei 1,4 s).
  static Future<double?> before(
    String source,
    double startSec, {
    double sourceStartSec = 0,
  }) async {
    final limit = startSec + sourceStartSec;
    // MP4, MKV und WebM springen über ihren Index direkt zum Keyframe, das
    // erste Paket genügt. MPEG-TS landet irgendwo, dort hilft nur das Lesen
    // des Abschnitts davor.
    for (final interval in [
      '$limit%+#1',
      '${max(0.0, limit - _windowSeconds)}%$limit',
    ]) {
      final found = lastKeyframe(
        await _packets(source, interval),
        limitSec: limit,
      );
      if (found != null) return max(0.0, found - sourceStartSec);
    }
    return null;
  }

  static Future<String> _packets(String source, String interval) async {
    try {
      final session = await FFprobeKit.execute(
        '-v error -select_streams V:0 -read_intervals $interval '
        '-show_entries packet=pts_time,flags -of csv=p=0 '
        '${await VideoSource.ffmpegArgument(source)}',
      );
      return await session.getOutput() ?? '';
    } catch (_) {
      return '';
    }
  }

  /// Letzter Keyframe bis [limitSec] aus Zeilen wie `10.010000,K__`.
  static double? lastKeyframe(String output, {required double limitSec}) {
    double? last;
    for (final line in output.split('\n')) {
      final fields = line.trim().split(',');
      if (fields.length < 2 || !fields[1].startsWith('K')) continue;
      final time = double.tryParse(fields[0]);
      // FFprobe rundet auf Mikrosekunden.
      if (time == null || time > limitSec + 0.000001) continue;
      if (last == null || time > last) last = time;
    }
    return last;
  }
}
