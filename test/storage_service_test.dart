// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:simple_video_converter/services/storage_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const diskSpace = MethodChannel('disk_space_plus');
  const pathProvider = MethodChannel('plugins.flutter.io/path_provider');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  late Directory cache;

  setUp(() {
    cache = Directory.systemTemp.createTempSync('storage_service_test');
    messenger.setMockMethodCallHandler(pathProvider, (_) async => cache.path);
  });

  tearDown(() {
    messenger.setMockMethodCallHandler(diskSpace, null);
    messenger.setMockMethodCallHandler(pathProvider, null);
    cache.deleteSync(recursive: true);
  });

  test('measures the cache directory, not the shared storage', () async {
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(diskSpace, (call) async {
      calls.add(call);
      return 1234.0;
    });

    expect(await StorageService.freeCacheMegabytes(), 1234.0);
    expect(calls.single.method, 'getFreeDiskSpaceForPath');
    expect(calls.single.arguments, {'path': cache.path});
  });

  test('returns null when the platform cannot read the storage', () async {
    messenger.setMockMethodCallHandler(
      diskSpace,
      (_) async => throw PlatformException(
        code: 'error',
        message: 'Invalid path: /storage/emulated/0',
      ),
    );

    expect(await StorageService.freeCacheMegabytes(), isNull);
  });
}
