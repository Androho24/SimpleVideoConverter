// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'preferences_service.dart';

/// Entscheidet, ob der Willkommensdialog fällig ist. Er erscheint genau einmal
/// nach einer Neuinstallation, nie nach einem Update.
class WelcomeService {
  WelcomeService._();

  /// Merkt den Dialog vor, wenn dies der erste Start einer Neuinstallation
  /// ist.
  ///
  /// Muss vor `ThemeController.load` laufen: Das schreibt beim ersten Start
  /// Theme und Versionsstand, danach sieht jede Installation wie ein
  /// Bestand aus.
  ///
  /// Neuinstallation heißt: weder Versionsstand (geschrieben ab 2.1.0+28) noch
  /// Theme-Auswahl (ebenfalls ab +28 bei jedem Start) noch eine Einstellung
  /// aus einer älteren Version. Ein Android-Backup bringt diese Werte mit,
  /// ein neues Gerät mit wiederhergestellten Einstellungen zählt also als
  /// Bestand. Wer vor +28 installiert, aber nie etwas eingestellt oder
  /// konvertiert hat, bekommt den Dialog nach dem Update — für ihn ist die
  /// App ohnehin neu.
  ///
  /// Das Flag bleibt gesetzt, bis der Dialog gezeigt wurde. So holt der
  /// nächste normale Start ihn nach, wenn der erste Start über „Teilen“ kam.
  static Future<void> markPendingIfFreshInstall() async {
    final isFreshInstall =
        await PreferencesService.getLastVersionCode() == null &&
        await PreferencesService.getThemeMode() == null &&
        !await PreferencesService.hasLegacyPreferences();
    if (isFreshInstall) await PreferencesService.setWelcomePending(true);
  }

  static Future<bool> isPending() => PreferencesService.getWelcomePending();

  static Future<void> markShown() =>
      PreferencesService.setWelcomePending(false);
}
