// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:math';

import '../services/media_format_compatibility.dart';
import '../services/video_quality_scale.dart';
import '../services/video_scale_service.dart';
import 'burn_in_subtitle.dart';
import 'expert_settings.dart';

/// Eine benannte Voreinstellung des Expertenmodus.
///
/// Gespeichert wird die Absicht, nicht das Ergebnis für ein bestimmtes Video:
/// die Auflösungsstufe statt 1920×1080, und keine Untertiteldatei. Auf ein
/// Video übertragen wird sie mit `ExpertSettingsAdapter.apply`.
class ExpertPreset {
  static const maxNameLength = 40;

  final String id;
  final String name;
  final ExpertSettings settings;

  ExpertPreset({
    required this.id,
    required this.name,
    required ExpertSettings settings,
  }) : settings = withoutVideoSpecifics(settings);

  ExpertPreset copyWith({String? name, ExpertSettings? settings}) =>
      ExpertPreset(
        id: id,
        name: name ?? this.name,
        settings: settings ?? this.settings,
      );

  /// Freie Maße bleiben erhalten, bei den Stufen ergeben sie sich pro Video.
  static ExpertSettings withoutVideoSpecifics(ExpertSettings s) {
    final typedSize =
        s.resolutionPreset == ExpertSettings.customResolution ||
        s.aspectRatio == ExpertSettings.aspectCustom;
    return s.copyWith(
      clearBurnInSubtitle: true,
      width: typedSize ? null : 0,
      height: typedSize ? null : 0,
    );
  }

  /// Namensvorschlag aus den Einstellungen, z. B. „H.265 · MKV · 1080p“.
  static String suggestName(ExpertSettings s) {
    if (s.audioOnly) {
      return [
        if (s.copyAudio)
          'Original'
        else ...[
          MediaFormatCompatibility.audioCodecLabel(s.audioCodec),
          '${s.audioBitrate} kbps',
        ],
      ].join(' · ');
    }
    if (s.copyVideo) {
      return 'Original · ${MediaFormatCompatibility.labelFor(s.container)}';
    }
    final shortSide = s.resolutionPreset == ExpertSettings.customResolution
        ? min(s.width, s.height)
        : s.resolutionPreset;
    return [
      MediaFormatCompatibility.videoCodecLabel(s.videoCodec),
      MediaFormatCompatibility.labelFor(s.container),
      if (shortSide > 0) '${shortSide}p',
      if (VideoScaleService.aspectRatioValue(s.aspectRatio) != null)
        s.aspectRatio,
    ].join(' · ');
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'settings': settingsToJson(settings),
  };

  /// Null, wenn der Eintrag nicht lesbar ist.
  static ExpertPreset? fromJson(Object? json) {
    if (json is! Map) return null;
    final id = json['id'];
    final name = json['name'];
    final settings = json['settings'];
    if (id is! String || id.isEmpty || name is! String || settings is! Map) {
      return null;
    }
    if (name.trim().isEmpty) return null;
    return ExpertPreset(
      id: id,
      name: name.trim(),
      settings: settingsFromJson(settings),
    );
  }

  static Map<String, dynamic> settingsToJson(ExpertSettings s) => {
    'crf': s.crf,
    'bitrateMode': s.bitrateMode,
    'targetBitrateKbps': s.targetBitrateKbps,
    'resolutionPreset': s.resolutionPreset,
    'aspectRatio': s.aspectRatio,
    'fitMode': s.fitMode,
    'width': s.width,
    'height': s.height,
    'fps': s.fps,
    'videoCodec': s.videoCodec,
    'audioBitrate': s.audioBitrate,
    'audioCodec': s.audioCodec,
    'audioChannels': s.audioChannels,
    'container': s.container,
    'audioOnly': s.audioOnly,
    'hardwareEncoder': s.hardwareEncoder,
    'copyVideo': s.copyVideo,
    'copyAudio': s.copyAudio,
    'subtitleMode': s.subtitleMode.name,
    'subtitleTextSize': s.subtitleTextSize.name,
    'subtitlePosition': s.subtitlePosition.name,
    'subtitleBackground': s.subtitleBackground,
  };

  /// Fehlende oder unbekannte Werte fallen einzeln auf den Standard zurück:
  /// Eine andere App-Version kennt womöglich mehr oder weniger Optionen (auch
  /// über das Android-Backup), und ein ungültiger Wert landete sonst im
  /// FFmpeg-Befehl.
  static ExpertSettings settingsFromJson(Map<dynamic, dynamic> json) {
    const d = ExpertSettings();
    T read<T>(String key, T fallback, [bool Function(T)? valid]) {
      final value = json[key];
      return value is T && (valid == null || valid(value)) ? value : fallback;
    }

    T readEnum<T extends Enum>(String key, List<T> values, T fallback) =>
        values.asNameMap()[json[key]] ?? fallback;
    bool isSide(int v) => v >= 0 && v <= VideoScaleService.maxFrameLongSide;

    final videoCodec = read(
      'videoCodec',
      d.videoCodec,
      (v) => MediaFormatCompatibility.containers.any(
        (c) => c.videoCodecs.contains(v),
      ),
    );
    final audioCodec = read(
      'audioCodec',
      d.audioCodec,
      (v) => MediaFormatCompatibility.containers.any(
        (c) => c.audioCodecs.contains(v),
      ),
    );
    final copyVideo = read('copyVideo', d.copyVideo);
    final copyAudio = read('copyAudio', d.copyAudio);
    final hardwareEncoder =
        read('hardwareEncoder', d.hardwareEncoder) &&
        videoCodec == MediaFormatCompatibility.videoCodecH265;
    return ExpertSettings(
      crf: read('crf', d.crf).clamp(1, VideoQualityScale.maxCrf(videoCodec)),
      // Der Hardware-Encoder kennt nur Bitrate.
      bitrateMode: hardwareEncoder
          ? 'bitrate'
          : read(
              'bitrateMode',
              d.bitrateMode,
              const {'crf', 'bitrate'}.contains,
            ),
      targetBitrateKbps: read(
        'targetBitrateKbps',
        d.targetBitrateKbps,
      ).clamp(500, 100000),
      resolutionPreset: read(
        'resolutionPreset',
        d.resolutionPreset,
        (v) => v == ExpertSettings.customResolution || isSide(v),
      ),
      aspectRatio: read(
        'aspectRatio',
        d.aspectRatio,
        (v) =>
            v == ExpertSettings.aspectOriginal ||
            v == ExpertSettings.aspectCustom ||
            VideoScaleService.aspectRatioValue(v) != null,
      ),
      fitMode: read(
        'fitMode',
        d.fitMode,
        const {
          VideoScaleService.fitPad,
          VideoScaleService.fitCrop,
          VideoScaleService.fitStretch,
        }.contains,
      ),
      width: read('width', 0, isSide),
      height: read('height', 0, isSide),
      fps: read('fps', d.fps, const {0, 24, 25, 30, 60}.contains),
      videoCodec: videoCodec,
      audioBitrate: read('audioBitrate', d.audioBitrate).clamp(0, 640),
      audioCodec: audioCodec,
      audioChannels: read(
        'audioChannels',
        d.audioChannels,
        const {0, 1, 2, 6}.contains,
      ),
      // Beim Kopieren entscheidet der Codec des Videos über das Format, nicht
      // der gespeicherte. Das prüft StreamCopy.fit, sobald ein Video da ist.
      container: copyVideo || copyAudio
          ? read(
              'container',
              d.container,
              (v) => MediaFormatCompatibility.optionFor(v) != null,
            )
          : MediaFormatCompatibility.preferredContainer(
              videoCodec: videoCodec,
              audioCodec: audioCodec,
              currentContainer: read('container', d.container),
            ),
      audioOnly: read('audioOnly', d.audioOnly),
      hardwareEncoder: hardwareEncoder,
      copyVideo: copyVideo,
      copyAudio: copyAudio,
      subtitleMode: readEnum(
        'subtitleMode',
        SubtitleMode.values,
        d.subtitleMode,
      ),
      subtitleTextSize: readEnum(
        'subtitleTextSize',
        SubtitleTextSize.values,
        d.subtitleTextSize,
      ),
      subtitlePosition: readEnum(
        'subtitlePosition',
        SubtitlePosition.values,
        d.subtitlePosition,
      ),
      subtitleBackground: read('subtitleBackground', d.subtitleBackground),
    );
  }
}
