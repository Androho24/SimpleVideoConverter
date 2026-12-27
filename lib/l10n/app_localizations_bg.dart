// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get qualityLabel => 'Качество';

  @override
  String get quality2160pHigh => '2160p високо';

  @override
  String get quality2160pMedium => '2160p средно';

  @override
  String get quality2160pLow => '2160p ниско';

  @override
  String get quality2160pVeryLow => '2160p много ниско';

  @override
  String get quality1440pHigh => '1440p високо';

  @override
  String get quality1440pMedium => '1440p средно';

  @override
  String get quality1440pLow => '1440p ниско';

  @override
  String get quality1440pVeryLow => '1440p много ниско';

  @override
  String get quality1080pHigh => '1080p високо';

  @override
  String get quality1080pMedium => '1080p средно';

  @override
  String get quality1080pLow => '1080p ниско';

  @override
  String get quality1080pVeryLow => '1080p много ниско';

  @override
  String get quality720pHigh => '720p високо';

  @override
  String get quality720pMedium => '720p средно';

  @override
  String get quality720pLow => '720p ниско';

  @override
  String get quality720pVeryLow => '720p много ниско';

  @override
  String get quality480pHigh => '480p високо';

  @override
  String get quality480pMedium => '480p средно';

  @override
  String get quality480pLow => '480p ниско';

  @override
  String get quality480pVeryLow => '480p много ниско';

  @override
  String get quality360pHigh => '360p високо';

  @override
  String get quality360pMedium => '360p средно';

  @override
  String get quality360pLow => '360p ниско';

  @override
  String get quality360pVeryLow => '360p много ниско';

  @override
  String get mute => 'Заглушаване';

  @override
  String get ok => 'OK';

  @override
  String get selectVideo => 'Избор на видео';

  @override
  String get videoLoading => 'Зареждане на видеото…';

  @override
  String get modeNormal => 'Нормален';

  @override
  String get modeExpert => 'Експертен';

  @override
  String get invalidVideoFile => 'Моля, изберете валиден видеофайл.';

  @override
  String sharedVideoReadError(String button) {
    return 'Споделеното видео не можа да бъде прочетено. Отворете го в приложението чрез „$button“.';
  }

  @override
  String get fileLoadError =>
      'Видеото не можа да бъде прочетено. Копирайте го във вътрешната памет на устройството и опитайте отново.';

  @override
  String get errorDetails => 'Подробности';

  @override
  String get previewNotAvailable =>
      'Прегледът не е наличен. Видеото все пак може да бъде конвертирано.';

  @override
  String get previewNotAvailableLabel =>
      'Прегледът не е наличен\n(Резолюцията е твърде висока за това устройство)';

  @override
  String get noVideoLoaded => 'Моля, първо заредете видео.';

  @override
  String get cancelConversionTitle => 'Прекъсване на конвертирането?';

  @override
  String get cancelConversionContent =>
      'Напредъкът на конвертирането ще бъде загубен.';

  @override
  String get continueConversion => 'Продължаване';

  @override
  String get cancel => 'Отказ';

  @override
  String get discardVideoTitle => 'Отхвърляне на видеото?';

  @override
  String get discardVideoContent =>
      'Конвертираното видео ще бъде изтрито и няма да бъде запазено.';

  @override
  String get keep => 'Задържане';

  @override
  String get discard => 'Отхвърляне';

  @override
  String get save => 'Запазване';

  @override
  String get saveVideoDialogTitle => 'Запазване на видеото';

  @override
  String get savedSuccess => 'Запазено!';

  @override
  String get open => 'Отваряне';

  @override
  String get openGallery => 'Галерия';

  @override
  String get openVideo => 'Към видеото';

  @override
  String get autoSaveTitle => 'Автоматично запазване в галерията';

  @override
  String get autoSaveSubtitle =>
      'Видеата се запазват автоматично след конвертиране.';

  @override
  String get videoCodecTitle => 'Видеокодек';

  @override
  String get videoCodecSubtitle =>
      'Видеокодек за конвертиране в нормален режим';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC или AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 предлага най-добрата съвместимост и обикновено конвертира по-бързо.\n\nH.265/HEVC може да създава по-малки файлове при сравнимо качество на картината, но конвертирането отнема повече време. По-стари устройства или приложения може да не успеят да възпроизведат резултата.\n\nAV1 е модерен кодек, създаден за малки файлове. По-стари устройства и приложения често не могат да възпроизведат резултата.\n\nВсички енкодери са включени в приложението и не зависят от инсталираните на устройството кодеци.';

  @override
  String get saveError =>
      'Грешка при запазването. Възможно е да няма достатъчно свободно място.';

  @override
  String get saveErrorOutOfMemory =>
      'Няма достатъчно оперативна памет за запазване на файла. Опитайте с по-кратък клип или по-ниско качество.';

  @override
  String get conversionDone => 'Готово!';

  @override
  String conversionProgress(String percent) {
    return 'Конвертиране: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Неуспешно конвертиране: $error';
  }

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get licensesTitle => 'Лицензи';

  @override
  String get licensesSubtitle =>
      'Лицензи за софтуера с отворен код в приложението';

  @override
  String get gplLicenseTitle => 'Текст на лиценза GPL-3.0';

  @override
  String get sourceCodeTitle => 'Изходен код (GitHub)';

  @override
  String get privacyPolicyTitle => 'Политика за поверителност';

  @override
  String get adConsentTitle => 'Настройки за поверителност';

  @override
  String get imprintTitle => 'Данни за издателя';

  @override
  String get linkOpenError => 'Връзката не можа да бъде отворена.';

  @override
  String get muteTooltip => 'За заглушаването';

  @override
  String get muteInfoContent =>
      'Премахва напълно звука от конвертираното видео.\n\nПолезно например за премахване на фонов шум или намаляване на размера на файла.';

  @override
  String estimatedSize(String size) {
    return 'Приблизителен размер: $size MB';
  }

  @override
  String get convertButton => 'Конвертиране';

  @override
  String get crfLabel => 'Качество на видеото (CRF)';

  @override
  String get crfInfoTitle => 'CRF — Качество на видеото';

  @override
  String get crfInfoContent =>
      '18 → визуално почти без загуби\n23 → стандартно (добър баланс)\n28 → видима загуба на качество\n51 → най-ниско качество\n\nПрепоръчително: 18–28\n\nH.265: 28 дава значително по-малки файлове при леко по-ниско качество от H.264 при 23.';

  @override
  String get crfInfoContentWideScale =>
      '25 → визуално почти без загуби\n30 → стандартно (добър баланс)\n38 → видима загуба на качество\n63 → най-ниско качество\n\nПрепоръчително: 25–38\n\nVP9 и AV1 използват скала 0–63: същата стойност съответства на различно качество в сравнение с H.264/H.265.';

  @override
  String get resolutionLabel => 'Резолюция';

  @override
  String get resolutionInfoTitle => 'Често срещани резолюции';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 ×  720 — HD\n 854 ×  480 — 480p\n 640 ×  360 — 360p\n 426 ×  240 — 240p\n\nСъвет: Оставете едното поле празно = другото ще се изчисли пропорционално.';

  @override
  String get widthLabel => 'Ширина';

  @override
  String get heightLabel => 'Височина';

  @override
  String get emptyEqualsOriginal => 'Празно = Оригинал';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Кадри в секунда';

  @override
  String get fpsInfoContent =>
      'Ориг. → Запазване на FPS на оригиналното видео\n24    → Стандарт за киното\n25    → PAL/ТВ стандарт (Европа)\n30    → NTSC/ТВ, социални мрежи\n60    → Плавно движение, игри, спорт';

  @override
  String get audioBitrateLabel => 'Битрейт на звука';

  @override
  String get silent => 'Без звук';

  @override
  String get audioBitrateInfoContent =>
      'Без звук → без аудио\n64 kbps  → говор, подкасти\n96 kbps  → добро качество на говора\n128 kbps → музика (стандартно)\n192 kbps → високо качество на звука\n320 kbps → максимално качество за MP3';

  @override
  String get audioCodecLabel => 'Аудиокодек';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → най-добра съвместимост и обикновено по-бързо кодиране\nH.265 → по-малки файлове при сравнимо качество, по-бавно кодиране\nVP9 → ефективен отворен кодек за WebM и MKV, по-бавно софтуерно кодиране\nAV1 → модерен кодек за малки файлове, само софтуерно кодиране\nXvid → по-стар MPEG-4 кодек за AVI и по-стари плейъри\n\nНаличните изходни формати по-долу се активират според избрания видео- и аудиокодек.';

  @override
  String get xvidLegacyLabel => 'Xvid (по-стар)';

  @override
  String get av1SlowHint =>
      'AV1 използва само софтуерно кодиране и е значително по-бавен от H.264/H.265.';

  @override
  String get av1HighResHint =>
      'При резолюции над 720p е добре първо да намалите резолюцията.';

  @override
  String get audioCodecInfoContent =>
      'AAC → стандарт за MP4, най-добра съвместимост\nMP3 → широко разпространен по-стар кодек\nOpus → модерен и ефективен, идеален за WebM и MKV\nAC3 → Dolby Digital, показва се само при източници със съраунд звук (≥ 3 канала)\nVorbis → отворен кодек за WebM и MKV\n\nНесъвместимите изходни формати се деактивират автоматично.';

  @override
  String get outputFormatLabel => 'Изходен формат';

  @override
  String get outputFormatInfoContent =>
      'MP4 → универсален, най-добра съвместимост\nMKV → гъвкав контейнер за всички предлагани кодеци\nMOV → работни процеси на Apple/QuickTime\nAVI → по-стар формат с Xvid\nMPEG-TS → транспортен поток за телевизия и стрийминг\nWebM → модерен уеб формат с VP9 и Opus или Vorbis\n\nНесъвместимите формати са затъмнени. Избирането на такъв формат автоматично задава видеокодека му по подразбиране и, при нужда, съвместим аудиокодек.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '$videoCodec + $audioCodec се поддържа от: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'Изходният формат беше сменен на $format.';
  }

  @override
  String get orig => 'Ориг.';

  @override
  String get resolutionExplainTitle => 'Какво означават резолюциите?';

  @override
  String get resolutionExplainContent =>
      '360p  (640×360)   → много малък файл,\nнапр. за WhatsApp\n\n480p  (854×480)   → стандартна резолюция (SD)\n\n720p  (1280×720)  → HD, подходящо за мобилни устройства\n\n1080p (1920×1080) → Full HD, стандарт за\n                          YouTube и телевизия\n\nОзначенията „високо“, „средно“ и „ниско“ показват качеството при една и съща резолюция. По-високото качество означава по-голям файл.';

  @override
  String get resolutionTooltip => 'Обяснение на резолюциите';

  @override
  String get trimArea => 'Интервал за скъсяване';

  @override
  String trimStartLabel(String time) {
    return 'Начало: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Край: $time';
  }

  @override
  String get trimStartHere => 'Начало тук';

  @override
  String get trimEndHere => 'Край тук';

  @override
  String get trimNudgeEarlier => '0,1 с по-рано';

  @override
  String get trimNudgeLater => '0,1 с по-късно';

  @override
  String get adLoading => 'Зареждане на реклама…';

  @override
  String get convertedPrefix => 'конвертирано_';

  @override
  String get removeAdsTitle => 'Премахване на рекламите';

  @override
  String removeAdsSubtitle(String price) {
    return 'Еднократна покупка – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Без реклами ✓';

  @override
  String get removeAdsActiveSubtitle => 'Благодарим ви за подкрепата!';

  @override
  String get restorePurchasesTitle => 'Възстановяване на покупката';

  @override
  String get purchaseButton => 'Купуване';

  @override
  String get purchaseError => 'Неуспешна покупка. Моля, опитайте отново.';

  @override
  String get purchaseSuccess => 'Благодарим! Рекламите са изключени.';

  @override
  String get appName => 'Видео конвертор';

  @override
  String get audioOnly => 'Само аудио';

  @override
  String get audioOnlyTooltip => 'За режима „Само аудио“';

  @override
  String get audioOnlyInfoContent =>
      'Извлича само аудиопътеката от видеото — без картина.\n\nНормален режим: MP3 със 192 kbps.\nЕкспертен режим: кодек и битрейт от настройките за аудио.\n\nПолезно например за запазване на музика или подкасти от видеа.';

  @override
  String get aspectLocked => 'Съотношението на страните е заключено';

  @override
  String get aspectUnlocked => 'Съотношението на страните е отключено';

  @override
  String get cpuWarningTitle => 'Голям файл';

  @override
  String get cpuWarningContent =>
      'Това видео е по-дълго от 5 минути. На по-стари устройства конвертирането може да доведе до високо натоварване на процесора — това е нормално.\n\nМожете просто да оставите телефона настрана; приложението ще продължи да работи във фонов режим.';

  @override
  String get cpuWarningCheckbox => 'Не показвайте отново';

  @override
  String get storageWarningTitle => 'Няма достатъчно място';

  @override
  String storageWarningContent(String available, String required) {
    return 'Устройството ви има само $available MB свободно място. Конвертирането изисква приблизително $required MB. Моля, първо освободете място.';
  }

  @override
  String get feedbackTitle => 'Отзиви и поддръжка';

  @override
  String get feedbackSubtitle =>
      'Изпращане на сигнали за грешки, предложения или отзиви';

  @override
  String get feedbackCategoryLabel => 'Категория';

  @override
  String get feedbackCategoryBug => 'Докладване на грешка';

  @override
  String get feedbackCategoryFeature => 'Предложение за функция';

  @override
  String get feedbackCategoryFeedback => 'Общ отзив';

  @override
  String get feedbackMessageHint => 'Опишете проблема си…';

  @override
  String get feedbackSendButton => 'Изпращане';

  @override
  String get notificationPermissionTitle => 'Конвертиране във фонов режим';

  @override
  String get notificationPermissionContent =>
      'Разрешете известията, за да може конвертирането да продължи, докато използвате други приложения. Без това приложението трябва да остане отворено.';

  @override
  String get notificationPermissionNotNow => 'Не сега';

  @override
  String get notificationPermissionAllow => 'Разрешаване';

  @override
  String get notificationPermissionDenied =>
      'Включете известията в Настройки, за да конвертирате във фонов режим.';

  @override
  String get notificationPermissionOpenSettings => 'Настройки';

  @override
  String get backButton => 'Назад';

  @override
  String get appSettingsTitle => 'Настройки на приложението';

  @override
  String get appSettingsSubtitle => 'Автоматично запазване и поверителност';

  @override
  String get openSourceTitle => 'Отворен код';

  @override
  String get openSourceSubtitle => 'Лицензи и изходен код';

  @override
  String get openSourceLicensesTitle => 'Лицензи за софтуер с отворен код';

  @override
  String get legalSectionTitle => 'Правна информация';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Режим на кодиране';

  @override
  String get encodingModeCrf => 'Качество (CRF)';

  @override
  String get encodingModeBitrate => 'Битрейт';

  @override
  String get audioTrackLabel => 'Аудиопътека';

  @override
  String get audioTrackAll => 'Всички аудиопътеки';

  @override
  String get audioTrackDefault => 'Пътека по подразбиране';

  @override
  String get audioTrackInfoContent =>
      'Някои видеа съдържат няколко аудиопътеки, например на различни езици. Изберете коя да се запази.\n\nАко запазите всички аудиопътеки, файлът става по-голям. Можете да превключвате между тях само в плейъри, които го поддържат.\n\nПрегледът може да възпроизвежда друга аудиопътека.';

  @override
  String get audioChannelsLabel => 'Аудиоканали';

  @override
  String get audioChannelsInfoContent =>
      'Оригинал → запазване на подредбата на каналите на източника\nСтерео → 2.0 (намаляване на каналите при нужда)\nМоно → 1 канал (най-малък файл)\n5.1 → 6-канален съраунд (само при източници със съраунд звук)\n\nПоддържа се намаляване на каналите (напр. 5.1 → Стерео). Увеличаване на броя канали не се предлага.';

  @override
  String get audioChannelOriginal => 'Оригинал';

  @override
  String get audioChannelStereo => 'Стерео';

  @override
  String get audioChannelMono => 'Моно';

  @override
  String get targetBitrateLabel => 'Целеви битрейт';

  @override
  String get targetBitrateInfoTitle => 'Целеви битрейт';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → силна компресия, за чат приложения\n4–8 Mbps → стандартно/добро качество при 1080p\n12 Mbps → високо качество при 1080p / ниско качество при 4K\n20 Mbps → качество за 4K стрийминг\n\nСобствена стойност: чрез иконата с молив (500–100000 kbps)\n\nЗа разлика от CRF, качеството може да варира според сцената. Използвайте CRF за по-добри резултати при същия размер на файла.';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 и AV1 постигат същото качество с около половината от тези битрейти.';

  @override
  String get rateAppTitle => 'Оценете приложението';

  @override
  String get proHintTitle => 'Използване без реклами';

  @override
  String get proHintBody =>
      'С еднократна покупка можете да премахнете рекламите в приложението завинаги.';

  @override
  String get proHintLater => 'По-късно';

  @override
  String get restoreError =>
      'Покупките не можаха да бъдат възстановени. Play Store в момента не е достъпен — моля, опитайте отново.';

  @override
  String get restoreNoPurchases => 'Не са намерени предишни покупки.';

  @override
  String get hdrCodecSwitched =>
      'Открито е HDR видео — за това видео се използва H.265, за да се запазят цветовете.';

  @override
  String get themeTitle => 'Външен вид';

  @override
  String get themeSubtitle =>
      'Използвайте системната настройка или изберете светъл или тъмен режим';

  @override
  String get themeSystem => 'Системен';

  @override
  String get themeLight => 'Светъл';

  @override
  String get themeDark => 'Тъмен';

  @override
  String get targetBitrateEditTooltip => 'Въвеждане на битрейт';

  @override
  String targetBitrateRangeHint(String range) {
    return 'Позволен диапазон: $range';
  }

  @override
  String get hwEncoderTitle => 'Хардуерен енкодер (бърз)';

  @override
  String get hwEncoderSubtitle =>
      'Значително по-бърз, но изисква около двойно по-висок битрейт за същото качество. Само в режим на битрейт.';

  @override
  String get hwEncoderHdrHint =>
      'HDR видео — ще бъде конвертирано със софтуерния енкодер, за да се запази HDR.';

  @override
  String get hwEncoderFallback =>
      'Грешка в хардуерния енкодер — конвертирането продължава със софтуерния енкодер.';

  @override
  String hwEncoderContainerHint(String format) {
    return '$format не се поддържа от хардуерния енкодер — видеото ще бъде конвертирано в този формат със софтуерния енкодер.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Хардуерният енкодер беше изключен — той поддържа само режим на битрейт.';

  @override
  String get resolutionPresetLabel => 'Шаблон';

  @override
  String get resolutionOriginal => 'Оригинал';

  @override
  String get resolutionCustom => 'По избор';

  @override
  String get aspectRatioLabel => 'Пропорции';

  @override
  String get aspectOriginal => 'Оригинал';

  @override
  String get aspectCustom => 'По избор';

  @override
  String get fitModeLabel => 'Напасване';

  @override
  String get fitPad => 'Ленти';

  @override
  String get fitCrop => 'Изрязване';

  @override
  String get fitStretch => 'Разтягане';

  @override
  String get fitModeInfoContent =>
      'Изходното видео има различно съотношение на страните от оригинала.\n\nЛенти → цялата картина остава видима, черни ленти запълват останалото\nИзрязване → централната част на картината остава, краищата се изрязват\nРазтягане → картината се деформира, за да запълни кадъра';

  @override
  String get deleteOriginal => 'Изтриване на оригинала';

  @override
  String get originalTrashed =>
      'Оригиналът е преместен в кошчето — можете да го възстановите оттам.';

  @override
  String get originalTrashFailed => 'Оригиналът не можа да бъде изтрит.';

  @override
  String get burnInSubtitlesLabel => 'Добавяне на субтитри';

  @override
  String get burnInSubtitlesInfoContent =>
      'Постоянни: Субтитрите се вграждат директно в картината на видеото. Те се виждат във всеки плейър и не могат да бъдат изключени по-късно. При видеа, които остават в HDR, може да изглеждат много ярки.\n\nПревключваеми: Субтитрите се добавят като отделна пътека, която може да се включва и изключва в плейъра. Не всеки плейър ги показва и често се губят при споделяне на видеото. Не е налично за AVI и MPEG-TS.\n\nПоддържа SRT и ASS файлове. Оформлението и позициите в ASS се запазват напълно при „Постоянни“ и в MKV файлове. Другите формати запазват само част от оформлението и не запазват позициите.';

  @override
  String get subtitleModeBurnIn => 'Постоянни';

  @override
  String get subtitleModeTrack => 'Превключваеми';

  @override
  String get subtitleTrackEmpty => 'В избраната част от видеото няма субтитри.';

  @override
  String get sharedVideoBusy =>
      'Моля, първо завършете текущото конвертиране, след което споделете видеото отново.';

  @override
  String get burnInSubtitlesSelect => 'Избор на SRT или ASS файл';

  @override
  String get burnInSubtitlesRemove => 'Премахване на файла със субтитри';

  @override
  String get burnInSubtitlesUnsupported => 'Моля, изберете .srt или .ass файл.';

  @override
  String get burnInSubtitlesInvalid =>
      'Този файл със субтитри не можа да бъде прочетен или не съдържа валидни субтитри.';

  @override
  String get burnInSubtitlesMissing =>
      'Файлът със субтитри вече не е наличен. Моля, изберете го отново.';

  @override
  String get subtitleTextSizeLabel => 'Размер на текста';

  @override
  String get subtitleTextSizeSmall => 'Малък';

  @override
  String get subtitleTextSizeMedium => 'Среден';

  @override
  String get subtitleTextSizeLarge => 'Голям';

  @override
  String get subtitlePositionLabel => 'Позиция';

  @override
  String get subtitlePositionBottom => 'Долу';

  @override
  String get subtitlePositionTop => 'Горе';

  @override
  String get subtitleBackgroundTitle => 'Сив фон';

  @override
  String batchSummary(int count, String duration) {
    return '$count видеа · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'Скъсяването и субтитрите са налични само при избор на едно видео.';

  @override
  String batchUnreadable(int count) {
    return 'Някои видеа не можаха да бъдат прочетени и бяха пропуснати ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'Бяха добавени само първите $max видеа.';
  }

  @override
  String get batchRemoveVideo => 'Премахване';

  @override
  String get batchAudioFolderTitle => 'Запазване на аудиофайлове';

  @override
  String get batchAudioFolderContent =>
      'Изберете папка за аудиофайловете. Всички файлове от тази група ще бъдат запазени там.';

  @override
  String get batchChooseFolder => 'Избор на папка';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Видео $current от $total';
  }

  @override
  String get batchSkipVideo => 'Пропускане';

  @override
  String get batchCancelContent => 'Вече завършените видеа остават запазени.';

  @override
  String get batchStatusWaiting => 'Изчаква';

  @override
  String get batchStatusSaved => 'Запазено';

  @override
  String get batchStatusFailed => 'Неуспешно';

  @override
  String get batchStatusSkipped => 'Пропуснато';

  @override
  String batchResult(int saved, int total) {
    return 'Запазени $saved от $total';
  }

  @override
  String get batchDeleteOriginals => 'Изтриване на оригиналите';

  @override
  String get batchOriginalsTrashed =>
      'Оригиналите са преместени в кошчето — можете да ги възстановите оттам.';

  @override
  String get batchStatusNoAudio => 'Без звук';

  @override
  String get noAudioTrack => 'Това видео няма аудиопътека.';

  @override
  String get batchNoAudioTracks => 'Никое от тези видеа няма аудиопътека.';

  @override
  String get welcomeTitle => 'Добре дошли във Видео конвертор';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'Докоснете „$selectButton“, изберете качество и след това докоснете „$convertButton“. Всичко се извършва директно на телефона ви — видеата не се качват никъде.';
  }

  @override
  String get welcomeDiscover => 'Открийте още';

  @override
  String get welcomeBatchTitle => 'Няколко видеа наведнъж';

  @override
  String get welcomeBatchDescription =>
      'Маркирайте няколко видеа при избора. Те се конвертират едно след друго със същите настройки.';

  @override
  String get welcomeShareTitle => 'Директно от галерията ви';

  @override
  String get welcomeShareDescription =>
      'Докоснете „Споделяне“ за видеото в галерията и изберете „Видео конвертор“.';

  @override
  String get welcomeExpertTitle => 'Експертен режим';

  @override
  String get welcomeExpertDescription =>
      'Изберете сами кодека, формата, резолюцията и битрейта и добавете субтитри.';

  @override
  String get welcomeOutro => 'Приятно конвертиране!';

  @override
  String get welcomeStart => 'Да започваме';

  @override
  String get presetLabel => 'Шаблон';

  @override
  String get presetDefault => 'По подразбиране';

  @override
  String get presetModified => 'Шаблон (променен)';

  @override
  String get presetNew => 'Нов шаблон';

  @override
  String get presetSave => 'Запазване на шаблона';

  @override
  String get presetName => 'Име';

  @override
  String get presetSaveHint =>
      'Файлът със субтитри и интервалът за скъсяване не се запазват.';

  @override
  String get presetNameTaken => 'Това име вече се използва.';

  @override
  String presetOverwriteContent(String name) {
    return '„$name“ вече съществува. Да се презапише ли?';
  }

  @override
  String get presetOverwrite => 'Презаписване';

  @override
  String get presetRename => 'Преименуване на шаблона';

  @override
  String get presetDelete => 'Изтриване на шаблона';

  @override
  String presetDeleteContent(String name) {
    return 'Да се изтрие ли шаблонът „$name“?';
  }

  @override
  String presetSaved(String name) {
    return 'Шаблонът „$name“ е запазен.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'Субтитрите се вграждат постоянно в картината. Те се виждат във всеки плейър и не могат да бъдат изключени по-късно.\n\nПоддържа SRT и ASS файлове. В режим „Експертен“ са налични настройките „Размер на текста“ и „Позиция“, както и опцията „Превключваеми“ за субтитрите.';

  @override
  String get streamCopyLabel => 'Оригинал (копиране)';

  @override
  String get streamCopyInfoContent =>
      'Оригинал (копиране) запазва пътеката такава, каквато е, без прекодиране. Това е много бързо и без загуба на качество, но и файлът не става по-малък. Форматите, които не могат да поддържат кодека, са деактивирани.';

  @override
  String get streamCopyVideoUse =>
      'Полезно, ако искате да конвертирате само звука, а картината да остане непроменена.';

  @override
  String get streamCopyAudioUse =>
      'Препоръчително, ако искате да конвертирате само видеото, а звукът да остане непроменен.';

  @override
  String get streamCopyVideoHint =>
      'Видеото се копира непроменено. Качеството, резолюцията и честотата на кадрите остават като в оригинала.';

  @override
  String streamCopyStartHint(String time) {
    return 'Копирано видео може да започне само от ключов кадър. То ще започне от $time.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return '$format не може да съдържа субтитри при копиране на видеото. Изберете друг формат или премахнете субтитрите.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Видеа, които не могат да се копират и ще бъдат прекодирани: $count';
  }
}
