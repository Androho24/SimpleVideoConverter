# Übersetzungs-Leitfaden: Video Converter (Android, Flutter)

Gilt für Übersetzen (Prompt 1), Gegenprüfung (Prompt 2) und die Nachprüfung älterer Sprachen (Prompt 3).
Jede Sprache läuft einzeln, mehrere Läufe arbeiten gleichzeitig im selben Projekt.

## 1. Die App

„Video Converter“ konvertiert, verkleinert und kürzt Videos direkt auf dem Handy, ohne Upload.

- **Normal-Modus:** Video wählen, Qualität wählen (z. B. „1080p High“), konvertieren. Dazu Ton entfernen, nur Ton
  speichern, Untertitel hinzufügen, Anfang und Ende kürzen.
- **Expertenmodus:** Codec, Ausgabeformat, Auflösung, Seitenverhältnis, Bildrate, Bitrate, CRF, Audiokanäle,
  Untertitel und gespeicherte Voreinstellungen.
- **Batch:** mehrere Videos nacheinander mit denselben Einstellungen.
- **Einstellungen:** Speichern in der Galerie, Codec, Design hell/dunkel, Werbung entfernen (Einmalkauf), Feedback,
  Datenschutz, Lizenzen.

Zielgruppe: normale Handynutzer; der Expertenmodus richtet sich an Leute mit Vorwissen. Ton: klar, knapp,
freundlich, wie in einer gut gemachten App. Kein Werbedeutsch, nicht wörtlich übersetzen.

## 2. Dateien

| Datei | Rolle |
|---|---|
| `lib/l10n/app_en.arb` | **Englisch, maßgeblich.** Die Einträge `@key` erklären auf Deutsch, wo ein Text steht. |
| `lib/l10n/app_de.arb` | Deutsch, vom Entwickler gepflegt. Hilft beim Verstehen. |
| `lib/l10n/app_<code>.arb` | Texte deiner Sprache |
| `android/app/src/main/res/values/strings.xml` | Englisch: Name unter dem Icon (`app_name`), Benachrichtigungen |
| `android/app/src/main/res/values-<code>/strings.xml` | dasselbe in deiner Sprache |

Abweichende Android-Ordner: `he` → `values-iw`, `id` → `values-in`, `es_419` → `values-b+es+419`,
`pt_BR` → `values-pt-rBR`, `zh` → `values-zh-rCN`, `zh_TW` → `values-zh-rTW`.

Bearbeite **nur die beiden Dateien deiner Sprache**. Alles andere nicht anfassen, auch nicht `app_localizations*.dart`.

## 3. Anrede

Üblich ist, was moderne Apps der Sprache verwenden, nicht das deutsche „du“. **Eine** Anrede in der ganzen Datei.
Sprachen, die nicht in der Tabelle stehen, behalten die Anrede ihrer Datei.

| Code | Sprache | Vorgabe |
|---|---|---|
| `af` | Afrikaans | „jy“ |
| `ar` | Arabisch | modernes Hocharabisch, Imperativ männlich Singular wie in Apps üblich |
| `az` | Aserbaidschanisch | „siz“, lateinische Schrift |
| `bg` | Bulgarisch | „вие“ (z. B. „Изберете“) |
| `bn` | Bengalisch | „আপনি“ |
| `bs` | Bosnisch | „vi“, lateinische Schrift; bosnisch, nicht kroatisch oder serbisch |
| `et` | Estnisch | „sina“ |
| `fa` | Persisch | „شما“, Halbleerzeichen (ZWNJ) richtig setzen |
| `he` | Hebräisch | geschlechtsneutral (Infinitiv/Plural), sonst männlich Singular |
| `hy` | Armenisch | „դուք“ (ostarmenisch) |
| `is` | Isländisch | „þú“ |
| `kk` | Kasachisch | „сіз“, kyrillische Schrift, keine russischen Wörter, wo es kasachische gibt |
| `lt` | Litauisch | „jūs“ |
| `lv` | Lettisch | „jūs“ |
| `mk` | Mazedonisch | „вие“ |
| `mr` | Marathi | „तुम्ही“ |
| `ne` | Nepalesisch | „तपाईं“, keine Hindi-Wörter oder Hindi-Schreibweisen |
| `sq` | Albanisch | „ju“ |
| `sr` | Serbisch | „ви“, kyrillische Schrift |
| `sw` | Swahili | Imperativ Singular (z. B. „Chagua“) |
| `ur` | Urdu | „آپ“ |

## 4. App-Name

`app_name` (strings.xml) steht unter dem Icon, möglichst höchstens 15 Zeichen. In den 21 Sprachen der Tabelle oben
ist er schon eingetragen. **Nicht ändern**, Bedenken nur im Bericht nennen. `appName` in der ARB-Datei ist derselbe Name.
`welcomeShareDescription` zitiert den Eintrag im Teilen-Menü und muss `app_name` **zeichengenau** enthalten.
In `welcomeTitle` darf der Name gebeugt werden.

## 5. Begriffe

**Nicht übersetzen:** FFmpeg, H.264, H.265, HEVC, VP9, AV1, Xvid, AAC, MP3, Opus, AC3, Vorbis, MP4, MKV, MOV, AVI,
WebM, MPEG-TS, SRT, ASS, .srt, .ass, CRF, HDR, GPL, Dolby Digital, YouTube, WhatsApp, Play Store, GitHub,
Auflösungsnamen (1080p, 4K UHD, Full HD) und in neuen Sprachen auch kbps, Mbps, MB (stehen so fest im Programm).

Ein Begriff pro Sache, überall gleich:

| Englisch | Bedeutung |
|---|---|
| trim (`trim*`) | Video zeitlich kürzen. **Nicht** dasselbe Wort wie `fitCrop` (Bild zuschneiden) |
| Fit: Bars / Crop / Stretch (`fit*`) | Bild anpassen: schwarze Balken / Ränder abschneiden / verzerren |
| preset (`preset*`, `resolutionPresetLabel`) | gespeicherte Voreinstellung; anderes Wort als „Einstellungen“ und als `fitModeLabel` |
| presetDefault | „Standard“, Ausgangswerte der App |
| track | Tonspur bzw. Untertitelspur in der Datei |
| Permanent (`subtitleModeBurnIn`) | Untertitel sind fest im Bild und nicht abschaltbar |
| Switchable (`subtitleModeTrack`) | Untertitel sind eine eigene Spur, im Player **ein- und** ausschaltbar |
| Original (copy) (`streamCopyLabel`) | Spur unverändert übernehmen, ohne neu zu kodieren |
| re-encode | neu kodieren |
| keyframe | Schlüsselbild, üblicher Fachbegriff |
| hardware / software encoder | Encoder im Chip des Handys / Encoder im Programm |
| Silent / Mute | kein Ton / Ton aus dem Video entfernen |
| Imprint | Impressum, Anbieterkennzeichnung; üblicher Begriff |
| Privacy Settings (`adConsentTitle`) | Einwilligung für Werbung, nicht die Datenschutzerklärung |
| Appearance (`themeTitle`) | Darstellung hell/dunkel |

**Querverweise.** Diese Texte zitieren Beschriftungen und müssen dieselben Wörter verwenden:

- `burnInSubtitlesInfoContent`: Absatz 1 beginnt mit `subtitleModeBurnIn`, Absatz 2 mit `subtitleModeTrack`
- `streamCopyInfoContent` enthält `streamCopyLabel` zeichengenau
- `normalSubtitlesInfoContent`: `subtitleTextSizeLabel`, `subtitlePositionLabel`, `subtitleModeTrack`, `modeExpert`
- `presetSaveHint` → `trimArea`; `fitModeInfoContent` → `fitPad`, `fitCrop`, `fitStretch`
- `fpsInfoContent` → `orig`; `audioBitrateInfoContent` → `silent`
- `audioChannelsInfoContent` → `audioChannelOriginal`, `audioChannelStereo`, `audioChannelMono`
- `audioOnlyInfoContent`, `welcomeExpertTitle` → Modusnamen; `notificationPermissionDenied` → `notificationPermissionOpenSettings`
- `resolutionExplainContent` „High/Medium/Low“ → `quality1080pHigh`, `quality1080pMedium`, `quality1080pLow`

## 6. Platz

- Segmente nebeneinander, höchstens 14 Zeichen: `fitPad`, `fitCrop`, `fitStretch`, `subtitleModeBurnIn`,
  `subtitleModeTrack`, `modeNormal`, `modeExpert`; höchstens 9: `orig`, `audioChannelStereo`, `audioChannelMono`
- Knöpfe, Schalter und Statustexte (`batchStatus*`, `mute`, `audioOnly`, `save`, `keep` …) kurz halten
- Dialoge und Erklärungen dürfen länger sein

## 7. Technik

**ARB (JSON, UTF-8)**

- Keys und Reihenfolge nicht ändern, nichts hinzufügen oder löschen, ein Eintrag pro Zeile.
- Markierungszeilen `"@key": {"description": "TODO-TRANSLATE"}` nach dem Übersetzen löschen. Danach bleibt außer
  `"@@locale"` kein `@`-Eintrag übrig. Auf gültige Kommas achten.
- Platzhalter wie `{percent}` exakt übernehmen, sie dürfen im Satz wandern. Keine weiteren geschweiften Klammern.
- `\n` und `→` an denselben Stellen und in gleicher Anzahl. Leerzeichen zum Ausrichten vor `→` sind nicht wichtig.
- Apostroph normal schreiben. `"` im Text als `\"`, besser die typografischen Anführungszeichen der Sprache.
- Zahlen und Bereiche unverändert, immer Ziffern 0-9. Das Dezimalzeichen in `trimNudge*` richtet sich nach der Sprache.
- `convertedPrefix` ist der Anfang eines Dateinamens: ein Wort, ohne Leerzeichen, endet mit `_`.

**strings.xml:** Markierung `<!-- TODO-TRANSLATE -->` löschen, Apostroph als `\'`, `&` als `&amp;`, `…` als ein Zeichen.

**RTL (ar, fa, he, ur):** Lateinische und Zahlenausdrücke erscheinen sonst verdreht („2160 × 3840“). Schließe sie in
LRI/PDI ein, in ARB als `\u2066` … `\u2069` geschrieben:

- Maße, Bereiche und Zahl mit Einheit: `\u20663840 × 2160\u2069`, `\u206618–28\u2069`, `\u2066128 kbps\u2069`,
  `\u2066{size} MB\u2069`, `\u2066500 kbps–2 Mbps\u2069`
- gemischte lateinische Ausdrücke wie `\u2066H.264/H.265\u2069`, `\u20664K UHD\u2069`, `\u2066GPL-3.0\u2069`
- Platzhalter mit fremdem Inhalt (`{name}`, `{error}`, `{formats}`, `{time}`, `{price}`): `\u2066{time}\u2069`
- Der Pfeil heißt in diesen Sprachen `←`, damit er in Leserichtung zeigt (in den anderen Sprachen `→`)

## 8. Prüfskript

```
python tool/translations/check_translations.py <code>
```

FEHLER müssen alle weg. HINWEISE einzeln anschauen: „identisch zum Englischen“ kann richtig sein („Stereo“).
Kein Flutter- oder Gradle-Build, kein Commit, keine anderen Shell-Befehle.
