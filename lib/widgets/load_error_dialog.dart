// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../services/gallery_service.dart';

/// Zeigt das technische Detail zu einem Video, das sich nicht laden ließ, mit
/// App-Version, Gerät und Dateisystem der Speicherkarte zum Kopieren. Ohne
/// das ließ sich eine Nutzermeldung (SD-Karte, Android 9) nicht eingrenzen.
/// Verschickt wird nichts, das macht der Nutzer selbst.
Future<void> showLoadErrorDialog(
  BuildContext context, {
  required String message,
  required String detail,
}) async {
  final report = [?await _appVersion(), ?await GalleryService.describeDevice()];
  if (!context.mounted) return;
  await showDialog<void>(
    context: context,
    builder: (_) => LoadErrorDialog(
      message: message,
      report: [...report, detail].join('\n'),
    ),
  );
}

Future<String?> _appVersion() async {
  try {
    final info = await PackageInfo.fromPlatform();
    return 'App ${info.version}+${info.buildNumber}';
  } catch (_) {
    return null;
  }
}

class LoadErrorDialog extends StatelessWidget {
  const LoadErrorDialog({
    super.key,
    required this.message,
    required this.report,
  });

  final String message;
  final String report;

  @override
  Widget build(BuildContext context) {
    // Beide Beschriftungen bringt Flutter in allen App-Sprachen mit.
    final material = MaterialLocalizations.of(context);
    return AlertDialog(
      scrollable: true,
      title: Text(message),
      content: SelectableText(
        report,
        style: Theme.of(
          context,
        ).textTheme.bodySmall?.copyWith(fontFamily: 'monospace'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(material.closeButtonLabel),
        ),
        TextButton(
          onPressed: () async {
            await Clipboard.setData(ClipboardData(text: report));
            if (context.mounted) Navigator.pop(context);
          },
          child: Text(material.copyButtonLabel),
        ),
      ],
    );
  }
}
