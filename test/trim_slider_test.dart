// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:simple_video_converter/l10n/app_localizations.dart';
import 'package:simple_video_converter/models/video_metadata.dart';
import 'package:simple_video_converter/widgets/trim_slider.dart';

void main() {
  const metadata = VideoMetadata(durationMs: 60000, width: 1920, height: 1080);

  Future<List<RangeValues>> pumpSlider(
    WidgetTester tester, {
    double start = 0.25,
    double end = 0.75,
    Future<int?> Function()? readPositionMs,
    int? copyStartMs,
    Locale locale = const Locale('en'),
    double width = 360,
  }) async {
    final changes = <RangeValues>[];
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
        home: Scaffold(
          body: SizedBox(
            width: width,
            child: TrimSlider(
              trimStart: start,
              trimEnd: end,
              isConverting: false,
              metadata: metadata,
              readPositionMs: readPositionMs,
              copyStartMs: copyStartMs,
              onChanged: changes.add,
            ),
          ),
        ),
      ),
    );
    return changes;
  }

  testWidgets('shows times with tenths', (tester) async {
    await pumpSlider(tester);
    expect(find.text('Start: 0:15.0'), findsOneWidget);
    expect(find.text('End: 0:45.0'), findsOneWidget);
  });

  testWidgets('shows the keyframe a copied video starts at', (tester) async {
    const hint = ValueKey('trim_copy_start_hint');
    await pumpSlider(tester, copyStartMs: 10010);
    expect(find.byKey(hint), findsOneWidget);
    expect(find.textContaining('0:10.0'), findsOneWidget);

    // Der Start liegt schon auf dem Keyframe.
    await pumpSlider(tester, copyStartMs: 14990);
    expect(find.byKey(hint), findsNothing);
  });

  testWidgets('uses the decimal comma in German', (tester) async {
    await pumpSlider(tester, locale: const Locale('de'));
    expect(find.text('Anfang: 0:15,0'), findsOneWidget);
  });

  testWidgets('arrows move the start and end handle by 0.1 s', (tester) async {
    final changes = await pumpSlider(tester);
    await tester.tap(find.byTooltip('0.1 s earlier').first);
    await tester.tap(find.byTooltip('0.1 s later').last);
    expect(changes, hasLength(2));
    expect(changes[0].start * 60000, closeTo(14900, 0.5));
    expect(changes[0].end, 0.75);
    expect(changes[1].start, 0.25);
    expect(changes[1].end * 60000, closeTo(45100, 0.5));
  });

  testWidgets('hides the "here" buttons without a preview', (tester) async {
    await pumpSlider(tester);
    expect(find.byTooltip('Start here'), findsNothing);
    expect(find.byTooltip('End here'), findsNothing);
  });

  testWidgets('"Start here" takes the player position', (tester) async {
    final changes = await pumpSlider(tester, readPositionMs: () async => 20000);
    await tester.tap(find.byTooltip('Start here'));
    await tester.pump();
    expect(changes, hasLength(1));
    expect(changes.single.start * 60000, closeTo(20000, 0.5));
    expect(changes.single.end, 0.75);
  });

  testWidgets('"End here" before the start restarts the range at zero', (
    tester,
  ) async {
    final changes = await pumpSlider(tester, readPositionMs: () async => 5000);
    await tester.tap(find.byTooltip('End here'));
    await tester.pump();
    expect(changes.single.start, 0);
    expect(changes.single.end * 60000, closeTo(5000, 0.5));
  });

  testWidgets('keeps the time axis left to right in Arabic', (tester) async {
    final changes = await pumpSlider(
      tester,
      locale: const Locale('ar'),
      readPositionMs: () async => 20000,
    );
    // Links auf der Achse liegt der Anfang, der Tipp dort bewegt ihn.
    final slider = tester.getRect(find.byType(RangeSlider));
    await tester.tapAt(slider.centerLeft + const Offset(40, 0));
    await tester.pump();
    expect(changes.single.start, lessThan(0.25));
    expect(changes.single.end, 0.75);
    // Der linke Scheren-Knopf setzt den Anfang.
    final scissors = find.byIcon(Icons.content_cut);
    expect(
      tester.getCenter(scissors.first).dx,
      lessThan(tester.getCenter(scissors.last).dx),
    );
    expect(
      Directionality.of(tester.element(find.byType(TrimSlider))),
      TextDirection.rtl,
    );
  });

  testWidgets('fits 320 dp in every app language', (tester) async {
    for (final locale in AppLocalizations.supportedLocales) {
      await pumpSlider(
        tester,
        locale: locale,
        width: 320,
        readPositionMs: () async => 0,
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: '$locale');
    }
  });
}
