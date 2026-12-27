// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/expert_preset.dart';
import '../services/expert_preset_store.dart';

/// Auswahl der Voreinstellung mit Speichern, Anlegen, Umbenennen und Löschen.
class ExpertPresetBar extends StatelessWidget {
  final List<ExpertPreset> presets;

  /// Null = „Standard“.
  final ExpertPreset? active;

  /// Weichen die Einstellungen von der gewählten Voreinstellung ab?
  final bool modified;
  final ValueChanged<ExpertPreset?> onSelected;

  /// Übernimmt die Änderungen in die gewählte Voreinstellung.
  final ValueChanged<ExpertPreset> onSave;

  /// Legt aus den aktuellen Einstellungen eine neue Voreinstellung an.
  final VoidCallback onAdd;
  final ValueChanged<ExpertPreset> onRename;
  final ValueChanged<ExpertPreset> onDelete;

  const ExpertPresetBar({
    super.key,
    required this.presets,
    required this.active,
    required this.modified,
    required this.onSelected,
    required this.onSave,
    required this.onAdd,
    required this.onRename,
    required this.onDelete,
  });

  static const _defaultId = '';

  /// Schmaler als üblich, damit neben drei Knöpfen Platz für den Namen bleibt.
  static Widget _action(Widget button) =>
      SizedBox(width: 40, height: 48, child: button);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final active = this.active;
    final activeId = active?.id ?? _defaultId;

    DropdownMenuEntry<String> entry(String id, String name) =>
        DropdownMenuEntry(
          value: id,
          label: name,
          labelWidget: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
        );

    return Row(
      children: [
        Expanded(
          child: DropdownMenu<String>(
            // DropdownMenu übernimmt einen neuen Text für denselben Wert nicht
            // von selbst.
            key: ValueKey('expert_preset_${activeId}_${active?.name}'),
            expandedInsets: EdgeInsets.zero,
            requestFocusOnTap: false,
            menuHeight: 400,
            initialSelection: activeId,
            // Nicht hinter dem Namen: Dort würde es bei langen abgeschnitten.
            label: Text(modified ? l.presetModified : l.presetLabel),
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
              entry(_defaultId, l.presetDefault),
              for (final preset in presets) entry(preset.id, preset.name),
            ],
            onSelected: (id) {
              if (id == null) return;
              onSelected(
                id == _defaultId
                    ? null
                    : presets.firstWhere((preset) => preset.id == id),
              );
            },
          ),
        ),
        const SizedBox(width: 4),
        _action(
          IconButton(
            key: const ValueKey('expert_preset_save'),
            icon: const Icon(Icons.save_outlined),
            tooltip: l.presetSave,
            // „Standard“ lässt sich nicht ändern, nur als neue anlegen.
            onPressed: active != null && modified ? () => onSave(active) : null,
          ),
        ),
        _action(
          IconButton(
            key: const ValueKey('expert_preset_add'),
            icon: const Icon(Icons.add),
            tooltip: l.presetNew,
            onPressed: onAdd,
          ),
        ),
        _action(
          PopupMenuButton<ValueChanged<ExpertPreset>>(
            key: const ValueKey('expert_preset_menu'),
            enabled: active != null,
            onSelected: (action) => action(active!),
            itemBuilder: (_) => [
              PopupMenuItem(value: onRename, child: Text(l.presetRename)),
              PopupMenuItem(value: onDelete, child: Text(l.presetDelete)),
            ],
          ),
        ),
      ],
    );
  }
}

/// Fragt den Namen einer neuen Voreinstellung ab, und bei einem vergebenen
/// Namen, ob er überschrieben werden soll. Null bei Abbruch.
Future<String?> showNewPresetDialog(
  BuildContext context, {
  required ExpertPresetStore store,
  required String initialName,
}) => showDialog<String>(
  context: context,
  builder: (_) => _PresetNameDialog(
    initialName: initialName,
    title: (l) => l.presetNew,
    helperText: (l) => l.presetSaveHint,
    submit: (dialogContext, name) async {
      final existing = store.findByName(name);
      return existing == null ||
          await _confirm(
            dialogContext,
            content: (l) => l.presetOverwriteContent(existing.name),
            action: (l) => l.presetOverwrite,
          );
    },
  ),
);

/// Neuer Name für [preset]. Null bei Abbruch.
Future<String?> showRenamePresetDialog(
  BuildContext context, {
  required ExpertPresetStore store,
  required ExpertPreset preset,
}) => showDialog<String>(
  context: context,
  builder: (_) => _PresetNameDialog(
    initialName: preset.name,
    title: (l) => l.presetRename,
    validate: (l, name) {
      final existing = store.findByName(name);
      return existing == null || existing.id == preset.id
          ? null
          : l.presetNameTaken;
    },
  ),
);

Future<bool> confirmDeletePreset(BuildContext context, ExpertPreset preset) =>
    _confirm(
      context,
      content: (l) => l.presetDeleteContent(preset.name),
      action: (_) => MaterialLocalizations.of(context).deleteButtonTooltip,
    );

Future<bool> _confirm(
  BuildContext context, {
  required String Function(AppLocalizations) content,
  required String Function(AppLocalizations) action,
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (ctx) {
      final l = AppLocalizations.of(ctx)!;
      return AlertDialog(
        content: Text(content(l)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(action(l)),
          ),
        ],
      );
    },
  );
  return confirmed ?? false;
}

class _PresetNameDialog extends StatefulWidget {
  final String initialName;
  final String Function(AppLocalizations) title;
  final String Function(AppLocalizations)? helperText;

  /// Fehlertext zum Namen oder null.
  final String? Function(AppLocalizations, String name)? validate;

  /// Letzte Rückfrage vor dem Schließen; false hält den Dialog offen.
  final Future<bool> Function(BuildContext, String name)? submit;

  const _PresetNameDialog({
    required this.initialName,
    required this.title,
    this.helperText,
    this.validate,
    this.submit,
  });

  @override
  State<_PresetNameDialog> createState() => _PresetNameDialogState();
}

class _PresetNameDialogState extends State<_PresetNameDialog> {
  late final TextEditingController _controller;
  String? _error;

  @override
  void initState() {
    super.initState();
    // Markiert, damit Tippen den Vorschlag ersetzt.
    _controller = TextEditingController(text: widget.initialName)
      ..selection = TextSelection(
        baseOffset: 0,
        extentOffset: widget.initialName.length,
      );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final name = _controller.text.trim();
    if (name.isEmpty) return;
    final error = widget.validate?.call(AppLocalizations.of(context)!, name);
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    final accepted = await widget.submit?.call(context, name) ?? true;
    if (accepted && mounted) Navigator.pop(context, name);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(widget.title(l)),
      content: TextField(
        key: const ValueKey('expert_preset_name'),
        controller: _controller,
        autofocus: true,
        maxLength: ExpertPreset.maxNameLength,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(
          border: const OutlineInputBorder(),
          labelText: l.presetName,
          helperText: widget.helperText?.call(l),
          helperMaxLines: 4,
          errorText: _error,
          errorMaxLines: 3,
        ),
        onChanged: (_) => setState(() => _error = null),
        onSubmitted: (_) => _submit(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.cancel),
        ),
        TextButton(
          onPressed: _controller.text.trim().isEmpty ? null : _submit,
          child: Text(l.save),
        ),
      ],
    );
  }
}
