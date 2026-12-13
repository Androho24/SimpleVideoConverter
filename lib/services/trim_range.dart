// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

/// Trim-Bereich als Anteil der Videolänge (0.0–1.0), so wie ihn der
/// ConverterScreen hält und in Sekunden für FFmpeg umrechnet.
///
/// Die Griffe werden hier in ganzen Millisekunden bewegt und erst am Ende
/// zurück in Anteile gerechnet: Sonst landet ein Griff nach einem
/// Feinschritt auf z. B. 12299,999 ms und die Anzeige springt auf „12,2“.
class TrimRange {
  const TrimRange(this.start, this.end);

  final double start;
  final double end;

  /// Schrittweite der Feinschritt-Knöpfe.
  static const int nudgeStepMs = 100;

  /// Kürzester Ausschnitt, den die Knöpfe zulassen. Ein leerer Bereich
  /// (Start = Ende) ließe FFmpeg eine Datei ohne Frames schreiben.
  static const int minLengthMs = 100;

  int startMs(int durationMs) => (start * durationMs).round();
  int endMs(int durationMs) => (end * durationMs).round();

  /// „Start hier“: Liegt die Position hinter dem Ende (oder zu nah davor),
  /// beginnt ab dort ein neuer Bereich bis zum Videoende — ein stillschweigend
  /// abgeschnittener Startpunkt wäre nicht der, den man gerade angesehen hat.
  TrimRange withStartAt(int positionMs, int durationMs) {
    if (durationMs <= minLengthMs) return this;
    final pos = positionMs.clamp(0, durationMs - minLengthMs);
    final e = endMs(durationMs);
    if (pos <= e - minLengthMs) return _fromMs(pos, e, durationMs);
    return _fromMs(pos, durationMs, durationMs);
  }

  /// „Ende hier“: Liegt die Position vor dem Start (oder zu nah dahinter),
  /// reicht der Bereich ab Videoanfang bis hier — Gegenstück zu [withStartAt].
  TrimRange withEndAt(int positionMs, int durationMs) {
    if (durationMs <= minLengthMs) return this;
    final pos = positionMs.clamp(minLengthMs, durationMs);
    final s = startMs(durationMs);
    if (pos >= s + minLengthMs) return _fromMs(s, pos, durationMs);
    return _fromMs(0, pos, durationMs);
  }

  /// Verschiebt den Start um [deltaMs]; er bleibt mindestens [minLengthMs]
  /// vor dem Ende und schiebt das Ende nie mit.
  TrimRange nudgeStart(int deltaMs, int durationMs) {
    if (durationMs <= minLengthMs) return this;
    final e = endMs(durationMs);
    final upper = (e - minLengthMs).clamp(0, durationMs);
    final s = (startMs(durationMs) + deltaMs).clamp(0, upper);
    return _fromMs(s, e, durationMs);
  }

  /// Verschiebt das Ende um [deltaMs]; es bleibt mindestens [minLengthMs]
  /// hinter dem Start und schiebt den Start nie mit.
  TrimRange nudgeEnd(int deltaMs, int durationMs) {
    if (durationMs <= minLengthMs) return this;
    final s = startMs(durationMs);
    final lower = (s + minLengthMs).clamp(0, durationMs);
    final e = (endMs(durationMs) + deltaMs).clamp(lower, durationMs);
    return _fromMs(s, e, durationMs);
  }

  static TrimRange _fromMs(int startMs, int endMs, int durationMs) =>
      TrimRange(startMs / durationMs, endMs / durationMs);

  /// Zeit mit Zehntelsekunden: `m:ss.d`, ab einer Stunde Videolänge
  /// `h:mm:ss.d` — so bleiben Start und Ende eines Videos gleich breit.
  /// Zehntel werden abgeschnitten, nicht gerundet, damit 59,96 s nicht als
  /// „0:60.0“ erscheint.
  static String format(
    int ms, {
    required int durationMs,
    String decimalSeparator = '.',
  }) {
    final safe = ms < 0 ? 0 : ms;
    final tenths = (safe % 1000) ~/ 100;
    final totalSeconds = safe ~/ 1000;
    final secs = (totalSeconds % 60).toString().padLeft(2, '0');
    final fraction = '$decimalSeparator$tenths';
    if (durationMs >= 3600000) {
      final hours = totalSeconds ~/ 3600;
      final minutes = ((totalSeconds % 3600) ~/ 60).toString().padLeft(2, '0');
      return '$hours:$minutes:$secs$fraction';
    }
    return '${totalSeconds ~/ 60}:$secs$fraction';
  }

  @override
  bool operator ==(Object other) =>
      other is TrimRange && other.start == start && other.end == end;

  @override
  int get hashCode => Object.hash(start, end);

  @override
  String toString() => 'TrimRange($start, $end)';
}
