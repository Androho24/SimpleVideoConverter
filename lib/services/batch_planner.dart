// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import '../models/batch_video.dart';
import '../models/expert_settings.dart';
import '../models/video_metadata.dart';
import 'conversion_job_builder.dart';
import 'output_size_estimator.dart';
import 'stream_copy.dart';
import 'video_scale_service.dart';

/// Reine Hilfsfunktionen für die Batch-Konvertierung vor dem Start.
class BatchPlanner {
  const BatchPlanner._();

  /// Stellvertreter für die Einstellungs-Oberfläche, die für genau ein Video
  /// gebaut ist (`ExpertControls`, `QualitySelector`).
  ///
  /// Maße vom Video mit der größten kurzen Seite: Dann sind alle Stufen
  /// wählbar, die für irgendein Video der Auswahl ein Verkleinern bedeuten.
  /// Kleinere Videos behalten ihre Größe, weil nie hochskaliert wird. Kanäle
  /// vom Video mit den meisten (5.1 bleibt wählbar und fällt bei Stereo-Videos
  /// auf „Original“ zurück, siehe `ConversionJobBuilder.resolveExpertSettings`),
  /// HDR, sobald eines HDR ist, Dauer als Summe. Codecs vom ersten Video, das
  /// sich kopieren lässt: „Original (kopieren)“ bleibt wählbar, die übrigen
  /// werden neu kodiert ([reencodedCount]).
  static VideoMetadata representativeMetadata(List<BatchVideo> videos) {
    assert(videos.isNotEmpty);
    var largest = videos.first.metadata;
    var channels = 0;
    var durationMs = 0;
    var hasAudio = false;
    String? hdrTransfer;
    final metas = [for (final video in videos) video.metadata];
    final copyVideo = metas.where(StreamCopy.isVideoCopyable).firstOrNull;
    final copyAudio = metas.where(StreamCopy.isAudioCopyable).firstOrNull;
    for (final video in videos) {
      final meta = video.metadata;
      if (VideoScaleService.sourceShortSide(meta.width, meta.height) >
          VideoScaleService.sourceShortSide(largest.width, largest.height)) {
        largest = meta;
      }
      if (meta.audioChannels > channels) channels = meta.audioChannels;
      hdrTransfer ??= meta.hdrTransfer;
      hasAudio = hasAudio || meta.hasAudio;
      durationMs += meta.durationMs;
    }
    return VideoMetadata(
      durationMs: durationMs,
      width: largest.width,
      height: largest.height,
      audioChannels: channels,
      hasAudio: hasAudio,
      hdrTransfer: hdrTransfer,
      videoCodec: copyVideo?.videoCodec,
      isRotated: copyVideo?.isRotated ?? false,
      audioCodec: copyAudio?.audioCodec,
    );
  }

  /// Wie viele Videos trotz „Original (kopieren)“ neu kodiert werden, weil das
  /// gewählte Format eine ihrer Spuren nicht aufnimmt.
  static int reencodedCount(List<VideoMetadata> metas, ExpertSettings expert) {
    final wantsAudio = expert.copyAudio && expert.audioBitrate != 0;
    return metas.where((meta) {
      final resolved = StreamCopy.resolve(expert, meta);
      return (expert.copyVideo && !expert.audioOnly && !resolved.copyVideo) ||
          (wantsAudio && meta.hasAudio && !resolved.copyAudio);
    }).length;
  }

  static int totalDurationMs(List<BatchVideo> videos) =>
      videos.fold(0, (sum, v) => sum + v.metadata.durationMs);

  /// Erzeugt der Batch nur Audio? Dann fallen Videos ohne Tonspur heraus.
  static bool producesAudio({
    required bool expertMode,
    required ExpertSettings expert,
    required NormalConversionSettings normal,
  }) => expertMode ? expert.audioOnly : normal.audioOnly;

  /// Summe der Einzelschätzungen, jedes Video mit seinen eigenen Maßen.
  /// Videos ohne Tonspur zählen bei „Nur Audio“ nicht, sie werden übersprungen.
  static double estimateMegabytes({
    required List<BatchVideo> videos,
    required bool expertMode,
    required ExpertSettings expert,
    required NormalConversionSettings normal,
  }) {
    final audio = producesAudio(
      expertMode: expertMode,
      expert: expert,
      normal: normal,
    );
    var total = 0.0;
    for (final video in videos) {
      final meta = video.metadata;
      if (audio && !meta.hasAudio) continue;
      final seconds = meta.durationMs / 1000.0;
      if (expertMode) {
        total += OutputSizeEstimator.estimateExpertMegabytes(
          durationSeconds: seconds,
          metadata: meta,
          settings: ConversionJobBuilder.resolveExpertSettings(expert, meta),
        );
      } else if (normal.audioOnly) {
        total += OutputSizeEstimator.estimateNormalAudioOnlyMegabytes(seconds);
      } else {
        total += OutputSizeEstimator.estimateNormalMegabytes(
          durationSeconds: seconds,
          metadata: meta,
          quality: normal.quality,
          videoCodec: normal.videoCodec,
          muted: normal.muted,
        );
      }
    }
    return total;
  }

  /// MIME-Typ einer Audio-Ausgabe für den Zielordner.
  static String audioMimeType(String fileName) =>
      switch (fileName.split('.').last.toLowerCase()) {
        'mp3' => 'audio/mpeg',
        'm4a' => 'audio/mp4',
        'opus' => 'audio/ogg',
        'ogg' => 'audio/ogg',
        'ac3' => 'audio/ac3',
        'aac' => 'audio/aac',
        'flac' => 'audio/flac',
        _ => 'application/octet-stream',
      };

  /// Gesamtdauer als `m:ss` bzw. `h:mm:ss`, ohne Übersetzung lesbar.
  static String formatDuration(int durationMs) {
    final total = (durationMs / 1000).round();
    final h = total ~/ 3600;
    final m = (total % 3600) ~/ 60;
    final s = (total % 60).toString().padLeft(2, '0');
    return h > 0 ? '$h:${m.toString().padLeft(2, '0')}:$s' : '$m:$s';
  }
}
