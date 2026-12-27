// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/burn_in_subtitle.dart';

/// Untertitel im Normal-Modus: bewusst nur eine Zeile. Sie werden immer mit
/// der Standarddarstellung eingebrannt; Größe, Position und zuschaltbare Spur
/// gibt es im Expertenmodus.
class NormalSubtitleRow extends StatelessWidget {
  final BurnInSubtitle? subtitle;
  final VoidCallback onPick;
  final VoidCallback onRemove;

  const NormalSubtitleRow({
    super.key,
    required this.subtitle,
    required this.onPick,
    required this.onRemove,
  });

  void _showInfo(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.burnInSubtitlesLabel),
        content: Text(l.normalSubtitlesInfoContent),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.ok)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final selected = subtitle;
    if (selected != null) {
      return Row(
        children: [
          Icon(Icons.subtitles_outlined, size: 20, color: colors.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              selected.displayName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(
            key: const ValueKey('normal_subtitle_remove'),
            icon: const Icon(Icons.close),
            tooltip: l.burnInSubtitlesRemove,
            onPressed: onRemove,
          ),
        ],
      );
    }
    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              Flexible(child: Text(l.burnInSubtitlesLabel)),
              const SizedBox(width: 2),
              IconButton(
                icon: Icon(Icons.info_outline, size: 16, color: colors.outline),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                tooltip: l.burnInSubtitlesLabel,
                onPressed: () => _showInfo(context),
              ),
            ],
          ),
        ),
        IconButton(
          key: const ValueKey('normal_subtitle_select'),
          icon: const Icon(Icons.add),
          tooltip: l.burnInSubtitlesSelect,
          onPressed: onPick,
        ),
      ],
    );
  }
}
