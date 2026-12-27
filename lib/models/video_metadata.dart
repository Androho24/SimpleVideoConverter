// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:math';

import 'audio_track.dart';

class VideoMetadata {
  final int durationMs;

  /// Sichtbare Breite nach Rotation, auf quadratische Pixel normiert.
  final int width;

  /// Sichtbare Höhe nach Rotation, auf quadratische Pixel normiert.
  final int height;

  /// Kanäle der gewählten Tonspur, 0 = unbekannt, ≥3 = Surround. Bei allen
  /// Spuren die kleinste Zahl, damit keine hochgemischt wird.
  final int audioChannels;

  /// Alle Tonspuren der Datei in ihrer Reihenfolge. Leer heißt nur, dass
  /// niemand sie gelesen hat; ob es Ton gibt, sagt [hasAudio].
  final List<AudioTrack> audioTracks;

  /// Welche Tonspur in die Ausgabe kommt: Position in [audioTracks],
  /// [allAudioTracks] oder null, solange es nichts zu wählen gibt. Setzen nur
  /// über [withAudioTrack], das [audioCodec], [audioChannels] und
  /// [audioBitrateBps] nachzieht.
  final int? selectedAudioTrack;
  static const allAudioTracks = -1;

  /// Position der ersten Text-Untertitelspur unter den Untertitelspuren, null
  /// = keine. Siehe `FfmpegCodecOptions.sourceSubtitleMap`.
  final int? textSubtitleTrack;

  /// Hat die Datei eine Tonspur? „Nur Audio“ scheitert sonst in FFmpeg
  /// („Output file does not contain any stream“). Standard true: Lieber
  /// FFmpeg scheitern lassen als ein Video mit Ton fälschlich ablehnen.
  final bool hasAudio;

  /// Transferfunktion einer HDR-Quelle (`arib-std-b67` = HLG, `smpte2084` = PQ),
  /// sonst null. Braucht Tonemapping, sonst wird die Ausgabe flau.
  final String? hdrTransfer;

  bool get isHdr => hdrTransfer != null;

  /// Codecs der Spuren mit FFprobes Namen (`hevc`, `aac`), null = unbekannt.
  /// Nur für das Kopieren ohne Neukodierung, siehe `StreamCopy`.
  final String? videoCodec;
  final String? audioCodec;

  /// Bitraten der Spuren in bit/s, 0 = unbekannt.
  final int videoBitrateBps;
  final int audioBitrateBps;

  /// Liegt das Bild gedreht in der Datei (Drehhinweis statt gedrehter Pixel)?
  final bool isRotated;

  /// Erster Zeitstempel der Datei in Sekunden, meist 0.
  final double startTimeSec;

  const VideoMetadata({
    required this.durationMs,
    required this.width,
    required this.height,
    this.audioChannels = 0,
    this.audioTracks = const [],
    this.selectedAudioTrack,
    this.textSubtitleTrack,
    this.hasAudio = true,
    this.hdrTransfer,
    this.videoCodec,
    this.audioCodec,
    this.videoBitrateBps = 0,
    this.audioBitrateBps = 0,
    this.isRotated = false,
    this.startTimeSec = 0,
  });

  bool get hasSeveralAudioTracks => audioTracks.length > 1;

  bool get keepsAllAudioTracks =>
      hasSeveralAudioTracks && selectedAudioTrack == allAudioTracks;

  /// Die als Standard markierte Spur, sonst die erste. FFmpegs eigene Wahl
  /// nähme ohne Markierung die mit den meisten Kanälen, beim Kopieren galt
  /// immer die erste: Dasselbe Video ergab je nach Einstellung eine andere
  /// Sprache.
  int get defaultAudioTrack =>
      max(0, audioTracks.indexWhere((track) => track.isDefault));

  /// Tonspuren in der Ausgabe.
  int get outputAudioTrackCount => keepsAllAudioTracks ? audioTracks.length : 1;

  /// Codecs der Tonspuren, die in die Ausgabe kommen.
  Set<String?> get outputAudioCodecs => keepsAllAudioTracks
      ? {for (final track in audioTracks) track.codec}
      : {audioCodec};

  /// Dieselben Metadaten mit anderer Tonspur; [selection] wie
  /// [selectedAudioTrack], null oder unbekannt = [defaultAudioTrack]. Liefert
  /// dasselbe Objekt, wenn sich nichts ändert: Ein neues gilt in
  /// `ExpertControls` als neues Video.
  VideoMetadata withAudioTrack(int? selection) {
    if (!hasSeveralAudioTracks) return this;
    final all = selection == allAudioTracks;
    final index =
        selection != null && selection >= 0 && selection < audioTracks.length
        ? selection
        : defaultAudioTrack;
    final resolved = all ? allAudioTracks : index;
    if (resolved == selectedAudioTrack) return this;
    final track = audioTracks[index];
    return VideoMetadata(
      durationMs: durationMs,
      width: width,
      height: height,
      audioChannels: all
          ? audioTracks.map((track) => track.channels).reduce(min)
          : track.channels,
      audioTracks: audioTracks,
      selectedAudioTrack: resolved,
      textSubtitleTrack: textSubtitleTrack,
      hasAudio: hasAudio,
      hdrTransfer: hdrTransfer,
      videoCodec: videoCodec,
      audioCodec: track.codec,
      videoBitrateBps: videoBitrateBps,
      audioBitrateBps: track.bitrateBps,
      isRotated: isRotated,
      startTimeSec: startTimeSec,
    );
  }

  /// „Nur Audio“ schreibt Dateien mit genau einer Tonspur.
  VideoMetadata get forAudioOnly =>
      keepsAllAudioTracks ? withAudioTrack(null) : this;
}
