// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get qualityLabel => 'کیفیت';

  @override
  String get quality2160pHigh => '⁦2160p⁩ بالا';

  @override
  String get quality2160pMedium => '⁦2160p⁩ متوسط';

  @override
  String get quality2160pLow => '⁦2160p⁩ پایین';

  @override
  String get quality2160pVeryLow => '⁦2160p⁩ خیلی پایین';

  @override
  String get quality1440pHigh => '⁦1440p⁩ بالا';

  @override
  String get quality1440pMedium => '⁦1440p⁩ متوسط';

  @override
  String get quality1440pLow => '⁦1440p⁩ پایین';

  @override
  String get quality1440pVeryLow => '⁦1440p⁩ خیلی پایین';

  @override
  String get quality1080pHigh => '⁦1080p⁩ بالا';

  @override
  String get quality1080pMedium => '⁦1080p⁩ متوسط';

  @override
  String get quality1080pLow => '⁦1080p⁩ پایین';

  @override
  String get quality1080pVeryLow => '⁦1080p⁩ خیلی پایین';

  @override
  String get quality720pHigh => '⁦720p⁩ بالا';

  @override
  String get quality720pMedium => '⁦720p⁩ متوسط';

  @override
  String get quality720pLow => '⁦720p⁩ پایین';

  @override
  String get quality720pVeryLow => '⁦720p⁩ خیلی پایین';

  @override
  String get quality480pHigh => '⁦480p⁩ بالا';

  @override
  String get quality480pMedium => '⁦480p⁩ متوسط';

  @override
  String get quality480pLow => '⁦480p⁩ پایین';

  @override
  String get quality480pVeryLow => '⁦480p⁩ خیلی پایین';

  @override
  String get quality360pHigh => '⁦360p⁩ بالا';

  @override
  String get quality360pMedium => '⁦360p⁩ متوسط';

  @override
  String get quality360pLow => '⁦360p⁩ پایین';

  @override
  String get quality360pVeryLow => '⁦360p⁩ خیلی پایین';

  @override
  String get mute => 'حذف صدا';

  @override
  String get ok => 'تأیید';

  @override
  String get selectVideo => 'انتخاب ویدیو';

  @override
  String get videoLoading => 'در حال بارگذاری ویدیو…';

  @override
  String get modeNormal => 'عادی';

  @override
  String get modeExpert => 'حرفه‌ای';

  @override
  String get invalidVideoFile => 'لطفاً یک فایل ویدیویی معتبر انتخاب کنید.';

  @override
  String sharedVideoReadError(String button) {
    return 'خواندن ویدیوی هم‌رسانی‌شده ممکن نشد. آن را در برنامه از طریق «$button» باز کنید.';
  }

  @override
  String get fileLoadError =>
      'خواندن ویدیو ممکن نشد. آن را به حافظه داخلی دستگاه کپی کنید و دوباره تلاش کنید.';

  @override
  String get errorDetails => 'جزئیات';

  @override
  String get previewNotAvailable =>
      'پیش‌نمایش در دسترس نیست. همچنان می‌توانید ویدیو را تبدیل کنید.';

  @override
  String get previewNotAvailableLabel =>
      'پیش‌نمایش در دسترس نیست\n(وضوح برای این دستگاه بیش از حد بالاست)';

  @override
  String get noVideoLoaded => 'لطفاً ابتدا یک ویدیو بارگذاری کنید.';

  @override
  String get cancelConversionTitle => 'تبدیل لغو شود؟';

  @override
  String get cancelConversionContent => 'پیشرفت تبدیل از بین خواهد رفت.';

  @override
  String get continueConversion => 'ادامه';

  @override
  String get cancel => 'لغو';

  @override
  String get discardVideoTitle => 'دور انداختن ویدیو؟';

  @override
  String get discardVideoContent =>
      'ویدیوی تبدیل‌شده حذف می‌شود و ذخیره نخواهد شد.';

  @override
  String get keep => 'نگه داشتن';

  @override
  String get discard => 'دور انداختن';

  @override
  String get save => 'ذخیره';

  @override
  String get saveVideoDialogTitle => 'ذخیره ویدیو';

  @override
  String get savedSuccess => 'ذخیره شد!';

  @override
  String get open => 'باز کردن';

  @override
  String get openGallery => 'باز کردن گالری';

  @override
  String get openVideo => 'باز کردن ویدیو';

  @override
  String get autoSaveTitle => 'ذخیره خودکار ویدیوها در گالری';

  @override
  String get autoSaveSubtitle =>
      'ویدیوها پس از تبدیل به‌صورت خودکار ذخیره می‌شوند.';

  @override
  String get videoCodecTitle => 'کدک ویدیو';

  @override
  String get videoCodecSubtitle => 'کدک ویدیو برای تبدیل در حالت عادی';

  @override
  String get videoCodecInfoTitle => '⁦H.264⁩، ⁦H.265/HEVC⁩ یا AV1؟';

  @override
  String get videoCodecInfoContent =>
      '⁦H.264⁩ بهترین سازگاری را دارد و تبدیل با آن معمولاً سریع‌تر است.\n\n⁦H.265/HEVC⁩ می‌تواند با کیفیت تصویری مشابه، فایل‌های کوچک‌تری بسازد، اما تبدیل با آن بیشتر طول می‌کشد. دستگاه‌ها یا برنامه‌های قدیمی‌تر ممکن است نتوانند نتیجه را پخش کنند.\n\nAV1 کدکی مدرن برای فایل‌های کم‌حجم است. دستگاه‌ها و برنامه‌های قدیمی‌تر اغلب نمی‌توانند نتیجه را پخش کنند.\n\nهمه کدگذارها درون برنامه گنجانده شده‌اند و به کدک‌های نصب‌شده روی دستگاه وابسته نیستند.';

  @override
  String get saveError =>
      'خطا در ذخیره‌سازی. ممکن است فضای ذخیره‌سازی کافی نباشد.';

  @override
  String get saveErrorOutOfMemory =>
      'حافظه رم برای ذخیره این فایل کافی نیست. کلیپ کوتاه‌تر یا کیفیت پایین‌تری را امتحان کنید.';

  @override
  String get conversionDone => 'انجام شد!';

  @override
  String conversionProgress(String percent) {
    return 'در حال تبدیل: ⁦$percent%⁩';
  }

  @override
  String conversionFailed(String error) {
    return 'تبدیل ناموفق بود: ⁦$error⁩';
  }

  @override
  String get settingsTitle => 'تنظیمات';

  @override
  String get licensesTitle => 'مجوزها';

  @override
  String get licensesSubtitle => 'مجوزهای متن‌باز این برنامه';

  @override
  String get gplLicenseTitle => 'متن مجوز ⁦GPL-3.0⁩';

  @override
  String get sourceCodeTitle => 'کد منبع (GitHub)';

  @override
  String get privacyPolicyTitle => 'سیاست حفظ حریم خصوصی';

  @override
  String get adConsentTitle => 'تنظیمات حریم خصوصی';

  @override
  String get imprintTitle => 'اطلاعات ناشر';

  @override
  String get linkOpenError => 'باز کردن پیوند ممکن نشد.';

  @override
  String get muteTooltip => 'توضیح حذف صدا';

  @override
  String get muteInfoContent =>
      'صدا را به‌طور کامل از ویدیوی تبدیل‌شده حذف می‌کند.\n\nمثلاً برای حذف نویز پس‌زمینه یا کاهش حجم فایل کاربرد دارد.';

  @override
  String estimatedSize(String size) {
    return 'حجم تخمینی: ⁦$size MB⁩';
  }

  @override
  String get convertButton => 'تبدیل';

  @override
  String get crfLabel => 'کیفیت ویدیو (CRF)';

  @override
  String get crfInfoTitle => 'CRF — کیفیت ویدیو';

  @override
  String get crfInfoContent =>
      '18 ← از نظر بصری تقریباً بدون افت کیفیت\n23 ← استاندارد (تعادل خوب)\n28 ← افت کیفیت محسوس\n51 ← پایین‌ترین کیفیت\n\nپیشنهادی: ⁦18–28⁩\n\n⁦H.265⁩: مقدار 28 نسبت به ⁦H.264⁩ با مقدار 23، فایل‌های بسیار کوچک‌تری با کیفیت اندکی پایین‌تر تولید می‌کند.';

  @override
  String get crfInfoContentWideScale =>
      '25 ← از نظر بصری تقریباً بدون افت کیفیت\n30 ← استاندارد (تعادل خوب)\n38 ← افت کیفیت محسوس\n63 ← پایین‌ترین کیفیت\n\nپیشنهادی: ⁦25–38⁩\n\nVP9 و AV1 از مقیاس ⁦0–63⁩ استفاده می‌کنند: همان مقدار، کیفیتی متفاوت از ⁦H.264/H.265⁩ دارد.';

  @override
  String get resolutionLabel => 'وضوح';

  @override
  String get resolutionInfoTitle => 'وضوح‌های رایج';

  @override
  String get resolutionInfoContent =>
      '⁦3840 × 2160 — 4K UHD⁩\n⁦2560 × 1440 — 2K QHD⁩\n⁦1920 × 1080 — Full HD⁩\n⁦1280 × 720 — HD⁩\n⁦854 × 480 — 480p⁩\n⁦640 × 360 — 360p⁩\n⁦426 × 240 — 240p⁩\n\nنکته: خالی گذاشتن یک فیلد = مقدار دیگر به‌صورت متناسب محاسبه می‌شود.';

  @override
  String get widthLabel => 'عرض';

  @override
  String get heightLabel => 'ارتفاع';

  @override
  String get emptyEqualsOriginal => 'خالی = اصلی';

  @override
  String get fpsLabel => 'نرخ فریم (FPS)';

  @override
  String get fpsInfoTitle => 'فریم بر ثانیه';

  @override
  String get fpsInfoContent =>
      'اصلی ← حفظ نرخ فریم ویدیوی اصلی\n24 ← استاندارد سینما\n25 ← استاندارد ⁦PAL/TV⁩ (اروپا)\n30 ← ⁦NTSC/TV⁩، شبکه‌های اجتماعی\n60 ← روان، بازی و ورزش';

  @override
  String get audioBitrateLabel => 'نرخ بیت صدا';

  @override
  String get silent => 'بی‌صدا';

  @override
  String get audioBitrateInfoContent =>
      'بی‌صدا ← بدون صدا\n⁦64 kbps⁩ ← گفتار، پادکست\n⁦96 kbps⁩ ← کیفیت گفتار خوب\n⁦128 kbps⁩ ← موسیقی استاندارد\n⁦192 kbps⁩ ← کیفیت صدای بالا\n⁦320 kbps⁩ ← حداکثر کیفیت MP3';

  @override
  String get audioCodecLabel => 'کدک صدا';

  @override
  String get expertVideoCodecInfoContent =>
      '⁦H.264⁩ ← بهترین سازگاری و معمولاً کدگذاری سریع‌تر\n⁦H.265⁩ ← فایل‌های کوچک‌تر با کیفیت مشابه، کدگذاری کندتر\nVP9 ← کدک باز و کارآمد برای WebM و MKV، کدگذاری نرم‌افزاری کندتر\nAV1 ← کدک مدرن برای فایل‌های کم‌حجم، فقط کدگذاری نرم‌افزاری\nXvid ← کدک قدیمی ⁦MPEG-4⁩ برای AVI و پخش‌کننده‌های قدیمی‌تر\n\nفرمت‌های خروجی زیر بر اساس کدک‌های ویدیو و صدای انتخاب‌شده فعال می‌شوند.';

  @override
  String get xvidLegacyLabel => 'Xvid (قدیمی)';

  @override
  String get av1SlowHint =>
      'AV1 فقط از کدگذاری نرم‌افزاری استفاده می‌کند و بسیار کندتر از ⁦H.264/H.265⁩ است.';

  @override
  String get av1HighResHint =>
      'برای وضوح‌های بالاتر از ⁦720p⁩، بهتر است ابتدا وضوح را کاهش دهید.';

  @override
  String get audioCodecInfoContent =>
      'AAC ← استاندارد برای MP4، بهترین سازگاری\nMP3 ← کدک قدیمی و بسیار رایج\nOpus ← مدرن و کارآمد، عالی برای WebM و MKV\nAC3 ← ⁦Dolby Digital⁩، فقط برای منابع صدای فراگیر (⁦≥ 3⁩ کانال) نمایش داده می‌شود\nVorbis ← کدک باز برای WebM و MKV\n\nفرمت‌های خروجی ناسازگار به‌صورت خودکار غیرفعال می‌شوند.';

  @override
  String get outputFormatLabel => 'فرمت خروجی';

  @override
  String get outputFormatInfoContent =>
      'MP4 ← همه‌کاره، بهترین سازگاری\nMKV ← کانتینر انعطاف‌پذیر برای همه کدک‌های موجود\nMOV ← مناسب برای جریان‌های کاری ⁦Apple/QuickTime⁩\nAVI ← فرمت قدیمی با کدک Xvid\n⁦MPEG-TS⁩ ← جریان انتقال برای تلویزیون و پخش آنلاین\nWebM ← فرمت مدرن وب با VP9 همراه با Opus یا Vorbis\n\nفرمت‌های ناسازگار کم‌رنگ نمایش داده می‌شوند. انتخاب هرکدام به‌طور خودکار کدک ویدیوی پیش‌فرض آن و در صورت نیاز کدک صدای سازگار را اعمال می‌کند.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '⁦$videoCodec + $audioCodec⁩ در این فرمت‌ها پشتیبانی می‌شود: ⁦$formats⁩';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'فرمت خروجی به ⁦$format⁩ تغییر یافت.';
  }

  @override
  String get orig => 'اصلی';

  @override
  String get resolutionExplainTitle => 'وضوح‌ها چه معنایی دارند؟';

  @override
  String get resolutionExplainContent =>
      '⁦360p (640×360)⁩ ← فایل خیلی کوچک،\nمثلاً برای WhatsApp\n\n⁦480p (854×480)⁩ ← وضوح استاندارد (SD)\n\n⁦720p (1280×720)⁩ ← HD، مناسب برای دستگاه‌های همراه\n\n⁦1080p (1920×1080)⁩ ← ⁦Full HD⁩، استاندارد برای\nYouTube و تلویزیون\n\nبالا/متوسط/پایین کیفیت را در همان وضوح نشان می‌دهد — بالاتر = فایل بزرگ‌تر.';

  @override
  String get resolutionTooltip => 'توضیح وضوح‌ها';

  @override
  String get trimArea => 'بازه کوتاه کردن';

  @override
  String trimStartLabel(String time) {
    return 'شروع: ⁦$time⁩';
  }

  @override
  String trimEndLabel(String time) {
    return 'پایان: ⁦$time⁩';
  }

  @override
  String get trimStartHere => 'شروع از اینجا';

  @override
  String get trimEndHere => 'پایان در اینجا';

  @override
  String get trimNudgeEarlier => '⁦0.1⁩ ثانیه زودتر';

  @override
  String get trimNudgeLater => '⁦0.1⁩ ثانیه دیرتر';

  @override
  String get adLoading => 'در حال بارگذاری تبلیغ…';

  @override
  String get convertedPrefix => 'تبدیل_';

  @override
  String get removeAdsTitle => 'حذف تبلیغات';

  @override
  String removeAdsSubtitle(String price) {
    return 'خرید یک‌باره – ⁦$price⁩';
  }

  @override
  String get removeAdsActiveTitle => 'بدون تبلیغ ✓';

  @override
  String get removeAdsActiveSubtitle => 'سپاس از حمایت شما!';

  @override
  String get restorePurchasesTitle => 'بازیابی خرید';

  @override
  String get purchaseButton => 'خرید';

  @override
  String get purchaseError => 'خرید ناموفق بود. لطفاً دوباره تلاش کنید.';

  @override
  String get purchaseSuccess => 'ممنون! تبلیغات غیرفعال شد.';

  @override
  String get appName => 'مبدل ویدیو';

  @override
  String get audioOnly => 'فقط صدا';

  @override
  String get audioOnlyTooltip => 'توضیح فقط صدا';

  @override
  String get audioOnlyInfoContent =>
      'فقط تراک صوتی را از ویدیو استخراج می‌کند — بدون تصویر.\n\nحالت عادی: MP3 با ⁦192 kbps⁩.\nحالت حرفه‌ای: کدک و نرخ بیت از تنظیمات صدا.\n\nمثلاً برای ذخیره موسیقی یا پادکست از ویدیوها کاربرد دارد.';

  @override
  String get aspectLocked => 'نسبت تصویر قفل است';

  @override
  String get aspectUnlocked => 'نسبت تصویر آزاد است';

  @override
  String get cpuWarningTitle => 'فایل بزرگ';

  @override
  String get cpuWarningContent =>
      'این ویدیو طولانی‌تر از 5 دقیقه است. در دستگاه‌های قدیمی‌تر، تبدیل ممکن است باعث مصرف بالای پردازنده شود — این طبیعی است.\n\nمی‌توانید گوشی را کنار بگذارید؛ برنامه در پس‌زمینه به کار خود ادامه می‌دهد.';

  @override
  String get cpuWarningCheckbox => 'دیگر نمایش داده نشود';

  @override
  String get storageWarningTitle => 'فضای ذخیره‌سازی کافی نیست';

  @override
  String storageWarningContent(String available, String required) {
    return 'دستگاه شما فقط ⁦$available MB⁩ فضای خالی دارد. برای این تبدیل حدود ⁦$required MB⁩ فضا لازم است. لطفاً ابتدا کمی فضا خالی کنید.';
  }

  @override
  String get feedbackTitle => 'بازخورد و پشتیبانی';

  @override
  String get feedbackSubtitle => 'ارسال گزارش خطا، پیشنهاد یا بازخورد';

  @override
  String get feedbackCategoryLabel => 'دسته‌بندی';

  @override
  String get feedbackCategoryBug => 'گزارش خطا';

  @override
  String get feedbackCategoryFeature => 'پیشنهاد ویژگی';

  @override
  String get feedbackCategoryFeedback => 'بازخورد عمومی';

  @override
  String get feedbackMessageHint => 'موضوع خود را شرح دهید…';

  @override
  String get feedbackSendButton => 'ارسال';

  @override
  String get notificationPermissionTitle => 'تبدیل در پس‌زمینه';

  @override
  String get notificationPermissionContent =>
      'به برنامه اجازه دهید اعلان‌ها را نمایش دهد تا تبدیل هنگام استفاده از برنامه‌های دیگر ادامه پیدا کند. بدون این مجوز، برنامه باید باز بماند.';

  @override
  String get notificationPermissionNotNow => 'الان نه';

  @override
  String get notificationPermissionAllow => 'اجازه دادن';

  @override
  String get notificationPermissionDenied =>
      'برای تبدیل در پس‌زمینه، اعلان‌ها را در تنظیمات فعال کنید.';

  @override
  String get notificationPermissionOpenSettings => 'تنظیمات';

  @override
  String get backButton => 'بازگشت';

  @override
  String get appSettingsTitle => 'تنظیمات برنامه';

  @override
  String get appSettingsSubtitle => 'ذخیره خودکار و تنظیمات حریم خصوصی';

  @override
  String get openSourceTitle => 'متن‌باز';

  @override
  String get openSourceSubtitle => 'مجوزها و کد منبع';

  @override
  String get openSourceLicensesTitle => 'مجوزهای متن‌باز';

  @override
  String get legalSectionTitle => 'حقوقی';

  @override
  String get proSectionTitle => 'نسخه Pro';

  @override
  String get encodingModeLabel => 'حالت کدگذاری';

  @override
  String get encodingModeCrf => 'کیفیت (CRF)';

  @override
  String get encodingModeBitrate => 'نرخ بیت';

  @override
  String get audioTrackLabel => 'تراک صوتی';

  @override
  String get audioTrackAll => 'همهٔ تراک‌های صوتی';

  @override
  String get audioTrackDefault => 'تراک پیش‌فرض';

  @override
  String get audioTrackInfoContent =>
      'بعضی ویدیوها چند تراک صوتی دارند، مثلاً به زبان‌های مختلف. انتخاب کنید کدام‌یک حفظ شود.\n\nاگر همهٔ تراک‌های صوتی را نگه دارید، فایل بزرگ‌تر می‌شود. فقط در پخش‌کننده‌هایی که از آن پشتیبانی می‌کنند می‌توانید بین آن‌ها جابه‌جا شوید.\n\nممکن است پیش‌نمایش تراک صوتی دیگری را پخش کند.';

  @override
  String get audioChannelsLabel => 'کانال‌های صدا';

  @override
  String get audioChannelsInfoContent =>
      'اصلی ← حفظ چیدمان کانال‌های منبع\nاستریو ← ⁦2.0⁩ (در صورت نیاز، کانال‌های بیشتر در دو کانال ترکیب می‌شوند)\nمونو ← 1 کانال (کوچک‌ترین فایل)\n⁦5.1⁩ ← صدای فراگیر 6 کاناله (فقط برای منابع فراگیر)\n\nترکیب کانال‌ها برای کاهش تعدادشان (مثلاً ⁦5.1⁩ ← استریو) پشتیبانی می‌شود. افزایش تعداد کانال‌ها در دسترس نیست.';

  @override
  String get audioChannelOriginal => 'اصلی';

  @override
  String get audioChannelStereo => 'استریو';

  @override
  String get audioChannelMono => 'مونو';

  @override
  String get targetBitrateLabel => 'نرخ بیت هدف';

  @override
  String get targetBitrateInfoTitle => 'نرخ بیت هدف';

  @override
  String get targetBitrateInfoContent =>
      '⁦500 kbps–2 Mbps⁩ ← فشرده‌سازی زیاد، پیام‌رسان‌ها\n⁦4–8 Mbps⁩ ← کیفیت استاندارد/خوب در ⁦1080p⁩\n⁦12 Mbps⁩ ← کیفیت بالا در ⁦1080p⁩ / کیفیت پایین در ⁦4K⁩\n⁦20 Mbps⁩ ← کیفیت پخش آنلاین ⁦4K⁩\n\nمقدار دلخواه: از آیکون مداد استفاده کنید (⁦500–100000 kbps⁩)\n\nبرخلاف CRF، کیفیت ممکن است در صحنه‌های مختلف تغییر کند. برای نتیجه بهتر با همان حجم فایل از CRF استفاده کنید.';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 و AV1 با حدود نیمی از این نرخ‌های بیت به همان کیفیت می‌رسند.';

  @override
  String get rateAppTitle => 'امتیاز به برنامه';

  @override
  String get proHintTitle => 'استفاده بدون تبلیغات';

  @override
  String get proHintBody =>
      'با یک بار خرید می‌توانید تبلیغات را برای همیشه از برنامه حذف کنید.';

  @override
  String get proHintLater => 'بعداً';

  @override
  String get restoreError =>
      'بازیابی خریدها ممکن نشد. Play Store در حال حاضر در دسترس نیست — لطفاً دوباره تلاش کنید.';

  @override
  String get restoreNoPurchases => 'خرید قبلی پیدا نشد.';

  @override
  String get hdrCodecSwitched =>
      'ویدیوی HDR شناسایی شد — برای حفظ رنگ‌ها، این ویدیو با ⁦H.265⁩ تبدیل می‌شود.';

  @override
  String get themeTitle => 'ظاهر';

  @override
  String get themeSubtitle => 'پیروی از سیستم یا انتخاب پوسته روشن یا تیره';

  @override
  String get themeSystem => 'سیستم';

  @override
  String get themeLight => 'روشن';

  @override
  String get themeDark => 'تیره';

  @override
  String get targetBitrateEditTooltip => 'وارد کردن نرخ بیت';

  @override
  String targetBitrateRangeHint(String range) {
    return 'بازه مجاز: ⁦$range⁩';
  }

  @override
  String get hwEncoderTitle => 'کدگذار سخت‌افزاری (سریع)';

  @override
  String get hwEncoderSubtitle =>
      'بسیار سریع‌تر است، اما برای همان کیفیت به نرخ بیتی حدوداً دو برابر نیاز دارد. فقط در حالت نرخ بیت.';

  @override
  String get hwEncoderHdrHint =>
      'ویدیوی HDR — با کدگذار نرم‌افزاری تبدیل می‌شود تا HDR حفظ شود.';

  @override
  String get hwEncoderFallback =>
      'کدگذار سخت‌افزاری ناموفق بود — تبدیل با کدگذار نرم‌افزاری انجام می‌شود.';

  @override
  String hwEncoderContainerHint(String format) {
    return '⁦$format⁩ توسط کدگذار سخت‌افزاری پشتیبانی نمی‌شود — این فرمت با کدگذار نرم‌افزاری تبدیل می‌شود.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'کدگذار سخت‌افزاری خاموش شد — فقط از حالت نرخ بیت پشتیبانی می‌کند.';

  @override
  String get resolutionPresetLabel => 'پیش‌تنظیم';

  @override
  String get resolutionOriginal => 'اصلی';

  @override
  String get resolutionCustom => 'سفارشی';

  @override
  String get aspectRatioLabel => 'نسبت تصویر';

  @override
  String get aspectOriginal => 'اصلی';

  @override
  String get aspectCustom => 'سفارشی';

  @override
  String get fitModeLabel => 'تطبیق';

  @override
  String get fitPad => 'نوار سیاه';

  @override
  String get fitCrop => 'برش';

  @override
  String get fitStretch => 'کشیدن';

  @override
  String get fitModeInfoContent =>
      'نسبت تصویر مقصد با نسبت تصویر ویدیو متفاوت است.\n\nنوار سیاه ← کل تصویر دیده می‌شود و نوارهای سیاه بقیه کادر را پر می‌کنند\nبرش ← بخش میانی تصویر حفظ می‌شود و لبه‌ها حذف می‌شوند\nکشیدن ← تصویر کشیده می‌شود تا کادر را پر کند و تناسب اصلی آن به هم می‌خورد';

  @override
  String get deleteOriginal => 'حذف فایل اصلی';

  @override
  String get originalTrashed =>
      'فایل اصلی به سطل زباله منتقل شد — می‌توانید آن را از آنجا بازیابی کنید.';

  @override
  String get originalTrashFailed => 'حذف فایل اصلی ممکن نشد.';

  @override
  String get burnInSubtitlesLabel => 'افزودن زیرنویس';

  @override
  String get burnInSubtitlesInfoContent =>
      'دائمی: زیرنویس‌ها روی تصویر ویدیو حک می‌شوند. در همه پخش‌کننده‌ها نمایش داده می‌شوند و بعداً نمی‌توان آن‌ها را خاموش کرد. در ویدیوهایی که در حالت HDR باقی می‌مانند، ممکن است خیلی روشن به نظر برسند.\n\nروشن/خاموش: زیرنویس‌ها به‌عنوان یک تراک جداگانه اضافه می‌شوند و می‌توان آن‌ها را در پخش‌کننده روشن یا خاموش کرد. برخی پخش‌کننده‌ها زیرنویس‌ها را نمایش نمی‌دهند و هنگام اشتراک‌گذاری ویدیو، زیرنویس‌ها اغلب از بین می‌روند. برای AVI و ⁦MPEG-TS⁩ در دسترس نیست.\n\nاز فایل‌های SRT و ASS پشتیبانی می‌کند. قالب‌بندی و موقعیت زیرنویس‌های ASS در حالت دائمی و در فایل‌های MKV به‌طور کامل حفظ می‌شود. سایر فرمت‌ها فقط بخشی از قالب‌بندی را حفظ می‌کنند و موقعیت‌ها را حفظ نمی‌کنند.';

  @override
  String get subtitleModeBurnIn => 'دائمی';

  @override
  String get subtitleModeTrack => 'روشن/خاموش';

  @override
  String get subtitleTrackEmpty =>
      'در بخش انتخاب‌شده ویدیو هیچ زیرنویسی وجود ندارد.';

  @override
  String get sharedVideoBusy =>
      'لطفاً ابتدا تبدیل فعلی را به پایان برسانید، سپس ویدیو را دوباره به اشتراک بگذارید.';

  @override
  String get burnInSubtitlesSelect => 'انتخاب فایل SRT یا ASS';

  @override
  String get burnInSubtitlesRemove => 'حذف فایل زیرنویس';

  @override
  String get burnInSubtitlesUnsupported =>
      'لطفاً یک فایل ⁦.srt⁩ یا ⁦.ass⁩ انتخاب کنید.';

  @override
  String get burnInSubtitlesInvalid =>
      'این فایل زیرنویس قابل خواندن نیست یا زیرنویس معتبری ندارد.';

  @override
  String get burnInSubtitlesMissing =>
      'فایل زیرنویس دیگر در دسترس نیست. لطفاً دوباره انتخاب کنید.';

  @override
  String get subtitleTextSizeLabel => 'اندازه متن';

  @override
  String get subtitleTextSizeSmall => 'کوچک';

  @override
  String get subtitleTextSizeMedium => 'متوسط';

  @override
  String get subtitleTextSizeLarge => 'بزرگ';

  @override
  String get subtitlePositionLabel => 'موقعیت';

  @override
  String get subtitlePositionBottom => 'پایین';

  @override
  String get subtitlePositionTop => 'بالا';

  @override
  String get subtitleBackgroundTitle => 'پس‌زمینه خاکستری';

  @override
  String batchSummary(int count, String duration) {
    return '$count ویدیو · ⁦$duration⁩';
  }

  @override
  String get batchOnlySingleHint =>
      'کوتاه کردن و زیرنویس فقط برای یک ویدیو در دسترس است.';

  @override
  String batchUnreadable(int count) {
    return 'برخی ویدیوها قابل خواندن نبودند و کنار گذاشته شدند ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'فقط $max ویدیوی اول اضافه شد.';
  }

  @override
  String get batchRemoveVideo => 'حذف';

  @override
  String get batchAudioFolderTitle => 'ذخیره فایل‌های صوتی';

  @override
  String get batchAudioFolderContent =>
      'پوشه‌ای برای فایل‌های صوتی انتخاب کنید. همه فایل‌های این دسته آنجا ذخیره می‌شوند.';

  @override
  String get batchChooseFolder => 'انتخاب پوشه';

  @override
  String batchProgressTitle(int current, int total) {
    return 'ویدیوی $current از $total';
  }

  @override
  String get batchSkipVideo => 'رد کردن ویدیو';

  @override
  String get batchCancelContent =>
      'ویدیوهایی که تبدیلشان به پایان رسیده، در محل ذخیره باقی می‌مانند.';

  @override
  String get batchStatusWaiting => 'در انتظار';

  @override
  String get batchStatusSaved => 'ذخیره شد';

  @override
  String get batchStatusFailed => 'ناموفق';

  @override
  String get batchStatusSkipped => 'رد شد';

  @override
  String batchResult(int saved, int total) {
    return '$saved از $total ذخیره شد';
  }

  @override
  String get batchDeleteOriginals => 'حذف فایل‌های اصلی';

  @override
  String get batchOriginalsTrashed =>
      'فایل‌های اصلی به سطل زباله منتقل شدند — می‌توانید آن‌ها را از آنجا بازیابی کنید.';

  @override
  String get batchStatusNoAudio => 'بدون صدا';

  @override
  String get noAudioTrack => 'این ویدیو تراک صوتی ندارد.';

  @override
  String get batchNoAudioTracks => 'هیچ‌کدام از این ویدیوها تراک صوتی ندارند.';

  @override
  String get welcomeTitle => 'به مبدل ویدیو خوش آمدید';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'روی «$selectButton» ضربه بزنید، یک کیفیت انتخاب کنید و سپس «$convertButton» را بزنید. همه چیز مستقیماً روی گوشی شما انجام می‌شود و ویدیوهایتان هرگز آپلود نمی‌شوند.';
  }

  @override
  String get welcomeDiscover => 'امکانات بیشتر';

  @override
  String get welcomeBatchTitle => 'تبدیل چند ویدیو در یک نوبت';

  @override
  String get welcomeBatchDescription =>
      'در صفحه انتخاب، چند ویدیو را انتخاب کنید. آن‌ها یکی پس از دیگری با همان تنظیمات تبدیل می‌شوند.';

  @override
  String get welcomeShareTitle => 'مستقیماً از گالری';

  @override
  String get welcomeShareDescription =>
      'در گالری، روی «اشتراک‌گذاری» یک ویدیو ضربه بزنید و «مبدل ویدیو» را انتخاب کنید.';

  @override
  String get welcomeExpertTitle => 'حالت حرفه‌ای';

  @override
  String get welcomeExpertDescription =>
      'کدک، فرمت، وضوح و نرخ بیت را خودتان تعیین کنید و زیرنویس اضافه کنید.';

  @override
  String get welcomeOutro => 'از تبدیل ویدیوها لذت ببرید!';

  @override
  String get welcomeStart => 'شروع';

  @override
  String get presetLabel => 'پیش‌تنظیم';

  @override
  String get presetDefault => 'پیش‌فرض';

  @override
  String get presetModified => 'پیش‌تنظیم (تغییریافته)';

  @override
  String get presetNew => 'پیش‌تنظیم جدید';

  @override
  String get presetSave => 'ذخیره پیش‌تنظیم';

  @override
  String get presetName => 'نام';

  @override
  String get presetSaveHint => 'فایل زیرنویس و بازه کوتاه کردن ذخیره نمی‌شوند.';

  @override
  String get presetNameTaken => 'این نام قبلاً استفاده شده است.';

  @override
  String presetOverwriteContent(String name) {
    return '«⁦$name⁩» از قبل وجود دارد. جایگزین شود؟';
  }

  @override
  String get presetOverwrite => 'جایگزینی';

  @override
  String get presetRename => 'تغییر نام پیش‌تنظیم';

  @override
  String get presetDelete => 'حذف پیش‌تنظیم';

  @override
  String presetDeleteContent(String name) {
    return 'پیش‌تنظیم «⁦$name⁩» حذف شود؟';
  }

  @override
  String presetSaved(String name) {
    return 'پیش‌تنظیم «⁦$name⁩» ذخیره شد.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'زیرنویس‌ها به‌صورت دائمی روی تصویر حک می‌شوند. در همه پخش‌کننده‌ها نمایش داده می‌شوند و بعداً نمی‌توان آن‌ها را خاموش کرد.\n\nاز فایل‌های SRT و ASS پشتیبانی می‌کند. اندازه متن، موقعیت و حالت «روشن/خاموش» زیرنویس در حالت حرفه‌ای در دسترس است.';

  @override
  String get streamCopyLabel => 'اصلی (کپی)';

  @override
  String get streamCopyInfoContent =>
      'اصلی (کپی) تراک را همان‌طور که هست و بدون کدگذاری مجدد نگه می‌دارد. این روش بسیار سریع است و هیچ افت کیفیتی ندارد، اما حجم فایل هم کمتر نمی‌شود. فرمت‌هایی که از این کدک پشتیبانی نمی‌کنند، غیرفعال می‌شوند.';

  @override
  String get streamCopyVideoUse =>
      'اگر فقط می‌خواهید صدا را تبدیل کنید و تصویر بدون تغییر بماند، کاربردی است.';

  @override
  String get streamCopyAudioUse =>
      'اگر فقط می‌خواهید ویدیو را تبدیل کنید و صدا بدون تغییر بماند، پیشنهاد می‌شود.';

  @override
  String get streamCopyVideoHint =>
      'ویدیو بدون تغییر کپی می‌شود. کیفیت، وضوح و نرخ فریم مانند نسخه اصلی باقی می‌مانند.';

  @override
  String streamCopyStartHint(String time) {
    return 'ویدیوی کپی‌شده فقط می‌تواند از یک فریم کلیدی شروع شود. ویدیو از ⁦$time⁩ شروع می‌شود.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return '⁦$format⁩ هنگام کپی کردن ویدیو نمی‌تواند زیرنویس را در خود نگه دارد. فرمت دیگری انتخاب کنید یا زیرنویس را حذف کنید.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'ویدیوهایی که قابل کپی نیستند و کدگذاری مجدد می‌شوند: $count';
  }
}
