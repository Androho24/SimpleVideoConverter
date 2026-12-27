// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Serbian (`sr`).
class AppLocalizationsSr extends AppLocalizations {
  AppLocalizationsSr([String locale = 'sr']) : super(locale);

  @override
  String get qualityLabel => 'Квалитет';

  @override
  String get quality2160pHigh => '2160p Висок';

  @override
  String get quality2160pMedium => '2160p Средњи';

  @override
  String get quality2160pLow => '2160p Низак';

  @override
  String get quality2160pVeryLow => '2160p Веома низак';

  @override
  String get quality1440pHigh => '1440p Висок';

  @override
  String get quality1440pMedium => '1440p Средњи';

  @override
  String get quality1440pLow => '1440p Низак';

  @override
  String get quality1440pVeryLow => '1440p Веома низак';

  @override
  String get quality1080pHigh => '1080p Висок';

  @override
  String get quality1080pMedium => '1080p Средњи';

  @override
  String get quality1080pLow => '1080p Низак';

  @override
  String get quality1080pVeryLow => '1080p Веома низак';

  @override
  String get quality720pHigh => '720p Висок';

  @override
  String get quality720pMedium => '720p Средњи';

  @override
  String get quality720pLow => '720p Низак';

  @override
  String get quality720pVeryLow => '720p Веома низак';

  @override
  String get quality480pHigh => '480p Висок';

  @override
  String get quality480pMedium => '480p Средњи';

  @override
  String get quality480pLow => '480p Низак';

  @override
  String get quality480pVeryLow => '480p Веома низак';

  @override
  String get quality360pHigh => '360p Висок';

  @override
  String get quality360pMedium => '360p Средњи';

  @override
  String get quality360pLow => '360p Низак';

  @override
  String get quality360pVeryLow => '360p Веома низак';

  @override
  String get mute => 'Уклоните звук';

  @override
  String get ok => 'OK';

  @override
  String get selectVideo => 'Изаберите видео';

  @override
  String get videoLoading => 'Учитавање видеа…';

  @override
  String get modeNormal => 'Основни';

  @override
  String get modeExpert => 'Напредни';

  @override
  String get invalidVideoFile => 'Изаберите исправну видео-датотеку.';

  @override
  String sharedVideoReadError(String button) {
    return 'Није могуће прочитати дељени видео. Отворите га у апликацији помоћу „$button“.';
  }

  @override
  String get fileLoadError =>
      'Није могуће прочитати видео-датотеку. Копирајте је у интерну меморију уређаја и покушајте поново.';

  @override
  String get errorDetails => 'Детаљи';

  @override
  String get previewNotAvailable =>
      'Преглед није доступан. Видео ипак можете да конвертујете.';

  @override
  String get previewNotAvailableLabel =>
      'Преглед није доступан\n(Резолуција је превисока за овај уређај)';

  @override
  String get noVideoLoaded => 'Прво изаберите видео.';

  @override
  String get cancelConversionTitle => 'Желите ли да прекинете конверзију?';

  @override
  String get cancelConversionContent =>
      'Досадашњи напредак конверзије биће изгубљен.';

  @override
  String get continueConversion => 'Наставите';

  @override
  String get cancel => 'Откажите';

  @override
  String get discardVideoTitle => 'Желите ли да одбаците видео?';

  @override
  String get discardVideoContent =>
      'Конвертовани видео биће обрисан и неће бити сачуван.';

  @override
  String get keep => 'Задржите';

  @override
  String get discard => 'Одбаците';

  @override
  String get save => 'Сачувајте';

  @override
  String get saveVideoDialogTitle => 'Сачувајте видео';

  @override
  String get savedSuccess => 'Сачувано!';

  @override
  String get open => 'Отворите';

  @override
  String get openGallery => 'Отворите галерију';

  @override
  String get openVideo => 'Отворите видео';

  @override
  String get autoSaveTitle => 'Аутоматско чување видеа у галерији';

  @override
  String get autoSaveSubtitle =>
      'Видео-снимци се аутоматски чувају након конверзије.';

  @override
  String get videoCodecTitle => 'Видео-кодек';

  @override
  String get videoCodecSubtitle =>
      'Видео-кодек за конверзију у основном режиму';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC или AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 нуди најбољу компатибилност и обично брже конвертује снимке.\n\nH.265/HEVC може да направи мање датотеке уз сличан квалитет слике, али конверзија траје дуже. Старији уређаји и апликације можда неће моћи да их репродукују.\n\nAV1 је савремен кодек намењен прављењу мањих датотека. Старији уређаји и апликације често не могу да их репродукују.\n\nСви енкодери су уграђени у апликацију и не зависе од кодека инсталираних на уређају.';

  @override
  String get saveError =>
      'Грешка при чувању. Можда нема довољно слободног простора.';

  @override
  String get saveErrorOutOfMemory =>
      'Нема довољно радне меморије за чување ове датотеке. Покушајте са краћим снимком или нижим квалитетом.';

  @override
  String get conversionDone => 'Готово!';

  @override
  String conversionProgress(String percent) {
    return 'Конверзија: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Конверзија није успела: $error';
  }

  @override
  String get settingsTitle => 'Подешавања';

  @override
  String get licensesTitle => 'Лиценце';

  @override
  String get licensesSubtitle => 'Лиценце отвореног кода за ову апликацију';

  @override
  String get gplLicenseTitle => 'Текст лиценце GPL-3.0';

  @override
  String get sourceCodeTitle => 'Изворни код (GitHub)';

  @override
  String get privacyPolicyTitle => 'Политика приватности';

  @override
  String get adConsentTitle => 'Сагласност за огласе';

  @override
  String get imprintTitle => 'Подаци о издавачу';

  @override
  String get linkOpenError => 'Није могуће отворити везу.';

  @override
  String get muteTooltip => 'О уклањању звука';

  @override
  String get muteInfoContent =>
      'Потпуно уклања звук из конвертованог видеа.\n\nКорисно је, на пример, ако желите да уклоните позадинску буку или смањите величину датотеке.';

  @override
  String estimatedSize(String size) {
    return 'Процењена величина: $size MB';
  }

  @override
  String get convertButton => 'Конвертујте';

  @override
  String get crfLabel => 'Квалитет видеа (CRF)';

  @override
  String get crfInfoTitle => 'CRF — квалитет видеа';

  @override
  String get crfInfoContent =>
      '18 → готово без видљивог губитка квалитета\n23 → стандардно (добар однос квалитета и величине)\n28 → видљив губитак квалитета\n51 → најнижи квалитет\n\nПрепоручени опсег: 18–28\n\nH.265 са вредношћу 28 даје знатно мање датотеке уз нешто нижи квалитет него H.264 са вредношћу 23.';

  @override
  String get crfInfoContentWideScale =>
      '25 → готово без видљивог губитка квалитета\n30 → стандардно (добар однос квалитета и величине)\n38 → видљив губитак квалитета\n63 → најнижи квалитет\n\nПрепоручени опсег: 25–38\n\nVP9 и AV1 користе скалу 0–63. Иста вредност даје другачији квалитет него код H.264/H.265.';

  @override
  String get resolutionLabel => 'Резолуција';

  @override
  String get resolutionInfoTitle => 'Најчешће резолуције';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 ×  720 — HD\n 854 ×  480 — 480p\n 640 ×  360 — 360p\n 426 ×  240 — 240p\n\nАко оставите једно поље празно, његова вредност се израчунава тако да се задржи однос ширине и висине.';

  @override
  String get widthLabel => 'Ширина';

  @override
  String get heightLabel => 'Висина';

  @override
  String get emptyEqualsOriginal => 'Празно = изворно';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Број кадрова у секунди';

  @override
  String get fpsInfoContent =>
      'Изворно → задржава се број кадрова у секунди из оригинала\n24 → биоскопски стандард\n25 → PAL/ТВ стандард (Европа)\n30 → NTSC/ТВ, друштвене мреже\n60 → глаткији покрет, игре и спорт';

  @override
  String get audioBitrateLabel => 'Проток звука';

  @override
  String get silent => 'Без звука';

  @override
  String get audioBitrateInfoContent =>
      'Без звука → звук се изоставља\n64 kbps → говор и подкасти\n96 kbps → добар квалитет говора\n128 kbps → стандардни квалитет музике\n192 kbps → висок квалитет звука\n320 kbps → највиши квалитет за MP3';

  @override
  String get audioCodecLabel => 'Аудио-кодек';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → најбоља компатибилност и обично брже кодирање\nH.265 → мање датотеке уз сличан квалитет, спорије кодирање\nVP9 → ефикасан отворени кодек за WebM и MKV, спорије софтверско кодирање\nAV1 → савремен кодек за мање датотеке, искључиво софтверско кодирање\nXvid → старији MPEG-4 кодек за AVI и старије плејере\n\nПонуђени излазни формати зависе од изабране комбинације видео-кодека и аудио-кодека.';

  @override
  String get xvidLegacyLabel => 'Xvid (старији)';

  @override
  String get av1SlowHint =>
      'AV1 користи само софтверско кодирање и знатно је спорији од H.264/H.265.';

  @override
  String get av1HighResHint =>
      'Ако је резолуција већа од 720p, размислите о томе да је прво смањите.';

  @override
  String get audioCodecInfoContent =>
      'AAC → стандард за MP4, најбоља компатибилност\nMP3 → старији кодек у широкој употреби\nOpus → савремен и ефикасан, погодан за WebM и MKV\nAC3 → Dolby Digital, у понуди само за изворе са просторним звуком (≥ 3 канала)\nVorbis → отворени кодек за WebM и MKV\n\nНекомпатибилни излазни формати се аутоматски онемогућавају.';

  @override
  String get outputFormatLabel => 'Излазни формат';

  @override
  String get outputFormatInfoContent =>
      'MP4 → универзални формат с најбољом компатибилношћу\nMKV → флексибилан контејнер за све понуђене кодеке\nMOV → за рад у окружењу Apple/QuickTime\nAVI → старији формат који користи Xvid\nMPEG-TS → транспортни ток за ТВ и стримовање\nWebM → савремен веб-формат, користи VP9 уз Opus или Vorbis\n\nНекомпатибилни формати су засивљени. Када изаберете такав формат, апликација аутоматски поставља његов подразумевани видео-кодек и, по потреби, компатибилни аудио-кодек.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return 'Комбинацију $videoCodec + $audioCodec подржавају: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'Излазни формат је промењен у $format.';
  }

  @override
  String get orig => 'Изворно';

  @override
  String get resolutionExplainTitle => 'Шта значе ове резолуције?';

  @override
  String get resolutionExplainContent =>
      '360p  (640×360)   → веома мала датотека,\nрецимо за WhatsApp\n\n480p  (854×480)   → стандардна резолуција (SD)\n\n720p  (1280×720)  → HD, погодна за мобилне уређаје\n\n1080p (1920×1080) → Full HD, стандард за\nYouTube и ТВ\n\n„Висок“, „Средњи“ и „Низак“ означавају квалитет при истој резолуцији. Виши квалитет значи већу датотеку.';

  @override
  String get resolutionTooltip => 'О резолуцијама';

  @override
  String get trimArea => 'Опсег скраћивања';

  @override
  String trimStartLabel(String time) {
    return 'Почетак: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Крај: $time';
  }

  @override
  String get trimStartHere => 'Поставите почетак овде';

  @override
  String get trimEndHere => 'Поставите крај овде';

  @override
  String get trimNudgeEarlier => '0,1 s раније';

  @override
  String get trimNudgeLater => '0,1 s касније';

  @override
  String get adLoading => 'Учитавање огласа…';

  @override
  String get convertedPrefix => 'конвертовано_';

  @override
  String get removeAdsTitle => 'Уклоните огласе';

  @override
  String removeAdsSubtitle(String price) {
    return 'Једнократна куповина – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Без огласа ✓';

  @override
  String get removeAdsActiveSubtitle => 'Хвала вам на подршци!';

  @override
  String get restorePurchasesTitle => 'Обновите куповину';

  @override
  String get purchaseButton => 'Купите';

  @override
  String get purchaseError => 'Куповина није успела. Покушајте поново.';

  @override
  String get purchaseSuccess => 'Хвала! Огласи су искључени.';

  @override
  String get appName => 'Видео конвертор';

  @override
  String get audioOnly => 'Само звук';

  @override
  String get audioOnlyTooltip => 'О опцији „Само звук“';

  @override
  String get audioOnlyInfoContent =>
      'Из видеа се издваја само звучна трака, без слике.\n\nОсновни режим: MP3 са протоком од 192 kbps.\nНапредни режим: користе се кодек и проток из подешавања звука.\n\nТако можете, на пример, да сачувате музику или подкасте из видео-снимака.';

  @override
  String get aspectLocked => 'Однос страница је закључан';

  @override
  String get aspectUnlocked => 'Однос страница је откључан';

  @override
  String get cpuWarningTitle => 'Велика датотека';

  @override
  String get cpuWarningContent =>
      'Овај видео траје дуже од 5 минута. На старијим уређајима конверзија може да оптерети процесор. То је нормално.\n\nМожете да одложите телефон. Апликација ће наставити да ради у позадини.';

  @override
  String get cpuWarningCheckbox => 'Не приказујте поново';

  @override
  String get storageWarningTitle => 'Нема довољно простора';

  @override
  String storageWarningContent(String available, String required) {
    return 'На уређају је слободно само $available MB, а за конверзију треба око $required MB. Прво ослободите простор.';
  }

  @override
  String get feedbackTitle => 'Повратне информације и подршка';

  @override
  String get feedbackSubtitle =>
      'Пријавите грешку, пошаљите предлог или оставите коментар';

  @override
  String get feedbackCategoryLabel => 'Категорија';

  @override
  String get feedbackCategoryBug => 'Пријава грешке';

  @override
  String get feedbackCategoryFeature => 'Предлог функције';

  @override
  String get feedbackCategoryFeedback => 'Општи коментар';

  @override
  String get feedbackMessageHint => 'Опишите проблем или предлог…';

  @override
  String get feedbackSendButton => 'Пошаљите';

  @override
  String get notificationPermissionTitle => 'Конверзија у позадини';

  @override
  String get notificationPermissionContent =>
      'Дозволите обавештења да би се конверзија наставила док користите друге апликације. Без те дозволе апликација мора да остане отворена.';

  @override
  String get notificationPermissionNotNow => 'Не сада';

  @override
  String get notificationPermissionAllow => 'Дозволите';

  @override
  String get notificationPermissionDenied =>
      'Отворите „Подешавања“ и укључите обавештења да бисте могли да конвертујете у позадини.';

  @override
  String get notificationPermissionOpenSettings => 'Подешавања';

  @override
  String get backButton => 'Назад';

  @override
  String get appSettingsTitle => 'Подешавања апликације';

  @override
  String get appSettingsSubtitle => 'Аутоматско чување и приватност';

  @override
  String get openSourceTitle => 'Отворени код';

  @override
  String get openSourceSubtitle => 'Лиценце и изворни код';

  @override
  String get openSourceLicensesTitle => 'Лиценце отвореног кода';

  @override
  String get legalSectionTitle => 'Правне информације';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Режим кодирања';

  @override
  String get encodingModeCrf => 'Квалитет (CRF)';

  @override
  String get encodingModeBitrate => 'Проток';

  @override
  String get audioTrackLabel => 'Звучна трака';

  @override
  String get audioTrackAll => 'Све звучне траке';

  @override
  String get audioTrackDefault => 'Подразумевана трака';

  @override
  String get audioTrackInfoContent =>
      'Неки снимци садрже више звучних трака, на пример на различитим језицима. Изаберите коју желите да задржите.\n\nАко задржите све звучне траке, датотека постаје већа. Између њих можете да прелазите само у плејерима који то подржавају.\n\nПреглед можда репродукује другу звучну траку.';

  @override
  String get audioChannelsLabel => 'Звучни канали';

  @override
  String get audioChannelsInfoContent =>
      'Изворно → задржава се изворни распоред канала\nСтерео → 2.0 (по потреби се канали спајају)\nМоно → 1 канал (најмања датотека)\n5.1 → просторни звук са 6 канала (само ако га има у оригиналу)\n\nБрој канала може да се смањи (нпр. 5.1 → Стерео). Додавање канала није подржано.';

  @override
  String get audioChannelOriginal => 'Изворно';

  @override
  String get audioChannelStereo => 'Стерео';

  @override
  String get audioChannelMono => 'Моно';

  @override
  String get targetBitrateLabel => 'Циљни проток';

  @override
  String get targetBitrateInfoTitle => 'Циљни проток';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → јака компресија, погодно за апликације за размену порука\n4–8 Mbps → стандардни до добар квалитет за 1080p\n12 Mbps → висок квалитет за 1080p / низак квалитет за 4K\n20 Mbps → квалитет за стримовање у 4K\n\nЗа сопствену вредност додирните икону оловке (500–100000 kbps).\n\nЗа разлику од режима CRF, квалитет може да варира од сцене до сцене. Користите CRF за бољи квалитет при истој величини датотеке.';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 и AV1 постижу исти квалитет са отприлике половином наведеног протока.';

  @override
  String get rateAppTitle => 'Оцените апликацију';

  @override
  String get proHintTitle => 'Апликација без огласа';

  @override
  String get proHintBody =>
      'Једнократном куповином можете трајно да уклоните огласе из апликације.';

  @override
  String get proHintLater => 'Касније';

  @override
  String get restoreError =>
      'Куповине није могуће обновити. Play Store тренутно није доступан. Покушајте поново.';

  @override
  String get restoreNoPurchases => 'Нема претходних куповина.';

  @override
  String get hdrCodecSwitched =>
      'Ово је HDR видео. За њега се користи H.265 да би се сачувале боје.';

  @override
  String get themeTitle => 'Изглед';

  @override
  String get themeSubtitle => 'Користите системску, светлу или тамну тему';

  @override
  String get themeSystem => 'Системска';

  @override
  String get themeLight => 'Светла';

  @override
  String get themeDark => 'Тамна';

  @override
  String get targetBitrateEditTooltip => 'Унесите проток';

  @override
  String targetBitrateRangeHint(String range) {
    return 'Дозвољени опсег: $range';
  }

  @override
  String get hwEncoderTitle => 'Хардверски енкодер (брз)';

  @override
  String get hwEncoderSubtitle =>
      'Знатно је бржи, али му за исти квалитет треба отприлике двоструко већи проток. Доступан је само у режиму „Проток“.';

  @override
  String get hwEncoderHdrHint =>
      'Ово је HDR видео. Конвертоваће се софтверским енкодером да би се сачувао HDR.';

  @override
  String get hwEncoderFallback =>
      'Хардверски енкодер није успео. Конверзија се понавља софтверским енкодером.';

  @override
  String hwEncoderContainerHint(String format) {
    return 'Хардверски енкодер не подржава формат $format. За њега ће се користити софтверски енкодер.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Хардверски енкодер је искључен јер ради само у режиму „Проток“.';

  @override
  String get resolutionPresetLabel => 'Шаблон';

  @override
  String get resolutionOriginal => 'Изворна';

  @override
  String get resolutionCustom => 'Прилагођена';

  @override
  String get aspectRatioLabel => 'Однос страница';

  @override
  String get aspectOriginal => 'Изворни';

  @override
  String get aspectCustom => 'Прилагођени';

  @override
  String get fitModeLabel => 'Прилагођавање слике';

  @override
  String get fitPad => 'Траке';

  @override
  String get fitCrop => 'Исецање';

  @override
  String get fitStretch => 'Развлачење';

  @override
  String get fitModeInfoContent =>
      'Излазни видео има другачији однос страница од оригинала.\n\nТраке → види се цела слика, а црне траке попуњавају празан простор\nИсецање → задржава се средишњи део слике, а ивице се одсецају\nРазвлачење → слика се развлачи да попуни цео кадар';

  @override
  String get deleteOriginal => 'Обришите оригинал';

  @override
  String get originalTrashed =>
      'Оригинал је премештен у корпу. Одатле можете да га вратите.';

  @override
  String get originalTrashFailed => 'Оригинал није обрисан.';

  @override
  String get burnInSubtitlesLabel => 'Додавање титлова';

  @override
  String get burnInSubtitlesInfoContent =>
      'Трајни: Титлови постају део слике. Виде се у сваком плејеру и не могу накнадно да се искључе. Ако видео остане у HDR формату, титлови могу да изгледају веома светло.\n\nЗасебна трака: Титлове можете да укључите или искључите у плејеру. Не приказују их сви плејери и често се губе при дељењу видеа. Ова опција није доступна за AVI и MPEG-TS.\n\nПодржане су датотеке SRT и ASS. Форматирање и положај ASS титлова у потпуности се задржавају када су титлови трајни или је излазни формат MKV. Остали формати задржавају само део форматирања, а положај се губи.';

  @override
  String get subtitleModeBurnIn => 'Трајни';

  @override
  String get subtitleModeTrack => 'Засебна трака';

  @override
  String get subtitleTrackEmpty => 'У изабраном делу видеа нема титлова.';

  @override
  String get sharedVideoBusy =>
      'Сачекајте да се текућа конверзија заврши, па поново поделите видео.';

  @override
  String get burnInSubtitlesSelect => 'Изаберите SRT или ASS';

  @override
  String get burnInSubtitlesRemove => 'Уклоните датотеку са титловима';

  @override
  String get burnInSubtitlesUnsupported => 'Изаберите .srt или .ass датотеку.';

  @override
  String get burnInSubtitlesInvalid =>
      'Датотека са титловима не може да се прочита или не садржи исправне титлове.';

  @override
  String get burnInSubtitlesMissing =>
      'Датотека са титловима више није доступна. Изаберите је поново.';

  @override
  String get subtitleTextSizeLabel => 'Величина текста';

  @override
  String get subtitleTextSizeSmall => 'Мала';

  @override
  String get subtitleTextSizeMedium => 'Средња';

  @override
  String get subtitleTextSizeLarge => 'Велика';

  @override
  String get subtitlePositionLabel => 'Положај';

  @override
  String get subtitlePositionBottom => 'Доле';

  @override
  String get subtitlePositionTop => 'Горе';

  @override
  String get subtitleBackgroundTitle => 'Сива позадина';

  @override
  String batchSummary(int count, String duration) {
    return 'Видео-снимци: $count · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'Скраћивање и додавање титлова доступни су када изаберете само један видео.';

  @override
  String batchUnreadable(int count) {
    return 'Неки снимци нису додати јер нису могли да се прочитају ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'Додати су снимци с почетка списка, до ограничења од $max.';
  }

  @override
  String get batchRemoveVideo => 'Уклоните';

  @override
  String get batchAudioFolderTitle => 'Чување аудио-датотека';

  @override
  String get batchAudioFolderContent =>
      'Изаберите фасциклу за аудио-датотеке. У њој ће бити сачуване све датотеке из ове групе.';

  @override
  String get batchChooseFolder => 'Изаберите фасциклу';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Видео $current од $total';
  }

  @override
  String get batchSkipVideo => 'Прескочите';

  @override
  String get batchCancelContent => 'Већ сачувани снимци остају на уређају.';

  @override
  String get batchStatusWaiting => 'На чекању';

  @override
  String get batchStatusSaved => 'Сачувано';

  @override
  String get batchStatusFailed => 'Неуспело';

  @override
  String get batchStatusSkipped => 'Прескочено';

  @override
  String batchResult(int saved, int total) {
    return 'Сачувано: $saved од $total';
  }

  @override
  String get batchDeleteOriginals => 'Обришите оригинале';

  @override
  String get batchOriginalsTrashed =>
      'Оригинали су премештени у корпу. Одатле можете да их вратите.';

  @override
  String get batchStatusNoAudio => 'Без звука';

  @override
  String get noAudioTrack => 'Овај видео нема звучну траку.';

  @override
  String get batchNoAudioTracks => 'Ниједан од ових снимака нема звучну траку.';

  @override
  String get welcomeTitle => 'Добро дошли у апликацију „Видео конвертор“';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'Додирните „$selectButton“, одаберите квалитет, па додирните „$convertButton“. Све се обавља на телефону и снимци се не отпремају.';
  }

  @override
  String get welcomeDiscover => 'Шта још можете';

  @override
  String get welcomeBatchTitle => 'Више снимака одједном';

  @override
  String get welcomeBatchDescription =>
      'При избору означите више снимака. Конвертоваће се редом, са истим подешавањима.';

  @override
  String get welcomeShareTitle => 'Директно из галерије';

  @override
  String get welcomeShareDescription =>
      'Отворите видео у галерији, додирните „Дели“ и изаберите „Видео конвертор“.';

  @override
  String get welcomeExpertTitle => 'Напредни режим';

  @override
  String get welcomeExpertDescription =>
      'Сами изаберите кодек, формат, резолуцију и проток. Можете и да додате титлове.';

  @override
  String get welcomeOutro => 'Уживајте у конвертовању!';

  @override
  String get welcomeStart => 'Почнимо';

  @override
  String get presetLabel => 'Шаблон';

  @override
  String get presetDefault => 'Стандардно';

  @override
  String get presetModified => 'Шаблон (измењен)';

  @override
  String get presetNew => 'Нови шаблон';

  @override
  String get presetSave => 'Сачувајте шаблон';

  @override
  String get presetName => 'Назив';

  @override
  String get presetSaveHint =>
      'Датотека са титловима и опсег скраћивања не чувају се у шаблону.';

  @override
  String get presetNameTaken => 'Тај назив је већ у употреби.';

  @override
  String presetOverwriteContent(String name) {
    return 'Шаблон „$name“ већ постоји. Желите ли да га замените?';
  }

  @override
  String get presetOverwrite => 'Замените';

  @override
  String get presetRename => 'Преименујте шаблон';

  @override
  String get presetDelete => 'Обришите шаблон';

  @override
  String presetDeleteContent(String name) {
    return 'Желите ли да обришете шаблон „$name“?';
  }

  @override
  String presetSaved(String name) {
    return 'Шаблон „$name“ је сачуван.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'Титлови постају трајни део слике. Виде се у сваком плејеру и не могу накнадно да се искључе.\n\nПодржане су датотеке SRT и ASS. У режиму „Напредни“ доступне су опције „Величина текста“, „Положај“ и „Засебна трака“ за титлове.';

  @override
  String get streamCopyLabel => 'Оригинал (копија)';

  @override
  String get streamCopyInfoContent =>
      'Оригинал (копија) преноси траку без измена и поновног кодирања. Поступак је веома брз и нема губитка квалитета, али се величина датотеке не смањује. Формати који не подржавају тај кодек нису доступни.';

  @override
  String get streamCopyVideoUse =>
      'Корисно ако желите да конвертујете звук, а да слика остане иста.';

  @override
  String get streamCopyAudioUse =>
      'Препоручује се ако желите да конвертујете слику, а да звук остане исти.';

  @override
  String get streamCopyVideoHint =>
      'Видео се копира без измена. Квалитет, резолуција и број кадрова у секунди остају као у оригиналу.';

  @override
  String streamCopyStartHint(String time) {
    return 'Копирани видео може почети само од кључног кадра. Почеће на $time.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return 'Формат $format не подржава титлове при копирању видеа. Изаберите други формат или уклоните титлове.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Снимци који ће се поново кодирати јер копирање није могуће: $count';
  }
}
