// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:math';

import 'package:flutter/foundation.dart';

import '../models/expert_preset.dart';
import '../models/expert_settings.dart';
import '../models/video_metadata.dart';
import 'conversion_job_builder.dart';
import 'media_format_compatibility.dart';
import 'stream_copy.dart';
import 'video_scale_service.dart';

/// Überträgt Experteneinstellungen auf das geladene Video.
///
/// Zuständig ist der Screen beim Laden, nicht `ExpertControls`: Das Widget
/// existiert nur im Expertenmodus. Als es die Anpassung noch selbst machte,
/// behielt ein im Normal-Modus geladenes Video die Maße des vorherigen.
class ExpertSettingsAdapter {
  const ExpertSettingsAdapter._();

  /// Neues Video ohne gewählte Voreinstellung: Auflösung und Seitenverhältnis
  /// beginnen bei „Original“, der Rest bleibt, soweit das Video ihn hergibt.
  static ExpertSettings forNewVideo(ExpertSettings s, VideoMetadata meta) =>
      fitAudio(
        s.copyWith(
          resolutionPreset: 0,
          aspectRatio: ExpertSettings.aspectOriginal,
          width: meta.width,
          height: meta.height,
        ),
        meta,
      );

  /// Überträgt [template] (eine Voreinstellung) auf das Video. Die
  /// Untertiteldatei gehört zum Video und bleibt die aus [current].
  static ExpertSettings apply(
    ExpertSettings template, {
    required ExpertSettings current,
    required VideoMetadata? metadata,
    required bool hardwareEncoderAvailable,
  }) {
    final settings = template.copyWith(
      burnInSubtitle: current.burnInSubtitle,
      clearBurnInSubtitle: current.burnInSubtitle == null,
      // Ohne Encoder fehlt auch der Schalter, er ließe sich nicht ausschalten
      // (Backup von einem anderen Gerät).
      hardwareEncoder: template.hardwareEncoder && hardwareEncoderAvailable,
    );
    if (metadata == null) return settings;
    return fitAudio(
      _typedSizeFits(settings, metadata)
          ? settings
          : ConversionJobBuilder.resolveExpertSettings(settings, metadata),
      metadata,
    );
  }

  /// Weichen [settings] von dem ab, was [template] für dieses Video ergibt?
  /// Automatische Anpassungen an das Video zählen damit nicht als Änderung.
  static bool isModified(
    ExpertSettings settings, {
    required ExpertSettings template,
    required VideoMetadata? metadata,
    required bool hardwareEncoderAvailable,
  }) => !mapEquals(
    _comparable(settings),
    _comparable(
      apply(
        template,
        current: settings,
        metadata: metadata,
        hardwareEncoderAvailable: hardwareEncoderAvailable,
      ),
    ),
  );

  /// Getippte Maße im Seitenverhältnis der Quelle wörtlich übernehmen. Über
  /// die kurze Seite zurückgerechnet kämen durch das Runden auf gerade Zahlen
  /// leicht andere heraus (1000×562 → 998×562).
  static bool _typedSizeFits(ExpertSettings s, VideoMetadata meta) =>
      s.resolutionPreset == ExpertSettings.customResolution &&
      s.aspectRatio == ExpertSettings.aspectOriginal &&
      s.width > 0 &&
      s.height > 0 &&
      min(s.width, s.height) <=
          VideoScaleService.sourceShortSide(meta.width, meta.height) &&
      !VideoScaleService.changesAspect(
        width: s.width,
        height: s.height,
        sourceWidth: meta.width,
        sourceHeight: meta.height,
      );

  /// Mit Kette zählt bei freien Maßen die kurze Seite, die andere ergibt sich
  /// aus Video und Rundung.
  static Map<String, dynamic> _comparable(ExpertSettings settings) {
    final s = ExpertPreset.withoutVideoSpecifics(settings);
    final json = ExpertPreset.settingsToJson(s);
    if (s.aspectRatio != ExpertSettings.aspectCustom &&
        s.width > 0 &&
        s.height > 0) {
      final shortSide = min(s.width, s.height);
      json['width'] = shortSide;
      json['height'] = shortSide;
    }
    return json;
  }

  /// Nimmt Audio-Einstellungen zurück, die das Video nicht hergibt. Auch nach
  /// dem Wechsel der Tonspur nötig: Die neue kann andere Kanäle und einen
  /// anderen Codec haben.
  static ExpertSettings fitAudio(ExpertSettings s, VideoMetadata meta) {
    var fitted = s;
    final channels = meta.audioChannels;
    // AC3 bietet die Oberfläche nur bei Surround-Quellen an.
    if (fitted.audioCodec == MediaFormatCompatibility.audioCodecAc3 &&
        channels < 3) {
      fitted = fitted.copyWith(
        audioCodec: MediaFormatCompatibility.audioCodecAac,
        audioBitrate: 128,
      );
    }
    if ((fitted.audioChannels == 6 && channels < 6) ||
        (fitted.audioChannels == 2 && channels == 1)) {
      fitted = fitted.copyWith(audioChannels: 0);
    }
    return StreamCopy.fit(fitted, [meta]);
  }
}
