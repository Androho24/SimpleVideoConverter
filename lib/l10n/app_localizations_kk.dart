// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kazakh (`kk`).
class AppLocalizationsKk extends AppLocalizations {
  AppLocalizationsKk([String locale = 'kk']) : super(locale);

  @override
  String get qualityLabel => 'Сапа';

  @override
  String get quality2160pHigh => '2160p жоғары';

  @override
  String get quality2160pMedium => '2160p орташа';

  @override
  String get quality2160pLow => '2160p төмен';

  @override
  String get quality2160pVeryLow => '2160p өте төмен';

  @override
  String get quality1440pHigh => '1440p жоғары';

  @override
  String get quality1440pMedium => '1440p орташа';

  @override
  String get quality1440pLow => '1440p төмен';

  @override
  String get quality1440pVeryLow => '1440p өте төмен';

  @override
  String get quality1080pHigh => '1080p жоғары';

  @override
  String get quality1080pMedium => '1080p орташа';

  @override
  String get quality1080pLow => '1080p төмен';

  @override
  String get quality1080pVeryLow => '1080p өте төмен';

  @override
  String get quality720pHigh => '720p жоғары';

  @override
  String get quality720pMedium => '720p орташа';

  @override
  String get quality720pLow => '720p төмен';

  @override
  String get quality720pVeryLow => '720p өте төмен';

  @override
  String get quality480pHigh => '480p жоғары';

  @override
  String get quality480pMedium => '480p орташа';

  @override
  String get quality480pLow => '480p төмен';

  @override
  String get quality480pVeryLow => '480p өте төмен';

  @override
  String get quality360pHigh => '360p жоғары';

  @override
  String get quality360pMedium => '360p орташа';

  @override
  String get quality360pLow => '360p төмен';

  @override
  String get quality360pVeryLow => '360p өте төмен';

  @override
  String get mute => 'Дыбысты өшіру';

  @override
  String get ok => 'Жарайды';

  @override
  String get selectVideo => 'Бейне таңдау';

  @override
  String get videoLoading => 'Бейне жүктелуде…';

  @override
  String get modeNormal => 'Қалыпты';

  @override
  String get modeExpert => 'Сарапшы';

  @override
  String get invalidVideoFile => 'Жарамды бейнефайлды таңдаңыз.';

  @override
  String sharedVideoReadError(String button) {
    return 'Бөлісілген бейнені оқу мүмкін болмады. Оны қолданбада «$button» арқылы ашыңыз.';
  }

  @override
  String get fileLoadError =>
      'Бейнені оқу мүмкін болмады. Оны құрылғының ішкі жадына көшіріп, қайталап көріңіз.';

  @override
  String get errorDetails => 'Толығырақ';

  @override
  String get previewNotAvailable =>
      'Алдын ала қарау қолжетімді емес. Бейнені бәрібір түрлендіруге болады.';

  @override
  String get previewNotAvailableLabel =>
      'Алдын ала қарау қолжетімді емес\n(Ажыратымдылық бұл құрылғы үшін тым жоғары)';

  @override
  String get noVideoLoaded => 'Алдымен бейне жүктеңіз.';

  @override
  String get cancelConversionTitle => 'Түрлендіруден бас тарту керек пе?';

  @override
  String get cancelConversionContent => 'Түрлендіру барысы жоғалады.';

  @override
  String get continueConversion => 'Жалғастыру';

  @override
  String get cancel => 'Бас тарту';

  @override
  String get discardVideoTitle => 'Бейнені жою керек пе?';

  @override
  String get discardVideoContent =>
      'Түрлендірілген бейне жойылады және сақталмайды.';

  @override
  String get keep => 'Қалдыру';

  @override
  String get discard => 'Жою';

  @override
  String get save => 'Сақтау';

  @override
  String get saveVideoDialogTitle => 'Бейнені сақтау';

  @override
  String get savedSuccess => 'Сақталды!';

  @override
  String get open => 'Ашу';

  @override
  String get openGallery => 'Галереяны ашу';

  @override
  String get openVideo => 'Бейнені ашу';

  @override
  String get autoSaveTitle => 'Бейнелерді галереяға автоматты сақтау';

  @override
  String get autoSaveSubtitle =>
      'Бейнелер түрлендіруден кейін автоматты түрде сақталады.';

  @override
  String get videoCodecTitle => 'Бейне кодегі';

  @override
  String get videoCodecSubtitle =>
      'Қалыпты режимде түрлендіруге арналған бейне кодегі';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC әлде AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 — үйлесімділігі ең жоғары кодек. Онымен түрлендіру әдетте жылдамырақ жүреді.\n\nH.265/HEVC ұқсас кескін сапасында кішірек файлдар бере алады, бірақ түрлендіру ұзағырақ уақыт алады. Ескі құрылғылар немесе қолданбалар нәтижені ойната алмауы мүмкін.\n\nAV1 — шағын файлдарға арналған заманауи кодек. Ескі құрылғылар мен қолданбалар нәтижені көбіне ойната алмайды.\n\nБарлық кодерлер қолданбаға кіріктірілген және құрылғыда орнатылған кодектерге тәуелді емес.';

  @override
  String get saveError =>
      'Сақтау қатесі. Жадта бос орын жеткіліксіз болуы мүмкін.';

  @override
  String get saveErrorOutOfMemory =>
      'Бұл файлды сақтау үшін жедел жад жеткіліксіз. Қысқа үзіндіні немесе төмен сапаны таңдап көріңіз.';

  @override
  String get conversionDone => 'Дайын!';

  @override
  String conversionProgress(String percent) {
    return 'Түрлендірілуде: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Түрлендіру сәтсіз аяқталды: $error';
  }

  @override
  String get settingsTitle => 'Баптаулар';

  @override
  String get licensesTitle => 'Лицензиялар';

  @override
  String get licensesSubtitle =>
      'Осы қолданбаның ашық бастапқы код лицензиялары';

  @override
  String get gplLicenseTitle => 'GPL-3.0 лицензиясының мәтіні';

  @override
  String get sourceCodeTitle => 'Бастапқы код (GitHub)';

  @override
  String get privacyPolicyTitle => 'Құпиялық саясаты';

  @override
  String get adConsentTitle => 'Құпиялық баптаулары';

  @override
  String get imprintTitle => 'Қолданба иесі туралы мәлімет';

  @override
  String get linkOpenError => 'Сілтемені ашу мүмкін болмады.';

  @override
  String get muteTooltip => '«Дыбысты өшіру» туралы';

  @override
  String get muteInfoContent =>
      'Түрлендірілген бейнеден дыбысты толығымен алып тастайды.\n\nМысалы, фондық шуды жою немесе файл өлшемін азайту үшін пайдалы.';

  @override
  String estimatedSize(String size) {
    return 'Болжамды өлшемі: $size MB';
  }

  @override
  String get convertButton => 'Түрлендіру';

  @override
  String get crfLabel => 'Бейне сапасы (CRF)';

  @override
  String get crfInfoTitle => 'CRF — Бейне сапасы';

  @override
  String get crfInfoContent =>
      '18 → сапа айырмасы көзге әрең білінеді\n23 → стандартты (жақсы теңгерім)\n28 → сапаның төмендеуі байқалады\n51 → ең төменгі сапа\n\nҰсынылады: 18–28\n\nH.265: 28 мәні H.264-тің 23 мәніне қарағанда сәл төмендеу сапада әлдеқайда кіші файлдар береді.';

  @override
  String get crfInfoContentWideScale =>
      '25 → сапа айырмасы көзге әрең білінеді\n30 → стандартты (жақсы теңгерім)\n38 → сапаның төмендеуі байқалады\n63 → ең төменгі сапа\n\nҰсынылады: 25–38\n\nVP9 және AV1 кодектері 0–63 шкаласын пайдаланады: бірдей мән H.264/H.265 кодектеріндегіден өзгеше сапаға сәйкес келеді.';

  @override
  String get resolutionLabel => 'Ажыратымдылық';

  @override
  String get resolutionInfoTitle => 'Кең таралған ажыратымдылықтар';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 ×  720 — HD\n 854 ×  480 — 480p\n 640 ×  360 — 360p\n 426 ×  240 — 240p\n\nКеңес: Бір өрісті бос қалдырсаңыз, екіншісі пропорционалды түрде есептеледі.';

  @override
  String get widthLabel => 'Ені';

  @override
  String get heightLabel => 'Биіктігі';

  @override
  String get emptyEqualsOriginal => 'Бос = Түпнұсқа';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Секундына кадр саны';

  @override
  String get fpsInfoContent =>
      'Түпнұсқа → Бастапқы бейненің FPS мәнін сақтау\n24 → Кино стандарты\n25 → PAL/ТВ стандарты (Еуропа)\n30 → NTSC/ТВ, әлеуметтік желілер\n60 → Бірқалыпты қозғалыс, ойындар, спорт';

  @override
  String get audioBitrateLabel => 'Дыбыс битрейті';

  @override
  String get silent => 'Дыбыссыз';

  @override
  String get audioBitrateInfoContent =>
      'Дыбыссыз → дыбыс жоқ\n64 kbps → дауыс, подкасттар\n96 kbps → жақсы дауыс сапасы\n128 kbps → музыканың қалыпты сапасы\n192 kbps → жоғары дыбыс сапасы\n320 kbps → ең жоғары MP3 сапасы';

  @override
  String get audioCodecLabel => 'Дыбыс кодегі';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → ең жақсы үйлесімділік және әдетте жылдамырақ кодтау\nH.265 → ұқсас сапада кішірек файлдар, баяуырақ кодтау\nVP9 → WebM және MKV үшін тиімді ашық кодек, баяуырақ бағдарламалық кодтау\nAV1 → шағын файлдарға арналған заманауи кодек, тек бағдарламалық кодтау\nXvid → AVI және ескі ойнатқыштарға арналған ескірген MPEG-4 кодегі\n\nТөмендегі шығыс пішімдері таңдалған бейне мен дыбыс кодектеріне қарай қолжетімді болады.';

  @override
  String get xvidLegacyLabel => 'Xvid (ескірген)';

  @override
  String get av1SlowHint =>
      'AV1 тек бағдарламалық кодтауды пайдаланады және H.264/H.265-ке қарағанда әлдеқайда баяу.';

  @override
  String get av1HighResHint =>
      '720p-ден жоғары ажыратымдылықта алдымен өлшемін кішірейткен жөн.';

  @override
  String get audioCodecInfoContent =>
      'AAC → MP4 стандарты, ең жақсы үйлесімділік\nMP3 → кең таралған ескірген кодек\nOpus → заманауи әрі тиімді, WebM және MKV үшін өте қолайлы\nAC3 → Dolby Digital, тек көлемді дыбыс көздері үшін көрсетіледі (≥ 3 арна)\nVorbis → WebM және MKV үшін ашық кодек\n\nҮйлесімсіз шығыс пішімдері автоматты түрде өшіріледі.';

  @override
  String get outputFormatLabel => 'Шығыс пішімі';

  @override
  String get outputFormatInfoContent =>
      'MP4 → әмбебап, ең жақсы үйлесімділік\nMKV → ұсынылған барлық кодектерге арналған икемді контейнер\nMOV → Apple/QuickTime жұмыс үдерістері\nAVI → Xvid қолданатын ескірген пішім\nMPEG-TS → ТВ және ағынды таратуға арналған тасымалдау ағыны\nWebM → VP9 және Opus не Vorbis қолданатын заманауи веб-пішім\n\nҮйлесімсіз пішімдер күңгірт көрсетіледі. Біреуін таңдағанда оның әдепкі бейне кодегі және қажет болса үйлесімді дыбыс кодегі автоматты түрде орнатылады.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return 'Мына пішімдер $videoCodec + $audioCodec тіркесімін қолдайды: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'Шығыс пішімі $format болып өзгертілді.';
  }

  @override
  String get orig => 'Түпнұсқа';

  @override
  String get resolutionExplainTitle => 'Ажыратымдылықтар нені білдіреді?';

  @override
  String get resolutionExplainContent =>
      '360p (640×360) → өте шағын файл,\nмыс., WhatsApp үшін\n\n480p (854×480) → стандартты ажыратымдылық (SD)\n\n720p (1280×720) → HD, мобильді құрылғыларға қолайлы\n\n1080p (1920×1080) → Full HD, стандартты ажыратымдылық\n(YouTube пен теледидар үшін)\n\n«жоғары», «орташа» және «төмен» бірдей ажыратымдылықтағы сапаны білдіреді — жоғары болған сайын файл үлкенірек.';

  @override
  String get resolutionTooltip => 'Ажыратымдылықтар түсіндірмесі';

  @override
  String get trimArea => 'Қысқарту аралығы';

  @override
  String trimStartLabel(String time) {
    return 'Басы: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Соңы: $time';
  }

  @override
  String get trimStartHere => 'Осы жерден бастау';

  @override
  String get trimEndHere => 'Осы жерде аяқтау';

  @override
  String get trimNudgeEarlier => '0,1 с бұрын';

  @override
  String get trimNudgeLater => '0,1 с кейін';

  @override
  String get adLoading => 'Жарнама жүктелуде…';

  @override
  String get convertedPrefix => 'түрлендірілген_';

  @override
  String get removeAdsTitle => 'Жарнаманы алып тастау';

  @override
  String removeAdsSubtitle(String price) {
    return 'Бір реттік сатып алу – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Жарнамасыз ✓';

  @override
  String get removeAdsActiveSubtitle => 'Қолдауыңызға рақмет!';

  @override
  String get restorePurchasesTitle => 'Сатып алуды қалпына келтіру';

  @override
  String get purchaseButton => 'Сатып алу';

  @override
  String get purchaseError => 'Сатып алу сәтсіз аяқталды. Қайталап көріңіз.';

  @override
  String get purchaseSuccess => 'Рақмет! Жарнама өшірілді.';

  @override
  String get appName => 'Бейне конвертер';

  @override
  String get audioOnly => 'Тек дыбыс';

  @override
  String get audioOnlyTooltip => '«Тек дыбыс» туралы';

  @override
  String get audioOnlyInfoContent =>
      'Бейнеден тек дыбыс жолын бөліп алады — кескінсіз.\n\nҚалыпты режим: MP3, 192 kbps.\nСарапшы режимі: дыбыс баптауларындағы кодек пен битрейт.\n\nМысалы, бейнелерден музыка не подкаст сақтау үшін пайдалы.';

  @override
  String get aspectLocked => 'Кадр арақатынасы бекітілген';

  @override
  String get aspectUnlocked => 'Кадр арақатынасы бекітілмеген';

  @override
  String get cpuWarningTitle => 'Үлкен файл';

  @override
  String get cpuWarningContent =>
      'Бұл бейне 5 минуттан ұзақ. Ескі құрылғыларда түрлендіру процессорға жоғары жүктеме түсіруі мүмкін — бұл қалыпты жағдай.\n\nТелефоныңызды шетке қойсаңыз да, қолданба фонда жұмысын жалғастырады.';

  @override
  String get cpuWarningCheckbox => 'Қайта көрсетпеу';

  @override
  String get storageWarningTitle => 'Жадта орын жеткіліксіз';

  @override
  String storageWarningContent(String available, String required) {
    return 'Құрылғыңызда тек $available MB бос орын бар. Түрлендіруге шамамен $required MB қажет. Алдымен біраз орын босатыңыз.';
  }

  @override
  String get feedbackTitle => 'Кері байланыс және қолдау';

  @override
  String get feedbackSubtitle => 'Қате туралы хабарлау, ұсыныс не пікір жіберу';

  @override
  String get feedbackCategoryLabel => 'Санат';

  @override
  String get feedbackCategoryBug => 'Қате туралы хабарлау';

  @override
  String get feedbackCategoryFeature => 'Жаңа мүмкіндік сұрау';

  @override
  String get feedbackCategoryFeedback => 'Жалпы пікір';

  @override
  String get feedbackMessageHint => 'Мәселеңізді сипаттаңыз…';

  @override
  String get feedbackSendButton => 'Жіберу';

  @override
  String get notificationPermissionTitle => 'Фондық түрлендіру';

  @override
  String get notificationPermissionContent =>
      'Басқа қолданбаларды пайдаланған кезде түрлендіру жалғасуы үшін хабарландыруларға рұқсат етіңіз. Онсыз қолданба ашық тұруы керек.';

  @override
  String get notificationPermissionNotNow => 'Қазір емес';

  @override
  String get notificationPermissionAllow => 'Рұқсат ету';

  @override
  String get notificationPermissionDenied =>
      'Фонда түрлендіру үшін Баптауларда хабарландыруларды қосыңыз.';

  @override
  String get notificationPermissionOpenSettings => 'Баптаулар';

  @override
  String get backButton => 'Артқа';

  @override
  String get appSettingsTitle => 'Қолданба баптаулары';

  @override
  String get appSettingsSubtitle => 'Автосақтау және құпиялық баптаулары';

  @override
  String get openSourceTitle => 'Ашық бастапқы код';

  @override
  String get openSourceSubtitle => 'Лицензиялар және бастапқы код';

  @override
  String get openSourceLicensesTitle => 'Ашық бастапқы код лицензиялары';

  @override
  String get legalSectionTitle => 'Құқықтық ақпарат';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Кодтау режимі';

  @override
  String get encodingModeCrf => 'Сапа (CRF)';

  @override
  String get encodingModeBitrate => 'Битрейт';

  @override
  String get audioTrackLabel => 'Дыбыс жолы';

  @override
  String get audioTrackAll => 'Барлық дыбыс жолдары';

  @override
  String get audioTrackDefault => 'Әдепкі жол';

  @override
  String get audioTrackInfoContent =>
      'Кейбір бейнелерде бірнеше дыбыс жолы болады, мысалы, әртүрлі тілде. Қайсысын сақтау керегін таңдаңыз.\n\nБарлық дыбыс жолдарын сақтасаңыз, файл үлкейеді. Олардың арасында тек осыны қолдайтын ойнатқыштарда ауыса аласыз.\n\nАлдын ала қарауда басқа дыбыс жолы ойнатылуы мүмкін.';

  @override
  String get audioChannelsLabel => 'Дыбыс арналары';

  @override
  String get audioChannelsInfoContent =>
      'Түпнұсқа → бастапқы арналар құрылымын сақтау\nСтерео → 2.0 (қажет болса арналарды азайту)\nМоно → 1 арна (ең шағын файл)\n5.1 → 6 арналы көлемді дыбыс (тек көлемді дыбыс көздері үшін)\n\nАрна санын азайтуға болады (мысалы, 5.1 → Стерео). Арна санын көбейту мүмкіндігі жоқ.';

  @override
  String get audioChannelOriginal => 'Түпнұсқа';

  @override
  String get audioChannelStereo => 'Стерео';

  @override
  String get audioChannelMono => 'Моно';

  @override
  String get targetBitrateLabel => 'Мақсатты битрейт';

  @override
  String get targetBitrateInfoTitle => 'Мақсатты битрейт';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → қатты сығу, мессенджерлер үшін\n4–8 Mbps → 1080p үшін қалыпты/жақсы сапа\n12 Mbps → 1080p үшін жоғары сапа / 4K үшін төмен сапа\n20 Mbps → 4K ағынды бейне сапасы\n\nАрнаулы мән: қарындаш белгішесі арқылы (500–100000 kbps)\n\nCRF-тен айырмашылығы, сапа көрініске қарай өзгеруі мүмкін. Бірдей файл өлшемінде жақсырақ нәтиже алу үшін CRF пайдаланыңыз.';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 және AV1 кодектері осы битрейттердің шамамен жартысымен дәл сондай сапаға жетеді.';

  @override
  String get rateAppTitle => 'Қолданбаны бағалау';

  @override
  String get proHintTitle => 'Жарнамасыз пайдалану';

  @override
  String get proHintBody =>
      'Бір реттік сатып алу арқылы қолданбадағы жарнаманы біржола алып тастай аласыз.';

  @override
  String get proHintLater => 'Кейінірек';

  @override
  String get restoreError =>
      'Сатып алуларды қалпына келтіру мүмкін болмады. Play Store қазір қолжетімсіз — қайталап көріңіз.';

  @override
  String get restoreNoPurchases => 'Бұрынғы сатып алулар табылмады.';

  @override
  String get hdrCodecSwitched =>
      'HDR бейне анықталды — түстер сақталуы үшін бұл бейнеге H.265 қолданылады.';

  @override
  String get themeTitle => 'Көрініс';

  @override
  String get themeSubtitle =>
      'Жүйелік баптауды не ашық/қараңғы тақырыпты таңдаңыз';

  @override
  String get themeSystem => 'Жүйелік';

  @override
  String get themeLight => 'Ашық';

  @override
  String get themeDark => 'Қараңғы';

  @override
  String get targetBitrateEditTooltip => 'Битрейт енгізу';

  @override
  String targetBitrateRangeHint(String range) {
    return 'Рұқсат етілген ауқым: $range';
  }

  @override
  String get hwEncoderTitle => 'Аппараттық кодер (жылдам)';

  @override
  String get hwEncoderSubtitle =>
      'Әлдеқайда жылдам, бірақ дәл сондай сапа үшін шамамен екі есе жоғары битрейт қажет. Тек битрейт режимінде.';

  @override
  String get hwEncoderHdrHint =>
      'HDR бейне — HDR сақталуы үшін бағдарламалық кодермен түрлендіріледі.';

  @override
  String get hwEncoderFallback =>
      'Аппараттық кодер қате берді — орнына бағдарламалық кодермен түрлендіріледі.';

  @override
  String hwEncoderContainerHint(String format) {
    return 'Аппараттық кодер $format пішімін қолдамайды — бейне осы пішімге бағдарламалық кодермен түрлендіріледі.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Аппараттық кодер өшірілді — ол тек битрейт режимін қолдайды.';

  @override
  String get resolutionPresetLabel => 'Үлгі';

  @override
  String get resolutionOriginal => 'Түпнұсқа';

  @override
  String get resolutionCustom => 'Арнаулы';

  @override
  String get aspectRatioLabel => 'Кадр арақатынасы';

  @override
  String get aspectOriginal => 'Түпнұсқа';

  @override
  String get aspectCustom => 'Арнаулы';

  @override
  String get fitModeLabel => 'Сәйкестендіру';

  @override
  String get fitPad => 'Жолақтар';

  @override
  String get fitCrop => 'Қию';

  @override
  String get fitStretch => 'Созу';

  @override
  String get fitModeInfoContent =>
      'Шығыс кадрының арақатынасы бастапқы бейненікінен өзгеше.\n\nЖолақтар → бүкіл кескін көрінеді, қалған бөлігін қара жолақтар толтырады\nҚию → кескіннің ортасы қалады, жиектері қиылады\nСозу → кадрды толтыру үшін кескін созылып, оның арақатынасы өзгереді';

  @override
  String get deleteOriginal => 'Түпнұсқаны жою';

  @override
  String get originalTrashed =>
      'Түпнұсқа себетке жіберілді — оны сол жерден қалпына келтіре аласыз.';

  @override
  String get originalTrashFailed => 'Түпнұсқаны жою мүмкін болмады.';

  @override
  String get burnInSubtitlesLabel => 'Субтитр қосу';

  @override
  String get burnInSubtitlesInfoContent =>
      'Тұрақты: Субтитрлер бейне кескініне жазылады. Олар кез келген ойнатқышта көрінеді және кейін өшірілмейді. HDR күйінде қалатын бейнелерде олар өте жарық көрінуі мүмкін.\n\nҚосып-өшіру: Субтитрлер бөлек жол ретінде қосылады. Бұл жолды ойнатқышта қосуға да, өшіруге де болады. Оларды барлық ойнатқыш көрсете бермейді, ал бейнемен бөліскенде жиі жоғалып кетеді. AVI және MPEG-TS үшін қолжетімді емес.\n\nSRT және ASS файлдарын қолдайды. ASS пішімдеуі мен орналасуы «Тұрақты» режимінде және MKV файлдарында толық сақталады. Басқа пішімдер пішімдеудің бір бөлігін ғана сақтайды, ал орналасуын сақтамайды.';

  @override
  String get subtitleModeBurnIn => 'Тұрақты';

  @override
  String get subtitleModeTrack => 'Қосып-өшіру';

  @override
  String get subtitleTrackEmpty => 'Бейненің таңдалған бөлігінде субтитр жоқ.';

  @override
  String get sharedVideoBusy =>
      'Алдымен ағымдағы түрлендіруді аяқтап, содан кейін бейнемен қайта бөлісіңіз.';

  @override
  String get burnInSubtitlesSelect => 'SRT не ASS файлын таңдау';

  @override
  String get burnInSubtitlesRemove => 'Субтитр файлын алып тастау';

  @override
  String get burnInSubtitlesUnsupported => '.srt немесе .ass файлын таңдаңыз.';

  @override
  String get burnInSubtitlesInvalid =>
      'Бұл субтитр файлын оқу мүмкін болмады немесе онда жарамды субтитр жоқ.';

  @override
  String get burnInSubtitlesMissing =>
      'Субтитр файлы енді қолжетімді емес. Оны қайта таңдаңыз.';

  @override
  String get subtitleTextSizeLabel => 'Мәтін өлшемі';

  @override
  String get subtitleTextSizeSmall => 'Кіші';

  @override
  String get subtitleTextSizeMedium => 'Орташа';

  @override
  String get subtitleTextSizeLarge => 'Үлкен';

  @override
  String get subtitlePositionLabel => 'Орны';

  @override
  String get subtitlePositionBottom => 'Төменде';

  @override
  String get subtitlePositionTop => 'Жоғарыда';

  @override
  String get subtitleBackgroundTitle => 'Сұр фон';

  @override
  String batchSummary(int count, String duration) {
    return '$count бейне · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'Қысқарту мен субтитрлер тек бір бейне үшін қолжетімді.';

  @override
  String batchUnreadable(int count) {
    return 'Кейбір бейнелерді оқу мүмкін болмады және олар алынып тасталды ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'Тек алғашқы $max бейне қосылды.';
  }

  @override
  String get batchRemoveVideo => 'Алып тастау';

  @override
  String get batchAudioFolderTitle => 'Аудиофайлдарды сақтау';

  @override
  String get batchAudioFolderContent =>
      'Аудиофайлдар үшін қалта таңдаңыз. Осы топтамадағы барлық файл сонда сақталады.';

  @override
  String get batchChooseFolder => 'Қалта таңдау';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Бейне $current / $total';
  }

  @override
  String get batchSkipVideo => 'Бейнені өткізу';

  @override
  String get batchCancelContent =>
      'Түрлендіріліп қойған бейнелер сақталған күйінде қалады.';

  @override
  String get batchStatusWaiting => 'Күтуде';

  @override
  String get batchStatusSaved => 'Сақталды';

  @override
  String get batchStatusFailed => 'Сәтсіз';

  @override
  String get batchStatusSkipped => 'Өткізілді';

  @override
  String batchResult(int saved, int total) {
    return '$total ішінен $saved сақталды';
  }

  @override
  String get batchDeleteOriginals => 'Түпнұсқаларды жою';

  @override
  String get batchOriginalsTrashed =>
      'Түпнұсқалар себетке жіберілді — оларды сол жерден қалпына келтіре аласыз.';

  @override
  String get batchStatusNoAudio => 'Дыбыс жоқ';

  @override
  String get noAudioTrack => 'Бұл бейнеде дыбыс жолы жоқ.';

  @override
  String get batchNoAudioTracks =>
      'Бұл бейнелердің ешқайсысында дыбыс жолы жоқ.';

  @override
  String get welcomeTitle => '«Бейне конвертер» қолданбасына қош келдіңіз';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return '«$selectButton» түймесін түртіп, сапаны таңдаңыз, содан кейін «$convertButton» түймесін басыңыз. Бәрі тікелей телефоныңызда орындалады, бейнелеріңіз ешқайда жүктелмейді.';
  }

  @override
  String get welcomeDiscover => 'Қосымша мүмкіндіктер';

  @override
  String get welcomeBatchTitle => 'Бірден бірнеше бейне';

  @override
  String get welcomeBatchDescription =>
      'Таңдау терезесінде бірнеше бейнені белгілеңіз. Олар бірдей баптаулармен бірінен соң бірі түрлендіріледі.';

  @override
  String get welcomeShareTitle => 'Тікелей галереядан';

  @override
  String get welcomeShareDescription =>
      'Галереяда бейненің «Бөлісу» түймесін түртіп, «Бейне конвертер» қолданбасын таңдаңыз.';

  @override
  String get welcomeExpertTitle => 'Сарапшы режимі';

  @override
  String get welcomeExpertDescription =>
      'Кодекті, пішімді, ажыратымдылық пен битрейтті өзіңіз таңдап, субтитрлер қосыңыз.';

  @override
  String get welcomeOutro => 'Түрлендіру сәтті өтсін!';

  @override
  String get welcomeStart => 'Бастайық';

  @override
  String get presetLabel => 'Үлгі';

  @override
  String get presetDefault => 'Әдепкі';

  @override
  String get presetModified => 'Үлгі (өзгертілген)';

  @override
  String get presetNew => 'Жаңа үлгі';

  @override
  String get presetSave => 'Үлгіні сақтау';

  @override
  String get presetName => 'Атауы';

  @override
  String get presetSaveHint =>
      'Субтитр файлы мен қысқарту аралығы сақталмайды.';

  @override
  String get presetNameTaken => 'Бұл атау бұрыннан қолданылуда.';

  @override
  String presetOverwriteContent(String name) {
    return '«$name» бұрыннан бар. Үстінен жазу керек пе?';
  }

  @override
  String get presetOverwrite => 'Үстінен жазу';

  @override
  String get presetRename => 'Үлгі атауын өзгерту';

  @override
  String get presetDelete => 'Үлгіні жою';

  @override
  String presetDeleteContent(String name) {
    return '«$name» үлгісін жою керек пе?';
  }

  @override
  String presetSaved(String name) {
    return '«$name» үлгісі сақталды.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'Субтитрлер кескінге тұрақты түрде жазылады. Олар кез келген ойнатқышта көрінеді және кейін өшірілмейді.\n\nSRT және ASS файлдарын қолдайды. «Мәтін өлшемі», «Орны» және «Қосып-өшіру» «Сарапшы» режимінде қолжетімді.';

  @override
  String get streamCopyLabel => 'Түпнұсқа (көшіру)';

  @override
  String get streamCopyInfoContent =>
      '«Түпнұсқа (көшіру)» жолды қайта кодтамай, сол күйінде сақтайды. Көшіру өте жылдам және сапа өзгермейді, бірақ файл да кішіреймейді. Бұл кодекті қолдамайтын пішімдерді таңдау мүмкін емес.';

  @override
  String get streamCopyVideoUse =>
      'Тек дыбысты түрлендіріп, кескінді өзгеріссіз қалдырғыңыз келгенде пайдалы.';

  @override
  String get streamCopyAudioUse =>
      'Тек бейнені түрлендіріп, дыбысты өзгеріссіз қалдырғыңыз келгенде ұсынылады.';

  @override
  String get streamCopyVideoHint =>
      'Бейне өзгеріссіз көшіріледі. Сапа, ажыратымдылық және кадр жиілігі түпнұсқадағыдай қалады.';

  @override
  String streamCopyStartHint(String time) {
    return 'Көшірілген бейне тек негізгі кадрдан бастала алады. Ол $time белгісінен басталады.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return 'Бейне көшірілгенде $format субтитрлерді сақтай алмайды. Басқа пішімді таңдаңыз немесе субтитрлерді алып тастаңыз.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Көшіруге болмайтын және қайта кодталатын бейнелер: $count';
  }
}
