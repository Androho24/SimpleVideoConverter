// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' hide TextDirection;
import '../l10n/app_localizations.dart';
import '../models/video_metadata.dart';
import '../services/trim_range.dart';

/// Trim-Bereich: grob per RangeSlider, fein per ±0,1-s-Schritten je Griff
/// und per „Start hier“/„Ende hier“ an der aktuellen Player-Position.
///
/// Der Slider allein reicht bei langen Videos nicht: Auf ~300 dp Breite
/// springt ein Griff bei 30 Minuten Laufzeit um rund 6 Sekunden pro Pixel.
class TrimSlider extends StatelessWidget {
  final double trimStart;
  final double trimEnd;
  final bool isConverting;
  final VideoMetadata metadata;
  final ValueChanged<RangeValues> onChanged;

  /// Liefert die aktuelle Wiedergabeposition in ms. Ohne Vorschau (null)
  /// sind „Start hier“/„Ende hier“ ausgeblendet.
  final Future<int?> Function()? readPositionMs;

  /// Tatsächlicher Start in ms, wenn das Video kopiert wird: der Keyframe vor
  /// [trimStart]. Null, wenn genau geschnitten wird.
  final int? copyStartMs;

  const TrimSlider({
    super.key,
    required this.trimStart,
    required this.trimEnd,
    required this.isConverting,
    required this.metadata,
    required this.onChanged,
    this.readPositionMs,
    this.copyStartMs,
  });

  TrimRange get _range => TrimRange(trimStart, trimEnd);

  void _apply(TrimRange next) {
    if (next == _range) return;
    onChanged(RangeValues(next.start, next.end));
  }

  Future<void> _setAtPosition({required bool start}) async {
    final read = readPositionMs;
    if (read == null) return;
    final pos = await read();
    if (pos == null) return;
    final duration = metadata.durationMs;
    _apply(
      start
          ? _range.withStartAt(pos, duration)
          : _range.withEndAt(pos, duration),
    );
  }

  /// Dezimaltrennzeichen der App-Sprache („0:12,3“ statt „0:12.3“). intl
  /// kennt nicht jede App-Sprache als Zahlenformat — dann bleibt der Punkt.
  static String _decimalSeparator(BuildContext context) {
    final locale = Intl.verifiedLocale(
      Localizations.localeOf(context).toString(),
      NumberFormat.localeExists,
      onFailure: (_) => 'en',
    );
    return NumberFormat.decimalPattern(locale).symbols.DECIMAL_SEP;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final textDirection = Directionality.of(context);
    final duration = metadata.durationMs;
    final separator = _decimalSeparator(context);
    String format(int ms) =>
        TrimRange.format(ms, durationMs: duration, decimalSeparator: separator);
    final enabled = !isConverting && duration > TrimRange.minLengthMs;
    final canReadPosition = readPositionMs != null;
    final copyStart = copyStartMs;
    // Unter einem Feinschritt zeigen beide Angaben dieselbe Zeit.
    final showsCopyStart =
        copyStart != null &&
        _range.startMs(duration) - copyStart >= TrimRange.nudgeStepMs;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l.trimArea, style: Theme.of(context).textTheme.titleSmall),
        // Eine Zeitachse läuft auch auf Arabisch oder Hebräisch von links
        // nach rechts, wie im Player. Nur die Texte behalten ihre Richtung.
        Directionality(
          textDirection: TextDirection.ltr,
          child: Column(
            children: [
              RangeSlider(
                values: RangeValues(trimStart, trimEnd),
                min: 0.0,
                max: 1.0,
                onChanged: isConverting ? null : onChanged,
              ),
              Row(
                children: [
                  Expanded(
                    child: _HandleControls(
                      labelDirection: textDirection,
                      label: l.trimStartLabel(format(_range.startMs(duration))),
                      hereLabel: l.trimStartHere,
                      earlierTooltip: l.trimNudgeEarlier,
                      laterTooltip: l.trimNudgeLater,
                      enabled: enabled,
                      showHere: canReadPosition,
                      onEarlier: () => _apply(
                        _range.nudgeStart(-TrimRange.nudgeStepMs, duration),
                      ),
                      onLater: () => _apply(
                        _range.nudgeStart(TrimRange.nudgeStepMs, duration),
                      ),
                      onHere: () => _setAtPosition(start: true),
                      alignment: CrossAxisAlignment.start,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _HandleControls(
                      labelDirection: textDirection,
                      label: l.trimEndLabel(format(_range.endMs(duration))),
                      hereLabel: l.trimEndHere,
                      earlierTooltip: l.trimNudgeEarlier,
                      laterTooltip: l.trimNudgeLater,
                      enabled: enabled,
                      showHere: canReadPosition,
                      onEarlier: () => _apply(
                        _range.nudgeEnd(-TrimRange.nudgeStepMs, duration),
                      ),
                      onLater: () => _apply(
                        _range.nudgeEnd(TrimRange.nudgeStepMs, duration),
                      ),
                      onHere: () => _setAtPosition(start: false),
                      alignment: CrossAxisAlignment.end,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (showsCopyStart)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              l.streamCopyStartHint(format(copyStart)),
              key: const ValueKey('trim_copy_start_hint'),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
      ],
    );
  }
}

/// Zeitangabe eines Griffs mit Feinschritten und „… hier“-Knopf darunter.
class _HandleControls extends StatelessWidget {
  const _HandleControls({
    required this.label,
    required this.labelDirection,
    required this.hereLabel,
    required this.earlierTooltip,
    required this.laterTooltip,
    required this.enabled,
    required this.showHere,
    required this.onEarlier,
    required this.onLater,
    required this.onHere,
    required this.alignment,
  });

  final String label;
  final TextDirection labelDirection;
  final String hereLabel;
  final String earlierTooltip;
  final String laterTooltip;
  final bool enabled;
  final bool showHere;
  final VoidCallback onEarlier;
  final VoidCallback onLater;
  final VoidCallback onHere;
  final CrossAxisAlignment alignment;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignment,
      children: [
        Text(
          label,
          textDirection: labelDirection,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Row(
          mainAxisAlignment: alignment == CrossAxisAlignment.start
              ? MainAxisAlignment.start
              : MainAxisAlignment.end,
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              tooltip: earlierTooltip,
              visualDensity: VisualDensity.compact,
              onPressed: enabled ? onEarlier : null,
            ),
            // Schere statt Text: „Anfang hier“/„Ende hier“ wirkte als Knopf
            // zwischen den Pfeilen sperrig. Die Seite (links Anfang, rechts
            // Ende) sagt, welcher Griff gesetzt wird; der Text bleibt als
            // Tooltip und für Screenreader.
            if (showHere)
              IconButton.filledTonal(
                icon: const Icon(Icons.content_cut, size: 20),
                tooltip: hereLabel,
                visualDensity: VisualDensity.compact,
                onPressed: enabled ? onHere : null,
              ),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              tooltip: laterTooltip,
              visualDensity: VisualDensity.compact,
              onPressed: enabled ? onLater : null,
            ),
          ],
        ),
      ],
    );
  }
}
