// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/batch_video.dart';
import '../services/batch_planner.dart';
import '../services/bidi_text.dart';

/// Liste der gewählten Videos einer Batch-Konvertierung, an Stelle von
/// Vorschau und Trim-Regler.
class BatchVideoList extends StatelessWidget {
  final List<BatchVideo> videos;
  final ValueChanged<int> onRemove;

  const BatchVideoList({
    super.key,
    required this.videos,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                Icon(Icons.video_library, color: theme.colorScheme.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l.batchSummary(
                      videos.length,
                      BatchPlanner.formatDuration(
                        BatchPlanner.totalDurationMs(videos),
                      ),
                    ),
                    style: theme.textTheme.titleSmall,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          // Feste Höhe: Die Liste scrollt in sich, die Einstellungen darunter
          // bleiben auch bei vielen Videos erreichbar.
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 264),
            child: ListView.builder(
              key: const ValueKey('batch_video_list'),
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              itemCount: videos.length,
              itemBuilder: (context, index) {
                final video = videos[index];
                final meta = video.metadata;
                final details = [
                  '${meta.width}×${meta.height}',
                  BatchPlanner.formatDuration(meta.durationMs),
                  if (meta.isHdr) 'HDR',
                ].join(' · ');
                return ListTile(
                  dense: true,
                  leading: const Icon(Icons.movie_outlined),
                  title: Text(
                    isolateLtr(context, video.label),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(isolateLtr(context, details)),
                  trailing: IconButton(
                    key: ValueKey('batch_remove_$index'),
                    icon: const Icon(Icons.close, size: 20),
                    tooltip: l.batchRemoveVideo,
                    onPressed: () => onRemove(index),
                  ),
                );
              },
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Text(l.batchOnlySingleHint, style: muted),
          ),
        ],
      ),
    );
  }
}
