// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

/// Eine Tonspur der Quelldatei, wie FFprobe sie beschreibt.
class AudioTrack {
  /// FFprobes Name (`aac`), null = unbekannt.
  final String? codec;
  final int channels; // 0 = unbekannt
  final int bitrateBps; // 0 = unbekannt

  /// Sprachkürzel aus der Datei, meist ISO 639-2 (`ger`, `eng`). Null, wenn
  /// keines angegeben ist.
  final String? language;

  /// Titel der Spur, etwa „Kommentar“.
  final String? title;

  /// In der Datei als Standard markiert. Kann bei mehreren Spuren zutreffen.
  final bool isDefault;

  const AudioTrack({
    this.codec,
    this.channels = 0,
    this.bitrateBps = 0,
    this.language,
    this.title,
    this.isDefault = false,
  });

  /// [properties] sind die Angaben einer Audiospur aus `-show_streams`.
  factory AudioTrack.fromProbe(Map<dynamic, dynamic> properties) {
    final tags = properties['tags'];
    final disposition = properties['disposition'];
    String? tag(String key) {
      final value = tags is Map ? tags[key]?.toString().trim() : null;
      return value == null || value.isEmpty ? null : value;
    }

    final language = tag('language')?.toLowerCase();
    return AudioTrack(
      codec: properties['codec_name']?.toString(),
      channels: _parseInt(properties['channels']),
      bitrateBps: _parseInt(properties['bit_rate']),
      // „und“ heißt in ISO 639-2 „nicht bestimmt“, MP4 schreibt es immer hin.
      language: language == 'und' ? null : language,
      title: tag('title'),
      isDefault: disposition is Map && _parseInt(disposition['default']) == 1,
    );
  }

  static int _parseInt(Object? value) =>
      value is int ? value : int.tryParse('${value ?? ''}') ?? 0;
}
