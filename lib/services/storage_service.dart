// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:disk_space_plus/disk_space_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

class StorageService {
  /// Freier Platz in MB dort, wo FFmpeg die Ausgabe ablegt (App-Cache).
  /// Null, wenn er sich nicht ermitteln lässt; wirft nie.
  ///
  /// Bewusst nicht `getFreeDiskSpace`: Das fragt `/storage/emulated/0` ab. Der
  /// Pfad läuft über Androids FUSE-Dienst, und ist der gerade abgestürzt,
  /// wirft StatFs „Invalid path“ (ENOTCONN, aus Crashlytics). Der interne
  /// Cache hängt nicht daran.
  static Future<double?> freeCacheMegabytes() async {
    try {
      final cache = await getTemporaryDirectory();
      return await DiskSpacePlus().getFreeDiskSpaceForPath(cache.path);
    } catch (e) {
      debugPrint('Freier Speicher nicht ermittelbar: $e');
      return null;
    }
  }
}
