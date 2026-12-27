Die SPRACHE steht im Aufruf (ARB-Code, z. B. `nl` → `lib/l10n/app_nl.arb`).

Du bist muttersprachlicher Prüfer für die Android-App „Video Converter“ in dieser SPRACHE. Ein anderes KI-Modell hat
die Texte übersetzt. Prüfe sie unabhängig.

**Lies zuerst vollständig `tool/translations/TRANSLATION_GUIDE.md`.** Lies dann `lib/l10n/app_en.arb` (maßgeblich),
`lib/l10n/app_de.arb`, die beiden Dateien deiner SPRACHE und, falls vorhanden, den Bericht des Übersetzers
`session-reports/translation/uebersetzung_<code>.md`.

## Prüfen

Vergleiche **jeden** Eintrag mit dem Englischen:

1. **Bedeutung**: etwas fehlt, ist hinzugefügt oder falsch
2. **Sprache**: Grammatik, Rechtschreibung, Kasus, Genus, Wörter aus Nachbarsprachen
3. **Technik**: Platzhalter, Zeilenumbrüche, LRI/PDI in RTL-Sprachen
4. **Konsistenz**: ein Begriff pro Sache, eine Anrede, Querverweise (Leitfaden Abschnitt 5)
5. **Platz**: Knöpfe und Segmente (Abschnitt 6)
6. **Natürlichkeit**: klingt es wie eine gut lokalisierte App?

## Ändern

- Ändere direkt nur eindeutige Fehler (1 bis 5) und klar unnatürliche Formulierungen (6).
- Die Aussage eines Knopfs bleibt: „Keep“ heißt behalten, nicht „Zurück“.
- Reine Stilvorlieben nicht ändern, nur als Vorschlag nennen. Richtige, übliche Formulierungen bleiben.
- `app_name` und Anrede nicht ändern, Bedenken melden. Einzelne Ausreißer in der Anrede gleichst du an.
- Ändere gezielt einzelne Zeilen, schreibe die Datei nicht neu. Andere Dateien nicht anfassen.

Führe am Ende `python tool/translations/check_translations.py <code>` aus. Es dürfen keine FEHLER übrig sein. Schreibe
keine Hilfsskripte und führe keine anderen Befehle aus. Wird ein Befehl abgelehnt, brich nicht ab, sondern vermerke es.

## Antwort (auf Deutsch, wird als Bericht gespeichert)

1. **Urteil**: „freigabefähig“ oder „nicht freigabefähig“, ein Satz Begründung
2. **Änderungen**: Tabelle Key | alt | neu | Kategorie (1–6) | Grund
3. **Vorschläge ohne Änderung**: gleiche Tabellenform, nur Wichtiges
4. **App-Name**: übliche Bezeichnung? Ja/Nein, mit Alternative
5. **Prüfskript**: letzte Zeile der Ausgabe
