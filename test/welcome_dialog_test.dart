// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:simple_video_converter/l10n/app_localizations.dart';
import 'package:simple_video_converter/widgets/welcome_dialog.dart';

void main() {
  Future<void> openDialog(WidgetTester tester, Locale locale) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: locale,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => showWelcomeDialog(context),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('names the real button labels in the intro', (tester) async {
    await openDialog(tester, const Locale('de'));

    expect(find.text('Willkommen beim Video Konverter'), findsOneWidget);
    expect(find.textContaining('Tippe auf „Video auswählen“'), findsOneWidget);
    expect(find.textContaining('dann „Konvertieren“'), findsOneWidget);
  });

  testWidgets('shows the three feature rows', (tester) async {
    await openDialog(tester, const Locale('en'));

    expect(find.text('Multiple videos at once'), findsOneWidget);
    expect(find.text('Straight from your gallery'), findsOneWidget);
    expect(find.text('Expert mode'), findsOneWidget);
  });

  testWidgets('the button closes the dialog', (tester) async {
    await openDialog(tester, const Locale('en'));

    await tester.tap(find.text("Let's go"));
    await tester.pumpAndSettle();

    expect(find.byType(WelcomeDialog), findsNothing);
  });

  testWidgets('lays out in every language on a small phone', (tester) async {
    tester.view.physicalSize = const Size(720, 1280);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    for (final locale in AppLocalizations.supportedLocales) {
      await openDialog(tester, locale);
      expect(tester.takeException(), isNull, reason: '$locale');
      expect(find.byType(FilledButton).hitTestable(), findsOneWidget);
      await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();
    }
  });

  testWidgets('keeps the button reachable with large text', (tester) async {
    tester.view.physicalSize = const Size(720, 1280);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await openDialog(tester, const Locale('de'));

    expect(tester.takeException(), isNull);
    await tester.tap(find.text("Los geht's"));
    await tester.pumpAndSettle();
    expect(find.byType(WelcomeDialog), findsNothing);
  });
}
