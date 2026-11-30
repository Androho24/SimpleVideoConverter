// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_config.dart';
import 'ads_service.dart';
import 'native_ad_style.dart';
import 'preferences_service.dart';

/// Lädt eine NativeAd vor (z. B. beim Tap auf "Konvertieren") und übergibt sie
/// an den ersten konsumierenden NativeAdWidget. Dadurch hat die Anzeige während
/// der Navigator-Transition + FFmpeg-Setup einen Vorlauf von ein paar Sekunden.
///
/// Pro-User: Preload wird übersprungen.
/// Mehrfach-Aufrufe: idempotent (laufende oder fertige Loads werden nicht
/// dupliziert).
class NativeAdPreloader {
  /// Obergrenze für das Warten auf einen laufenden Preload. Schützt davor, dass
  /// ein ausbleibender Listener-Callback den Ad-Slot dauerhaft im Platzhalter
  /// stehen lässt (siehe [consume]).
  static const _preloadTimeout = Duration(seconds: 10);

  static Completer<NativeAd?>? _completer;

  /// Einheit des laufenden Preloads. Einzel- und Batch-Screen haben eigene,
  /// eine Werbung der einen darf nicht in der anderen landen.
  static String? _adUnitId;

  /// Startet einen Preload, falls noch keiner läuft oder bereitliegt.
  /// Fire-and-forget — der Aufrufer muss nicht warten.
  ///
  /// [brightness] ist das Theme zum Zeitpunkt des Preloads; der Style ist im
  /// geladenen Ad fest verdrahtet und lässt sich später nicht mehr ändern.
  /// [adUnitId]: Standard ist die Einheit des Einzel-Screens.
  static Future<void> preload(Brightness brightness, {String? adUnitId}) async {
    if (_completer != null) return;
    if (await PreferencesService.getIsPro()) return;
    final unit = adUnitId ?? AdConfig.nativeAdUnitId;

    final completer = Completer<NativeAd?>();
    _completer = completer;
    _adUnitId = unit;

    if (!await AdsService.waitUntilReady()) {
      if (!completer.isCompleted) completer.complete(null);
      return;
    }

    late final NativeAd ad;
    ad = NativeAd(
      adUnitId: unit,
      listener: NativeAdListener(
        onAdLoaded: (loadedAd) {
          if (!completer.isCompleted) completer.complete(loadedAd as NativeAd);
        },
        onAdFailedToLoad: (failedAd, _) {
          unawaited(failedAd.dispose());
          if (!completer.isCompleted) completer.complete(null);
        },
      ),
      request: const AdRequest(),
      nativeAdOptions: NativeAdOptions(
        videoOptions: VideoOptions(startMuted: true),
      ),
      nativeTemplateStyle: nativeAdTemplateStyle(brightness),
    );
    try {
      await ad.load();
    } catch (_) {
      await ad.dispose();
      if (!completer.isCompleted) completer.complete(null);
    }
  }

  /// Übergibt den Preload an den Aufrufer. Der Aufrufer übernimmt damit das
  /// Ownership und ist für `dispose()` zuständig.
  ///
  /// - `null`: kein Preload aktiv oder einer für eine andere Einheit (der
  ///   bleibt für seinen Screen liegen) → Widget muss selbst laden.
  /// - `Future<NativeAd?>`: entweder schon fertig (instant) oder noch in
  ///   flight. Auflösung zu `null` heißt: Load ist fehlgeschlagen oder hat
  ///   [_preloadTimeout] überschritten — in beiden Fällen lädt der Aufrufer
  ///   selbst weiter.
  static Future<NativeAd?>? consume({String? adUnitId}) {
    final completer = _completer;
    if (completer == null) return null;
    if (_adUnitId != (adUnitId ?? AdConfig.nativeAdUnitId)) return null;
    _completer = null;
    _adUnitId = null;

    var timedOut = false;
    final handOver = completer.future.timeout(
      _preloadTimeout,
      onTimeout: () {
        timedOut = true;
        return null;
      },
    );
    // Trudelt die Ad erst nach dem Timeout ein, hat sie keinen Besitzer mehr
    // und würde sonst als Leak liegen bleiben.
    unawaited(
      completer.future.then((ad) {
        if (timedOut && ad != null) unawaited(ad.dispose());
      }),
    );
    return handOver;
  }
}
