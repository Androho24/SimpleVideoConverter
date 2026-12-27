// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import '../services/media_format_compatibility.dart';
import 'burn_in_subtitle.dart';

class ExpertSettings {
  // 0–51 bei x264/x265/Xvid (23=Standard), 0–63 bei VP9/AV1.
  // Umrechnung beim Codec-Wechsel: VideoQualityScale.convertCrf.
  final int crf;
  final String bitrateMode; // 'crf' oder 'bitrate'
  final int
  targetBitrateKbps; // Ziel-Bitrate in kbps (nur bei bitrateMode='bitrate')
  /// Gewählte Auflösungsstufe als kurze Seite (1080 = 1080p). 0 = Original,
  /// [customResolution] = von Hand eingegeben. Nur für die Anzeige im
  /// Dropdown; maßgeblich für die Konvertierung sind [width] und [height].
  final int resolutionPreset;
  static const customResolution = -1;

  /// Gewähltes Seitenverhältnis: [aspectOriginal], eine Vorgabe aus
  /// `VideoScaleService.aspectRatios` (z. B. '16:9') oder [aspectCustom] nach
  /// freier Eingabe. Wie [resolutionPreset] nur für die Anzeige.
  final String aspectRatio;
  static const aspectOriginal = 'original';
  static const aspectCustom = 'custom';

  /// Anpassung bei abweichendem Seitenverhältnis: 'pad' (Balken), 'crop'
  /// (Ausschnitt aus der Mitte) oder 'stretch'. Siehe
  /// `VideoScaleService.expertGraph`.
  final String fitMode;
  final int width; // 0 = Original beibehalten
  final int height; // 0 = Original beibehalten
  final int fps; // 0 = Original-FPS beibehalten
  final String videoCodec; // 'h264', 'h265', 'vp9', 'xvid'
  final int audioBitrate; // 0 = stumm, sonst kbps
  final String audioCodec; // 'aac', 'mp3', 'opus', 'ac3', 'vorbis'
  final int audioChannels; // 0 = Original, 1 = Mono, 2 = Stereo, 6 = 5.1
  final String container; // 'mp4', 'mkv', 'mov', 'avi', 'ts', 'webm'
  final bool audioOnly; // true = nur Audiospur extrahieren, kein Video

  /// H.265 über den MediaCodec-Encoder des Geräts statt libx265. Nur im
  /// Bitraten-Modus; ob ein Auftrag ihn nutzt, entscheidet
  /// `FfmpegCodecOptions.usesHardwareEncoder`.
  final bool hardwareEncoder;

  /// Spur ohne Neukodierung übernehmen („Original (kopieren)“). [videoCodec]
  /// und [audioCodec] bleiben daneben stehen, siehe `StreamCopy`.
  final bool copyVideo;
  final bool copyAudio;

  /// Gewählte Untertiteldatei, null = keine Untertitel (Standard).
  final BurnInSubtitle? burnInSubtitle;

  /// Wahl des Nutzers. Maßgeblich für die Konvertierung und die Anzeige ist
  /// [effectiveSubtitleMode].
  final SubtitleMode subtitleMode;

  /// AVI und MPEG-TS können keine Textspur tragen, dort gilt immer „fest“. Die
  /// Wahl selbst bleibt stehen und greift wieder, sobald das Format es erlaubt.
  /// In ein kopiertes Bild lässt sich umgekehrt nichts einbrennen.
  SubtitleMode get effectiveSubtitleMode => copyVideo
      ? SubtitleMode.track
      : MediaFormatCompatibility.supportsSubtitleTrack(container)
      ? subtitleMode
      : SubtitleMode.burnIn;

  /// Untertitel und Kopieren schließen sich in AVI und MPEG-TS aus: Als Spur
  /// passen sie nicht hinein, einbrennen geht nicht.
  bool get subtitleBlockedByCopy =>
      copyVideo &&
      !audioOnly &&
      burnInSubtitle != null &&
      !MediaFormatCompatibility.supportsSubtitleTrack(container);

  /// Darstellung für SRT-Dateien. Bleibt beim Wechsel der Datei erhalten.
  final SubtitleTextSize subtitleTextSize;
  final SubtitlePosition subtitlePosition;
  final bool subtitleBackground;

  const ExpertSettings({
    this.crf = 23,
    this.bitrateMode = 'crf',
    this.targetBitrateKbps = 5000,
    this.resolutionPreset = 0,
    this.aspectRatio = aspectOriginal,
    this.fitMode = 'pad', // VideoScaleService.fitPad
    this.width = 0,
    this.height = 0,
    this.fps = 0,
    this.videoCodec = 'h264',
    this.audioBitrate = 128,
    this.audioCodec = 'aac',
    this.audioChannels = 0,
    this.container = 'mp4',
    this.audioOnly = false,
    this.hardwareEncoder = false,
    this.copyVideo = false,
    this.copyAudio = false,
    this.burnInSubtitle,
    this.subtitleMode = SubtitleMode.burnIn,
    this.subtitleTextSize = SubtitleTextSize.medium,
    this.subtitlePosition = SubtitlePosition.bottom,
    this.subtitleBackground = false,
  });

  ExpertSettings copyWith({
    int? crf,
    String? bitrateMode,
    int? targetBitrateKbps,
    int? resolutionPreset,
    String? aspectRatio,
    String? fitMode,
    int? width,
    int? height,
    int? fps,
    String? videoCodec,
    int? audioBitrate,
    String? audioCodec,
    int? audioChannels,
    String? container,
    bool? audioOnly,
    bool? hardwareEncoder,
    bool? copyVideo,
    bool? copyAudio,
    BurnInSubtitle? burnInSubtitle,
    bool clearBurnInSubtitle = false,
    SubtitleMode? subtitleMode,
    SubtitleTextSize? subtitleTextSize,
    SubtitlePosition? subtitlePosition,
    bool? subtitleBackground,
  }) {
    return ExpertSettings(
      crf: crf ?? this.crf,
      bitrateMode: bitrateMode ?? this.bitrateMode,
      targetBitrateKbps: targetBitrateKbps ?? this.targetBitrateKbps,
      resolutionPreset: resolutionPreset ?? this.resolutionPreset,
      aspectRatio: aspectRatio ?? this.aspectRatio,
      fitMode: fitMode ?? this.fitMode,
      width: width ?? this.width,
      height: height ?? this.height,
      fps: fps ?? this.fps,
      videoCodec: videoCodec ?? this.videoCodec,
      audioBitrate: audioBitrate ?? this.audioBitrate,
      audioCodec: audioCodec ?? this.audioCodec,
      audioChannels: audioChannels ?? this.audioChannels,
      container: container ?? this.container,
      audioOnly: audioOnly ?? this.audioOnly,
      hardwareEncoder: hardwareEncoder ?? this.hardwareEncoder,
      copyVideo: copyVideo ?? this.copyVideo,
      copyAudio: copyAudio ?? this.copyAudio,
      burnInSubtitle: clearBurnInSubtitle
          ? null
          : burnInSubtitle ?? this.burnInSubtitle,
      subtitleMode: subtitleMode ?? this.subtitleMode,
      subtitleTextSize: subtitleTextSize ?? this.subtitleTextSize,
      subtitlePosition: subtitlePosition ?? this.subtitlePosition,
      subtitleBackground: subtitleBackground ?? this.subtitleBackground,
    );
  }
}
