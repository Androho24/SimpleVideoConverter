Die SPRACHE steht im Aufruf (ARB-Code, z. B. `nl` → `lib/l10n/app_nl.arb`).

Du prüfst eine **bereits veröffentlichte** Übersetzung der Android-App „Video Converter“ als muttersprachlicher
Lektor. Sie wurde schon mehrfach durchgesehen, die meisten Einträge sind in Ordnung. Dass du wenig oder nichts
findest, ist ein gutes Ergebnis.

**Lies zuerst vollständig `tool/translations/TRANSLATION_GUIDE.md`.** Lies dann `lib/l10n/app_en.arb` (maßgeblich),
`lib/l10n/app_de.arb` und die beiden Dateien deiner SPRACHE. Vergleiche **jeden** Eintrag.

## Ändern

Ändere **nur nachweisbare Fehler**:

- falsche oder fehlende Bedeutung
- Grammatik- und Rechtschreibfehler, Wörter aus einer Nachbarsprache
- derselbe Begriff in derselben Datei unterschiedlich übersetzt, Querverweis passt nicht zur Beschriftung
- einzelne Ausreißer in der Anrede
- FEHLER aus dem Prüfskript

**Nicht ändern:** die Aussage eines Knopfs („Keep“ heißt behalten, nicht „Zurück“), Stil, gleichwertige Synonyme, Wortstellung, Anrede, `app_name`, `appName`, `modeNormal`,
`modeExpert`, landesübliche Einheiten (Mo, кбит/с). Im Zweifel stehen lassen und unter „Vorschläge“ nennen.
Deutsch (`de`) nur prüfen, **nichts** ändern.

Ändere gezielt einzelne Zeilen, schreibe die Datei nicht neu. Führe am Ende
`python tool/translations/check_translations.py <code>` aus. Schreibe keine Hilfsskripte und führe keine anderen
Befehle aus. Wird ein Befehl abgelehnt, brich nicht ab, sondern vermerke es.

## Antwort (auf Deutsch, wird als Bericht gespeichert)

1. **Änderungen**: Tabelle Key | alt | neu | Grund
2. **Vorschläge ohne Änderung**: gleiche Tabellenform, nur Wichtiges
3. **Prüfskript**: letzte Zeile der Ausgabe
