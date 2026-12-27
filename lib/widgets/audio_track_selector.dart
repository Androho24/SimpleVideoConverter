// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/audio_track.dart';
import '../models/video_metadata.dart';
import '../services/language_names.dart';

/// Auswahl der Tonspur in beiden Modi. Der Screen zeigt sie nur, wenn es
/// überhaupt mehrere Spuren gibt.
class AudioTrackSelector extends StatefulWidget {
  /// Spuren des geladenen Videos. Leer im Batch: Dort hat jedes Video andere,
  /// zur Wahl stehen nur die Standardspur und alle.
  final List<AudioTrack> tracks;

  /// Position in [tracks], [VideoMetadata.allAudioTracks] oder null für die
  /// Standardspur (nur im Batch).
  final int? selected;

  /// „Nur Audio“ schreibt genau eine Spur.
  final bool allowAll;
  final ValueChanged<int?> onChanged;

  const AudioTrackSelector({
    super.key,
    required this.tracks,
    required this.selected,
    required this.onChanged,
    this.allowAll = true,
  });

  @override
  State<AudioTrackSelector> createState() => _AudioTrackSelectorState();
}

class _AudioTrackSelectorState extends State<AudioTrackSelector> {
  /// Eintrag „Standardspur“. Eine null als Menüwert hieße „nichts gewählt“.
  static const _defaultTrack = -2;

  Map<String, String> _languageNames = const {};

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadLanguageNames();
  }

  @override
  void didUpdateWidget(AudioTrackSelector oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.tracks != oldWidget.tracks) _loadLanguageNames();
  }

  Future<void> _loadLanguageNames() async {
    final tracks = widget.tracks;
    final codes = {for (final track in tracks) ?track.language};
    if (codes.isEmpty) return;
    final locale = Localizations.localeOf(context);
    final names = await LanguageNames.resolve(codes, locale.toLanguageTag());
    // Inzwischen kann ein anderes Video geladen oder die Sprache gewechselt
    // sein, dann läuft schon die nächste Abfrage.
    if (!mounted ||
        tracks != widget.tracks ||
        locale != Localizations.localeOf(context)) {
      return;
    }
    setState(() => _languageNames = names);
  }

  String _label(AppLocalizations l, int index) {
    final track = widget.tracks[index];
    final code = track.language;
    final language = code == null
        ? null
        : _languageNames[code] ?? code.toUpperCase();
    final channels = switch (track.channels) {
      1 => l.audioChannelMono,
      2 => l.audioChannelStereo,
      6 => '5.1',
      8 => '7.1',
      _ => null,
    };
    return [
      language ?? '${l.audioTrackLabel} ${index + 1}',
      ?channels,
      ?track.title,
    ].join(' · ');
  }

  /// Gleich beschriftete Spuren bekommen ihre Nummer dazu, sonst ließen sie
  /// sich nicht unterscheiden.
  List<String> _labels(AppLocalizations l) {
    final labels = [
      for (var i = 0; i < widget.tracks.length; i++) _label(l, i),
    ];
    return [
      for (final (i, label) in labels.indexed)
        labels.where((other) => other == label).length > 1
            ? '$label (${i + 1})'
            : label,
    ];
  }

  void _showInfo(AppLocalizations l) => showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l.audioTrackLabel),
      content: SingleChildScrollView(child: Text(l.audioTrackInfoContent)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.ok)),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final labels = _labels(l);
    final selected = widget.selected ?? _defaultTrack;
    return Row(
      children: [
        Expanded(
          child: DropdownMenu<int>(
            // DropdownMenu liest seine Auswahl nur beim ersten Aufbau.
            key: ValueKey('audio_track_${selected}_${labels.join('|')}'),
            expandedInsets: EdgeInsets.zero,
            initialSelection: selected,
            label: Text(l.audioTrackLabel),
            inputDecorationTheme: InputDecorationTheme(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            menuStyle: MenuStyle(
              shape: WidgetStatePropertyAll(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            dropdownMenuEntries: [
              if (labels.isEmpty)
                DropdownMenuEntry(
                  value: _defaultTrack,
                  label: l.audioTrackDefault,
                ),
              for (final (i, label) in labels.indexed)
                DropdownMenuEntry(value: i, label: label),
              if (widget.allowAll)
                DropdownMenuEntry(
                  value: VideoMetadata.allAudioTracks,
                  label: l.audioTrackAll,
                ),
            ],
            onSelected: (value) {
              if (value == null) return;
              widget.onChanged(value == _defaultTrack ? null : value);
            },
          ),
        ),
        const SizedBox(width: 4),
        IconButton(
          icon: Icon(
            Icons.info_outline,
            size: 16,
            color: Theme.of(context).colorScheme.outline,
          ),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          tooltip: l.audioTrackLabel,
          onPressed: () => _showInfo(l),
        ),
      ],
    );
  }
}
