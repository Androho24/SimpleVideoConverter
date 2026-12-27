# Übersetzungen

Übernommen aus LevelBuddy (`tools/translations`) und auf Flutter-ARB umgestellt.

| Datei | Zweck |
|---|---|
| `TRANSLATION_GUIDE.md` | Regeln: App-Kontext, Anrede, Begriffe, Querverweise, Platz, Technik, RTL |
| `PROMPT_1_uebersetzen.md` | neue oder geänderte Texte übersetzen |
| `PROMPT_2_gegenpruefung.md` | frische Übersetzung durch ein anderes Modell prüfen |
| `PROMPT_3_nachpruefung.md` | veröffentlichte Sprachen vorsichtig nachprüfen |
| `run_agy.ps1` | startet die Prompts headless über `agy`, eine Sprache pro Lauf, parallel |
| `check_translations.py` | technische Prüfung (Keys, Platzhalter, Begriffe, Länge, RTL-Steuerzeichen) |
| `fill_missing.py` | ergänzt fehlende Keys auf Englisch mit Markierung, legt neue Sprachen an |

Berichte: `session-reports/translation/<task>_<code>.md` (lokal, nicht im Repo).

## Neue oder geänderte Texte

1. Englisch und Deutsch in `lib/l10n` pflegen.
2. `python tool/translations/fill_missing.py`, bei geändertem Inhalt zusätzlich `--mark <key> …`
3. `.\tool\translations\run_agy.ps1`
4. `.\tool\translations\run_agy.ps1 -Engine codex -Task gegenpruefung -Languages …`
5. `python tool/translations/check_translations.py --all`, dann `flutter gen-l10n` und `flutter test`

## Neue Sprache

`fill_missing.py --new <code>`, Anrede in den Leitfaden, `app_name` festlegen, dann wie oben. Außerdem prüfen:
`AppLocaleResolver`, `SubtitleService.legacyCharsetFor`, abweichender Android-Ordner in `l10n_files.py`.

## Hinweise

- Claude-Modelle in `agy` eignen sich hier nicht: Sie lesen über die Shell, die headless gesperrt ist, und schon
  vier abgebrochene Starts kosteten 14 % des Wochenkontingents (27.12.2026).
