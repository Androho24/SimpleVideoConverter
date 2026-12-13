// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

Future<void> showWelcomeDialog(BuildContext context) =>
    showDialog<void>(context: context, builder: (_) => const WelcomeDialog());

/// Kurzer Überblick beim ersten Start nach der Installation. Wann er
/// erscheint, entscheidet der WelcomeService.
///
/// Nur Funktionen, die man nicht von selbst findet. Was der Startbildschirm
/// ohnehin zeigt (Zuschneiden, Nur Audio), fehlt bewusst, damit der Dialog
/// kurz bleibt.
class WelcomeDialog extends StatelessWidget {
  const WelcomeDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    // scrollable: Titel und Inhalt scrollen bei großer Schrift oder im
    // Querformat, der Knopf bleibt darunter immer sichtbar.
    return AlertDialog(
      scrollable: true,
      title: Text(l.welcomeTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Knopfbeschriftungen als Platzhalter, damit der Text in jeder
          // Sprache genau die Wörter nennt, die auf dem Bildschirm stehen.
          Text(l.welcomeIntro(l.selectVideo, l.convertButton)),
          const SizedBox(height: 20),
          Text(
            l.welcomeDiscover,
            style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          _WelcomeRow(
            emoji: '🗂️',
            title: l.welcomeBatchTitle,
            description: l.welcomeBatchDescription,
          ),
          _WelcomeRow(
            emoji: '📤',
            title: l.welcomeShareTitle,
            description: l.welcomeShareDescription,
          ),
          _WelcomeRow(
            emoji: '⚙️',
            title: l.welcomeExpertTitle,
            description: l.welcomeExpertDescription,
          ),
          const SizedBox(height: 20),
          Text(l.welcomeOutro),
        ],
      ),
      actions: [
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l.welcomeStart),
          ),
        ),
      ],
    );
  }
}

class _WelcomeRow extends StatelessWidget {
  final String emoji;
  final String title;
  final String description;

  const _WelcomeRow({
    required this.emoji,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(description),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
