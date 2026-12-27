// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Albanian (`sq`).
class AppLocalizationsSq extends AppLocalizations {
  AppLocalizationsSq([String locale = 'sq']) : super(locale);

  @override
  String get qualityLabel => 'Cilësia';

  @override
  String get quality2160pHigh => '2160p e lartë';

  @override
  String get quality2160pMedium => '2160p mesatare';

  @override
  String get quality2160pLow => '2160p e ulët';

  @override
  String get quality2160pVeryLow => '2160p shumë e ulët';

  @override
  String get quality1440pHigh => '1440p e lartë';

  @override
  String get quality1440pMedium => '1440p mesatare';

  @override
  String get quality1440pLow => '1440p e ulët';

  @override
  String get quality1440pVeryLow => '1440p shumë e ulët';

  @override
  String get quality1080pHigh => '1080p e lartë';

  @override
  String get quality1080pMedium => '1080p mesatare';

  @override
  String get quality1080pLow => '1080p e ulët';

  @override
  String get quality1080pVeryLow => '1080p shumë e ulët';

  @override
  String get quality720pHigh => '720p e lartë';

  @override
  String get quality720pMedium => '720p mesatare';

  @override
  String get quality720pLow => '720p e ulët';

  @override
  String get quality720pVeryLow => '720p shumë e ulët';

  @override
  String get quality480pHigh => '480p e lartë';

  @override
  String get quality480pMedium => '480p mesatare';

  @override
  String get quality480pLow => '480p e ulët';

  @override
  String get quality480pVeryLow => '480p shumë e ulët';

  @override
  String get quality360pHigh => '360p e lartë';

  @override
  String get quality360pMedium => '360p mesatare';

  @override
  String get quality360pLow => '360p e ulët';

  @override
  String get quality360pVeryLow => '360p shumë e ulët';

  @override
  String get mute => 'Hiq zërin';

  @override
  String get ok => 'OK';

  @override
  String get selectVideo => 'Zgjidh video';

  @override
  String get videoLoading => 'Po ngarkohet videoja…';

  @override
  String get modeNormal => 'Normal';

  @override
  String get modeExpert => 'Ekspert';

  @override
  String get invalidVideoFile =>
      'Ju lutemi zgjidhni një skedar videoje të vlefshëm.';

  @override
  String sharedVideoReadError(String button) {
    return 'Videoja e ndarë nuk u lexua dot. Hapeni në aplikacion me «$button».';
  }

  @override
  String get fileLoadError =>
      'Videoja nuk u lexua dot. Kopjojeni në memorien e brendshme të pajisjes dhe provoni përsëri.';

  @override
  String get errorDetails => 'Detaje';

  @override
  String get previewNotAvailable =>
      'Parapamja nuk është e disponueshme. Videoja mund të konvertohet gjithsesi.';

  @override
  String get previewNotAvailableLabel =>
      'Parapamja nuk është e disponueshme\n(Rezolucioni është shumë i lartë për këtë pajisje)';

  @override
  String get noVideoLoaded => 'Ju lutemi ngarkoni më parë një video.';

  @override
  String get cancelConversionTitle => 'Të anulohet konvertimi?';

  @override
  String get cancelConversionContent => 'Ecuria e konvertimit do të humbasë.';

  @override
  String get continueConversion => 'Vazhdo';

  @override
  String get cancel => 'Anulo';

  @override
  String get discardVideoTitle => 'Të hidhet poshtë videoja?';

  @override
  String get discardVideoContent =>
      'Videoja e konvertuar do të fshihet dhe nuk do të ruhet.';

  @override
  String get keep => 'Mbaj';

  @override
  String get discard => 'Hidh poshtë';

  @override
  String get save => 'Ruaj';

  @override
  String get saveVideoDialogTitle => 'Ruaj videon';

  @override
  String get savedSuccess => 'U ruajt!';

  @override
  String get open => 'Hap';

  @override
  String get openGallery => 'Hap galerinë';

  @override
  String get openVideo => 'Hap videon';

  @override
  String get autoSaveTitle => 'Ruaj videot automatikisht në galeri';

  @override
  String get autoSaveSubtitle => 'Videot ruhen automatikisht pas konvertimit.';

  @override
  String get videoCodecTitle => 'Kodeku i videos';

  @override
  String get videoCodecSubtitle =>
      'Kodeku i videos për konvertimet në modalitetin Normal';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC apo AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 ofron përputhshmërinë më të mirë dhe zakonisht konverton më shpejt.\n\nH.265/HEVC mund të krijojë skedarë më të vegjël me cilësi pamore të krahasueshme, por konvertimi zgjat më shumë. Pajisjet ose aplikacionet e vjetra mund të mos e luajnë rezultatin.\n\nAV1 është një kodek modern i krijuar për skedarë të vegjël. Pajisjet dhe aplikacionet e vjetra shpesh nuk mund ta luajnë rezultatin.\n\nTë gjithë koduesit janë të përfshirë në aplikacion dhe nuk varen nga kodekët e instaluar në pajisje.';

  @override
  String get saveError =>
      'Gabim gjatë ruajtjes. Mund të mos ketë mjaftueshëm hapësirë ruajtjeje.';

  @override
  String get saveErrorOutOfMemory =>
      'Nuk ka mjaftueshëm RAM për ta ruajtur këtë skedar. Provoni një klip më të shkurtër ose cilësi më të ulët.';

  @override
  String get conversionDone => 'Përfundoi!';

  @override
  String conversionProgress(String percent) {
    return 'Po konvertohet: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Konvertimi dështoi: $error';
  }

  @override
  String get settingsTitle => 'Cilësimet';

  @override
  String get licensesTitle => 'Licencat';

  @override
  String get licensesSubtitle =>
      'Licencat me burim të hapur të këtij aplikacioni';

  @override
  String get gplLicenseTitle => 'Teksti i licencës GPL-3.0';

  @override
  String get sourceCodeTitle => 'Kodi burimor (GitHub)';

  @override
  String get privacyPolicyTitle => 'Politika e privatësisë';

  @override
  String get adConsentTitle => 'Cilësimet e privatësisë';

  @override
  String get imprintTitle => 'Të dhënat e ofruesit';

  @override
  String get linkOpenError => 'Lidhja nuk u hap dot.';

  @override
  String get muteTooltip => 'Shpjegimi i «Hiq zërin»';

  @override
  String get muteInfoContent =>
      'Heq plotësisht audion nga videoja e konvertuar.\n\nE dobishme p.sh. për të hequr zhurmat në sfond ose për të zvogëluar madhësinë e skedarit.';

  @override
  String estimatedSize(String size) {
    return 'Madhësia e vlerësuar: $size MB';
  }

  @override
  String get convertButton => 'Konverto';

  @override
  String get crfLabel => 'Cilësia e videos (CRF)';

  @override
  String get crfInfoTitle => 'CRF — Cilësia e videos';

  @override
  String get crfInfoContent =>
      '18 → pothuajse pa humbje pamore\n23 → standard (balancë e mirë)\n28 → humbje e dukshme e cilësisë\n51 → cilësia më e ulët\n\nRekomandohet: 18–28\n\nH.265: 28 jep skedarë shumë më të vegjël me cilësi pak më të ulët se H.264 me 23.';

  @override
  String get crfInfoContentWideScale =>
      '25 → pothuajse pa humbje pamore\n30 → standard (balancë e mirë)\n38 → humbje e dukshme e cilësisë\n63 → cilësia më e ulët\n\nRekomandohet: 25–38\n\nVP9 dhe AV1 përdorin një shkallë 0–63: e njëjta vlerë i korrespondon një cilësie tjetër krahasuar me H.264/H.265.';

  @override
  String get resolutionLabel => 'Rezolucioni';

  @override
  String get resolutionInfoTitle => 'Rezolucionet e zakonshme';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 ×  720 — HD\n 854 ×  480 — 480p\n 640 ×  360 — 360p\n 426 ×  240 — 240p\n\nKëshillë: Lini një fushë bosh = tjetra do të llogaritet proporcionalisht.';

  @override
  String get widthLabel => 'Gjerësia';

  @override
  String get heightLabel => 'Lartësia';

  @override
  String get emptyEqualsOriginal => 'Bosh = Origjinal';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Kuadro në sekondë';

  @override
  String get fpsInfoContent =>
      'Origj. → ruan FPS-në e videos burimore\n24     → standard kinemaje\n25     → standard PAL/TV (Evropë)\n30     → NTSC/TV, rrjete sociale\n60     → pamje e rrjedhshme, lojëra, sport';

  @override
  String get audioBitrateLabel => 'Bitrata e audios';

  @override
  String get silent => 'Pa zë';

  @override
  String get audioBitrateInfoContent =>
      'Pa zë    → pa audio\n64 kbps  → zë, podkaste\n96 kbps  → cilësi e mirë zëri\n128 kbps → muzikë me cilësi standarde\n192 kbps → cilësi e lartë audioje\n320 kbps → cilësia maksimale për MP3';

  @override
  String get audioCodecLabel => 'Kodeku i audios';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → përputhshmëria më e mirë dhe zakonisht kodim më i shpejtë\nH.265 → skedarë më të vegjël me cilësi të krahasueshme, kodim më i ngadaltë\nVP9 → kodek i hapur dhe efikas për WebM dhe MKV, kodim më i ngadaltë softuerik\nAV1 → kodek modern për skedarë të vegjël, vetëm kodim softuerik\nXvid → kodek i vjetër MPEG-4 për AVI dhe luajtës të vjetër\n\nFormatet e daljes më poshtë aktivizohen sipas kodekëve të zgjedhur të videos dhe audios.';

  @override
  String get xvidLegacyLabel => 'Xvid (i vjetër)';

  @override
  String get av1SlowHint =>
      'AV1 përdor vetëm kodim softuerik dhe është shumë më i ngadaltë se H.264/H.265.';

  @override
  String get av1HighResHint =>
      'Për rezolucione mbi 720p, merrni parasysh ta ulni më parë rezolucionin.';

  @override
  String get audioCodecInfoContent =>
      'AAC → standard për MP4, përputhshmëria më e mirë\nMP3 → kodek i vjetër shumë i përhapur\nOpus → modern dhe efikas, ideal për WebM dhe MKV\nAC3 → Dolby Digital, shfaqet vetëm për burime surround (≥ 3 kanale)\nVorbis → kodek i hapur për WebM dhe MKV\n\nFormatet e daljes të papërputhshme çaktivizohen automatikisht.';

  @override
  String get outputFormatLabel => 'Formati i daljes';

  @override
  String get outputFormatInfoContent =>
      'MP4 → universal, përputhshmëria më e mirë\nMKV → kontejner fleksibël për të gjithë kodekët e ofruar\nMOV → për punë me Apple/QuickTime\nAVI → format i vjetër që përdor Xvid\nMPEG-TS → rrjedhë transporti për TV dhe transmetim në internet\nWebM → format modern uebi që përdor VP9 me Opus ose Vorbis\n\nFormatet e papërputhshme shfaqen të zbehta. Zgjedhja e njërit prej tyre vendos automatikisht kodekun e tij standard të videos dhe, nëse nevojitet, një kodek audio të përputhshëm.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '$videoCodec + $audioCodec mbështetet nga: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'Formati i daljes u ndryshua në $format.';
  }

  @override
  String get orig => 'Origj.';

  @override
  String get resolutionExplainTitle => 'Çfarë nënkuptojnë rezolucionet?';

  @override
  String get resolutionExplainContent =>
      '360p  (640×360)   → skedar shumë i vogël,\np.sh. për WhatsApp\n\n480p  (854×480)   → Standard Definition (SD)\n\n720p  (1280×720)  → HD, i përshtatshëm për pajisje celulare\n\n1080p (1920×1080) → Full HD, standard për\n                          YouTube dhe TV\n\n«e lartë», «mesatare» dhe «e ulët» tregojnë cilësinë në të njëjtin rezolucion. Sa më e lartë cilësia, aq më i madh skedari.';

  @override
  String get resolutionTooltip => 'Shpjegimi i rezolucioneve';

  @override
  String get trimArea => 'Zona e shkurtimit';

  @override
  String trimStartLabel(String time) {
    return 'Fillimi: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Fundi: $time';
  }

  @override
  String get trimStartHere => 'Fillo këtu';

  @override
  String get trimEndHere => 'Përfundo këtu';

  @override
  String get trimNudgeEarlier => '0,1 s më herët';

  @override
  String get trimNudgeLater => '0,1 s më vonë';

  @override
  String get adLoading => 'Po ngarkohet reklama…';

  @override
  String get convertedPrefix => 'konvertuar_';

  @override
  String get removeAdsTitle => 'Hiq reklamat';

  @override
  String removeAdsSubtitle(String price) {
    return 'Blerje njëherëshe – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Pa reklama ✓';

  @override
  String get removeAdsActiveSubtitle => 'Faleminderit për mbështetjen tuaj!';

  @override
  String get restorePurchasesTitle => 'Rikthe blerjen';

  @override
  String get purchaseButton => 'Bli';

  @override
  String get purchaseError => 'Blerja dështoi. Ju lutemi provoni përsëri.';

  @override
  String get purchaseSuccess => 'Faleminderit! Reklamat u çaktivizuan.';

  @override
  String get appName => 'Konvertues video';

  @override
  String get audioOnly => 'Vetëm audio';

  @override
  String get audioOnlyTooltip => 'Shpjegimi i «Vetëm audio»';

  @override
  String get audioOnlyInfoContent =>
      'Nxjerr vetëm gjurmën audio nga videoja — pa pamje.\n\nModaliteti Normal: MP3 me 192 kbps.\nModaliteti Ekspert: Kodeku dhe bitrata nga cilësimet e audios.\n\nE dobishme p.sh. për të ruajtur muzikë ose podkaste nga videot.';

  @override
  String get aspectLocked => 'Raporti i pamjes i kyçur';

  @override
  String get aspectUnlocked => 'Raporti i pamjes i shkyçur';

  @override
  String get cpuWarningTitle => 'Skedar i madh';

  @override
  String get cpuWarningContent =>
      'Kjo video është më e gjatë se 5 minuta. Në pajisjet e vjetra, konvertimi mund të shkaktojë ngarkesë të lartë të procesorit — kjo është normale.\n\nMund ta lini telefonin mënjanë; aplikacioni do të vazhdojë të punojë në sfond.';

  @override
  String get cpuWarningCheckbox => 'Mos e shfaq më';

  @override
  String get storageWarningTitle => 'Nuk ka mjaftueshëm hapësirë';

  @override
  String storageWarningContent(String available, String required) {
    return 'Pajisja juaj ka vetëm $available MB hapësirë të lirë. Konvertimit i duhen rreth $required MB. Ju lutemi lironi më parë pak hapësirë.';
  }

  @override
  String get feedbackTitle => 'Komente dhe mbështetje';

  @override
  String get feedbackSubtitle =>
      'Raportoni gabime ose dërgoni sugjerime e komente';

  @override
  String get feedbackCategoryLabel => 'Kategoria';

  @override
  String get feedbackCategoryBug => 'Raporto një gabim';

  @override
  String get feedbackCategoryFeature => 'Kërkesë për veçori';

  @override
  String get feedbackCategoryFeedback => 'Koment i përgjithshëm';

  @override
  String get feedbackMessageHint => 'Përshkruani problemin tuaj…';

  @override
  String get feedbackSendButton => 'Dërgo';

  @override
  String get notificationPermissionTitle => 'Konvertimi në sfond';

  @override
  String get notificationPermissionContent =>
      'Lejoni njoftimet që konvertimi të vazhdojë ndërsa përdorni aplikacione të tjera. Pa këtë, aplikacioni duhet të qëndrojë i hapur.';

  @override
  String get notificationPermissionNotNow => 'Jo tani';

  @override
  String get notificationPermissionAllow => 'Lejo';

  @override
  String get notificationPermissionDenied =>
      'Aktivizoni njoftimet te Cilësimet për të konvertuar në sfond.';

  @override
  String get notificationPermissionOpenSettings => 'Cilësimet';

  @override
  String get backButton => 'Mbrapa';

  @override
  String get appSettingsTitle => 'Cilësimet e aplikacionit';

  @override
  String get appSettingsSubtitle =>
      'Ruajtja automatike dhe cilësimet e privatësisë';

  @override
  String get openSourceTitle => 'Burim i hapur';

  @override
  String get openSourceSubtitle => 'Licencat dhe kodi burimor';

  @override
  String get openSourceLicensesTitle => 'Licencat me burim të hapur';

  @override
  String get legalSectionTitle => 'Ligjore';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Modaliteti i kodimit';

  @override
  String get encodingModeCrf => 'Cilësia (CRF)';

  @override
  String get encodingModeBitrate => 'Bitrata';

  @override
  String get audioTrackLabel => 'Gjurma audio';

  @override
  String get audioTrackAll => 'Të gjitha gjurmët audio';

  @override
  String get audioTrackDefault => 'Gjurma standarde';

  @override
  String get audioTrackInfoContent =>
      'Disa video përmbajnë disa gjurmë audio, për shembull në gjuhë të ndryshme. Zgjidhni cilën të ruani.\n\nNëse i ruani të gjitha gjurmët audio, skedari bëhet më i madh. Mund të kaloni nga njëra te tjetra vetëm në luajtës që e mbështesin këtë.\n\nParapamja mund të luajë një gjurmë tjetër audio.';

  @override
  String get audioChannelsLabel => 'Kanalet audio';

  @override
  String get audioChannelsInfoContent =>
      'Origjinal → ruan strukturën e kanaleve të burimit\nStereo → 2.0 (përzierje në stereo nëse nevojitet)\nMono → 1 kanal (skedari më i vogël)\n5.1 → 6 kanale surround (vetëm për burime surround)\n\nMbështetet përzierja në më pak kanale (p.sh. 5.1 → Stereo). Përzierja në më shumë kanale nuk ofrohet.';

  @override
  String get audioChannelOriginal => 'Origjinal';

  @override
  String get audioChannelStereo => 'Stereo';

  @override
  String get audioChannelMono => 'Mono';

  @override
  String get targetBitrateLabel => 'Bitrata e synuar';

  @override
  String get targetBitrateInfoTitle => 'Bitrata e synuar';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → kompresim i fortë, aplikacione mesazhesh\n4–8 Mbps → cilësi standarde/e mirë në 1080p\n12 Mbps → cilësi e lartë në 1080p / cilësi e ulët në 4K\n20 Mbps → cilësi për transmetim në internet në 4K\n\nVlerë e personalizuar: përdorni ikonën e lapsit (500–100000 kbps)\n\nNdryshe nga CRF, cilësia mund të ndryshojë sipas skenës. Përdorni CRF për rezultate më të mira në të njëjtën madhësi skedari.';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 dhe AV1 arrijnë të njëjtën cilësi me rreth gjysmën e këtyre bitratave.';

  @override
  String get rateAppTitle => 'Vlerëso aplikacionin';

  @override
  String get proHintTitle => 'Përdoreni pa reklama';

  @override
  String get proHintBody =>
      'Me një blerje njëherëshe mund t\'i hiqni përgjithmonë reklamat nga aplikacioni.';

  @override
  String get proHintLater => 'Më vonë';

  @override
  String get restoreError =>
      'Blerjet nuk u rikthyen dot. Play Store nuk është i disponueshëm tani — ju lutemi provoni përsëri.';

  @override
  String get restoreNoPurchases => 'Nuk u gjetën blerje të mëparshme.';

  @override
  String get hdrCodecSwitched =>
      'U zbulua video HDR — po përdoret H.265 për këtë video që të ruhen ngjyrat.';

  @override
  String get themeTitle => 'Pamja';

  @override
  String get themeSubtitle =>
      'Ndiqni sistemin ose zgjidhni temë të çelët ose të errët';

  @override
  String get themeSystem => 'Sistemi';

  @override
  String get themeLight => 'E çelët';

  @override
  String get themeDark => 'E errët';

  @override
  String get targetBitrateEditTooltip => 'Vendos bitratën';

  @override
  String targetBitrateRangeHint(String range) {
    return 'Diapazoni i lejuar: $range';
  }

  @override
  String get hwEncoderTitle => 'Kodues harduerik (i shpejtë)';

  @override
  String get hwEncoderSubtitle =>
      'Shumë më i shpejtë, por ka nevojë për rreth dyfishin e bitratës për të njëjtën cilësi. Vetëm modaliteti i bitratës.';

  @override
  String get hwEncoderHdrHint =>
      'Video HDR — do të konvertohet me koduesin softuerik që të ruhet HDR.';

  @override
  String get hwEncoderFallback =>
      'Koduesi harduerik dështoi — po konvertohet me koduesin softuerik.';

  @override
  String hwEncoderContainerHint(String format) {
    return '$format nuk mbështetet nga koduesi harduerik — për këtë format do të përdoret koduesi softuerik.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Koduesi harduerik u çaktivizua — mbështet vetëm modalitetin e bitratës.';

  @override
  String get resolutionPresetLabel => 'Paracaktim';

  @override
  String get resolutionOriginal => 'Origjinal';

  @override
  String get resolutionCustom => 'I personalizuar';

  @override
  String get aspectRatioLabel => 'Raporti i pamjes';

  @override
  String get aspectOriginal => 'Origjinal';

  @override
  String get aspectCustom => 'I personalizuar';

  @override
  String get fitModeLabel => 'Përshtatja';

  @override
  String get fitPad => 'Shirita';

  @override
  String get fitCrop => 'Prerje';

  @override
  String get fitStretch => 'Shtrirje';

  @override
  String get fitModeInfoContent =>
      'Rezultati i synuar ka një raport pamjeje të ndryshëm nga videoja.\n\nShirita → e gjithë pamja mbetet e dukshme, shiritat e zinj mbushin pjesën tjetër\nPrerje → ruhet qendra e pamjes dhe priten skajet\nShtrirje → pamja shtrembërohet për të mbushur kornizën';

  @override
  String get deleteOriginal => 'Fshi origjinalin';

  @override
  String get originalTrashed =>
      'Origjinali u zhvendos në kosh — mund ta riktheni prej andej.';

  @override
  String get originalTrashFailed => 'Origjinali nuk u fshi dot.';

  @override
  String get burnInSubtitlesLabel => 'Shto titra';

  @override
  String get burnInSubtitlesInfoContent =>
      'Të përhershëm: Titrat integrohen drejtpërdrejt në pamjen e videos. Janë të dukshëm në çdo luajtës dhe nuk mund të çaktivizohen më vonë. Në videot që mbeten në HDR, mund të duken shumë të ndritshëm.\n\nSipas dëshirës: Titrat shtohen si një gjurmë e veçantë që mund të aktivizohet ose çaktivizohet në luajtës. Jo çdo luajtës i shfaq dhe shpesh humbasin kur videoja ndahet. Nuk disponohen për AVI dhe MPEG-TS.\n\nMbështet skedarë SRT dhe ASS. Formatimi dhe pozicionet e titrave ASS ruhen plotësisht kur titrat futen në pamje ose kur videoja ruhet në MKV. Kur titrat shtohen si gjurmë më vete në formate të tjera, ruhet vetëm një pjesë e formatimit dhe pozicionet humbasin.';

  @override
  String get subtitleModeBurnIn => 'Të përhershëm';

  @override
  String get subtitleModeTrack => 'Sipas dëshirës';

  @override
  String get subtitleTrackEmpty =>
      'Nuk ka titra në pjesën e zgjedhur të videos.';

  @override
  String get sharedVideoBusy =>
      'Ju lutemi përfundoni më parë konvertimin aktual, pastaj ndajeni videon përsëri.';

  @override
  String get burnInSubtitlesSelect => 'Zgjidh skedar SRT ose ASS';

  @override
  String get burnInSubtitlesRemove => 'Hiq skedarin e titrave';

  @override
  String get burnInSubtitlesUnsupported =>
      'Ju lutemi zgjidhni një skedar .srt ose .ass.';

  @override
  String get burnInSubtitlesInvalid =>
      'Ky skedar titrash nuk u lexua dot ose nuk përmban titra të vlefshëm.';

  @override
  String get burnInSubtitlesMissing =>
      'Skedari i titrave nuk është më i disponueshëm. Ju lutemi zgjidheni përsëri.';

  @override
  String get subtitleTextSizeLabel => 'Madhësia e tekstit';

  @override
  String get subtitleTextSizeSmall => 'E vogël';

  @override
  String get subtitleTextSizeMedium => 'Mesatare';

  @override
  String get subtitleTextSizeLarge => 'E madhe';

  @override
  String get subtitlePositionLabel => 'Pozicioni';

  @override
  String get subtitlePositionBottom => 'Poshtë';

  @override
  String get subtitlePositionTop => 'Lart';

  @override
  String get subtitleBackgroundTitle => 'Sfond gri';

  @override
  String batchSummary(int count, String duration) {
    return '$count video · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'Shkurtimi dhe titrat janë të disponueshëm vetëm për një video të vetme.';

  @override
  String batchUnreadable(int count) {
    return 'Disa video nuk u lexuan dot dhe u lanë jashtë ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'U shtuan vetëm $max videot e para.';
  }

  @override
  String get batchRemoveVideo => 'Hiq';

  @override
  String get batchAudioFolderTitle => 'Ruaj skedarët audio';

  @override
  String get batchAudioFolderContent =>
      'Zgjidhni një dosje për skedarët audio. Të gjithë skedarët e këtij grupi do të ruhen aty.';

  @override
  String get batchChooseFolder => 'Zgjidh dosjen';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Videoja $current nga $total';
  }

  @override
  String get batchSkipVideo => 'Anashkalo videon';

  @override
  String get batchCancelContent =>
      'Videot e konvertuara tashmë mbeten të ruajtura.';

  @override
  String get batchStatusWaiting => 'Në pritje';

  @override
  String get batchStatusSaved => 'U ruajt';

  @override
  String get batchStatusFailed => 'Dështoi';

  @override
  String get batchStatusSkipped => 'U anashkalua';

  @override
  String batchResult(int saved, int total) {
    return 'Të ruajtura: $saved nga $total';
  }

  @override
  String get batchDeleteOriginals => 'Fshi origjinalet';

  @override
  String get batchOriginalsTrashed =>
      'Origjinalet u zhvendosën në kosh — mund t\'i riktheni prej andej.';

  @override
  String get batchStatusNoAudio => 'Pa audio';

  @override
  String get noAudioTrack => 'Kjo video nuk ka gjurmë audio.';

  @override
  String get batchNoAudioTracks => 'Asnjë nga këto video nuk ka gjurmë audio.';

  @override
  String get welcomeTitle => 'Mirë se vini në Konvertues video';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'Prekni «$selectButton», zgjidhni një cilësi dhe pastaj «$convertButton». Gjithçka ndodh direkt në telefonin tuaj. Videot tuaja nuk ngarkohen kurrë në internet.';
  }

  @override
  String get welcomeDiscover => 'Zbuloni më shumë';

  @override
  String get welcomeBatchTitle => 'Shumë video njëherësh';

  @override
  String get welcomeBatchDescription =>
      'Shënoni disa video gjatë zgjedhjes. Ato konvertohen njëra pas tjetrës me të njëjtat cilësime.';

  @override
  String get welcomeShareTitle => 'Direkt nga galeria juaj';

  @override
  String get welcomeShareDescription =>
      'Në galeri, prekni «Ndaj» te një video dhe zgjidhni «Konvertues video».';

  @override
  String get welcomeExpertTitle => 'Modaliteti Ekspert';

  @override
  String get welcomeExpertDescription =>
      'Zgjidhni vetë kodekun, formatin, rezolucionin dhe bitratën, dhe shtoni titra.';

  @override
  String get welcomeOutro => 'Konvertim të mbarë!';

  @override
  String get welcomeStart => 'Le të fillojmë';

  @override
  String get presetLabel => 'Paracaktim';

  @override
  String get presetDefault => 'Standard';

  @override
  String get presetModified => 'Paracaktim (i ndryshuar)';

  @override
  String get presetNew => 'Paracaktim i ri';

  @override
  String get presetSave => 'Ruaj paracaktimin';

  @override
  String get presetName => 'Emri';

  @override
  String get presetSaveHint =>
      'Skedari i titrave dhe zona e shkurtimit nuk ruhen.';

  @override
  String get presetNameTaken => 'Ky emër është tashmë në përdorim.';

  @override
  String presetOverwriteContent(String name) {
    return '«$name» ekziston tashmë. Ta mbishkruani?';
  }

  @override
  String get presetOverwrite => 'Mbishkruaj';

  @override
  String get presetRename => 'Riemërto paracaktimin';

  @override
  String get presetDelete => 'Fshi paracaktimin';

  @override
  String presetDeleteContent(String name) {
    return 'Të fshihet paracaktimi «$name»?';
  }

  @override
  String presetSaved(String name) {
    return 'Paracaktimi «$name» u ruajt.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'Titrat integrohen përgjithmonë në pamje. Janë të dukshëm në çdo luajtës dhe nuk mund të çaktivizohen më vonë.\n\nMbështet skedarë SRT dhe ASS. Cilësimet «Madhësia e tekstit» dhe «Pozicioni», si dhe titrat «Sipas dëshirës», ofrohen në modalitetin Ekspert.';

  @override
  String get streamCopyLabel => 'Origjinal (kopjim)';

  @override
  String get streamCopyInfoContent =>
      'Origjinal (kopjim) e ruan gjurmën ashtu siç është, pa rikodim. Kopjimi është shumë i shpejtë dhe ruan cilësinë. Madhësia e skedarit nuk zvogëlohet. Formatet e papërputhshme me kodekun çaktivizohen.';

  @override
  String get streamCopyVideoUse =>
      'E dobishme nëse doni të konvertoni vetëm zërin dhe ta lini pamjen të pandryshuar.';

  @override
  String get streamCopyAudioUse =>
      'Rekomandohet nëse doni të konvertoni vetëm videon dhe ta lini zërin të pandryshuar.';

  @override
  String get streamCopyVideoHint =>
      'Videoja kopjohet e pandryshuar. Cilësia, rezolucioni dhe shpejtësia e kuadrove mbeten si në origjinal.';

  @override
  String streamCopyStartHint(String time) {
    return 'Një video e kopjuar mund të fillojë vetëm në një kuadër kyç. Ajo do të fillojë në $time.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return '$format nuk mund të mbajë titra kur videoja kopjohet. Zgjidhni një format tjetër ose hiqni titrat.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Video që nuk mund të kopjohen dhe do të rikodohen: $count';
  }
}
