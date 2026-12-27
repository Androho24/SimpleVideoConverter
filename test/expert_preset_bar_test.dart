// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_video_converter/l10n/app_localizations.dart';
import 'package:simple_video_converter/models/expert_preset.dart';
import 'package:simple_video_converter/models/expert_settings.dart';
import 'package:simple_video_converter/models/video_metadata.dart';
import 'package:simple_video_converter/services/expert_preset_store.dart';
import 'package:simple_video_converter/widgets/expert_controls.dart';
import 'package:simple_video_converter/widgets/expert_preset_bar.dart';

Widget _app(Widget Function(BuildContext) builder) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: Builder(builder: builder)),
);

void main() {
  final phone = ExpertPreset(
    id: '1',
    name: 'Phone',
    settings: const ExpertSettings(),
  );

  Widget bar({
    ExpertPreset? active,
    bool modified = false,
    ValueChanged<ExpertPreset?>? onSelected,
    ValueChanged<ExpertPreset>? onSave,
    ValueChanged<ExpertPreset>? onDelete,
  }) => _app(
    (_) => ExpertPresetBar(
      presets: [phone],
      active: active,
      modified: modified,
      onSelected: onSelected ?? (_) {},
      onSave: onSave ?? (_) {},
      onAdd: () {},
      onRename: (_) {},
      onDelete: onDelete ?? (_) {},
    ),
  );

  Finder field(String text) => find.widgetWithText(TextField, text);

  testWidgets('marks a modified preset without touching its name', (
    tester,
  ) async {
    await tester.pumpWidget(bar(active: phone));
    expect(find.text('Preset'), findsWidgets);

    await tester.pumpWidget(bar(active: phone, modified: true));
    await tester.pumpAndSettle();
    expect(find.text('Preset (modified)'), findsWidgets);
    expect(field('Phone'), findsOneWidget);
  });

  testWidgets('selects a preset, the default and the same one again', (
    tester,
  ) async {
    final selected = <ExpertPreset?>[];
    Future<void> choose(String label) async {
      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(MenuItemButton, label).last);
      await tester.pumpAndSettle();
    }

    await tester.pumpWidget(
      bar(active: phone, modified: true, onSelected: selected.add),
    );
    await choose('Phone');
    await choose('Default');
    expect(selected, [phone, null]);
  });

  testWidgets('saves only changes to a saved preset', (tester) async {
    const save = ValueKey('expert_preset_save');
    VoidCallback? onPressed(ValueKey<String> key) =>
        tester.widget<IconButton>(find.byKey(key)).onPressed;

    await tester.pumpWidget(bar(modified: true));
    expect(onPressed(save), isNull);
    expect(onPressed(const ValueKey('expert_preset_add')), isNotNull);

    await tester.pumpWidget(bar(active: phone));
    expect(onPressed(save), isNull);

    ExpertPreset? saved;
    await tester.pumpWidget(
      bar(active: phone, modified: true, onSave: (p) => saved = p),
    );
    await tester.tap(find.byKey(save));
    expect(saved, phone);
  });

  testWidgets('offers rename and delete only for a saved preset', (
    tester,
  ) async {
    PopupMenuButton<dynamic> menu() =>
        tester.widget(find.byWidgetPredicate((w) => w is PopupMenuButton));
    await tester.pumpWidget(bar());
    expect(menu().enabled, isFalse);

    ExpertPreset? deleted;
    await tester.pumpWidget(bar(active: phone, onDelete: (p) => deleted = p));
    await tester.tap(find.byKey(const ValueKey('expert_preset_menu')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete preset'));
    await tester.pumpAndSettle();
    expect(deleted, phone);
  });

  group('dialogs', () {
    late ExpertPresetStore store;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      store = ExpertPresetStore();
      await store.save('Phone', const ExpertSettings());
      await store.save('Tablet', const ExpertSettings());
    });

    Future<List<String?>> open(
      WidgetTester tester,
      Future<String?> Function(BuildContext) show,
    ) async {
      final results = <String?>[];
      await tester.pumpWidget(
        _app(
          (context) => TextButton(
            onPressed: () async => results.add(await show(context)),
            child: const Text('open'),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      return results;
    }

    final name = find.byKey(const ValueKey('expert_preset_name'));

    testWidgets('saving asks before overwriting', (tester) async {
      final results = await open(
        tester,
        (c) => showNewPresetDialog(c, store: store, initialName: 'New'),
      );
      await tester.enterText(name, 'phone');
      await tester.pump();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(
        find.text('“Phone” already exists. Overwrite it?'),
        findsOneWidget,
      );

      // Abbrechen führt zurück zum Namen, nicht ganz hinaus.
      await tester.tap(find.text('Cancel').last);
      await tester.pumpAndSettle();
      expect(name, findsOneWidget);
      expect(results, isEmpty);

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Overwrite'));
      await tester.pumpAndSettle();
      expect(results, ['phone']);
    });

    testWidgets('an empty name cannot be saved', (tester) async {
      await open(
        tester,
        (c) => showNewPresetDialog(c, store: store, initialName: 'New'),
      );
      await tester.enterText(name, '  ');
      await tester.pump();
      final save = tester.widget<TextButton>(
        find.widgetWithText(TextButton, 'Save'),
      );
      expect(save.onPressed, isNull);
    });

    testWidgets('renaming rejects a name in use', (tester) async {
      final results = await open(
        tester,
        (c) => showRenamePresetDialog(c, store: store, preset: store.active!),
      );
      await tester.enterText(name, 'Phone');
      await tester.pump();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('This name is already in use.'), findsOneWidget);

      await tester.enterText(name, 'TABLET');
      await tester.pump();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(results, ['TABLET']);
    });
  });

  testWidgets('expert controls show sizes set from outside', (tester) async {
    const metadata = VideoMetadata(durationMs: 1, width: 1920, height: 1080);
    Widget controls(ExpertSettings settings) => _app(
      (_) => SingleChildScrollView(
        child: ExpertControls(
          settings: settings,
          metadata: metadata,
          isConverting: false,
          onChanged: (_) {},
        ),
      ),
    );
    await tester.pumpWidget(
      controls(const ExpertSettings(width: 1920, height: 1080)),
    );
    await tester.pumpWidget(
      controls(
        const ExpertSettings(resolutionPreset: 720, width: 1280, height: 720),
      ),
    );
    await tester.pumpAndSettle();
    expect(field('1280'), findsOneWidget);
    expect(find.byIcon(Icons.link), findsOneWidget);

    await tester.pumpWidget(
      controls(
        const ExpertSettings(
          resolutionPreset: ExpertSettings.customResolution,
          aspectRatio: ExpertSettings.aspectCustom,
          width: 1000,
          height: 1000,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(field('1000'), findsNWidgets(2));
    expect(find.byIcon(Icons.link_off), findsOneWidget);
  });
}
