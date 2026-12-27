// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Icelandic (`is`).
class AppLocalizationsIs extends AppLocalizations {
  AppLocalizationsIs([String locale = 'is']) : super(locale);

  @override
  String get qualityLabel => 'Gæði';

  @override
  String get quality2160pHigh => '2160p mikil';

  @override
  String get quality2160pMedium => '2160p miðlungs';

  @override
  String get quality2160pLow => '2160p lítil';

  @override
  String get quality2160pVeryLow => '2160p mjög lítil';

  @override
  String get quality1440pHigh => '1440p mikil';

  @override
  String get quality1440pMedium => '1440p miðlungs';

  @override
  String get quality1440pLow => '1440p lítil';

  @override
  String get quality1440pVeryLow => '1440p mjög lítil';

  @override
  String get quality1080pHigh => '1080p mikil';

  @override
  String get quality1080pMedium => '1080p miðlungs';

  @override
  String get quality1080pLow => '1080p lítil';

  @override
  String get quality1080pVeryLow => '1080p mjög lítil';

  @override
  String get quality720pHigh => '720p mikil';

  @override
  String get quality720pMedium => '720p miðlungs';

  @override
  String get quality720pLow => '720p lítil';

  @override
  String get quality720pVeryLow => '720p mjög lítil';

  @override
  String get quality480pHigh => '480p mikil';

  @override
  String get quality480pMedium => '480p miðlungs';

  @override
  String get quality480pLow => '480p lítil';

  @override
  String get quality480pVeryLow => '480p mjög lítil';

  @override
  String get quality360pHigh => '360p mikil';

  @override
  String get quality360pMedium => '360p miðlungs';

  @override
  String get quality360pLow => '360p lítil';

  @override
  String get quality360pVeryLow => '360p mjög lítil';

  @override
  String get mute => 'Þagga';

  @override
  String get ok => 'Í lagi';

  @override
  String get selectVideo => 'Velja myndband';

  @override
  String get videoLoading => 'Hleð myndbandi…';

  @override
  String get modeNormal => 'Venjulegur';

  @override
  String get modeExpert => 'Sérfræðihamur';

  @override
  String get invalidVideoFile => 'Veldu gilda myndbandsskrá.';

  @override
  String sharedVideoReadError(String button) {
    return 'Ekki tókst að lesa myndbandið sem var deilt. Opnaðu það í forritinu með „$button“.';
  }

  @override
  String get fileLoadError =>
      'Ekki tókst að lesa myndbandið. Afritaðu það í innri geymslu tækisins og reyndu aftur.';

  @override
  String get errorDetails => 'Nánar';

  @override
  String get previewNotAvailable =>
      'Forskoðun er ekki í boði. Hægt er að umbreyta myndbandinu þrátt fyrir það.';

  @override
  String get previewNotAvailableLabel =>
      'Forskoðun ekki í boði\n(Of há upplausn fyrir þetta tæki)';

  @override
  String get noVideoLoaded => 'Veldu fyrst myndband.';

  @override
  String get cancelConversionTitle => 'Hætta við umbreytingu?';

  @override
  String get cancelConversionContent => 'Framvinda umbreytingarinnar glatast.';

  @override
  String get continueConversion => 'Halda áfram';

  @override
  String get cancel => 'Hætta við';

  @override
  String get discardVideoTitle => 'Farga myndbandi?';

  @override
  String get discardVideoContent =>
      'Umbreytta myndbandinu verður eytt og það verður ekki vistað.';

  @override
  String get keep => 'Halda';

  @override
  String get discard => 'Farga';

  @override
  String get save => 'Vista';

  @override
  String get saveVideoDialogTitle => 'Vista myndband';

  @override
  String get savedSuccess => 'Vistað!';

  @override
  String get open => 'Opna';

  @override
  String get openGallery => 'Opna myndasafn';

  @override
  String get openVideo => 'Opna myndband';

  @override
  String get autoSaveTitle => 'Vista myndbönd sjálfkrafa í myndasafn';

  @override
  String get autoSaveSubtitle =>
      'Myndbönd eru vistuð sjálfkrafa eftir umbreytingu.';

  @override
  String get videoCodecTitle => 'Myndkóðunarlykill';

  @override
  String get videoCodecSubtitle =>
      'Myndkóðunarlykill fyrir umbreytingar í venjulegum ham';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC eða AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 býður upp á bestu samhæfnina og umbreytingin er yfirleitt hraðari.\n\nH.265/HEVC getur búið til minni skrár með sambærilegum myndgæðum en umbreytingin tekur lengri tíma. Eldri tæki eða forrit geta ef til vill ekki spilað skrána.\n\nAV1 er nútímalegur kóðunarlykill hannaður fyrir litlar skrár. Eldri tæki og forrit geta oft ekki spilað skrána.\n\nAllir kóðarar fylgja með forritinu og eru óháðir kóðunarlyklum sem eru uppsettir á tækinu.';

  @override
  String get saveError =>
      'Villa við vistun. Mögulega er ekki nægt geymslupláss.';

  @override
  String get saveErrorOutOfMemory =>
      'Ekki nægt vinnsluminni til að vista þessa skrá. Prófaðu styttri bút eða minni gæði.';

  @override
  String get conversionDone => 'Lokið!';

  @override
  String conversionProgress(String percent) {
    return 'Umbreyting: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Umbreyting mistókst: $error';
  }

  @override
  String get settingsTitle => 'Stillingar';

  @override
  String get licensesTitle => 'Leyfi';

  @override
  String get licensesSubtitle => 'Leyfi fyrir opinn hugbúnað í þessu forriti';

  @override
  String get gplLicenseTitle => 'Leyfistexti GPL-3.0';

  @override
  String get sourceCodeTitle => 'Frumkóði (GitHub)';

  @override
  String get privacyPolicyTitle => 'Persónuverndarstefna';

  @override
  String get adConsentTitle => 'Persónuverndarstillingar';

  @override
  String get imprintTitle => 'Um útgefanda';

  @override
  String get linkOpenError => 'Ekki tókst að opna tengilinn.';

  @override
  String get muteTooltip => 'Þöggun útskýrð';

  @override
  String get muteInfoContent =>
      'Fjarlægir allt hljóð úr umbreytta myndbandinu.\n\nGagnlegt t.d. til að losna við bakgrunnshljóð eða minnka skráarstærð.';

  @override
  String estimatedSize(String size) {
    return 'Áætluð stærð: $size MB';
  }

  @override
  String get convertButton => 'Umbreyta';

  @override
  String get crfLabel => 'Myndgæði (CRF)';

  @override
  String get crfInfoTitle => 'CRF — Myndgæði';

  @override
  String get crfInfoContent =>
      '18 → nánast ekkert sýnilegt gæðatap\n23 → staðalgildi (gott jafnvægi)\n28 → sýnilegt gæðatap\n51 → minnstu gæði\n\nMælt með: 18–28\n\nH.265: 28 gefur mun minni skrár með örlítið minni gæðum en H.264 með 23.';

  @override
  String get crfInfoContentWideScale =>
      '25 → nánast ekkert sýnilegt gæðatap\n30 → staðalgildi (gott jafnvægi)\n38 → sýnilegt gæðatap\n63 → minnstu gæði\n\nMælt með: 25–38\n\nVP9 og AV1 nota kvarðann 0–63: sama gildi samsvarar öðrum gæðum en í H.264/H.265.';

  @override
  String get resolutionLabel => 'Upplausn';

  @override
  String get resolutionInfoTitle => 'Algengar upplausnir';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 ×  720 — HD\n 854 ×  480 — 480p\n 640 ×  360 — 360p\n 426 ×  240 — 240p\n\nÁbending: Skildu annan reitinn eftir auðan = hinn er reiknaður hlutfallslega.';

  @override
  String get widthLabel => 'Breidd';

  @override
  String get heightLabel => 'Hæð';

  @override
  String get emptyEqualsOriginal => 'Autt = Upprunalegt';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Rammar á sekúndu';

  @override
  String get fpsInfoContent =>
      'Uppr. → Halda upprunalegri rammatíðni myndbandsins\n24    → Kvikmyndastaðall\n25    → PAL/sjónvarpsstaðall (Evrópa)\n30    → NTSC/sjónvarp, samfélagsmiðlar\n60    → Mjúk hreyfing, tölvuleikir, íþróttir';

  @override
  String get audioBitrateLabel => 'Bitahraði hljóðs';

  @override
  String get silent => 'Hljóðlaust';

  @override
  String get audioBitrateInfoContent =>
      'Hljóðlaust → ekkert hljóð\n64 kbps    → tal, hlaðvörp\n96 kbps    → góð talgæði\n128 kbps   → venjuleg tónlist\n192 kbps   → mikil hljóðgæði\n320 kbps   → hámarks MP3-gæði';

  @override
  String get audioCodecLabel => 'Hljóðkóðunarlykill';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → besta samhæfnin og yfirleitt hraðari kóðun\nH.265 → minni skrár með sambærilegum gæðum, hægari kóðun\nVP9 → skilvirkur opinn kóðunarlykill fyrir WebM og MKV, hægari hugbúnaðarkóðun\nAV1 → nútímalegur kóðunarlykill fyrir litlar skrár, eingöngu hugbúnaðarkóðun\nXvid → eldri MPEG-4 kóðunarlykill fyrir AVI og eldri spilara\n\nÚttakssniðin hér að neðan eru virkjuð í samræmi við valinn mynd- og hljóðkóðunarlykil.';

  @override
  String get xvidLegacyLabel => 'Xvid (eldri)';

  @override
  String get av1SlowHint =>
      'AV1 notar eingöngu hugbúnaðarkóðun og er mun hægari en H.264/H.265.';

  @override
  String get av1HighResHint =>
      'Ef upplausnin er yfir 720p er gott að minnka hana fyrst.';

  @override
  String get audioCodecInfoContent =>
      'AAC → staðall fyrir MP4, besta samhæfnin\nMP3 → útbreiddur eldri kóðunarlykill\nOpus → nútímalegur og skilvirkur, tilvalinn fyrir WebM og MKV\nAC3 → Dolby Digital, birtist aðeins ef upprunaskráin er með umlykjandi hljóð (≥ 3 rásir)\nVorbis → opinn kóðunarlykill fyrir WebM og MKV\n\nÓsamhæf úttakssnið eru gerð óvirk sjálfkrafa.';

  @override
  String get outputFormatLabel => 'Úttakssnið';

  @override
  String get outputFormatInfoContent =>
      'MP4 → alhliða, besta samhæfnin\nMKV → sveigjanlegt snið fyrir alla kóðunarlykla í boði\nMOV → Apple/QuickTime vinnuflæði\nAVI → eldra snið með Xvid\nMPEG-TS → flutningsstraumur fyrir sjónvarp og streymi\nWebM → nútímalegt vefsnið með VP9 og Opus eða Vorbis\n\nÓsamhæf snið birtast daufari. Ef þú velur eitt þeirra er sjálfgefinn myndkóðunarlykill þess notaður sjálfkrafa og samhæfur hljóðkóðunarlykill ef þörf krefur.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return 'Snið sem styðja $videoCodec + $audioCodec: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'Úttakssniði breytt í $format.';
  }

  @override
  String get orig => 'Uppr.';

  @override
  String get resolutionExplainTitle => 'Hvað þýða upplausnirnar?';

  @override
  String get resolutionExplainContent =>
      '360p  (640×360)   → mjög lítil skrá,\nt.d. fyrir WhatsApp\n\n480p  (854×480)   → staðalupplausn (SD)\n\n720p  (1280×720)  → HD, gott fyrir farsíma\n\n1080p (1920×1080) → Full HD, staðall fyrir\n                          YouTube og sjónvarp\n\n„mikil“, „miðlungs“ og „lítil“ lýsa gæðum í sömu upplausn — meiri gæði = stærri skrá.';

  @override
  String get resolutionTooltip => 'Upplausnir útskýrðar';

  @override
  String get trimArea => 'Valið tímabil';

  @override
  String trimStartLabel(String time) {
    return 'Byrjun: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Endir: $time';
  }

  @override
  String get trimStartHere => 'Byrja hér';

  @override
  String get trimEndHere => 'Enda hér';

  @override
  String get trimNudgeEarlier => '0,1 s fyrr';

  @override
  String get trimNudgeLater => '0,1 s síðar';

  @override
  String get adLoading => 'Hleð auglýsingu…';

  @override
  String get convertedPrefix => 'umbreytt_';

  @override
  String get removeAdsTitle => 'Fjarlægja auglýsingar';

  @override
  String removeAdsSubtitle(String price) {
    return 'Eingreiðsla – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Án auglýsinga ✓';

  @override
  String get removeAdsActiveSubtitle => 'Takk fyrir stuðninginn!';

  @override
  String get restorePurchasesTitle => 'Endurheimta kaup';

  @override
  String get purchaseButton => 'Kaupa';

  @override
  String get purchaseError => 'Kaup mistókust. Reyndu aftur.';

  @override
  String get purchaseSuccess => 'Takk! Auglýsingar hafa verið fjarlægðar.';

  @override
  String get appName => 'Myndbandabreytir';

  @override
  String get audioOnly => 'Aðeins hljóð';

  @override
  String get audioOnlyTooltip => 'Aðeins hljóð útskýrt';

  @override
  String get audioOnlyInfoContent =>
      'Dregur aðeins hljóðsporið út úr myndbandinu — engin mynd.\n\nVenjulegur hamur: MP3 með 192 kbps bitahraða.\nSérfræðihamur: Kóðunarlykill og bitahraði úr hljóðstillingum.\n\nGagnlegt t.d. til að vista tónlist eða hlaðvörp úr myndböndum.';

  @override
  String get aspectLocked => 'Myndhlutfall læst';

  @override
  String get aspectUnlocked => 'Myndhlutfall ólæst';

  @override
  String get cpuWarningTitle => 'Stór skrá';

  @override
  String get cpuWarningContent =>
      'Þetta myndband er lengra en 5 mínútur. Á eldri tækjum getur umbreytingin valdið miklu örgjörvaálagi — það er eðlilegt.\n\nÞú getur einfaldlega lagt símann frá þér; forritið heldur áfram í bakgrunni.';

  @override
  String get cpuWarningCheckbox => 'Ekki sýna aftur';

  @override
  String get storageWarningTitle => 'Ekki nægt geymslupláss';

  @override
  String storageWarningContent(String available, String required) {
    return 'Það eru aðeins $available MB laus á tækinu þínu. Umbreytingin þarf um það bil $required MB. Losaðu fyrst um geymslupláss.';
  }

  @override
  String get feedbackTitle => 'Ábendingar og aðstoð';

  @override
  String get feedbackSubtitle =>
      'Sendu inn villutilkynningu, hugmynd eða ábendingu';

  @override
  String get feedbackCategoryLabel => 'Flokkur';

  @override
  String get feedbackCategoryBug => 'Tilkynna villu';

  @override
  String get feedbackCategoryFeature => 'Ósk um eiginleika';

  @override
  String get feedbackCategoryFeedback => 'Almenn ábending';

  @override
  String get feedbackMessageHint => 'Lýstu erindi þínu…';

  @override
  String get feedbackSendButton => 'Senda';

  @override
  String get notificationPermissionTitle => 'Umbreyting í bakgrunni';

  @override
  String get notificationPermissionContent =>
      'Leyfðu tilkynningar svo umbreytingin geti haldið áfram á meðan þú notar önnur forrit. Án þessa þarf forritið að vera opið.';

  @override
  String get notificationPermissionNotNow => 'Ekki núna';

  @override
  String get notificationPermissionAllow => 'Leyfa';

  @override
  String get notificationPermissionDenied =>
      'Kveiktu á tilkynningum í Stillingum til að umbreyta í bakgrunni.';

  @override
  String get notificationPermissionOpenSettings => 'Stillingar';

  @override
  String get backButton => 'Til baka';

  @override
  String get appSettingsTitle => 'Stillingar forrits';

  @override
  String get appSettingsSubtitle =>
      'Sjálfvirk vistun og persónuverndarstillingar';

  @override
  String get openSourceTitle => 'Opinn hugbúnaður';

  @override
  String get openSourceSubtitle => 'Leyfi og frumkóði';

  @override
  String get openSourceLicensesTitle => 'Leyfi fyrir opinn hugbúnað';

  @override
  String get legalSectionTitle => 'Lagalegar upplýsingar';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Kóðunarhamur';

  @override
  String get encodingModeCrf => 'Gæði (CRF)';

  @override
  String get encodingModeBitrate => 'Bitahraði';

  @override
  String get audioTrackLabel => 'Hljóðspor';

  @override
  String get audioTrackAll => 'Öll hljóðspor';

  @override
  String get audioTrackDefault => 'Sjálfgefið spor';

  @override
  String get audioTrackInfoContent =>
      'Sum myndbönd innihalda nokkur hljóðspor, til dæmis á mismunandi tungumálum. Veldu hvaða spori á að halda.\n\nEf þú heldur öllum hljóðsporum verður skráin stærri. Aðeins er hægt að skipta á milli þeirra í spilurum sem styðja það.\n\nForskoðunin gæti spilað annað hljóðspor.';

  @override
  String get audioChannelsLabel => 'Hljóðrásir';

  @override
  String get audioChannelsInfoContent =>
      'Upprunalegt → halda rásaskipan frummyndbands\nSteríó → 2.0 (blanda niður ef þarf)\nMónó → 1 rás (minnsta skráin)\n5.1 → 6 rása umlykjandi hljóð (aðeins fyrir slíkar upprunaskrár)\n\nNiðurblöndun (t.d. 5.1 → Steríó) er studd. Uppblöndun er ekki í boði.';

  @override
  String get audioChannelOriginal => 'Upprunalegt';

  @override
  String get audioChannelStereo => 'Steríó';

  @override
  String get audioChannelMono => 'Mónó';

  @override
  String get targetBitrateLabel => 'Markbitahraði';

  @override
  String get targetBitrateInfoTitle => 'Markbitahraði';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → mikil þjöppun, spjallforrit\n4–8 Mbps → venjuleg/góð gæði í 1080p\n12 Mbps → mikil gæði í 1080p / lítil gæði í 4K\n20 Mbps → 4K streymisgæði\n\nSérsniðið gildi: notaðu blýantstáknið (500–100000 kbps)\n\nÓlíkt CRF geta gæði verið breytileg eftir atriðum. Notaðu CRF til að fá betri niðurstöðu við sömu skráarstærð.';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 og AV1 ná sömu gæðum við um það bil helming þessara bitahraða.';

  @override
  String get rateAppTitle => 'Gefa forritinu einkunn';

  @override
  String get proHintTitle => 'Nota án auglýsinga';

  @override
  String get proHintBody =>
      'Með eingreiðslu getur þú fjarlægt auglýsingar úr forritinu varanlega.';

  @override
  String get proHintLater => 'Síðar';

  @override
  String get restoreError =>
      'Ekki tókst að endurheimta kaup. Play Store er ekki tiltækt eins og er — reyndu aftur.';

  @override
  String get restoreNoPurchases => 'Engin fyrri kaup fundust.';

  @override
  String get hdrCodecSwitched =>
      'HDR-myndband greindist — H.265 er notað fyrir þetta myndband svo litirnir haldist.';

  @override
  String get themeTitle => 'Útlit';

  @override
  String get themeSubtitle => 'Fylgja kerfi eða velja ljóst eða dökkt útlit';

  @override
  String get themeSystem => 'Kerfi';

  @override
  String get themeLight => 'Ljóst';

  @override
  String get themeDark => 'Dökkt';

  @override
  String get targetBitrateEditTooltip => 'Slá inn bitahraða';

  @override
  String targetBitrateRangeHint(String range) {
    return 'Leyfilegt bil: $range';
  }

  @override
  String get hwEncoderTitle => 'Vélbúnaðarkóðari (hraður)';

  @override
  String get hwEncoderSubtitle =>
      'Mun hraðari, en þarf um tvöfaldan bitahraða fyrir sömu gæði. Aðeins í bitahraðaham.';

  @override
  String get hwEncoderHdrHint =>
      'HDR-myndband — því verður umbreytt með hugbúnaðarkóðaranum svo HDR haldist.';

  @override
  String get hwEncoderFallback =>
      'Vélbúnaðarkóðarinn brást — reynt er aftur með hugbúnaðarkóðaranum.';

  @override
  String hwEncoderContainerHint(String format) {
    return 'Vélbúnaðarkóðarinn styður ekki $format — myndbandinu verður umbreytt í þetta snið með hugbúnaðarkóðaranum.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Slökkt á vélbúnaðarkóðara — hann styður aðeins bitahraðaham.';

  @override
  String get resolutionPresetLabel => 'Forstilling';

  @override
  String get resolutionOriginal => 'Upprunaleg';

  @override
  String get resolutionCustom => 'Sérsniðin';

  @override
  String get aspectRatioLabel => 'Myndhlutfall';

  @override
  String get aspectOriginal => 'Upprunalegt';

  @override
  String get aspectCustom => 'Sérsniðið';

  @override
  String get fitModeLabel => 'Aðlögun';

  @override
  String get fitPad => 'Rendur';

  @override
  String get fitCrop => 'Skera';

  @override
  String get fitStretch => 'Teygja';

  @override
  String get fitModeInfoContent =>
      'Úttakið hefur annað myndhlutfall en myndbandið.\n\nRendur → öll myndin sést, svartar rendur fylla afganginn\nSkera → miðjan helst sýnileg, jaðrarnir eru skornir af\nTeygja → myndin er teygð úr hlutföllum svo hún fylli rammann';

  @override
  String get deleteOriginal => 'Eyða frummyndbandi';

  @override
  String get originalTrashed =>
      'Frummyndband fært í ruslið — þú getur endurheimt það þaðan.';

  @override
  String get originalTrashFailed => 'Ekki tókst að eyða frummyndbandinu.';

  @override
  String get burnInSubtitlesLabel => 'Bæta við skjátextum';

  @override
  String get burnInSubtitlesInfoContent =>
      'Varanlegir: Skjátextarnir eru teiknaðir inn í myndbandið. Þeir sjást í öllum spilurum og ekki er hægt að slökkva á þeim síðar. Í myndböndum sem haldast í HDR geta þeir virst mjög bjartir.\n\nSýna/fela: Skjátextunum er bætt við sem sérstöku spori sem hægt er að sýna eða fela í spilaranum. Ekki sýna allir spilarar þá og þeir tapast oft þegar myndbandinu er deilt. Ekki í boði fyrir AVI og MPEG-TS.\n\nStyður SRT- og ASS-skrár. ASS-stílar og staðsetningar haldast að fullu þegar skjátextarnir eru varanlegir eða þegar þeir eru vistaðir í MKV-skrá. Önnur snið halda aðeins hluta stílsins og engum staðsetningum.';

  @override
  String get subtitleModeBurnIn => 'Varanlegir';

  @override
  String get subtitleModeTrack => 'Sýna/fela';

  @override
  String get subtitleTrackEmpty =>
      'Það eru engir skjátextar í völdum hluta myndbandsins.';

  @override
  String get sharedVideoBusy =>
      'Ljúktu fyrst við núverandi umbreytingu og deildu svo myndbandinu aftur.';

  @override
  String get burnInSubtitlesSelect => 'Velja SRT- eða ASS-skrá';

  @override
  String get burnInSubtitlesRemove => 'Fjarlægja skjátextaskrá';

  @override
  String get burnInSubtitlesUnsupported => 'Veldu .srt- eða .ass-skrá.';

  @override
  String get burnInSubtitlesInvalid =>
      'Ekki tókst að lesa þessa skjátextaskrá eða hún inniheldur enga gilda skjátexta.';

  @override
  String get burnInSubtitlesMissing =>
      'Skjátextaskráin er ekki lengur tiltæk. Veldu hana aftur.';

  @override
  String get subtitleTextSizeLabel => 'Textastærð';

  @override
  String get subtitleTextSizeSmall => 'Lítil';

  @override
  String get subtitleTextSizeMedium => 'Miðlungs';

  @override
  String get subtitleTextSizeLarge => 'Stór';

  @override
  String get subtitlePositionLabel => 'Staðsetning';

  @override
  String get subtitlePositionBottom => 'Neðst';

  @override
  String get subtitlePositionTop => 'Efst';

  @override
  String get subtitleBackgroundTitle => 'Grár bakgrunnur';

  @override
  String batchSummary(int count, String duration) {
    return '$count myndbönd · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'Stytting og skjátextar eru aðeins í boði fyrir eitt myndband.';

  @override
  String batchUnreadable(int count) {
    return 'Ekki tókst að lesa sum myndbönd og þeim var sleppt ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'Aðeins fyrstu $max myndböndunum var bætt við.';
  }

  @override
  String get batchRemoveVideo => 'Fjarlægja';

  @override
  String get batchAudioFolderTitle => 'Vista hljóðskrár';

  @override
  String get batchAudioFolderContent =>
      'Veldu möppu fyrir hljóðskrárnar. Allar skrár í þessari lotu verða vistaðar þar.';

  @override
  String get batchChooseFolder => 'Velja möppu';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Myndband $current af $total';
  }

  @override
  String get batchSkipVideo => 'Sleppa myndbandi';

  @override
  String get batchCancelContent =>
      'Myndbönd sem þegar eru tilbúin haldast vistuð.';

  @override
  String get batchStatusWaiting => 'Bíður';

  @override
  String get batchStatusSaved => 'Vistað';

  @override
  String get batchStatusFailed => 'Mistókst';

  @override
  String get batchStatusSkipped => 'Sleppt';

  @override
  String batchResult(int saved, int total) {
    return 'Vistað: $saved af $total';
  }

  @override
  String get batchDeleteOriginals => 'Eyða frummyndböndum';

  @override
  String get batchOriginalsTrashed =>
      'Frummyndbönd færð í ruslið — þú getur endurheimt þau þaðan.';

  @override
  String get batchStatusNoAudio => 'Ekkert hljóð';

  @override
  String get noAudioTrack => 'Þetta myndband er ekki með neitt hljóðspor.';

  @override
  String get batchNoAudioTracks => 'Ekkert þessara myndbanda er með hljóðspor.';

  @override
  String get welcomeTitle => 'Velkomin í Myndbandabreyti';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'Ýttu á „$selectButton“, veldu gæði og ýttu svo á „$convertButton“. Allt gerist beint í símanum þínum. Myndböndunum þínum er aldrei hlaðið upp.';
  }

  @override
  String get welcomeDiscover => 'Kannaðu fleiri möguleika';

  @override
  String get welcomeBatchTitle => 'Mörg myndbönd í einu';

  @override
  String get welcomeBatchDescription =>
      'Veldu fleiri myndbönd í skráarvalinu. Þeim er umbreytt hverju á eftir öðru með sömu stillingum.';

  @override
  String get welcomeShareTitle => 'Beint úr myndasafninu';

  @override
  String get welcomeShareDescription =>
      'Veldu myndband í myndasafninu, ýttu á „Deila“ og veldu „Myndbandabreytir“.';

  @override
  String get welcomeExpertTitle => 'Sérfræðihamur';

  @override
  String get welcomeExpertDescription =>
      'Stilltu kóðunarlykil, snið, upplausn og bitahraða að vild og bættu við skjátextum.';

  @override
  String get welcomeOutro => 'Góða skemmtun við umbreytinguna!';

  @override
  String get welcomeStart => 'Byrjum';

  @override
  String get presetLabel => 'Forstilling';

  @override
  String get presetDefault => 'Sjálfgefið';

  @override
  String get presetModified => 'Forstilling (breytt)';

  @override
  String get presetNew => 'Ný forstilling';

  @override
  String get presetSave => 'Vista forstillingu';

  @override
  String get presetName => 'Heiti';

  @override
  String get presetSaveHint =>
      'Skjátextaskráin og valda tímabilið eru ekki vistuð.';

  @override
  String get presetNameTaken => 'Þetta heiti er þegar í notkun.';

  @override
  String presetOverwriteContent(String name) {
    return '„$name“ er þegar til. Skrifa yfir?';
  }

  @override
  String get presetOverwrite => 'Skrifa yfir';

  @override
  String get presetRename => 'Endurnefna forstillingu';

  @override
  String get presetDelete => 'Eyða forstillingu';

  @override
  String presetDeleteContent(String name) {
    return 'Eyða forstillingunni „$name“?';
  }

  @override
  String presetSaved(String name) {
    return 'Forstillingin „$name“ var vistuð.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'Skjátextarnir eru teiknaðir varanlega inn í myndina. Þeir sjást í öllum spilurum og ekki er hægt að slökkva á þeim síðar.\n\nStyður SRT- og ASS-skrár. Textastærð, staðsetning og stillingin „Sýna/fela“ eru í boði í sérfræðiham.';

  @override
  String get streamCopyLabel => 'Upprunalegt (afrit)';

  @override
  String get streamCopyInfoContent =>
      'Upprunalegt (afrit) heldur sporinu óbreyttu án endurkóðunar. Þetta er mjög hratt og engin gæði tapast, en skráin minnkar heldur ekki. Snið sem styðja ekki kóðunarlykilinn eru óvirk.';

  @override
  String get streamCopyVideoUse =>
      'Gagnlegt ef þú vilt aðeins umbreyta hljóðinu en halda myndinni óbreyttri.';

  @override
  String get streamCopyAudioUse =>
      'Mælt með ef þú vilt aðeins umbreyta myndbandinu en halda hljóðinu óbreyttu.';

  @override
  String get streamCopyVideoHint =>
      'Myndbandið er afritað óbreytt. Gæði, upplausn og rammatíðni haldast eins og í frummyndbandinu.';

  @override
  String streamCopyStartHint(String time) {
    return 'Afritað myndband getur aðeins byrjað á lykilramma. Það byrjar við $time.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return '$format getur ekki geymt skjátexta þegar myndbandið er afritað. Veldu annað snið eða fjarlægðu skjátextana.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Myndbönd sem ekki er hægt að afrita og verða endurkóðuð: $count';
  }
}
