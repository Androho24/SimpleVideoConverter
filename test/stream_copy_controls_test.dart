// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:simple_video_converter/l10n/app_localizations.dart';
import 'package:simple_video_converter/models/burn_in_subtitle.dart';
import 'package:simple_video_converter/models/expert_settings.dart';
import 'package:simple_video_converter/models/video_metadata.dart';
import 'package:simple_video_converter/widgets/expert_controls.dart';
import 'package:simple_video_converter/widgets/normal_subtitle_row.dart';

const _h264 = VideoMetadata(
  durationMs: 60000,
  width: 1920,
  height: 1080,
  audioChannels: 2,
  videoCodec: 'h264',
  audioCodec: 'aac',
);
const _wmv = VideoMetadata(
  durationMs: 60000,
  width: 1920,
  height: 1080,
  audioChannels: 2,
  videoCodec: 'wmv3',
  audioCodec: 'wmav2',
);
const _subtitle = BurnInSubtitle(
  path: '/a.srt',
  displayName: 'a.srt',
  format: SubtitleFormat.srt,
);

Widget _app(Widget child, {Locale locale = const Locale('en')}) => MaterialApp(
  locale: locale,
  localizationsDelegates: const [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: SingleChildScrollView(child: child)),
);

void main() {
  late ExpertSettings settings;

  Future<void> pumpControls(
    WidgetTester tester, {
    ExpertSettings initial = const ExpertSettings(width: 1920, height: 1080),
    VideoMetadata metadata = _h264,
    List<VideoMetadata> batch = const [],
  }) async {
    tester.view.physicalSize = const Size(500, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    settings = initial;
    await tester.pumpWidget(
      _app(
        StatefulBuilder(
          builder: (context, setState) => ExpertControls(
            settings: settings,
            metadata: metadata,
            batchMetadata: batch,
            isConverting: false,
            onChanged: (value) => setState(() => settings = value),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  ChoiceChip chip(WidgetTester tester, String key) =>
      tester.widget<ChoiceChip>(find.byKey(ValueKey(key)));

  testWidgets('copying the video locks its settings and formats', (
    tester,
  ) async {
    await pumpControls(tester);
    await tester.tap(find.byKey(const ValueKey('expert_video_copy')));
    await tester.pumpAndSettle();

    expect(settings.copyVideo, isTrue);
    expect(
      find.byKey(const ValueKey('expert_copy_video_hint')),
      findsOneWidget,
    );
    expect(chip(tester, 'expert_video_copy').selected, isTrue);
    expect(chip(tester, 'expert_video_codec_h264').selected, isFalse);
    expect(chip(tester, 'expert_container_webm').onSelected, isNull);
    expect(chip(tester, 'expert_container_mkv').onSelected, isNotNull);
    expect(
      tester
          .widgetList<TextField>(find.byType(TextField))
          .where((f) => f.decoration?.suffixText == 'px' && f.enabled != false),
      isEmpty,
    );

    await tester.tap(find.byKey(const ValueKey('expert_video_codec_h265')));
    await tester.pumpAndSettle();
    expect(settings.copyVideo, isFalse);
    expect(settings.videoCodec, 'h265');
  });

  testWidgets('copying the audio leaves the video settings alone', (
    tester,
  ) async {
    await pumpControls(tester);
    await tester.tap(find.byKey(const ValueKey('expert_audio_copy')));
    await tester.pumpAndSettle();
    expect(settings.copyAudio, isTrue);
    expect(settings.copyVideo, isFalse);
    expect(find.byKey(const ValueKey('expert_copy_video_hint')), findsNothing);

    await tester.tap(find.byKey(const ValueKey('expert_audio_codec_opus')));
    await tester.pumpAndSettle();
    expect(settings.copyAudio, isFalse);
    expect(settings.audioCodec, 'opus');
  });

  testWidgets('copying comes last and its info names the matching use', (
    tester,
  ) async {
    await pumpControls(tester);
    final l = AppLocalizations.of(tester.element(find.byType(ExpertControls)))!;
    for (final (kind, last, title, use, otherUse) in [
      (
        'video',
        'xvid',
        l.videoCodecTitle,
        l.streamCopyVideoUse,
        l.streamCopyAudioUse,
      ),
      (
        'audio',
        'vorbis',
        l.audioCodecLabel,
        l.streamCopyAudioUse,
        l.streamCopyVideoUse,
      ),
    ]) {
      final copy = tester.getTopLeft(
        find.byKey(ValueKey('expert_${kind}_copy')),
      );
      final codec = tester.getTopLeft(
        find.byKey(ValueKey('expert_${kind}_codec_$last')),
      );
      expect(
        copy.dy > codec.dy || (copy.dy == codec.dy && copy.dx > codec.dx),
        isTrue,
      );

      await tester.tap(find.byTooltip(title));
      await tester.pumpAndSettle();
      expect(find.textContaining(use), findsOneWidget);
      expect(find.textContaining(otherUse), findsNothing);
      await tester.tapAt(const Offset(5, 5));
      await tester.pumpAndSettle();
    }
  });

  testWidgets('unknown codecs cannot be copied', (tester) async {
    await pumpControls(tester, metadata: _wmv);
    expect(chip(tester, 'expert_video_copy').onSelected, isNull);
    expect(chip(tester, 'expert_audio_copy').onSelected, isNull);
  });

  testWidgets('a batch tells how many videos are re-encoded', (tester) async {
    await pumpControls(tester, batch: const [_h264, _wmv]);
    expect(find.byKey(const ValueKey('expert_copy_batch_hint')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('expert_video_copy')));
    await tester.pumpAndSettle();
    expect(find.textContaining('will be re-encoded: 1'), findsOneWidget);
  });

  testWidgets('warns when the format cannot hold subtitles', (tester) async {
    await pumpControls(
      tester,
      initial: const ExpertSettings(
        width: 1920,
        height: 1080,
        copyVideo: true,
        container: 'ts',
        burnInSubtitle: _subtitle,
      ),
    );
    const hint = ValueKey('expert_copy_subtitle_hint');
    expect(find.byKey(hint), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('expert_container_mp4')));
    await tester.pumpAndSettle();
    expect(find.byKey(hint), findsNothing);
  });

  testWidgets('normal mode picks and removes subtitles in one row', (
    tester,
  ) async {
    var picked = 0;
    var removed = 0;
    Widget row(BurnInSubtitle? subtitle) => _app(
      NormalSubtitleRow(
        subtitle: subtitle,
        onPick: () => picked++,
        onRemove: () => removed++,
      ),
    );
    await tester.pumpWidget(row(null));
    await tester.tap(find.byKey(const ValueKey('normal_subtitle_select')));
    expect(picked, 1);

    await tester.pumpWidget(row(_subtitle));
    expect(find.text('a.srt'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('normal_subtitle_remove')));
    expect(removed, 1);
  });

  testWidgets('the new texts fit a narrow screen in every language', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 4000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    for (final locale in AppLocalizations.supportedLocales) {
      await tester.pumpWidget(
        _app(
          locale: locale,
          Column(
            children: [
              NormalSubtitleRow(subtitle: null, onPick: () {}, onRemove: () {}),
              ExpertControls(
                key: ValueKey(locale),
                settings: const ExpertSettings(
                  width: 1920,
                  height: 1080,
                  copyVideo: true,
                  copyAudio: true,
                ),
                metadata: _h264,
                batchMetadata: const [_h264, _wmv],
                isConverting: false,
                onChanged: (_) {},
              ),
            ],
          ),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull, reason: '$locale');
    }
  });
}
