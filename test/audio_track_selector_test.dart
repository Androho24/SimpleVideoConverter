// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:simple_video_converter/l10n/app_localizations.dart';
import 'package:simple_video_converter/models/audio_track.dart';
import 'package:simple_video_converter/models/video_metadata.dart';
import 'package:simple_video_converter/widgets/audio_track_selector.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('com.androho.simplevideoconverter/languages');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  Future<List<int?>> pump(
    WidgetTester tester, {
    List<AudioTrack> tracks = const [],
    int? selected,
    bool allowAll = true,
  }) async {
    final changes = <int?>[];
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('de'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: AudioTrackSelector(
            tracks: tracks,
            selected: selected,
            allowAll: allowAll,
            onChanged: changes.add,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byType(DropdownMenu<int>));
    await tester.pumpAndSettle();
    return changes;
  }

  Finder entry(String label) => find.widgetWithText(MenuItemButton, label);

  testWidgets('shows language names from the platform', (tester) async {
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.arguments, {
        'codes': ['ger', 'eng'],
        'locale': 'de',
      });
      return {'ger': 'Deutsch', 'eng': 'Englisch'};
    });
    final changes = await pump(
      tester,
      selected: 0,
      tracks: const [
        AudioTrack(language: 'ger', channels: 2),
        AudioTrack(language: 'eng', channels: 6),
        AudioTrack(language: 'eng', channels: 2, title: 'Kommentar'),
      ],
    );
    expect(entry('Deutsch · Stereo'), findsWidgets);
    expect(entry('Englisch · Stereo · Kommentar'), findsWidgets);
    await tester.tap(entry('Englisch · 5.1').last);
    await tester.pumpAndSettle();
    expect(changes, [1]);
  });

  testWidgets('falls back to codes and numbers', (tester) async {
    messenger.setMockMethodCallHandler(
      channel,
      (_) async => throw PlatformException(code: 'x'),
    );
    await pump(
      tester,
      selected: 0,
      allowAll: false,
      tracks: const [
        AudioTrack(language: 'ger', channels: 2),
        AudioTrack(language: 'ger', channels: 2),
        AudioTrack(),
      ],
    );
    expect(entry('GER · Stereo (1)'), findsWidgets);
    expect(entry('GER · Stereo (2)'), findsWidgets);
    expect(entry('Tonspur 3'), findsWidgets);
    expect(entry('Alle Tonspuren'), findsNothing);
  });

  testWidgets('offers default and all tracks for a batch', (tester) async {
    final changes = await pump(tester);
    expect(entry('Standardspur'), findsWidgets);
    await tester.tap(entry('Alle Tonspuren').last);
    await tester.pumpAndSettle();
    expect(changes, [VideoMetadata.allAudioTracks]);
  });
}
