// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get qualityLabel => 'معیار';

  @override
  String get quality2160pHigh => '⁦2160p⁩ اعلیٰ';

  @override
  String get quality2160pMedium => '⁦2160p⁩ درمیانہ';

  @override
  String get quality2160pLow => '⁦2160p⁩ کم';

  @override
  String get quality2160pVeryLow => '⁦2160p⁩ بہت کم';

  @override
  String get quality1440pHigh => '⁦1440p⁩ اعلیٰ';

  @override
  String get quality1440pMedium => '⁦1440p⁩ درمیانہ';

  @override
  String get quality1440pLow => '⁦1440p⁩ کم';

  @override
  String get quality1440pVeryLow => '⁦1440p⁩ بہت کم';

  @override
  String get quality1080pHigh => '⁦1080p⁩ اعلیٰ';

  @override
  String get quality1080pMedium => '⁦1080p⁩ درمیانہ';

  @override
  String get quality1080pLow => '⁦1080p⁩ کم';

  @override
  String get quality1080pVeryLow => '⁦1080p⁩ بہت کم';

  @override
  String get quality720pHigh => '⁦720p⁩ اعلیٰ';

  @override
  String get quality720pMedium => '⁦720p⁩ درمیانہ';

  @override
  String get quality720pLow => '⁦720p⁩ کم';

  @override
  String get quality720pVeryLow => '⁦720p⁩ بہت کم';

  @override
  String get quality480pHigh => '⁦480p⁩ اعلیٰ';

  @override
  String get quality480pMedium => '⁦480p⁩ درمیانہ';

  @override
  String get quality480pLow => '⁦480p⁩ کم';

  @override
  String get quality480pVeryLow => '⁦480p⁩ بہت کم';

  @override
  String get quality360pHigh => '⁦360p⁩ اعلیٰ';

  @override
  String get quality360pMedium => '⁦360p⁩ درمیانہ';

  @override
  String get quality360pLow => '⁦360p⁩ کم';

  @override
  String get quality360pVeryLow => '⁦360p⁩ بہت کم';

  @override
  String get mute => 'آواز ہٹائیں';

  @override
  String get ok => 'ٹھیک ہے';

  @override
  String get selectVideo => 'ویڈیو منتخب کریں';

  @override
  String get videoLoading => 'ویڈیو لوڈ ہو رہی ہے…';

  @override
  String get modeNormal => 'عام';

  @override
  String get modeExpert => 'ایکسپرٹ';

  @override
  String get invalidVideoFile => 'درست ویڈیو فائل منتخب کریں۔';

  @override
  String sharedVideoReadError(String button) {
    return 'شیئر کی گئی ویڈیو پڑھی نہیں جا سکی۔ اسے ایپ میں «$button» کے ذریعے کھولیں۔';
  }

  @override
  String get fileLoadError =>
      'ویڈیو پڑھی نہیں جا سکی۔ اسے اپنے آلے کے اندرونی اسٹوریج میں کاپی کریں اور دوبارہ کوشش کریں۔';

  @override
  String get errorDetails => 'تفصیلات';

  @override
  String get previewNotAvailable =>
      'پیش منظر دستیاب نہیں۔ آپ پھر بھی ویڈیو تبدیل کر سکتے ہیں۔';

  @override
  String get previewNotAvailableLabel =>
      'پیش منظر دستیاب نہیں\n(اس آلے کے لیے ریزولوشن بہت زیادہ ہے)';

  @override
  String get noVideoLoaded => 'پہلے کوئی ویڈیو لوڈ کریں۔';

  @override
  String get cancelConversionTitle => 'تبدیلی منسوخ کریں؟';

  @override
  String get cancelConversionContent => 'اب تک کی پیش رفت ضائع ہو جائے گی۔';

  @override
  String get continueConversion => 'جاری رکھیں';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get discardVideoTitle => 'ویڈیو ضائع کریں؟';

  @override
  String get discardVideoContent =>
      'تبدیل شدہ ویڈیو محفوظ کیے بغیر حذف ہو جائے گی۔';

  @override
  String get keep => 'رکھیں';

  @override
  String get discard => 'ضائع کریں';

  @override
  String get save => 'محفوظ کریں';

  @override
  String get saveVideoDialogTitle => 'ویڈیو محفوظ کریں';

  @override
  String get savedSuccess => 'محفوظ ہو گئی!';

  @override
  String get open => 'کھولیں';

  @override
  String get openGallery => 'گیلری کھولیں';

  @override
  String get openVideo => 'ویڈیو کھولیں';

  @override
  String get autoSaveTitle => 'ویڈیوز خودکار طور پر گیلری میں محفوظ کریں';

  @override
  String get autoSaveSubtitle =>
      'تبدیلی کے بعد ویڈیوز خودکار طور پر محفوظ ہو جاتی ہیں۔';

  @override
  String get videoCodecTitle => 'ویڈیو کوڈیک';

  @override
  String get videoCodecSubtitle => 'عام موڈ میں ویڈیو تبدیل کرنے کا کوڈیک';

  @override
  String get videoCodecInfoTitle => '⁦H.264⁩، ⁦H.265/HEVC⁩ یا ⁦AV1⁩؟';

  @override
  String get videoCodecInfoContent =>
      '⁦H.264⁩ سب سے زیادہ آلات اور ایپس پر چلتا ہے اور عموماً تبدیلی بھی تیز ہوتی ہے۔\n\n⁦H.265/HEVC⁩ تقریباً اسی تصویری معیار پر چھوٹی فائلیں بنا سکتا ہے، لیکن تبدیلی میں زیادہ وقت لگتا ہے۔ بعض پرانے آلات یا ایپس یہ فائلیں نہیں چلا پاتے۔\n\n⁦AV1⁩ چھوٹی فائلوں کے لیے بنایا گیا جدید کوڈیک ہے۔ پرانے آلات اور ایپس اکثر یہ فائلیں نہیں چلا پاتے۔\n\nتمام انکوڈر ایپ میں شامل ہیں اور آلے پر نصب کوڈیکس پر منحصر نہیں ہیں۔';

  @override
  String get saveError =>
      'فائل محفوظ نہیں ہو سکی۔ ممکن ہے اسٹوریج میں کافی جگہ نہ ہو۔';

  @override
  String get saveErrorOutOfMemory =>
      'اس فائل کو محفوظ کرنے کے لیے کافی میموری نہیں ہے۔ چھوٹی ویڈیو یا کم معیار کے ساتھ دوبارہ کوشش کریں۔';

  @override
  String get conversionDone => 'مکمل!';

  @override
  String conversionProgress(String percent) {
    return 'تبدیل ہو رہی ہے: ⁦$percent%⁩';
  }

  @override
  String conversionFailed(String error) {
    return 'تبدیلی ناکام: ⁦$error⁩';
  }

  @override
  String get settingsTitle => 'ترتیبات';

  @override
  String get licensesTitle => 'لائسنس';

  @override
  String get licensesSubtitle => 'اس ایپ کے اوپن سورس لائسنس';

  @override
  String get gplLicenseTitle => '⁦GPL-3.0⁩ لائسنس کا متن';

  @override
  String get sourceCodeTitle => 'سورس کوڈ (⁦GitHub⁩)';

  @override
  String get privacyPolicyTitle => 'رازداری کی پالیسی';

  @override
  String get adConsentTitle => 'رازداری کی ترتیبات';

  @override
  String get imprintTitle => 'فراہم کنندہ کی معلومات';

  @override
  String get linkOpenError => 'لنک نہیں کھل سکا۔';

  @override
  String get muteTooltip => 'آواز ہٹانے کے بارے میں';

  @override
  String get muteInfoContent =>
      'تبدیل شدہ ویڈیو سے آواز مکمل طور پر ہٹا دی جاتی ہے۔\n\nیہ پس منظر کا شور ہٹانے یا فائل کا سائز کم کرنے کے کام آتا ہے۔';

  @override
  String estimatedSize(String size) {
    return 'اندازاً سائز: ⁦$size MB⁩';
  }

  @override
  String get convertButton => 'تبدیل کریں';

  @override
  String get crfLabel => 'ویڈیو کا معیار (⁦CRF⁩)';

  @override
  String get crfInfoTitle => '⁦CRF⁩ — ویڈیو کا معیار';

  @override
  String get crfInfoContent =>
      '18 ← معیار میں تقریباً کوئی فرق نظر نہیں آتا\n23 ← معیاری (اچھا توازن)\n28 ← معیار میں کمی نظر آتی ہے\n51 ← سب سے کم معیار\n\nتجویز کردہ حد: ⁦18–28⁩\n\n⁦H.265⁩ میں 28 رکھنے سے ⁦H.264⁩ میں 23 کے مقابلے میں فائلیں کافی چھوٹی بنتی ہیں اور معیار کچھ کم ہوتا ہے۔';

  @override
  String get crfInfoContentWideScale =>
      '25 ← معیار میں تقریباً کوئی فرق نظر نہیں آتا\n30 ← معیاری (اچھا توازن)\n38 ← معیار میں کمی نظر آتی ہے\n63 ← سب سے کم معیار\n\nتجویز کردہ حد: ⁦25–38⁩\n\n⁦VP9⁩ اور ⁦AV1⁩ کا پیمانہ ⁦0–63⁩ ہے۔ اس پر ایک ہی قدر سے ⁦H.264/H.265⁩ کے مقابلے میں مختلف معیار ملتا ہے۔';

  @override
  String get resolutionLabel => 'ریزولوشن';

  @override
  String get resolutionInfoTitle => 'عام ریزولوشنز';

  @override
  String get resolutionInfoContent =>
      '⁦3840 × 2160 — 4K UHD⁩\n⁦2560 × 1440 — 2K QHD⁩\n⁦1920 × 1080 — Full HD⁩\n⁦1280 × 720 — HD⁩\n⁦854 × 480 — 480p⁩\n⁦640 × 360 — 360p⁩\n⁦426 × 240 — 240p⁩\n\nمشورہ: ایک خانہ خالی چھوڑیں، اس کی قدر کا حساب دوسرے خانے کی قدر کے لحاظ سے خود بخود لگایا جائے گا۔';

  @override
  String get widthLabel => 'چوڑائی';

  @override
  String get heightLabel => 'اونچائی';

  @override
  String get emptyEqualsOriginal => 'خالی = اصل';

  @override
  String get fpsLabel => 'فریم ریٹ';

  @override
  String get fpsInfoTitle => 'فریم فی سیکنڈ';

  @override
  String get fpsInfoContent =>
      'اصل ← اصل ویڈیو کا فریم ریٹ برقرار رکھیں\n24 ← سنیما کا معیار\n25 ← ⁦PAL/TV⁩ کا معیار (یورپ)\n30 ← ⁦NTSC/TV⁩، سوشل میڈیا\n60 ← ہموار منظر، گیمنگ اور کھیل';

  @override
  String get audioBitrateLabel => 'آڈیو بٹ ریٹ';

  @override
  String get silent => 'بے آواز';

  @override
  String get audioBitrateInfoContent =>
      'بے آواز ← کوئی آواز نہیں\n⁦64 kbps⁩ ← گفتگو، پوڈکاسٹ\n⁦96 kbps⁩ ← گفتگو کی اچھی آواز\n⁦128 kbps⁩ ← موسیقی کے لیے عام معیار\n⁦192 kbps⁩ ← اعلیٰ معیار کی آواز\n⁦320 kbps⁩ ← ⁦MP3⁩ کا بہترین معیار';

  @override
  String get audioCodecLabel => 'آڈیو کوڈیک';

  @override
  String get expertVideoCodecInfoContent =>
      '⁦H.264⁩ ← سب سے زیادہ آلات اور ایپس پر چلتا ہے، عموماً تیز انکوڈنگ\n⁦H.265⁩ ← تقریباً اسی معیار پر چھوٹی فائلیں، سست انکوڈنگ\n⁦VP9⁩ ← ⁦WebM⁩ اور ⁦MKV⁩ کے لیے مؤثر اوپن کوڈیک، سافٹ ویئر انکوڈنگ سست ہے\n⁦AV1⁩ ← چھوٹی فائلوں کے لیے جدید کوڈیک، صرف سافٹ ویئر سے انکوڈنگ\n⁦Xvid⁩ ← ⁦AVI⁩ اور پرانے پلیئرز کے لیے پرانا ⁦MPEG-4⁩ کوڈیک\n\nنیچے وہی آؤٹ پٹ فارمیٹس دستیاب ہیں جو منتخب ویڈیو اور آڈیو کوڈیکس کے ساتھ کام کرتے ہیں۔';

  @override
  String get xvidLegacyLabel => '⁦Xvid⁩ (پرانا)';

  @override
  String get av1SlowHint =>
      '⁦AV1⁩ کی انکوڈنگ صرف سافٹ ویئر سے ہوتی ہے اور ⁦H.264/H.265⁩ کے مقابلے میں کافی سست ہے۔';

  @override
  String get av1HighResHint =>
      'اگر ریزولوشن ⁦720p⁩ سے زیادہ ہے تو پہلے اسے کم کرنے پر غور کریں۔';

  @override
  String get audioCodecInfoContent =>
      'AAC ← ⁦MP4⁩ کے لیے معیاری، سب سے زیادہ آلات اور ایپس پر چلتا ہے\nMP3 ← پرانا، عام استعمال کا کوڈیک\nOpus ← جدید اور مؤثر، ⁦WebM⁩ اور ⁦MKV⁩ کے لیے موزوں\nAC3 ← ⁦Dolby Digital⁩، صرف سراؤنڈ آڈیو کے لیے دکھایا جاتا ہے (⁦≥ 3⁩ چینل)\nVorbis ← ⁦WebM⁩ اور ⁦MKV⁩ کے لیے اوپن کوڈیک\n\nغیر موافق آؤٹ پٹ فارمیٹس خودکار طور پر غیر فعال ہو جاتے ہیں۔';

  @override
  String get outputFormatLabel => 'آؤٹ پٹ فارمیٹ';

  @override
  String get outputFormatInfoContent =>
      'MP4 ← سب سے زیادہ آلات اور ایپس پر چلنے والا عام فارمیٹ\nMKV ← ایسا لچک دار کنٹینر جس میں یہاں کے تمام کوڈیکس استعمال ہو سکتے ہیں\nMOV ← ⁦Apple/QuickTime⁩ میں کام کے لیے\nAVI ← ⁦Xvid⁩ استعمال کرنے والا پرانا فارمیٹ\n⁦MPEG-TS⁩ ← ٹی وی اور اسٹریمنگ کے لیے ٹرانسپورٹ اسٹریم\nWebM ← ویب کا جدید فارمیٹ، ⁦VP9⁩ کے ساتھ ⁦Opus⁩ یا ⁦Vorbis⁩ استعمال کرتا ہے\n\nغیر موافق فارمیٹس مدھم نظر آتے ہیں۔ اگر آپ ایسا فارمیٹ منتخب کریں تو اس کا طے شدہ ویڈیو کوڈیک اور ضرورت پڑنے پر موافق آڈیو کوڈیک خودکار طور پر منتخب ہو جاتا ہے۔';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '⁦$videoCodec + $audioCodec⁩ کے لیے موافق فارمیٹس: ⁦$formats⁩';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'آؤٹ پٹ فارمیٹ بدل کر ⁦$format⁩ کر دیا گیا۔';
  }

  @override
  String get orig => 'اصل';

  @override
  String get resolutionExplainTitle => 'ریزولوشن کی ان سطحوں کا کیا مطلب ہے؟';

  @override
  String get resolutionExplainContent =>
      '⁦360p (640×360)⁩ ← بہت چھوٹی فائل،\nمثلاً ⁦WhatsApp⁩ کے لیے\n\n⁦480p (854×480)⁩ ← معیاری ریزولوشن (⁦SD⁩)\n\n⁦720p (1280×720)⁩ ← ⁦HD⁩، موبائل آلات کے لیے موزوں\n\n⁦1080p (1920×1080)⁩ ← ⁦Full HD⁩،\n⁦YouTube⁩ اور ٹی وی کا عام معیار\n\n«اعلیٰ»، «درمیانہ» اور «کم» ایک ہی ریزولوشن پر معیار کی سطحیں ہیں۔ معیار جتنا زیادہ ہوگا، فائل اتنی بڑی ہوگی۔';

  @override
  String get resolutionTooltip => 'ریزولوشن کے بارے میں';

  @override
  String get trimArea => 'ویڈیو کا منتخب حصہ';

  @override
  String trimStartLabel(String time) {
    return 'آغاز: ⁦$time⁩';
  }

  @override
  String trimEndLabel(String time) {
    return 'اختتام: ⁦$time⁩';
  }

  @override
  String get trimStartHere => 'یہاں سے شروع کریں';

  @override
  String get trimEndHere => 'یہاں ختم کریں';

  @override
  String get trimNudgeEarlier => '⁦0.1⁩ سیکنڈ پہلے';

  @override
  String get trimNudgeLater => '⁦0.1⁩ سیکنڈ بعد';

  @override
  String get adLoading => 'اشتہار لوڈ ہو رہا ہے…';

  @override
  String get convertedPrefix => 'تبدیل_';

  @override
  String get removeAdsTitle => 'اشتہارات ہٹائیں';

  @override
  String removeAdsSubtitle(String price) {
    return 'ایک بار کی خریداری – ⁦$price⁩';
  }

  @override
  String get removeAdsActiveTitle => 'اشتہارات کے بغیر ✓';

  @override
  String get removeAdsActiveSubtitle => 'آپ کے تعاون کا شکریہ!';

  @override
  String get restorePurchasesTitle => 'خریداری بحال کریں';

  @override
  String get purchaseButton => 'خریدیں';

  @override
  String get purchaseError => 'خریداری ناکام رہی۔ دوبارہ کوشش کریں۔';

  @override
  String get purchaseSuccess => 'شکریہ! اشتہارات بند کر دیے گئے ہیں۔';

  @override
  String get appName => 'ویڈیو کنورٹر';

  @override
  String get audioOnly => 'صرف آڈیو';

  @override
  String get audioOnlyTooltip => 'صرف آڈیو کے بارے میں';

  @override
  String get audioOnlyInfoContent =>
      'یہ آپشن ویڈیو سے صرف آڈیو ٹریک نکالتا ہے۔ تصویر شامل نہیں ہوتی۔\n\nعام موڈ: ⁦192 kbps⁩ پر ⁦MP3⁩۔\nایکسپرٹ موڈ: آڈیو ترتیبات میں منتخب کوڈیک اور بٹ ریٹ۔\n\nمثلاً ویڈیوز سے موسیقی یا پوڈکاسٹ محفوظ کرنے کے کام آتا ہے۔';

  @override
  String get aspectLocked => 'چوڑائی اور اونچائی کا تناسب مقفل ہے';

  @override
  String get aspectUnlocked =>
      'چوڑائی اور اونچائی کا تناسب تبدیل کیا جا سکتا ہے';

  @override
  String get cpuWarningTitle => 'بڑی فائل';

  @override
  String get cpuWarningContent =>
      'یہ ویڈیو 5 منٹ سے زیادہ طویل ہے۔ پرانے آلات پر تبدیلی کے دوران پروسیسر پر زیادہ بوجھ پڑ سکتا ہے۔ یہ معمول کی بات ہے۔\n\nآپ فون ایک طرف رکھ سکتے ہیں۔ ایپ پس منظر میں چلتی رہے گی۔';

  @override
  String get cpuWarningCheckbox => 'دوبارہ نہ دکھائیں';

  @override
  String get storageWarningTitle => 'اسٹوریج میں جگہ کم ہے';

  @override
  String storageWarningContent(String available, String required) {
    return 'آپ کے آلے میں صرف ⁦$available MB⁩ خالی ہیں۔ تبدیلی کے لیے تقریباً ⁦$required MB⁩ درکار ہیں۔ پہلے کچھ جگہ خالی کریں۔';
  }

  @override
  String get feedbackTitle => 'رائے اور مدد';

  @override
  String get feedbackSubtitle => 'خرابی کی اطلاع، تجویز یا رائے بھیجیں';

  @override
  String get feedbackCategoryLabel => 'زمرہ';

  @override
  String get feedbackCategoryBug => 'خرابی کی اطلاع';

  @override
  String get feedbackCategoryFeature => 'نئی سہولت کی درخواست';

  @override
  String get feedbackCategoryFeedback => 'عام رائے';

  @override
  String get feedbackMessageHint => 'اپنا مسئلہ بیان کریں…';

  @override
  String get feedbackSendButton => 'بھیجیں';

  @override
  String get notificationPermissionTitle => 'پس منظر میں تبدیلی';

  @override
  String get notificationPermissionContent =>
      'اطلاعات کی اجازت دیں تاکہ دوسری ایپس استعمال کرتے وقت بھی تبدیلی جاری رہے۔ اجازت کے بغیر اس ایپ کو کھلا رکھنا ہوگا۔';

  @override
  String get notificationPermissionNotNow => 'ابھی نہیں';

  @override
  String get notificationPermissionAllow => 'اجازت دیں';

  @override
  String get notificationPermissionDenied =>
      'پس منظر میں ویڈیو تبدیل کرنے کے لیے «ترتیبات» میں اطلاعات فعال کریں۔';

  @override
  String get notificationPermissionOpenSettings => 'ترتیبات';

  @override
  String get backButton => 'واپس';

  @override
  String get appSettingsTitle => 'ایپ کی ترتیبات';

  @override
  String get appSettingsSubtitle => 'خودکار طور پر محفوظ کرنا اور رازداری';

  @override
  String get openSourceTitle => 'اوپن سورس';

  @override
  String get openSourceSubtitle => 'لائسنس اور سورس کوڈ';

  @override
  String get openSourceLicensesTitle => 'اوپن سورس لائسنس';

  @override
  String get legalSectionTitle => 'قانونی معلومات';

  @override
  String get proSectionTitle => 'پرو';

  @override
  String get encodingModeLabel => 'انکوڈنگ موڈ';

  @override
  String get encodingModeCrf => 'معیار (⁦CRF⁩)';

  @override
  String get encodingModeBitrate => 'بٹ ریٹ';

  @override
  String get audioTrackLabel => 'آڈیو ٹریک';

  @override
  String get audioTrackAll => 'تمام آڈیو ٹریکس';

  @override
  String get audioTrackDefault => 'طے شدہ ٹریک';

  @override
  String get audioTrackInfoContent =>
      'کچھ ویڈیوز میں کئی آڈیو ٹریکس ہوتے ہیں، مثلاً مختلف زبانوں میں۔ منتخب کریں کہ کون سا رکھنا ہے۔\n\nتمام آڈیو ٹریکس رکھنے سے فائل بڑی ہو جاتی ہے۔ آپ صرف ان پلیئرز میں ٹریک بدل سکتے ہیں جو اسے سپورٹ کرتے ہیں۔\n\nپیش منظر میں کوئی دوسرا آڈیو ٹریک چل سکتا ہے۔';

  @override
  String get audioChannelsLabel => 'آڈیو چینل';

  @override
  String get audioChannelsInfoContent =>
      'اصل ← اصل آڈیو میں چینلوں کی ترتیب برقرار رکھیں\nاسٹیریو ← ⁦2.0⁩ (ضرورت پڑنے پر چینل کم کیے جاتے ہیں)\nمونو ← 1 چینل (سب سے چھوٹی فائل)\n⁦5.1⁩ ← 6 چینلوں والی سراؤنڈ آڈیو (صرف اصل سراؤنڈ آڈیو کے لیے)\n\nچینل کم کیے جا سکتے ہیں (مثلاً ⁦5.1⁩ ← اسٹیریو)۔ مزید چینل شامل نہیں کیے جا سکتے۔';

  @override
  String get audioChannelOriginal => 'اصل';

  @override
  String get audioChannelStereo => 'اسٹیریو';

  @override
  String get audioChannelMono => 'مونو';

  @override
  String get targetBitrateLabel => 'مطلوبہ بٹ ریٹ';

  @override
  String get targetBitrateInfoTitle => 'مطلوبہ بٹ ریٹ';

  @override
  String get targetBitrateInfoContent =>
      '⁦500 kbps–2 Mbps⁩ ← زیادہ کمپریشن، میسجنگ ایپس کے لیے\n⁦4–8 Mbps⁩ ← ⁦1080p⁩ پر درمیانے سے اچھے معیار کی ویڈیو\n⁦12 Mbps⁩ ← ⁦1080p⁩ پر اعلیٰ معیار اور ⁦4K⁩ پر کم معیار\n⁦20 Mbps⁩ ← ⁦4K⁩ اسٹریمنگ کا معیار\n\nاپنی قدر درج کرنے کے لیے پنسل کا آئیکن استعمال کریں (⁦500–100000 kbps⁩)\n\n⁦CRF⁩ کے برعکس، معیار ہر منظر میں مختلف ہو سکتا ہے۔ فائل کے اسی سائز پر بہتر نتیجے کے لیے ⁦CRF⁩ استعمال کریں۔';

  @override
  String get targetBitrateWideScaleHint =>
      '⁦VP9⁩ اور ⁦AV1⁩ تقریباً نصف بٹ ریٹ پر یہی معیار دیتے ہیں۔';

  @override
  String get rateAppTitle => 'ایپ کو ریٹنگ دیں';

  @override
  String get proHintTitle => 'اشتہارات کے بغیر استعمال کریں';

  @override
  String get proHintBody =>
      'آپ ایک ہی بار خریداری کر کے ایپ سے اشتہارات ہمیشہ کے لیے ہٹا سکتے ہیں۔';

  @override
  String get proHintLater => 'بعد میں';

  @override
  String get restoreError =>
      'خریداری بحال نہیں ہو سکی۔ ⁦Play Store⁩ اس وقت دستیاب نہیں۔ دوبارہ کوشش کریں۔';

  @override
  String get restoreNoPurchases => 'کوئی پچھلی خریداری نہیں ملی۔';

  @override
  String get hdrCodecSwitched =>
      'یہ ⁦HDR⁩ ویڈیو ہے۔ رنگ برقرار رکھنے کے لیے اس ویڈیو میں ⁦H.265⁩ استعمال ہوگا۔';

  @override
  String get themeTitle => 'ظاہری شکل';

  @override
  String get themeSubtitle =>
      'سسٹم کی تھیم اپنائیں یا ہلکی اور گہری تھیم میں سے چنیں';

  @override
  String get themeSystem => 'سسٹم';

  @override
  String get themeLight => 'ہلکی';

  @override
  String get themeDark => 'گہری';

  @override
  String get targetBitrateEditTooltip => 'بٹ ریٹ درج کریں';

  @override
  String targetBitrateRangeHint(String range) {
    return 'درست حد: ⁦$range⁩';
  }

  @override
  String get hwEncoderTitle => 'ہارڈویئر انکوڈر (تیز)';

  @override
  String get hwEncoderSubtitle =>
      'کافی تیز ہے، مگر اسی معیار کے لیے تقریباً دو گنا بٹ ریٹ چاہیے۔ صرف بٹ ریٹ موڈ میں دستیاب ہے۔';

  @override
  String get hwEncoderHdrHint =>
      'یہ ⁦HDR⁩ ویڈیو ہے۔ ⁦HDR⁩ برقرار رکھنے کے لیے سافٹ ویئر انکوڈر سے تبدیل ہوگی۔';

  @override
  String get hwEncoderFallback =>
      'ہارڈویئر انکوڈر ناکام رہا۔ اب سافٹ ویئر انکوڈر سے تبدیلی ہو رہی ہے۔';

  @override
  String hwEncoderContainerHint(String format) {
    return 'ہارڈویئر انکوڈر ⁦$format⁩ کو سپورٹ نہیں کرتا۔ اس فارمیٹ میں تبدیلی کے لیے سافٹ ویئر انکوڈر استعمال ہوگا۔';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'ہارڈویئر انکوڈر بند کر دیا گیا ہے۔ یہ صرف بٹ ریٹ موڈ میں کام کرتا ہے۔';

  @override
  String get resolutionPresetLabel => 'پری سیٹ';

  @override
  String get resolutionOriginal => 'اصل';

  @override
  String get resolutionCustom => 'حسبِ ضرورت';

  @override
  String get aspectRatioLabel => 'پہلو کا تناسب';

  @override
  String get aspectOriginal => 'اصل';

  @override
  String get aspectCustom => 'حسبِ ضرورت';

  @override
  String get fitModeLabel => 'تصویر فٹ کریں';

  @override
  String get fitPad => 'سیاہ پٹیاں';

  @override
  String get fitCrop => 'کنارے کاٹیں';

  @override
  String get fitStretch => 'کھینچیں';

  @override
  String get fitModeInfoContent =>
      'مطلوبہ ویڈیو کی چوڑائی اور اونچائی کا تناسب اصل ویڈیو سے مختلف ہے۔\n\nسیاہ پٹیاں ← پوری تصویر نظر آتی ہے، باقی جگہ سیاہ پٹیاں بھر دیتی ہیں\nکنارے کاٹیں ← بیچ کا حصہ برقرار رہتا ہے اور کنارے کٹ جاتے ہیں\nکھینچیں ← فریم بھرنے کے لیے تصویر کی شکل بدل جاتی ہے';

  @override
  String get deleteOriginal => 'اصل حذف کریں';

  @override
  String get originalTrashed =>
      'اصل ویڈیو کو کوڑے دان میں منتقل کر دیا گیا ہے۔ آپ اسے وہاں سے بحال کر سکتے ہیں۔';

  @override
  String get originalTrashFailed => 'اصل ویڈیو حذف نہیں ہو سکی۔';

  @override
  String get burnInSubtitlesLabel => 'سب ٹائٹل شامل کریں';

  @override
  String get burnInSubtitlesInfoContent =>
      'مستقل: سب ٹائٹل ویڈیو کی تصویر کا حصہ بن جاتے ہیں۔ وہ ہر پلیئر میں نظر آتے ہیں اور بعد میں بند نہیں کیے جا سکتے۔ اگر ویڈیو ⁦HDR⁩ میں رہے تو سب ٹائٹل بہت چمک دار لگ سکتے ہیں۔\n\nآن/آف: سب ٹائٹل ایک الگ ٹریک میں شامل ہوتے ہیں جسے آپ پلیئر میں آن یا آف کر سکتے ہیں۔ ہر پلیئر انہیں نہیں دکھاتا، اور ویڈیو شیئر کرنے پر یہ اکثر ہٹ جاتے ہیں۔ یہ آپشن ⁦AVI⁩ اور ⁦MPEG-TS⁩ کے لیے دستیاب نہیں۔\n\n⁦SRT⁩ اور ⁦ASS⁩ فائلیں استعمال کی جا سکتی ہیں۔ «مستقل» موڈ اور ⁦MKV⁩ فائلوں میں ⁦ASS⁩ کا انداز اور سب ٹائٹل کی جگہیں پوری طرح برقرار رہتی ہیں۔ دوسرے فارمیٹس میں انداز کا کچھ حصہ برقرار رہتا ہے اور جگہیں برقرار نہیں رہتیں۔';

  @override
  String get subtitleModeBurnIn => 'مستقل';

  @override
  String get subtitleModeTrack => 'آن/آف';

  @override
  String get subtitleTrackEmpty =>
      'ویڈیو کے منتخب حصے میں کوئی سب ٹائٹل نہیں ہے۔';

  @override
  String get sharedVideoBusy =>
      'پہلے جاری تبدیلی مکمل ہونے دیں، پھر ویڈیو دوبارہ شیئر کریں۔';

  @override
  String get burnInSubtitlesSelect => '⁦SRT⁩ یا ⁦ASS⁩ فائل منتخب کریں';

  @override
  String get burnInSubtitlesRemove => 'سب ٹائٹل فائل ہٹائیں';

  @override
  String get burnInSubtitlesUnsupported => '⁦.srt⁩ یا ⁦.ass⁩ فائل منتخب کریں۔';

  @override
  String get burnInSubtitlesInvalid =>
      'یہ سب ٹائٹل فائل پڑھی نہیں جا سکی یا اس میں کوئی درست سب ٹائٹل نہیں ہے۔';

  @override
  String get burnInSubtitlesMissing =>
      'سب ٹائٹل فائل اب دستیاب نہیں۔ اسے دوبارہ منتخب کریں۔';

  @override
  String get subtitleTextSizeLabel => 'متن کا سائز';

  @override
  String get subtitleTextSizeSmall => 'چھوٹا';

  @override
  String get subtitleTextSizeMedium => 'درمیانہ';

  @override
  String get subtitleTextSizeLarge => 'بڑا';

  @override
  String get subtitlePositionLabel => 'جگہ';

  @override
  String get subtitlePositionBottom => 'نیچے';

  @override
  String get subtitlePositionTop => 'اوپر';

  @override
  String get subtitleBackgroundTitle => 'سرمئی پس منظر';

  @override
  String batchSummary(int count, String duration) {
    return '$count ویڈیوز · ⁦$duration⁩';
  }

  @override
  String get batchOnlySingleHint =>
      'ویڈیو مختصر کرنے اور سب ٹائٹل لگانے کی سہولت صرف ایک ویڈیو منتخب کرنے پر دستیاب ہے۔';

  @override
  String batchUnreadable(int count) {
    return 'کچھ ویڈیوز پڑھی نہیں جا سکیں اور شامل نہیں ہوئیں ($count)۔';
  }

  @override
  String batchTruncated(int max) {
    return 'صرف پہلی $max ویڈیوز شامل کی گئی ہیں۔';
  }

  @override
  String get batchRemoveVideo => 'ہٹائیں';

  @override
  String get batchAudioFolderTitle => 'آڈیو فائلیں محفوظ کریں';

  @override
  String get batchAudioFolderContent =>
      'آڈیو فائلوں کے لیے ایک فولڈر منتخب کریں۔ اس بار بننے والی تمام فائلیں اسی میں محفوظ ہوں گی۔';

  @override
  String get batchChooseFolder => 'فولڈر منتخب کریں';

  @override
  String batchProgressTitle(int current, int total) {
    return '$total میں سے ویڈیو $current';
  }

  @override
  String get batchSkipVideo => 'ویڈیو چھوڑیں';

  @override
  String get batchCancelContent =>
      'جن ویڈیوز کی تبدیلی مکمل ہو چکی ہے وہ محفوظ رہیں گی۔';

  @override
  String get batchStatusWaiting => 'انتظار میں';

  @override
  String get batchStatusSaved => 'محفوظ';

  @override
  String get batchStatusFailed => 'ناکام';

  @override
  String get batchStatusSkipped => 'چھوڑ دی گئی';

  @override
  String batchResult(int saved, int total) {
    return '$total میں سے $saved محفوظ';
  }

  @override
  String get batchDeleteOriginals => 'اصل ویڈیوز حذف کریں';

  @override
  String get batchOriginalsTrashed =>
      'اصل ویڈیوز کو کوڑے دان میں منتقل کر دیا گیا ہے۔ آپ انہیں وہاں سے بحال کر سکتے ہیں۔';

  @override
  String get batchStatusNoAudio => 'آواز نہیں';

  @override
  String get noAudioTrack => 'اس ویڈیو میں کوئی آڈیو ٹریک نہیں ہے۔';

  @override
  String get batchNoAudioTracks => 'ان میں سے کسی ویڈیو میں آڈیو ٹریک نہیں ہے۔';

  @override
  String get welcomeTitle => 'ویڈیو کنورٹر میں خوش آمدید';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return '«$selectButton» پر ٹیپ کریں، معیار منتخب کریں، پھر «$convertButton» پر ٹیپ کریں۔ سارا کام آپ کے فون پر ہوتا ہے۔ آپ کی ویڈیوز کہیں اپ لوڈ نہیں ہوتیں۔';
  }

  @override
  String get welcomeDiscover => 'مزید سہولتیں';

  @override
  String get welcomeBatchTitle => 'ایک ساتھ کئی ویڈیوز';

  @override
  String get welcomeBatchDescription =>
      'انتخاب کی اسکرین پر ایک سے زیادہ ویڈیوز منتخب کریں۔ وہ یکساں ترتیبات کے ساتھ باری باری تبدیل ہوں گی۔';

  @override
  String get welcomeShareTitle => 'براہِ راست گیلری سے';

  @override
  String get welcomeShareDescription =>
      'گیلری میں کسی ویڈیو پر «شیئر کریں» دبائیں اور «ویڈیو کنورٹر» منتخب کریں۔';

  @override
  String get welcomeExpertTitle => 'ایکسپرٹ موڈ';

  @override
  String get welcomeExpertDescription =>
      'کوڈیک، فارمیٹ، ریزولوشن اور بٹ ریٹ خود منتخب کریں اور سب ٹائٹل شامل کریں۔';

  @override
  String get welcomeOutro => 'ویڈیوز تبدیل کرنے کا لطف اٹھائیں!';

  @override
  String get welcomeStart => 'شروع کریں';

  @override
  String get presetLabel => 'پری سیٹ';

  @override
  String get presetDefault => 'طے شدہ';

  @override
  String get presetModified => 'پری سیٹ (ترمیم شدہ)';

  @override
  String get presetNew => 'نیا پری سیٹ';

  @override
  String get presetSave => 'پری سیٹ محفوظ کریں';

  @override
  String get presetName => 'نام';

  @override
  String get presetSaveHint =>
      'سب ٹائٹل فائل اور «ویڈیو کا منتخب حصہ» پری سیٹ میں محفوظ نہیں ہوتے۔';

  @override
  String get presetNameTaken => 'یہ نام پہلے سے استعمال ہو رہا ہے۔';

  @override
  String presetOverwriteContent(String name) {
    return '«⁦$name⁩» پہلے سے موجود ہے۔ اسے بدل دیں؟';
  }

  @override
  String get presetOverwrite => 'بدل دیں';

  @override
  String get presetRename => 'پری سیٹ کا نام بدلیں';

  @override
  String get presetDelete => 'پری سیٹ حذف کریں';

  @override
  String presetDeleteContent(String name) {
    return 'پری سیٹ «⁦$name⁩» حذف کریں؟';
  }

  @override
  String presetSaved(String name) {
    return 'پری سیٹ «⁦$name⁩» محفوظ ہو گیا۔';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'سب ٹائٹل مستقل طور پر تصویر کا حصہ بن جاتے ہیں۔ وہ ہر پلیئر میں نظر آتے ہیں اور بعد میں بند نہیں کیے جا سکتے۔\n\n⁦SRT⁩ اور ⁦ASS⁩ فائلیں استعمال کی جا سکتی ہیں۔ ایکسپرٹ موڈ میں «متن کا سائز» اور «جگہ» بدل سکتے ہیں اور سب ٹائٹل کے لیے «آن/آف» منتخب کر سکتے ہیں۔';

  @override
  String get streamCopyLabel => 'اصل (کاپی)';

  @override
  String get streamCopyInfoContent =>
      '«اصل (کاپی)» ٹریک کو دوبارہ انکوڈ کیے بغیر جوں کا توں رکھتا ہے۔ یہ بہت تیز ہے اور معیار برقرار رہتا ہے، مگر فائل چھوٹی نہیں ہوتی۔ جو فارمیٹس یہ کوڈیک قبول نہیں کرتے وہ غیر فعال رہتے ہیں۔';

  @override
  String get streamCopyVideoUse =>
      'یہ تب کام آتا ہے جب آپ آواز کو تبدیل کرنا اور تصویر کو جوں کا توں رکھنا چاہیں۔';

  @override
  String get streamCopyAudioUse =>
      'اگر آپ ویڈیو تبدیل کرنا اور آواز جوں کی توں رکھنا چاہتے ہیں تو یہ آپشن منتخب کریں۔';

  @override
  String get streamCopyVideoHint =>
      'ویڈیو جوں کی توں کاپی ہوتی ہے۔ معیار، ریزولوشن اور فریم ریٹ برقرار رہتے ہیں۔';

  @override
  String streamCopyStartHint(String time) {
    return 'کاپی کی گئی ویڈیو صرف کی-فریم سے شروع ہو سکتی ہے۔ یہ ⁦$time⁩ سے شروع ہوگی۔';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return 'ویڈیو کاپی کرتے وقت ⁦$format⁩ میں سب ٹائٹل شامل نہیں ہو سکتے۔ کوئی دوسرا فارمیٹ منتخب کریں یا سب ٹائٹل ہٹا دیں۔';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'جو ویڈیوز کاپی نہیں ہو سکتیں اور دوبارہ انکوڈ ہوں گی: $count';
  }
}
