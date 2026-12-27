// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter/services.dart';

/// Sprachnamen zu den Kürzeln aus Videodateien (`ger` → „Deutsch“), aus
/// Androids Sprachdaten (LanguageNames.kt).
class LanguageNames {
  const LanguageNames._();

  static const _channel = MethodChannel(
    'com.androho.simplevideoconverter/languages',
  );

  /// Namen in der Sprache [localeTag]. Unbekannte Kürzel fehlen, bei einem
  /// Fehler ist die Liste leer; der Aufrufer zeigt dann das Kürzel.
  static Future<Map<String, String>> resolve(
    Iterable<String> codes,
    String localeTag,
  ) async {
    try {
      return await _channel.invokeMapMethod<String, String>('displayNames', {
            'codes': codes.toSet().toList(),
            'locale': localeTag,
          }) ??
          const {};
    } catch (_) {
      return const {};
    }
  }
}
