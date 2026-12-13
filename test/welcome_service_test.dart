// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_video_converter/services/welcome_service.dart';

void main() {
  group('markPendingIfFreshInstall', () {
    test('marks the dialog on a fresh install', () async {
      SharedPreferences.setMockInitialValues({});

      await WelcomeService.markPendingIfFreshInstall();

      expect(await WelcomeService.isPending(), isTrue);
    });

    test(
      'skips an update from a version that stored its version code',
      () async {
        SharedPreferences.setMockInitialValues({
          'lastVersionCode': 40,
          'themeMode': 'system',
        });

        await WelcomeService.markPendingIfFreshInstall();

        expect(await WelcomeService.isPending(), isFalse);
      },
    );

    test('skips an install that already chose a theme', () async {
      SharedPreferences.setMockInitialValues({'themeMode': 'dark'});

      await WelcomeService.markPendingIfFreshInstall();

      expect(await WelcomeService.isPending(), isFalse);
    });

    test('skips settings from an old version or a restored backup', () async {
      SharedPreferences.setMockInitialValues({'conversionCount': 3});

      await WelcomeService.markPendingIfFreshInstall();

      expect(await WelcomeService.isPending(), isFalse);
    });

    test('keeps the dialog pending across starts until it was shown', () async {
      SharedPreferences.setMockInitialValues({});
      await WelcomeService.markPendingIfFreshInstall();

      // Zweiter Start: ThemeController hat inzwischen Theme und Version
      // geschrieben, die Installation gilt nicht mehr als neu.
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('themeMode', 'system');
      await prefs.setInt('lastVersionCode', 41);
      await WelcomeService.markPendingIfFreshInstall();
      expect(await WelcomeService.isPending(), isTrue);

      await WelcomeService.markShown();
      await WelcomeService.markPendingIfFreshInstall();
      expect(await WelcomeService.isPending(), isFalse);
    });
  });
}
