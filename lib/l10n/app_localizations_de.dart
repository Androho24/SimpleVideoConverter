// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get qualityLabel => 'Qualität';

  @override
  String get quality2160pHigh => '2160p hoch';

  @override
  String get quality2160pMedium => '2160p mittel';

  @override
  String get quality2160pLow => '2160p niedrig';

  @override
  String get quality2160pVeryLow => '2160p sehr niedrig';

  @override
  String get quality1440pHigh => '1440p hoch';

  @override
  String get quality1440pMedium => '1440p mittel';

  @override
  String get quality1440pLow => '1440p niedrig';

  @override
  String get quality1440pVeryLow => '1440p sehr niedrig';

  @override
  String get quality1080pHigh => '1080p hoch';

  @override
  String get quality1080pMedium => '1080p mittel';

  @override
  String get quality1080pLow => '1080p niedrig';

  @override
  String get quality1080pVeryLow => '1080p sehr niedrig';

  @override
  String get quality720pHigh => '720p hoch';

  @override
  String get quality720pMedium => '720p mittel';

  @override
  String get quality720pLow => '720p niedrig';

  @override
  String get quality720pVeryLow => '720p sehr niedrig';

  @override
  String get quality480pHigh => '480p hoch';

  @override
  String get quality480pMedium => '480p mittel';

  @override
  String get quality480pLow => '480p niedrig';

  @override
  String get quality480pVeryLow => '480p sehr niedrig';

  @override
  String get quality360pHigh => '360p hoch';

  @override
  String get quality360pMedium => '360p mittel';

  @override
  String get quality360pLow => '360p niedrig';

  @override
  String get quality360pVeryLow => '360p sehr niedrig';

  @override
  String get mute => 'Stummschalten';

  @override
  String get ok => 'OK';

  @override
  String get selectVideo => 'Video auswählen';

  @override
  String get videoLoading => 'Video wird geladen…';

  @override
  String get modeNormal => 'Normal';

  @override
  String get modeExpert => 'Expert';

  @override
  String get invalidVideoFile => 'Bitte eine gültige Videodatei auswählen.';

  @override
  String sharedVideoReadError(String button) {
    return 'Das geteilte Video konnte nicht gelesen werden. Öffne es in der App über „$button“.';
  }

  @override
  String get fileLoadError =>
      'Das Video konnte nicht gelesen werden. Kopiere es in den internen Speicher und versuche es erneut.';

  @override
  String get errorDetails => 'Details';

  @override
  String get previewNotAvailable =>
      'Vorschau nicht verfügbar. Das Video kann trotzdem konvertiert werden.';

  @override
  String get previewNotAvailableLabel =>
      'Vorschau nicht verfügbar\n(Auflösung zu hoch für dieses Gerät)';

  @override
  String get noVideoLoaded => 'Bitte zuerst ein Video laden.';

  @override
  String get cancelConversionTitle => 'Konvertierung abbrechen?';

  @override
  String get cancelConversionContent =>
      'Die bisherige Verarbeitung geht verloren.';

  @override
  String get continueConversion => 'Weiter';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get discardVideoTitle => 'Video verwerfen?';

  @override
  String get discardVideoContent =>
      'Das konvertierte Video wird gelöscht und nicht gespeichert.';

  @override
  String get keep => 'Behalten';

  @override
  String get discard => 'Verwerfen';

  @override
  String get save => 'Speichern';

  @override
  String get saveVideoDialogTitle => 'Video speichern';

  @override
  String get savedSuccess => 'Gespeichert!';

  @override
  String get open => 'Öffnen';

  @override
  String get openGallery => 'Galerie öffnen';

  @override
  String get openVideo => 'Video öffnen';

  @override
  String get autoSaveTitle => 'Videos automatisch in der Galerie speichern';

  @override
  String get autoSaveSubtitle =>
      'Videos werden nach der Konvertierung automatisch gespeichert.';

  @override
  String get videoCodecTitle => 'Video-Codec';

  @override
  String get videoCodecSubtitle =>
      'Video-Codec für Konvertierungen im normalen Modus';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC oder AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 bietet die beste Kompatibilität und wird meist schneller konvertiert.\n\nH.265/HEVC kann bei vergleichbarer Bildqualität kleinere Dateien erzeugen, benötigt aber länger. Ältere Geräte oder Apps können das Ergebnis möglicherweise nicht abspielen.\n\nAV1 ist ein moderner Codec für kleine Dateien. Ältere Geräte und Apps können das Ergebnis oft nicht abspielen.\n\nAlle Encoder sind in der App enthalten und unabhängig von den auf dem Gerät installierten Codecs.';

  @override
  String get saveError =>
      'Fehler beim Speichern. Möglicherweise nicht genug Speicherplatz.';

  @override
  String get saveErrorOutOfMemory =>
      'Nicht genug Arbeitsspeicher zum Speichern. Versuche es mit einem kürzeren Clip oder niedrigerer Qualität.';

  @override
  String get conversionDone => 'Fertig!';

  @override
  String conversionProgress(String percent) {
    return 'Konvertierung: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Konvertierung fehlgeschlagen: $error';
  }

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get licensesTitle => 'Lizenzen';

  @override
  String get licensesSubtitle => 'Open-Source-Lizenzen dieser App';

  @override
  String get gplLicenseTitle => 'GPL-3.0 Lizenztext';

  @override
  String get sourceCodeTitle => 'Quellcode (GitHub)';

  @override
  String get privacyPolicyTitle => 'Datenschutzerklärung';

  @override
  String get adConsentTitle => 'Datenschutz-Einstellungen';

  @override
  String get imprintTitle => 'Impressum';

  @override
  String get linkOpenError => 'Link konnte nicht geöffnet werden.';

  @override
  String get muteTooltip => 'Stummschalten erklärt';

  @override
  String get muteInfoContent =>
      'Entfernt den Ton vollständig aus dem konvertierten Video.\n\nNützlich z.B. um Hintergrundgeräusche zu entfernen oder die Dateigröße zu reduzieren.';

  @override
  String estimatedSize(String size) {
    return 'Geschätzte Größe: $size MB';
  }

  @override
  String get convertButton => 'Konvertieren';

  @override
  String get crfLabel => 'Videoqualität (CRF)';

  @override
  String get crfInfoTitle => 'CRF — Videoqualität';

  @override
  String get crfInfoContent =>
      '18 → visuell nahezu verlustfrei\n23 → Standard (gute Balance)\n28 → sichtbare Qualitätseinbußen\n51 → niedrigste Qualität\n\nEmpfehlung: 18–28\n\nH.265: 28 ergibt deutlich kleinere Dateien bei etwas geringerer Qualität als H.264 mit 23.';

  @override
  String get crfInfoContentWideScale =>
      '25 → visuell nahezu verlustfrei\n30 → Standard (gute Balance)\n38 → sichtbare Qualitätseinbußen\n63 → niedrigste Qualität\n\nEmpfehlung: 25–38\n\nVP9 und AV1 nutzen eine 0–63-Skala: Derselbe Wert entspricht einer anderen Qualität als bei H.264/H.265.';

  @override
  String get resolutionLabel => 'Auflösung';

  @override
  String get resolutionInfoTitle => 'Gängige Auflösungen';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 ×  720 — HD\n 854 ×  480 — 480p\n 640 ×  360 — 360p\n 426 ×  240 — 240p\n\nTipp: Ein Feld leer lassen = das andere wird proportional berechnet.';

  @override
  String get widthLabel => 'Breite';

  @override
  String get heightLabel => 'Höhe';

  @override
  String get emptyEqualsOriginal => 'Leer = Original';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Frames pro Sekunde';

  @override
  String get fpsInfoContent =>
      'Orig  → FPS des Quellvideos beibehalten\n24    → Kino-Standard\n25    → PAL/TV-Standard (Europa)\n30    → NTSC/TV, Social Media\n60    → Flüssig, Gaming, Sport';

  @override
  String get audioBitrateLabel => 'Audio-Bitrate';

  @override
  String get silent => 'Stumm';

  @override
  String get audioBitrateInfoContent =>
      'Stumm    → kein Audio\n64 kbps  → Sprache, Podcasts\n96 kbps  → gute Sprachqualität\n128 kbps → Standard-Musik\n192 kbps → hohe Audioqualität\n320 kbps → maximale MP3-Qualität';

  @override
  String get audioCodecLabel => 'Audio-Codec';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → beste Kompatibilität und meist schnellere Kodierung\nH.265 → kleinere Dateien bei vergleichbarer Qualität, langsamere Kodierung\nVP9 → effizienter offener Codec für WebM und MKV, langsamere Softwarekodierung\nAV1 → moderner Codec für kleine Dateien, ausschließlich Softwarekodierung\nXvid → älterer MPEG-4-Codec für AVI und ältere Wiedergabegeräte\n\nDie verfügbaren Ausgabeformate richten sich nach dem gewählten Video- und Audio-Codec.';

  @override
  String get xvidLegacyLabel => 'Xvid (Legacy)';

  @override
  String get av1SlowHint =>
      'AV1 wird ausschließlich per Software kodiert und ist deutlich langsamer als H.264/H.265.';

  @override
  String get av1HighResHint =>
      'Oberhalb von 720p lohnt es sich, vorher herunterzuskalieren.';

  @override
  String get audioCodecInfoContent =>
      'AAC → Standard für MP4, beste Kompatibilität\nMP3 → weit verbreiteter Legacy-Codec\nOpus → modern und effizient, ideal für WebM und MKV\nAC3 → Dolby Digital, nur bei Surround-Quellen (≥ 3 Kanäle) verfügbar\nVorbis → offener Codec für WebM und MKV\n\nNicht kompatible Output-Formate werden automatisch deaktiviert.';

  @override
  String get outputFormatLabel => 'Output-Format';

  @override
  String get outputFormatInfoContent =>
      'MP4 → universell, beste Kompatibilität\nMKV → flexibler Container für alle angebotenen Codecs\nMOV → Apple-/QuickTime-Workflows\nAVI → Legacy-Format mit Xvid\nMPEG-TS → Transportstrom für TV und Streaming\nWebM → modernes Webformat mit VP9 und Opus oder Vorbis\n\nNicht kompatible Formate werden gedimmt dargestellt. Bei der Auswahl werden der Standard-Video-Codec und, falls nötig, ein passender Audio-Codec automatisch eingestellt.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '$videoCodec + $audioCodec wird unterstützt von: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'Output-Format wurde auf $format geändert.';
  }

  @override
  String get orig => 'Orig';

  @override
  String get resolutionExplainTitle => 'Was bedeuten die Auflösungen?';

  @override
  String get resolutionExplainContent =>
      '360p  (640×360)   → sehr kleine Datei,\nz.B. für WhatsApp\n\n480p  (854×480)   → Standard Definition (SD)\n\n720p  (1280×720)  → HD, gut für mobile Geräte\n\n1080p (1920×1080) → Full HD, Standard für\n                          YouTube & TV\n\nHoch/Mittel/Niedrig beschreibt die Qualität bei gleicher Auflösung — höher = größere Datei.';

  @override
  String get resolutionTooltip => 'Auflösungen erklärt';

  @override
  String get trimArea => 'Trim-Bereich';

  @override
  String trimStartLabel(String time) {
    return 'Anfang: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Ende: $time';
  }

  @override
  String get trimStartHere => 'Anfang hier';

  @override
  String get trimEndHere => 'Ende hier';

  @override
  String get trimNudgeEarlier => '0,1 s früher';

  @override
  String get trimNudgeLater => '0,1 s später';

  @override
  String get adLoading => 'Werbung wird geladen…';

  @override
  String get convertedPrefix => 'konvertiert_';

  @override
  String get removeAdsTitle => 'Werbung entfernen';

  @override
  String removeAdsSubtitle(String price) {
    return 'Einmaliger Kauf – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Werbefrei ✓';

  @override
  String get removeAdsActiveSubtitle => 'Danke für deine Unterstützung!';

  @override
  String get restorePurchasesTitle => 'Kauf wiederherstellen';

  @override
  String get purchaseButton => 'Kaufen';

  @override
  String get purchaseError => 'Kauf fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get purchaseSuccess => 'Danke! Werbung wurde deaktiviert.';

  @override
  String get appName => 'Video Konverter';

  @override
  String get audioOnly => 'Nur Audio';

  @override
  String get audioOnlyTooltip => 'Nur Audio erklärt';

  @override
  String get audioOnlyInfoContent =>
      'Extrahiert nur die Audiospur aus dem Video – kein Bild.\n\nNormal-Modus: MP3 mit 192 kbps.\nExpert-Modus: Codec und Bitrate aus den Audio-Einstellungen.\n\nNützlich um z.B. Musik oder Podcasts aus Videos zu speichern.';

  @override
  String get aspectLocked => 'Seitenverhältnis gesperrt';

  @override
  String get aspectUnlocked => 'Seitenverhältnis frei';

  @override
  String get cpuWarningTitle => 'Große Datei';

  @override
  String get cpuWarningContent =>
      'Dieses Video ist länger als 5 Minuten. Auf älteren Geräten kann die Konvertierung zu hoher Prozessorauslastung führen – das ist normal.\n\nDu kannst das Handy einfach daneben legen, die App läuft im Hintergrund weiter.';

  @override
  String get cpuWarningCheckbox => 'Nicht mehr anzeigen';

  @override
  String get storageWarningTitle => 'Nicht genug Speicherplatz';

  @override
  String storageWarningContent(String available, String required) {
    return 'Dein Gerät hat nur noch $available MB frei. Für die Konvertierung werden ca. $required MB benötigt. Bitte gib zuerst Speicher frei.';
  }

  @override
  String get feedbackTitle => 'Feedback & Support';

  @override
  String get feedbackSubtitle => 'Bugs, Verbesserungen oder Feedback senden';

  @override
  String get feedbackCategoryLabel => 'Kategorie';

  @override
  String get feedbackCategoryBug => 'Bug melden';

  @override
  String get feedbackCategoryFeature => 'Verbesserungsvorschlag';

  @override
  String get feedbackCategoryFeedback => 'Allgemeines Feedback';

  @override
  String get feedbackMessageHint => 'Beschreibe dein Anliegen…';

  @override
  String get feedbackSendButton => 'Senden';

  @override
  String get notificationPermissionTitle => 'Hintergrundkonvertierung';

  @override
  String get notificationPermissionContent =>
      'Erlaube Benachrichtigungen, damit die Konvertierung weiterlaufen kann, während du andere Apps nutzt. Ohne diese Berechtigung muss die App geöffnet bleiben.';

  @override
  String get notificationPermissionNotNow => 'Nicht jetzt';

  @override
  String get notificationPermissionAllow => 'Erlauben';

  @override
  String get notificationPermissionDenied =>
      'Aktiviere Benachrichtigungen in den Einstellungen für die Hintergrundkonvertierung.';

  @override
  String get notificationPermissionOpenSettings => 'Einstellungen';

  @override
  String get backButton => 'Zurück';

  @override
  String get appSettingsTitle => 'App-Einstellungen';

  @override
  String get appSettingsSubtitle => 'Autospeichern & Datenschutz';

  @override
  String get openSourceTitle => 'Open Source';

  @override
  String get openSourceSubtitle => 'Lizenzen & Quellcode';

  @override
  String get openSourceLicensesTitle => 'Open Source Lizenzen';

  @override
  String get legalSectionTitle => 'Rechtliches';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Encoding-Modus';

  @override
  String get encodingModeCrf => 'Qualität (CRF)';

  @override
  String get encodingModeBitrate => 'Bitrate';

  @override
  String get audioTrackLabel => 'Tonspur';

  @override
  String get audioTrackAll => 'Alle Tonspuren';

  @override
  String get audioTrackDefault => 'Standardspur';

  @override
  String get audioTrackInfoContent =>
      'Manche Videos enthalten mehrere Tonspuren, zum Beispiel in verschiedenen Sprachen. Wähle, welche übernommen wird.\n\nWenn du alle Tonspuren übernimmst, wird die Datei größer. Umschalten lassen sie sich nur in Playern, die das unterstützen.\n\nDie Vorschau spielt eventuell eine andere Tonspur ab.';

  @override
  String get audioChannelsLabel => 'Audiokanäle';

  @override
  String get audioChannelsInfoContent =>
      'Original → Kanal-Layout der Quelle beibehalten\nStereo → 2.0 (Downmix falls nötig)\nMono → 1 Kanal (kleinste Datei)\n5.1 → 6-Kanal Surround (nur bei Surround-Quellen)\n\nDownmixing (z. B. 5.1 → Stereo) wird unterstützt. Upmixing wird nicht angeboten.';

  @override
  String get audioChannelOriginal => 'Original';

  @override
  String get audioChannelStereo => 'Stereo';

  @override
  String get audioChannelMono => 'Mono';

  @override
  String get targetBitrateLabel => 'Ziel-Bitrate';

  @override
  String get targetBitrateInfoTitle => 'Ziel-Bitrate';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → starke Kompression, für Messenger\n4–8 Mbps → normale/gute Qualität bei 1080p\n12 Mbps → hohe Qualität bei 1080p / niedrige Qualität bei 4K\n20 Mbps → 4K-Streaming-Qualität\n\nEigener Wert: über das Stiftsymbol (500–100000 kbps)\n\nIm Gegensatz zu CRF kann die Qualität je nach Szene variieren. Für bessere Ergebnisse bei gleicher Dateigröße CRF verwenden.';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 und AV1 erreichen dieselbe Qualität mit etwa der Hälfte dieser Bitraten.';

  @override
  String get rateAppTitle => 'App bewerten';

  @override
  String get proHintTitle => 'Werbefrei nutzen';

  @override
  String get proHintBody =>
      'Entferne Werbung dauerhaft mit einem einmaligen Kauf. Vielen Dank für deine Unterstützung.';

  @override
  String get proHintLater => 'Später';

  @override
  String get restoreError =>
      'Käufe konnten nicht wiederhergestellt werden. Der Play Store ist gerade nicht erreichbar – bitte erneut versuchen.';

  @override
  String get restoreNoPurchases => 'Keine früheren Käufe gefunden.';

  @override
  String get hdrCodecSwitched =>
      'HDR-Video erkannt — für dieses Video wird H.265 verwendet, damit die Farben erhalten bleiben.';

  @override
  String get themeTitle => 'Darstellung';

  @override
  String get themeSubtitle => 'Systemeinstellung oder helles/dunkles Design';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get targetBitrateEditTooltip => 'Bitrate eingeben';

  @override
  String targetBitrateRangeHint(String range) {
    return 'Erlaubter Bereich: $range';
  }

  @override
  String get hwEncoderTitle => 'Hardware-Encoder (schnell)';

  @override
  String get hwEncoderSubtitle =>
      'Deutlich schneller, braucht für die gleiche Qualität aber etwa die doppelte Bitrate. Nur im Bitrate-Modus.';

  @override
  String get hwEncoderHdrHint =>
      'HDR-Video — wird mit dem Software-Encoder konvertiert, damit HDR erhalten bleibt.';

  @override
  String get hwEncoderFallback =>
      'Hardware-Encoder fehlgeschlagen — es wird mit dem Software-Encoder konvertiert.';

  @override
  String hwEncoderContainerHint(String format) {
    return '$format unterstützt der Hardware-Encoder nicht — dieses Format wird mit dem Software-Encoder konvertiert.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Hardware-Encoder ausgeschaltet — er unterstützt nur den Bitrate-Modus.';

  @override
  String get resolutionPresetLabel => 'Vorgabe';

  @override
  String get resolutionOriginal => 'Original';

  @override
  String get resolutionCustom => 'Benutzerdefiniert';

  @override
  String get aspectRatioLabel => 'Seitenverhältnis';

  @override
  String get aspectOriginal => 'Original';

  @override
  String get aspectCustom => 'Benutzerdefiniert';

  @override
  String get fitModeLabel => 'Anpassung';

  @override
  String get fitPad => 'Balken';

  @override
  String get fitCrop => 'Zuschneiden';

  @override
  String get fitStretch => 'Strecken';

  @override
  String get fitModeInfoContent =>
      'Das Ziel hat ein anderes Seitenverhältnis als das Video.\n\nBalken → das ganze Bild bleibt sichtbar, schwarze Balken füllen den Rest\nZuschneiden → die Bildmitte bleibt sichtbar, die Ränder fallen weg\nStrecken → das Bild wird verzerrt, bis es den Rahmen füllt';

  @override
  String get deleteOriginal => 'Original löschen';

  @override
  String get originalTrashed =>
      'Original in den Papierkorb verschoben — dort lässt es sich wiederherstellen.';

  @override
  String get originalTrashFailed =>
      'Das Original konnte nicht gelöscht werden.';

  @override
  String get burnInSubtitlesLabel => 'Untertitel hinzufügen';

  @override
  String get burnInSubtitlesInfoContent =>
      'Fest: Die Untertitel werden ins Videobild gezeichnet. Sie sind in jedem Player sichtbar und lassen sich später nicht mehr ausschalten. Bei Videos, die in HDR bleiben, können sie sehr hell wirken.\n\nZuschaltbar: Die Untertitel werden als eigene Spur hinzugefügt, die sich im Player ein- und ausschalten lässt. Nicht jeder Player zeigt sie an, und beim Teilen des Videos gehen sie oft verloren. Nicht verfügbar für AVI und MPEG-TS.\n\nUnterstützt SRT- und ASS-Dateien. ASS-Formatierungen und -Positionen bleiben bei „Fest“ und in MKV-Dateien vollständig erhalten. Andere Formate behalten nur einen Teil der Formatierung und keine Positionen.';

  @override
  String get subtitleModeBurnIn => 'Fest';

  @override
  String get subtitleModeTrack => 'Zuschaltbar';

  @override
  String get subtitleTrackEmpty =>
      'Im gewählten Ausschnitt des Videos gibt es keine Untertitel.';

  @override
  String get sharedVideoBusy =>
      'Bitte schließe zuerst die aktuelle Konvertierung ab und teile das Video dann erneut.';

  @override
  String get burnInSubtitlesSelect => 'SRT- oder ASS-Datei auswählen';

  @override
  String get burnInSubtitlesRemove => 'Untertiteldatei entfernen';

  @override
  String get burnInSubtitlesUnsupported =>
      'Bitte eine .srt- oder .ass-Datei auswählen.';

  @override
  String get burnInSubtitlesInvalid =>
      'Diese Untertiteldatei ist nicht lesbar oder enthält keine gültigen Untertitel.';

  @override
  String get burnInSubtitlesMissing =>
      'Die Untertiteldatei ist nicht mehr verfügbar. Bitte erneut auswählen.';

  @override
  String get subtitleTextSizeLabel => 'Textgröße';

  @override
  String get subtitleTextSizeSmall => 'Klein';

  @override
  String get subtitleTextSizeMedium => 'Mittel';

  @override
  String get subtitleTextSizeLarge => 'Groß';

  @override
  String get subtitlePositionLabel => 'Position';

  @override
  String get subtitlePositionBottom => 'Unten';

  @override
  String get subtitlePositionTop => 'Oben';

  @override
  String get subtitleBackgroundTitle => 'Grauer Hintergrund';

  @override
  String batchSummary(int count, String duration) {
    return '$count Videos · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'Kürzen und Untertitel gibt es nur bei einem einzelnen Video.';

  @override
  String batchUnreadable(int count) {
    return 'Einige Videos ließen sich nicht lesen und fehlen ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'Nur die ersten $max Videos wurden übernommen.';
  }

  @override
  String get batchRemoveVideo => 'Entfernen';

  @override
  String get batchAudioFolderTitle => 'Audiodateien speichern';

  @override
  String get batchAudioFolderContent =>
      'Wähle einen Ordner für die Audiodateien. Alle Dateien dieses Durchgangs werden dort gespeichert.';

  @override
  String get batchChooseFolder => 'Ordner wählen';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Video $current von $total';
  }

  @override
  String get batchSkipVideo => 'Video überspringen';

  @override
  String get batchCancelContent =>
      'Bereits fertige Videos bleiben gespeichert.';

  @override
  String get batchStatusWaiting => 'Wartet';

  @override
  String get batchStatusSaved => 'Gespeichert';

  @override
  String get batchStatusFailed => 'Fehlgeschlagen';

  @override
  String get batchStatusSkipped => 'Übersprungen';

  @override
  String batchResult(int saved, int total) {
    return '$saved von $total gespeichert';
  }

  @override
  String get batchDeleteOriginals => 'Originale löschen';

  @override
  String get batchOriginalsTrashed =>
      'Originale in den Papierkorb verschoben — dort lassen sie sich wiederherstellen.';

  @override
  String get batchStatusNoAudio => 'Kein Ton';

  @override
  String get noAudioTrack => 'Dieses Video hat keine Tonspur.';

  @override
  String get batchNoAudioTracks => 'Keines dieser Videos hat eine Tonspur.';

  @override
  String get welcomeTitle => 'Willkommen beim Video Konverter';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'Tippe auf „$selectButton“, wähle eine Qualität und dann „$convertButton“. Alles läuft direkt auf deinem Handy, deine Videos werden nirgendwo hochgeladen.';
  }

  @override
  String get welcomeDiscover => 'Entdecke weitere Möglichkeiten';

  @override
  String get welcomeBatchTitle => 'Mehrere Videos auf einmal';

  @override
  String get welcomeBatchDescription =>
      'Markiere in der Auswahl mehrere Videos. Sie werden nacheinander mit denselben Einstellungen konvertiert.';

  @override
  String get welcomeShareTitle => 'Direkt aus der Galerie';

  @override
  String get welcomeShareDescription =>
      'Tippe in der Galerie bei einem Video auf „Teilen“ und wähle „Video Konverter“.';

  @override
  String get welcomeExpertTitle => 'Expert-Modus';

  @override
  String get welcomeExpertDescription =>
      'Bestimme Codec, Format, Auflösung und Bitrate selbst und füge Untertitel hinzu.';

  @override
  String get welcomeOutro => 'Viel Spaß beim Konvertieren!';

  @override
  String get welcomeStart => 'Los geht\'s';

  @override
  String get presetLabel => 'Voreinstellung';

  @override
  String get presetDefault => 'Standard';

  @override
  String get presetModified => 'Voreinstellung (geändert)';

  @override
  String get presetNew => 'Neue Voreinstellung';

  @override
  String get presetSave => 'Voreinstellung speichern';

  @override
  String get presetName => 'Name';

  @override
  String get presetSaveHint =>
      'Untertiteldatei und Trim-Bereich werden nicht gespeichert.';

  @override
  String get presetNameTaken => 'Dieser Name ist schon vergeben.';

  @override
  String presetOverwriteContent(String name) {
    return '„$name“ gibt es schon. Überschreiben?';
  }

  @override
  String get presetOverwrite => 'Überschreiben';

  @override
  String get presetRename => 'Voreinstellung umbenennen';

  @override
  String get presetDelete => 'Voreinstellung löschen';

  @override
  String presetDeleteContent(String name) {
    return 'Voreinstellung „$name“ löschen?';
  }

  @override
  String presetSaved(String name) {
    return 'Voreinstellung „$name“ gespeichert.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'Die Untertitel werden fest ins Bild gezeichnet. Sie sind in jedem Player sichtbar und lassen sich später nicht mehr ausschalten.\n\nUnterstützt SRT- und ASS-Dateien. Textgröße, Position und zuschaltbare Untertitel gibt es im Expert-Modus.';

  @override
  String get streamCopyLabel => 'Original (kopieren)';

  @override
  String get streamCopyInfoContent =>
      'Original (kopieren) übernimmt die Spur, ohne sie neu zu kodieren. Das geht sehr schnell und ohne Qualitätsverlust, die Datei wird aber auch nicht kleiner. Formate, die den Codec nicht aufnehmen können, sind gesperrt.';

  @override
  String get streamCopyVideoUse =>
      'Praktisch, wenn nur der Ton konvertiert werden und das Bild unverändert bleiben soll.';

  @override
  String get streamCopyAudioUse =>
      'Empfohlen, wenn nur das Video konvertiert werden und der Ton unverändert bleiben soll.';

  @override
  String get streamCopyVideoHint =>
      'Das Video wird unverändert kopiert. Qualität, Auflösung und Bildrate bleiben wie im Original.';

  @override
  String streamCopyStartHint(String time) {
    return 'Ein kopiertes Video kann nur an einem Keyframe beginnen. Es startet bei $time.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return '$format kann beim Kopieren des Videos keine Untertitel aufnehmen. Wähle ein anderes Format oder entferne die Untertitel.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Videos, die sich nicht kopieren lassen und neu kodiert werden: $count';
  }
}
