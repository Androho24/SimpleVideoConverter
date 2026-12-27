// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get qualityLabel => 'মান';

  @override
  String get quality2160pHigh => '2160p উচ্চ';

  @override
  String get quality2160pMedium => '2160p মাঝারি';

  @override
  String get quality2160pLow => '2160p নিম্ন';

  @override
  String get quality2160pVeryLow => '2160p অতি নিম্ন';

  @override
  String get quality1440pHigh => '1440p উচ্চ';

  @override
  String get quality1440pMedium => '1440p মাঝারি';

  @override
  String get quality1440pLow => '1440p নিম্ন';

  @override
  String get quality1440pVeryLow => '1440p অতি নিম্ন';

  @override
  String get quality1080pHigh => '1080p উচ্চ';

  @override
  String get quality1080pMedium => '1080p মাঝারি';

  @override
  String get quality1080pLow => '1080p নিম্ন';

  @override
  String get quality1080pVeryLow => '1080p অতি নিম্ন';

  @override
  String get quality720pHigh => '720p উচ্চ';

  @override
  String get quality720pMedium => '720p মাঝারি';

  @override
  String get quality720pLow => '720p নিম্ন';

  @override
  String get quality720pVeryLow => '720p অতি নিম্ন';

  @override
  String get quality480pHigh => '480p উচ্চ';

  @override
  String get quality480pMedium => '480p মাঝারি';

  @override
  String get quality480pLow => '480p নিম্ন';

  @override
  String get quality480pVeryLow => '480p অতি নিম্ন';

  @override
  String get quality360pHigh => '360p উচ্চ';

  @override
  String get quality360pMedium => '360p মাঝারি';

  @override
  String get quality360pLow => '360p নিম্ন';

  @override
  String get quality360pVeryLow => '360p অতি নিম্ন';

  @override
  String get mute => 'মিউট';

  @override
  String get ok => 'ঠিক আছে';

  @override
  String get selectVideo => 'ভিডিও নির্বাচন করুন';

  @override
  String get videoLoading => 'ভিডিও লোড হচ্ছে…';

  @override
  String get modeNormal => 'সাধারণ';

  @override
  String get modeExpert => 'এক্সপার্ট';

  @override
  String get invalidVideoFile =>
      'অনুগ্রহ করে একটি বৈধ ভিডিও ফাইল নির্বাচন করুন।';

  @override
  String sharedVideoReadError(String button) {
    return 'শেয়ার করা ভিডিওটি পড়া যায়নি। অ্যাপে “$button” দিয়ে এটি খুলুন।';
  }

  @override
  String get fileLoadError =>
      'ভিডিওটি পড়া যায়নি। এটি ডিভাইসের ইন্টারনাল স্টোরেজে কপি করে আবার চেষ্টা করুন।';

  @override
  String get errorDetails => 'বিস্তারিত';

  @override
  String get previewNotAvailable =>
      'প্রিভিউ উপলব্ধ নয়। তবুও ভিডিওটি কনভার্ট করা যাবে।';

  @override
  String get previewNotAvailableLabel =>
      'প্রিভিউ উপলব্ধ নয়\n(এই ডিভাইসের জন্য রেজোলিউশন খুব বেশি)';

  @override
  String get noVideoLoaded => 'অনুগ্রহ করে প্রথমে একটি ভিডিও লোড করুন।';

  @override
  String get cancelConversionTitle => 'কনভার্শন বাতিল করবেন?';

  @override
  String get cancelConversionContent => 'কনভার্শনের অগ্রগতি হারিয়ে যাবে।';

  @override
  String get continueConversion => 'চালিয়ে যান';

  @override
  String get cancel => 'বাতিল';

  @override
  String get discardVideoTitle => 'ভিডিও বাদ দেবেন?';

  @override
  String get discardVideoContent =>
      'কনভার্ট করা ভিডিওটি মুছে ফেলা হবে এবং সংরক্ষণ করা হবে না।';

  @override
  String get keep => 'রাখুন';

  @override
  String get discard => 'বাদ দিন';

  @override
  String get save => 'সংরক্ষণ';

  @override
  String get saveVideoDialogTitle => 'ভিডিও সংরক্ষণ করুন';

  @override
  String get savedSuccess => 'সংরক্ষিত!';

  @override
  String get open => 'খুলুন';

  @override
  String get openGallery => 'গ্যালারি খুলুন';

  @override
  String get openVideo => 'ভিডিও খুলুন';

  @override
  String get autoSaveTitle => 'গ্যালারিতে ভিডিও স্বয়ংক্রিয়ভাবে সংরক্ষণ করুন';

  @override
  String get autoSaveSubtitle =>
      'কনভার্শনের পর ভিডিওগুলো স্বয়ংক্রিয়ভাবে সংরক্ষণ করা হয়।';

  @override
  String get videoCodecTitle => 'ভিডিও কোডেক';

  @override
  String get videoCodecSubtitle => 'সাধারণ মোডে কনভার্শনের জন্য ভিডিও কোডেক';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC নাকি AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 সবচেয়ে ভালো সামঞ্জস্যতা দেয় এবং সাধারণত দ্রুত কনভার্ট হয়।\n\nH.265/HEVC ছবির মান প্রায় একই রেখে ছোট ফাইল তৈরি করতে পারে, তবে কনভার্ট হতে বেশি সময় লাগে। পুরনো ডিভাইস বা অ্যাপে এটি না-ও চলতে পারে।\n\nAV1 ছোট ফাইলের জন্য তৈরি একটি আধুনিক কোডেক। পুরনো ডিভাইস ও অ্যাপগুলোতে এটি প্রায়ই চলে না।\n\nসব এনকোডার অ্যাপের ভেতরেই রয়েছে এবং ডিভাইসে ইনস্টল করা কোডেকের ওপর নির্ভরশীল নয়।';

  @override
  String get saveError =>
      'সংরক্ষণে ত্রুটি হয়েছে। পর্যাপ্ত স্টোরেজ না-ও থাকতে পারে।';

  @override
  String get saveErrorOutOfMemory =>
      'এই ফাইলটি সংরক্ষণ করার জন্য পর্যাপ্ত মেমরি নেই। ছোট ক্লিপ বা কম মান ব্যবহার করে চেষ্টা করুন।';

  @override
  String get conversionDone => 'সম্পন্ন!';

  @override
  String conversionProgress(String percent) {
    return 'কনভার্ট হচ্ছে: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'কনভার্শন ব্যর্থ হয়েছে: $error';
  }

  @override
  String get settingsTitle => 'সেটিংস';

  @override
  String get licensesTitle => 'লাইসেন্স';

  @override
  String get licensesSubtitle => 'এই অ্যাপের ওপেন-সোর্স লাইসেন্স';

  @override
  String get gplLicenseTitle => 'GPL-3.0 লাইসেন্স টেক্সট';

  @override
  String get sourceCodeTitle => 'সোর্স কোড (GitHub)';

  @override
  String get privacyPolicyTitle => 'গোপনীয়তা নীতি';

  @override
  String get adConsentTitle => 'গোপনীয়তা সেটিংস';

  @override
  String get imprintTitle => 'প্রকাশকের তথ্য';

  @override
  String get linkOpenError => 'লিংকটি খোলা যায়নি।';

  @override
  String get muteTooltip => 'মিউট সম্পর্কে ব্যাখ্যা';

  @override
  String get muteInfoContent =>
      'কনভার্ট করা ভিডিও থেকে অডিও সম্পূর্ণভাবে সরিয়ে ফেলে।\n\nযেমন ব্যাকগ্রাউন্ডের শব্দ বাদ দিতে বা ফাইলের আকার কমাতে এটি উপযোগী।';

  @override
  String estimatedSize(String size) {
    return 'আনুমানিক আকার: $size MB';
  }

  @override
  String get convertButton => 'কনভার্ট করুন';

  @override
  String get crfLabel => 'ভিডিওর মান (CRF)';

  @override
  String get crfInfoTitle => 'CRF — ভিডিওর মান';

  @override
  String get crfInfoContent =>
      '18 → মানের পার্থক্য প্রায় চোখে পড়ে না\n23 → স্ট্যান্ডার্ড (ভালো ভারসাম্য)\n28 → মানের স্পষ্ট হ্রাস\n51 → সর্বনিম্ন মান\n\nপ্রস্তাবিত: 18–28\n\nH.265: 28 ব্যবহার করলে H.264-এর 23-এর তুলনায় সামান্য কম মানে অনেক ছোট ফাইল তৈরি হয়।';

  @override
  String get crfInfoContentWideScale =>
      '25 → মানের পার্থক্য প্রায় চোখে পড়ে না\n30 → স্ট্যান্ডার্ড (ভালো ভারসাম্য)\n38 → মানের স্পষ্ট হ্রাস\n63 → সর্বনিম্ন মান\n\nপ্রস্তাবিত: 25–38\n\nVP9 এবং AV1 একটি 0–63 স্কেল ব্যবহার করে: একই সংখ্যা H.264/H.265-এর তুলনায় ভিন্ন মান নির্দেশ করে।';

  @override
  String get resolutionLabel => 'রেজোলিউশন';

  @override
  String get resolutionInfoTitle => 'প্রচলিত রেজোলিউশন';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 ×  720 — HD\n 854 ×  480 — 480p\n 640 ×  360 — 360p\n 426 ×  240 — 240p\n\nপরামর্শ: একটি ঘর খালি রাখুন = অন্যটি আনুপাতিকভাবে হিসাব করা হবে।';

  @override
  String get widthLabel => 'প্রস্থ';

  @override
  String get heightLabel => 'উচ্চতা';

  @override
  String get emptyEqualsOriginal => 'খালি = মূল';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'প্রতি সেকেন্ডে ফ্রেম';

  @override
  String get fpsInfoContent =>
      'মূল  → মূল ভিডিওর FPS বজায় রাখুন\n24    → সিনেমার স্ট্যান্ডার্ড\n25    → PAL/TV স্ট্যান্ডার্ড (ইউরোপ)\n30    → NTSC/TV, সোশ্যাল মিডিয়া\n60    → মসৃণ, গেমিং, খেলাধুলা';

  @override
  String get audioBitrateLabel => 'অডিও বিটরেট';

  @override
  String get silent => 'নীরব';

  @override
  String get audioBitrateInfoContent =>
      'নীরব    → কোনো অডিও নেই\n64 kbps  → কণ্ঠস্বর, পডকাস্ট\n96 kbps  → কণ্ঠস্বরের মান ভালো\n128 kbps → সঙ্গীতের জন্য প্রচলিত মান\n192 kbps → উচ্চমানের অডিও\n320 kbps → MP3-এর সর্বোচ্চ মান';

  @override
  String get audioCodecLabel => 'অডিও কোডেক';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → সবচেয়ে ভালো সামঞ্জস্যতা এবং সাধারণত দ্রুত এনকোডিং\nH.265 → প্রায় একই মানে ছোট ফাইল, ধীর এনকোডিং\nVP9 → WebM ও MKV-এর জন্য দক্ষ ওপেন কোডেক, ধীর সফটওয়্যার এনকোডিং\nAV1 → ছোট ফাইলের জন্য আধুনিক কোডেক, শুধুমাত্র সফটওয়্যার এনকোডিং\nXvid → AVI ও পুরনো প্লেয়ারের জন্য পুরনো MPEG-4 কোডেক\n\nনির্বাচিত ভিডিও ও অডিও কোডেক অনুযায়ী নিচের আউটপুট ফরম্যাটগুলো সক্রিয় হয়।';

  @override
  String get xvidLegacyLabel => 'Xvid (পুরনো)';

  @override
  String get av1SlowHint =>
      'AV1 শুধুমাত্র সফটওয়্যার এনকোডিং ব্যবহার করে এবং H.264/H.265-এর তুলনায় অনেক ধীর।';

  @override
  String get av1HighResHint =>
      '720p-এর বেশি হলে আগে রেজোলিউশন কমিয়ে নেওয়া ভালো।';

  @override
  String get audioCodecInfoContent =>
      'AAC → MP4-এর স্ট্যান্ডার্ড, সবচেয়ে ভালো সামঞ্জস্যতা\nMP3 → বহুল ব্যবহৃত পুরনো কোডেক\nOpus → আধুনিক ও দক্ষ, WebM এবং MKV-এর জন্য আদর্শ\nAC3 → Dolby Digital, শুধুমাত্র সারাউন্ড উৎসের জন্য (≥ 3 চ্যানেল) দেখানো হয়\nVorbis → WebM ও MKV-এর জন্য ওপেন কোডেক\n\nঅসামঞ্জস্যপূর্ণ আউটপুট ফরম্যাটগুলো স্বয়ংক্রিয়ভাবে নিষ্ক্রিয় হয়।';

  @override
  String get outputFormatLabel => 'আউটপুট ফরম্যাট';

  @override
  String get outputFormatInfoContent =>
      'MP4 → সর্বজনীন, সবচেয়ে ভালো সামঞ্জস্যতা\nMKV → উপলব্ধ সব কোডেকের জন্য নমনীয় কন্টেইনার\nMOV → Apple/QuickTime ওয়ার্কফ্লো\nAVI → Xvid-সহ পুরনো ফরম্যাট\nMPEG-TS → টিভি ও স্ট্রিমিং ট্রান্সপোর্ট স্ট্রিম\nWebM → VP9 এবং Opus বা Vorbis-সহ আধুনিক ওয়েব ফরম্যাট\n\nঅসামঞ্জস্যপূর্ণ ফরম্যাটগুলো আবছা দেখায়। কোনো একটি নির্বাচন করলে সেটির ডিফল্ট ভিডিও কোডেক এবং প্রয়োজনে একটি সামঞ্জস্যপূর্ণ অডিও কোডেক স্বয়ংক্রিয়ভাবে প্রয়োগ হয়।';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '$videoCodec + $audioCodec যেসব ফরম্যাটে সমর্থিত: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'আউটপুট ফরম্যাট $format-এ পরিবর্তন করা হয়েছে।';
  }

  @override
  String get orig => 'মূল';

  @override
  String get resolutionExplainTitle => 'রেজোলিউশনগুলোর অর্থ কী?';

  @override
  String get resolutionExplainContent =>
      '360p  (640×360)   → খুব ছোট ফাইল,\nযেমন WhatsApp-এর জন্য\n\n480p  (854×480)   → স্ট্যান্ডার্ড ডেফিনিশন (SD)\n\n720p  (1280×720)  → HD, মোবাইল ডিভাইসের জন্য ভালো\n\n1080p (1920×1080) → Full HD, YouTube ও টিভির\n                          জন্য স্ট্যান্ডার্ড\n\nউচ্চ/মাঝারি/নিম্ন একই রেজোলিউশনে মান নির্দেশ করে — বেশি মান = বড় ফাইল।';

  @override
  String get resolutionTooltip => 'রেজোলিউশন সম্পর্কে ব্যাখ্যা';

  @override
  String get trimArea => 'ট্রিম পরিসর';

  @override
  String trimStartLabel(String time) {
    return 'শুরু: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'শেষ: $time';
  }

  @override
  String get trimStartHere => 'এখান থেকে শুরু';

  @override
  String get trimEndHere => 'এখানে শেষ';

  @override
  String get trimNudgeEarlier => '0.1 সেকেন্ড আগে';

  @override
  String get trimNudgeLater => '0.1 সেকেন্ড পরে';

  @override
  String get adLoading => 'বিজ্ঞাপন লোড হচ্ছে…';

  @override
  String get convertedPrefix => 'কনভার্টেড_';

  @override
  String get removeAdsTitle => 'বিজ্ঞাপন সরান';

  @override
  String removeAdsSubtitle(String price) {
    return 'এককালীন কেনাকাটা – $price';
  }

  @override
  String get removeAdsActiveTitle => 'বিজ্ঞাপনমুক্ত ✓';

  @override
  String get removeAdsActiveSubtitle => 'আপনার সহায়তার জন্য ধন্যবাদ!';

  @override
  String get restorePurchasesTitle => 'কেনাকাটা পুনরুদ্ধার করুন';

  @override
  String get purchaseButton => 'কিনুন';

  @override
  String get purchaseError =>
      'কেনাকাটা ব্যর্থ হয়েছে। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get purchaseSuccess => 'ধন্যবাদ! বিজ্ঞাপন নিষ্ক্রিয় করা হয়েছে।';

  @override
  String get appName => 'ভিডিও কনভার্টার';

  @override
  String get audioOnly => 'শুধু অডিও';

  @override
  String get audioOnlyTooltip => 'শুধু অডিও সম্পর্কে ব্যাখ্যা';

  @override
  String get audioOnlyInfoContent =>
      'ভিডিও থেকে শুধুমাত্র অডিও ট্র্যাক আলাদা করে — কোনো ছবি থাকে না।\n\nসাধারণ মোড: 192 kbps-এ MP3।\nএক্সপার্ট মোড: অডিও সেটিংস থেকে কোডেক ও বিটরেট।\n\nভিডিও থেকে গান বা পডকাস্ট সংরক্ষণ করার জন্য উপযোগী।';

  @override
  String get aspectLocked => 'অ্যাসপেক্ট রেশিও লক করা আছে';

  @override
  String get aspectUnlocked => 'অ্যাসপেক্ট রেশিও আনলক করা আছে';

  @override
  String get cpuWarningTitle => 'বড় ফাইল';

  @override
  String get cpuWarningContent =>
      'এই ভিডিওটি 5 মিনিটের বেশি লম্বা। পুরনো ডিভাইসে কনভার্শনের সময় CPU-এর ব্যবহার বেশি হতে পারে — এটি স্বাভাবিক।\n\nআপনি ফোনটি পাশে রেখে দিতে পারেন; অ্যাপটি ব্যাকগ্রাউন্ডে চলতে থাকবে।';

  @override
  String get cpuWarningCheckbox => 'আর দেখাবেন না';

  @override
  String get storageWarningTitle => 'পর্যাপ্ত স্টোরেজ নেই';

  @override
  String storageWarningContent(String available, String required) {
    return 'আপনার ডিভাইসে মাত্র $available MB খালি আছে। কনভার্শনের জন্য আনুমানিক $required MB প্রয়োজন। অনুগ্রহ করে প্রথমে কিছু জায়গা খালি করুন।';
  }

  @override
  String get feedbackTitle => 'ফিডব্যাক ও সহায়তা';

  @override
  String get feedbackSubtitle => 'ত্রুটির বিবরণ, পরামর্শ বা ফিডব্যাক পাঠান';

  @override
  String get feedbackCategoryLabel => 'বিভাগ';

  @override
  String get feedbackCategoryBug => 'ত্রুটি জানান';

  @override
  String get feedbackCategoryFeature => 'ফিচারের অনুরোধ';

  @override
  String get feedbackCategoryFeedback => 'সাধারণ ফিডব্যাক';

  @override
  String get feedbackMessageHint => 'আপনার সমস্যাটি লিখুন…';

  @override
  String get feedbackSendButton => 'পাঠান';

  @override
  String get notificationPermissionTitle => 'ব্যাকগ্রাউন্ড কনভার্শন';

  @override
  String get notificationPermissionContent =>
      'অন্য অ্যাপ ব্যবহার করার সময়ও কনভার্শন চালু রাখতে নোটিফিকেশনের অনুমতি দিন। এটি ছাড়া অ্যাপটি খোলা রাখতে হবে।';

  @override
  String get notificationPermissionNotNow => 'এখন নয়';

  @override
  String get notificationPermissionAllow => 'অনুমতি দিন';

  @override
  String get notificationPermissionDenied =>
      'ব্যাকগ্রাউন্ডে কনভার্ট করতে সেটিংস থেকে নোটিফিকেশন চালু করুন।';

  @override
  String get notificationPermissionOpenSettings => 'সেটিংস';

  @override
  String get backButton => 'ফিরে যান';

  @override
  String get appSettingsTitle => 'অ্যাপ সেটিংস';

  @override
  String get appSettingsSubtitle => 'স্বয়ংক্রিয় সংরক্ষণ ও গোপনীয়তা সেটিংস';

  @override
  String get openSourceTitle => 'ওপেন সোর্স';

  @override
  String get openSourceSubtitle => 'লাইসেন্স ও সোর্স কোড';

  @override
  String get openSourceLicensesTitle => 'ওপেন সোর্স লাইসেন্স';

  @override
  String get legalSectionTitle => 'আইনি তথ্য';

  @override
  String get proSectionTitle => 'প্রো';

  @override
  String get encodingModeLabel => 'এনকোডিং মোড';

  @override
  String get encodingModeCrf => 'মান (CRF)';

  @override
  String get encodingModeBitrate => 'বিটরেট';

  @override
  String get audioTrackLabel => 'অডিও ট্র্যাক';

  @override
  String get audioTrackAll => 'সব অডিও ট্র্যাক';

  @override
  String get audioTrackDefault => 'ডিফল্ট ট্র্যাক';

  @override
  String get audioTrackInfoContent =>
      'কিছু ভিডিওতে একাধিক অডিও ট্র্যাক থাকে, যেমন বিভিন্ন ভাষায়। কোনটি রাখবেন তা বেছে নিন।\n\nসব অডিও ট্র্যাক রাখলে ফাইল বড় হয়। শুধু যেসব প্লেয়ার এটি সমর্থন করে, সেগুলোতেই ট্র্যাক বদলানো যায়।\n\nপ্রিভিউতে অন্য অডিও ট্র্যাক চলতে পারে।';

  @override
  String get audioChannelsLabel => 'অডিও চ্যানেল';

  @override
  String get audioChannelsInfoContent =>
      'মূল → মূল চ্যানেল লেআউট বজায় রাখুন\nস্টেরিও → 2.0 (প্রয়োজনে ডাউনমিক্স)\nমনো → 1 চ্যানেল (সবচেয়ে ছোট ফাইল)\n5.1 → 6-চ্যানেল সারাউন্ড (শুধুমাত্র সারাউন্ড উৎসের জন্য)\n\nডাউনমিক্সিং (যেমন 5.1 → স্টেরিও) সমর্থিত। আপমিক্সিং সমর্থিত নয়।';

  @override
  String get audioChannelOriginal => 'মূল';

  @override
  String get audioChannelStereo => 'স্টেরিও';

  @override
  String get audioChannelMono => 'মনো';

  @override
  String get targetBitrateLabel => 'লক্ষ্য বিটরেট';

  @override
  String get targetBitrateInfoTitle => 'লক্ষ্য বিটরেট';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → বেশি কম্প্রেশন, মেসেজিং অ্যাপের জন্য\n4–8 Mbps → 1080p-তে স্ট্যান্ডার্ড/ভালো মান\n12 Mbps → 1080p-তে উচ্চ মান / 4K-তে নিম্ন মান\n20 Mbps → 4K স্ট্রিমিং মান\n\nনিজস্ব বিটরেট: পেন্সিল আইকন ব্যবহার করুন (500–100000 kbps)\n\nCRF-এর বিপরীতে, দৃশ্য অনুযায়ী মান পরিবর্তিত হতে পারে। একই ফাইলের আকারে ভালো ফলের জন্য CRF ব্যবহার করুন।';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 এবং AV1 এই বিটরেটগুলোর প্রায় অর্ধেকেই একই মান অর্জন করে।';

  @override
  String get rateAppTitle => 'অ্যাপটি রেট করুন';

  @override
  String get proHintTitle => 'বিজ্ঞাপন ছাড়া ব্যবহার করুন';

  @override
  String get proHintBody =>
      'এককালীন কেনাকাটার মাধ্যমে আপনি অ্যাপ থেকে স্থায়ীভাবে বিজ্ঞাপন সরাতে পারবেন।';

  @override
  String get proHintLater => 'পরে';

  @override
  String get restoreError =>
      'কেনাকাটা পুনরুদ্ধার করা যায়নি। Play Store বর্তমানে উপলব্ধ নয় — অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get restoreNoPurchases => 'পূর্বের কোনো কেনাকাটা পাওয়া যায়নি।';

  @override
  String get hdrCodecSwitched =>
      'HDR ভিডিও শনাক্ত হয়েছে — রঙ অক্ষুণ্ণ রাখতে এই ভিডিওর জন্য H.265 ব্যবহার করা হচ্ছে।';

  @override
  String get themeTitle => 'থিম';

  @override
  String get themeSubtitle =>
      'সিস্টেমের থিম ব্যবহার করুন অথবা হালকা বা গাঢ় থিম বেছে নিন';

  @override
  String get themeSystem => 'সিস্টেম';

  @override
  String get themeLight => 'হালকা';

  @override
  String get themeDark => 'গাঢ়';

  @override
  String get targetBitrateEditTooltip => 'বিটরেট লিখুন';

  @override
  String targetBitrateRangeHint(String range) {
    return 'অনুমোদিত পরিসর: $range';
  }

  @override
  String get hwEncoderTitle => 'হার্ডওয়্যার এনকোডার (দ্রুত)';

  @override
  String get hwEncoderSubtitle =>
      'অনেক দ্রুত, তবে একই মানের জন্য প্রায় দ্বিগুণ বিটরেট প্রয়োজন। শুধুমাত্র বিটরেট মোডে উপলব্ধ।';

  @override
  String get hwEncoderHdrHint =>
      'HDR ভিডিও — HDR অক্ষুণ্ণ রাখতে এটি সফটওয়্যার এনকোডার দিয়ে কনভার্ট করা হবে।';

  @override
  String get hwEncoderFallback =>
      'হার্ডওয়্যার এনকোডার ব্যর্থ হয়েছে — পরিবর্তে সফটওয়্যার এনকোডার দিয়ে কনভার্ট করা হচ্ছে।';

  @override
  String hwEncoderContainerHint(String format) {
    return '$format হার্ডওয়্যার এনকোডারে সমর্থিত নয় — এই ফরম্যাটটি সফটওয়্যার এনকোডার দিয়ে কনভার্ট করা হবে।';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'হার্ডওয়্যার এনকোডার বন্ধ করা হয়েছে — এটি শুধুমাত্র বিটরেট মোড সমর্থন করে।';

  @override
  String get resolutionPresetLabel => 'প্রিসেট';

  @override
  String get resolutionOriginal => 'মূল';

  @override
  String get resolutionCustom => 'কাস্টম';

  @override
  String get aspectRatioLabel => 'অ্যাসপেক্ট রেশিও';

  @override
  String get aspectOriginal => 'মূল';

  @override
  String get aspectCustom => 'কাস্টম';

  @override
  String get fitModeLabel => 'ফিট';

  @override
  String get fitPad => 'কালো বার';

  @override
  String get fitCrop => 'ক্রপ';

  @override
  String get fitStretch => 'স্ট্রেচ';

  @override
  String get fitModeInfoContent =>
      'নির্বাচিত অ্যাসপেক্ট রেশিওটি মূল ভিডিওর অ্যাসপেক্ট রেশিওর সঙ্গে মেলে না।\n\nকালো বার → পুরো ছবি দৃশ্যমান থাকে, বাকি অংশ কালো বার দিয়ে পূর্ণ হয়\nক্রপ → ছবির মাঝের অংশ থাকে, চারপাশের অংশ কেটে বাদ দেওয়া হয়\nস্ট্রেচ → ফ্রেম পূর্ণ করতে ছবিটি টেনে বিকৃত করা হয়';

  @override
  String get deleteOriginal => 'মূল ভিডিও মুছুন';

  @override
  String get originalTrashed =>
      'মূল ভিডিও ট্র্যাশে সরানো হয়েছে — আপনি সেখান থেকে এটি পুনরুদ্ধার করতে পারবেন।';

  @override
  String get originalTrashFailed => 'মূল ভিডিওটি মুছে ফেলা যায়নি।';

  @override
  String get burnInSubtitlesLabel => 'সাবটাইটেল যোগ করুন';

  @override
  String get burnInSubtitlesInfoContent =>
      'স্থায়ী: সাবটাইটেল সরাসরি ভিডিওর ছবিতে যুক্ত হয়। এগুলো যেকোনো প্লেয়ারে দেখা যায় এবং পরে বন্ধ করা যায় না। যেসব ভিডিও HDR-এ থাকে, সেগুলোতে এগুলো খুব উজ্জ্বল দেখাতে পারে।\n\nচালু/বন্ধযোগ্য: সাবটাইটেল একটি আলাদা ট্র্যাক হিসেবে যুক্ত হয়, যা প্লেয়ারে চালু বা বন্ধ করা যায়। সব প্লেয়ার এগুলো দেখায় না এবং ভিডিও শেয়ার করলে অনেক সময় এগুলো হারিয়ে যায়। AVI এবং MPEG-TS-এর জন্য এটি উপলব্ধ নয়।\n\nSRT এবং ASS ফাইল সমর্থিত। স্থায়ী মোডে এবং MKV ফাইলে ASS-এর স্টাইল ও অবস্থান সম্পূর্ণ বজায় থাকে। অন্যান্য ফরম্যাটে স্টাইলের কেবল একটি অংশ থাকে এবং অবস্থান বজায় থাকে না।';

  @override
  String get subtitleModeBurnIn => 'স্থায়ী';

  @override
  String get subtitleModeTrack => 'চালু/বন্ধযোগ্য';

  @override
  String get subtitleTrackEmpty => 'ভিডিওর নির্বাচিত অংশে কোনো সাবটাইটেল নেই।';

  @override
  String get sharedVideoBusy =>
      'অনুগ্রহ করে প্রথমে চলমান কনভার্শনটি শেষ করুন, তারপর ভিডিওটি আবার শেয়ার করুন।';

  @override
  String get burnInSubtitlesSelect => 'SRT বা ASS ফাইল নির্বাচন করুন';

  @override
  String get burnInSubtitlesRemove => 'সাবটাইটেল ফাইল সরান';

  @override
  String get burnInSubtitlesUnsupported =>
      'অনুগ্রহ করে একটি .srt বা .ass ফাইল নির্বাচন করুন।';

  @override
  String get burnInSubtitlesInvalid =>
      'এই সাবটাইটেল ফাইলটি পড়া যায়নি অথবা এতে কোনো বৈধ সাবটাইটেল নেই।';

  @override
  String get burnInSubtitlesMissing =>
      'সাবটাইটেল ফাইলটি আর উপলব্ধ নয়। অনুগ্রহ করে আবার নির্বাচন করুন।';

  @override
  String get subtitleTextSizeLabel => 'টেক্সটের আকার';

  @override
  String get subtitleTextSizeSmall => 'ছোট';

  @override
  String get subtitleTextSizeMedium => 'মাঝারি';

  @override
  String get subtitleTextSizeLarge => 'বড়';

  @override
  String get subtitlePositionLabel => 'অবস্থান';

  @override
  String get subtitlePositionBottom => 'নিচে';

  @override
  String get subtitlePositionTop => 'উপরে';

  @override
  String get subtitleBackgroundTitle => 'ধূসর ব্যাকগ্রাউন্ড';

  @override
  String batchSummary(int count, String duration) {
    return '$countটি ভিডিও · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'ট্রিম এবং সাবটাইটেল শুধুমাত্র একটি ভিডিওর জন্য উপলব্ধ।';

  @override
  String batchUnreadable(int count) {
    return 'কিছু ভিডিও পড়া যায়নি এবং বাদ দেওয়া হয়েছে ($count)।';
  }

  @override
  String batchTruncated(int max) {
    return 'শুধুমাত্র প্রথম $maxটি ভিডিও যোগ করা হয়েছে।';
  }

  @override
  String get batchRemoveVideo => 'সরান';

  @override
  String get batchAudioFolderTitle => 'অডিও ফাইল সংরক্ষণ করুন';

  @override
  String get batchAudioFolderContent =>
      'অডিও ফাইলগুলোর জন্য একটি ফোল্ডার বেছে নিন। এই ব্যাচের সব ফাইল সেখানে সংরক্ষণ করা হবে।';

  @override
  String get batchChooseFolder => 'ফোল্ডার বেছে নিন';

  @override
  String batchProgressTitle(int current, int total) {
    return 'ভিডিও $current / $total';
  }

  @override
  String get batchSkipVideo => 'ভিডিও এড়িয়ে যান';

  @override
  String get batchCancelContent => 'ইতিমধ্যে সম্পন্ন ভিডিওগুলো সংরক্ষিত থাকবে।';

  @override
  String get batchStatusWaiting => 'অপেক্ষমাণ';

  @override
  String get batchStatusSaved => 'সংরক্ষিত';

  @override
  String get batchStatusFailed => 'ব্যর্থ';

  @override
  String get batchStatusSkipped => 'এড়ানো হয়েছে';

  @override
  String batchResult(int saved, int total) {
    return '$total-এর মধ্যে $savedটি সংরক্ষিত';
  }

  @override
  String get batchDeleteOriginals => 'মূল ভিডিওগুলো মুছুন';

  @override
  String get batchOriginalsTrashed =>
      'মূল ভিডিওগুলো ট্র্যাশে সরানো হয়েছে — আপনি সেখান থেকে সেগুলো পুনরুদ্ধার করতে পারবেন।';

  @override
  String get batchStatusNoAudio => 'অডিও নেই';

  @override
  String get noAudioTrack => 'এই ভিডিওতে কোনো অডিও ট্র্যাক নেই।';

  @override
  String get batchNoAudioTracks => 'এই ভিডিওগুলোর কোনোটিতে অডিও ট্র্যাক নেই।';

  @override
  String get welcomeTitle => 'ভিডিও কনভার্টারে স্বাগতম';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return '“$selectButton” ট্যাপ করুন, ভিডিওর মান বেছে নিন এবং তারপর “$convertButton” ট্যাপ করুন। সবকিছু আপনার ফোনেই হয়, আপনার ভিডিও কখনো আপলোড করা হয় না।';
  }

  @override
  String get welcomeDiscover => 'আরও জানুন';

  @override
  String get welcomeBatchTitle => 'একসাথে একাধিক ভিডিও';

  @override
  String get welcomeBatchDescription =>
      'ভিডিও বাছাইয়ের সময় একাধিক ভিডিও নির্বাচন করুন। একই সেটিংসে সেগুলো একে একে কনভার্ট হবে।';

  @override
  String get welcomeShareTitle => 'সরাসরি আপনার গ্যালারি থেকে';

  @override
  String get welcomeShareDescription =>
      'গ্যালারিতে ভিডিওর “শেয়ার” বোতামে ট্যাপ করুন, তারপর “ভিডিও কনভার্টার” বেছে নিন।';

  @override
  String get welcomeExpertTitle => 'এক্সপার্ট মোড';

  @override
  String get welcomeExpertDescription =>
      'কোডেক, ফরম্যাট, রেজোলিউশন এবং বিটরেট নিজেই বেছে নিন এবং সাবটাইটেল যোগ করুন।';

  @override
  String get welcomeOutro => 'ভিডিও কনভার্ট করা উপভোগ করুন!';

  @override
  String get welcomeStart => 'শুরু করুন';

  @override
  String get presetLabel => 'প্রিসেট';

  @override
  String get presetDefault => 'ডিফল্ট';

  @override
  String get presetModified => 'প্রিসেট (পরিবর্তিত)';

  @override
  String get presetNew => 'নতুন প্রিসেট';

  @override
  String get presetSave => 'প্রিসেট সংরক্ষণ করুন';

  @override
  String get presetName => 'নাম';

  @override
  String get presetSaveHint =>
      'সাবটাইটেল ফাইল এবং ট্রিম পরিসর সংরক্ষণ করা হয় না।';

  @override
  String get presetNameTaken => 'এই নামটি ইতিমধ্যেই ব্যবহৃত হচ্ছে।';

  @override
  String presetOverwriteContent(String name) {
    return '“$name” ইতিমধ্যেই রয়েছে। ওভাররাইট করবেন?';
  }

  @override
  String get presetOverwrite => 'ওভাররাইট';

  @override
  String get presetRename => 'প্রিসেটের নাম পরিবর্তন করুন';

  @override
  String get presetDelete => 'প্রিসেট মুছুন';

  @override
  String presetDeleteContent(String name) {
    return '“$name” প্রিসেটটি মুছবেন?';
  }

  @override
  String presetSaved(String name) {
    return '“$name” প্রিসেট সংরক্ষিত হয়েছে।';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'সাবটাইটেল ভিডিওর ছবিতে স্থায়ীভাবে যুক্ত হয়। এগুলো যেকোনো প্লেয়ারে দেখা যায় এবং পরে বন্ধ করা যায় না।\n\nSRT এবং ASS ফাইল সমর্থিত। টেক্সটের আকার, অবস্থান এবং চালু/বন্ধযোগ্য সাবটাইটেল এক্সপার্ট মোডে পাওয়া যাবে।';

  @override
  String get streamCopyLabel => 'মূল (কপি)';

  @override
  String get streamCopyInfoContent =>
      '“মূল (কপি)” অপশনটি ট্র্যাক যেমন আছে তেমনই রাখে, পুনরায় এনকোড করে না। এতে খুব কম সময় লাগে এবং মান অক্ষুণ্ণ থাকে, তবে ফাইলের আকারও কমে না। যে ফরম্যাটগুলো এই কোডেক সমর্থন করে না, সেগুলো নিষ্ক্রিয় থাকে।';

  @override
  String get streamCopyVideoUse =>
      'শুধুমাত্র অডিও কনভার্ট করে ছবি অপরিবর্তিত রাখতে চাইলে এটি উপযোগী।';

  @override
  String get streamCopyAudioUse =>
      'শুধুমাত্র ভিডিও কনভার্ট করে অডিও অপরিবর্তিত রাখতে চাইলে এটি ব্যবহারের পরামর্শ দেওয়া হয়।';

  @override
  String get streamCopyVideoHint =>
      'ভিডিওটি অপরিবর্তিতভাবে কপি করা হয়। মান, রেজোলিউশন এবং ফ্রেম রেট মূলের মতোই থাকে।';

  @override
  String streamCopyStartHint(String time) {
    return 'কপি করা ভিডিও কেবল কিফ্রেম থেকেই শুরু হতে পারে। ভিডিওটি $time-এ শুরু হবে।';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return 'ভিডিও কপি করার সময় $format সাবটাইটেল সমর্থন করে না। অন্য ফরম্যাট বেছে নিন অথবা সাবটাইটেল সরান।';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'যে ভিডিওগুলো কপি করা যাবে না এবং পুনরায় এনকোড করা হবে: $count';
  }
}
