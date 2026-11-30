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

  const VideoMetadata({
    required this.durationMs,
    required this.width,
    required this.height,
    this.audioChannels = 0,
    this.hasAudio = true,
    this.hdrTransfer,
  });
}
