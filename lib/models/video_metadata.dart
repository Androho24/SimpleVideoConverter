// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

class VideoMetadata {
  final int durationMs;

  /// Sichtbare Breite nach Rotation, auf quadratische Pixel normiert.
  final int width;

  /// Sichtbare Höhe nach Rotation, auf quadratische Pixel normiert.
  final int height;

  final int audioChannels; // 0 = unbekannt, ≥3 = Surround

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
    this.hasAudio = true,
    this.hdrTransfer,
    this.videoCodec,
    this.audioCodec,
    this.videoBitrateBps = 0,
    this.audioBitrateBps = 0,
    this.isRotated = false,
    this.startTimeSec = 0,
  });
}
