// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Armenian (`hy`).
class AppLocalizationsHy extends AppLocalizations {
  AppLocalizationsHy([String locale = 'hy']) : super(locale);

  @override
  String get qualityLabel => 'Որակ';

  @override
  String get quality2160pHigh => '2160p բարձր';

  @override
  String get quality2160pMedium => '2160p միջին';

  @override
  String get quality2160pLow => '2160p ցածր';

  @override
  String get quality2160pVeryLow => '2160p շատ ցածր';

  @override
  String get quality1440pHigh => '1440p բարձր';

  @override
  String get quality1440pMedium => '1440p միջին';

  @override
  String get quality1440pLow => '1440p ցածր';

  @override
  String get quality1440pVeryLow => '1440p շատ ցածր';

  @override
  String get quality1080pHigh => '1080p բարձր';

  @override
  String get quality1080pMedium => '1080p միջին';

  @override
  String get quality1080pLow => '1080p ցածր';

  @override
  String get quality1080pVeryLow => '1080p շատ ցածր';

  @override
  String get quality720pHigh => '720p բարձր';

  @override
  String get quality720pMedium => '720p միջին';

  @override
  String get quality720pLow => '720p ցածր';

  @override
  String get quality720pVeryLow => '720p շատ ցածր';

  @override
  String get quality480pHigh => '480p բարձր';

  @override
  String get quality480pMedium => '480p միջին';

  @override
  String get quality480pLow => '480p ցածր';

  @override
  String get quality480pVeryLow => '480p շատ ցածր';

  @override
  String get quality360pHigh => '360p բարձր';

  @override
  String get quality360pMedium => '360p միջին';

  @override
  String get quality360pLow => '360p ցածր';

  @override
  String get quality360pVeryLow => '360p շատ ցածր';

  @override
  String get mute => 'Անձայնացնել';

  @override
  String get ok => 'Լավ';

  @override
  String get selectVideo => 'Ընտրել տեսանյութ';

  @override
  String get videoLoading => 'Տեսանյութը բեռնվում է…';

  @override
  String get modeNormal => 'Սովորական';

  @override
  String get modeExpert => 'Փորձագիտական';

  @override
  String get invalidVideoFile => 'Խնդրում ենք ընտրել տեսանյութի վավեր ֆայլ։';

  @override
  String sharedVideoReadError(String button) {
    return 'Համօգտագործված տեսանյութը չհաջողվեց կարդալ։ Բացեք այն հավելվածում «$button» կոճակով։';
  }

  @override
  String get fileLoadError =>
      'Տեսանյութը չհաջողվեց կարդալ։ Պատճենեք այն սարքի ներքին հիշողության մեջ և փորձեք նորից։';

  @override
  String get errorDetails => 'Մանրամասներ';

  @override
  String get previewNotAvailable =>
      'Նախադիտումն անհասանելի է։ Տեսանյութը միևնույն է կարելի է փոխարկել։';

  @override
  String get previewNotAvailableLabel =>
      'Նախադիտումն անհասանելի է\n(Լուծաչափը չափազանց բարձր է այս սարքի համար)';

  @override
  String get noVideoLoaded => 'Խնդրում ենք նախ բեռնել տեսանյութ։';

  @override
  String get cancelConversionTitle => 'Չեղարկե՞լ փոխարկումը';

  @override
  String get cancelConversionContent => 'Փոխարկման արդեն կատարված մասը կկորչի։';

  @override
  String get continueConversion => 'Շարունակել';

  @override
  String get cancel => 'Չեղարկել';

  @override
  String get discardVideoTitle => 'Հեռացնե՞լ տեսանյութը';

  @override
  String get discardVideoContent =>
      'Փոխարկված տեսանյութը կջնջվի և չի պահպանվի։';

  @override
  String get keep => 'Պահել';

  @override
  String get discard => 'Հեռացնել';

  @override
  String get save => 'Պահպանել';

  @override
  String get saveVideoDialogTitle => 'Պահպանել տեսանյութը';

  @override
  String get savedSuccess => 'Պահպանվե՛ց';

  @override
  String get open => 'Բացել';

  @override
  String get openGallery => 'Բացել պատկերասրահը';

  @override
  String get openVideo => 'Բացել տեսանյութը';

  @override
  String get autoSaveTitle => 'Ավտոմատ պահպանել տեսանյութերը պատկերասրահում';

  @override
  String get autoSaveSubtitle =>
      'Տեսանյութերը պահպանվում են ավտոմատ կերպով՝ փոխարկումից հետո։';

  @override
  String get videoCodecTitle => 'Վիդեո կոդեկ';

  @override
  String get videoCodecSubtitle =>
      'Վիդեո կոդեկ՝ սովորական ռեժիմում փոխարկման համար';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC, թե՞ AV1';

  @override
  String get videoCodecInfoContent =>
      'H.264-ն ապահովում է լավագույն համատեղելիությունը և սովորաբար ավելի արագ է փոխարկում։\n\nH.265/HEVC-ը պատկերի համադրելի որակի դեպքում կարող է ստեղծել ավելի փոքր ֆայլեր, բայց փոխարկումն ավելի երկար է տևում։ Հին սարքերը կամ հավելվածները գուցե չկարողանան նվագարկել արդյունքը։\n\nAV1-ը ժամանակակից կոդեկ է՝ փոքր ֆայլերի համար։ Հին սարքերն ու հավելվածները հաճախ չեն կարողանում նվագարկել արդյունքը։\n\nԲոլոր կոդավորիչները ներառված են հավելվածում և կախված չեն սարքում տեղադրված կոդեկներից։';

  @override
  String get saveError =>
      'Պահպանման սխալ։ Հնարավոր է՝ հիշողության մեջ բավարար տեղ չկա։';

  @override
  String get saveErrorOutOfMemory =>
      'Այս ֆայլը պահպանելու համար բավարար օպերատիվ հիշողություն չկա։ Փորձեք օգտագործել ավելի կարճ հատված կամ ընտրել ավելի ցածր որակ։';

  @override
  String get conversionDone => 'Պատրա՛ստ է';

  @override
  String conversionProgress(String percent) {
    return 'Փոխարկում: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Փոխարկումը ձախողվեց: $error';
  }

  @override
  String get settingsTitle => 'Կարգավորումներ';

  @override
  String get licensesTitle => 'Լիցենզիաներ';

  @override
  String get licensesSubtitle => 'Այս հավելվածի բաց կոդի լիցենզիաները';

  @override
  String get gplLicenseTitle => 'GPL-3.0 լիցենզիայի տեքստ';

  @override
  String get sourceCodeTitle => 'Ելակետային կոդ (GitHub)';

  @override
  String get privacyPolicyTitle => 'Գաղտնիության քաղաքականություն';

  @override
  String get adConsentTitle => 'Գաղտնիության կարգավորումներ';

  @override
  String get imprintTitle => 'Մատակարարի տվյալներ';

  @override
  String get linkOpenError => 'Հղումը չհաջողվեց բացել։';

  @override
  String get muteTooltip => 'Անձայնացման բացատրություն';

  @override
  String get muteInfoContent =>
      'Ամբողջությամբ հեռացնում է ձայնը փոխարկված տեսանյութից։\n\nՕգտակար է, օրինակ, ֆոնային աղմուկը հեռացնելու կամ ֆայլի չափը փոքրացնելու համար։';

  @override
  String estimatedSize(String size) {
    return 'Մոտավոր չափը: $size MB';
  }

  @override
  String get convertButton => 'Փոխարկել';

  @override
  String get crfLabel => 'Տեսանյութի որակ (CRF)';

  @override
  String get crfInfoTitle => 'CRF — Տեսանյութի որակ';

  @override
  String get crfInfoContent =>
      '18 → տեսողականորեն գրեթե անկորուստ\n23 → ստանդարտ (լավ հավասարակշռություն)\n28 → որակի նկատելի նվազում\n51 → ամենացածր որակ\n\nԽորհուրդ է տրվում: 18–28\n\nH.265: 28 արժեքը տալիս է շատ ավելի փոքր ֆայլեր՝ փոքր-ինչ ցածր որակով, քան H.264-ը՝ 23-ի դեպքում։';

  @override
  String get crfInfoContentWideScale =>
      '25 → տեսողականորեն գրեթե անկորուստ\n30 → ստանդարտ (լավ հավասարակշռություն)\n38 → որակի նկատելի նվազում\n63 → ամենացածր որակ\n\nԽորհուրդ է տրվում: 25–38\n\nVP9-ը և AV1-ն օգտագործում են 0–63 սանդղակ. նույն արժեքը համապատասխանում է այլ որակի, քան H.264/H.265-ի դեպքում։';

  @override
  String get resolutionLabel => 'Լուծաչափ';

  @override
  String get resolutionInfoTitle => 'Տարածված լուծաչափեր';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 × 720 — HD\n854 × 480 — 480p\n640 × 360 — 360p\n426 × 240 — 240p\n\nՀուշում: Թողեք մեկ դաշտը դատարկ = մյուսը կհաշվարկվի համամասնորեն։';

  @override
  String get widthLabel => 'Լայնություն';

  @override
  String get heightLabel => 'Բարձրություն';

  @override
  String get emptyEqualsOriginal => 'Դատարկ = բնօրինակ';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Կադրեր վայրկյանում';

  @override
  String get fpsInfoContent =>
      'Բնօրինակ → պահպանել սկզբնական տեսանյութի FPS-ը\n24 → կինոյի ստանդարտ\n25 → PAL/TV ստանդարտ (Եվրոպա)\n30 → NTSC/TV, սոցիալական ցանցեր\n60 → սահուն, խաղեր, սպորտ';

  @override
  String get audioBitrateLabel => 'Աուդիո բիթռեյթ';

  @override
  String get silent => 'Անձայն';

  @override
  String get audioBitrateInfoContent =>
      'Անձայն → առանց ձայնի\n64 kbps → խոսք, փոդքասթեր\n96 kbps → խոսքի լավ որակ\n128 kbps → երաժշտության ստանդարտ որակ\n192 kbps → ձայնի բարձր որակ\n320 kbps → MP3-ի առավելագույն որակ';

  @override
  String get audioCodecLabel => 'Աուդիո կոդեկ';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → լավագույն համատեղելիություն և սովորաբար ավելի արագ կոդավորում\nH.265 → ավելի փոքր ֆայլեր համադրելի որակով, ավելի դանդաղ կոդավորում\nVP9 → արդյունավետ բաց կոդեկ WebM և MKV-ի համար, ավելի դանդաղ ծրագրային կոդավորում\nAV1 → ժամանակակից կոդեկ փոքր ֆայլերի համար, միայն ծրագրային կոդավորում\nXvid → հին MPEG-4 կոդեկ AVI-ի և հին նվագարկիչների համար\n\nՍտորև բերված ելքային ձևաչափերն ակտիվանում են ըստ ընտրված վիդեո և աուդիո կոդեկների։';

  @override
  String get xvidLegacyLabel => 'Xvid (հնացած)';

  @override
  String get av1SlowHint =>
      'AV1-ն օգտագործում է միայն ծրագրային կոդավորում և շատ ավելի դանդաղ է, քան H.264/H.265-ը։';

  @override
  String get av1HighResHint =>
      'Եթե լուծաչափը 720p-ից բարձր է, արժե նախ նվազեցնել այն։';

  @override
  String get audioCodecInfoContent =>
      'AAC → ստանդարտ MP4-ի համար, լավագույն համատեղելիություն\nMP3 → լայնորեն տարածված հին կոդեկ\nOpus → ժամանակակից և արդյունավետ, իդեալական WebM և MKV-ի համար\nAC3 → Dolby Digital, ցուցադրվում է միայն ծավալային ձայնի աղբյուրների համար (≥ 3 ալիք)\nVorbis → բաց կոդեկ WebM և MKV-ի համար\n\nԱնհամատեղելի ելքային ձևաչափերն ավտոմատ անջատվում են։';

  @override
  String get outputFormatLabel => 'Ելքային ձևաչափ';

  @override
  String get outputFormatInfoContent =>
      'MP4 → համընդհանուր, լավագույն համատեղելիություն\nMKV → ճկուն կոնտեյներ բոլոր առաջարկվող կոդեկների համար\nMOV → Apple/QuickTime աշխատանքային հոսքերի համար\nAVI → հին ձևաչափ՝ Xvid կոդեկով\nMPEG-TS → հեռուստատեսության և հեռարձակման տրանսպորտային հոսք\nWebM → ժամանակակից վեբ ձևաչափ՝ VP9 և Opus կամ Vorbis կոդեկներով\n\nԱնհամատեղելի ձևաչափերը խամրած են երևում։ Որևէ մեկն ընտրելիս ավտոմատ կիրառվում է դրա լռելյայն վիդեո կոդեկը և, անհրաժեշտության դեպքում, համատեղելի աուդիո կոդեկ։';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '$videoCodec + $audioCodec համադրությունն աջակցվում է՝ $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'Ելքային ձևաչափը փոխվեց՝ $format։';
  }

  @override
  String get orig => 'Բնօրինակ';

  @override
  String get resolutionExplainTitle => 'Ի՞նչ են նշանակում լուծաչափերը';

  @override
  String get resolutionExplainContent =>
      '360p (640×360) → շատ փոքր ֆայլ,\nօրինակ՝ WhatsApp-ի համար\n\n480p (854×480) → ստանդարտ հստակություն (SD)\n\n720p (1280×720) → HD, հարմար է շարժական սարքերի համար\n\n1080p (1920×1080) → Full HD, ստանդարտ\nYouTube-ի և հեռուստացույցի համար\n\n«բարձր», «միջին» և «ցածր» նշումները ցույց են տալիս որակը նույն լուծաչափի դեպքում. որքան բարձր է որակը, այնքան մեծ է ֆայլը։';

  @override
  String get resolutionTooltip => 'Լուծաչափերի բացատրություն';

  @override
  String get trimArea => 'Կրճատման տիրույթ';

  @override
  String trimStartLabel(String time) {
    return 'Սկիզբ: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Ավարտ: $time';
  }

  @override
  String get trimStartHere => 'Սկսել այստեղից';

  @override
  String get trimEndHere => 'Ավարտել այստեղ';

  @override
  String get trimNudgeEarlier => '0,1 վ ավելի շուտ';

  @override
  String get trimNudgeLater => '0,1 վ ավելի ուշ';

  @override
  String get adLoading => 'Գովազդը բեռնվում է…';

  @override
  String get convertedPrefix => 'փոխարկված_';

  @override
  String get removeAdsTitle => 'Հեռացնել գովազդը';

  @override
  String removeAdsSubtitle(String price) {
    return 'Միանգամյա գնում – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Առանց գովազդի ✓';

  @override
  String get removeAdsActiveSubtitle =>
      'Շնորհակալություն ձեր աջակցության համար։';

  @override
  String get restorePurchasesTitle => 'Վերականգնել գնումը';

  @override
  String get purchaseButton => 'Գնել';

  @override
  String get purchaseError => 'Գնումը ձախողվեց։ Խնդրում ենք փորձել նորից։';

  @override
  String get purchaseSuccess => 'Շնորհակալություն։ Գովազդն անջատված է։';

  @override
  String get appName => 'Վիդեո փոխարկիչ';

  @override
  String get audioOnly => 'Միայն ձայն';

  @override
  String get audioOnlyTooltip => '«Միայն ձայն» ռեժիմի բացատրություն';

  @override
  String get audioOnlyInfoContent =>
      'Տեսանյութից առանձնացնում է միայն ձայնային ուղին՝ առանց պատկերի։\n\nՍովորական ռեժիմ: MP3՝ 192 kbps։\nՓորձագիտական ռեժիմ: Կոդեկն ու բիթռեյթը՝ ձայնի կարգավորումներից։\n\nՕգտակար է, օրինակ, տեսանյութերից երաժշտություն կամ փոդքասթեր պահպանելու համար։';

  @override
  String get aspectLocked => 'Կողմերի հարաբերակցությունը կողպված է';

  @override
  String get aspectUnlocked => 'Կողմերի հարաբերակցությունն ազատ է';

  @override
  String get cpuWarningTitle => 'Մեծ ֆայլ';

  @override
  String get cpuWarningContent =>
      'Այս տեսանյութը 5 րոպեից երկար է։ Հին սարքերում փոխարկումը կարող է առաջացնել պրոցեսորի բարձր ծանրաբեռնվածություն — դա նորմալ է։\n\nԿարող եք պարզապես մի կողմ դնել հեռախոսը. հավելվածը կշարունակի աշխատել ֆոնային ռեժիմում։';

  @override
  String get cpuWarningCheckbox => 'Այլևս ցույց չտալ';

  @override
  String get storageWarningTitle => 'Ազատ տեղը չի բավականացնում';

  @override
  String storageWarningContent(String available, String required) {
    return 'Ձեր սարքում ազատ է միայն $available MB։ Փոխարկման համար անհրաժեշտ է մոտավորապես $required MB։ Խնդրում ենք նախ ազատել տեղ։';
  }

  @override
  String get feedbackTitle => 'Հետադարձ կապ և աջակցություն';

  @override
  String get feedbackSubtitle =>
      'Ուղարկեք սխալների մասին հաղորդում, առաջարկ կամ կարծիք';

  @override
  String get feedbackCategoryLabel => 'Կատեգորիա';

  @override
  String get feedbackCategoryBug => 'Հաղորդել սխալի մասին';

  @override
  String get feedbackCategoryFeature => 'Առաջարկել հնարավորություն';

  @override
  String get feedbackCategoryFeedback => 'Ընդհանուր կարծիք';

  @override
  String get feedbackMessageHint => 'Նկարագրեք ձեր հարցը…';

  @override
  String get feedbackSendButton => 'Ուղարկել';

  @override
  String get notificationPermissionTitle => 'Ֆոնային փոխարկում';

  @override
  String get notificationPermissionContent =>
      'Թույլատրեք ծանուցումները, որպեսզի փոխարկումը շարունակվի, մինչ օգտագործում եք այլ հավելվածներ։ Առանց այդ թույլտվության հավելվածը պետք է բաց մնա։';

  @override
  String get notificationPermissionNotNow => 'Ոչ հիմա';

  @override
  String get notificationPermissionAllow => 'Թույլատրել';

  @override
  String get notificationPermissionDenied =>
      'Ֆոնային ռեժիմում փոխարկելու համար միացրեք ծանուցումները «Կարգավորումներ» բաժնում։';

  @override
  String get notificationPermissionOpenSettings => 'Կարգավորումներ';

  @override
  String get backButton => 'Հետ';

  @override
  String get appSettingsTitle => 'Հավելվածի կարգավորումներ';

  @override
  String get appSettingsSubtitle =>
      'Ավտոպահպանում և գաղտնիության կարգավորումներ';

  @override
  String get openSourceTitle => 'Բաց կոդ';

  @override
  String get openSourceSubtitle => 'Լիցենզիաներ և ելակետային կոդ';

  @override
  String get openSourceLicensesTitle => 'Բաց կոդի լիցենզիաներ';

  @override
  String get legalSectionTitle => 'Իրավական';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Կոդավորման ռեժիմ';

  @override
  String get encodingModeCrf => 'Որակ (CRF)';

  @override
  String get encodingModeBitrate => 'Բիթռեյթ';

  @override
  String get audioTrackLabel => 'Ձայնային ուղի';

  @override
  String get audioTrackAll => 'Բոլոր ձայնային ուղիները';

  @override
  String get audioTrackDefault => 'Լռելյայն ուղի';

  @override
  String get audioTrackInfoContent =>
      'Որոշ տեսանյութեր ունեն մի քանի ձայնային ուղի, օրինակ՝ տարբեր լեզուներով։ Ընտրեք, թե որը պահպանել։\n\nԵթե պահպանեք բոլոր ձայնային ուղիները, ֆայլն ավելի մեծ կլինի։ Դրանց միջև կարող եք անցնել միայն այն նվագարկիչներում, որոնք աջակցում են դրան։\n\nՆախադիտումը կարող է նվագարկել այլ ձայնային ուղի։';

  @override
  String get audioChannelsLabel => 'Աուդիո ալիքներ';

  @override
  String get audioChannelsInfoContent =>
      'Բնօրինակ → պահպանել ալիքների սկզբնական դասավորությունը\nՍտերեո → 2.0 (անհրաժեշտության դեպքում՝ ալիքների քանակը նվազեցվում է մինչև երկու)\nՄոնո → 1 ալիք (ամենափոքր ֆայլը)\n5.1 → 6-ալիք ծավալային ձայն (միայն ծավալային ձայնի աղբյուրների համար)\n\nԱլիքների քանակը կարելի է նվազեցնել (օրինակ՝ 5.1 → Ստերեո)։ Ավելացնելու հնարավորություն չկա։';

  @override
  String get audioChannelOriginal => 'Բնօրինակ';

  @override
  String get audioChannelStereo => 'Ստերեո';

  @override
  String get audioChannelMono => 'Մոնո';

  @override
  String get targetBitrateLabel => 'Թիրախային բիթռեյթ';

  @override
  String get targetBitrateInfoTitle => 'Թիրախային բիթռեյթ';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → ուժեղ սեղմում, մեսենջերների համար\n4–8 Mbps → ստանդարտ/լավ որակ 1080p-ում\n12 Mbps → բարձր որակ 1080p-ում / ցածր որակ 4K-ում\n20 Mbps → 4K առցանց հեռարձակման որակ\n\nԱնհատական արժեք: օգտագործեք մատիտի պատկերակը (500–100000 kbps)\n\nԻ տարբերություն CRF-ի, որակը կարող է փոխվել ըստ տեսարանի։ Նույն ֆայլի չափի դեպքում ավելի լավ արդյունքի համար օգտագործեք CRF։';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9-ը և AV1-ը նույն որակին հասնում են այս բիթռեյթերի մոտ կեսով։';

  @override
  String get rateAppTitle => 'Գնահատել հավելվածը';

  @override
  String get proHintTitle => 'Օգտագործեք առանց գովազդի';

  @override
  String get proHintBody =>
      'Միանգամյա գնումով կարող եք ընդմիշտ հեռացնել գովազդը հավելվածից։';

  @override
  String get proHintLater => 'Ավելի ուշ';

  @override
  String get restoreError =>
      'Չհաջողվեց վերականգնել գնումները։ Play Store-ն այժմ անհասանելի է — խնդրում ենք փորձել նորից։';

  @override
  String get restoreNoPurchases => 'Նախորդ գնումներ չեն գտնվել։';

  @override
  String get hdrCodecSwitched =>
      'Հայտնաբերվել է HDR տեսանյութ — այս տեսանյութի համար օգտագործվում է H.265, որպեսզի գույները պահպանվեն։';

  @override
  String get themeTitle => 'Արտաքին տեսք';

  @override
  String get themeSubtitle =>
      'Հետևել համակարգի կարգավորմանը կամ ընտրել լուսավոր ու մուգ ձևավորումներից մեկը';

  @override
  String get themeSystem => 'Համակարգային';

  @override
  String get themeLight => 'Լուսավոր';

  @override
  String get themeDark => 'Մուգ';

  @override
  String get targetBitrateEditTooltip => 'Մուտքագրել բիթռեյթը';

  @override
  String targetBitrateRangeHint(String range) {
    return 'Թույլատրելի տիրույթ: $range';
  }

  @override
  String get hwEncoderTitle => 'Սարքային կոդավորիչ (արագ)';

  @override
  String get hwEncoderSubtitle =>
      'Շատ ավելի արագ է, բայց նույն որակի համար պահանջում է մոտ երկու անգամ ավելի մեծ բիթռեյթ։ Միայն բիթռեյթի ռեժիմում։';

  @override
  String get hwEncoderHdrHint =>
      'HDR տեսանյութ — կփոխարկվի ծրագրային կոդավորիչով, որպեսզի HDR-ը պահպանվի։';

  @override
  String get hwEncoderFallback =>
      'Սարքային կոդավորիչը ձախողվեց — փոխարենը փոխարկվում է ծրագրային կոդավորիչով։';

  @override
  String hwEncoderContainerHint(String format) {
    return 'Սարքային կոդավորիչը չի աջակցում $format ձևաչափը — այս ձևաչափով փոխարկումը կկատարվի ծրագրային կոդավորիչով։';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Սարքային կոդավորիչն անջատվեց — այն աջակցում է միայն բիթռեյթի ռեժիմը։';

  @override
  String get resolutionPresetLabel => 'Նախադրվածք';

  @override
  String get resolutionOriginal => 'Բնօրինակ';

  @override
  String get resolutionCustom => 'Անհատական';

  @override
  String get aspectRatioLabel => 'Համամասնություն';

  @override
  String get aspectOriginal => 'Բնօրինակ';

  @override
  String get aspectCustom => 'Անհատական';

  @override
  String get fitModeLabel => 'Հարմարեցում';

  @override
  String get fitPad => 'Շերտեր';

  @override
  String get fitCrop => 'Կտրել';

  @override
  String get fitStretch => 'Ձգել';

  @override
  String get fitModeInfoContent =>
      'Ելքային պատկերի և սկզբնական տեսանյութի կողմերի հարաբերակցությունները տարբեր են։\n\nՇերտեր → ամբողջ պատկերը մնում է տեսանելի, մնացած մասը լրացվում է սև շերտերով\nԿտրել → պատկերի կենտրոնական մասը մնում է, եզրերը կտրվում են\nՁգել → պատկերն աղավաղվում է շրջանակը լրացնելու համար';

  @override
  String get deleteOriginal => 'Ջնջել բնօրինակը';

  @override
  String get originalTrashed =>
      'Բնօրինակը տեղափոխվեց աղբարկղ — կարող եք վերականգնել այն այնտեղից։';

  @override
  String get originalTrashFailed => 'Բնօրինակը չհաջողվեց ջնջել։';

  @override
  String get burnInSubtitlesLabel => 'Ավելացնել ենթագրեր';

  @override
  String get burnInSubtitlesInfoContent =>
      'Մշտական: Ենթագրերը ներկառուցվում են տեսապատկերի մեջ։ Դրանք տեսանելի են ցանկացած նվագարկիչում, և հետագայում հնարավոր չէ դրանք անջատել։ Տեսանյութում HDR-ը պահպանելու դեպքում ենթագրերը կարող են շատ պայծառ երևալ։\n\nՓոխանջատվող: Ենթագրերն ավելացվում են որպես առանձին ուղի, որը կարելի է միացնել կամ անջատել նվագարկիչում։ Ոչ բոլոր նվագարկիչներն են դրանք ցուցադրում, իսկ տեսանյութով կիսվելիս դրանք հաճախ կորչում են։ Հասանելի չէ AVI և MPEG-TS ձևաչափերի համար։\n\nԱջակցվում են SRT և ASS ֆայլերը։ ASS ենթագրերի ձևավորումն ու դիրքերը լիովին պահպանվում են «Մշտական» ռեժիմում և MKV ֆայլերում։ Այլ ձևաչափերը պահպանում են ձևավորման միայն մի մասը և չեն պահպանում դիրքերը։';

  @override
  String get subtitleModeBurnIn => 'Մշտական';

  @override
  String get subtitleModeTrack => 'Փոխանջատվող';

  @override
  String get subtitleTrackEmpty =>
      'Տեսանյութի ընտրված հատվածում ենթագրեր չկան։';

  @override
  String get sharedVideoBusy =>
      'Խնդրում ենք նախ ավարտել ընթացիկ փոխարկումը, ապա նորից կիսվել տեսանյութով։';

  @override
  String get burnInSubtitlesSelect => 'Ընտրել SRT կամ ASS ֆայլ';

  @override
  String get burnInSubtitlesRemove => 'Հեռացնել ենթագրերի ֆայլը';

  @override
  String get burnInSubtitlesUnsupported =>
      'Խնդրում ենք ընտրել .srt կամ .ass ֆայլ։';

  @override
  String get burnInSubtitlesInvalid =>
      'Ենթագրերի այս ֆայլը չհաջողվեց կարդալ, կամ այն վավեր ենթագրեր չի պարունակում։';

  @override
  String get burnInSubtitlesMissing =>
      'Ենթագրերի ֆայլն այլևս հասանելի չէ։ Խնդրում ենք նորից ընտրել այն։';

  @override
  String get subtitleTextSizeLabel => 'Տեքստի չափ';

  @override
  String get subtitleTextSizeSmall => 'Փոքր';

  @override
  String get subtitleTextSizeMedium => 'Միջին';

  @override
  String get subtitleTextSizeLarge => 'Մեծ';

  @override
  String get subtitlePositionLabel => 'Դիրք';

  @override
  String get subtitlePositionBottom => 'Ներքևում';

  @override
  String get subtitlePositionTop => 'Վերևում';

  @override
  String get subtitleBackgroundTitle => 'Մոխրագույն ֆոն';

  @override
  String batchSummary(int count, String duration) {
    return '$count տեսանյութ · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'Կրճատումը և ենթագրերը հասանելի են միայն մեկ տեսանյութի համար։';

  @override
  String batchUnreadable(int count) {
    return 'Որոշ տեսանյութեր չհաջողվեց կարդալ, ուստի դրանք բաց թողնվեցին ($count)։';
  }

  @override
  String batchTruncated(int max) {
    return 'Ավելացվեցին միայն առաջին $max տեսանյութերը։';
  }

  @override
  String get batchRemoveVideo => 'Հեռացնել';

  @override
  String get batchAudioFolderTitle => 'Պահպանել ձայնային ֆայլերը';

  @override
  String get batchAudioFolderContent =>
      'Ընտրեք պանակ ձայնային ֆայլերի համար։ Այս խմբի բոլոր ֆայլերը կպահպանվեն այնտեղ։';

  @override
  String get batchChooseFolder => 'Ընտրել պանակ';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Տեսանյութ $current-ը $total-ից';
  }

  @override
  String get batchSkipVideo => 'Բաց թողնել';

  @override
  String get batchCancelContent =>
      'Արդեն ավարտված տեսանյութերը կմնան պահպանված։';

  @override
  String get batchStatusWaiting => 'Սպասում է';

  @override
  String get batchStatusSaved => 'Պահպանված';

  @override
  String get batchStatusFailed => 'Ձախողված';

  @override
  String get batchStatusSkipped => 'Բաց թողնված';

  @override
  String batchResult(int saved, int total) {
    return 'Պահպանված է $saved-ը $total-ից';
  }

  @override
  String get batchDeleteOriginals => 'Ջնջել բնօրինակները';

  @override
  String get batchOriginalsTrashed =>
      'Բնօրինակները տեղափոխվեցին աղբարկղ — կարող եք վերականգնել դրանք այնտեղից։';

  @override
  String get batchStatusNoAudio => 'Առանց ձայնի';

  @override
  String get noAudioTrack => 'Այս տեսանյութը ձայնային ուղի չունի։';

  @override
  String get batchNoAudioTracks =>
      'Այս տեսանյութերից ոչ մեկը ձայնային ուղի չունի։';

  @override
  String get welcomeTitle => 'Բարի գալուստ «Վիդեո փոխարկիչ»';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'Սեղմեք «$selectButton», ընտրեք որակը, ապա՝ «$convertButton»։ Ամեն ինչ կատարվում է անմիջապես ձեր հեռախոսում, ձեր տեսանյութերը երբեք չեն վերբեռնվում։';
  }

  @override
  String get welcomeDiscover => 'Բացահայտեք ավելին';

  @override
  String get welcomeBatchTitle => 'Մի քանի տեսանյութ միաժամանակ';

  @override
  String get welcomeBatchDescription =>
      'Ընտրության պատուհանում նշեք մի քանի տեսանյութ։ Դրանք կփոխարկվեն հաջորդաբար՝ նույն կարգավորումներով։';

  @override
  String get welcomeShareTitle => 'Անմիջապես պատկերասրահից';

  @override
  String get welcomeShareDescription =>
      'Պատկերասրահում սեղմեք տեսանյութի «Կիսվել» կոճակը և ընտրեք «Վիդեո փոխարկիչ»։';

  @override
  String get welcomeExpertTitle => 'Փորձագիտական ռեժիմ';

  @override
  String get welcomeExpertDescription =>
      'Ինքներդ ընտրեք կոդեկը, ձևաչափը, լուծաչափն ու բիթռեյթը և ավելացրեք ենթագրեր։';

  @override
  String get welcomeOutro => 'Հաճելի փոխարկում։';

  @override
  String get welcomeStart => 'Սկսե՛նք';

  @override
  String get presetLabel => 'Նախադրվածք';

  @override
  String get presetDefault => 'Լռելյայն';

  @override
  String get presetModified => 'Նախադրվածք (փոփոխված)';

  @override
  String get presetNew => 'Նոր նախադրվածք';

  @override
  String get presetSave => 'Պահպանել նախադրվածքը';

  @override
  String get presetName => 'Անվանում';

  @override
  String get presetSaveHint =>
      'Ենթագրերի ֆայլը և կրճատման տիրույթը չեն պահպանվում։';

  @override
  String get presetNameTaken => 'Այս անվանումն արդեն օգտագործվում է։';

  @override
  String presetOverwriteContent(String name) {
    return '«$name» արդեն գոյություն ունի։ Փոխարինե՞լ այն';
  }

  @override
  String get presetOverwrite => 'Փոխարինել';

  @override
  String get presetRename => 'Վերանվանել նախադրվածքը';

  @override
  String get presetDelete => 'Ջնջել նախադրվածքը';

  @override
  String presetDeleteContent(String name) {
    return 'Ջնջե՞լ «$name» նախադրվածքը';
  }

  @override
  String presetSaved(String name) {
    return '«$name» նախադրվածքը պահպանվեց։';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'Ենթագրերը մշտապես ներկառուցվում են պատկերի մեջ։ Դրանք տեսանելի են ցանկացած նվագարկիչում, և հետագայում հնարավոր չէ դրանք անջատել։\n\nԱջակցվում են SRT և ASS ֆայլերը։ «Տեքստի չափ» և «Դիրք» կարգավորումները, ինչպես նաև «Փոխանջատվող» ենթագրերի ռեժիմը հասանելի են «Փորձագիտական» ռեժիմում։';

  @override
  String get streamCopyLabel => 'Բնօրինակ (պատճենել)';

  @override
  String get streamCopyInfoContent =>
      '«Բնօրինակ (պատճենել)» տարբերակը պահպանում է ուղին անփոփոխ՝ առանց վերակոդավորման։ Այս եղանակը շատ արագ է և պահպանում է որակը, բայց ֆայլի չափը չի փոքրանում։ Այս կոդեկը չաջակցող ձևաչափերն անջատվում են։';

  @override
  String get streamCopyVideoUse =>
      'Օգտակար է, եթե ցանկանում եք փոխարկել միայն ձայնը և պատկերը թողնել անփոփոխ։';

  @override
  String get streamCopyAudioUse =>
      'Խորհուրդ է տրվում, եթե ցանկանում եք փոխարկել միայն տեսանյութը և ձայնը թողնել անփոփոխ։';

  @override
  String get streamCopyVideoHint =>
      'Տեսանյութը պատճենվում է անփոփոխ։ Որակը, լուծաչափը և կադրերի հաճախականությունը մնում են ինչպես բնօրինակում։';

  @override
  String streamCopyStartHint(String time) {
    return 'Պատճենված տեսանյութը կարող է սկսվել միայն առանցքային կադրից։ Այն կսկսվի $time-ից։';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return 'Տեսանյութը պատճենելիս $format ձևաչափը չի կարող պարունակել ենթագրեր։ Ընտրեք այլ ձևաչափ կամ հեռացրեք ենթագրերը։';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Տեսանյութեր, որոնք չեն կարող պատճենվել և կվերակոդավորվեն: $count';
  }
}
