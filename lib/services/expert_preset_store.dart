// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/expert_preset.dart';
import '../models/expert_settings.dart';

/// Gespeicherte Voreinstellungen des Expertenmodus und die gerade gewählte.
class ExpertPresetStore {
  static const _keyPresets = 'expertPresets';
  static const _keyActive = 'expertPresetActive';

  List<ExpertPreset> _presets = const [];
  String? _activeId;

  /// In der Reihenfolge des Anlegens.
  List<ExpertPreset> get presets => _presets;

  /// Null = „Standard“.
  ExpertPreset? get active {
    for (final preset in _presets) {
      if (preset.id == _activeId) return preset;
    }
    return null;
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _presets = _decode(prefs.getString(_keyPresets));
    _activeId = prefs.getString(_keyActive);
  }

  /// Ein unlesbarer Eintrag kostet nur sich selbst, nicht die ganze Liste.
  static List<ExpertPreset> _decode(String? source) {
    if (source == null) return const [];
    try {
      final json = jsonDecode(source);
      if (json is! List) return const [];
      return [for (final entry in json) ?ExpertPreset.fromJson(entry)];
    } on FormatException {
      return const [];
    }
  }

  /// Namen gelten unabhängig von Groß- und Kleinschreibung als gleich.
  ExpertPreset? findByName(String name) {
    final wanted = _normalized(name);
    for (final preset in _presets) {
      if (_normalized(preset.name) == wanted) return preset;
    }
    return null;
  }

  static String _normalized(String name) => name.trim().toLowerCase();

  /// Namensvorschlag, der noch frei ist: „H.264 · MP4“, „H.264 · MP4 (2)“.
  String suggestName(ExpertSettings settings) {
    final base = ExpertPreset.suggestName(settings);
    var name = base;
    for (var i = 2; findByName(name) != null; i++) {
      name = '$base ($i)';
    }
    return name;
  }

  Future<void> select(ExpertPreset? preset) async {
    _activeId = preset?.id;
    final prefs = await SharedPreferences.getInstance();
    if (preset == null) {
      await prefs.remove(_keyActive);
    } else {
      await prefs.setString(_keyActive, preset.id);
    }
  }

  /// Speichert unter [name] und wählt die Voreinstellung aus. Eine
  /// vorhandene mit diesem Namen wird überschrieben, gefragt hat der Aufrufer.
  Future<void> save(String name, ExpertSettings settings) async {
    final existing = findByName(name);
    final preset =
        existing?.copyWith(name: name.trim(), settings: settings) ??
        ExpertPreset(id: _newId(), name: name.trim(), settings: settings);
    _presets = existing == null
        ? [..._presets, preset]
        : [for (final p in _presets) p.id == preset.id ? preset : p];
    await _write();
    await select(preset);
  }

  /// Die Uhr allein genügt nicht, sie springt auf manchen Systemen in
  /// Millisekunden.
  String _newId() {
    var id = DateTime.now().microsecondsSinceEpoch;
    while (_presets.any((p) => p.id == '$id')) {
      id++;
    }
    return '$id';
  }

  Future<void> rename(ExpertPreset preset, String name) async {
    _presets = [
      for (final p in _presets)
        p.id == preset.id ? p.copyWith(name: name.trim()) : p,
    ];
    await _write();
  }

  Future<void> delete(ExpertPreset preset) async {
    final wasActive = _activeId == preset.id;
    _presets = [
      for (final p in _presets)
        if (p.id != preset.id) p,
    ];
    await _write();
    if (wasActive) await select(null);
  }

  Future<void> _write() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _keyPresets,
      jsonEncode([for (final p in _presets) p.toJson()]),
    );
  }
}
