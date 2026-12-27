// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get qualityLabel => 'Kwaliteit';

  @override
  String get quality2160pHigh => '2160p Hoog';

  @override
  String get quality2160pMedium => '2160p Gemiddeld';

  @override
  String get quality2160pLow => '2160p Laag';

  @override
  String get quality2160pVeryLow => '2160p Zeer laag';

  @override
  String get quality1440pHigh => '1440p Hoog';

  @override
  String get quality1440pMedium => '1440p Gemiddeld';

  @override
  String get quality1440pLow => '1440p Laag';

  @override
  String get quality1440pVeryLow => '1440p Zeer laag';

  @override
  String get quality1080pHigh => '1080p Hoog';

  @override
  String get quality1080pMedium => '1080p Gemiddeld';

  @override
  String get quality1080pLow => '1080p Laag';

  @override
  String get quality1080pVeryLow => '1080p Zeer laag';

  @override
  String get quality720pHigh => '720p Hoog';

  @override
  String get quality720pMedium => '720p Gemiddeld';

  @override
  String get quality720pLow => '720p Laag';

  @override
  String get quality720pVeryLow => '720p Zeer laag';

  @override
  String get quality480pHigh => '480p Hoog';

  @override
  String get quality480pMedium => '480p Gemiddeld';

  @override
  String get quality480pLow => '480p Laag';

  @override
  String get quality480pVeryLow => '480p Zeer laag';

  @override
  String get quality360pHigh => '360p Hoog';

  @override
  String get quality360pMedium => '360p Gemiddeld';

  @override
  String get quality360pLow => '360p Laag';

  @override
  String get quality360pVeryLow => '360p Zeer laag';

  @override
  String get mute => 'Dempen';

  @override
  String get ok => 'OK';

  @override
  String get selectVideo => 'Video selecteren';

  @override
  String get videoLoading => 'Video wordt geladen…';

  @override
  String get modeNormal => 'Normaal';

  @override
  String get modeExpert => 'Expert';

  @override
  String get invalidVideoFile => 'Selecteer een geldig videobestand.';

  @override
  String sharedVideoReadError(String button) {
    return 'De gedeelde video kon niet worden gelezen. Open de video in de app via “$button”.';
  }

  @override
  String get fileLoadError =>
      'De video kon niet worden gelezen. Kopieer de video naar de interne opslag en probeer het opnieuw.';

  @override
  String get errorDetails => 'Details';

  @override
  String get previewNotAvailable =>
      'Voorbeeld niet beschikbaar. De video kan toch worden geconverteerd.';

  @override
  String get previewNotAvailableLabel =>
      'Voorbeeld niet beschikbaar\n(resolutie te hoog voor dit apparaat)';

  @override
  String get noVideoLoaded => 'Laad eerst een video.';

  @override
  String get cancelConversionTitle => 'Conversie annuleren?';

  @override
  String get cancelConversionContent =>
      'De tot nu toe uitgevoerde bewerkingen gaan verloren.';

  @override
  String get continueConversion => 'Doorgaan';

  @override
  String get cancel => 'Annuleren';

  @override
  String get discardVideoTitle => 'Video verwijderen?';

  @override
  String get discardVideoContent =>
      'De geconverteerde video wordt verwijderd en niet opgeslagen.';

  @override
  String get keep => 'Bewaren';

  @override
  String get discard => 'Verwerpen';

  @override
  String get save => 'Opslaan';

  @override
  String get saveVideoDialogTitle => 'Video opslaan';

  @override
  String get savedSuccess => 'Opgeslagen!';

  @override
  String get open => 'Openen';

  @override
  String get openGallery => 'Galerij openen';

  @override
  String get openVideo => 'Video openen';

  @override
  String get autoSaveTitle => 'Video\'s automatisch opslaan in galerij';

  @override
  String get autoSaveSubtitle =>
      'Video\'s worden na conversie automatisch opgeslagen.';

  @override
  String get videoCodecTitle => 'Videocodec';

  @override
  String get videoCodecSubtitle =>
      'Videocodec voor conversies in de normale modus';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC of AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 biedt de beste compatibiliteit en converteert meestal sneller.\n\nH.265/HEVC kan bij een vergelijkbare beeldkwaliteit kleinere bestanden maken, maar de conversie duurt langer. Oudere apparaten of apps kunnen het resultaat mogelijk niet afspelen.\n\nAV1 is een moderne codec die is ontworpen voor kleine bestanden. Oudere apparaten en apps kunnen het resultaat vaak niet afspelen.\n\nAlle encoders zijn in de app opgenomen en zijn niet afhankelijk van codecs die op het apparaat zijn geïnstalleerd.';

  @override
  String get saveError =>
      'Fout bij opslaan. Mogelijk onvoldoende opslagruimte.';

  @override
  String get saveErrorOutOfMemory =>
      'Er is onvoldoende geheugen om dit bestand op te slaan. Probeer een korter fragment of een lagere kwaliteit.';

  @override
  String get conversionDone => 'Klaar!';

  @override
  String conversionProgress(String percent) {
    return 'Conversie: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Conversie mislukt: $error';
  }

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String get licensesTitle => 'Licenties';

  @override
  String get licensesSubtitle => 'Opensourcelicenties van deze app';

  @override
  String get gplLicenseTitle => 'GPL-3.0-licentietekst';

  @override
  String get sourceCodeTitle => 'Broncode (GitHub)';

  @override
  String get privacyPolicyTitle => 'Privacyverklaring';

  @override
  String get adConsentTitle => 'Privacy-instellingen';

  @override
  String get imprintTitle => 'Colofon';

  @override
  String get linkOpenError => 'Link kon niet worden geopend.';

  @override
  String get muteTooltip => 'Uitleg over dempen';

  @override
  String get muteInfoContent =>
      'Verwijdert het geluid volledig uit de geconverteerde video.\n\nHandig om bijvoorbeeld achtergrondgeluiden te verwijderen of de bestandsgrootte te verkleinen.';

  @override
  String estimatedSize(String size) {
    return 'Geschatte grootte: $size MB';
  }

  @override
  String get convertButton => 'Converteren';

  @override
  String get crfLabel => 'Videokwaliteit (CRF)';

  @override
  String get crfInfoTitle => 'CRF — Videokwaliteit';

  @override
  String get crfInfoContent =>
      '18 → visueel vrijwel verliesvrij\n23 → standaard (goede balans)\n28 → zichtbaar kwaliteitsverlies\n51 → laagste kwaliteit\n\nAanbeveling: 18–28\n\nH.265: 28 geeft veel kleinere bestanden met iets lagere kwaliteit dan H.264 bij 23.';

  @override
  String get crfInfoContentWideScale =>
      '25 → visueel vrijwel verliesvrij\n30 → standaard (goede balans)\n38 → zichtbaar kwaliteitsverlies\n63 → laagste kwaliteit\n\nAanbeveling: 25–38\n\nVP9 en AV1 gebruiken een schaal van 0–63: dezelfde waarde komt overeen met een andere kwaliteit dan bij H.264/H.265.';

  @override
  String get resolutionLabel => 'Resolutie';

  @override
  String get resolutionInfoTitle => 'Gangbare resoluties';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 × 720 — HD\n 854 × 480 — 480p\n 640 × 360 — 360p\n 426 × 240 — 240p\n\nTip: Laat één veld leeg = het andere wordt proportioneel berekend.';

  @override
  String get widthLabel => 'Breedte';

  @override
  String get heightLabel => 'Hoogte';

  @override
  String get emptyEqualsOriginal => 'Leeg = origineel';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Frames per seconde';

  @override
  String get fpsInfoContent =>
      'Orig → FPS van de bronvideo behouden\n24 → Bioscoopstandaard\n25 → PAL/tv-standaard (Europa)\n30 → NTSC/tv, sociale media\n60 → Vloeiend, gaming, sport';

  @override
  String get audioBitrateLabel => 'Audiobitsnelheid';

  @override
  String get silent => 'Stil';

  @override
  String get audioBitrateInfoContent =>
      'Stil → geen audio\n64 kbps → spraak, podcasts\n96 kbps → goede spraakkwaliteit\n128 kbps → standaardmuziek\n192 kbps → hoge audiokwaliteit\n320 kbps → maximale MP3-kwaliteit';

  @override
  String get audioCodecLabel => 'Audiocodec';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → beste compatibiliteit en meestal snellere codering\nH.265 → kleinere bestanden bij vergelijkbare kwaliteit, langzamere codering\nVP9 → efficiënte open codec voor WebM en MKV, tragere softwarecodering\nAV1 → moderne codec voor kleine bestanden, alleen softwarecodering\nXvid → oudere MPEG-4-codec voor AVI en oudere spelers\n\nDe beschikbare uitvoerformaten hangen af van de gekozen video- en audiocodecs.';

  @override
  String get xvidLegacyLabel => 'Xvid (legacy)';

  @override
  String get av1SlowHint =>
      'AV1 wordt alleen in software gecodeerd en is veel trager dan H.264/H.265.';

  @override
  String get av1HighResHint => 'Boven 720p kun je beter eerst verkleinen.';

  @override
  String get audioCodecInfoContent =>
      'AAC → standaard voor MP4, beste compatibiliteit\nMP3 → veelgebruikte legacy-codec\nOpus → modern en efficiënt, ideaal voor WebM en MKV\nAC3 → Dolby Digital, alleen voor surroundbronnen (≥ 3 kanalen)\nVorbis → open codec voor WebM en MKV\n\nNiet-compatibele uitvoerformaten worden automatisch uitgeschakeld.';

  @override
  String get outputFormatLabel => 'Uitvoerformaat';

  @override
  String get outputFormatInfoContent =>
      'MP4 → universeel, beste compatibiliteit\nMKV → flexibele container voor alle aangeboden codecs\nMOV → Apple/QuickTime-workflows\nAVI → legacy-formaat met Xvid\nMPEG-TS → transportstream voor tv en streaming\nWebM → modern webformaat met VP9 en Opus of Vorbis\n\nNiet-compatibele formaten worden gedimd weergegeven. Bij selectie worden automatisch de standaardvideocodec en, indien nodig, een compatibele audiocodec ingesteld.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '$videoCodec + $audioCodec wordt ondersteund door: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'Het uitvoerformaat is gewijzigd in $format.';
  }

  @override
  String get orig => 'Orig';

  @override
  String get resolutionExplainTitle => 'Wat betekenen de resoluties?';

  @override
  String get resolutionExplainContent =>
      '360p (640×360) → zeer klein bestand,\n bijv. voor WhatsApp\n\n480p (854×480) → Standard Definition (SD)\n\n720p (1280×720) → HD, goed voor mobiele apparaten\n\n1080p (1920×1080) → Full HD, standaard voor\n YouTube & tv\n\nHoog/Gemiddeld/Laag beschrijft de kwaliteit bij dezelfde resolutie — hoger = groter bestand.';

  @override
  String get resolutionTooltip => 'Resoluties uitgelegd';

  @override
  String get trimArea => 'Trimgebied';

  @override
  String trimStartLabel(String time) {
    return 'Begin: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Einde: $time';
  }

  @override
  String get trimStartHere => 'Begin hier';

  @override
  String get trimEndHere => 'Einde hier';

  @override
  String get trimNudgeEarlier => '0,1 s eerder';

  @override
  String get trimNudgeLater => '0,1 s later';

  @override
  String get adLoading => 'Advertenties worden geladen…';

  @override
  String get convertedPrefix => 'geconverteerd_';

  @override
  String get removeAdsTitle => 'Advertenties verwijderen';

  @override
  String removeAdsSubtitle(String price) {
    return 'Eenmalige aankoop – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Zonder advertenties ✓';

  @override
  String get removeAdsActiveSubtitle => 'Bedankt voor je steun!';

  @override
  String get restorePurchasesTitle => 'Aankoop herstellen';

  @override
  String get purchaseButton => 'Kopen';

  @override
  String get purchaseError => 'Aankoop mislukt. Probeer het opnieuw.';

  @override
  String get purchaseSuccess => 'Bedankt! Advertenties zijn uitgeschakeld.';

  @override
  String get appName => 'Video Converter';

  @override
  String get audioOnly => 'Alleen audio';

  @override
  String get audioOnlyTooltip => 'Alleen audio uitgelegd';

  @override
  String get audioOnlyInfoContent =>
      'Haal alleen het audiospoor uit de video – geen beeld.\n\nNormale modus: MP3 met 192 kbps.\nExpertmodus: codec en bitsnelheid uit de audio-instellingen.\n\nHandig om bijvoorbeeld muziek of podcasts uit video\'s op te slaan.';

  @override
  String get aspectLocked => 'Beeldverhouding vergrendeld';

  @override
  String get aspectUnlocked => 'Beeldverhouding vrij';

  @override
  String get cpuWarningTitle => 'Groot bestand';

  @override
  String get cpuWarningContent =>
      'Deze video is langer dan 5 minuten. Op oudere apparaten kan de conversie leiden tot een hoge processorbelasting – dit is normaal.\n\nJe kunt de telefoon gewoon opzij leggen, de app blijft op de achtergrond draaien.';

  @override
  String get cpuWarningCheckbox => 'Niet meer weergeven';

  @override
  String get storageWarningTitle => 'Onvoldoende opslagruimte';

  @override
  String storageWarningContent(String available, String required) {
    return 'Je apparaat heeft nog maar $available MB vrij. Voor de conversie is ongeveer $required MB nodig. Maak eerst wat opslagruimte vrij.';
  }

  @override
  String get feedbackTitle => 'Feedback & ondersteuning';

  @override
  String get feedbackSubtitle => 'Bugs, verbeteringen of feedback verzenden';

  @override
  String get feedbackCategoryLabel => 'Categorie';

  @override
  String get feedbackCategoryBug => 'Bug melden';

  @override
  String get feedbackCategoryFeature => 'Verbeteringsvoorstel';

  @override
  String get feedbackCategoryFeedback => 'Algemene feedback';

  @override
  String get feedbackMessageHint => 'Beschrijf je vraag…';

  @override
  String get feedbackSendButton => 'Verzenden';

  @override
  String get notificationPermissionTitle => 'Conversie op de achtergrond';

  @override
  String get notificationPermissionContent =>
      'Sta meldingen toe, zodat de conversie kan doorgaan terwijl je andere apps gebruikt. Zonder deze toestemming moet de app geopend blijven.';

  @override
  String get notificationPermissionNotNow => 'Niet nu';

  @override
  String get notificationPermissionAllow => 'Toestaan';

  @override
  String get notificationPermissionDenied =>
      'Schakel meldingen in via de instellingen voor conversie op de achtergrond.';

  @override
  String get notificationPermissionOpenSettings => 'Instellingen';

  @override
  String get backButton => 'Terug';

  @override
  String get appSettingsTitle => 'App-instellingen';

  @override
  String get appSettingsSubtitle =>
      'Instellingen voor automatisch opslaan en privacy';

  @override
  String get openSourceTitle => 'Open source';

  @override
  String get openSourceSubtitle => 'Licenties en broncode';

  @override
  String get openSourceLicensesTitle => 'Opensourcelicenties';

  @override
  String get legalSectionTitle => 'Juridisch';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Coderingsmodus';

  @override
  String get encodingModeCrf => 'Kwaliteit (CRF)';

  @override
  String get encodingModeBitrate => 'Bitsnelheid';

  @override
  String get audioTrackLabel => 'Audiospoor';

  @override
  String get audioTrackAll => 'Alle audiosporen';

  @override
  String get audioTrackDefault => 'Standaardspoor';

  @override
  String get audioTrackInfoContent =>
      'Sommige video\'s bevatten meerdere audiosporen, bijvoorbeeld in verschillende talen. Kies welk spoor je wilt behouden.\n\nAls je alle audiosporen behoudt, wordt het bestand groter. Je kunt alleen wisselen in spelers die dat ondersteunen.\n\nHet voorbeeld speelt mogelijk een ander audiospoor af.';

  @override
  String get audioChannelsLabel => 'Audiokanalen';

  @override
  String get audioChannelsInfoContent =>
      'Origineel → behoud indeling van bronkanalen\nStereo → 2.0 (indien nodig downmixen)\nMono → 1 kanaal (kleinste bestand)\n5.1 → 6-kanaals surround (alleen voor surroundbronnen)\n\nDownmixen (bijv. 5.1 → Stereo) wordt ondersteund. Upmixen wordt niet aangeboden.';

  @override
  String get audioChannelOriginal => 'Origineel';

  @override
  String get audioChannelStereo => 'Stereo';

  @override
  String get audioChannelMono => 'Mono';

  @override
  String get targetBitrateLabel => 'Doelbitsnelheid';

  @override
  String get targetBitrateInfoTitle => 'Doelbitsnelheid';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → zware compressie, voor berichtenapps\n4–8 Mbps → normale/goede kwaliteit bij 1080p\n12 Mbps → hoge kwaliteit bij 1080p / lage kwaliteit bij 4K\n20 Mbps → 4K-streamingkwaliteit\n\nEigen waarde: via het potloodpictogram (500–100000 kbps)\n\nIn tegenstelling tot CRF kan de kwaliteit per scène variëren. Gebruik CRF voor betere resultaten bij dezelfde bestandsgrootte.';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 en AV1 halen dezelfde kwaliteit met ongeveer de helft van deze bitsnelheden.';

  @override
  String get rateAppTitle => 'De app beoordelen';

  @override
  String get proHintTitle => 'Zonder advertenties gebruiken';

  @override
  String get proHintBody =>
      'Met een eenmalige aankoop verwijder je advertenties voorgoed uit de app.';

  @override
  String get proHintLater => 'Later';

  @override
  String get restoreError =>
      'Aankopen konden niet worden hersteld. De Play Store is momenteel niet beschikbaar. Probeer het later nog eens.';

  @override
  String get restoreNoPurchases => 'Er zijn geen eerdere aankopen gevonden.';

  @override
  String get hdrCodecSwitched =>
      'HDR-video gedetecteerd — voor deze video wordt H.265 gebruikt zodat de kleuren behouden blijven.';

  @override
  String get themeTitle => 'Weergave';

  @override
  String get themeSubtitle => 'Systeeminstelling of een licht/donker thema';

  @override
  String get themeSystem => 'Systeem';

  @override
  String get themeLight => 'Licht';

  @override
  String get themeDark => 'Donker';

  @override
  String get targetBitrateEditTooltip => 'Bitsnelheid invoeren';

  @override
  String targetBitrateRangeHint(String range) {
    return 'Toegestaan bereik: $range';
  }

  @override
  String get hwEncoderTitle => 'Hardware-encoder (snel)';

  @override
  String get hwEncoderSubtitle =>
      'Veel sneller, maar heeft voor dezelfde kwaliteit ongeveer twee keer zoveel bitsnelheid nodig. Alleen in bitsnelheidsmodus.';

  @override
  String get hwEncoderHdrHint =>
      'HDR-video — wordt geconverteerd met de software-encoder zodat HDR behouden blijft.';

  @override
  String get hwEncoderFallback =>
      'Hardware-encoder mislukt — er wordt geconverteerd met de software-encoder.';

  @override
  String hwEncoderContainerHint(String format) {
    return 'De hardware-encoder ondersteunt $format niet — dit formaat wordt geconverteerd met de software-encoder.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Hardware-encoder uitgeschakeld — deze ondersteunt alleen de bitsnelheidsmodus.';

  @override
  String get resolutionPresetLabel => 'Voorinstelling';

  @override
  String get resolutionOriginal => 'Origineel';

  @override
  String get resolutionCustom => 'Aangepast';

  @override
  String get aspectRatioLabel => 'Beeldverhouding';

  @override
  String get aspectOriginal => 'Origineel';

  @override
  String get aspectCustom => 'Aangepast';

  @override
  String get fitModeLabel => 'Aanpassing';

  @override
  String get fitPad => 'Balken';

  @override
  String get fitCrop => 'Bijsnijden';

  @override
  String get fitStretch => 'Uitrekken';

  @override
  String get fitModeInfoContent =>
      'Het doel heeft een andere beeldverhouding dan de video.\n\nBalken → het hele beeld blijft zichtbaar, zwarte balken vullen de rest\nBijsnijden → het midden wordt uitgesneden, de randen vallen weg\nUitrekken → het beeld wordt vervormd tot het kader vol is';

  @override
  String get deleteOriginal => 'Origineel verwijderen';

  @override
  String get originalTrashed =>
      'Origineel naar de prullenbak verplaatst — daar kun je het herstellen.';

  @override
  String get originalTrashFailed => 'Het origineel kon niet worden verwijderd.';

  @override
  String get burnInSubtitlesLabel => 'Ondertitels toevoegen';

  @override
  String get burnInSubtitlesInfoContent =>
      'Vast: de ondertitels worden in het videobeeld getekend. Ze zijn in elke speler zichtbaar en kunnen later niet meer worden uitgeschakeld. Bij video\'s die in HDR blijven, kunnen ze erg fel lijken.\n\nInschakelbaar: de ondertitels worden als apart spoor toegevoegd dat je in de speler kunt in- of uitschakelen. Niet elke speler toont ze en ze gaan vaak verloren als de video wordt gedeeld. Niet beschikbaar voor AVI en MPEG-TS.\n\nOndersteunt SRT- en ASS-bestanden. ASS-opmaak en -posities blijven bij “Vast” en in MKV-bestanden volledig behouden. Andere formaten behouden slechts een deel van de opmaak en geen posities.';

  @override
  String get subtitleModeBurnIn => 'Vast';

  @override
  String get subtitleModeTrack => 'Inschakelbaar';

  @override
  String get subtitleTrackEmpty =>
      'Er zijn geen ondertitels in het geselecteerde deel van de video.';

  @override
  String get sharedVideoBusy =>
      'Rond eerst de huidige conversie af en deel de video daarna opnieuw.';

  @override
  String get burnInSubtitlesSelect => 'SRT- of ASS-bestand selecteren';

  @override
  String get burnInSubtitlesRemove => 'Ondertitelbestand verwijderen';

  @override
  String get burnInSubtitlesUnsupported =>
      'Selecteer een .srt- of .ass-bestand.';

  @override
  String get burnInSubtitlesInvalid =>
      'Dit ondertitelbestand kan niet worden gelezen of bevat geen geldige ondertitels.';

  @override
  String get burnInSubtitlesMissing =>
      'Het ondertitelbestand is niet meer beschikbaar. Selecteer het opnieuw.';

  @override
  String get subtitleTextSizeLabel => 'Tekstgrootte';

  @override
  String get subtitleTextSizeSmall => 'Klein';

  @override
  String get subtitleTextSizeMedium => 'Middel';

  @override
  String get subtitleTextSizeLarge => 'Groot';

  @override
  String get subtitlePositionLabel => 'Positie';

  @override
  String get subtitlePositionBottom => 'Onder';

  @override
  String get subtitlePositionTop => 'Boven';

  @override
  String get subtitleBackgroundTitle => 'Grijze achtergrond';

  @override
  String batchSummary(int count, String duration) {
    return '$count video\'s · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'Inkorten en ondertitels zijn alleen beschikbaar voor één video.';

  @override
  String batchUnreadable(int count) {
    return 'Sommige video\'s konden niet worden gelezen en zijn weggelaten ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'Alleen de eerste $max video\'s zijn toegevoegd.';
  }

  @override
  String get batchRemoveVideo => 'Verwijderen';

  @override
  String get batchAudioFolderTitle => 'Audiobestanden opslaan';

  @override
  String get batchAudioFolderContent =>
      'Kies een map voor de audiobestanden. Alle bestanden van deze reeks worden daar opgeslagen.';

  @override
  String get batchChooseFolder => 'Map kiezen';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Video $current van $total';
  }

  @override
  String get batchSkipVideo => 'Video overslaan';

  @override
  String get batchCancelContent =>
      'Video\'s die al klaar zijn, blijven opgeslagen.';

  @override
  String get batchStatusWaiting => 'Wacht';

  @override
  String get batchStatusSaved => 'Opgeslagen';

  @override
  String get batchStatusFailed => 'Mislukt';

  @override
  String get batchStatusSkipped => 'Overgeslagen';

  @override
  String batchResult(int saved, int total) {
    return '$saved van $total opgeslagen';
  }

  @override
  String get batchDeleteOriginals => 'Originelen verwijderen';

  @override
  String get batchOriginalsTrashed =>
      'Originelen naar de prullenbak verplaatst — daar kun je ze herstellen.';

  @override
  String get batchStatusNoAudio => 'Geen geluid';

  @override
  String get noAudioTrack => 'Deze video heeft geen audiospoor.';

  @override
  String get batchNoAudioTracks =>
      'Geen van deze video\'s heeft een audiospoor.';

  @override
  String get welcomeTitle => 'Welkom bij Video Converter';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'Tik op “$selectButton”, kies een kwaliteit en daarna “$convertButton”. Alles gebeurt direct op je telefoon, je video\'s worden nergens geüpload.';
  }

  @override
  String get welcomeDiscover => 'Ontdek meer mogelijkheden';

  @override
  String get welcomeBatchTitle => 'Meerdere video\'s tegelijk';

  @override
  String get welcomeBatchDescription =>
      'Selecteer meerdere video\'s in de kiezer. Ze worden na elkaar geconverteerd met dezelfde instellingen.';

  @override
  String get welcomeShareTitle => 'Direct vanuit de galerij';

  @override
  String get welcomeShareDescription =>
      'Tik in de galerij bij een video op “Delen” en kies “Video Converter”.';

  @override
  String get welcomeExpertTitle => 'Expertmodus';

  @override
  String get welcomeExpertDescription =>
      'Kies zelf codec, formaat, resolutie en bitsnelheid, en voeg ondertitels toe.';

  @override
  String get welcomeOutro => 'Veel plezier met converteren!';

  @override
  String get welcomeStart => 'Aan de slag';

  @override
  String get presetLabel => 'Voorinstelling';

  @override
  String get presetDefault => 'Standaard';

  @override
  String get presetModified => 'Voorinstelling (gewijzigd)';

  @override
  String get presetNew => 'Nieuwe voorinstelling';

  @override
  String get presetSave => 'Voorinstelling opslaan';

  @override
  String get presetName => 'Naam';

  @override
  String get presetSaveHint =>
      'Het ondertitelbestand en het trimgebied worden niet opgeslagen.';

  @override
  String get presetNameTaken => 'Deze naam is al in gebruik.';

  @override
  String presetOverwriteContent(String name) {
    return '“$name” bestaat al. Overschrijven?';
  }

  @override
  String get presetOverwrite => 'Overschrijven';

  @override
  String get presetRename => 'Voorinstelling hernoemen';

  @override
  String get presetDelete => 'Voorinstelling verwijderen';

  @override
  String presetDeleteContent(String name) {
    return 'Voorinstelling “$name” verwijderen?';
  }

  @override
  String presetSaved(String name) {
    return 'Voorinstelling “$name” opgeslagen.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'De ondertitels worden vast in het beeld getekend. Ze zijn in elke speler zichtbaar en kunnen later niet meer worden uitgezet.\n\nOndersteunt SRT- en ASS-bestanden. Tekstgrootte, positie en inschakelbare ondertitels vind je in de Expertmodus.';

  @override
  String get streamCopyLabel => 'Origineel (kopiëren)';

  @override
  String get streamCopyInfoContent =>
      'Origineel (kopiëren) neemt het spoor ongewijzigd over, zonder opnieuw te coderen. Dat gaat heel snel en zonder kwaliteitsverlies, maar het bestand wordt ook niet kleiner. Formaten die de codec niet ondersteunen, zijn uitgeschakeld.';

  @override
  String get streamCopyVideoUse =>
      'Handig als je alleen het geluid wilt converteren en het beeld ongewijzigd wilt laten.';

  @override
  String get streamCopyAudioUse =>
      'Aanbevolen als je alleen de video wilt converteren en het geluid ongewijzigd wilt laten.';

  @override
  String get streamCopyVideoHint =>
      'De video wordt ongewijzigd gekopieerd. Kwaliteit, resolutie en beeldsnelheid blijven zoals in het origineel.';

  @override
  String streamCopyStartHint(String time) {
    return 'Een gekopieerde video kan alleen bij een keyframe beginnen. Hij begint bij $time.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return '$format kan geen ondertitels bevatten als de video wordt gekopieerd. Kies een ander formaat of verwijder de ondertitels.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Video\'s die niet gekopieerd kunnen worden en opnieuw worden gecodeerd: $count';
  }
}
