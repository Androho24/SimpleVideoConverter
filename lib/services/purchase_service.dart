// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'ads_service.dart';
import 'preferences_service.dart';

class PurchaseService {
  static const _productId = 'remove_ads';

  static final _isProController = StreamController<bool>.broadcast();
  static Stream<bool> get isProStream => _isProController.stream;

  static final _errorController = StreamController<String>.broadcast();

  /// Feuert eine Fehlermeldung bei fehlgeschlagenem Kauf.
  static Stream<String> get errorStream => _errorController.stream;

  static StreamSubscription<List<PurchaseDetails>>? _subscription;
  static ProductDetails? _productDetails;
  static final _restoredProductIds = <String>{};

  /// Geladener Preis aus dem Play Store, z.B. "0,99 €". Bis zum Laden: "–".
  static String get price => _productDetails?.price ?? '–';

  // ---------------------------------------------------------------------------
  // Initialisierung
  // ---------------------------------------------------------------------------

  static Future<void> initialize() async {
    _subscription = InAppPurchase.instance.purchaseStream.listen(
      _handlePurchaseUpdate,
      onError: (error) => debugPrint('PurchaseService: Stream-Fehler: $error'),
    );
    await _loadProductDetails();
    try {
      await InAppPurchase.instance.restorePurchases();
      unawaited(_verifyPurchaseStatus());
    } catch (_) {
      // Play Store nicht erreichbar → lokaler isPro-Status bleibt unverändert
    }
  }

  // ---------------------------------------------------------------------------
  // Verbindung
  // ---------------------------------------------------------------------------

  /// Fehlercode des Plugins, wenn sein nativer BillingClient `null` ist.
  static const _clientUnsetCode = 'UNAVAILABLE';

  /// Führt [action] aus und verbindet bei „BillingClient is unset“ einmal neu.
  ///
  /// Der Flutter-Engine ist gecacht und überlebt die MainActivity. Verlässt man
  /// die App mit „Zurück“, ruft in_app_purchase_android in
  /// `onDetachedFromActivity` `endConnection()` auf und setzt seinen nativen
  /// BillingClient auf null. Beim Wiederöffnen hängt sich derselbe Engine an,
  /// `main()` und [initialize] laufen nicht erneut, und die Dart-Seite des
  /// Plugins hält sich weiter für verbunden. Jeder Aufruf wirft dann
  /// `PlatformException(UNAVAILABLE)`; neu verbunden wird nur bei
  /// `serviceDisconnected`, nicht bei dieser Exception (0.5.2–0.5.5 geprüft).
  /// Kauf und Wiederherstellen gingen bis zum nächsten Prozessstart nicht.
  ///
  /// `setBillingChoice` ist der einzige öffentliche Weg, der eine Verbindung
  /// erzwingt: endConnection (bei null ein No-op) und startConnection, die
  /// einen neuen nativen Client anlegt.
  static Future<T> _withReconnect<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on PlatformException catch (e) {
      if (e.code != _clientUnsetCode ||
          defaultTargetPlatform != TargetPlatform.android) {
        rethrow;
      }
      debugPrint('PurchaseService: BillingClient weg, verbinde neu');
      await InAppPurchase.instance
          .getPlatformAddition<InAppPurchaseAndroidPlatformAddition>()
          .setBillingChoice(BillingChoiceMode.playBillingOnly);
      return action();
    }
  }

  static Future<void> _loadProductDetails() async {
    try {
      final available = await _withReconnect(
        InAppPurchase.instance.isAvailable,
      );
      if (!available) return;

      final response = await _withReconnect(
        () => InAppPurchase.instance.queryProductDetails({_productId}),
      );
      if (response.productDetails.isNotEmpty) {
        _productDetails = response.productDetails.first;
      }
    } catch (e) {
      debugPrint(
        'PurchaseService: Produktdetails konnten nicht geladen werden: $e',
      );
    }
  }

  // ---------------------------------------------------------------------------
  // Kauf-Aktionen
  // ---------------------------------------------------------------------------

  static Future<void> buyRemoveAds() async {
    try {
      if (_productDetails == null) {
        await _loadProductDetails();
        if (_productDetails == null) {
          _errorController.add('product unavailable');
          return;
        }
      }
      final param = PurchaseParam(productDetails: _productDetails!);
      await _withReconnect(
        () => InAppPurchase.instance.buyNonConsumable(purchaseParam: param),
      );
    } catch (e) {
      // Verbindungsfehler (z. B. „BillingClient is unset") werfen synchron —
      // abfangen, damit kein fataler Crash entsteht. Eigentliche Kauf-Fehler
      // kommen ohnehin über den purchaseStream (_handlePurchaseUpdate).
      debugPrint('PurchaseService: buyRemoveAds fehlgeschlagen: $e');
      _errorController.add(e.toString());
    }
  }

  /// Stellt frühere Käufe wieder her. Gibt `false` zurück, wenn der Billing-Dienst
  /// nicht erreichbar ist (z. B. „BillingClient is unset / not connected") — der
  /// Aufrufer kann dann eine Fehlermeldung anzeigen. Wirft bewusst nicht, damit
  /// ein nicht verbundener BillingClient keinen (fatalen) Crash auslöst.
  static Future<bool> restorePurchases() async {
    try {
      await _withReconnect(InAppPurchase.instance.restorePurchases);
      return true;
    } catch (e) {
      debugPrint('PurchaseService: restorePurchases fehlgeschlagen: $e');
      return false;
    }
  }

  // ---------------------------------------------------------------------------
  // Kauf-Ergebnis verarbeiten
  // ---------------------------------------------------------------------------

  static void _handlePurchaseUpdate(List<PurchaseDetails> purchases) {
    for (final purchase in purchases) {
      if (purchase.productID != _productId) continue;

      if (purchase.status == PurchaseStatus.purchased ||
          purchase.status == PurchaseStatus.restored) {
        _restoredProductIds.add(purchase.productID);
        // Pro schaltet Analytics und Crashlytics aus; nativ liest das erst
        // nach dem Speichern den neuen Status.
        PreferencesService.setIsPro(
          true,
        ).then((_) => AdsService.applyConsentMode());
        _isProController.add(true);
        debugPrint('PurchaseService: Pro-Version aktiviert');
      } else if (purchase.status == PurchaseStatus.error) {
        final msg = purchase.error?.message ?? 'Unbekannter Fehler';
        debugPrint('PurchaseService: Kauf fehlgeschlagen: $msg');
        _errorController.add(msg);
      }

      // PFLICHT: completePurchase() aufrufen, sonst wird nach 3 Tagen rückerstattet
      if (purchase.pendingCompletePurchase) {
        InAppPurchase.instance.completePurchase(purchase);
      }
    }
  }

  static Future<void> _verifyPurchaseStatus() async {
    await Future.delayed(const Duration(milliseconds: 1500));
    final wasPro = await PreferencesService.getIsPro();
    if (wasPro && !_restoredProductIds.contains(_productId)) {
      await PreferencesService.setIsPro(false);
      await AdsService.applyConsentMode();
      _isProController.add(false);
      debugPrint(
        'PurchaseService: Kauf nicht mehr aktiv – Pro-Status aufgehoben',
      );
    }
  }

  static void dispose() {
    _subscription?.cancel();
  }
}
