// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Afrikaans (`af`).
class AppLocalizationsAf extends AppLocalizations {
  AppLocalizationsAf([String locale = 'af']) : super(locale);

  @override
  String get qualityLabel => 'Gehalte';

  @override
  String get quality2160pHigh => '2160p Hoog';

  @override
  String get quality2160pMedium => '2160p Medium';

  @override
  String get quality2160pLow => '2160p Laag';

  @override
  String get quality2160pVeryLow => '2160p Baie laag';

  @override
  String get quality1440pHigh => '1440p Hoog';

  @override
  String get quality1440pMedium => '1440p Medium';

  @override
  String get quality1440pLow => '1440p Laag';

  @override
  String get quality1440pVeryLow => '1440p Baie laag';

  @override
  String get quality1080pHigh => '1080p Hoog';

  @override
  String get quality1080pMedium => '1080p Medium';

  @override
  String get quality1080pLow => '1080p Laag';

  @override
  String get quality1080pVeryLow => '1080p Baie laag';

  @override
  String get quality720pHigh => '720p Hoog';

  @override
  String get quality720pMedium => '720p Medium';

  @override
  String get quality720pLow => '720p Laag';

  @override
  String get quality720pVeryLow => '720p Baie laag';

  @override
  String get quality480pHigh => '480p Hoog';

  @override
  String get quality480pMedium => '480p Medium';

  @override
  String get quality480pLow => '480p Laag';

  @override
  String get quality480pVeryLow => '480p Baie laag';

  @override
  String get quality360pHigh => '360p Hoog';

  @override
  String get quality360pMedium => '360p Medium';

  @override
  String get quality360pLow => '360p Laag';

  @override
  String get quality360pVeryLow => '360p Baie laag';

  @override
  String get mute => 'Demp';

  @override
  String get ok => 'OK';

  @override
  String get selectVideo => 'Kies video';

  @override
  String get videoLoading => 'Laai tans video…';

  @override
  String get modeNormal => 'Normaal';

  @override
  String get modeExpert => 'Kundige';

  @override
  String get invalidVideoFile => 'Kies asseblief \'n geldige videolêer.';

  @override
  String sharedVideoReadError(String button) {
    return 'Die gedeelde video kon nie gelees word nie. Maak dit in die app oop met “$button”.';
  }

  @override
  String get fileLoadError =>
      'Die video kon nie gelees word nie. Kopieer dit na die toestel se interne berging en probeer weer.';

  @override
  String get errorDetails => 'Besonderhede';

  @override
  String get previewNotAvailable =>
      'Voorskou nie beskikbaar nie. Die video kan steeds omgeskakel word.';

  @override
  String get previewNotAvailableLabel =>
      'Voorskou nie beskikbaar nie\n(Resolusie te hoog vir hierdie toestel)';

  @override
  String get noVideoLoaded => 'Laai asseblief eers \'n video.';

  @override
  String get cancelConversionTitle => 'Kanselleer omskakeling?';

  @override
  String get cancelConversionContent =>
      'Die omskakelingsvordering sal verlore gaan.';

  @override
  String get continueConversion => 'Gaan voort';

  @override
  String get cancel => 'Kanselleer';

  @override
  String get discardVideoTitle => 'Verwerp video?';

  @override
  String get discardVideoContent =>
      'Die omgeskakelde video sal uitgevee word en nie gestoor word nie.';

  @override
  String get keep => 'Behou';

  @override
  String get discard => 'Verwerp';

  @override
  String get save => 'Stoor';

  @override
  String get saveVideoDialogTitle => 'Stoor video';

  @override
  String get savedSuccess => 'Gestoor!';

  @override
  String get open => 'Maak oop';

  @override
  String get openGallery => 'Maak galery oop';

  @override
  String get openVideo => 'Maak video oop';

  @override
  String get autoSaveTitle => 'Stoor video\'s outomaties in galery';

  @override
  String get autoSaveSubtitle =>
      'Video\'s word outomaties ná omskakeling gestoor.';

  @override
  String get videoCodecTitle => 'Videokodek';

  @override
  String get videoCodecSubtitle =>
      'Videokodek vir omskakelings in normale modus';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC of AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 bied die beste versoenbaarheid en skakel gewoonlik vinniger om.\n\nH.265/HEVC kan kleiner lêers teen vergelykbare beeldgehalte lewer, maar omskakeling neem langer. Ouer toestelle of toepassings kan dalk nie die resultaat speel nie.\n\nAV1 is \'n moderne kodek wat vir klein lêers ontwerp is. Ouer toestelle en toepassings kan die resultaat dikwels nie speel nie.\n\nAlle kodeerders is by die toepassing ingesluit en hang nie af van kodeks wat op die toestel geïnstalleer is nie.';

  @override
  String get saveError =>
      'Kon nie stoor nie. Daar is dalk nie genoeg bergingspasie nie.';

  @override
  String get saveErrorOutOfMemory =>
      'Nie genoeg geheue om hierdie lêer te stoor nie. Probeer \'n korter videogreep of laer gehalte.';

  @override
  String get conversionDone => 'Klaar!';

  @override
  String conversionProgress(String percent) {
    return 'Skakel om: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Omskakeling het misluk: $error';
  }

  @override
  String get settingsTitle => 'Instellings';

  @override
  String get licensesTitle => 'Lisensies';

  @override
  String get licensesSubtitle => 'Oopbronlisensies van hierdie toepassing';

  @override
  String get gplLicenseTitle => 'GPL-3.0-lisensieteks';

  @override
  String get sourceCodeTitle => 'Bronkode (GitHub)';

  @override
  String get privacyPolicyTitle => 'Privaatheidsbeleid';

  @override
  String get adConsentTitle => 'Privaatheidsinstellings';

  @override
  String get imprintTitle => 'Uitgewersinligting';

  @override
  String get linkOpenError => 'Die skakel kon nie oopgemaak word nie.';

  @override
  String get muteTooltip => 'Demp verduidelik';

  @override
  String get muteInfoContent =>
      'Verwyder klank heeltemal uit die omgeskakelde video.\n\nNuttig om bv. agtergrondgeraas te verwyder of lêergrootte te verklein.';

  @override
  String estimatedSize(String size) {
    return 'Beraamde grootte: $size MB';
  }

  @override
  String get convertButton => 'Skakel om';

  @override
  String get crfLabel => 'Videogehalte (CRF)';

  @override
  String get crfInfoTitle => 'CRF — Videogehalte';

  @override
  String get crfInfoContent =>
      '18 → visueel byna verliesloos\n23 → standaard (goeie balans)\n28 → sigbare gehalteverlies\n51 → laagste gehalte\n\nAanbeveel: 18–28\n\nH.265: 28 lewer veel kleiner lêers teen effens laer gehalte as H.264 teen 23.';

  @override
  String get crfInfoContentWideScale =>
      '25 → visueel byna verliesloos\n30 → standaard (goeie balans)\n38 → sigbare gehalteverlies\n63 → laagste gehalte\n\nAanbeveel: 25–38\n\nVP9 en AV1 gebruik \'n 0–63-skaal: dieselfde waarde stem ooreen met \'n ander gehalte as by H.264/H.265.';

  @override
  String get resolutionLabel => 'Resolusie';

  @override
  String get resolutionInfoTitle => 'Algemene resolusies';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 ×  720 — HD\n 854 ×  480 — 480p\n 640 ×  360 — 360p\n 426 ×  240 — 240p\n\nWenk: Laat een veld leeg = die ander een word proporsioneel bereken.';

  @override
  String get widthLabel => 'Breedte';

  @override
  String get heightLabel => 'Hoogte';

  @override
  String get emptyEqualsOriginal => 'Leeg = Oorspronklik';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Rame per sekonde';

  @override
  String get fpsInfoContent =>
      'Oorspr. → Behou bronvideo se FPS\n24      → Rolprentstandaard\n25      → PAL/TV-standaard (Europa)\n30      → NTSC/TV, sosiale media\n60      → Glad, speletjies, sport';

  @override
  String get audioBitrateLabel => 'Klankbistempo';

  @override
  String get silent => 'Stil';

  @override
  String get audioBitrateInfoContent =>
      'Stil     → geen klank nie\n64 kbps  → stem, podsendings\n96 kbps  → goeie stemgehalte\n128 kbps → standaardmusiek\n192 kbps → hoë klankgehalte\n320 kbps → maksimum MP3-gehalte';

  @override
  String get audioCodecLabel => 'Klankkodek';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → beste versoenbaarheid en gewoonlik vinniger kodering\nH.265 → kleiner lêers teen vergelykbare gehalte, stadiger kodering\nVP9 → doeltreffende oop kodek vir WebM en MKV, stadiger sagtewarekodering\nAV1 → moderne kodek vir klein lêers, uitsluitlik sagtewarekodering\nXvid → ouer MPEG-4-kodek vir AVI en ouer spelers\n\nDie uitvoerformate hier onder word volgens die gekose video- en klankkodeks geaktiveer.';

  @override
  String get xvidLegacyLabel => 'Xvid (Ouer)';

  @override
  String get av1SlowHint =>
      'AV1 gebruik net sagtewarekodering en is baie stadiger as H.264/H.265.';

  @override
  String get av1HighResHint =>
      'Oorweeg om eers af te skaal vir resolusies bo 720p.';

  @override
  String get audioCodecInfoContent =>
      'AAC → standaard vir MP4, beste versoenbaarheid\nMP3 → wyd gebruikte ouer kodek\nOpus → modern en doeltreffend, ideaal vir WebM en MKV\nAC3 → Dolby Digital, word net vir omringklankbronne gewys (≥ 3 kanale)\nVorbis → oop kodek vir WebM en MKV\n\nOnversoenbare uitvoerformate word outomaties gedeaktiveer.';

  @override
  String get outputFormatLabel => 'Uitvoerformaat';

  @override
  String get outputFormatInfoContent =>
      'MP4 → universeel, beste versoenbaarheid\nMKV → buigsame houer vir alle aangebode kodeks\nMOV → Apple/QuickTime-werkvloeie\nAVI → ouer formaat wat Xvid gebruik\nMPEG-TS → vervoerstroom vir TV en stroming\nWebM → moderne webformaat wat VP9 met Opus of Vorbis gebruik\n\nOnversoenbare formate word dof vertoon. As jy een kies, word die standaardvideokodek en, indien nodig, \'n versoenbare klankkodek outomaties toegepas.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '$videoCodec + $audioCodec word ondersteun deur: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'Uitvoerformaat is na $format verander.';
  }

  @override
  String get orig => 'Oorspr.';

  @override
  String get resolutionExplainTitle => 'Wat beteken die resolusies?';

  @override
  String get resolutionExplainContent =>
      '360p  (640×360)   → baie klein lêer,\nbv. vir WhatsApp\n\n480p  (854×480)   → Standaarddefinisie (SD)\n\n720p  (1280×720)  → HD, goed vir mobiele toestelle\n\n1080p (1920×1080) → Full HD, standaard vir\n                          YouTube & TV\n\nHoog/Medium/Laag beskryf die gehalte teen dieselfde resolusie — hoër = groter lêer.';

  @override
  String get resolutionTooltip => 'Resolusies verduidelik';

  @override
  String get trimArea => 'Snoeibereik';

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
  String get trimEndHere => 'Eindig hier';

  @override
  String get trimNudgeEarlier => '0,1 s vroeër';

  @override
  String get trimNudgeLater => '0,1 s later';

  @override
  String get adLoading => 'Laai tans advertensie…';

  @override
  String get convertedPrefix => 'omgeskakel_';

  @override
  String get removeAdsTitle => 'Verwyder advertensies';

  @override
  String removeAdsSubtitle(String price) {
    return 'Eenmalige aankoop – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Advertensievry ✓';

  @override
  String get removeAdsActiveSubtitle => 'Dankie vir jou ondersteuning!';

  @override
  String get restorePurchasesTitle => 'Herstel aankoop';

  @override
  String get purchaseButton => 'Koop';

  @override
  String get purchaseError => 'Aankoop het misluk. Probeer asseblief weer.';

  @override
  String get purchaseSuccess => 'Dankie! Advertensies is gedeaktiveer.';

  @override
  String get appName => 'Video-omsetter';

  @override
  String get audioOnly => 'Net klank';

  @override
  String get audioOnlyTooltip => 'Net klank verduidelik';

  @override
  String get audioOnlyInfoContent =>
      'Onttrek net die klanksnit uit die video — geen beeld nie.\n\nNormale modus: MP3 teen 192 kbps.\nKundige-modus: Kodek en bistempo uit die klankinstellings.\n\nNuttig om bv. musiek of podsendings uit video\'s te stoor.';

  @override
  String get aspectLocked => 'Aspekverhouding gesluit';

  @override
  String get aspectUnlocked => 'Aspekverhouding ontsluit';

  @override
  String get cpuWarningTitle => 'Groot lêer';

  @override
  String get cpuWarningContent =>
      'Hierdie video is langer as 5 minute. Op ouer toestelle kan die omskakeling hoë verwerkergebruik veroorsaak — dit is normaal.\n\nJy kan gerus jou foon neersit; die toepassing sal in die agtergrond aanhou loop.';

  @override
  String get cpuWarningCheckbox => 'Moenie weer wys nie';

  @override
  String get storageWarningTitle => 'Nie genoeg bergingspasie nie';

  @override
  String storageWarningContent(String available, String required) {
    return 'Jou toestel het net $available MB vry. Die omskakeling benodig ongeveer $required MB. Maak asseblief eers \'n bietjie spasie vry.';
  }

  @override
  String get feedbackTitle => 'Terugvoer & ondersteuning';

  @override
  String get feedbackSubtitle => 'Stuur foute, voorstelle of terugvoer';

  @override
  String get feedbackCategoryLabel => 'Kategorie';

  @override
  String get feedbackCategoryBug => 'Meld \'n fout aan';

  @override
  String get feedbackCategoryFeature => 'Funksieversoek';

  @override
  String get feedbackCategoryFeedback => 'Algemene terugvoer';

  @override
  String get feedbackMessageHint => 'Beskryf jou probleem…';

  @override
  String get feedbackSendButton => 'Stuur';

  @override
  String get notificationPermissionTitle => 'Agtergrondomskakeling';

  @override
  String get notificationPermissionContent =>
      'Laat kennisgewings toe sodat die omskakeling kan voortgaan terwyl jy ander toepassings gebruik. Daarsonder moet die toepassing oop bly.';

  @override
  String get notificationPermissionNotNow => 'Nie nou nie';

  @override
  String get notificationPermissionAllow => 'Laat toe';

  @override
  String get notificationPermissionDenied =>
      'Aktiveer kennisgewings in Instellings om in die agtergrond om te skakel.';

  @override
  String get notificationPermissionOpenSettings => 'Instellings';

  @override
  String get backButton => 'Terug';

  @override
  String get appSettingsTitle => 'Toepassingsinstellings';

  @override
  String get appSettingsSubtitle => 'Outostoor & privaatheidsinstellings';

  @override
  String get openSourceTitle => 'Oopbron';

  @override
  String get openSourceSubtitle => 'Lisensies & bronkode';

  @override
  String get openSourceLicensesTitle => 'Oopbronlisensies';

  @override
  String get legalSectionTitle => 'Regsinligting';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Koderingsmodus';

  @override
  String get encodingModeCrf => 'Gehalte (CRF)';

  @override
  String get encodingModeBitrate => 'Bistempo';

  @override
  String get audioTrackLabel => 'Klanksnit';

  @override
  String get audioTrackAll => 'Alle klanksnitte';

  @override
  String get audioTrackDefault => 'Standaardsnit';

  @override
  String get audioTrackInfoContent =>
      'Sommige video\'s bevat verskeie klanksnitte, byvoorbeeld in verskillende tale. Kies watter een jy wil behou.\n\nAs jy alle klanksnitte behou, word die lêer groter. Jy kan net tussen hulle wissel in spelers wat dit ondersteun.\n\nDie voorskou speel dalk \'n ander klanksnit.';

  @override
  String get audioChannelsLabel => 'Klankkanale';

  @override
  String get audioChannelsInfoContent =>
      'Oorspronklik → behou bron se kanaaluitleg\nStereo → 2.0 (meng af indien nodig)\nMono → 1 kanaal (kleinste lêer)\n5.1 → 6-kanaal-omringklank (net vir omringklankbronne)\n\nAfmenging (bv. 5.1 → Stereo) word ondersteun. Opmenging word nie aangebied nie.';

  @override
  String get audioChannelOriginal => 'Oorspronklik';

  @override
  String get audioChannelStereo => 'Stereo';

  @override
  String get audioChannelMono => 'Mono';

  @override
  String get targetBitrateLabel => 'Teikenbistempo';

  @override
  String get targetBitrateInfoTitle => 'Teikenbistempo';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → sterk kompressie, kletstoepassings\n4–8 Mbps → standaard-/goeie gehalte teen 1080p\n12 Mbps → hoë gehalte teen 1080p / lae gehalte teen 4K\n20 Mbps → 4K-stromingsgehalte\n\nEie waarde: gebruik die potloodikoon (500–100000 kbps)\n\nAnders as CRF kan die gehalte per toneel wissel. Gebruik CRF vir beter resultate teen dieselfde lêergrootte.';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 en AV1 bereik dieselfde gehalte teen omtrent die helfte van hierdie bistempo\'s.';

  @override
  String get rateAppTitle => 'Gradeer die toepassing';

  @override
  String get proHintTitle => 'Gebruik sonder advertensies';

  @override
  String get proHintBody =>
      'Met \'n eenmalige aankoop kan jy advertensies permanent uit die toepassing verwyder.';

  @override
  String get proHintLater => 'Later';

  @override
  String get restoreError =>
      'Kon nie aankope herstel nie. Die Play Store is tans nie beskikbaar nie — probeer asseblief weer.';

  @override
  String get restoreNoPurchases => 'Geen vorige aankope gevind nie.';

  @override
  String get hdrCodecSwitched =>
      'HDR-video opgespoor — H.265 word vir hierdie video gebruik sodat die kleure behoue bly.';

  @override
  String get themeTitle => 'Voorkoms';

  @override
  String get themeSubtitle =>
      'Volg die stelsel of kies \'n ligte of donker tema';

  @override
  String get themeSystem => 'Stelsel';

  @override
  String get themeLight => 'Lig';

  @override
  String get themeDark => 'Donker';

  @override
  String get targetBitrateEditTooltip => 'Voer bistempo in';

  @override
  String targetBitrateRangeHint(String range) {
    return 'Toegelate bereik: $range';
  }

  @override
  String get hwEncoderTitle => 'Hardewarekodeerder (vinnig)';

  @override
  String get hwEncoderSubtitle =>
      'Baie vinniger, maar benodig sowat dubbel die bistempo vir dieselfde gehalte. Net in bistempo-modus.';

  @override
  String get hwEncoderHdrHint =>
      'HDR-video — dit sal met die sagtewarekodeerder omgeskakel word sodat HDR behoue bly.';

  @override
  String get hwEncoderFallback =>
      'Hardewarekodeerder het misluk — daar word eerder met die sagtewarekodeerder omgeskakel.';

  @override
  String hwEncoderContainerHint(String format) {
    return '$format word nie deur die hardewarekodeerder ondersteun nie — hierdie formaat sal met die sagtewarekodeerder omgeskakel word.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Hardewarekodeerder is afgeskakel — dit ondersteun net bistempo-modus.';

  @override
  String get resolutionPresetLabel => 'Voorinstelling';

  @override
  String get resolutionOriginal => 'Oorspronklik';

  @override
  String get resolutionCustom => 'Pasgemaak';

  @override
  String get aspectRatioLabel => 'Aspekverhouding';

  @override
  String get aspectOriginal => 'Oorspronklik';

  @override
  String get aspectCustom => 'Pasgemaak';

  @override
  String get fitModeLabel => 'Aanpassing';

  @override
  String get fitPad => 'Balke';

  @override
  String get fitCrop => 'Uitsny';

  @override
  String get fitStretch => 'Rek';

  @override
  String get fitModeInfoContent =>
      'Die teiken het \'n ander aspekverhouding as die video.\n\nBalke → die hele beeld bly sigbaar, swart balke vul die res\nUitsny → die middel word uitgesny, die rande gaan verlore\nRek → die beeld word vervorm om die raam te vul';

  @override
  String get deleteOriginal => 'Vee oorspronklike uit';

  @override
  String get originalTrashed =>
      'Oorspronklike na die asblik geskuif — jy kan dit daarvandaan herstel.';

  @override
  String get originalTrashFailed =>
      'Die oorspronklike kon nie uitgevee word nie.';

  @override
  String get burnInSubtitlesLabel => 'Voeg onderskrifte by';

  @override
  String get burnInSubtitlesInfoContent =>
      'Permanent: Die onderskrifte word in die videobeeld ingeteken. Hulle is in elke speler sigbaar en kan nie later afgeskakel word nie. Op video\'s wat in HDR bly, kan hulle baie helder lyk.\n\nSkakelbaar: Die onderskrifte word as \'n aparte snit bygevoeg wat in die speler aan- of afgeskakel kan word. Nie elke speler wys hulle nie, en hulle gaan dikwels verlore wanneer die video gedeel word. Nie beskikbaar vir AVI en MPEG-TS nie.\n\nOndersteun SRT- en ASS-lêers. ASS-stilering en -posisies bly ten volle behoue met “Permanent” en in MKV-lêers. Ander formate behou net \'n deel van die stilering en geen posisies nie.';

  @override
  String get subtitleModeBurnIn => 'Permanent';

  @override
  String get subtitleModeTrack => 'Skakelbaar';

  @override
  String get subtitleTrackEmpty =>
      'Daar is geen onderskrifte in die gekose deel van die video nie.';

  @override
  String get sharedVideoBusy =>
      'Voltooi asseblief eers die huidige omskakeling en deel dan die video weer.';

  @override
  String get burnInSubtitlesSelect => 'Kies SRT- of ASS-lêer';

  @override
  String get burnInSubtitlesRemove => 'Verwyder onderskriflêer';

  @override
  String get burnInSubtitlesUnsupported =>
      'Kies asseblief \'n .srt- of .ass-lêer.';

  @override
  String get burnInSubtitlesInvalid =>
      'Hierdie onderskriflêer kon nie gelees word nie of bevat geen geldige onderskrifte nie.';

  @override
  String get burnInSubtitlesMissing =>
      'Die onderskriflêer is nie meer beskikbaar nie. Kies dit asseblief weer.';

  @override
  String get subtitleTextSizeLabel => 'Teksgrootte';

  @override
  String get subtitleTextSizeSmall => 'Klein';

  @override
  String get subtitleTextSizeMedium => 'Medium';

  @override
  String get subtitleTextSizeLarge => 'Groot';

  @override
  String get subtitlePositionLabel => 'Posisie';

  @override
  String get subtitlePositionBottom => 'Onder';

  @override
  String get subtitlePositionTop => 'Bo';

  @override
  String get subtitleBackgroundTitle => 'Grys agtergrond';

  @override
  String batchSummary(int count, String duration) {
    return '$count video\'s · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'Snoei en onderskrifte is net vir \'n enkele video beskikbaar.';

  @override
  String batchUnreadable(int count) {
    return 'Sommige video\'s kon nie gelees word nie en is uitgelaat ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'Net die eerste $max video\'s is bygevoeg.';
  }

  @override
  String get batchRemoveVideo => 'Verwyder';

  @override
  String get batchAudioFolderTitle => 'Stoor klanklêers';

  @override
  String get batchAudioFolderContent =>
      'Kies \'n vouer vir die klanklêers. Alle lêers uit hierdie bondel sal daar gestoor word.';

  @override
  String get batchChooseFolder => 'Kies vouer';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Video $current van $total';
  }

  @override
  String get batchSkipVideo => 'Slaan video oor';

  @override
  String get batchCancelContent => 'Video\'s wat reeds klaar is, bly gestoor.';

  @override
  String get batchStatusWaiting => 'Wag';

  @override
  String get batchStatusSaved => 'Gestoor';

  @override
  String get batchStatusFailed => 'Misluk';

  @override
  String get batchStatusSkipped => 'Oorgeslaan';

  @override
  String batchResult(int saved, int total) {
    return '$saved van $total gestoor';
  }

  @override
  String get batchDeleteOriginals => 'Vee oorspronklikes uit';

  @override
  String get batchOriginalsTrashed =>
      'Oorspronklikes na die asblik geskuif — jy kan hulle daarvandaan herstel.';

  @override
  String get batchStatusNoAudio => 'Geen klank';

  @override
  String get noAudioTrack => 'Hierdie video het geen klanksnit nie.';

  @override
  String get batchNoAudioTracks =>
      'Geen van hierdie video\'s het \'n klanksnit nie.';

  @override
  String get welcomeTitle => 'Welkom by Video-omsetter';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'Tik op “$selectButton”, kies \'n gehalte en dan “$convertButton”. Alles gebeur direk op jou foon; jou video\'s word nooit opgelaai nie.';
  }

  @override
  String get welcomeDiscover => 'Ontdek meer';

  @override
  String get welcomeBatchTitle => 'Verskeie video\'s op een slag';

  @override
  String get welcomeBatchDescription =>
      'Kies verskeie video\'s in die lêerkieser. Hulle word een ná die ander met dieselfde instellings omgeskakel.';

  @override
  String get welcomeShareTitle => 'Reguit uit jou galery';

  @override
  String get welcomeShareDescription =>
      'Tik in jou galery op “Deel” by \'n video en kies “Video-omsetter”.';

  @override
  String get welcomeExpertTitle => 'Kundige-modus';

  @override
  String get welcomeExpertDescription =>
      'Kies self die kodek, formaat, resolusie en bistempo, en voeg onderskrifte by.';

  @override
  String get welcomeOutro => 'Geniet die omskakeling!';

  @override
  String get welcomeStart => 'Kom ons begin';

  @override
  String get presetLabel => 'Voorinstelling';

  @override
  String get presetDefault => 'Standaard';

  @override
  String get presetModified => 'Voorinstelling (gewysig)';

  @override
  String get presetNew => 'Nuwe voorinstelling';

  @override
  String get presetSave => 'Stoor voorinstelling';

  @override
  String get presetName => 'Naam';

  @override
  String get presetSaveHint =>
      'Die onderskriflêer en die snoeibereik word nie gestoor nie.';

  @override
  String get presetNameTaken => 'Hierdie naam is reeds in gebruik.';

  @override
  String presetOverwriteContent(String name) {
    return '“$name” bestaan reeds. Oorskryf dit?';
  }

  @override
  String get presetOverwrite => 'Oorskryf';

  @override
  String get presetRename => 'Hernoem voorinstelling';

  @override
  String get presetDelete => 'Vee voorinstelling uit';

  @override
  String presetDeleteContent(String name) {
    return 'Vee die voorinstelling “$name” uit?';
  }

  @override
  String presetSaved(String name) {
    return 'Voorinstelling “$name” is gestoor.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'Die onderskrifte word permanent in die beeld ingeteken. Hulle is in elke speler sigbaar en kan nie later afgeskakel word nie.\n\nOndersteun SRT- en ASS-lêers. Teksgrootte, posisie en skakelbare onderskrifte is in Kundige-modus beskikbaar.';

  @override
  String get streamCopyLabel => 'Oorspronklik (kopieer)';

  @override
  String get streamCopyInfoContent =>
      'Oorspronklik (kopieer) behou die snit soos dit is, sonder om te herkodeer. Dit is baie vinnig en verloor geen gehalte nie, maar die lêer word ook nie kleiner nie. Formate wat nie die kodek kan bevat nie, is gedeaktiveer.';

  @override
  String get streamCopyVideoUse =>
      'Nuttig as jy net die klank wil omskakel en die beeld onveranderd wil laat.';

  @override
  String get streamCopyAudioUse =>
      'Aanbeveel as jy net die video wil omskakel en die klank onveranderd wil laat.';

  @override
  String get streamCopyVideoHint =>
      'Die video word onveranderd gekopieer. Gehalte, resolusie en raamtempo bly soos in die oorspronklike.';

  @override
  String streamCopyStartHint(String time) {
    return '\'n Gekopieerde video kan net by \'n sleutelraam begin. Dit sal by $time begin.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return '$format kan nie onderskrifte bevat wanneer die video gekopieer word nie. Kies \'n ander formaat of verwyder die onderskrifte.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Video\'s wat nie gekopieer kan word nie en herkodeer sal word: $count';
  }
}
