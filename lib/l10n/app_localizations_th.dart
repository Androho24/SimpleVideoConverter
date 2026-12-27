// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get qualityLabel => 'คุณภาพ';

  @override
  String get quality2160pHigh => '2160p สูง';

  @override
  String get quality2160pMedium => '2160p ปานกลาง';

  @override
  String get quality2160pLow => '2160p ต่ำ';

  @override
  String get quality2160pVeryLow => '2160p ต่ำมาก';

  @override
  String get quality1440pHigh => '1440p สูง';

  @override
  String get quality1440pMedium => '1440p ปานกลาง';

  @override
  String get quality1440pLow => '1440p ต่ำ';

  @override
  String get quality1440pVeryLow => '1440p ต่ำมาก';

  @override
  String get quality1080pHigh => '1080p สูง';

  @override
  String get quality1080pMedium => '1080p ปานกลาง';

  @override
  String get quality1080pLow => '1080p ต่ำ';

  @override
  String get quality1080pVeryLow => '1080p ต่ำมาก';

  @override
  String get quality720pHigh => '720p สูง';

  @override
  String get quality720pMedium => '720p ปานกลาง';

  @override
  String get quality720pLow => '720p ต่ำ';

  @override
  String get quality720pVeryLow => '720p ต่ำมาก';

  @override
  String get quality480pHigh => '480p สูง';

  @override
  String get quality480pMedium => '480p ปานกลาง';

  @override
  String get quality480pLow => '480p ต่ำ';

  @override
  String get quality480pVeryLow => '480p ต่ำมาก';

  @override
  String get quality360pHigh => '360p สูง';

  @override
  String get quality360pMedium => '360p ปานกลาง';

  @override
  String get quality360pLow => '360p ต่ำ';

  @override
  String get quality360pVeryLow => '360p ต่ำมาก';

  @override
  String get mute => 'ปิดเสียง';

  @override
  String get ok => 'ตกลง';

  @override
  String get selectVideo => 'เลือกวิดีโอ';

  @override
  String get videoLoading => 'กำลังโหลดวิดีโอ…';

  @override
  String get modeNormal => 'ปกติ';

  @override
  String get modeExpert => 'ขั้นสูง';

  @override
  String get invalidVideoFile => 'กรุณาเลือกไฟล์วิดีโอที่ถูกต้อง';

  @override
  String sharedVideoReadError(String button) {
    return 'อ่านวิดีโอที่แชร์มาไม่ได้ โปรดเปิดในแอปผ่าน “$button”';
  }

  @override
  String get fileLoadError =>
      'อ่านวิดีโอไม่ได้ โปรดคัดลอกไปยังที่จัดเก็บข้อมูลภายในแล้วลองอีกครั้ง';

  @override
  String get errorDetails => 'รายละเอียด';

  @override
  String get previewNotAvailable =>
      'ไม่สามารถแสดงตัวอย่างได้ แต่วิดีโอยังสามารถแปลงได้';

  @override
  String get previewNotAvailableLabel =>
      'ไม่สามารถแสดงตัวอย่างได้\n(ความละเอียดสูงเกินไปสำหรับอุปกรณ์นี้)';

  @override
  String get noVideoLoaded => 'กรุณาโหลดวิดีโอก่อน';

  @override
  String get cancelConversionTitle => 'ยกเลิกการแปลง?';

  @override
  String get cancelConversionContent => 'ความคืบหน้าในการแปลงจะหายไป';

  @override
  String get continueConversion => 'ดำเนินการต่อ';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get discardVideoTitle => 'ทิ้งวิดีโอ?';

  @override
  String get discardVideoContent => 'วิดีโอที่แปลงแล้วจะถูกลบและจะไม่ถูกบันทึก';

  @override
  String get keep => 'เก็บไว้';

  @override
  String get discard => 'ทิ้ง';

  @override
  String get save => 'บันทึก';

  @override
  String get saveVideoDialogTitle => 'บันทึกวิดีโอ';

  @override
  String get savedSuccess => 'บันทึกแล้ว!';

  @override
  String get open => 'เปิด';

  @override
  String get openGallery => 'เปิดแกลเลอรี';

  @override
  String get openVideo => 'เปิดวิดีโอ';

  @override
  String get autoSaveTitle => 'บันทึกไฟล์วิดีโออัตโนมัติ';

  @override
  String get autoSaveSubtitle => 'วิดีโอจะถูกบันทึกโดยอัตโนมัติหลังจากการแปลง';

  @override
  String get videoCodecTitle => 'โคเดกวิดีโอ';

  @override
  String get videoCodecSubtitle => 'โคเดกวิดีโอสำหรับการแปลงในโหมดปกติ';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC หรือ AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 รองรับการใช้งานได้กว้างที่สุดและโดยทั่วไปแปลงได้เร็วกว่า\n\nH.265/HEVC สามารถสร้างไฟล์ที่เล็กลงโดยมีคุณภาพภาพใกล้เคียงกัน แต่ใช้เวลาแปลงนานกว่า อุปกรณ์หรือแอปรุ่นเก่าอาจไม่สามารถเล่นผลลัพธ์ได้\n\nAV1 เป็นโคเดกสมัยใหม่ที่ออกแบบมาเพื่อไฟล์ขนาดเล็ก อุปกรณ์และแอปรุ่นเก่ามักเล่นผลลัพธ์ไม่ได้\n\nตัวเข้ารหัสทั้งหมดรวมอยู่ในแอปและไม่ขึ้นอยู่กับโคเดกที่ติดตั้งในอุปกรณ์';

  @override
  String get saveError =>
      'เกิดข้อผิดพลาดในการบันทึก อาจมีพื้นที่จัดเก็บไม่เพียงพอ';

  @override
  String get saveErrorOutOfMemory =>
      'หน่วยความจำไม่เพียงพอที่จะบันทึกไฟล์นี้ กรุณาลองใช้คลิปที่สั้นกว่าหรือคุณภาพต่ำลง';

  @override
  String get conversionDone => 'เสร็จสิ้น!';

  @override
  String conversionProgress(String percent) {
    return 'กำลังแปลง: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'การแปลงล้มเหลว: $error';
  }

  @override
  String get settingsTitle => 'การตั้งค่า';

  @override
  String get licensesTitle => 'ใบอนุญาต';

  @override
  String get licensesSubtitle => 'ใบอนุญาตโอเพนซอร์สของแอปนี้';

  @override
  String get gplLicenseTitle => 'ข้อความใบอนุญาต GPL-3.0';

  @override
  String get sourceCodeTitle => 'ซอร์สโค้ด (GitHub)';

  @override
  String get privacyPolicyTitle => 'นโยบายความเป็นส่วนตัว';

  @override
  String get adConsentTitle => 'การตั้งค่าความเป็นส่วนตัว';

  @override
  String get imprintTitle => 'ข้อมูลผู้ให้บริการ';

  @override
  String get linkOpenError => 'ไม่สามารถเปิดลิงก์ได้';

  @override
  String get muteTooltip => 'คำอธิบายการปิดเสียง';

  @override
  String get muteInfoContent =>
      'ลบเสียงออกจากวิดีโอที่แปลงแล้วทั้งหมด\n\nมีประโยชน์ เช่น ใช้ลบเสียงรบกวนพื้นหลังหรือลดขนาดไฟล์';

  @override
  String estimatedSize(String size) {
    return 'ขนาดโดยประมาณ: $size MB';
  }

  @override
  String get convertButton => 'แปลง';

  @override
  String get crfLabel => 'คุณภาพวิดีโอ (CRF)';

  @override
  String get crfInfoTitle => 'CRF — คุณภาพวิดีโอ';

  @override
  String get crfInfoContent =>
      '18 → แทบไม่สูญเสียคุณภาพ\n23 → มาตรฐาน (สมดุลดี)\n28 → คุณภาพลดลงอย่างเห็นได้ชัด\n51 → คุณภาพต่ำสุด\n\nแนะนำ: 18–28\n\nH.265: ค่า 28 ให้ไฟล์เล็กกว่ามาก แต่คุณภาพต่ำกว่า H.264 ที่ 23 เล็กน้อย';

  @override
  String get crfInfoContentWideScale =>
      '25 → แทบไม่สูญเสียคุณภาพ\n30 → มาตรฐาน (สมดุลดี)\n38 → คุณภาพลดลงอย่างเห็นได้ชัด\n63 → คุณภาพต่ำสุด\n\nแนะนำ: 25–38\n\nVP9 และ AV1 ใช้สเกล 0–63 ตัวเลขเดียวกันจึงให้คุณภาพต่างจาก H.264/H.265';

  @override
  String get resolutionLabel => 'ความละเอียด';

  @override
  String get resolutionInfoTitle => 'ความละเอียดทั่วไป';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 × 720 — HD\n854 × 480 — 480p\n640 × 360 — 360p\n426 × 240 — 240p\n\nคำแนะนำ: เว้นช่องหนึ่งไว้ = อีกช่องจะถูกคำนวณตามสัดส่วน';

  @override
  String get widthLabel => 'ความกว้าง';

  @override
  String get heightLabel => 'ความสูง';

  @override
  String get emptyEqualsOriginal => 'ว่าง = ต้นฉบับ';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'เฟรมต่อวินาที';

  @override
  String get fpsInfoContent =>
      'ต้นฉบับ → ใช้ค่า FPS เดิมของวิดีโอต้นฉบับ\n24 → มาตรฐานภาพยนตร์\n25 → มาตรฐาน PAL/ทีวี (ยุโรป)\n30 → NTSC/ทีวี, โซเชียลมีเดีย\n60 → ลื่นไหล, เกม, กีฬา';

  @override
  String get audioBitrateLabel => 'บิตเรตเสียง';

  @override
  String get silent => 'ไม่มีเสียง';

  @override
  String get audioBitrateInfoContent =>
      'ไม่มีเสียง → ไม่มีเสียงประกอบ\n64 kbps → เสียงพูด, พอดแคสต์\n96 kbps → คุณภาพเสียงพูดดี\n128 kbps → มาตรฐานสำหรับเพลง\n192 kbps → คุณภาพเสียงสูง\n320 kbps → คุณภาพ MP3 สูงสุด';

  @override
  String get audioCodecLabel => 'โคเดกเสียง';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → รองรับได้ดีที่สุดและมักแปลงได้เร็วกว่า\nH.265 → ไฟล์เล็กลงที่คุณภาพใกล้เคียงกัน แต่ช้ากว่า\nVP9 → โคเดกแบบเปิดที่มีประสิทธิภาพสำหรับ WebM และ MKV การเข้ารหัสด้วยซอฟต์แวร์ช้ากว่า\nAV1 → โคเดกสมัยใหม่สำหรับไฟล์ขนาดเล็ก เข้ารหัสด้วยซอฟต์แวร์เท่านั้น\nXvid → โคเดก MPEG-4 รุ่นเก่าสำหรับ AVI และเครื่องเล่นรุ่นเก่า\n\nรูปแบบเอาต์พุตที่ใช้ได้ขึ้นอยู่กับโคเดกวิดีโอและเสียงที่เลือก';

  @override
  String get xvidLegacyLabel => 'Xvid (รุ่นเก่า)';

  @override
  String get av1SlowHint =>
      'AV1 เข้ารหัสด้วยซอฟต์แวร์เท่านั้นและช้ากว่า H.264/H.265 มาก';

  @override
  String get av1HighResHint => 'หากสูงกว่า 720p ควรลดความละเอียดก่อน';

  @override
  String get audioCodecInfoContent =>
      'AAC → มาตรฐานสำหรับ MP4, รองรับได้ดีที่สุด\nMP3 → โคเดกรุ่นเก่าที่ใช้กันแพร่หลาย\nOpus → ทันสมัยและมีประสิทธิภาพ เหมาะสำหรับ WebM และ MKV\nAC3 → Dolby Digital สำหรับแหล่งเสียงรอบทิศทางเท่านั้น (≥ 3 ช่อง)\nVorbis → โคเดกแบบเปิดสำหรับ WebM และ MKV\n\nรูปแบบเอาต์พุตที่ไม่เข้ากันจะถูกปิดใช้งานโดยอัตโนมัติ';

  @override
  String get outputFormatLabel => 'รูปแบบเอาต์พุต';

  @override
  String get outputFormatInfoContent =>
      'MP4 → ใช้งานได้ทั่วไป รองรับได้ดีที่สุด\nMKV → คอนเทนเนอร์ยืดหยุ่นสำหรับโคเดกทั้งหมดที่มี\nMOV → เวิร์กโฟลว์ Apple/QuickTime\nAVI → รูปแบบรุ่นเก่าที่ใช้ Xvid\nMPEG-TS → ทรานสปอร์ตสตรีมสำหรับทีวีและสตรีมมิง\nWebM → รูปแบบเว็บสมัยใหม่ที่ใช้ VP9 กับ Opus หรือ Vorbis\n\nรูปแบบที่ไม่เข้ากันจะแสดงแบบจาง เมื่อเลือก โคเดกวิดีโอเริ่มต้นและโคเดกเสียงที่เข้ากันได้จะถูกตั้งค่าอัตโนมัติหากจำเป็น';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '$videoCodec + $audioCodec รองรับโดย: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'เปลี่ยนรูปแบบเอาต์พุตเป็น $format แล้ว';
  }

  @override
  String get orig => 'ต้นฉบับ';

  @override
  String get resolutionExplainTitle => 'ความละเอียดหมายถึงอะไร?';

  @override
  String get resolutionExplainContent =>
      '360p (640×360) → ไฟล์ขนาดเล็กมาก,\nเช่น สำหรับ WhatsApp\n\n480p (854×480) → ความละเอียดมาตรฐาน (SD)\n\n720p (1280×720) → HD, เหมาะสำหรับอุปกรณ์พกพา\n\n1080p (1920×1080) → Full HD, เป็นมาตรฐานสำหรับ\nYouTube และทีวี\n\nสูง/ปานกลาง/ต่ำ หมายถึงระดับคุณภาพที่ความละเอียดเดียวกัน — ยิ่งสูง ไฟล์ก็ยิ่งใหญ่';

  @override
  String get resolutionTooltip => 'คำอธิบายความละเอียด';

  @override
  String get trimArea => 'ช่วงการตัด';

  @override
  String trimStartLabel(String time) {
    return 'เริ่มต้น: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'สิ้นสุด: $time';
  }

  @override
  String get trimStartHere => 'เริ่มที่นี่';

  @override
  String get trimEndHere => 'สิ้นสุดที่นี่';

  @override
  String get trimNudgeEarlier => 'ถอยหลัง 0.1 วินาที';

  @override
  String get trimNudgeLater => 'เดินหน้า 0.1 วินาที';

  @override
  String get adLoading => 'กำลังโหลดโฆษณา…';

  @override
  String get convertedPrefix => 'converted_';

  @override
  String get removeAdsTitle => 'ลบโฆษณา';

  @override
  String removeAdsSubtitle(String price) {
    return 'ซื้อครั้งเดียว – $price';
  }

  @override
  String get removeAdsActiveTitle => 'ไม่มีโฆษณา ✓';

  @override
  String get removeAdsActiveSubtitle => 'ขอบคุณสำหรับการสนับสนุนของคุณ!';

  @override
  String get restorePurchasesTitle => 'กู้คืนการซื้อ';

  @override
  String get purchaseButton => 'ซื้อ';

  @override
  String get purchaseError => 'การซื้อไม่สำเร็จ กรุณาลองอีกครั้ง';

  @override
  String get purchaseSuccess => 'ขอบคุณ! ปิดโฆษณาแล้ว';

  @override
  String get appName => 'ตัวแปลงวิดีโอ';

  @override
  String get audioOnly => 'เสียงเท่านั้น';

  @override
  String get audioOnlyTooltip => 'คำอธิบายโหมดเสียงเท่านั้น';

  @override
  String get audioOnlyInfoContent =>
      'แยกเฉพาะแทร็กเสียงออกจากวิดีโอ — ไม่มีภาพ\n\nโหมดปกติ: MP3 ที่ 192 kbps\nโหมดขั้นสูง: ใช้โคเดกและบิตเรตจากการตั้งค่าเสียง\n\nมีประโยชน์ เช่น บันทึกเพลงหรือพอดแคสต์จากวิดีโอ';

  @override
  String get aspectLocked => 'ล็อกอัตราส่วนภาพ';

  @override
  String get aspectUnlocked => 'ปลดล็อกอัตราส่วนภาพ';

  @override
  String get cpuWarningTitle => 'ไฟล์ขนาดใหญ่';

  @override
  String get cpuWarningContent =>
      'วิดีโอนี้มีความยาวมากกว่า 5 นาที บนอุปกรณ์รุ่นเก่า การแปลงอาจใช้ CPU สูง — เป็นเรื่องปกติ\n\nคุณสามารถวางโทรศัพท์ทิ้งไว้ได้ แอปจะทำงานต่อในพื้นหลัง';

  @override
  String get cpuWarningCheckbox => 'อย่าแสดงอีก';

  @override
  String get storageWarningTitle => 'พื้นที่เก็บข้อมูลไม่เพียงพอ';

  @override
  String storageWarningContent(String available, String required) {
    return 'อุปกรณ์ของคุณมีพื้นที่ว่างเพียง $available MB การแปลงต้องใช้พื้นที่ประมาณ $required MB โปรดเพิ่มพื้นที่ว่างก่อน';
  }

  @override
  String get feedbackTitle => 'ข้อเสนอแนะและการสนับสนุน';

  @override
  String get feedbackSubtitle => 'ส่งบั๊ก ข้อเสนอแนะ หรือความคิดเห็น';

  @override
  String get feedbackCategoryLabel => 'หมวดหมู่';

  @override
  String get feedbackCategoryBug => 'รายงานบั๊ก';

  @override
  String get feedbackCategoryFeature => 'คำขอเพิ่มฟีเจอร์';

  @override
  String get feedbackCategoryFeedback => 'ข้อเสนอแนะทั่วไป';

  @override
  String get feedbackMessageHint => 'อธิบายปัญหาของคุณ…';

  @override
  String get feedbackSendButton => 'ส่ง';

  @override
  String get notificationPermissionTitle => 'การแปลงพื้นหลัง';

  @override
  String get notificationPermissionContent =>
      'อนุญาตการแจ้งเตือนเพื่อให้การแปลงสามารถดำเนินต่อไปได้ในขณะที่คุณใช้แอปอื่น ๆ หากไม่มีการอนุญาตนี้ แอปจะต้องเปิดอยู่ตลอดเวลา';

  @override
  String get notificationPermissionNotNow => 'ไม่ตอนนี้';

  @override
  String get notificationPermissionAllow => 'อนุญาต';

  @override
  String get notificationPermissionDenied =>
      'เปิดการแจ้งเตือนในการตั้งค่าเพื่อแปลงในพื้นหลัง';

  @override
  String get notificationPermissionOpenSettings => 'การตั้งค่า';

  @override
  String get backButton => 'ย้อนกลับ';

  @override
  String get appSettingsTitle => 'การตั้งค่าแอป';

  @override
  String get appSettingsSubtitle => 'การบันทึกอัตโนมัติและความเป็นส่วนตัว';

  @override
  String get openSourceTitle => 'โอเพนซอร์ส';

  @override
  String get openSourceSubtitle => 'ใบอนุญาตและซอร์สโค้ด';

  @override
  String get openSourceLicensesTitle => 'ใบอนุญาตโอเพนซอร์ส';

  @override
  String get legalSectionTitle => 'ข้อกฎหมาย';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'โหมดการเข้ารหัส';

  @override
  String get encodingModeCrf => 'คุณภาพ (CRF)';

  @override
  String get encodingModeBitrate => 'บิตเรต';

  @override
  String get audioTrackLabel => 'แทร็กเสียง';

  @override
  String get audioTrackAll => 'แทร็กเสียงทั้งหมด';

  @override
  String get audioTrackDefault => 'แทร็กเริ่มต้น';

  @override
  String get audioTrackInfoContent =>
      'วิดีโอบางรายการมีแทร็กเสียงหลายแทร็ก เช่น ในภาษาต่าง ๆ เลือกแทร็กที่ต้องการเก็บไว้\n\nหากเก็บแทร็กเสียงทั้งหมด ไฟล์จะมีขนาดใหญ่ขึ้น และสลับแทร็กได้เฉพาะในเครื่องเล่นที่รองรับเท่านั้น\n\nตัวอย่างอาจเล่นแทร็กเสียงอื่น';

  @override
  String get audioChannelsLabel => 'ช่องเสียง';

  @override
  String get audioChannelsInfoContent =>
      'ต้นฉบับ → รักษาการจัดวางช่องเสียงต้นฉบับ\nสเตอริโอ → 2.0 (ลดช่องเสียงหากจำเป็น)\nโมโน → 1 ช่อง (ไฟล์ขนาดเล็กที่สุด)\n5.1 → เสียงรอบทิศทาง 6 ช่อง (สำหรับแหล่งเสียงรอบทิศทางเท่านั้น)\n\nรองรับการลดช่องเสียง (เช่น 5.1 → สเตอริโอ) แต่ไม่รองรับการเพิ่มช่องเสียง';

  @override
  String get audioChannelOriginal => 'ต้นฉบับ';

  @override
  String get audioChannelStereo => 'สเตอริโอ';

  @override
  String get audioChannelMono => 'โมโน';

  @override
  String get targetBitrateLabel => 'เป้าหมายบิตเรต';

  @override
  String get targetBitrateInfoTitle => 'เป้าหมายบิตเรต';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → การบีบอัดสูง เหมาะสำหรับแอปส่งข้อความ\n4–8 Mbps → คุณภาพปกติ/ดีที่ 1080p\n12 Mbps → คุณภาพสูงที่ 1080p / คุณภาพต่ำที่ 4K\n20 Mbps → คุณภาพสตรีมมิง 4K\n\nค่ากำหนดเอง: ผ่านไอคอนดินสอ (500–100000 kbps)\n\nไม่เหมือนกับ CRF คุณภาพอาจแตกต่างกันระหว่างฉาก ใช้ CRF เพื่อผลลัพธ์ที่ดีกว่าที่ขนาดไฟล์เท่ากัน';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 และ AV1 ให้คุณภาพเท่ากันที่บิตเรตประมาณครึ่งหนึ่งของค่าเหล่านี้';

  @override
  String get rateAppTitle => 'ให้คะแนนแอป';

  @override
  String get proHintTitle => 'เวอร์ชันไม่มีโฆษณา';

  @override
  String get proHintBody =>
      'ด้วยการซื้อครั้งเดียว คุณสามารถลบโฆษณาออกจากแอปได้อย่างถาวร';

  @override
  String get proHintLater => 'ภายหลัง';

  @override
  String get restoreError =>
      'ไม่สามารถกู้คืนการซื้อได้ ขณะนี้ Play Store ไม่สามารถใช้งานได้ — กรุณาลองใหม่อีกครั้ง';

  @override
  String get restoreNoPurchases => 'ไม่พบการซื้อก่อนหน้านี้';

  @override
  String get hdrCodecSwitched =>
      'ตรวจพบวิดีโอ HDR — จะใช้ H.265 กับวิดีโอนี้เพื่อคงสีไว้';

  @override
  String get themeTitle => 'ลักษณะที่ปรากฏ';

  @override
  String get themeSubtitle => 'ใช้ตามระบบ หรือเลือกธีมสว่าง/มืด';

  @override
  String get themeSystem => 'ระบบ';

  @override
  String get themeLight => 'สว่าง';

  @override
  String get themeDark => 'มืด';

  @override
  String get targetBitrateEditTooltip => 'ป้อนบิตเรต';

  @override
  String targetBitrateRangeHint(String range) {
    return 'ช่วงที่อนุญาต: $range';
  }

  @override
  String get hwEncoderTitle => 'ตัวเข้ารหัสฮาร์ดแวร์ (เร็ว)';

  @override
  String get hwEncoderSubtitle =>
      'เร็วกว่ามาก แต่ต้องใช้บิตเรตประมาณสองเท่าเพื่อให้ได้คุณภาพเท่ากัน ใช้ได้เฉพาะโหมดบิตเรต';

  @override
  String get hwEncoderHdrHint =>
      'วิดีโอ HDR — จะแปลงด้วยตัวเข้ารหัสซอฟต์แวร์เพื่อคง HDR ไว้';

  @override
  String get hwEncoderFallback =>
      'ตัวเข้ารหัสฮาร์ดแวร์ล้มเหลว — กำลังแปลงด้วยตัวเข้ารหัสซอฟต์แวร์';

  @override
  String hwEncoderContainerHint(String format) {
    return 'ตัวเข้ารหัสฮาร์ดแวร์ไม่รองรับ $format — รูปแบบนี้จะแปลงด้วยตัวเข้ารหัสซอฟต์แวร์';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'ปิดตัวเข้ารหัสฮาร์ดแวร์แล้ว — รองรับเฉพาะโหมดบิตเรต';

  @override
  String get resolutionPresetLabel => 'ค่าที่ตั้งไว้';

  @override
  String get resolutionOriginal => 'ต้นฉบับ';

  @override
  String get resolutionCustom => 'กำหนดเอง';

  @override
  String get aspectRatioLabel => 'อัตราส่วนภาพ';

  @override
  String get aspectOriginal => 'ต้นฉบับ';

  @override
  String get aspectCustom => 'กำหนดเอง';

  @override
  String get fitModeLabel => 'การปรับให้พอดี';

  @override
  String get fitPad => 'แถบดำ';

  @override
  String get fitCrop => 'ครอป';

  @override
  String get fitStretch => 'ยืด';

  @override
  String get fitModeInfoContent =>
      'ปลายทางมีอัตราส่วนภาพต่างจากวิดีโอ\n\nแถบดำ → เห็นภาพทั้งหมด ส่วนที่เหลือเติมด้วยแถบสีดำ\nครอป → ตัดเอาส่วนกลางภาพ ขอบจะหายไป\nยืด → ภาพจะถูกยืดจนเต็มกรอบ';

  @override
  String get deleteOriginal => 'ลบต้นฉบับ';

  @override
  String get originalTrashed =>
      'ย้ายต้นฉบับไปที่ถังขยะแล้ว — กู้คืนได้จากที่นั่น';

  @override
  String get originalTrashFailed => 'ไม่สามารถลบต้นฉบับได้';

  @override
  String get burnInSubtitlesLabel => 'เพิ่มคำบรรยาย';

  @override
  String get burnInSubtitlesInfoContent =>
      'ถาวร: คำบรรยายจะถูกวาดลงในภาพวิดีโอ แสดงในทุกเครื่องเล่นและไม่สามารถปิดได้ในภายหลัง สำหรับวิดีโอที่ยังคงเป็น HDR คำบรรยายอาจดูสว่างมาก\n\nเปิด/ปิดได้: คำบรรยายจะถูกเพิ่มเป็นแทร็กแยกต่างหากที่เปิดหรือปิดได้ในเครื่องเล่น บางเครื่องเล่นอาจไม่แสดงคำบรรยาย และมักหายไปเมื่อแชร์วิดีโอ ใช้ไม่ได้กับ AVI และ MPEG-TS\n\nรองรับไฟล์ SRT และ ASS รูปแบบและตำแหน่งของ ASS จะคงไว้ครบถ้วนเมื่อเลือก “ถาวร” และในไฟล์ MKV ส่วนรูปแบบไฟล์อื่นจะคงรูปแบบไว้เพียงบางส่วนและไม่คงตำแหน่ง';

  @override
  String get subtitleModeBurnIn => 'ถาวร';

  @override
  String get subtitleModeTrack => 'เปิด/ปิดได้';

  @override
  String get subtitleTrackEmpty => 'ไม่มีคำบรรยายในส่วนที่เลือกของวิดีโอ';

  @override
  String get sharedVideoBusy =>
      'โปรดทำการแปลงปัจจุบันให้เสร็จก่อน แล้วแชร์วิดีโออีกครั้ง';

  @override
  String get burnInSubtitlesSelect => 'เลือกไฟล์ SRT หรือ ASS';

  @override
  String get burnInSubtitlesRemove => 'นำไฟล์คำบรรยายออก';

  @override
  String get burnInSubtitlesUnsupported => 'กรุณาเลือกไฟล์ .srt หรือ .ass';

  @override
  String get burnInSubtitlesInvalid =>
      'ไม่สามารถอ่านไฟล์คำบรรยายนี้ได้ หรือไฟล์ไม่มีคำบรรยายที่ถูกต้อง';

  @override
  String get burnInSubtitlesMissing =>
      'ไฟล์คำบรรยายไม่พร้อมใช้งานแล้ว กรุณาเลือกอีกครั้ง';

  @override
  String get subtitleTextSizeLabel => 'ขนาดข้อความ';

  @override
  String get subtitleTextSizeSmall => 'เล็ก';

  @override
  String get subtitleTextSizeMedium => 'กลาง';

  @override
  String get subtitleTextSizeLarge => 'ใหญ่';

  @override
  String get subtitlePositionLabel => 'ตำแหน่ง';

  @override
  String get subtitlePositionBottom => 'ด้านล่าง';

  @override
  String get subtitlePositionTop => 'ด้านบน';

  @override
  String get subtitleBackgroundTitle => 'พื้นหลังสีเทา';

  @override
  String batchSummary(int count, String duration) {
    return 'วิดีโอ $count รายการ · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'การตัดต่อและคำบรรยายใช้ได้กับวิดีโอเดียวเท่านั้น';

  @override
  String batchUnreadable(int count) {
    return 'อ่านวิดีโอบางรายการไม่ได้ จึงไม่ได้เพิ่ม ($count)';
  }

  @override
  String batchTruncated(int max) {
    return 'เพิ่มเฉพาะวิดีโอ $max รายการแรกเท่านั้น';
  }

  @override
  String get batchRemoveVideo => 'นำออก';

  @override
  String get batchAudioFolderTitle => 'บันทึกไฟล์เสียง';

  @override
  String get batchAudioFolderContent =>
      'เลือกโฟลเดอร์สำหรับไฟล์เสียง ไฟล์ทั้งหมดจากชุดนี้จะบันทึกไว้ที่นั่น';

  @override
  String get batchChooseFolder => 'เลือกโฟลเดอร์';

  @override
  String batchProgressTitle(int current, int total) {
    return 'วิดีโอ $current จาก $total';
  }

  @override
  String get batchSkipVideo => 'ข้ามวิดีโอนี้';

  @override
  String get batchCancelContent => 'วิดีโอที่เสร็จแล้วยังคงบันทึกอยู่';

  @override
  String get batchStatusWaiting => 'รอคิว';

  @override
  String get batchStatusSaved => 'บันทึกแล้ว';

  @override
  String get batchStatusFailed => 'ไม่สำเร็จ';

  @override
  String get batchStatusSkipped => 'ข้ามแล้ว';

  @override
  String batchResult(int saved, int total) {
    return 'บันทึกแล้ว $saved จาก $total';
  }

  @override
  String get batchDeleteOriginals => 'ลบต้นฉบับ';

  @override
  String get batchOriginalsTrashed =>
      'ย้ายต้นฉบับไปที่ถังขยะแล้ว — กู้คืนได้จากที่นั่น';

  @override
  String get batchStatusNoAudio => 'ไม่มีเสียง';

  @override
  String get noAudioTrack => 'วิดีโอนี้ไม่มีแทร็กเสียง';

  @override
  String get batchNoAudioTracks => 'ไม่มีวิดีโอใดในนี้ที่มีแทร็กเสียง';

  @override
  String get welcomeTitle => 'ยินดีต้อนรับสู่ตัวแปลงวิดีโอ';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'แตะ “$selectButton” เลือกคุณภาพ แล้วแตะ “$convertButton” ทุกอย่างทำงานบนโทรศัพท์ของคุณโดยตรง วิดีโอของคุณจะไม่ถูกอัปโหลดไปที่ใด';
  }

  @override
  String get welcomeDiscover => 'สำรวจความสามารถเพิ่มเติม';

  @override
  String get welcomeBatchTitle => 'หลายวิดีโอพร้อมกัน';

  @override
  String get welcomeBatchDescription =>
      'เลือกหลายวิดีโอในหน้าเลือกไฟล์ ระบบจะแปลงทีละรายการด้วยการตั้งค่าเดียวกัน';

  @override
  String get welcomeShareTitle => 'จากแกลเลอรีโดยตรง';

  @override
  String get welcomeShareDescription =>
      'ในแกลเลอรี แตะ “แชร์” ที่วิดีโอ แล้วเลือก “ตัวแปลงวิดีโอ”';

  @override
  String get welcomeExpertTitle => 'โหมดขั้นสูง';

  @override
  String get welcomeExpertDescription =>
      'กำหนดโคเดก รูปแบบ ความละเอียด และบิตเรตได้เอง พร้อมเพิ่มคำบรรยาย';

  @override
  String get welcomeOutro => 'ขอให้สนุกกับการแปลงวิดีโอ!';

  @override
  String get welcomeStart => 'เริ่มเลย';

  @override
  String get presetLabel => 'พรีเซ็ต';

  @override
  String get presetDefault => 'ค่าเริ่มต้น';

  @override
  String get presetModified => 'พรีเซ็ต (แก้ไขแล้ว)';

  @override
  String get presetNew => 'พรีเซ็ตใหม่';

  @override
  String get presetSave => 'บันทึกพรีเซ็ต';

  @override
  String get presetName => 'ชื่อ';

  @override
  String get presetSaveHint => 'ไฟล์คำบรรยายและช่วงการตัดจะไม่ถูกบันทึก';

  @override
  String get presetNameTaken => 'ชื่อนี้ถูกใช้แล้ว';

  @override
  String presetOverwriteContent(String name) {
    return 'มี “$name” อยู่แล้ว ต้องการเขียนทับหรือไม่';
  }

  @override
  String get presetOverwrite => 'เขียนทับ';

  @override
  String get presetRename => 'เปลี่ยนชื่อพรีเซ็ต';

  @override
  String get presetDelete => 'ลบพรีเซ็ต';

  @override
  String presetDeleteContent(String name) {
    return 'ลบพรีเซ็ต “$name” หรือไม่';
  }

  @override
  String presetSaved(String name) {
    return 'บันทึกพรีเซ็ต “$name” แล้ว';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'คำบรรยายจะถูกฝังลงในภาพอย่างถาวร มองเห็นได้ในทุกเครื่องเล่นและปิดภายหลังไม่ได้\n\nรองรับไฟล์ SRT และ ASS ขนาดข้อความ ตำแหน่ง และคำบรรยายแบบเปิด/ปิดได้มีอยู่ในโหมดขั้นสูง';

  @override
  String get streamCopyLabel => 'ต้นฉบับ (คัดลอก)';

  @override
  String get streamCopyInfoContent =>
      'ต้นฉบับ (คัดลอก) จะเก็บแทร็กไว้ตามเดิมโดยไม่เข้ารหัสใหม่ รวดเร็วมากและไม่เสียคุณภาพ แต่ไฟล์ก็จะไม่เล็กลง รูปแบบที่ไม่รองรับโคเดกจะถูกปิดใช้งาน';

  @override
  String get streamCopyVideoUse =>
      'เหมาะเมื่อต้องการแปลงเฉพาะเสียงและคงภาพไว้ตามเดิม';

  @override
  String get streamCopyAudioUse =>
      'แนะนำเมื่อต้องการแปลงเฉพาะวิดีโอและคงเสียงไว้ตามเดิม';

  @override
  String get streamCopyVideoHint =>
      'วิดีโอจะถูกคัดลอกโดยไม่เปลี่ยนแปลง คุณภาพ ความละเอียด และอัตราเฟรมยังคงเหมือนต้นฉบับ';

  @override
  String streamCopyStartHint(String time) {
    return 'วิดีโอที่คัดลอกเริ่มได้เฉพาะที่คีย์เฟรมเท่านั้น โดยจะเริ่มที่ $time';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return '$format ไม่สามารถใส่คำบรรยายได้เมื่อคัดลอกวิดีโอ โปรดเลือกรูปแบบอื่นหรือลบคำบรรยายออก';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'วิดีโอที่คัดลอกไม่ได้และจะถูกเข้ารหัสใหม่: $count';
  }
}
