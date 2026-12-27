// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:convert';
import 'dart:math';

import 'package:ffmpeg_kit_flutter_new/ffprobe_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../models/audio_track.dart';
import '../models/video_metadata.dart';
import 'ffmpeg_codec_options.dart';
import 'ffmpeg_log.dart';
import 'gallery_service.dart';
import 'video_duration_repair.dart';
import 'video_scale_service.dart';
import 'video_source.dart';

enum VideoLoadProblem {
  /// Android gibt die Datei nicht her (Speicher, Berechtigung, Anbieter).
  unreadable,

  /// Lesbar, aber kein Video, mit dem FFmpeg etwas anfangen kann.
  invalid,

  /// Kein Platz für die nötige Kopie im Cache.
  noSpace,
}

/// Warum sich ein Video nicht laden ließ. [detail] ist der technische Teil
/// für die Fehlermeldung zum Kopieren und bewusst nicht übersetzt: Ihn liest
/// der Support, nicht der Nutzer.
class VideoLoadException implements Exception {
  final VideoLoadProblem problem;
  final String detail;

  const VideoLoadException(this.problem, this.detail);

  /// Fehler der nativen Seite (OriginalVideoPicker.kt). Alles außer den beiden
  /// bekannten Codes, etwa ein Gerät ohne Dateiauswahl, sagt nichts über den
  /// Speicher aus.
  factory VideoLoadException.fromPlatform(Object error, {String? before}) {
    final code = error is PlatformException ? error.code : null;
    final message = error is PlatformException
        ? '${error.code}: ${error.message}'
        : '$error';
    return VideoLoadException(switch (code) {
      'copy_failed' => VideoLoadProblem.unreadable,
      'no_space' => VideoLoadProblem.noSpace,
      _ => VideoLoadProblem.invalid,
    }, [?before, message].join('\n'));
  }

  @override
  String toString() => 'VideoLoadException(${problem.name}): $detail';
}

/// Ergebnis eines FFprobe-Laufs.
class VideoProbe {
  final VideoMetadata metadata;

  /// Hat FFprobe überhaupt Spuren gefunden? Falsch heißt: nicht lesbar oder
  /// kein Medienformat, beides ist von außen nicht zu unterscheiden.
  final bool hasStreams;

  /// Fehlerausgabe, nur gefüllt, wenn [hasStreams] falsch ist. Sonst stünden
  /// hier die Metadaten der Datei samt Aufnahmeort.
  final String log;

  const VideoProbe({
    required this.metadata,
    this.hasStreams = true,
    this.log = '',
  });

  const VideoProbe.failed(this.log)
    : metadata = const VideoMetadata(durationMs: 0, width: 0, height: 0),
      hasStreams = false;
}

/// Prüft ein ausgewähltes Video und macht es wenn nötig ladbar.
class VideoLoader {
  const VideoLoader({
    this.probe = probeWithFfprobe,
    this.copyToCache = GalleryService.copyVideoToCache,
    this.remux = VideoDurationRepair.remux,
    this.discard = VideoDurationRepair.discard,
  });

  final Future<VideoProbe> Function(String source) probe;
  final Future<String> Function(
    String source, {
    void Function(double fraction)? onCopyProgress,
  })
  copyToCache;
  final Future<String?> Function(String source) remux;
  final Future<void> Function(String copyPath) discard;

  /// Metadaten und die Quelle, mit der es weitergeht. Das ist normalerweise
  /// [source] selbst, sonst eine Kopie im Cache:
  ///
  /// - Findet FFprobe beim Direktlesen gar nichts, wird die Datei kopiert und
  ///   noch einmal geprüft. Anlass war eine Nutzermeldung (Android 9, Videos
  ///   von der SD-Karte), die sich nicht nachstellen ließ. Die Kopie liest
  ///   über Java statt über FFmpegs `saf:`. Verweigert Android schon das
  ///   Öffnen, scheitert auch sie, dann aber mit der wahren Ursache.
  /// - Fehlt nur die Dauer, wird neu verpackt (siehe [VideoDurationRepair]).
  ///
  /// [cacheReady] ist die Bereinigung beim App-Start, die sonst die gerade
  /// entstehende Kopie löscht. Wirft [VideoLoadException].
  Future<(String, VideoMetadata)> load(
    String source, {
    Future<void>? cacheReady,
    void Function(double fraction)? onCopyProgress,
  }) async {
    var current = source;
    var result = await _tryProbe(source);

    if (!result.hasStreams && VideoSource.isContentUri(source)) {
      final directLog = 'Direct: ${result.log}';
      await cacheReady;
      try {
        current = await copyToCache(source, onCopyProgress: onCopyProgress);
      } catch (e) {
        throw VideoLoadException.fromPlatform(e, before: directLog);
      }
      result = await _tryProbe(current);
      if (!result.hasStreams) {
        await discard(current);
        throw VideoLoadException(
          VideoLoadProblem.invalid,
          '$directLog\nCopy: ${result.log}',
        );
      }
    }

    final meta = result.metadata;
    if (meta.width == 0 || meta.height == 0) {
      if (current != source) await discard(current);
      throw VideoLoadException(
        VideoLoadProblem.invalid,
        result.hasStreams ? 'No video stream' : result.log,
      );
    }
    if (meta.durationMs > 0) return (current, meta);

    await cacheReady;
    final remuxed = await remux(current);
    if (current != source) await discard(current);
    if (remuxed != null) {
      final repaired = (await _tryProbe(remuxed)).metadata;
      if (repaired.durationMs > 0) return (remuxed, repaired);
      await discard(remuxed);
    }
    throw const VideoLoadException(
      VideoLoadProblem.invalid,
      'No duration, remux failed',
    );
  }

  /// Ein fehlender saf-Verweis (Datei schon wieder weg) zählt wie eine
  /// Datei, in der FFprobe nichts findet.
  Future<VideoProbe> _tryProbe(String source) async {
    try {
      return await probe(source);
    } catch (e) {
      return VideoProbe.failed(FfmpegLog.sanitize('$e'));
    }
  }

  static Future<VideoProbe> probeWithFfprobe(String source) async {
    final session = await FFprobeKit.getMediaInformation(
      await VideoSource.ffmpegPath(source),
    );
    final info = session.getMediaInformation();
    final streams = info?.getStreams();
    if (streams == null || streams.isEmpty) {
      final code = (await session.getReturnCode())?.getValue();
      final log = (await session.getLogsAsString()).trim();
      return VideoProbe.failed(
        FfmpegLog.sanitize('ffprobe exit $code\n$log').trim(),
      );
    }

    dynamic videoStream;
    try {
      videoStream = streams.firstWhere(
        (s) => s.getType() == 'video' && !_isCoverImage(s.getAllProperties()),
        // Nur ein Coverbild oder gar kein Bild
        orElse: () => streams.firstWhere(
          (s) => s.getType() == 'video',
          orElse: () => streams.first,
        ),
      );
    } catch (_) {
      videoStream = streams.first;
    }

    final audioTracks = [
      for (final stream in streams)
        if (stream.getType() == 'audio')
          AudioTrack.fromProbe(stream.getAllProperties() ?? const {}),
    ];
    final firstAudio = audioTracks.firstOrNull;
    final textSubtitle = streams
        .where((s) => s.getType() == 'subtitle')
        .toList()
        .indexWhere(
          (s) => FfmpegCodecOptions.isTextSubtitle(
            s.getAllProperties()?['codec_name'],
          ),
        );

    final durationSec = double.tryParse(info?.getDuration() ?? '0') ?? 0.0;
    final rawWidth = videoStream?.getWidth();
    final rawHeight = videoStream?.getHeight();
    final encodedWidth = rawWidth is int
        ? rawWidth
        : int.tryParse(rawWidth?.toString() ?? '0') ?? 0;
    final encodedHeight = rawHeight is int
        ? rawHeight
        : int.tryParse(rawHeight?.toString() ?? '0') ?? 0;
    final videoProperties = videoStream?.getAllProperties();
    var rotationDegrees = VideoScaleService.probeRotationDegrees(
      videoProperties,
    );
    if (rotationDegrees == 0 && encodedWidth > 0) {
      rotationDegrees = await _firstFrameRotation(source);
    }
    final (displayWidth, displayHeight) = VideoScaleService.displayDimensions(
      encodedWidth: encodedWidth,
      encodedHeight: encodedHeight,
      rotationDegrees: rotationDegrees,
      displayAspectRatio: videoStream?.getDisplayAspectRatio(),
    );

    // MKV, WebM und MPEG-TS nennen oft nur die Bitrate der ganzen Datei.
    final videoBitrate = _parseInt(videoStream?.getBitrate());
    final fileBitrate = _parseInt(info?.getBitrate());

    final metadata = VideoMetadata(
      durationMs: (durationSec * 1000).toInt(),
      width: displayWidth,
      height: displayHeight,
      audioChannels: firstAudio?.channels ?? 0,
      audioTracks: audioTracks,
      textSubtitleTrack: textSubtitle < 0 ? null : textSubtitle,
      hasAudio: firstAudio != null,
      hdrTransfer: VideoScaleService.hdrTransfer(
        videoProperties?['color_transfer'],
      ),
      videoCodec: videoProperties?['codec_name']?.toString(),
      audioCodec: firstAudio?.codec,
      videoBitrateBps: videoBitrate > 0
          ? videoBitrate
          : max(
              0,
              fileBitrate - audioTracks.fold(0, (sum, t) => sum + t.bitrateBps),
            ),
      audioBitrateBps: firstAudio?.bitrateBps ?? 0,
      isRotated: rotationDegrees % 360 != 0,
      startTimeSec: double.tryParse(info?.getStartTime() ?? '') ?? 0,
    );
    // Bei mehreren Tonspuren zählt die Standardspur, nicht die erste.
    return VideoProbe(metadata: metadata.withAudioTrack(null));
  }

  /// Drehung aus dem ersten Bild. Das FFprobe im FFmpegKit für Android lässt
  /// `side_data_list` bei den Spuren weg, am Bild steht sie (gemessen mit
  /// FFmpeg 8.1.2, H.264 und HEVC; am PC steht sie an beiden Stellen). Ohne sie
  /// galten hochkant gefilmte Handyvideos als quer, und der Expertenmodus
  /// quetschte sie in ein Querformat.
  static Future<int> _firstFrameRotation(String source) async {
    try {
      final session = await FFprobeKit.execute(
        '-v error -select_streams V:0 -read_intervals %+#1 '
        '-show_entries frame_side_data=rotation -of json '
        '${await VideoSource.ffmpegArgument(source)}',
      );
      return frameRotation(await session.getOutput() ?? '');
    } catch (_) {
      return 0;
    }
  }

  @visibleForTesting
  static int frameRotation(String json) {
    try {
      final frames = (jsonDecode(json) as Map)['frames'] as List;
      return VideoScaleService.probeRotationDegrees(frames.first as Map);
    } catch (_) {
      return 0;
    }
  }

  static int _parseInt(String? value) => int.tryParse(value ?? '') ?? 0;

  /// Eingebettete Vorschaubilder sind für FFprobe Videospuren.
  static bool _isCoverImage(Map<dynamic, dynamic>? properties) {
    final disposition = properties?['disposition'];
    return disposition is Map && disposition['attached_pic'] == 1;
  }
}
