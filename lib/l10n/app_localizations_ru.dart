// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get qualityLabel => 'Качество';

  @override
  String get quality2160pHigh => '2160p Высокое';

  @override
  String get quality2160pMedium => '2160p Среднее';

  @override
  String get quality2160pLow => '2160p Низкое';

  @override
  String get quality2160pVeryLow => '2160p Очень низкое';

  @override
  String get quality1440pHigh => '1440p Высокое';

  @override
  String get quality1440pMedium => '1440p Среднее';

  @override
  String get quality1440pLow => '1440p Низкое';

  @override
  String get quality1440pVeryLow => '1440p Очень низкое';

  @override
  String get quality1080pHigh => '1080p Высокое';

  @override
  String get quality1080pMedium => '1080p Среднее';

  @override
  String get quality1080pLow => '1080p Низкое';

  @override
  String get quality1080pVeryLow => '1080p Очень низкое';

  @override
  String get quality720pHigh => '720p Высокое';

  @override
  String get quality720pMedium => '720p Среднее';

  @override
  String get quality720pLow => '720p Низкое';

  @override
  String get quality720pVeryLow => '720p Очень низкое';

  @override
  String get quality480pHigh => '480p Высокое';

  @override
  String get quality480pMedium => '480p Среднее';

  @override
  String get quality480pLow => '480p Низкое';

  @override
  String get quality480pVeryLow => '480p Очень низкое';

  @override
  String get quality360pHigh => '360p Высокое';

  @override
  String get quality360pMedium => '360p Среднее';

  @override
  String get quality360pLow => '360p Низкое';

  @override
  String get quality360pVeryLow => '360p Очень низкое';

  @override
  String get mute => 'Отключить звук';

  @override
  String get ok => 'ОК';

  @override
  String get selectVideo => 'Выбрать видео';

  @override
  String get videoLoading => 'Загрузка видео…';

  @override
  String get modeNormal => 'Обычный';

  @override
  String get modeExpert => 'Экспертный';

  @override
  String get invalidVideoFile => 'Пожалуйста, выберите допустимый видеофайл.';

  @override
  String sharedVideoReadError(String button) {
    return 'Не удалось прочитать отправленное видео. Откройте его в приложении с помощью кнопки «$button».';
  }

  @override
  String get fileLoadError =>
      'Не удалось прочитать видео. Скопируйте его во внутреннюю память и повторите попытку.';

  @override
  String get errorDetails => 'Подробнее';

  @override
  String get previewNotAvailable =>
      'Предварительный просмотр недоступен. Видео все равно можно конвертировать.';

  @override
  String get previewNotAvailableLabel =>
      'Предварительный просмотр недоступен\n(разрешение слишком высокое для этого устройства)';

  @override
  String get noVideoLoaded => 'Сначала загрузите видео.';

  @override
  String get cancelConversionTitle => 'Отменить конвертацию?';

  @override
  String get cancelConversionContent => 'Текущая обработка будет утеряна.';

  @override
  String get continueConversion => 'Продолжить';

  @override
  String get cancel => 'Отменить';

  @override
  String get discardVideoTitle => 'Отбросить видео?';

  @override
  String get discardVideoContent =>
      'Конвертированное видео будет удалено и не сохранится.';

  @override
  String get keep => 'Оставить';

  @override
  String get discard => 'Отбросить';

  @override
  String get save => 'Сохранить';

  @override
  String get saveVideoDialogTitle => 'Сохранить видео';

  @override
  String get savedSuccess => 'Сохранено!';

  @override
  String get open => 'Открыть';

  @override
  String get openGallery => 'Открыть галерею';

  @override
  String get openVideo => 'Открыть видео';

  @override
  String get autoSaveTitle => 'Автосохранение видео в галерее';

  @override
  String get autoSaveSubtitle =>
      'Видео автоматически сохраняются после конвертации.';

  @override
  String get videoCodecTitle => 'Видеокодек';

  @override
  String get videoCodecSubtitle =>
      'Видеокодек для конвертации в обычном режиме';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC или AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 обеспечивает наилучшую совместимость и обычно более быструю конвертацию.\n\nH.265/HEVC позволяет создавать файлы меньшего размера при сопоставимом качестве изображения, но конвертация занимает больше времени. Старые устройства или приложения могут не воспроизвести результат.\n\nAV1 — современный кодек, созданный для небольших файлов. Старые устройства и приложения часто не могут воспроизвести результат.\n\nВсе кодировщики включены в приложение и не зависят от кодеков, установленных на устройстве.';

  @override
  String get saveError =>
      'Ошибка при сохранении. Возможно, недостаточно места на диске.';

  @override
  String get saveErrorOutOfMemory =>
      'Не хватает памяти для сохранения этого файла. Попробуйте сократить длительность ролика или снизить качество.';

  @override
  String get conversionDone => 'Готово!';

  @override
  String conversionProgress(String percent) {
    return 'Конвертация: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Ошибка конвертации: $error';
  }

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get licensesTitle => 'Лицензии';

  @override
  String get licensesSubtitle =>
      'Лицензии с открытым исходным кодом этого приложения';

  @override
  String get gplLicenseTitle => 'Текст лицензии GPL-3.0';

  @override
  String get sourceCodeTitle => 'Исходный код (GitHub)';

  @override
  String get privacyPolicyTitle => 'Политика конфиденциальности';

  @override
  String get adConsentTitle => 'Настройки конфиденциальности';

  @override
  String get imprintTitle => 'Выходные данные';

  @override
  String get linkOpenError => 'Не удалось открыть ссылку.';

  @override
  String get muteTooltip => 'Объяснение функции отключения звука';

  @override
  String get muteInfoContent =>
      'Полностью удаляет звук из конвертированного видео.\n\nПолезно, например, для удаления фоновых шумов или уменьшения размера файла.';

  @override
  String estimatedSize(String size) {
    return 'Примерный размер: $size МБ';
  }

  @override
  String get convertButton => 'Конвертировать';

  @override
  String get crfLabel => 'Качество видео (CRF)';

  @override
  String get crfInfoTitle => 'CRF — качество видео';

  @override
  String get crfInfoContent =>
      '18 → визуально практически без потерь\n23 → стандарт (хороший баланс)\n28 → заметное снижение качества\n51 → самое низкое качество\n\nРекомендация: 18–28\n\nH.265: при 28 файлы намного меньше, а качество немного ниже, чем у H.264 при 23.';

  @override
  String get crfInfoContentWideScale =>
      '25 → визуально практически без потерь\n30 → стандарт (хороший баланс)\n38 → заметное снижение качества\n63 → самое низкое качество\n\nРекомендация: 25–38\n\nVP9 и AV1 используют шкалу 0–63: то же число означает иное качество, чем у H.264/H.265.';

  @override
  String get resolutionLabel => 'Разрешение';

  @override
  String get resolutionInfoTitle => 'Распространенные разрешения';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 × 720 — HD\n 854 × 480 — 480p\n 640 × 360 — 360p\n 426 × 240 — 240p\n\nСовет: Оставьте одно поле пустым = другое будет рассчитано пропорционально.';

  @override
  String get widthLabel => 'Ширина';

  @override
  String get heightLabel => 'Высота';

  @override
  String get emptyEqualsOriginal => 'Пустое поле = исходное';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Кадры в секунду';

  @override
  String get fpsInfoContent =>
      'Orig → Сохранить FPS исходного видео\n24 → Киностандарт\n25 → Стандарт PAL/ТВ (Европа)\n30 → NTSC/ТВ, социальные сети\n60 → Плавное видео, игры, спорт';

  @override
  String get audioBitrateLabel => 'Битрейт аудио';

  @override
  String get silent => 'Без звука';

  @override
  String get audioBitrateInfoContent =>
      'Без звука → нет аудио\n64 кбит/с → речь, подкасты\n96 кбит/с → хорошее качество речи\n128 кбит/с → стандартная музыка\n192 кбит/с → высокое качество аудио\n320 кбит/с → максимальное качество MP3';

  @override
  String get audioCodecLabel => 'Аудиокодек';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → лучшая совместимость и обычно более быстрое кодирование\nH.265 → меньшие файлы при сопоставимом качестве, более медленное кодирование\nVP9 → эффективный открытый кодек для WebM и MKV, более медленное программное кодирование\nAV1 → современный кодек для небольших файлов, только программное кодирование\nXvid → устаревший кодек MPEG-4 для AVI и старых проигрывателей\n\nДоступные форматы вывода зависят от выбранных видео- и аудиокодеков.';

  @override
  String get xvidLegacyLabel => 'Xvid (устаревший)';

  @override
  String get av1SlowHint =>
      'AV1 кодируется только программно и работает значительно медленнее, чем H.264/H.265.';

  @override
  String get av1HighResHint => 'Выше 720p стоит сначала уменьшить разрешение.';

  @override
  String get audioCodecInfoContent =>
      'AAC → стандарт для MP4, лучшая совместимость\nMP3 → широко используемый устаревший кодек\nOpus → современный и эффективный, идеален для WebM и MKV\nAC3 → Dolby Digital, только для источников с объёмным звуком (≥ 3 каналов)\nVorbis → открытый кодек для WebM и MKV\n\nНесовместимые форматы вывода отключаются автоматически.';

  @override
  String get outputFormatLabel => 'Формат вывода';

  @override
  String get outputFormatInfoContent =>
      'MP4 → универсальный, лучшая совместимость\nMKV → гибкий контейнер для всех предлагаемых кодеков\nMOV → рабочие процессы Apple/QuickTime\nAVI → устаревший формат с Xvid\nMPEG-TS → транспортный поток для ТВ и стриминга\nWebM → современный веб-формат с VP9 и Opus или Vorbis\n\nНесовместимые форматы отображаются приглушёнными. При выборе автоматически устанавливается видеокодек по умолчанию и, при необходимости, совместимый аудиокодек.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '$videoCodec + $audioCodec поддерживают: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'Формат вывода изменён на $format.';
  }

  @override
  String get orig => 'Orig';

  @override
  String get resolutionExplainTitle => 'Что означают разрешения?';

  @override
  String get resolutionExplainContent =>
      '360p (640×360) → очень маленький файл,\n например, для WhatsApp\n\n480p (854×480) → стандартное разрешение (SD)\n\n720p (1280×720) → HD, подходит для мобильных устройств\n\n1080p (1920×1080) → Full HD, стандарт для\n YouTube и ТВ\n\nВысокое/Среднее/Низкое описывает качество при одинаковом разрешении — выше = файл больше.';

  @override
  String get resolutionTooltip => 'Объяснение разрешений';

  @override
  String get trimArea => 'Область обрезки';

  @override
  String trimStartLabel(String time) {
    return 'Начало: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Конец: $time';
  }

  @override
  String get trimStartHere => 'Начало здесь';

  @override
  String get trimEndHere => 'Конец здесь';

  @override
  String get trimNudgeEarlier => 'На 0,1 с раньше';

  @override
  String get trimNudgeLater => 'На 0,1 с позже';

  @override
  String get adLoading => 'Загрузка рекламы…';

  @override
  String get convertedPrefix => 'конвертировано_';

  @override
  String get removeAdsTitle => 'Удалить рекламу';

  @override
  String removeAdsSubtitle(String price) {
    return 'Одноразовая покупка – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Без рекламы ✓';

  @override
  String get removeAdsActiveSubtitle => 'Спасибо за поддержку!';

  @override
  String get restorePurchasesTitle => 'Восстановить покупку';

  @override
  String get purchaseButton => 'Купить';

  @override
  String get purchaseError =>
      'Покупка не удалась. Пожалуйста, попробуйте еще раз.';

  @override
  String get purchaseSuccess => 'Спасибо! Реклама отключена.';

  @override
  String get appName => 'Видео конвертер';

  @override
  String get audioOnly => 'Только аудио';

  @override
  String get audioOnlyTooltip => 'Объяснение режима Только аудио';

  @override
  String get audioOnlyInfoContent =>
      'Извлекает из видео только аудиодорожку — без изображения.\n\nОбычный режим: MP3 с битрейтом 192 кбит/с.\nЭкспертный режим: кодек и битрейт из настроек аудио.\n\nПолезно, например, для сохранения музыки или подкастов из видео.';

  @override
  String get aspectLocked => 'Соотношение сторон заблокировано';

  @override
  String get aspectUnlocked => 'Соотношение сторон свободно';

  @override
  String get cpuWarningTitle => 'Большой файл';

  @override
  String get cpuWarningContent =>
      'Длительность этого видео превышает 5 минут. На старых устройствах конвертация может привести к высокой загрузке процессора — это нормально.\n\nВы можете просто положить телефон рядом, приложение продолжит работать в фоновом режиме.';

  @override
  String get cpuWarningCheckbox => 'Больше не показывать';

  @override
  String get storageWarningTitle => 'Недостаточно места';

  @override
  String storageWarningContent(String available, String required) {
    return 'На вашем устройстве осталось всего $available МБ свободного места. Для конвертации требуется около $required МБ. Пожалуйста, сначала освободите место.';
  }

  @override
  String get feedbackTitle => 'Отзывы и поддержка';

  @override
  String get feedbackSubtitle =>
      'Отправлять ошибки, предложения по улучшению или отзывы';

  @override
  String get feedbackCategoryLabel => 'Категория';

  @override
  String get feedbackCategoryBug => 'Сообщить об ошибке';

  @override
  String get feedbackCategoryFeature => 'Предложение по улучшению';

  @override
  String get feedbackCategoryFeedback => 'Общие отзывы';

  @override
  String get feedbackMessageHint => 'Опишите свою проблему…';

  @override
  String get feedbackSendButton => 'Отправить';

  @override
  String get notificationPermissionTitle => 'Конвертация в фоновом режиме';

  @override
  String get notificationPermissionContent =>
      'Разрешите уведомления, чтобы конвертация продолжалась, пока вы используете другие приложения. Без этого разрешения приложение должно оставаться открытым.';

  @override
  String get notificationPermissionNotNow => 'Не сейчас';

  @override
  String get notificationPermissionAllow => 'Разрешить';

  @override
  String get notificationPermissionDenied =>
      'Включите уведомления в настройках, чтобы конвертировать в фоновом режиме.';

  @override
  String get notificationPermissionOpenSettings => 'Настройки';

  @override
  String get backButton => 'Назад';

  @override
  String get appSettingsTitle => 'Настройки приложения';

  @override
  String get appSettingsSubtitle =>
      'Настройки автосохранения и конфиденциальности';

  @override
  String get openSourceTitle => 'Открытый исходный код';

  @override
  String get openSourceSubtitle => 'Лицензии и исходный код';

  @override
  String get openSourceLicensesTitle => 'Лицензии на открытый исходный код';

  @override
  String get legalSectionTitle => 'Юридическая информация';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Режим кодирования';

  @override
  String get encodingModeCrf => 'Качество (CRF)';

  @override
  String get encodingModeBitrate => 'Битрейт';

  @override
  String get audioTrackLabel => 'Звуковая дорожка';

  @override
  String get audioTrackAll => 'Все звуковые дорожки';

  @override
  String get audioTrackDefault => 'Дорожка по умолчанию';

  @override
  String get audioTrackInfoContent =>
      'Некоторые видео содержат несколько звуковых дорожек, например на разных языках. Выберите, какую сохранить.\n\nЕсли сохранить все звуковые дорожки, файл станет больше. Переключаться между ними можно только в плеерах, которые это поддерживают.\n\nПри предварительном просмотре может звучать другая дорожка.';

  @override
  String get audioChannelsLabel => 'Аудиоканалы';

  @override
  String get audioChannelsInfoContent =>
      'Исходный → сохранить расположение каналов источника\nСтерео → 2.0 (даунмикс при необходимости)\nМоно → 1 канал (наименьший размер файла)\n5.1 → 6-канальный объёмный звук (только для источников с объёмным звуком)\n\nДаунмиксинг (например, 5.1 → Стерео) поддерживается. Апмиксинг не предлагается.';

  @override
  String get audioChannelOriginal => 'Исходный';

  @override
  String get audioChannelStereo => 'Стерео';

  @override
  String get audioChannelMono => 'Моно';

  @override
  String get targetBitrateLabel => 'Целевой битрейт';

  @override
  String get targetBitrateInfoTitle => 'Целевой битрейт';

  @override
  String get targetBitrateInfoContent =>
      '500 кбит/с–2 Мбит/с → сильное сжатие, для мессенджеров\n4–8 Мбит/с → нормальное/хорошее качество в 1080p\n12 Мбит/с → высокое качество в 1080p / низкое в 4K\n20 Мбит/с → качество потокового видео в 4K\n\nСвоё значение: через значок карандаша (500–100000 кбит/с)\n\nВ отличие от CRF, качество может варьироваться между сценами. Используйте CRF для получения лучших результатов при том же размере файла.';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 и AV1 достигают того же качества примерно при вдвое меньшем битрейте.';

  @override
  String get rateAppTitle => 'Оценить приложение';

  @override
  String get proHintTitle => 'Использовать без рекламы';

  @override
  String get proHintBody =>
      'Оплатив приложение один раз, вы навсегда избавитесь от рекламы.';

  @override
  String get proHintLater => 'Позже';

  @override
  String get restoreError =>
      'Не удалось восстановить покупки. В настоящее время Play Store недоступен — попробуйте позже.';

  @override
  String get restoreNoPurchases => 'Предыдущие покупки не найдены.';

  @override
  String get hdrCodecSwitched =>
      'Обнаружено HDR-видео — для него будет использован H.265, чтобы сохранить цвета.';

  @override
  String get themeTitle => 'Оформление';

  @override
  String get themeSubtitle =>
      'Следовать настройке системы или выбрать светлую/тёмную тему';

  @override
  String get themeSystem => 'Системная';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get targetBitrateEditTooltip => 'Ввести битрейт';

  @override
  String targetBitrateRangeHint(String range) {
    return 'Допустимый диапазон: $range';
  }

  @override
  String get hwEncoderTitle => 'Аппаратный кодировщик (быстро)';

  @override
  String get hwEncoderSubtitle =>
      'Намного быстрее, но для того же качества нужен примерно вдвое больший битрейт. Только в режиме битрейта.';

  @override
  String get hwEncoderHdrHint =>
      'HDR-видео — будет преобразовано программным кодировщиком, чтобы сохранить HDR.';

  @override
  String get hwEncoderFallback =>
      'Сбой аппаратного кодировщика — преобразование программным кодировщиком.';

  @override
  String hwEncoderContainerHint(String format) {
    return 'Аппаратный кодировщик не поддерживает $format — этот формат будет преобразован программным кодировщиком.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Аппаратный кодировщик выключен — он поддерживает только режим битрейта.';

  @override
  String get resolutionPresetLabel => 'Шаблон';

  @override
  String get resolutionOriginal => 'Исходное';

  @override
  String get resolutionCustom => 'Своё';

  @override
  String get aspectRatioLabel => 'Соотношение сторон';

  @override
  String get aspectOriginal => 'Исходное';

  @override
  String get aspectCustom => 'Своё';

  @override
  String get fitModeLabel => 'Подгонка';

  @override
  String get fitPad => 'Полосы';

  @override
  String get fitCrop => 'Кадрировать';

  @override
  String get fitStretch => 'Растянуть';

  @override
  String get fitModeInfoContent =>
      'У результата другое соотношение сторон, чем у видео.\n\nПолосы → видно всё изображение, остаток заполняют чёрные полосы\nКадрировать → вырезается центр, края теряются\nРастянуть → изображение искажается, чтобы заполнить кадр';

  @override
  String get deleteOriginal => 'Удалить оригинал';

  @override
  String get originalTrashed =>
      'Оригинал перемещён в корзину — оттуда его можно восстановить.';

  @override
  String get originalTrashFailed => 'Не удалось удалить оригинал.';

  @override
  String get burnInSubtitlesLabel => 'Добавить субтитры';

  @override
  String get burnInSubtitlesInfoContent =>
      'Постоянные: субтитры встраиваются в изображение видео. Они видны в любом плеере, и отключить их позже нельзя. В видео, которые остаются в HDR, они могут выглядеть очень яркими.\n\nОтключаемые: субтитры добавляются отдельной дорожкой, которую можно включать и выключать в плеере. Не все плееры их показывают, а при отправке видео они часто теряются. Недоступно для AVI и MPEG-TS.\n\nПоддерживаются файлы SRT и ASS. Оформление и позиции ASS полностью сохраняются в режиме «Постоянные» и в файлах MKV. Другие форматы сохраняют лишь часть оформления и не сохраняют позиции.';

  @override
  String get subtitleModeBurnIn => 'Постоянные';

  @override
  String get subtitleModeTrack => 'Отключаемые';

  @override
  String get subtitleTrackEmpty => 'В выбранной части видео нет субтитров.';

  @override
  String get sharedVideoBusy =>
      'Сначала завершите текущую конвертацию, затем поделитесь видео ещё раз.';

  @override
  String get burnInSubtitlesSelect => 'Выбрать файл SRT или ASS';

  @override
  String get burnInSubtitlesRemove => 'Удалить файл субтитров';

  @override
  String get burnInSubtitlesUnsupported =>
      'Пожалуйста, выберите файл .srt или .ass.';

  @override
  String get burnInSubtitlesInvalid =>
      'Не удалось прочитать этот файл субтитров, или он не содержит допустимых субтитров.';

  @override
  String get burnInSubtitlesMissing =>
      'Файл субтитров больше не доступен. Пожалуйста, выберите его снова.';

  @override
  String get subtitleTextSizeLabel => 'Размер текста';

  @override
  String get subtitleTextSizeSmall => 'Мелкий';

  @override
  String get subtitleTextSizeMedium => 'Средний';

  @override
  String get subtitleTextSizeLarge => 'Крупный';

  @override
  String get subtitlePositionLabel => 'Положение';

  @override
  String get subtitlePositionBottom => 'Снизу';

  @override
  String get subtitlePositionTop => 'Сверху';

  @override
  String get subtitleBackgroundTitle => 'Серый фон';

  @override
  String batchSummary(int count, String duration) {
    return 'Видео: $count · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'Обрезка и субтитры доступны только для одного видео.';

  @override
  String batchUnreadable(int count) {
    return 'Некоторые видео не удалось прочитать, они пропущены ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'Добавлены только первые видео (не больше $max).';
  }

  @override
  String get batchRemoveVideo => 'Убрать';

  @override
  String get batchAudioFolderTitle => 'Сохранить аудиофайлы';

  @override
  String get batchAudioFolderContent =>
      'Выберите папку для аудиофайлов. Все файлы из этой серии будут сохранены туда.';

  @override
  String get batchChooseFolder => 'Выбрать папку';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Видео $current из $total';
  }

  @override
  String get batchSkipVideo => 'Пропустить видео';

  @override
  String get batchCancelContent => 'Уже готовые видео останутся сохранёнными.';

  @override
  String get batchStatusWaiting => 'Ожидает';

  @override
  String get batchStatusSaved => 'Сохранено';

  @override
  String get batchStatusFailed => 'Ошибка';

  @override
  String get batchStatusSkipped => 'Пропущено';

  @override
  String batchResult(int saved, int total) {
    return 'Сохранено $saved из $total';
  }

  @override
  String get batchDeleteOriginals => 'Удалить оригиналы';

  @override
  String get batchOriginalsTrashed =>
      'Оригиналы перемещены в корзину — оттуда их можно восстановить.';

  @override
  String get batchStatusNoAudio => 'Без звука';

  @override
  String get noAudioTrack => 'В этом видео нет звуковой дорожки.';

  @override
  String get batchNoAudioTracks =>
      'Ни в одном из этих видео нет звуковой дорожки.';

  @override
  String get welcomeTitle => 'Добро пожаловать в Видео конвертер';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'Нажмите «$selectButton», выберите качество, а затем «$convertButton». Всё происходит прямо на вашем телефоне, ваши видео никуда не загружаются.';
  }

  @override
  String get welcomeDiscover => 'Откройте для себя больше возможностей';

  @override
  String get welcomeBatchTitle => 'Несколько видео сразу';

  @override
  String get welcomeBatchDescription =>
      'Отметьте несколько видео при выборе. Они будут конвертированы одно за другим с одинаковыми настройками.';

  @override
  String get welcomeShareTitle => 'Прямо из галереи';

  @override
  String get welcomeShareDescription =>
      'В галерее нажмите «Поделиться» у видео и выберите «Видео конвертер».';

  @override
  String get welcomeExpertTitle => 'Экспертный режим';

  @override
  String get welcomeExpertDescription =>
      'Сами задайте кодек, формат, разрешение и битрейт, а также добавьте субтитры.';

  @override
  String get welcomeOutro => 'Приятной конвертации!';

  @override
  String get welcomeStart => 'Начать';

  @override
  String get presetLabel => 'Пресет';

  @override
  String get presetDefault => 'По умолчанию';

  @override
  String get presetModified => 'Пресет (изменён)';

  @override
  String get presetNew => 'Новый пресет';

  @override
  String get presetSave => 'Сохранить пресет';

  @override
  String get presetName => 'Название';

  @override
  String get presetSaveHint =>
      'Файл субтитров и область обрезки не сохраняются.';

  @override
  String get presetNameTaken => 'Это название уже используется.';

  @override
  String presetOverwriteContent(String name) {
    return '«$name» уже существует. Перезаписать?';
  }

  @override
  String get presetOverwrite => 'Перезаписать';

  @override
  String get presetRename => 'Переименовать пресет';

  @override
  String get presetDelete => 'Удалить пресет';

  @override
  String presetDeleteContent(String name) {
    return 'Удалить пресет «$name»?';
  }

  @override
  String presetSaved(String name) {
    return 'Пресет «$name» сохранён.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'Субтитры навсегда накладываются на изображение. Они видны в любом плеере, и отключить их потом нельзя.\n\nПоддерживаются файлы SRT и ASS. Размер текста, положение и отключаемые субтитры доступны в экспертном режиме.';

  @override
  String get streamCopyLabel => 'Оригинал (копия)';

  @override
  String get streamCopyInfoContent =>
      'Оригинал (копия) сохраняет дорожку как есть, без перекодирования. Это очень быстро и без потери качества, но и файл не становится меньше. Форматы, не поддерживающие этот кодек, отключены.';

  @override
  String get streamCopyVideoUse =>
      'Удобно, если нужно конвертировать только звук, а изображение оставить без изменений.';

  @override
  String get streamCopyAudioUse =>
      'Рекомендуется, если нужно конвертировать только видео, а звук оставить без изменений.';

  @override
  String get streamCopyVideoHint =>
      'Видео копируется без изменений. Качество, разрешение и частота кадров остаются как в оригинале.';

  @override
  String streamCopyStartHint(String time) {
    return 'Скопированное видео может начинаться только с ключевого кадра. Оно начнётся с $time.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return '$format не может содержать субтитры при копировании видео. Выберите другой формат или удалите субтитры.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Видео, которые нельзя скопировать и которые будут перекодированы: $count';
  }
}
