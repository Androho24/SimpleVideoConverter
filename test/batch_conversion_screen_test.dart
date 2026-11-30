// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_video_converter/l10n/app_localizations.dart';
import 'package:simple_video_converter/models/batch_video.dart';
import 'package:simple_video_converter/models/expert_settings.dart';
import 'package:simple_video_converter/models/quality_option.dart';
import 'package:simple_video_converter/models/video_metadata.dart';
import 'package:simple_video_converter/screens/batch_conversion_screen.dart';
import 'package:simple_video_converter/services/batch_conversion_controller.dart';
import 'package:simple_video_converter/services/conversion_job_builder.dart';

import 'support/fake_batch_platform.dart';

const _meta = VideoMetadata(durationMs: 10000, width: 1920, height: 1080);

void main() {
  final navigator = GlobalKey<NavigatorState>();
  late FakeBatchPlatform platform;
  late BatchConversionController controller;

  setUp(() {
    platform = FakeBatchPlatform();
    controller = BatchConversionController(
      videos: const [
        BatchVideo(
          source: 'content://media/a',
          displayName: 'Urlaub.mp4',
          trashUri: 'trash://a',
          metadata: _meta,
        ),
        BatchVideo(
          source: '/cache/id/Feier.mov',
          displayName: 'Feier.mov',
          metadata: _meta,
        ),
      ],
      expertMode: false,
      expert: const ExpertSettings(),
      normal: NormalConversionSettings(
        quality: qualityOptions[9],
        videoCodec: 'h264',
      ),
      convertedPrefix: 'converted_',
      platform: platform,
    );
  });

  Widget subject() => MaterialApp(
    locale: const Locale('en'),
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    navigatorKey: navigator,
    home: const Scaffold(body: Text('home')),
  );

  /// Über der Hauptansicht geöffnet wie in der App, damit der Abbruch eine
  /// Route zum Zurückkehren hat.
  Future<void> open(WidgetTester tester, {bool showAd = false}) async {
    await tester.pumpWidget(subject());
    navigator.currentState!.push(
      MaterialPageRoute<void>(
        builder: (_) =>
            BatchConversionScreen(controller: controller, showAd: showAd),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  }

  /// Ohne pumpAndSettle: Der Kreis eines Videos ohne Fortschritt dreht
  /// endlos.
  Future<void> settle(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  }

  /// Der Controller legt pro Video einen Ordner mit echtem Datei-IO an, das
  /// in der Fake-Zeit von testWidgets nicht weiterkommt.
  Future<void> waitFor(WidgetTester tester, bool Function() condition) async {
    // Abwechselnd: echte Zeit für das Datei-IO, Pumpen für die Fortsetzungen
    // des Controllers, die in der Fake-Zone von testWidgets laufen.
    for (var i = 0; i < 500 && !condition(); i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 2)),
      );
      await tester.pump();
    }
    expect(condition(), isTrue, reason: 'Zustand nicht erreicht');
  }

  testWidgets('shows the running video, then the result', (tester) async {
    await open(tester);
    await waitFor(tester, () => platform.isRunning);

    expect(find.text('Video 1 of 2'), findsOneWidget);
    expect(find.text('Urlaub.mp4'), findsOneWidget);
    expect(find.text('Waiting'), findsOneWidget);
    expect(find.byKey(const ValueKey('batch_skip')), findsOneWidget);

    platform.finish(FfmpegOutcome.success);
    await waitFor(tester, () => platform.isRunning);
    expect(find.text('Video 2 of 2'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);

    platform.finish(FfmpegOutcome.failed);
    await waitFor(tester, () => controller.isFinished);

    expect(find.text('Done!'), findsOneWidget);
    expect(find.text('1 of 2 saved'), findsOneWidget);
    expect(find.text('Failed'), findsOneWidget);
    expect(find.byKey(const ValueKey('batch_close')), findsOneWidget);
    // Nur das gespeicherte Video hat einen Papierkorb-Verweis.
    expect(
      find.byKey(const ValueKey('batch_delete_originals')),
      findsOneWidget,
    );
  });

  testWidgets('free layout: ad on top, then progress, list and buttons', (
    tester,
  ) async {
    // Pro-Status gesetzt, damit die Ad-Fläche nichts beim Ads-SDK lädt; die
    // Fläche selbst steht trotzdem.
    SharedPreferences.setMockInitialValues({'isPro': true});
    await open(tester, showAd: true);
    await waitFor(tester, () => platform.isRunning);

    final ad = find.byKey(const ValueKey('batch_ad'));
    final list = find.byKey(const ValueKey('batch_progress_list'));
    expect(ad, findsOneWidget);
    expect(
      tester.getBottomLeft(ad).dy,
      lessThan(tester.getTopLeft(find.text('Video 1 of 2')).dy),
    );
    expect(
      tester.getBottomLeft(list).dy,
      lessThan(tester.getTopLeft(find.byKey(const ValueKey('batch_skip'))).dy),
    );
    // Ad und Liste teilen sich den Platz.
    expect(tester.getSize(ad).height, closeTo(tester.getSize(list).height, 2));

    platform.finish(FfmpegOutcome.success);
    await waitFor(tester, () => platform.isRunning);
    platform.finish(FfmpegOutcome.success);
    await waitFor(tester, () => controller.isFinished);
  });

  testWidgets('back asks before cancelling the batch', (tester) async {
    await open(tester);
    await waitFor(tester, () => platform.isRunning);

    await tester.tap(find.byKey(const ValueKey('batch_cancel')));
    await settle(tester);
    expect(
      find.text('Videos that are already finished stay saved.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Continue'));
    await settle(tester);
    expect(controller.isCancelled, isFalse);

    await tester.tap(find.byKey(const ValueKey('batch_cancel')));
    await settle(tester);
    await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
    await settle(tester);
    expect(controller.isCancelled, isTrue);
    expect(find.text('home'), findsOneWidget);
    await waitFor(tester, () => controller.isFinished);
  });
}
