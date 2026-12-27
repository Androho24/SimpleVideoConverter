// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get qualityLabel => 'الجودة';

  @override
  String get quality2160pHigh => '⁦2160p⁩ عالية';

  @override
  String get quality2160pMedium => '⁦2160p⁩ متوسطة';

  @override
  String get quality2160pLow => '⁦2160p⁩ منخفضة';

  @override
  String get quality2160pVeryLow => '⁦2160p⁩ منخفضة جداً';

  @override
  String get quality1440pHigh => '⁦1440p⁩ عالية';

  @override
  String get quality1440pMedium => '⁦1440p⁩ متوسطة';

  @override
  String get quality1440pLow => '⁦1440p⁩ منخفضة';

  @override
  String get quality1440pVeryLow => '⁦1440p⁩ منخفضة جداً';

  @override
  String get quality1080pHigh => '⁦1080p⁩ عالية';

  @override
  String get quality1080pMedium => '⁦1080p⁩ متوسطة';

  @override
  String get quality1080pLow => '⁦1080p⁩ منخفضة';

  @override
  String get quality1080pVeryLow => '⁦1080p⁩ منخفضة جداً';

  @override
  String get quality720pHigh => '⁦720p⁩ عالية';

  @override
  String get quality720pMedium => '⁦720p⁩ متوسطة';

  @override
  String get quality720pLow => '⁦720p⁩ منخفضة';

  @override
  String get quality720pVeryLow => '⁦720p⁩ منخفضة جداً';

  @override
  String get quality480pHigh => '⁦480p⁩ عالية';

  @override
  String get quality480pMedium => '⁦480p⁩ متوسطة';

  @override
  String get quality480pLow => '⁦480p⁩ منخفضة';

  @override
  String get quality480pVeryLow => '⁦480p⁩ منخفضة جداً';

  @override
  String get quality360pHigh => '⁦360p⁩ عالية';

  @override
  String get quality360pMedium => '⁦360p⁩ متوسطة';

  @override
  String get quality360pLow => '⁦360p⁩ منخفضة';

  @override
  String get quality360pVeryLow => '⁦360p⁩ منخفضة جداً';

  @override
  String get mute => 'كتم الصوت';

  @override
  String get ok => 'موافق';

  @override
  String get selectVideo => 'اختر فيديو';

  @override
  String get videoLoading => 'جارٍ تحميل الفيديو…';

  @override
  String get modeNormal => 'عادي';

  @override
  String get modeExpert => 'خبير';

  @override
  String get invalidVideoFile => 'يرجى اختيار ملف فيديو صالح.';

  @override
  String sharedVideoReadError(String button) {
    return 'تعذّرت قراءة الفيديو الذي تمت مشاركته. افتحه في التطبيق عبر «$button».';
  }

  @override
  String get fileLoadError =>
      'تعذّرت قراءة الفيديو. انسخه إلى الذاكرة الداخلية للجهاز وحاول مجدداً.';

  @override
  String get errorDetails => 'التفاصيل';

  @override
  String get previewNotAvailable =>
      'المعاينة غير متاحة. لا يزال بالإمكان تحويل الفيديو.';

  @override
  String get previewNotAvailableLabel =>
      'المعاينة غير متاحة\n(الدقة أعلى من قدرات هذا الجهاز)';

  @override
  String get noVideoLoaded => 'يرجى تحميل فيديو أولاً.';

  @override
  String get cancelConversionTitle => 'إلغاء التحويل؟';

  @override
  String get cancelConversionContent => 'سيُفقد تقدّم التحويل.';

  @override
  String get continueConversion => 'متابعة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get discardVideoTitle => 'تجاهل الفيديو؟';

  @override
  String get discardVideoContent => 'سيتم حذف الفيديو المحوّل ولن يُحفظ.';

  @override
  String get keep => 'إبقاء';

  @override
  String get discard => 'تجاهل';

  @override
  String get save => 'حفظ';

  @override
  String get saveVideoDialogTitle => 'حفظ الفيديو';

  @override
  String get savedSuccess => 'تم الحفظ!';

  @override
  String get open => 'فتح';

  @override
  String get openGallery => 'فتح المعرض';

  @override
  String get openVideo => 'فتح الفيديو';

  @override
  String get autoSaveTitle => 'حفظ الفيديوهات تلقائياً في المعرض';

  @override
  String get autoSaveSubtitle => 'تُحفظ الفيديوهات تلقائياً بعد التحويل.';

  @override
  String get videoCodecTitle => 'ترميز الفيديو';

  @override
  String get videoCodecSubtitle => 'ترميز الفيديو للتحويل في الوضع العادي';

  @override
  String get videoCodecInfoTitle => '⁦H.264⁩ أم ⁦H.265/HEVC⁩ أم ⁦AV1⁩؟';

  @override
  String get videoCodecInfoContent =>
      'يوفّر ⁦H.264⁩ أفضل توافق وغالباً ما يكون تحويله أسرع.\n\nيمكن لـ⁦H.265/HEVC⁩ إنتاج ملفات أصغر بجودة بصرية مماثلة، لكن التحويل يستغرق وقتاً أطول. قد لا تتمكّن الأجهزة أو التطبيقات الأقدم من تشغيل النتيجة.\n\n⁦AV1⁩ ترميز حديث مصمّم للملفات الصغيرة. غالباً لا تتمكّن الأجهزة والتطبيقات الأقدم من تشغيل النتيجة.\n\nجميع المُرمّزات مدمجة في التطبيق ولا تعتمد على برامج الترميز المثبّتة على الجهاز.';

  @override
  String get saveError => 'خطأ في الحفظ. قد لا تتوفر مساحة تخزين كافية.';

  @override
  String get saveErrorOutOfMemory =>
      'الذاكرة غير كافية لحفظ هذا الملف. جرّب مقطعاً أقصر أو جودة أقل.';

  @override
  String get conversionDone => 'تم!';

  @override
  String conversionProgress(String percent) {
    return 'جارٍ التحويل: ⁦$percent%⁩';
  }

  @override
  String conversionFailed(String error) {
    return 'فشل التحويل: ⁦$error⁩';
  }

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get licensesTitle => 'التراخيص';

  @override
  String get licensesSubtitle => 'تراخيص المصادر المفتوحة لهذا التطبيق';

  @override
  String get gplLicenseTitle => 'نص ترخيص ⁦GPL-3.0⁩';

  @override
  String get sourceCodeTitle => 'الشيفرة المصدرية (⁦GitHub⁩)';

  @override
  String get privacyPolicyTitle => 'سياسة الخصوصية';

  @override
  String get adConsentTitle => 'إعدادات الخصوصية';

  @override
  String get imprintTitle => 'بيانات الناشر';

  @override
  String get linkOpenError => 'تعذّر فتح الرابط.';

  @override
  String get muteTooltip => 'شرح كتم الصوت';

  @override
  String get muteInfoContent =>
      'يزيل الصوت تماماً من الفيديو المحوّل.\n\nمفيد مثلاً لإزالة ضوضاء الخلفية أو تقليل حجم الملف.';

  @override
  String estimatedSize(String size) {
    return 'الحجم التقديري: ⁦$size MB⁩';
  }

  @override
  String get convertButton => 'تحويل';

  @override
  String get crfLabel => 'جودة الفيديو (⁦CRF⁩)';

  @override
  String get crfInfoTitle => '⁦CRF⁩ — جودة الفيديو';

  @override
  String get crfInfoContent =>
      '18 ← فقدان شبه معدوم بصرياً\n23 ← قياسي (توازن جيد)\n28 ← فقدان ملحوظ في الجودة\n51 ← أدنى جودة\n\nالموصى به: ⁦18–28⁩\n\n⁦H.265⁩: القيمة 28 تنتج ملفات أصغر بكثير بجودة أقل قليلاً من ⁦H.264⁩ عند 23.';

  @override
  String get crfInfoContentWideScale =>
      '25 ← فقدان شبه معدوم بصرياً\n30 ← قياسي (توازن جيد)\n38 ← فقدان ملحوظ في الجودة\n63 ← أدنى جودة\n\nالموصى به: ⁦25–38⁩\n\nيستخدم ⁦VP9⁩ و⁦AV1⁩ مقياس ⁦0–63⁩: القيمة نفسها تعطي جودة مختلفة مقارنةً بـ⁦H.264/H.265⁩.';

  @override
  String get resolutionLabel => 'الدقة';

  @override
  String get resolutionInfoTitle => 'درجات الدقة الشائعة';

  @override
  String get resolutionInfoContent =>
      '⁦3840 × 2160⁩ — ⁦4K UHD⁩\n⁦2560 × 1440⁩ — ⁦2K QHD⁩\n⁦1920 × 1080⁩ — ⁦Full HD⁩\n⁦1280 × 720⁩ — ⁦HD⁩\n⁦854 × 480⁩ — ⁦480p⁩\n⁦640 × 360⁩ — ⁦360p⁩\n⁦426 × 240⁩ — ⁦240p⁩\n\nتلميح: اترك أحد الحقلين فارغاً = يُحسب الآخر تلقائياً بما يحفظ التناسب.';

  @override
  String get widthLabel => 'العرض';

  @override
  String get heightLabel => 'الارتفاع';

  @override
  String get emptyEqualsOriginal => 'فارغ = الأصلي';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'إطار في الثانية';

  @override
  String get fpsInfoContent =>
      'الأصل ← الاحتفاظ بمعدل إطارات الفيديو الأصلي\n24 ← المعيار السينمائي\n25 ← معيار ⁦PAL/TV⁩ (أوروبا)\n30 ← ⁦NTSC/TV⁩، وسائل التواصل الاجتماعي\n60 ← حركة سلسة، الألعاب، الرياضة';

  @override
  String get audioBitrateLabel => 'معدل بت الصوت';

  @override
  String get silent => 'صامت';

  @override
  String get audioBitrateInfoContent =>
      'صامت ← بدون صوت\n⁦64 kbps⁩ ← حديث، بودكاست\n⁦96 kbps⁩ ← جودة حديث جيدة\n⁦128 kbps⁩ ← موسيقى قياسية\n⁦192 kbps⁩ ← جودة صوت عالية\n⁦320 kbps⁩ ← أعلى جودة لـ⁦MP3⁩';

  @override
  String get audioCodecLabel => 'ترميز الصوت';

  @override
  String get expertVideoCodecInfoContent =>
      '⁦H.264⁩ ← أفضل توافق وترميز أسرع غالباً\n⁦H.265⁩ ← ملفات أصغر بجودة مماثلة، ترميز أبطأ\n⁦VP9⁩ ← ترميز مفتوح وفعّال لـ⁦WebM⁩ و⁦MKV⁩، ترميز برمجي أبطأ\n⁦AV1⁩ ← ترميز حديث للملفات الصغيرة، ترميز برمجي فقط\n⁦Xvid⁩ ← ترميز ⁦MPEG-4⁩ قديم لـ⁦AVI⁩ والمشغّلات الأقدم\n\nتُفعَّل صيغ الإخراج أدناه وفقاً لترميزي الفيديو والصوت المحدّدين.';

  @override
  String get xvidLegacyLabel => '⁦Xvid⁩ (قديم)';

  @override
  String get av1SlowHint =>
      'يستخدم ⁦AV1⁩ الترميز البرمجي فقط وهو أبطأ بكثير من ⁦H.264/H.265⁩.';

  @override
  String get av1HighResHint =>
      'لدرجات الدقة الأعلى من ⁦720p⁩، يُنصح بتقليل الدقة أولاً.';

  @override
  String get audioCodecInfoContent =>
      '⁦AAC⁩ ← المعيار لـ⁦MP4⁩، أفضل توافق\n⁦MP3⁩ ← ترميز قديم واسع الانتشار\n⁦Opus⁩ ← حديث وفعّال، مثالي لـ⁦WebM⁩ و⁦MKV⁩\n⁦AC3⁩ ← ⁦Dolby Digital⁩، يظهر فقط للمصادر المحيطية (≥ 3 قنوات)\n⁦Vorbis⁩ ← ترميز مفتوح لـ⁦WebM⁩ و⁦MKV⁩\n\nتُعطَّل صيغ الإخراج غير المتوافقة تلقائياً.';

  @override
  String get outputFormatLabel => 'صيغة الإخراج';

  @override
  String get outputFormatInfoContent =>
      '⁦MP4⁩ ← شامل، أفضل توافق\n⁦MKV⁩ ← حاوية مرنة لجميع برامج الترميز المتاحة\n⁦MOV⁩ ← لمسارات عمل ⁦Apple/QuickTime⁩\n⁦AVI⁩ ← صيغة قديمة تستخدم ⁦Xvid⁩\n⁦MPEG-TS⁩ ← بث نقل للتلفزيون والبث المباشر\n⁦WebM⁩ ← صيغة ويب حديثة تستخدم ⁦VP9⁩ مع ⁦Opus⁩ أو ⁦Vorbis⁩\n\nتظهر الصيغ غير المتوافقة باهتة. يؤدي اختيار إحداها إلى تطبيق ترميز الفيديو الافتراضي لها تلقائياً، وترميز صوت متوافق عند الحاجة.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '⁦$videoCodec + $audioCodec⁩ مدعوم في: ⁦$formats⁩';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'تم تغيير صيغة الإخراج إلى ⁦$format⁩.';
  }

  @override
  String get orig => 'الأصل';

  @override
  String get resolutionExplainTitle => 'ماذا تعني درجات الدقة؟';

  @override
  String get resolutionExplainContent =>
      '⁦360p (640×360)⁩ ← ملف صغير جداً،\nمثلاً لتطبيق ⁦WhatsApp⁩\n\n⁦480p (854×480)⁩ ← دقة قياسية (⁦SD⁩)\n\n⁦720p (1280×720)⁩ ← ⁦HD⁩، مناسبة للهواتف\n\n⁦1080p (1920×1080)⁩ ← ⁦Full HD⁩، المعيار\nلتطبيق ⁦YouTube⁩ والتلفزيون\n\nعالية/متوسطة/منخفضة تصف الجودة عند الدقة نفسها — الأعلى = ملف أكبر.';

  @override
  String get resolutionTooltip => 'شرح درجات الدقة';

  @override
  String get trimArea => 'نطاق الاقتطاع';

  @override
  String trimStartLabel(String time) {
    return 'البداية: ⁦$time⁩';
  }

  @override
  String trimEndLabel(String time) {
    return 'النهاية: ⁦$time⁩';
  }

  @override
  String get trimStartHere => 'البداية هنا';

  @override
  String get trimEndHere => 'النهاية هنا';

  @override
  String get trimNudgeEarlier => 'أبكر بـ ⁦0.1⁩ ث';

  @override
  String get trimNudgeLater => 'لاحقاً بـ ⁦0.1⁩ ث';

  @override
  String get adLoading => 'جارٍ تحميل الإعلان…';

  @override
  String get convertedPrefix => 'محول_';

  @override
  String get removeAdsTitle => 'إزالة الإعلانات';

  @override
  String removeAdsSubtitle(String price) {
    return 'شراء لمرة واحدة – ⁦$price⁩';
  }

  @override
  String get removeAdsActiveTitle => 'بدون إعلانات ✓';

  @override
  String get removeAdsActiveSubtitle => 'شكراً لدعمك!';

  @override
  String get restorePurchasesTitle => 'استعادة الشراء';

  @override
  String get purchaseButton => 'شراء';

  @override
  String get purchaseError => 'فشلت عملية الشراء. يرجى المحاولة مجدداً.';

  @override
  String get purchaseSuccess => 'شكراً لك! تم تعطيل الإعلانات.';

  @override
  String get appName => 'محول الفيديو';

  @override
  String get audioOnly => 'الصوت فقط';

  @override
  String get audioOnlyTooltip => 'شرح الصوت فقط';

  @override
  String get audioOnlyInfoContent =>
      'يستخرج مسار الصوت فقط من الفيديو — بدون صورة.\n\nالوضع العادي: ⁦MP3⁩ بمعدل ⁦192 kbps⁩.\nوضع الخبير: الترميز ومعدل البت من إعدادات الصوت.\n\nمفيد مثلاً لحفظ الموسيقى أو البودكاست من الفيديوهات.';

  @override
  String get aspectLocked => 'نسبة الأبعاد مقفلة';

  @override
  String get aspectUnlocked => 'نسبة الأبعاد غير مقفلة';

  @override
  String get cpuWarningTitle => 'ملف كبير';

  @override
  String get cpuWarningContent =>
      'مدة هذا الفيديو أطول من 5 دقائق. على الأجهزة الأقدم قد يسبّب التحويل استهلاكاً مرتفعاً للمعالج — وهذا أمر طبيعي.\n\nيمكنك وضع هاتفك جانباً؛ سيستمر التطبيق في العمل بالخلفية.';

  @override
  String get cpuWarningCheckbox => 'عدم الإظهار مجدداً';

  @override
  String get storageWarningTitle => 'مساحة التخزين غير كافية';

  @override
  String storageWarningContent(String available, String required) {
    return 'لا يتوفر على جهازك سوى ⁦$available MB⁩ من المساحة الفارغة، بينما يحتاج التحويل إلى نحو ⁦$required MB⁩. يرجى توفير بعض المساحة أولاً.';
  }

  @override
  String get feedbackTitle => 'الملاحظات والدعم';

  @override
  String get feedbackSubtitle => 'أرسل الأخطاء أو الاقتراحات أو الملاحظات';

  @override
  String get feedbackCategoryLabel => 'الفئة';

  @override
  String get feedbackCategoryBug => 'الإبلاغ عن خطأ';

  @override
  String get feedbackCategoryFeature => 'اقتراح ميزة';

  @override
  String get feedbackCategoryFeedback => 'ملاحظات عامة';

  @override
  String get feedbackMessageHint => 'صف مشكلتك…';

  @override
  String get feedbackSendButton => 'إرسال';

  @override
  String get notificationPermissionTitle => 'التحويل في الخلفية';

  @override
  String get notificationPermissionContent =>
      'اسمح بالإشعارات حتى يستمر التحويل أثناء استخدامك لتطبيقات أخرى. بدون ذلك يجب إبقاء التطبيق مفتوحاً.';

  @override
  String get notificationPermissionNotNow => 'ليس الآن';

  @override
  String get notificationPermissionAllow => 'سماح';

  @override
  String get notificationPermissionDenied =>
      'فعّل الإشعارات في الإعدادات للتحويل في الخلفية.';

  @override
  String get notificationPermissionOpenSettings => 'الإعدادات';

  @override
  String get backButton => 'رجوع';

  @override
  String get appSettingsTitle => 'إعدادات التطبيق';

  @override
  String get appSettingsSubtitle => 'الحفظ التلقائي وإعدادات الخصوصية';

  @override
  String get openSourceTitle => 'المصادر المفتوحة';

  @override
  String get openSourceSubtitle => 'التراخيص والشيفرة المصدرية';

  @override
  String get openSourceLicensesTitle => 'تراخيص المصادر المفتوحة';

  @override
  String get legalSectionTitle => 'قانوني';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'وضع الترميز';

  @override
  String get encodingModeCrf => 'الجودة (⁦CRF⁩)';

  @override
  String get encodingModeBitrate => 'معدل البت';

  @override
  String get audioTrackLabel => 'مسار الصوت';

  @override
  String get audioTrackAll => 'كل مسارات الصوت';

  @override
  String get audioTrackDefault => 'المسار الافتراضي';

  @override
  String get audioTrackInfoContent =>
      'تحتوي بعض الفيديوهات على عدة مسارات صوتية، بلغات مختلفة مثلاً. اختر المسار الذي تريد الاحتفاظ به.\n\nإذا احتفظت بكل مسارات الصوت، يزداد حجم الملف. ولا يمكنك التبديل بينها إلا في المشغّلات التي تدعم ذلك.\n\nقد تشغّل المعاينة مساراً صوتياً آخر.';

  @override
  String get audioChannelsLabel => 'قنوات الصوت';

  @override
  String get audioChannelsInfoContent =>
      'الأصلي ← الاحتفاظ بتوزيع قنوات المصدر\nستيريو ← ⁦2.0⁩ (دمج للقنوات عند الحاجة)\nأحادي ← قناة واحدة (أصغر حجم للملف)\n⁦5.1⁩ ← صوت محيطي بـ 6 قنوات (للمصادر المحيطية فقط)\n\nيدعم دمج القنوات للأقل (مثل ⁦5.1⁩ ← ستيريو)، ولا يوفّر زيادتها.';

  @override
  String get audioChannelOriginal => 'الأصلي';

  @override
  String get audioChannelStereo => 'ستيريو';

  @override
  String get audioChannelMono => 'أحادي';

  @override
  String get targetBitrateLabel => 'معدل البت المستهدف';

  @override
  String get targetBitrateInfoTitle => 'معدل البت المستهدف';

  @override
  String get targetBitrateInfoContent =>
      '⁦500 kbps–2 Mbps⁩ ← ضغط قوي، لتطبيقات المراسلة\n⁦4–8 Mbps⁩ ← جودة قياسية/جيدة عند ⁦1080p⁩\n⁦12 Mbps⁩ ← جودة عالية عند ⁦1080p⁩ / جودة منخفضة عند ⁦4K⁩\n⁦20 Mbps⁩ ← جودة البث بدقة ⁦4K⁩\n\nقيمة مخصّصة: استخدم أيقونة القلم (⁦500–100000 kbps⁩)\n\nعلى عكس ⁦CRF⁩، قد تتفاوت الجودة حسب المشهد. استخدم ⁦CRF⁩ لنتائج أفضل بنفس حجم الملف.';

  @override
  String get targetBitrateWideScaleHint =>
      'يحقق ⁦VP9⁩ و⁦AV1⁩ الجودة نفسها بنحو نصف معدلات البت هذه.';

  @override
  String get rateAppTitle => 'تقييم التطبيق';

  @override
  String get proHintTitle => 'استخدم التطبيق بدون إعلانات';

  @override
  String get proHintBody =>
      'بشراء لمرة واحدة يمكنك إزالة الإعلانات من التطبيق بشكل دائم.';

  @override
  String get proHintLater => 'لاحقاً';

  @override
  String get restoreError =>
      'تعذّرت استعادة المشتريات. متجر ⁦Play Store⁩ غير متاح حالياً — يرجى المحاولة مجدداً.';

  @override
  String get restoreNoPurchases => 'لم يُعثر على مشتريات سابقة.';

  @override
  String get hdrCodecSwitched =>
      'تم اكتشاف فيديو ⁦HDR⁩ — سيُستخدم ⁦H.265⁩ لهذا الفيديو للحفاظ على الألوان.';

  @override
  String get themeTitle => 'المظهر';

  @override
  String get themeSubtitle => 'اتباع إعداد النظام أو اختيار مظهر فاتح أو داكن';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get targetBitrateEditTooltip => 'إدخال معدل البت';

  @override
  String targetBitrateRangeHint(String range) {
    return 'النطاق المسموح: ⁦$range⁩';
  }

  @override
  String get hwEncoderTitle => 'المُرمّز العتادي (سريع)';

  @override
  String get hwEncoderSubtitle =>
      'أسرع بكثير، لكنه يحتاج إلى نحو ضعف معدل البت لنفس الجودة. لوضع معدل البت فقط.';

  @override
  String get hwEncoderHdrHint =>
      'فيديو ⁦HDR⁩ — سيتم تحويله عبر المُرمّز البرمجي للحفاظ على ⁦HDR⁩.';

  @override
  String get hwEncoderFallback =>
      'فشل المُرمّز العتادي — جارٍ التحويل عبر المُرمّز البرمجي بدلاً منه.';

  @override
  String hwEncoderContainerHint(String format) {
    return 'الصيغة ⁦$format⁩ غير مدعومة في المُرمّز العتادي — سيتم تحويل هذه الصيغة عبر المُرمّز البرمجي.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'تم إيقاف المُرمّز العتادي — فهو يدعم وضع معدل البت فقط.';

  @override
  String get resolutionPresetLabel => 'إعداد مسبق';

  @override
  String get resolutionOriginal => 'الأصلية';

  @override
  String get resolutionCustom => 'مخصّصة';

  @override
  String get aspectRatioLabel => 'نسبة الأبعاد';

  @override
  String get aspectOriginal => 'الأصلية';

  @override
  String get aspectCustom => 'مخصّصة';

  @override
  String get fitModeLabel => 'الملاءمة';

  @override
  String get fitPad => 'أشرطة';

  @override
  String get fitCrop => 'قص';

  @override
  String get fitStretch => 'تمديد';

  @override
  String get fitModeInfoContent =>
      'نسبة أبعاد الإخراج تختلف عن الفيديو.\n\nأشرطة ← تبقى الصورة كاملة ظاهرة وتملأ الأشرطة السوداء الباقي\nقص ← يُحتفظ بالوسط وتُزال الحواف\nتمديد ← تتشوّه الصورة وتُمدَّد لملء الإطار';

  @override
  String get deleteOriginal => 'حذف الأصل';

  @override
  String get originalTrashed =>
      'تم نقل الأصل إلى سلة المهملات — يمكنك استعادته من هناك.';

  @override
  String get originalTrashFailed => 'تعذّر حذف الملف الأصلي.';

  @override
  String get burnInSubtitlesLabel => 'إضافة ترجمة';

  @override
  String get burnInSubtitlesInfoContent =>
      'دائمة: تُدمج الترجمة داخل صورة الفيديو، فتظهر في كل مشغّل ولا يمكن إيقافها لاحقاً. في الفيديوهات التي تبقى بصيغة ⁦HDR⁩ قد تبدو شديدة السطوع.\n\nقابلة للتبديل: تُضاف الترجمة كمسار منفصل يمكن تشغيله وإيقافه في المشغّل. لا يعرضها كل مشغّل، وغالباً ما تُفقد عند مشاركة الفيديو. غير متاحة لصيغتي ⁦AVI⁩ و⁦MPEG-TS⁩.\n\nيدعم ملفات ⁦SRT⁩ و⁦ASS⁩. تُحفظ تنسيقات ⁦ASS⁩ ومواضعها بالكامل عندما تكون دائمة وفي ملفات ⁦MKV⁩. أما الصيغ الأخرى فتحتفظ بجزء من التنسيق فقط دون المواضع.';

  @override
  String get subtitleModeBurnIn => 'دائمة';

  @override
  String get subtitleModeTrack => 'قابلة للتبديل';

  @override
  String get subtitleTrackEmpty => 'لا توجد ترجمة في الجزء المحدّد من الفيديو.';

  @override
  String get sharedVideoBusy =>
      'يرجى إنهاء التحويل الحالي أولاً، ثم مشاركة الفيديو مجدداً.';

  @override
  String get burnInSubtitlesSelect => 'اختر ملف ⁦SRT⁩ أو ⁦ASS⁩';

  @override
  String get burnInSubtitlesRemove => 'إزالة ملف الترجمة';

  @override
  String get burnInSubtitlesUnsupported => 'يرجى اختيار ملف ⁦.srt⁩ أو ⁦.ass⁩.';

  @override
  String get burnInSubtitlesInvalid =>
      'تعذّرت قراءة ملف الترجمة هذا أو أنه لا يحتوي على ترجمة صالحة.';

  @override
  String get burnInSubtitlesMissing =>
      'ملف الترجمة لم يعد متوفراً. يرجى اختياره مجدداً.';

  @override
  String get subtitleTextSizeLabel => 'حجم النص';

  @override
  String get subtitleTextSizeSmall => 'صغير';

  @override
  String get subtitleTextSizeMedium => 'متوسط';

  @override
  String get subtitleTextSizeLarge => 'كبير';

  @override
  String get subtitlePositionLabel => 'الموضع';

  @override
  String get subtitlePositionBottom => 'أسفل';

  @override
  String get subtitlePositionTop => 'أعلى';

  @override
  String get subtitleBackgroundTitle => 'خلفية رمادية';

  @override
  String batchSummary(int count, String duration) {
    return '$count فيديوهات · ⁦$duration⁩';
  }

  @override
  String get batchOnlySingleHint => 'الاقتطاع والترجمة متاحان لفيديو واحد فقط.';

  @override
  String batchUnreadable(int count) {
    return 'تعذّرت قراءة بعض الفيديوهات فتم استبعادها ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'تمت إضافة أول $max من الفيديوهات فقط.';
  }

  @override
  String get batchRemoveVideo => 'إزالة';

  @override
  String get batchAudioFolderTitle => 'حفظ ملفات الصوت';

  @override
  String get batchAudioFolderContent =>
      'اختر مجلداً لملفات الصوت. ستُحفظ جميع ملفات هذه الدفعة فيه.';

  @override
  String get batchChooseFolder => 'اختر مجلداً';

  @override
  String batchProgressTitle(int current, int total) {
    return 'الفيديو $current من $total';
  }

  @override
  String get batchSkipVideo => 'تخطّي الفيديو';

  @override
  String get batchCancelContent => 'الفيديوهات التي اكتمل تحويلها تبقى محفوظة.';

  @override
  String get batchStatusWaiting => 'بالانتظار';

  @override
  String get batchStatusSaved => 'محفوظ';

  @override
  String get batchStatusFailed => 'فشل';

  @override
  String get batchStatusSkipped => 'تم التخطي';

  @override
  String batchResult(int saved, int total) {
    return 'تم حفظ $saved من $total';
  }

  @override
  String get batchDeleteOriginals => 'حذف الأصول';

  @override
  String get batchOriginalsTrashed =>
      'تم نقل الأصول إلى سلة المهملات — يمكنك استعادتها من هناك.';

  @override
  String get batchStatusNoAudio => 'بدون صوت';

  @override
  String get noAudioTrack => 'لا يحتوي هذا الفيديو على مسار صوتي.';

  @override
  String get batchNoAudioTracks =>
      'لا يحتوي أيٌّ من هذه الفيديوهات على مسار صوتي.';

  @override
  String get welcomeTitle => 'مرحباً بك في محول الفيديو';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'اضغط على «$selectButton»، اختر الجودة ثم اضغط «$convertButton». تتم العملية بالكامل على هاتفك مباشرةً، ولا تُرفع فيديوهاتك إلى أي مكان.';
  }

  @override
  String get welcomeDiscover => 'اكتشف المزيد';

  @override
  String get welcomeBatchTitle => 'عدة فيديوهات دفعةً واحدة';

  @override
  String get welcomeBatchDescription =>
      'حدّد عدة فيديوهات في أداة الاختيار، وسيتم تحويلها تباعاً بالإعدادات نفسها.';

  @override
  String get welcomeShareTitle => 'مباشرةً من المعرض';

  @override
  String get welcomeShareDescription =>
      'في المعرض، اضغط على «مشاركة» لأي فيديو واختر «محول الفيديو».';

  @override
  String get welcomeExpertTitle => 'وضع الخبير';

  @override
  String get welcomeExpertDescription =>
      'اختر بنفسك الترميز والصيغة والدقة ومعدل البت، وأضف الترجمة.';

  @override
  String get welcomeOutro => 'نتمنى لك تحويلاً ممتعاً!';

  @override
  String get welcomeStart => 'هيا نبدأ';

  @override
  String get presetLabel => 'إعداد مسبق';

  @override
  String get presetDefault => 'افتراضي';

  @override
  String get presetModified => 'إعداد مسبق (معدّل)';

  @override
  String get presetNew => 'إعداد مسبق جديد';

  @override
  String get presetSave => 'حفظ الإعداد المسبق';

  @override
  String get presetName => 'الاسم';

  @override
  String get presetSaveHint => 'لا يُحفظ ملف الترجمة ولا نطاق الاقتطاع.';

  @override
  String get presetNameTaken => 'هذا الاسم مستخدم بالفعل.';

  @override
  String presetOverwriteContent(String name) {
    return '«⁦$name⁩» موجود بالفعل. هل تريد استبداله؟';
  }

  @override
  String get presetOverwrite => 'استبدال';

  @override
  String get presetRename => 'إعادة تسمية الإعداد المسبق';

  @override
  String get presetDelete => 'حذف الإعداد المسبق';

  @override
  String presetDeleteContent(String name) {
    return 'هل تريد حذف الإعداد المسبق «⁦$name⁩»؟';
  }

  @override
  String presetSaved(String name) {
    return 'تم حفظ الإعداد المسبق «⁦$name⁩».';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'تُدمج الترجمة بشكل دائم في الصورة، فتظهر في كل مشغّل ولا يمكن إيقافها لاحقاً.\n\nيدعم ملفات ⁦SRT⁩ و⁦ASS⁩. يتوفر حجم النص والموضع والترجمة القابلة للتبديل في وضع الخبير.';

  @override
  String get streamCopyLabel => 'الأصل (نسخ)';

  @override
  String get streamCopyInfoContent =>
      'يحافظ خيار «الأصل (نسخ)» على المسار كما هو دون إعادة ترميز. هذه العملية سريعة جداً ولا تفقد أي جودة، لكن حجم الملف لا يصغر أيضاً. الصيغ التي لا تدعم ترميز المسار تكون معطّلة.';

  @override
  String get streamCopyVideoUse =>
      'مفيد إذا كنت تريد تحويل الصوت فقط وإبقاء الصورة دون تغيير.';

  @override
  String get streamCopyAudioUse =>
      'موصى به إذا كنت تريد تحويل الفيديو فقط وإبقاء الصوت دون تغيير.';

  @override
  String get streamCopyVideoHint =>
      'يُنسخ الفيديو دون تغيير. تبقى الجودة والدقة ومعدل الإطارات كما في الأصل.';

  @override
  String streamCopyStartHint(String time) {
    return 'لا يمكن للفيديو المنسوخ أن يبدأ إلا عند إطار رئيسي. سيبدأ عند ⁦$time⁩.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return 'لا يمكن لصيغة ⁦$format⁩ احتواء الترجمة عند نسخ الفيديو. اختر صيغة أخرى أو أزل الترجمة.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'فيديوهات لا يمكن نسخها وسيُعاد ترميزها: $count';
  }
}
