// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

/// Wann eine Native-Ad neu geladen wird: nach [afterSeconds] Sekunden, in
/// denen sie wirklich zu sehen war. Zeit im Hintergrund oder unter einem
/// Dialog zählt nicht — eine nie gesehene Einblendung wäre für AdMob
/// ungültiger Traffic.
///
/// Wird einmal pro Sekunde mit [tick] gefüttert; ohne eigene Uhr, damit es
/// sich ohne Timer testen lässt.
class AdRefreshSchedule {
  final int afterSeconds;
  int _visibleSeconds = 0;

  AdRefreshSchedule({required this.afterSeconds});

  int get visibleSeconds => _visibleSeconds;

  /// Eine Sekunde ist vergangen. Ergebnis: jetzt neu laden.
  bool tick({required bool visible}) {
    if (!visible) return false;
    _visibleSeconds++;
    return _visibleSeconds >= afterSeconds;
  }

  /// Nach jedem Ladeversuch, egal ob neu oder gescheitert: Die nächste
  /// Werbung kommt wieder erst nach [afterSeconds] sichtbaren Sekunden.
  void reset() => _visibleSeconds = 0;
}
