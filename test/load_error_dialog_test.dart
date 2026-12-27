// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:simple_video_converter/widgets/load_error_dialog.dart';

void main() {
  testWidgets('shows device and error and copies them', (tester) async {
    PackageInfo.setMockInitialValues(
      appName: 'x',
      packageName: 'x',
      version: '1.2.3',
      buildNumber: '4',
      buildSignature: '',
    );
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
      const MethodChannel('com.androho.simplevideoconverter/gallery'),
      (_) async => 'Device, Android 9 (API 28)\nSD: exfat',
    );
    String? copied;
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        copied = (call.arguments as Map)['text'] as String;
      }
      return null;
    });

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showLoadErrorDialog(
              context,
              message: 'Unreadable',
              detail: 'copy_failed: EACCES',
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Unreadable'), findsOneWidget);

    await tester.tap(find.text('Copy'));
    await tester.pumpAndSettle();

    expect(
      copied,
      'App 1.2.3+4\nDevice, Android 9 (API 28)\nSD: exfat\ncopy_failed: EACCES',
    );
    expect(find.byType(AlertDialog), findsNothing);
  });
}
