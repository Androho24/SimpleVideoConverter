// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:math';

import '../models/burn_in_subtitle.dart';
import '../models/expert_settings.dart';
import '../models/quality_option.dart';
import '../models/video_metadata.dart';
import 'ffmpeg_codec_options.dart';
import 'media_format_compatibility.dart';
import 'output_size_estimator.dart';
import 'preferences_service.dart';
import 'stream_copy.dart';
import 'video_quality_scale.dart';
import 'video_scale_service.dart';

/// Einstellungen des Normal-Modus für einen Auftrag.
class NormalConversionSettings {
  final QualityOption quality;

  /// App-weite Codec-Einstellung. Für eine HDR-Quelle weicht der Auftrag
  /// selbst aus, siehe [ConversionJobBuilder.normalVideoCodec].
  final String videoCodec;
  final bool muted;
  final bool audioOnly;

  const NormalConversionSettings({
    required this.quality,
    required this.videoCodec,
    this.muted = false,
    this.audioOnly = false,
  });
}

/// Ein fertig gebauter FFmpeg-Auftrag.
class ConversionJob {
  final String command;

  /// Derselbe Auftrag mit dem Software-Encoder, nur wenn [command] über den
  /// Hardware-Encoder läuft.
  final String? fallbackCommand;
  final String outputPath;

  /// Länge der Ausgabe, beim Trimmen also des Ausschnitts.
  final double totalDurationMs;

  /// Name zum Speichern (Speichern-Dialog bei Audio, Benachrichtigung).
  final String defaultFileName;

  const ConversionJob({
    required this.command,
    required this.fallbackCommand,
    required this.outputPath,
    required this.totalDurationMs,
    required this.defaultFileName,
  });

  bool get isAudioOutput =>
      audioExtensions.contains(defaultFileName.split('.').last.toLowerCase());

  // ac3 entsteht bei „Nur Audio“ mit AC3 im Expertenmodus, flac nur beim
  // Kopieren.
  static const audioExtensions = {
    'mp3',
    'm4a',
    'opus',
    'aac',
    'ogg',
    'ac3',
    'flac',
  };
}

/// Baut den FFmpeg-Befehl für einen Auftrag aus Quelle und Einstellungen.
///
/// Rein und ohne Plattformzugriff, damit Einzel- und Batch-Konvertierung
/// denselben Befehl bauen und er sich testen lässt. Alles, was Dateien oder
/// FFmpegKit braucht (saf-Verweise, Untertitel-Spur zuschneiden), erledigt der
/// Aufrufer vorher und gibt nur das Ergebnis herein.
///
/// Die vier Zweige (Experte Audio/Video, Normal Audio/Video) müssen beim
/// Hinzufügen einer Video-Option gemeinsam angepasst werden.
class ConversionJobBuilder {
  const ConversionJobBuilder._();

  /// Der Codec, mit dem im Normal-Modus tatsächlich encodiert wird: bei einer
  /// HDR-Quelle weicht H.264 auf H.265 aus, sonst bliebe nur Tonemapping nach
  /// SDR. Nur für den laufenden Auftrag — die Einstellung wird nicht verändert.
  static String normalVideoCodec(String preferredCodec, VideoMetadata meta) {
    if (!meta.isHdr) return preferredCodec;
    if (FfmpegCodecOptions.supportsHdr(preferredCodec)) return preferredCodec;
    return PreferencesService.videoCodecH265;
  }

  /// Bleibt die Quelle bei diesem Codec in HDR, statt getonemappt zu werden?
  static bool keepsHdr(VideoMetadata meta, String codec) =>
      meta.isHdr && FfmpegCodecOptions.supportsHdr(codec);

  /// Überträgt Expert-Einstellungen auf ein anderes Video als das, an dem sie
  /// gewählt wurden (Batch).
  ///
  /// `width`/`height` in [ExpertSettings] sind absolute Maße, die die
  /// Oberfläche aus dem geladenen Video errechnet. Für ein anderes Video
  /// zählt stattdessen die Absicht: Auflösungsstufe, Seitenverhältnis und
  /// Anpassung, wie in `ExpertControls._applyFrame`. Sonst landete ein
  /// Hochkant-Video mit der 1080p-Stufe eines Querformat-Videos als
  /// 1920×1080 mit Balken. Nur freie Maße ohne Kette
  /// ([ExpertSettings.aspectCustom]) gelten wörtlich für alle Videos.
  ///
  /// Kanäle, die die Quelle nicht hat, fallen auf „Original“ zurück, wie es
  /// die Oberfläche beim Laden eines Videos tut (kein Hochmischen auf 5.1).
  static ExpertSettings resolveExpertSettings(
    ExpertSettings settings,
    VideoMetadata meta,
  ) {
    var resolved = settings;
    final custom = settings.resolutionPreset == ExpertSettings.customResolution;
    final keepsAbsolute =
        settings.aspectRatio == ExpertSettings.aspectCustom ||
        (custom && (settings.width <= 0 || settings.height <= 0));
    if (!keepsAbsolute) {
      final (width, height) = VideoScaleService.expertFrameDimensions(
        sourceWidth: meta.width,
        sourceHeight: meta.height,
        shortSide: custom
            ? min(settings.width, settings.height)
            : settings.resolutionPreset,
        aspectRatio: VideoScaleService.aspectRatioValue(settings.aspectRatio),
        fitMode: settings.fitMode,
      );
      resolved = resolved.copyWith(width: width, height: height);
    }
    final sourceChannels = meta.audioChannels;
    if ((settings.audioChannels == 6 && sourceChannels < 6) ||
        (settings.audioChannels == 2 && sourceChannels == 1)) {
      resolved = resolved.copyWith(audioChannels: 0);
    }
    return resolved;
  }

  /// Läuft der Auftrag über den Hardware-Encoder? Dann braucht der Aufrufer
  /// einen zweiten saf-Verweis für den Ersatzlauf ([build] `fallbackInput`).
  static bool usesHardwareEncoder({
    required bool expertMode,
    required ExpertSettings expert,
    required VideoMetadata metadata,
  }) =>
      expertMode &&
      !expert.audioOnly &&
      !StreamCopy.resolve(expert, metadata).copyVideo &&
      FfmpegCodecOptions.usesHardwareEncoder(
        codec: expert.videoCodec,
        container: expert.container,
        hardwareEncoder: expert.hardwareEncoder,
        hdrSource: metadata.isHdr,
      );

  /// [input] ist das Eingabe-Argument (siehe `VideoSource.ffmpegArgument`),
  /// [fallbackInput] ein eigenes für den Ersatzlauf; ohne ihn gibt es keinen.
  /// [trackSubtitlePath] ist die zugeschnittene Spur-Datei, wenn [subtitle] als
  /// Spur statt fest eingebettet wird. Das gibt es nur im Expertenmodus, der
  /// Normal-Modus brennt immer mit der Standarddarstellung ein.
  /// [startsAtKeyframe]: [startSec] ist ein Keyframe aus dem `KeyframeFinder`
  /// und gilt nur, wenn das Video kopiert wird.
  /// [timestampMs] macht den Cache-Namen von Audio-Ausgaben eindeutig.
  static ConversionJob build({
    required VideoMetadata metadata,
    required bool expertMode,
    required ExpertSettings expert,
    required NormalConversionSettings normal,
    required String input,
    String? fallbackInput,
    required String outputDir,
    required String baseName,
    required String convertedPrefix,
    required double startSec,
    required double endSec,
    required int timestampMs,
    BurnInSubtitle? subtitle,
    String? trackSubtitlePath,
    bool startsAtKeyframe = false,
  }) {
    if (expertMode ? expert.audioOnly : normal.audioOnly) {
      metadata = metadata.forAudioOnly;
    }
    expert = StreamCopy.resolve(expert, metadata);
    // Nur bei mehreren Tonspuren, siehe encodeStreamMap.
    final audioMap = FfmpegCodecOptions.audioStreamMap(
      metadata,
      optional: false,
    );
    final audioOnlyMap = metadata.hasSeveralAudioTracks ? '$audioMap ' : '';
    final copiesFromKeyframe =
        expertMode && expert.copyVideo && startsAtKeyframe;
    if (copiesFromKeyframe) {
      startSec = max(0, startSec - FfmpegCodecOptions.keyframeMarginSec);
    }
    // Länge der Ausgabe, nicht der Quelle: Mit -ss/-to (vor oder hinter -i)
    // beginnt die Zeit in FFmpegs Statistik bei 0 und endet bei
    // endSec - startSec. Mit
    // der vollen Länge blieben Fortschritt, Restzeit und Hochrechnung der
    // Endgröße beim Trimmen um den Faktor Gesamt/Ausschnitt daneben.
    final totalDurationMs = (endSec - startSec) * 1000.0;
    final trimmedInput = FfmpegCodecOptions.trimmedInput(
      input,
      startSec: startSec,
      endSec: endSec,
    );

    final String command;
    final String outputPath;
    String? fallbackCommand;

    if (expertMode) {
      if (expert.audioOnly) {
        // ── Expert: nur Audio extrahieren ─────────────────────────────────
        final ext = expert.copyAudio
            ? StreamCopy.audioOnlyExtension(metadata.audioCodec)!
            : FfmpegCodecOptions.audioOnlyExtension(expert.audioCodec);
        outputPath = '$outputDir/converted_$timestampMs.$ext';
        final encoderName = FfmpegCodecOptions.audioEncoder(expert.audioCodec);
        final channelOptAudio = expert.audioChannels > 0
            ? '-ac ${expert.audioChannels}'
            : _opusLayout(expert, metadata);
        final audioArguments = expert.copyAudio
            ? '$audioMap -c:a copy'
            : '$audioOnlyMap-c:a $encoderName '
                  '-b:a ${expert.audioBitrate}k $channelOptAudio';
        command = '$trimmedInput -vn $audioArguments -y "$outputPath"';
      } else {
        // ── Expert: Video konvertieren ────────────────────────────────────
        final subtitleAsTrack = subtitle != null && trackSubtitlePath != null;
        final burnsInSubtitle = subtitle != null && !subtitleAsTrack;
        outputPath = '$outputDir/$baseName.${expert.container}';
        final scaleGraph = VideoScaleService.expertGraph(
          width: expert.width,
          height: expert.height,
          fitMode: expert.fitMode,
          sourceWidth: metadata.width,
          sourceHeight: metadata.height,
        );
        final hdr = keepsHdr(metadata, expert.videoCodec);
        final (frameWidth, frameHeight) =
            OutputSizeEstimator.expertOutputDimensions(metadata, expert);
        final vfFilter = VideoScaleService.filterArgument(
          scaleGraph,
          hdrTransfer: hdr ? null : metadata.hdrTransfer,
          subtitleFilter: subtitle == null || subtitleAsTrack
              ? null
              : VideoScaleService.subtitleGraph(
                  subtitle.path,
                  subtitle.format,
                  forceStyle: VideoScaleService.srtForceStyle(
                    textSize: expert.subtitleTextSize,
                    position: expert.subtitlePosition,
                    background: expert.subtitleBackground,
                    frameWidth: frameWidth,
                    frameHeight: frameHeight,
                  ),
                ),
        );
        final pixelFormatOpt = hdr
            ? FfmpegCodecOptions.hdrArguments(metadata.hdrTransfer!)
            : '-pix_fmt yuv420p';
        final fpsOpt = expert.fps != 0 ? '-r ${expert.fps}' : '';
        final encoderName = FfmpegCodecOptions.audioEncoder(expert.audioCodec);
        final channelOpt = expert.audioChannels > 0
            ? '-ac ${expert.audioChannels}'
            : _opusLayout(expert, metadata);
        final audioOpt = expert.audioBitrate == 0
            ? '-an'
            : expert.copyAudio
            ? '-c:a copy'
            : '-c:a $encoderName -b:a ${expert.audioBitrate}k $channelOpt';
        // Die Spur-Variante bringt ihre Zuordnung selbst mit.
        final streamMap = subtitleAsTrack
            ? ''
            : expert.copyVideo || expert.copyAudio
            ? '${FfmpegCodecOptions.copyStreamMap(metadata)} '
            : _spaced(
                FfmpegCodecOptions.encodeStreamMap(
                  metadata,
                  container: expert.container,
                ),
              );
        final hardware = usesHardwareEncoder(
          expertMode: true,
          expert: expert,
          metadata: metadata,
        );
        final codecTagOpt = FfmpegCodecOptions.codecTagArguments(
          expert.videoCodec,
          expert.container,
        );
        String buildCommand({required bool hardware, required String input}) {
          final videoCodec = FfmpegCodecOptions.videoEncoder(
            expert.videoCodec,
            hardware: hardware,
          );
          // Der Hardware-Encoder kann nur Bitrate. Der Rückfall auf libx265
          // behält dieselbe Zielbitrate, damit die Datei so groß wird wie
          // erwartet.
          final qualityOpt = FfmpegCodecOptions.videoQualityArguments(
            codec: expert.videoCodec,
            bitrateMode: expert.hardwareEncoder
                ? 'bitrate'
                : expert.bitrateMode,
            crf: expert.crf,
            targetBitrateKbps: expert.targetBitrateKbps,
          );
          final encoderOpt = hardware
              ? FfmpegCodecOptions.hardwareEncoderArguments(fps: expert.fps)
              : FfmpegCodecOptions.videoEncoderArguments(
                  expert.videoCodec,
                  hdr: hdr,
                );
          final inputOpt = subtitleAsTrack
              ? FfmpegCodecOptions.subtitleTrackArguments(
                  input: input,
                  subtitlePath: trackSubtitlePath,
                  startSec: startSec,
                  endSec: endSec,
                  container: expert.container,
                  format: subtitle.format,
                  audioMap: FfmpegCodecOptions.audioStreamMap(metadata),
                )
              : FfmpegCodecOptions.trimmedInput(
                  input,
                  startSec: startSec,
                  endSec: endSec,
                  // Eingebrannte Untertitel laufen sonst um den Start
                  // verschoben, siehe trimmedInput.
                  seekBeforeInput: !burnsInSubtitle,
                );
          if (expert.copyVideo) {
            final videoArguments = FfmpegCodecOptions.copyVideoArguments(
              sourceCodec: metadata.videoCodec,
              container: expert.container,
              atKeyframe: copiesFromKeyframe,
            );
            return '$inputOpt $streamMap$videoArguments $audioOpt '
                '-y "$outputPath"';
          }
          return '$inputOpt $streamMap$vfFilter '
              '-c:v $videoCodec $codecTagOpt $encoderOpt $pixelFormatOpt '
              '$qualityOpt $fpsOpt $audioOpt -y "$outputPath"';
        }

        command = buildCommand(hardware: hardware, input: input);
        if (hardware && fallbackInput != null) {
          fallbackCommand = buildCommand(hardware: false, input: fallbackInput);
        }
      }
    } else if (normal.audioOnly) {
      // ── Normal: nur Audio extrahieren (MP3 192k) ────────────────────────
      outputPath = '$outputDir/converted_$timestampMs.mp3';
      command =
          '$trimmedInput '
          '-vn $audioOnlyMap-c:a libmp3lame -b:a 192k -y "$outputPath"';
    } else {
      // ── Normal: Video konvertieren ────────────────────────────────────
      final quality = normal.quality;
      final selectedVideoCodec = normalVideoCodec(normal.videoCodec, metadata);
      final videoEncoder = FfmpegCodecOptions.videoEncoder(selectedVideoCodec);
      outputPath = '$outputDir/$baseName.mp4';
      final hdr = keepsHdr(metadata, selectedVideoCodec);
      final (
        frameWidth,
        frameHeight,
      ) = VideoScaleService.estimatedStandardDimensions(
        sourceWidth: metadata.width,
        sourceHeight: metadata.height,
        targetShortSide: quality.shortSide,
      );
      const style = ExpertSettings();
      final vfFilter = VideoScaleService.standardFilter(
        quality.shortSide,
        hdrTransfer: hdr ? null : metadata.hdrTransfer,
        subtitleFilter: subtitle == null
            ? null
            : VideoScaleService.subtitleGraph(
                subtitle.path,
                subtitle.format,
                forceStyle: VideoScaleService.srtForceStyle(
                  textSize: style.subtitleTextSize,
                  position: style.subtitlePosition,
                  background: style.subtitleBackground,
                  frameWidth: frameWidth,
                  frameHeight: frameHeight,
                ),
              ),
      );
      final inputOpt = FfmpegCodecOptions.trimmedInput(
        input,
        startSec: startSec,
        endSec: endSec,
        seekBeforeInput: subtitle == null,
      );
      final pixelFormatOpt = hdr
          ? FfmpegCodecOptions.hdrArguments(metadata.hdrTransfer!)
          : '-pix_fmt yuv420p';
      final audioOpt = normal.muted ? '-an' : '-c:a aac -b:a 128k';
      // Die CRF-Werte der Qualitätsstufen sind auf x264 geeicht. H.265 braucht
      // rund 5 Stufen mehr für dasselbe Bild, AV1 arbeitet auf einer anderen
      // Skala (0–63) und wird deshalb umgerechnet.
      final videoCrf = switch (selectedVideoCodec) {
        PreferencesService.videoCodecH265 => (quality.crf + 5).clamp(0, 51),
        PreferencesService.videoCodecAv1 => VideoQualityScale.convertCrf(
          quality.crf,
          fromCodec: PreferencesService.videoCodecH264,
          toCodec: PreferencesService.videoCodecAv1,
        ),
        _ => quality.crf,
      };
      final codecTagOpt = FfmpegCodecOptions.codecTagArguments(
        selectedVideoCodec,
        'mp4',
      );
      final qualityOpt = FfmpegCodecOptions.videoQualityArguments(
        codec: selectedVideoCodec,
        bitrateMode: 'crf',
        crf: videoCrf,
        targetBitrateKbps: 0,
      );
      final encoderOpt = FfmpegCodecOptions.videoEncoderArguments(
        selectedVideoCodec,
        hdr: hdr,
      );
      // Bewusst kein -r: die Bildrate der Quelle bleibt erhalten. Ein fester
      // Wert würde bei 30-fps-Material jeden Frame verdoppeln — mehr Rechenzeit
      // und größere Dateien ohne sichtbaren Gewinn.
      final streamMap = _spaced(
        FfmpegCodecOptions.encodeStreamMap(metadata, container: 'mp4'),
      );
      command =
          '$inputOpt $streamMap$vfFilter '
          '-c:v $videoEncoder $codecTagOpt $encoderOpt $pixelFormatOpt '
          '$qualityOpt $audioOpt -y "$outputPath"';
    }

    final ext = outputPath.split('.').last;
    return ConversionJob(
      command: command,
      fallbackCommand: fallbackCommand,
      outputPath: outputPath,
      totalDurationMs: totalDurationMs,
      defaultFileName: '$convertedPrefix$baseName.$ext',
    );
  }

  static String _spaced(String argument) =>
      argument.isEmpty ? '' : '$argument ';

  /// Nur wo es nötig ist: Mono und Stereo nimmt libopus immer an.
  static String _opusLayout(ExpertSettings expert, VideoMetadata metadata) {
    final surround = metadata.keepsAllAudioTracks
        ? metadata.audioTracks.any((track) => track.channels > 2)
        : metadata.audioChannels > 2;
    return surround &&
            expert.audioCodec == MediaFormatCompatibility.audioCodecOpus
        ? FfmpegCodecOptions.opusLayoutFilter
        : '';
  }
}
