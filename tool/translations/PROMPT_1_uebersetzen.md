Die SPRACHE steht im Aufruf (ARB-Code, z. B. `nl` → `lib/l10n/app_nl.arb`).

Du übersetzt die Android-App „Video Converter“ in diese SPRACHE. Arbeite als erfahrener muttersprachlicher
Software-Lokalisierer.

**Lies zuerst vollständig `tool/translations/TRANSLATION_GUIDE.md`.** Die Regeln dort sind verbindlich. Lies dann
`lib/l10n/app_en.arb` (maßgeblich, mit Erklärungen), `lib/l10n/app_de.arb` und die beiden Dateien deiner SPRACHE.

## Aufgabe

1. Übersetze jeden Eintrag mit `TODO-TRANSLATE`-Markierung in beiden Dateien und lösche die Markierung.
   Du darfst die ARB-Datei am Stück neu schreiben, wenn alle Keys in derselben Reihenfolge erhalten bleiben.
2. `app_name` nicht ändern, ebenso `appName` (nur die Markierung löschen).
3. Achte auf eine durchgängige Anrede, einen Begriff pro Sache, passende Querverweise (Leitfaden Abschnitt 5),
   kurze Knöpfe und natürliche Formulierungen, wie sie ein Muttersprachler in einer App erwartet.
4. Lies am Ende die ganze Datei noch einmal als Muttersprachler und verbessere, was holprig klingt.

## Abschluss

Führe `python tool/translations/check_translations.py <code>` aus, bis „OK“ kommt. Prüfe auch die HINWEISE. Schreibe
keine Hilfsskripte und führe keine anderen Befehle aus. Wird ein Befehl abgelehnt, brich nicht ab, sondern vermerke es.

## Antwort (auf Deutsch, wird als Bericht gespeichert)

1. **Anrede** und **App-Name** (passt / Bedenken mit Alternative)
2. **Begriffe**: trim, crop, preset, track, Permanent, Switchable, re-encode, keyframe, encoder, Expert mode
3. **Offene Punkte**: Unsicherheiten, evtl. zu lange Knöpfe, fragwürdige Stellen im englischen Quelltext
4. **Prüfskript**: letzte Zeile der Ausgabe
