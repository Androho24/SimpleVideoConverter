// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gal/gal.dart';

import '../l10n/app_localizations.dart';
import '../services/ad_config.dart';
import '../services/batch_conversion_controller.dart';
import '../services/bidi_text.dart';
import '../services/gallery_service.dart';
import '../widgets/native_ad_widget.dart';

/// Fortschritt und Ergebnis einer Batch-Konvertierung.
///
/// Zeigt nur an, was [controller] tut; gestartet wird der Lauf hier, damit er
/// erst mit dem sichtbaren Screen beginnt. Speichern passiert im Controller
/// automatisch nach jedem Video, deshalb gibt es keinen Speichern-Knopf.
class BatchConversionScreen extends StatefulWidget {
  final BatchConversionController controller;

  /// Nach bestätigtem Löschen der Originale, mit deren Papierkorb-Verweisen.
  /// Die Hauptansicht nimmt direkt gelesene Videos dann aus der Liste.
  final ValueChanged<List<String>>? onOriginalsTrashed;

  /// Native-Ad oben (Free). Vom Aufrufer entschieden, weil der Pro-Status
  /// dort schon feststeht: Ein nachträglich ermittelter Status ließe die
  /// Liste beim Öffnen springen.
  final bool showAd;

  const BatchConversionScreen({
    super.key,
    required this.controller,
    required this.showAd,
    this.onOriginalsTrashed,
  });

  @override
  State<BatchConversionScreen> createState() => _BatchConversionScreenState();
}

class _BatchConversionScreenState extends State<BatchConversionScreen> {
  static const _adRefreshInterval = Duration(seconds: 60);

  BatchConversionController get _c => widget.controller;
  bool _originalsTrashed = false;

  @override
  void initState() {
    super.initState();
    _c.addListener(_onChanged);
    unawaited(_c.run());
  }

  @override
  void dispose() {
    _c.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  Future<void> _onCancelPressed() async {
    if (_c.isCancelled || _c.isFinished) return;
    final l = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.cancelConversionTitle),
        content: Text(l.batchCancelContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.continueConversion),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.cancel),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    // Wie im Einzel-Screen nicht auf FFmpeg warten: Langsame Encoder rechnen
    // nach dem Abbruch noch am laufenden Frame. Das Aufräumen erledigt der
    // Controller, sobald FFmpeg wirklich endet.
    _c.cancelAll();
    // Nur poppen, wenn der Screen noch oben liegt (siehe
    // ConversionScreen._closeIfCurrent: Doppel-Pop → schwarzer Bildschirm).
    if (ModalRoute.of(context)?.isCurrent ?? false) Navigator.pop(context);
  }

  Future<void> _trashOriginals() async {
    final l = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final uris = _c.savedTrashUris;
    try {
      final trashed = await GalleryService.trashOriginals(uris);
      if (!trashed || !mounted) return;
      setState(() => _originalsTrashed = true);
      widget.onOriginalsTrashed?.call(uris);
      messenger.showSnackBar(SnackBar(content: Text(l.batchOriginalsTrashed)));
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l.originalTrashFailed),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  String _statusLabel(AppLocalizations l, int index) {
    return switch (_c.statuses[index]) {
      BatchItemStatus.waiting => l.batchStatusWaiting,
      BatchItemStatus.running => l.conversionProgress(
        (_c.currentProgress * 100).toStringAsFixed(0),
      ),
      BatchItemStatus.saved => l.batchStatusSaved,
      BatchItemStatus.failed => l.batchStatusFailed,
      BatchItemStatus.skipped => l.batchStatusSkipped,
      BatchItemStatus.noAudio => l.batchStatusNoAudio,
    };
  }

  Widget _statusIcon(ColorScheme colors, int index) {
    return switch (_c.statuses[index]) {
      BatchItemStatus.waiting => Icon(Icons.schedule, color: colors.outline),
      BatchItemStatus.running => SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(
          value: _c.currentProgress > 0 ? _c.currentProgress : null,
          strokeWidth: 3,
        ),
      ),
      BatchItemStatus.saved => Icon(Icons.check_circle, color: colors.primary),
      BatchItemStatus.failed => Icon(Icons.error_outline, color: colors.error),
      BatchItemStatus.skipped => Icon(Icons.skip_next, color: colors.outline),
      BatchItemStatus.noAudio => Icon(Icons.volume_off, color: colors.outline),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final finished = _c.isFinished;
    final total = _c.videos.length;
    final current = (_c.currentIndex + 1).clamp(1, total);

    return PopScope(
      canPop: finished,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _onCancelPressed();
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Wie im Einzel-Screen oben; Ad und Liste teilen sich den Platz
              // neben Fortschritt und Knöpfen je zur Hälfte.
              // Neue Werbung nach je 60 sichtbaren Sekunden, nur solange der
              // Batch läuft; danach bleibt die letzte stehen. Eigene Einheit,
              // um Erlöse mit und ohne Neuladen vergleichen zu können.
              if (widget.showAd)
                Expanded(
                  child: NativeAdWidget(
                    key: const ValueKey('batch_ad'),
                    adUnitId: AdConfig.nativeBatchAdUnitId,
                    refreshAfter: finished ? null : _adRefreshInterval,
                  ),
                ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  24,
                  widget.showAd ? 24 : 32,
                  24,
                  16,
                ),
                child: Column(
                  children: [
                    Text(
                      finished
                          ? l.conversionDone
                          : l.batchProgressTitle(current, total),
                      style: theme.textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: finished ? 1.0 : _c.overallProgress,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      finished
                          ? l.batchResult(_c.savedCount, total)
                          : _c.speed > 0
                          ? isolateLtr(
                              context,
                              '${(_c.overallProgress * 100).toStringAsFixed(0)}% · '
                              '${_c.speed.toStringAsFixed(1)}×',
                            )
                          : '${(_c.overallProgress * 100).toStringAsFixed(0)}%',
                      style: theme.textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: ListView.builder(
                  key: const ValueKey('batch_progress_list'),
                  itemCount: total,
                  itemBuilder: (context, index) => ListTile(
                    leading: _statusIcon(colors, index),
                    title: Text(
                      isolateLtr(context, _c.videos[index].label),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(_statusLabel(l, index)),
                  ),
                ),
              ),
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                child: finished ? _buildDoneButtons(l) : _buildRunButtons(l),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRunButtons(AppLocalizations l) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            key: const ValueKey('batch_skip'),
            onPressed: _c.isCancelled ? null : _c.skipCurrent,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: Text(l.batchSkipVideo),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton(
            key: const ValueKey('batch_cancel'),
            onPressed: _onCancelPressed,
            style: OutlinedButton.styleFrom(
              foregroundColor: colors.error,
              side: BorderSide(color: colors.error),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: Text(l.cancel),
          ),
        ),
      ],
    );
  }

  Widget _buildDoneButtons(AppLocalizations l) {
    final colors = Theme.of(context).colorScheme;
    final showGallery = _c.savedCount > 0 && !_c.producesAudio;
    final showTrash = !_originalsTrashed && _c.savedTrashUris.isNotEmpty;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            if (showGallery) ...[
              Expanded(
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.photo_library_outlined),
                  label: Text(l.openGallery),
                  onPressed: () async {
                    try {
                      await Gal.open();
                    } catch (_) {}
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: ElevatedButton(
                key: const ValueKey('batch_close'),
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: colors.primary,
                  foregroundColor: colors.onPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: Text(l.backButton),
              ),
            ),
          ],
        ),
        if (showTrash) ...[
          const SizedBox(height: 8),
          TextButton.icon(
            key: const ValueKey('batch_delete_originals'),
            icon: const Icon(Icons.delete_outline),
            label: Text(l.batchDeleteOriginals),
            style: TextButton.styleFrom(foregroundColor: colors.error),
            onPressed: _trashOriginals,
          ),
        ],
      ],
    );
  }
}
