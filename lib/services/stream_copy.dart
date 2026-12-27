// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import '../models/expert_settings.dart';
import '../models/video_metadata.dart';
import 'media_format_compatibility.dart';
import 'video_quality_scale.dart';

/// Regeln für „Original (kopieren)“ im Expertenmodus: Welche Spur lässt sich
/// ohne Neukodierung in welches Format übernehmen?
///
/// Die Codec-Namen sind die von FFprobe (`hevc`, nicht `h265`). Die Tabellen
/// sind gegen FFmpeg 8 geprüft (Kopieren und Zurücklesen je Kombination),
/// aber bewusst enger als das, was FFmpeg schreibt: VP9 oder AV1 in AVI und
/// Opus in MPEG-TS spielt kaum ein Player ab.
///
/// [ExpertSettings.videoCodec] und [ExpertSettings.audioCodec] bleiben beim
/// Kopieren stehen. Sie gelten wieder, wenn sich ein Video nicht kopieren
/// lässt, etwa im Batch.
class StreamCopy {
  const StreamCopy._();

  static const _videoCodecs = {
    'mp4': {'h264', 'hevc', 'av1', 'vp9', 'mpeg4'},
    'mkv': {
      'h264',
      'hevc',
      'av1',
      'vp9',
      'vp8',
      'mpeg4',
      'mpeg2video',
      'h263',
      'mjpeg',
      'prores',
    },
    'mov': {'h264', 'hevc', 'mpeg4', 'mjpeg', 'prores', 'h263'},
    'avi': {'mpeg4', 'mjpeg'},
    'ts': {'h264', 'hevc', 'mpeg2video'},
    'webm': {'vp8', 'vp9', 'av1'},
  };

  static const _audioCodecs = {
    'mp4': {'aac', 'mp3', 'ac3', 'eac3', 'opus', 'alac'},
    'mkv': {
      'aac',
      'mp3',
      'ac3',
      'eac3',
      'opus',
      'vorbis',
      'flac',
      'alac',
      'mp2',
      'pcm_s16le',
      'pcm_s24le',
    },
    'mov': {'aac', 'mp3', 'ac3', 'eac3', 'alac', 'pcm_s16le', 'pcm_s24le'},
    'avi': {'mp3', 'ac3', 'pcm_s16le'},
    'ts': {'aac', 'mp3', 'ac3', 'eac3', 'mp2'},
    'webm': {'opus', 'vorbis'},
  };

  /// Handys speichern hochkant gefilmte Videos quer mit Drehhinweis. MPEG-TS
  /// und AVI kennen ihn nicht, dort läge das kopierte Video auf der Seite.
  static const _keepsRotation = {'mp4', 'mov', 'mkv'};

  /// Reihenfolge, in der ein passendes Format gesucht wird.
  static const _containerOrder = ['mp4', 'mkv', 'mov', 'webm', 'ts', 'avi'];

  static bool canCopyVideo(VideoMetadata meta, String container) =>
      (_videoCodecs[container]?.contains(meta.videoCodec) ?? false) &&
      (!meta.isRotated || _keepsRotation.contains(container));

  static bool canCopyAudio(VideoMetadata meta, String container) =>
      meta.hasAudio &&
      meta.outputAudioCodecs.every(
        (codec) => _audioCodecs[container]?.contains(codec) ?? false,
      );

  static bool isVideoCopyable(VideoMetadata meta) =>
      _containerOrder.any((c) => canCopyVideo(meta, c));

  static bool isAudioCopyable(VideoMetadata meta) =>
      _containerOrder.any((c) => canCopyAudio(meta, c));

  /// Dateiendung für „Nur Audio“ ohne Neukodierung; null, wenn es für den
  /// Codec keine übliche Audiodatei gibt.
  static String? audioOnlyExtension(String? codec) => switch (codec) {
    'aac' || 'alac' => 'm4a',
    'mp3' => 'mp3',
    'opus' => 'opus',
    'vorbis' => 'ogg',
    'ac3' => 'ac3',
    'flac' => 'flac',
    _ => null,
  };

  /// Nimmt [container] die Spuren auf, die nach [s] kopiert werden sollen?
  /// [sources] sind die geladenen Videos; im Batch genügt eines, die übrigen
  /// werden neu kodiert ([resolve]). Ohne Video gibt es nichts auszuschließen.
  static bool accepts(
    String container,
    ExpertSettings s,
    List<VideoMetadata> sources,
  ) =>
      (!s.copyVideo && !_copiesAudio(s)) ||
      sources.isEmpty ||
      sources.any(
        (m) =>
            (!s.copyVideo || canCopyVideo(m, container)) &&
            (!_copiesAudio(s) || !m.hasAudio || canCopyAudio(m, container)),
      );

  /// Wie [accepts], zusätzlich müssen die neu kodierten Spuren passen.
  static bool supports(
    String container,
    ExpertSettings s,
    List<VideoMetadata> sources,
  ) {
    final option = MediaFormatCompatibility.optionFor(container);
    return option != null &&
        accepts(container, s, sources) &&
        (s.copyVideo || option.videoCodecs.contains(s.videoCodec)) &&
        (_copiesAudio(s) || option.audioCodecs.contains(s.audioCodec));
  }

  /// Stummgeschaltet gewinnt gegen Kopieren.
  static bool _copiesAudio(ExpertSettings s) =>
      s.copyAudio && s.audioBitrate != 0;

  /// Bringt Kopieren und Format für die geladenen Videos zusammen: Was sich
  /// nicht kopieren lässt, wird abgewählt, ein unpassendes Format gewechselt.
  static ExpertSettings fit(ExpertSettings s, List<VideoMetadata> sources) {
    if (!s.copyVideo && !s.copyAudio) {
      return s.copyWith(
        container: MediaFormatCompatibility.preferredContainer(
          videoCodec: s.videoCodec,
          audioCodec: s.audioCodec,
          currentContainer: s.container,
        ),
      );
    }
    if (sources.isEmpty) return s;
    if (s.audioOnly) {
      final possible = sources.any(
        (m) => m.hasAudio && audioOnlyExtension(m.audioCodec) != null,
      );
      return possible ? s : s.copyWith(copyAudio: false);
    }

    final copyVideo = s.copyVideo && sources.any(isVideoCopyable);
    final copyAudio = s.copyAudio && sources.any(isAudioCopyable);
    if (copyVideo != s.copyVideo || copyAudio != s.copyAudio) {
      return fit(
        s.copyWith(copyVideo: copyVideo, copyAudio: copyAudio),
        sources,
      );
    }

    final order = {s.container, ..._containerOrder};
    for (final container in order) {
      if (supports(container, s, sources)) {
        return s.copyWith(container: container);
      }
    }
    for (final container in order) {
      if (accepts(container, s, sources)) {
        return withEncodableCodecs(s, container);
      }
    }
    // Beide Spuren lassen sich kopieren, aber in kein gemeinsames Format.
    return fit(s.copyWith(copyAudio: false), sources);
  }

  /// Die Einstellungen, mit denen genau dieses Video konvertiert wird: Spuren,
  /// die [ExpertSettings.container] nicht aufnimmt, werden neu kodiert statt
  /// in FFmpeg zu scheitern. Ohne Kopieren bleibt [s] unverändert.
  static ExpertSettings resolve(ExpertSettings s, VideoMetadata meta) {
    if (!s.copyVideo && !s.copyAudio) return s;
    final resolved = s.copyWith(
      copyVideo: s.copyVideo && !s.audioOnly && canCopyVideo(meta, s.container),
      copyAudio:
          _copiesAudio(s) &&
          (s.audioOnly
              ? meta.hasAudio && audioOnlyExtension(meta.audioCodec) != null
              : canCopyAudio(meta, s.container)),
    );
    return s.audioOnly ? resolved : withEncodableCodecs(resolved, s.container);
  }

  /// Setzt [container] und tauscht Codecs, die neu kodiert würden, dort aber
  /// nicht hineinpassen, gegen den Standard des Formats.
  static ExpertSettings withEncodableCodecs(
    ExpertSettings s,
    String container,
  ) {
    final option = MediaFormatCompatibility.optionFor(container);
    var result = s.copyWith(container: container);
    if (option == null) return result;
    if (!s.copyVideo && !option.videoCodecs.contains(s.videoCodec)) {
      final codec = MediaFormatCompatibility.defaultVideoCodecFor(container);
      result = result.copyWith(
        videoCodec: codec,
        crf: VideoQualityScale.convertCrf(
          s.crf,
          fromCodec: s.videoCodec,
          toCodec: codec,
        ),
        hardwareEncoder: false,
      );
    }
    if (!s.copyAudio && !option.audioCodecs.contains(s.audioCodec)) {
      result = withAudioCodec(
        result,
        MediaFormatCompatibility.defaultAudioCodecFor(container),
      );
    }
    return result;
  }

  /// Wechselt den Audio-Codec samt Bitrate und Kanälen, die er nicht kann.
  static ExpertSettings withAudioCodec(
    ExpertSettings s,
    String codec,
  ) => s.copyWith(
    audioCodec: codec,
    audioBitrate: switch (codec) {
      MediaFormatCompatibility.audioCodecAc3 => 384,
      MediaFormatCompatibility.audioCodecOpus when s.audioBitrate > 192 => 192,
      _ => s.audioBitrate.clamp(0, 320),
    },
    audioChannels:
        codec == MediaFormatCompatibility.audioCodecMp3 && s.audioChannels == 6
        ? 0
        : s.audioChannels,
  );

  /// Anzeigename eines FFprobe-Codecs.
  static String sourceCodecLabel(String? codec) => switch (codec) {
    null => '?',
    'h264' => 'H.264',
    'hevc' => 'H.265',
    'mpeg4' => 'MPEG-4',
    'mpeg2video' => 'MPEG-2',
    'h263' => 'H.263',
    'prores' => 'ProRes',
    'opus' => 'Opus',
    'vorbis' => 'Vorbis',
    'eac3' => 'E-AC3',
    _ when codec.startsWith('pcm_') => 'PCM',
    _ => codec.toUpperCase(),
  };
}
