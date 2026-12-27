// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Macedonian (`mk`).
class AppLocalizationsMk extends AppLocalizations {
  AppLocalizationsMk([String locale = 'mk']) : super(locale);

  @override
  String get qualityLabel => 'Квалитет';

  @override
  String get quality2160pHigh => '2160p висок';

  @override
  String get quality2160pMedium => '2160p среден';

  @override
  String get quality2160pLow => '2160p низок';

  @override
  String get quality2160pVeryLow => '2160p многу низок';

  @override
  String get quality1440pHigh => '1440p висок';

  @override
  String get quality1440pMedium => '1440p среден';

  @override
  String get quality1440pLow => '1440p низок';

  @override
  String get quality1440pVeryLow => '1440p многу низок';

  @override
  String get quality1080pHigh => '1080p висок';

  @override
  String get quality1080pMedium => '1080p среден';

  @override
  String get quality1080pLow => '1080p низок';

  @override
  String get quality1080pVeryLow => '1080p многу низок';

  @override
  String get quality720pHigh => '720p висок';

  @override
  String get quality720pMedium => '720p среден';

  @override
  String get quality720pLow => '720p низок';

  @override
  String get quality720pVeryLow => '720p многу низок';

  @override
  String get quality480pHigh => '480p висок';

  @override
  String get quality480pMedium => '480p среден';

  @override
  String get quality480pLow => '480p низок';

  @override
  String get quality480pVeryLow => '480p многу низок';

  @override
  String get quality360pHigh => '360p висок';

  @override
  String get quality360pMedium => '360p среден';

  @override
  String get quality360pLow => '360p низок';

  @override
  String get quality360pVeryLow => '360p многу низок';

  @override
  String get mute => 'Исклучи звук';

  @override
  String get ok => 'Во ред';

  @override
  String get selectVideo => 'Избери видео';

  @override
  String get videoLoading => 'Видеото се вчитува…';

  @override
  String get modeNormal => 'Нормален';

  @override
  String get modeExpert => 'Експертски';

  @override
  String get invalidVideoFile => 'Ве молиме изберете валидна видеодатотека.';

  @override
  String sharedVideoReadError(String button) {
    return 'Споделеното видео не можеше да се прочита. Отворете го во апликацијата преку „$button“.';
  }

  @override
  String get fileLoadError =>
      'Видеото не можеше да се прочита. Копирајте го во внатрешната меморија на уредот и обидете се повторно.';

  @override
  String get errorDetails => 'Детали';

  @override
  String get previewNotAvailable =>
      'Прегледот не е достапен. Видеото сепак може да се конвертира.';

  @override
  String get previewNotAvailableLabel =>
      'Прегледот не е достапен\n(Превисока резолуција за овој уред)';

  @override
  String get noVideoLoaded => 'Ве молиме прво вчитајте видео.';

  @override
  String get cancelConversionTitle => 'Да се откаже конвертирањето?';

  @override
  String get cancelConversionContent =>
      'Напредокот на конвертирањето ќе биде изгубен.';

  @override
  String get continueConversion => 'Продолжи';

  @override
  String get cancel => 'Откажи';

  @override
  String get discardVideoTitle => 'Да се отфрли видеото?';

  @override
  String get discardVideoContent =>
      'Конвертираното видео ќе биде избришано и нема да се зачува.';

  @override
  String get keep => 'Задржи';

  @override
  String get discard => 'Отфрли';

  @override
  String get save => 'Зачувај';

  @override
  String get saveVideoDialogTitle => 'Зачувај видео';

  @override
  String get savedSuccess => 'Зачувано!';

  @override
  String get open => 'Отвори';

  @override
  String get openGallery => 'Отвори галерија';

  @override
  String get openVideo => 'Отвори видео';

  @override
  String get autoSaveTitle => 'Автоматско зачувување видеа во галеријата';

  @override
  String get autoSaveSubtitle =>
      'Видеата се зачувуваат автоматски по конвертирањето.';

  @override
  String get videoCodecTitle => 'Видеокодек';

  @override
  String get videoCodecSubtitle =>
      'Видеокодек за конвертирање во нормален режим';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC или AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 нуди најдобра компатибилност и обично конвертира побрзо.\n\nH.265/HEVC може да создаде помали датотеки при споредлив визуелен квалитет, но конвертирањето трае подолго. Постарите уреди или апликации можеби нема да можат да го пуштат резултатот.\n\nAV1 е модерен кодек наменет за мали датотеки. Постарите уреди и апликации често не можат да го пуштат резултатот.\n\nСите енкодери се вклучени во апликацијата и не зависат од кодеците инсталирани на уредот.';

  @override
  String get saveError =>
      'Грешка при зачувување. Можеби нема доволно простор за складирање.';

  @override
  String get saveErrorOutOfMemory =>
      'Нема доволно меморија за да се зачува оваа датотека. Обидете се со пократок клип или понизок квалитет.';

  @override
  String get conversionDone => 'Готово!';

  @override
  String conversionProgress(String percent) {
    return 'Конвертирање: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Конвертирањето не успеа: $error';
  }

  @override
  String get settingsTitle => 'Поставки';

  @override
  String get licensesTitle => 'Лиценци';

  @override
  String get licensesSubtitle => 'Лиценци за отворен код на оваа апликација';

  @override
  String get gplLicenseTitle => 'Текст на лиценцата GPL-3.0';

  @override
  String get sourceCodeTitle => 'Изворен код (GitHub)';

  @override
  String get privacyPolicyTitle => 'Политика за приватност';

  @override
  String get adConsentTitle => 'Поставки за приватност';

  @override
  String get imprintTitle => 'Импресум';

  @override
  String get linkOpenError => 'Врската не можеше да се отвори.';

  @override
  String get muteTooltip => 'Објаснување за „Исклучи звук“';

  @override
  String get muteInfoContent =>
      'Целосно го отстранува звукот од конвертираното видео.\n\nКорисно, на пр., за отстранување позадински шум или намалување на големината на датотеката.';

  @override
  String estimatedSize(String size) {
    return 'Проценета големина: $size MB';
  }

  @override
  String get convertButton => 'Конвертирај';

  @override
  String get crfLabel => 'Квалитет на видео (CRF)';

  @override
  String get crfInfoTitle => 'CRF — Квалитет на видео';

  @override
  String get crfInfoContent =>
      '18 → визуелно речиси без загуба\n23 → стандардно (добар баланс)\n28 → видливо губење на квалитет\n51 → најнизок квалитет\n\nПрепорачано: 18–28\n\nH.265: 28 дава многу помали датотеки со малку понизок квалитет отколку H.264 со 23.';

  @override
  String get crfInfoContentWideScale =>
      '25 → визуелно речиси без загуба\n30 → стандардно (добар баланс)\n38 → видливо губење на квалитет\n63 → најнизок квалитет\n\nПрепорачано: 25–38\n\nVP9 и AV1 користат скала 0–63: истата вредност одговара на поинаков квалитет отколку кај H.264/H.265.';

  @override
  String get resolutionLabel => 'Резолуција';

  @override
  String get resolutionInfoTitle => 'Вообичаени резолуции';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 × 720 — HD\n854 × 480 — 480p\n640 × 360 — 360p\n426 × 240 — 240p\n\nСовет: Оставете едно поле празно = другото ќе се пресмета пропорционално.';

  @override
  String get widthLabel => 'Ширина';

  @override
  String get heightLabel => 'Висина';

  @override
  String get emptyEqualsOriginal => 'Празно = Оригинал';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Кадри во секунда';

  @override
  String get fpsInfoContent =>
      'Ориг. → се задржува бројот на кадри во секунда од изворното видео\n24 → филмски стандард\n25 → PAL/TV стандард (Европа)\n30 → NTSC/TV, социјални мрежи\n60 → непречено движење, игри, спорт';

  @override
  String get audioBitrateLabel => 'Аудиобитрејт';

  @override
  String get silent => 'Без звук';

  @override
  String get audioBitrateInfoContent =>
      'Без звук → без аудио\n64 kbps → говор, подкасти\n96 kbps → добар квалитет на говор\n128 kbps → стандарден квалитет за музика\n192 kbps → висок квалитет на аудио\n320 kbps → максимален MP3 квалитет';

  @override
  String get audioCodecLabel => 'Аудиокодек';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → најдобра компатибилност и обично побрзо кодирање\nH.265 → помали датотеки при споредлив квалитет, побавно кодирање\nVP9 → ефикасен отворен кодек за WebM и MKV, побавно софтверско кодирање\nAV1 → модерен кодек за мали датотеки, само софтверско кодирање\nXvid → застарен MPEG-4 кодек за AVI и постари плеери\n\nИзлезните формати подолу се овозможуваат според избраниот видеокодек и аудиокодек.';

  @override
  String get xvidLegacyLabel => 'Xvid (застарен)';

  @override
  String get av1SlowHint =>
      'AV1 користи само софтверско кодирање и е многу побавен од H.264/H.265.';

  @override
  String get av1HighResHint =>
      'Ако резолуцијата е над 720p, размислете прво да ја намалите.';

  @override
  String get audioCodecInfoContent =>
      'AAC → стандард за MP4, најдобра компатибилност\nMP3 → широко распространет застарен кодек\nOpus → модерен и ефикасен, идеален за WebM и MKV\nAC3 → Dolby Digital, се прикажува само за извори со сараунд звук (≥ 3 канали)\nVorbis → отворен кодек за WebM и MKV\n\nНекомпатибилните излезни формати автоматски се оневозможуваат.';

  @override
  String get outputFormatLabel => 'Излезен формат';

  @override
  String get outputFormatInfoContent =>
      'MP4 → универзален, најдобра компатибилност\nMKV → флексибилен контејнер за сите понудени кодеци\nMOV → работни текови за Apple/QuickTime\nAVI → застарен формат со Xvid\nMPEG-TS → транспортен тек за ТВ и стриминг\nWebM → модерен веб-формат со VP9 и Opus или Vorbis\n\nНекомпатибилните формати се прикажуваат затемнети. Ако изберете некој од нив, автоматски се поставува неговиот стандарден видеокодек и, по потреба, компатибилен аудиокодек.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '$videoCodec + $audioCodec е поддржано од: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'Излезниот формат е променет во $format.';
  }

  @override
  String get orig => 'Ориг.';

  @override
  String get resolutionExplainTitle => 'Што значат резолуциите?';

  @override
  String get resolutionExplainContent =>
      '360p (640×360) → многу мала датотека,\nна пр. за WhatsApp\n\n480p (854×480) → стандардна дефиниција (SD)\n\n720p (1280×720) → HD, добро за мобилни уреди\n\n1080p (1920×1080) → Full HD, стандард за\nYouTube и ТВ\n\nОзнаките „висок“, „среден“ и „низок“ го означуваат квалитетот при иста резолуција — повисок квалитет = поголема датотека.';

  @override
  String get resolutionTooltip => 'Објаснување на резолуциите';

  @override
  String get trimArea => 'Опсег на скратување';

  @override
  String trimStartLabel(String time) {
    return 'Почеток: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Крај: $time';
  }

  @override
  String get trimStartHere => 'Почеток тука';

  @override
  String get trimEndHere => 'Крај тука';

  @override
  String get trimNudgeEarlier => '0,1 s порано';

  @override
  String get trimNudgeLater => '0,1 s подоцна';

  @override
  String get adLoading => 'Рекламата се вчитува…';

  @override
  String get convertedPrefix => 'конвертирано_';

  @override
  String get removeAdsTitle => 'Отстрани реклами';

  @override
  String removeAdsSubtitle(String price) {
    return 'Еднократно купување – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Без реклами ✓';

  @override
  String get removeAdsActiveSubtitle => 'Ви благодариме за поддршката!';

  @override
  String get restorePurchasesTitle => 'Обнови купување';

  @override
  String get purchaseButton => 'Купи';

  @override
  String get purchaseError => 'Купувањето не успеа. Обидете се повторно.';

  @override
  String get purchaseSuccess => 'Ви благодариме! Рекламите се оневозможени.';

  @override
  String get appName => 'Видео конвертер';

  @override
  String get audioOnly => 'Само аудио';

  @override
  String get audioOnlyTooltip => 'Објаснување за „Само аудио“';

  @override
  String get audioOnlyInfoContent =>
      'Ја издвојува само аудиопатеката од видеото — без слика.\n\nНормален режим: MP3 со 192 kbps.\nЕкспертски режим: Кодек и битрејт од поставките за аудио.\n\nКорисно, на пр., за зачувување музика или подкасти од видеа.';

  @override
  String get aspectLocked => 'Соодносот на страните е заклучен';

  @override
  String get aspectUnlocked => 'Соодносот на страните е отклучен';

  @override
  String get cpuWarningTitle => 'Голема датотека';

  @override
  String get cpuWarningContent =>
      'Ова видео е подолго од 5 минути. На постари уреди, конвертирањето може да предизвика високо оптоварување на процесорот — тоа е нормално.\n\nСлободно оставете го телефонот настрана; апликацијата ќе продолжи да работи во заднина.';

  @override
  String get cpuWarningCheckbox => 'Да не се прикажува повторно';

  @override
  String get storageWarningTitle => 'Нема доволно простор';

  @override
  String storageWarningContent(String available, String required) {
    return 'Вашиот уред има само $available MB слободен простор. За конвертирањето се потребни приближно $required MB. Ве молиме прво ослободете малку простор.';
  }

  @override
  String get feedbackTitle => 'Повратни информации и поддршка';

  @override
  String get feedbackSubtitle =>
      'Пријавете грешки, испратете предлози или споделете повратни информации';

  @override
  String get feedbackCategoryLabel => 'Категорија';

  @override
  String get feedbackCategoryBug => 'Пријави грешка';

  @override
  String get feedbackCategoryFeature => 'Предлог за функција';

  @override
  String get feedbackCategoryFeedback => 'Општи повратни информации';

  @override
  String get feedbackMessageHint => 'Опишете го вашиот проблем…';

  @override
  String get feedbackSendButton => 'Испрати';

  @override
  String get notificationPermissionTitle => 'Конвертирање во заднина';

  @override
  String get notificationPermissionContent =>
      'Дозволете известувања за да може конвертирањето да продолжи додека користите други апликации. Без ова, апликацијата мора да остане отворена.';

  @override
  String get notificationPermissionNotNow => 'Не сега';

  @override
  String get notificationPermissionAllow => 'Дозволи';

  @override
  String get notificationPermissionDenied =>
      'Овозможете известувања во Поставки за да конвертирате во заднина.';

  @override
  String get notificationPermissionOpenSettings => 'Поставки';

  @override
  String get backButton => 'Назад';

  @override
  String get appSettingsTitle => 'Поставки на апликацијата';

  @override
  String get appSettingsSubtitle => 'Автоматско зачувување и приватност';

  @override
  String get openSourceTitle => 'Отворен код';

  @override
  String get openSourceSubtitle => 'Лиценци и изворен код';

  @override
  String get openSourceLicensesTitle => 'Лиценци за отворен код';

  @override
  String get legalSectionTitle => 'Правни информации';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Режим на кодирање';

  @override
  String get encodingModeCrf => 'Квалитет (CRF)';

  @override
  String get encodingModeBitrate => 'Битрејт';

  @override
  String get audioTrackLabel => 'Аудиопатека';

  @override
  String get audioTrackAll => 'Сите аудиопатеки';

  @override
  String get audioTrackDefault => 'Стандардна патека';

  @override
  String get audioTrackInfoContent =>
      'Некои видеа содржат повеќе аудиопатеки, на пример на различни јазици. Изберете која да се задржи.\n\nАко ги задржите сите аудиопатеки, датотеката станува поголема. Можете да се префрлате меѓу нив само во плеери што го поддржуваат тоа.\n\nПрегледот може да репродуцира друга аудиопатека.';

  @override
  String get audioChannelsLabel => 'Аудиоканали';

  @override
  String get audioChannelsInfoContent =>
      'Оригинал → го задржува распоредот на канали од изворот\nСтерео → 2.0 (по потреба се намалува бројот на канали)\nМоно → 1 канал (најмала датотека)\n5.1 → сараунд звук со 6 канали (само за извори со сараунд звук)\n\nПоддржано е мешање на звукот во помал број канали (на пр. 5.1 → Стерео). Зголемување на бројот на канали не е поддржано.';

  @override
  String get audioChannelOriginal => 'Оригинал';

  @override
  String get audioChannelStereo => 'Стерео';

  @override
  String get audioChannelMono => 'Моно';

  @override
  String get targetBitrateLabel => 'Целен битрејт';

  @override
  String get targetBitrateInfoTitle => 'Целен битрејт';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → силна компресија, апликации за пораки\n4–8 Mbps → стандарден/добар квалитет при 1080p\n12 Mbps → висок квалитет при 1080p / низок квалитет при 4K\n20 Mbps → 4K квалитет за стриминг\n\nСопствена вредност: користете ја иконата со молив (500–100000 kbps)\n\nЗа разлика од CRF, квалитетот може да варира според сцената. Користете CRF за подобри резултати при иста големина на датотека.';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 и AV1 постигнуваат ист квалитет со приближно половина од овие битрејтови.';

  @override
  String get rateAppTitle => 'Оценете ја апликацијата';

  @override
  String get proHintTitle => 'Користете без реклами';

  @override
  String get proHintBody =>
      'Со еднократно купување можете трајно да ги отстраните рекламите од апликацијата.';

  @override
  String get proHintLater => 'Подоцна';

  @override
  String get restoreError =>
      'Купувањата не можеа да се обноват. Play Store моментално е недостапен — обидете се повторно.';

  @override
  String get restoreNoPurchases => 'Не се пронајдени претходни купувања.';

  @override
  String get hdrCodecSwitched =>
      'Откриено е HDR видео — за ова видео се користи H.265 за да се зачуваат боите.';

  @override
  String get themeTitle => 'Изглед';

  @override
  String get themeSubtitle =>
      'Користете ја системската тема или изберете светла или темна';

  @override
  String get themeSystem => 'Систем';

  @override
  String get themeLight => 'Светла';

  @override
  String get themeDark => 'Темна';

  @override
  String get targetBitrateEditTooltip => 'Внесете битрејт';

  @override
  String targetBitrateRangeHint(String range) {
    return 'Дозволен опсег: $range';
  }

  @override
  String get hwEncoderTitle => 'Хардверски енкодер (брз)';

  @override
  String get hwEncoderSubtitle =>
      'Многу побрз, но потребен е околу двојно поголем битрејт за ист квалитет. Само во режим на битрејт.';

  @override
  String get hwEncoderHdrHint =>
      'HDR видео — ќе се конвертира со софтверскиот енкодер за да се зачува HDR.';

  @override
  String get hwEncoderFallback =>
      'Хардверскиот енкодер не успеа — наместо тоа се конвертира со софтверскиот енкодер.';

  @override
  String hwEncoderContainerHint(String format) {
    return '$format не е поддржан од хардверскиот енкодер — овој формат ќе се конвертира со софтверскиот енкодер.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Хардверскиот енкодер е исклучен — поддржува само режим на битрејт.';

  @override
  String get resolutionPresetLabel => 'Профил';

  @override
  String get resolutionOriginal => 'Оригинал';

  @override
  String get resolutionCustom => 'Приспособена';

  @override
  String get aspectRatioLabel => 'Сооднос на страните';

  @override
  String get aspectOriginal => 'Оригинал';

  @override
  String get aspectCustom => 'Приспособен';

  @override
  String get fitModeLabel => 'Приспособување';

  @override
  String get fitPad => 'Ленти';

  @override
  String get fitCrop => 'Отсекување';

  @override
  String get fitStretch => 'Растегнување';

  @override
  String get fitModeInfoContent =>
      'Излезното видео има поинаков сооднос на страните од оригиналот.\n\nЛенти → целата слика останува видлива, црни ленти го пополнуваат остатокот\nОтсекување → средината се задржува, а рабовите се отсекуваат\nРастегнување → сликата се изобличува за да ја пополни рамката';

  @override
  String get deleteOriginal => 'Избриши оригинал';

  @override
  String get originalTrashed =>
      'Оригиналот е преместен во корпата — можете да го вратите оттаму.';

  @override
  String get originalTrashFailed => 'Оригиналот не можеше да се избрише.';

  @override
  String get burnInSubtitlesLabel => 'Додавање титлови';

  @override
  String get burnInSubtitlesInfoContent =>
      'Трајни: Титловите се вградуваат директно во видеосликата. Видливи се во секој плеер и подоцна не можат да се исклучат. Кај видеа што остануваат во HDR, може да изгледаат многу светли.\n\nВкл./искл.: Титловите се додаваат како посебна патека што може да се вклучува и исклучува во плеерот. Не ги прикажува секој плеер, а при споделување на видеото често се губат. Не се достапни за AVI и MPEG-TS.\n\nПоддржува датотеки SRT и ASS. Стиловите и позициите од ASS целосно се зачувуваат кај трајни титлови и во датотеки MKV. Другите формати зачувуваат само дел од стиловите и не ги зачувуваат позициите.';

  @override
  String get subtitleModeBurnIn => 'Трајни';

  @override
  String get subtitleModeTrack => 'Вкл./искл.';

  @override
  String get subtitleTrackEmpty => 'Нема титлови во избраниот дел од видеото.';

  @override
  String get sharedVideoBusy =>
      'Ве молиме прво завршете го тековното конвертирање, па споделете го видеото повторно.';

  @override
  String get burnInSubtitlesSelect => 'Избери SRT или ASS датотека';

  @override
  String get burnInSubtitlesRemove => 'Отстрани датотека со титлови';

  @override
  String get burnInSubtitlesUnsupported =>
      'Ве молиме изберете .srt или .ass датотека.';

  @override
  String get burnInSubtitlesInvalid =>
      'Оваа датотека со титлови не можеше да се прочита или не содржи валидни титлови.';

  @override
  String get burnInSubtitlesMissing =>
      'Датотеката со титлови повеќе не е достапна. Ве молиме изберете ја повторно.';

  @override
  String get subtitleTextSizeLabel => 'Големина на текст';

  @override
  String get subtitleTextSizeSmall => 'Мал';

  @override
  String get subtitleTextSizeMedium => 'Среден';

  @override
  String get subtitleTextSizeLarge => 'Голем';

  @override
  String get subtitlePositionLabel => 'Позиција';

  @override
  String get subtitlePositionBottom => 'Долу';

  @override
  String get subtitlePositionTop => 'Горе';

  @override
  String get subtitleBackgroundTitle => 'Сива позадина';

  @override
  String batchSummary(int count, String duration) {
    return 'Видеа: $count · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'Скратувањето и титловите се достапни само за едно видео.';

  @override
  String batchUnreadable(int count) {
    return 'Некои видеа не можеа да се прочитаат и беа изоставени ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'Додадени се само првите $max видеа.';
  }

  @override
  String get batchRemoveVideo => 'Отстрани';

  @override
  String get batchAudioFolderTitle => 'Зачувај аудиодатотеки';

  @override
  String get batchAudioFolderContent =>
      'Изберете папка за аудиодатотеките. Сите датотеки од оваа серија ќе се зачуваат таму.';

  @override
  String get batchChooseFolder => 'Избери папка';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Видео $current од $total';
  }

  @override
  String get batchSkipVideo => 'Прескокни видео';

  @override
  String get batchCancelContent =>
      'Видеата што се веќе завршени остануваат зачувани.';

  @override
  String get batchStatusWaiting => 'Чека';

  @override
  String get batchStatusSaved => 'Зачувано';

  @override
  String get batchStatusFailed => 'Неуспешно';

  @override
  String get batchStatusSkipped => 'Прескокнато';

  @override
  String batchResult(int saved, int total) {
    return 'Зачувани $saved од $total';
  }

  @override
  String get batchDeleteOriginals => 'Избриши оригинали';

  @override
  String get batchOriginalsTrashed =>
      'Оригиналите се преместени во корпата — можете да ги вратите оттаму.';

  @override
  String get batchStatusNoAudio => 'Без звук';

  @override
  String get noAudioTrack => 'Ова видео нема аудиопатека.';

  @override
  String get batchNoAudioTracks => 'Ниедно од овие видеа нема аудиопатека.';

  @override
  String get welcomeTitle => 'Добредојдовте во Видео конвертер';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'Допрете „$selectButton“, изберете квалитет, па допрете „$convertButton“. Сè се одвива директно на вашиот телефон и вашите видеа никогаш не се прикачуваат на интернет.';
  }

  @override
  String get welcomeDiscover => 'Откријте повеќе';

  @override
  String get welcomeBatchTitle => 'Повеќе видеа одеднаш';

  @override
  String get welcomeBatchDescription =>
      'Во прозорецот за избор означете повеќе видеа. Ќе се конвертираат едно по друго со истите поставки.';

  @override
  String get welcomeShareTitle => 'Директно од вашата галерија';

  @override
  String get welcomeShareDescription =>
      'Во вашата галерија, допрете на „Сподели“ на видеото и изберете „Видео конвертер“.';

  @override
  String get welcomeExpertTitle => 'Експертски режим';

  @override
  String get welcomeExpertDescription =>
      'Сами изберете кодек, формат, резолуција и битрејт и додајте титлови.';

  @override
  String get welcomeOutro => 'Пријатно конвертирање!';

  @override
  String get welcomeStart => 'Да почнеме';

  @override
  String get presetLabel => 'Профил';

  @override
  String get presetDefault => 'Стандарден';

  @override
  String get presetModified => 'Профил (изменет)';

  @override
  String get presetNew => 'Нов профил';

  @override
  String get presetSave => 'Зачувај профил';

  @override
  String get presetName => 'Име';

  @override
  String get presetSaveHint =>
      'Датотеката со титлови и опсегот на скратување не се зачувуваат.';

  @override
  String get presetNameTaken => 'Ова име веќе се користи.';

  @override
  String presetOverwriteContent(String name) {
    return '„$name“ веќе постои. Да се презапише?';
  }

  @override
  String get presetOverwrite => 'Презапиши';

  @override
  String get presetRename => 'Преименувај профил';

  @override
  String get presetDelete => 'Избриши профил';

  @override
  String presetDeleteContent(String name) {
    return 'Да се избрише профилот „$name“?';
  }

  @override
  String presetSaved(String name) {
    return 'Профилот „$name“ е зачуван.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'Титловите трајно се вградуваат во сликата. Видливи се во секој плеер и подоцна не можат да се исклучат.\n\nПоддржува датотеки SRT и ASS. Во Експертски режим можете да ги смените „Големина на текст“ и „Позиција“ и да изберете „Вкл./искл.“ за титловите.';

  @override
  String get streamCopyLabel => 'Оригинал (копија)';

  @override
  String get streamCopyInfoContent =>
      'Оригинал (копија) ја задржува патеката непроменета, без повторно кодирање. Ова е многу брзо и не се губи квалитет, но датотеката нема да биде помала. Форматите што не можат да го содржат кодекот се оневозможени.';

  @override
  String get streamCopyVideoUse =>
      'Корисно ако сакате да го конвертирате само звукот, а сликата да остане непроменета.';

  @override
  String get streamCopyAudioUse =>
      'Препорачано ако сакате да го конвертирате само видеото, а звукот да остане непроменет.';

  @override
  String get streamCopyVideoHint =>
      'Видеото се копира непроменето. Квалитетот, резолуцијата и бројот на кадри во секунда остануваат како во оригиналот.';

  @override
  String streamCopyStartHint(String time) {
    return 'Копирано видео може да започне само на клучен кадар. Ќе започне на $time.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return '$format не може да содржи титлови кога видеото се копира. Изберете друг формат или отстранете ги титловите.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Видеа што не можат да се копираат и ќе бидат повторно кодирани: $count';
  }
}
