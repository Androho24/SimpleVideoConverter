// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../l10n/app_localizations.dart';
import '../services/ad_config.dart';
import '../services/ad_refresh_schedule.dart';
import '../services/ads_service.dart';
import '../services/native_ad_preloader.dart';
import '../services/native_ad_style.dart';
import '../services/preferences_service.dart';

enum _AdState { loading, loaded, failed }

class NativeAdWidget extends StatefulWidget {
  /// AdMob-Einheit; null = die des Einzel-Screens ([AdConfig.nativeAdUnitId]).
  final String? adUnitId;

  /// Lädt nach so viel sichtbarer Zeit eine neue Werbung (siehe
  /// [AdRefreshSchedule]), null = nie. Nur der Batch-Screen nutzt das.
  final Duration? refreshAfter;

  const NativeAdWidget({super.key, this.adUnitId, this.refreshAfter});

  @override
  State<NativeAdWidget> createState() => _NativeAdWidgetState();
}

class _NativeAdWidgetState extends State<NativeAdWidget> {
  NativeAd? _nativeAd;
  _AdState _adState = _AdState.loading;
  bool _isPro = false;

  // Neuladen: Die neue Werbung lädt im Hintergrund und ersetzt die alte erst,
  // wenn sie da ist — kein Platzhalter zwischendurch. Scheitert sie, bleibt
  // die alte stehen.
  Timer? _refreshTicker;
  AdRefreshSchedule? _schedule;
  NativeAd? _pendingAd;

  String get _adUnitId => widget.adUnitId ?? AdConfig.nativeAdUnitId;

  @override
  void initState() {
    super.initState();
    _initAd();
  }

  @override
  void didUpdateWidget(NativeAdWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.refreshAfter != oldWidget.refreshAfter) _updateRefreshTicker();
  }

  Future<void> _initAd() async {
    final isPro = await PreferencesService.getIsPro();
    if (!mounted) return;
    setState(() => _isPro = isPro);
    if (isPro) return;
    _updateRefreshTicker();

    // Preloaded Ad konsumieren, falls vorhanden — spart die Ladezeit beim
    // Öffnen des Conversion-Screens.
    final preloadFuture = NativeAdPreloader.consume(adUnitId: _adUnitId);
    if (preloadFuture != null) {
      final preloadedAd = await preloadFuture;
      if (!mounted) {
        if (preloadedAd != null) unawaited(preloadedAd.dispose());
        return;
      }
      if (preloadedAd != null) {
        setState(() {
          _nativeAd = preloadedAd;
          _adState = _AdState.loaded;
        });
        return;
      }
      // Preload ist fehlgeschlagen → eigenen Load anstoßen.
    }
    await _loadAd();
  }

  @override
  void dispose() {
    _refreshTicker?.cancel();
    final ad = _nativeAd;
    if (ad != null) unawaited(ad.dispose());
    final pending = _pendingAd;
    if (pending != null) unawaited(pending.dispose());
    super.dispose();
  }

  /// Startet oder stoppt die Sekundenzählung passend zu [refreshAfter]. Der
  /// Batch-Screen schaltet sie am Ende ab, die letzte Werbung bleibt stehen.
  void _updateRefreshTicker() {
    final after = widget.refreshAfter;
    if (after == null || _isPro) {
      _refreshTicker?.cancel();
      _refreshTicker = null;
      _schedule = null;
      return;
    }
    _schedule = AdRefreshSchedule(afterSeconds: after.inSeconds);
    _refreshTicker ??= Timer.periodic(const Duration(seconds: 1), _onTick);
  }

  void _onTick(Timer _) {
    final schedule = _schedule;
    // Erst zählen, wenn die erste Werbung entschieden ist, und nicht während
    // ein Neuladen läuft.
    if (schedule == null ||
        !mounted ||
        _adState == _AdState.loading ||
        _pendingAd != null) {
      return;
    }
    if (schedule.tick(visible: _isVisible)) {
      schedule.reset();
      unawaited(_refreshAd());
    }
  }

  /// Vordergrund und kein Dialog bzw. kein anderer Screen darüber.
  bool get _isVisible =>
      WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed &&
      (ModalRoute.isCurrentOf(context) ?? true);

  Future<void> _refreshAd() async {
    if (!await AdsService.waitUntilReady() || !mounted) return;
    final brightness = Theme.of(context).brightness;
    final ad = _createAd(
      brightness,
      onLoaded: (loaded) {
        _pendingAd = null;
        if (!mounted) {
          unawaited(loaded.dispose());
          return;
        }
        final old = _nativeAd;
        setState(() {
          _nativeAd = loaded;
          _adState = _AdState.loaded;
        });
        // Erst nach dem Frame freigeben, in dem die neue AdWidget die alte
        // ersetzt hat — sonst hängt die alte noch im Baum.
        if (old != null) {
          WidgetsBinding.instance.addPostFrameCallback(
            (_) => unawaited(old.dispose()),
          );
        }
        _schedule?.reset();
      },
      onFailed: () {
        _pendingAd = null;
        _schedule?.reset();
      },
    );
    _pendingAd = ad;
    try {
      await ad.load();
    } catch (_) {
      if (_pendingAd == ad) _pendingAd = null;
      await ad.dispose();
    }
  }

  NativeAd _createAd(
    Brightness brightness, {
    required ValueChanged<NativeAd> onLoaded,
    required VoidCallback onFailed,
  }) => NativeAd(
    adUnitId: _adUnitId,
    listener: NativeAdListener(
      onAdLoaded: (loadedAd) => onLoaded(loadedAd as NativeAd),
      onAdFailedToLoad: (failedAd, _) {
        unawaited(failedAd.dispose());
        onFailed();
      },
    ),
    request: const AdRequest(),
    nativeAdOptions: NativeAdOptions(
      videoOptions: VideoOptions(startMuted: true),
    ),
    nativeTemplateStyle: nativeAdTemplateStyle(brightness),
  );

  Future<void> _loadAd() async {
    // Erste Werbung dieses Screens: Hier erscheint beim ersten Konvertieren
    // der Consent-Dialog (statt direkt nach der Installation).
    if (!await AdsService.waitUntilReady(askConsent: true)) {
      if (mounted) setState(() => _adState = _AdState.failed);
      return;
    }
    if (!mounted) return;
    final brightness = Theme.of(context).brightness;

    final ad = _createAd(
      brightness,
      onLoaded: (loadedAd) {
        if (!mounted) {
          unawaited(loadedAd.dispose());
          return;
        }
        setState(() {
          _nativeAd = loadedAd;
          _adState = _AdState.loaded;
        });
      },
      onFailed: () {
        if (!mounted) return;
        setState(() {
          _nativeAd = null;
          _adState = _AdState.failed;
        });
      },
    );
    _nativeAd = ad;
    try {
      await ad.load();
    } catch (_) {
      await ad.dispose();
      if (mounted) {
        setState(() {
          _nativeAd = null;
          _adState = _AdState.failed;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isPro) return const SizedBox.shrink();
    return switch (_adState) {
      // Eigener Key je Werbung: Beim Neuladen entsteht eine neue
      // Plattform-Ansicht, statt die alte umzuhängen.
      _AdState.loaded => AdWidget(key: ObjectKey(_nativeAd), ad: _nativeAd!),
      _AdState.loading => _buildPlaceholder(context),
      _AdState.failed => _buildPlaceholder(context),
    };
  }

  Widget _buildPlaceholder(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Container(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.ad_units,
              size: 48,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 8),
            Text(
              _adState == _AdState.loading ? l.adLoading : '',
              style: TextStyle(color: Theme.of(context).colorScheme.outline),
            ),
          ],
        ),
      ),
    );
  }
}
