// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get qualityLabel => 'איכות';

  @override
  String get quality2160pHigh => '⁦2160p⁩ גבוהה';

  @override
  String get quality2160pMedium => '⁦2160p⁩ בינונית';

  @override
  String get quality2160pLow => '⁦2160p⁩ נמוכה';

  @override
  String get quality2160pVeryLow => '⁦2160p⁩ נמוכה מאוד';

  @override
  String get quality1440pHigh => '⁦1440p⁩ גבוהה';

  @override
  String get quality1440pMedium => '⁦1440p⁩ בינונית';

  @override
  String get quality1440pLow => '⁦1440p⁩ נמוכה';

  @override
  String get quality1440pVeryLow => '⁦1440p⁩ נמוכה מאוד';

  @override
  String get quality1080pHigh => '⁦1080p⁩ גבוהה';

  @override
  String get quality1080pMedium => '⁦1080p⁩ בינונית';

  @override
  String get quality1080pLow => '⁦1080p⁩ נמוכה';

  @override
  String get quality1080pVeryLow => '⁦1080p⁩ נמוכה מאוד';

  @override
  String get quality720pHigh => '⁦720p⁩ גבוהה';

  @override
  String get quality720pMedium => '⁦720p⁩ בינונית';

  @override
  String get quality720pLow => '⁦720p⁩ נמוכה';

  @override
  String get quality720pVeryLow => '⁦720p⁩ נמוכה מאוד';

  @override
  String get quality480pHigh => '⁦480p⁩ גבוהה';

  @override
  String get quality480pMedium => '⁦480p⁩ בינונית';

  @override
  String get quality480pLow => '⁦480p⁩ נמוכה';

  @override
  String get quality480pVeryLow => '⁦480p⁩ נמוכה מאוד';

  @override
  String get quality360pHigh => '⁦360p⁩ גבוהה';

  @override
  String get quality360pMedium => '⁦360p⁩ בינונית';

  @override
  String get quality360pLow => '⁦360p⁩ נמוכה';

  @override
  String get quality360pVeryLow => '⁦360p⁩ נמוכה מאוד';

  @override
  String get mute => 'השתקה';

  @override
  String get ok => 'אישור';

  @override
  String get selectVideo => 'בחירת סרטון';

  @override
  String get videoLoading => 'הסרטון נטען…';

  @override
  String get modeNormal => 'רגיל';

  @override
  String get modeExpert => 'מומחה';

  @override
  String get invalidVideoFile => 'בחרו קובץ וידאו תקין.';

  @override
  String sharedVideoReadError(String button) {
    return 'לא ניתן לקרוא את הסרטון ששותף. פתחו אותו באפליקציה דרך \"$button\".';
  }

  @override
  String get fileLoadError =>
      'לא ניתן לקרוא את הסרטון. העתיקו אותו לאחסון הפנימי של המכשיר ונסו שוב.';

  @override
  String get errorDetails => 'פרטים';

  @override
  String get previewNotAvailable =>
      'התצוגה המקדימה אינה זמינה. עדיין ניתן להמיר את הסרטון.';

  @override
  String get previewNotAvailableLabel =>
      'התצוגה המקדימה אינה זמינה\n(הרזולוציה גבוהה מדי עבור מכשיר זה)';

  @override
  String get noVideoLoaded => 'טענו סרטון תחילה.';

  @override
  String get cancelConversionTitle => 'לבטל את ההמרה?';

  @override
  String get cancelConversionContent => 'התקדמות ההמרה תאבד.';

  @override
  String get continueConversion => 'המשך';

  @override
  String get cancel => 'ביטול';

  @override
  String get discardVideoTitle => 'לוותר על הסרטון?';

  @override
  String get discardVideoContent => 'הסרטון שהומר יימחק ולא יישמר.';

  @override
  String get keep => 'השארה';

  @override
  String get discard => 'ויתור';

  @override
  String get save => 'שמירה';

  @override
  String get saveVideoDialogTitle => 'שמירת סרטון';

  @override
  String get savedSuccess => 'נשמר!';

  @override
  String get open => 'פתיחה';

  @override
  String get openGallery => 'פתיחת גלריה';

  @override
  String get openVideo => 'פתיחת סרטון';

  @override
  String get autoSaveTitle => 'שמירה אוטומטית של סרטונים בגלריה';

  @override
  String get autoSaveSubtitle => 'סרטונים נשמרים אוטומטית לאחר ההמרה.';

  @override
  String get videoCodecTitle => 'קודק וידאו';

  @override
  String get videoCodecSubtitle => 'קודק וידאו להמרות במצב רגיל';

  @override
  String get videoCodecInfoTitle => '⁦H.264⁩, ⁦H.265/HEVC⁩ או ⁦AV1⁩?';

  @override
  String get videoCodecInfoContent =>
      '⁦H.264⁩ מציע את התאימות הטובה ביותר ובדרך כלל ממיר מהר יותר.\n\n⁦H.265/HEVC⁩ יכול ליצור קבצים קטנים יותר באיכות חזותית דומה, אך ההמרה אורכת זמן רב יותר. ייתכן שהסרטון שהומר לא יתנגן במכשירים ישנים או באפליקציות ישנות.\n\n⁦AV1⁩ הוא קודק מודרני שנועד לקבצים קטנים. במכשירים ישנים ובאפליקציות ישנות לרוב אי אפשר לנגן את הסרטון שהומר.\n\nכל המקודדים כלולים באפליקציה ואינם תלויים בקודקים המותקנים במכשיר.';

  @override
  String get saveError => 'שגיאה בשמירה. ייתכן שאין מספיק שטח אחסון.';

  @override
  String get saveErrorOutOfMemory =>
      'אין מספיק זיכרון לשמירת הקובץ. נסו קטע קצר יותר או איכות נמוכה יותר.';

  @override
  String get conversionDone => 'הושלם!';

  @override
  String conversionProgress(String percent) {
    return 'המרה: ⁦$percent%⁩';
  }

  @override
  String conversionFailed(String error) {
    return 'ההמרה נכשלה: ⁦$error⁩';
  }

  @override
  String get settingsTitle => 'הגדרות';

  @override
  String get licensesTitle => 'רישיונות';

  @override
  String get licensesSubtitle => 'רישיונות קוד פתוח של אפליקציה זו';

  @override
  String get gplLicenseTitle => 'נוסח רישיון ⁦GPL-3.0⁩';

  @override
  String get sourceCodeTitle => 'קוד מקור (⁦GitHub⁩)';

  @override
  String get privacyPolicyTitle => 'מדיניות פרטיות';

  @override
  String get adConsentTitle => 'הגדרות פרטיות';

  @override
  String get imprintTitle => 'פרטי המפרסם';

  @override
  String get linkOpenError => 'לא ניתן לפתוח את הקישור.';

  @override
  String get muteTooltip => 'הסבר על השתקה';

  @override
  String get muteInfoContent =>
      'הסרה מלאה של השמע מהסרטון שהומר.\n\nשימושי למשל להסרת רעשי רקע או להקטנת גודל הקובץ.';

  @override
  String estimatedSize(String size) {
    return 'גודל משוער: ⁦$size MB⁩';
  }

  @override
  String get convertButton => 'המרה';

  @override
  String get crfLabel => 'איכות וידאו (⁦CRF⁩)';

  @override
  String get crfInfoTitle => '⁦CRF⁩ — איכות וידאו';

  @override
  String get crfInfoContent =>
      '18 ← כמעט ללא אובדן איכות נראה לעין\n23 ← רגיל (איזון טוב)\n28 ← ירידה נראית לעין באיכות\n51 ← האיכות הנמוכה ביותר\n\nמומלץ: ⁦18–28⁩\n\n⁦H.265⁩: ערך 28 יוצר קבצים קטנים בהרבה באיכות מעט נמוכה יותר מאשר ⁦H.264⁩ בערך 23.';

  @override
  String get crfInfoContentWideScale =>
      '25 ← כמעט ללא אובדן איכות נראה לעין\n30 ← רגיל (איזון טוב)\n38 ← ירידה נראית לעין באיכות\n63 ← האיכות הנמוכה ביותר\n\nמומלץ: ⁦25–38⁩\n\n⁦VP9⁩ ו-⁦AV1⁩ משתמשים בסולם ⁦0–63⁩: אותו ערך מייצג איכות שונה מאשר ב-⁦H.264/H.265⁩.';

  @override
  String get resolutionLabel => 'רזולוציה';

  @override
  String get resolutionInfoTitle => 'רזולוציות נפוצות';

  @override
  String get resolutionInfoContent =>
      '⁦3840 × 2160⁩ — ⁦4K UHD⁩\n⁦2560 × 1440⁩ — ⁦2K QHD⁩\n⁦1920 × 1080⁩ — ⁦Full HD⁩\n⁦1280 × 720⁩ — ⁦HD⁩\n⁦854 × 480⁩ — ⁦480p⁩\n⁦640 × 360⁩ — ⁦360p⁩\n⁦426 × 240⁩ — ⁦240p⁩\n\nטיפ: השארת שדה אחד ריק = השדה השני יחושב באופן יחסי.';

  @override
  String get widthLabel => 'רוחב';

  @override
  String get heightLabel => 'גובה';

  @override
  String get emptyEqualsOriginal => 'ריק = מקורי';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'פריימים לשנייה';

  @override
  String get fpsInfoContent =>
      'מקור ← שמירה על ה-⁦FPS⁩ של סרטון המקור\n24 ← תקן קולנוע\n25 ← תקן ⁦PAL/TV⁩ (אירופה)\n30 ← ⁦NTSC/TV⁩, רשתות חברתיות\n60 ← תנועה חלקה, גיימינג, ספורט';

  @override
  String get audioBitrateLabel => 'קצב סיביות שמע';

  @override
  String get silent => 'שקט';

  @override
  String get audioBitrateInfoContent =>
      'שקט ← ללא שמע\n⁦64 kbps⁩ ← דיבור, פודקאסטים\n⁦96 kbps⁩ ← איכות דיבור טובה\n⁦128 kbps⁩ ← מוזיקה באיכות רגילה\n⁦192 kbps⁩ ← איכות שמע גבוהה\n⁦320 kbps⁩ ← איכות ⁦MP3⁩ מרבית';

  @override
  String get audioCodecLabel => 'קודק שמע';

  @override
  String get expertVideoCodecInfoContent =>
      '⁦H.264⁩ ← התאימות הטובה ביותר ולרוב קידוד מהיר יותר\n⁦H.265⁩ ← קבצים קטנים יותר באיכות דומה, קידוד איטי יותר\n⁦VP9⁩ ← קודק פתוח ויעיל ל-⁦WebM⁩ ול-⁦MKV⁩, קידוד תוכנה איטי יותר\n⁦AV1⁩ ← קודק מודרני לקבצים קטנים, קידוד תוכנה בלבד\n⁦Xvid⁩ ← קודק ⁦MPEG-4⁩ ישן ל-⁦AVI⁩ ולנגנים ישנים\n\nפורמטי הפלט למטה זמינים בהתאם לקודק הווידאו ולקודק השמע שנבחרו.';

  @override
  String get xvidLegacyLabel => '⁦Xvid⁩ (מיושן)';

  @override
  String get av1SlowHint =>
      '⁦AV1⁩ משתמש בקידוד תוכנה בלבד ואיטי בהרבה מ-⁦H.264/H.265⁩.';

  @override
  String get av1HighResHint =>
      'כדאי לשקול להקטין תחילה את הרזולוציה אם היא גבוהה מ-⁦720p⁩.';

  @override
  String get audioCodecInfoContent =>
      '⁦AAC⁩ ← תקן ל-⁦MP4⁩, התאימות הטובה ביותר\n⁦MP3⁩ ← קודק ותיק ונפוץ מאוד\n⁦Opus⁩ ← מודרני ויעיל, אידיאלי ל-⁦WebM⁩ ול-⁦MKV⁩\n⁦AC3⁩ ← ⁦Dolby Digital⁩, מוצג רק למקורות סראונד (⁦≥ 3⁩ ערוצים)\n⁦Vorbis⁩ ← קודק פתוח ל-⁦WebM⁩ ול-⁦MKV⁩\n\nפורמטי פלט שאינם תואמים מושבתים אוטומטית.';

  @override
  String get outputFormatLabel => 'פורמט פלט';

  @override
  String get outputFormatInfoContent =>
      '⁦MP4⁩ ← אוניברסלי, התאימות הטובה ביותר\n⁦MKV⁩ ← קונטיינר גמיש לכל הקודקים המוצעים\n⁦MOV⁩ ← סביבות עבודה של ⁦Apple/QuickTime⁩\n⁦AVI⁩ ← פורמט ישן המשתמש ב-⁦Xvid⁩\n⁦MPEG-TS⁩ ← זרם שידור לטלוויזיה ולהזרמה\n⁦WebM⁩ ← פורמט רשת מודרני המשתמש ב-⁦VP9⁩ עם ⁦Opus⁩ או ⁦Vorbis⁩\n\nפורמטים שאינם תואמים מופיעים מעומעמים. בחירה באחד מהם קובעת אוטומטית את קודק הווידאו המוגדר כברירת מחדל עבורו, ובמידת הצורך גם קודק שמע תואם.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '⁦$videoCodec + $audioCodec⁩ נתמכים על ידי: ⁦$formats⁩';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'פורמט הפלט שונה ל-⁦$format⁩.';
  }

  @override
  String get orig => 'מקור';

  @override
  String get resolutionExplainTitle => 'מה משמעות הרזולוציות?';

  @override
  String get resolutionExplainContent =>
      '⁦360p (640×360)⁩ ← קובץ קטן מאוד,\nלמשל ל-⁦WhatsApp⁩\n\n⁦480p (854×480)⁩ ← רזולוציה סטנדרטית (⁦SD⁩)\n\n⁦720p (1280×720)⁩ ← ⁦HD⁩, טוב למכשירים ניידים\n\n⁦1080p (1920×1080)⁩ ← ⁦Full HD⁩, תקן\nל-⁦YouTube⁩ ולטלוויזיה\n\nהרמות גבוהה/בינונית/נמוכה מציינות את האיכות באותה רזולוציה — איכות גבוהה יותר = קובץ גדול יותר.';

  @override
  String get resolutionTooltip => 'הסבר על רזולוציות';

  @override
  String get trimArea => 'טווח קיצור';

  @override
  String trimStartLabel(String time) {
    return 'התחלה: ⁦$time⁩';
  }

  @override
  String trimEndLabel(String time) {
    return 'סיום: ⁦$time⁩';
  }

  @override
  String get trimStartHere => 'התחלה מכאן';

  @override
  String get trimEndHere => 'סיום כאן';

  @override
  String get trimNudgeEarlier => '⁦0.1⁩ שניות מוקדם יותר';

  @override
  String get trimNudgeLater => '⁦0.1⁩ שניות מאוחר יותר';

  @override
  String get adLoading => 'הפרסומת נטענת…';

  @override
  String get convertedPrefix => 'מומר_';

  @override
  String get removeAdsTitle => 'הסרת פרסומות';

  @override
  String removeAdsSubtitle(String price) {
    return 'רכישה חד-פעמית – ⁦$price⁩';
  }

  @override
  String get removeAdsActiveTitle => 'ללא פרסומות ✓';

  @override
  String get removeAdsActiveSubtitle => 'תודה על התמיכה!';

  @override
  String get restorePurchasesTitle => 'שחזור רכישה';

  @override
  String get purchaseButton => 'רכישה';

  @override
  String get purchaseError => 'הרכישה נכשלה. נסו שוב.';

  @override
  String get purchaseSuccess => 'תודה! הפרסומות הושבתו.';

  @override
  String get appName => 'ממיר וידאו';

  @override
  String get audioOnly => 'שמע בלבד';

  @override
  String get audioOnlyTooltip => 'הסבר על שמע בלבד';

  @override
  String get audioOnlyInfoContent =>
      'חילוץ רצועת השמע בלבד מהסרטון — ללא תמונה.\n\nמצב רגיל: ⁦MP3⁩ ב-⁦192 kbps⁩.\nמצב מומחה: הקודק וקצב הסיביות מהגדרות השמע.\n\nשימושי למשל לשמירת מוזיקה או פודקאסטים מסרטונים.';

  @override
  String get aspectLocked => 'יחס גובה-רוחב נעול';

  @override
  String get aspectUnlocked => 'יחס גובה-רוחב לא נעול';

  @override
  String get cpuWarningTitle => 'קובץ גדול';

  @override
  String get cpuWarningContent =>
      'הסרטון ארוך מ-5 דקות. במכשירים ישנים ההמרה עלולה לגרום לעומס גבוה על המעבד — זה תקין.\n\nאפשר פשוט להניח את הטלפון בצד; האפליקציה תמשיך לפעול ברקע.';

  @override
  String get cpuWarningCheckbox => 'לא להציג שוב';

  @override
  String get storageWarningTitle => 'אין מספיק שטח אחסון';

  @override
  String storageWarningContent(String available, String required) {
    return 'במכשיר שלכם נותרו רק ⁦$available MB⁩ פנויים. ההמרה דורשת כ-⁦$required MB⁩. פנו מעט מקום תחילה.';
  }

  @override
  String get feedbackTitle => 'משוב ותמיכה';

  @override
  String get feedbackSubtitle => 'דיווח על באגים, הצעות או משוב';

  @override
  String get feedbackCategoryLabel => 'קטגוריה';

  @override
  String get feedbackCategoryBug => 'דיווח על באג';

  @override
  String get feedbackCategoryFeature => 'בקשת תכונה';

  @override
  String get feedbackCategoryFeedback => 'משוב כללי';

  @override
  String get feedbackMessageHint => 'תארו את הבעיה…';

  @override
  String get feedbackSendButton => 'שליחה';

  @override
  String get notificationPermissionTitle => 'המרה ברקע';

  @override
  String get notificationPermissionContent =>
      'אפשרו התראות כדי שההמרה תוכל להמשיך בזמן שאתם משתמשים באפליקציות אחרות. בלעדיהן האפליקציה חייבת להישאר פתוחה.';

  @override
  String get notificationPermissionNotNow => 'לא עכשיו';

  @override
  String get notificationPermissionAllow => 'לאפשר';

  @override
  String get notificationPermissionDenied =>
      'הפעילו התראות בהגדרות כדי להמיר ברקע.';

  @override
  String get notificationPermissionOpenSettings => 'הגדרות';

  @override
  String get backButton => 'חזרה';

  @override
  String get appSettingsTitle => 'הגדרות אפליקציה';

  @override
  String get appSettingsSubtitle => 'שמירה אוטומטית והגדרות פרטיות';

  @override
  String get openSourceTitle => 'קוד פתוח';

  @override
  String get openSourceSubtitle => 'רישיונות וקוד מקור';

  @override
  String get openSourceLicensesTitle => 'רישיונות קוד פתוח';

  @override
  String get legalSectionTitle => 'משפטי';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'מצב קידוד';

  @override
  String get encodingModeCrf => 'איכות (⁦CRF⁩)';

  @override
  String get encodingModeBitrate => 'קצב סיביות';

  @override
  String get audioTrackLabel => 'רצועת שמע';

  @override
  String get audioTrackAll => 'כל רצועות השמע';

  @override
  String get audioTrackDefault => 'רצועת ברירת המחדל';

  @override
  String get audioTrackInfoContent =>
      'סרטונים מסוימים מכילים כמה רצועות שמע, למשל בשפות שונות. יש לבחור איזו מהן תישמר.\n\nשמירת כל רצועות השמע מגדילה את הקובץ. אפשר לעבור ביניהן רק בנגנים שתומכים בכך.\n\nייתכן שבתצוגה המקדימה תושמע רצועת שמע אחרת.';

  @override
  String get audioChannelsLabel => 'ערוצי שמע';

  @override
  String get audioChannelsInfoContent =>
      'מקורי ← שמירה על פריסת הערוצים של המקור\nסטריאו ← ⁦2.0⁩ (צמצום ערוצים בעת הצורך)\nמונו ← מספר ערוצים: 1 (הקובץ הקטן ביותר)\n⁦5.1⁩ ← סראונד של 6 ערוצים (רק למקורות סראונד)\n\nצמצום ערוצים (למשל ⁦5.1⁩ ← סטריאו) נתמך. הרחבת ערוצים אינה מוצעת.';

  @override
  String get audioChannelOriginal => 'מקורי';

  @override
  String get audioChannelStereo => 'סטריאו';

  @override
  String get audioChannelMono => 'מונו';

  @override
  String get targetBitrateLabel => 'קצב סיביות יעד';

  @override
  String get targetBitrateInfoTitle => 'קצב סיביות יעד';

  @override
  String get targetBitrateInfoContent =>
      '⁦500 kbps–2 Mbps⁩ ← דחיסה חזקה, לאפליקציות מסרים\n⁦4–8 Mbps⁩ ← איכות רגילה/טובה ב-⁦1080p⁩\n⁦12 Mbps⁩ ← איכות גבוהה ב-⁦1080p⁩ / איכות נמוכה ב-⁦4K⁩\n⁦20 Mbps⁩ ← איכות הזרמה ב-⁦4K⁩\n\nערך מותאם אישית: באמצעות סמל העיפרון (⁦500–100000 kbps⁩)\n\nבניגוד ל-⁦CRF⁩, האיכות עשויה להשתנות מסצנה לסצנה. לתוצאות טובות יותר באותו גודל קובץ, השתמשו ב-⁦CRF⁩.';

  @override
  String get targetBitrateWideScaleHint =>
      '⁦VP9⁩ ו-⁦AV1⁩ משיגים את אותה האיכות בכמחצית מקצבי הסיביות האלה.';

  @override
  String get rateAppTitle => 'דירוג האפליקציה';

  @override
  String get proHintTitle => 'שימוש ללא פרסומות';

  @override
  String get proHintBody =>
      'ברכישה חד-פעמית ניתן להסיר את הפרסומות מהאפליקציה לצמיתות.';

  @override
  String get proHintLater => 'מאוחר יותר';

  @override
  String get restoreError =>
      'לא ניתן לשחזר רכישות. ⁦Play Store⁩ אינו זמין כרגע — נסו שוב.';

  @override
  String get restoreNoPurchases => 'לא נמצאו רכישות קודמות.';

  @override
  String get hdrCodecSwitched =>
      'זוהה וידאו ⁦HDR⁩ — עבור סרטון זה נעשה שימוש ב-⁦H.265⁩ כדי לשמור על הצבעים.';

  @override
  String get themeTitle => 'מראה';

  @override
  String get themeSubtitle => 'התאמה למערכת או בחירת עיצוב בהיר או כהה';

  @override
  String get themeSystem => 'מערכת';

  @override
  String get themeLight => 'בהיר';

  @override
  String get themeDark => 'כהה';

  @override
  String get targetBitrateEditTooltip => 'הזנת קצב סיביות';

  @override
  String targetBitrateRangeHint(String range) {
    return 'טווח מותר: ⁦$range⁩';
  }

  @override
  String get hwEncoderTitle => 'מקודד חומרה (מהיר)';

  @override
  String get hwEncoderSubtitle =>
      'מהיר בהרבה, אך דורש קצב סיביות כפול בערך לאותה איכות. במצב קצב סיביות בלבד.';

  @override
  String get hwEncoderHdrHint =>
      'וידאו ⁦HDR⁩ — יומר באמצעות מקודד התוכנה כדי לשמור על ה-⁦HDR⁩.';

  @override
  String get hwEncoderFallback =>
      'מקודד החומרה נכשל — ההמרה מתבצעת במקום זאת באמצעות מקודד התוכנה.';

  @override
  String hwEncoderContainerHint(String format) {
    return '⁦$format⁩ אינו נתמך על ידי מקודד החומרה — פורמט זה יומר באמצעות מקודד התוכנה.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'מקודד החומרה כובה — הוא תומך במצב קצב סיביות בלבד.';

  @override
  String get resolutionPresetLabel => 'תבנית';

  @override
  String get resolutionOriginal => 'מקורי';

  @override
  String get resolutionCustom => 'מותאם אישית';

  @override
  String get aspectRatioLabel => 'יחס גובה-רוחב';

  @override
  String get aspectOriginal => 'מקורי';

  @override
  String get aspectCustom => 'מותאם אישית';

  @override
  String get fitModeLabel => 'התאמה';

  @override
  String get fitPad => 'פסים';

  @override
  String get fitCrop => 'חיתוך';

  @override
  String get fitStretch => 'מתיחה';

  @override
  String get fitModeInfoContent =>
      'ליעד יש יחס גובה-רוחב שונה מזה של הסרטון.\n\nפסים ← כל התמונה נשארת גלויה, ופסים שחורים ממלאים את השאר\nחיתוך ← מרכז התמונה נשאר, והשוליים נחתכים\nמתיחה ← התמונה נמתחת ומעוותת כדי למלא את המסגרת';

  @override
  String get deleteOriginal => 'מחיקת המקור';

  @override
  String get originalTrashed => 'המקור הועבר לאשפה — ניתן לשחזר אותו משם.';

  @override
  String get originalTrashFailed => 'לא ניתן למחוק את המקור.';

  @override
  String get burnInSubtitlesLabel => 'הוספת כתוביות';

  @override
  String get burnInSubtitlesInfoContent =>
      'קבועות: הכתוביות מוטמעות בתמונת הווידאו. הן מוצגות בכל נגן ולא ניתן לכבות אותן בהמשך. בסרטונים שנשארים ב-⁦HDR⁩ הן עשויות להיראות בהירות מאוד.\n\nלהפעלה ולכיבוי: הכתוביות מתווספות כרצועה נפרדת שניתן להפעיל או לכבות בנגן. לא כל נגן מציג אותן, ולעיתים קרובות הן אובדות בעת שיתוף הסרטון. מצב זה אינו זמין עבור ⁦AVI⁩ ו-⁦MPEG-TS⁩.\n\nתמיכה בקובצי ⁦SRT⁩ ו-⁦ASS⁩. עיצוב ומיקום של ⁦ASS⁩ נשמרים במלואם במצב “קבועות” ובקובצי ⁦MKV⁩. פורמטים אחרים שומרים רק חלק מהעיצוב, ללא מיקומים.';

  @override
  String get subtitleModeBurnIn => 'קבועות';

  @override
  String get subtitleModeTrack => 'להפעלה ולכיבוי';

  @override
  String get subtitleTrackEmpty => 'אין כתוביות בחלק שנבחר מהסרטון.';

  @override
  String get sharedVideoBusy =>
      'השלימו תחילה את ההמרה הנוכחית, ולאחר מכן שתפו את הסרטון שוב.';

  @override
  String get burnInSubtitlesSelect => 'בחירת קובץ ⁦SRT⁩ או ⁦ASS⁩';

  @override
  String get burnInSubtitlesRemove => 'הסרת קובץ כתוביות';

  @override
  String get burnInSubtitlesUnsupported => 'בחרו קובץ ⁦.srt⁩ או ⁦.ass⁩.';

  @override
  String get burnInSubtitlesInvalid =>
      'לא ניתן לקרוא את קובץ הכתוביות הזה או שהוא אינו מכיל כתוביות תקינות.';

  @override
  String get burnInSubtitlesMissing =>
      'קובץ הכתוביות אינו זמין עוד. בחרו אותו שוב.';

  @override
  String get subtitleTextSizeLabel => 'גודל טקסט';

  @override
  String get subtitleTextSizeSmall => 'קטן';

  @override
  String get subtitleTextSizeMedium => 'בינוני';

  @override
  String get subtitleTextSizeLarge => 'גדול';

  @override
  String get subtitlePositionLabel => 'מיקום';

  @override
  String get subtitlePositionBottom => 'למטה';

  @override
  String get subtitlePositionTop => 'למעלה';

  @override
  String get subtitleBackgroundTitle => 'רקע אפור';

  @override
  String batchSummary(int count, String duration) {
    return '$count סרטונים · ⁦$duration⁩';
  }

  @override
  String get batchOnlySingleHint => 'קיצור וכתוביות זמינים רק עבור סרטון יחיד.';

  @override
  String batchUnreadable(int count) {
    return 'לא ניתן היה לקרוא חלק מהסרטונים והם הושמטו ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'נוספו רק $max הסרטונים הראשונים.';
  }

  @override
  String get batchRemoveVideo => 'הסרה';

  @override
  String get batchAudioFolderTitle => 'שמירת קובצי שמע';

  @override
  String get batchAudioFolderContent =>
      'בחרו תיקייה עבור קובצי השמע. כל הקבצים מקבוצה זו יישמרו שם.';

  @override
  String get batchChooseFolder => 'בחירת תיקייה';

  @override
  String batchProgressTitle(int current, int total) {
    return 'סרטון $current מתוך $total';
  }

  @override
  String get batchSkipVideo => 'דילוג על סרטון';

  @override
  String get batchCancelContent => 'סרטונים שכבר הושלמו נשארים שמורים.';

  @override
  String get batchStatusWaiting => 'ממתין';

  @override
  String get batchStatusSaved => 'נשמר';

  @override
  String get batchStatusFailed => 'נכשל';

  @override
  String get batchStatusSkipped => 'דולג';

  @override
  String batchResult(int saved, int total) {
    return '$saved מתוך $total נשמרו';
  }

  @override
  String get batchDeleteOriginals => 'מחיקת המקורות';

  @override
  String get batchOriginalsTrashed =>
      'המקורות הועברו לאשפה — ניתן לשחזר אותם משם.';

  @override
  String get batchStatusNoAudio => 'ללא שמע';

  @override
  String get noAudioTrack => 'לסרטון זה אין רצועת שמע.';

  @override
  String get batchNoAudioTracks => 'לאף אחד מהסרטונים הללו אין רצועת שמע.';

  @override
  String get welcomeTitle => 'ברוכים הבאים לממיר וידאו';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'הקישו על \"$selectButton\", בחרו איכות ואז הקישו על \"$convertButton\". הכול מתבצע ישירות בטלפון שלכם, והסרטונים שלכם לא מועלים לשום מקום.';
  }

  @override
  String get welcomeDiscover => 'גלו אפשרויות נוספות';

  @override
  String get welcomeBatchTitle => 'מספר סרטונים בבת אחת';

  @override
  String get welcomeBatchDescription =>
      'סמנו כמה סרטונים בעת הבחירה. הם יומרו זה אחר זה עם אותן הגדרות.';

  @override
  String get welcomeShareTitle => 'ישירות מהגלריה';

  @override
  String get welcomeShareDescription =>
      'בגלריה, הקישו על \"שיתוף\" בסרטון ובחרו \"ממיר וידאו\".';

  @override
  String get welcomeExpertTitle => 'מצב מומחה';

  @override
  String get welcomeExpertDescription =>
      'בחרו בעצמכם את הקודק, הפורמט, הרזולוציה וקצב הסיביות, והוסיפו כתוביות.';

  @override
  String get welcomeOutro => 'המרה מהנה!';

  @override
  String get welcomeStart => 'מתחילים';

  @override
  String get presetLabel => 'תבנית';

  @override
  String get presetDefault => 'ברירת מחדל';

  @override
  String get presetModified => 'תבנית (שונתה)';

  @override
  String get presetNew => 'תבנית חדשה';

  @override
  String get presetSave => 'שמירת תבנית';

  @override
  String get presetName => 'שם';

  @override
  String get presetSaveHint => 'קובץ הכתוביות וטווח הקיצור אינם נשמרים.';

  @override
  String get presetNameTaken => 'שם זה כבר בשימוש.';

  @override
  String presetOverwriteContent(String name) {
    return 'התבנית \"⁦$name⁩\" כבר קיימת. להחליף אותה?';
  }

  @override
  String get presetOverwrite => 'החלפה';

  @override
  String get presetRename => 'שינוי שם תבנית';

  @override
  String get presetDelete => 'מחיקת תבנית';

  @override
  String presetDeleteContent(String name) {
    return 'למחוק את התבנית \"⁦$name⁩\"?';
  }

  @override
  String presetSaved(String name) {
    return 'התבנית \"⁦$name⁩\" נשמרה.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'הכתוביות מוטמעות בתמונה באופן קבוע. הן מוצגות בכל נגן ולא ניתן לכבות אותן בהמשך.\n\nתמיכה בקובצי ⁦SRT⁩ ו-⁦ASS⁩. גודל טקסט, מיקום וכתוביות שניתנות להפעלה ולכיבוי זמינים במצב מומחה.';

  @override
  String get streamCopyLabel => 'מקורי (העתקה)';

  @override
  String get streamCopyInfoContent =>
      'מקורי (העתקה) שומר על הרצועה כפי שהיא, ללא קידוד מחדש. זה מהיר מאוד וללא אובדן איכות, אך הקובץ לא יקטן. פורמטים שאינם יכולים להכיל את הקודק מושבתים.';

  @override
  String get streamCopyVideoUse =>
      'שימושי כשרוצים להמיר רק את השמע ולהשאיר את התמונה ללא שינוי.';

  @override
  String get streamCopyAudioUse =>
      'מומלץ כשרוצים להמיר רק את הווידאו ולהשאיר את השמע ללא שינוי.';

  @override
  String get streamCopyVideoHint =>
      'הווידאו מועתק ללא שינוי. האיכות, הרזולוציה וקצב הפריימים נשארים כמו במקור.';

  @override
  String streamCopyStartHint(String time) {
    return 'סרטון מועתק יכול להתחיל רק בפריים מפתח. הוא יתחיל ב-⁦$time⁩.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return '⁦$format⁩ אינו יכול להכיל כתוביות כשהווידאו מועתק. בחרו פורמט אחר או הסירו את הכתוביות.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'סרטונים שלא ניתן להעתיק ויקודדו מחדש: $count';
  }
}
