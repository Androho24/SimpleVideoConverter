// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Nepali (`ne`).
class AppLocalizationsNe extends AppLocalizations {
  AppLocalizationsNe([String locale = 'ne']) : super(locale);

  @override
  String get qualityLabel => 'गुणस्तर';

  @override
  String get quality2160pHigh => '2160p उच्च';

  @override
  String get quality2160pMedium => '2160p मध्यम';

  @override
  String get quality2160pLow => '2160p कम';

  @override
  String get quality2160pVeryLow => '2160p धेरै कम';

  @override
  String get quality1440pHigh => '1440p उच्च';

  @override
  String get quality1440pMedium => '1440p मध्यम';

  @override
  String get quality1440pLow => '1440p कम';

  @override
  String get quality1440pVeryLow => '1440p धेरै कम';

  @override
  String get quality1080pHigh => '1080p उच्च';

  @override
  String get quality1080pMedium => '1080p मध्यम';

  @override
  String get quality1080pLow => '1080p कम';

  @override
  String get quality1080pVeryLow => '1080p धेरै कम';

  @override
  String get quality720pHigh => '720p उच्च';

  @override
  String get quality720pMedium => '720p मध्यम';

  @override
  String get quality720pLow => '720p कम';

  @override
  String get quality720pVeryLow => '720p धेरै कम';

  @override
  String get quality480pHigh => '480p उच्च';

  @override
  String get quality480pMedium => '480p मध्यम';

  @override
  String get quality480pLow => '480p कम';

  @override
  String get quality480pVeryLow => '480p धेरै कम';

  @override
  String get quality360pHigh => '360p उच्च';

  @override
  String get quality360pMedium => '360p मध्यम';

  @override
  String get quality360pLow => '360p कम';

  @override
  String get quality360pVeryLow => '360p धेरै कम';

  @override
  String get mute => 'म्युट';

  @override
  String get ok => 'ठीक छ';

  @override
  String get selectVideo => 'भिडियो छान्नुहोस्';

  @override
  String get videoLoading => 'भिडियो लोड हुँदैछ…';

  @override
  String get modeNormal => 'सामान्य';

  @override
  String get modeExpert => 'विशेषज्ञ';

  @override
  String get invalidVideoFile => 'कृपया मान्य भिडियो फाइल छान्नुहोस्।';

  @override
  String sharedVideoReadError(String button) {
    return 'सेयर गरिएको भिडियो पढ्न सकिएन। यसलाई एपमा “$button” बाट खोल्नुहोस्।';
  }

  @override
  String get fileLoadError =>
      'भिडियो पढ्न सकिएन। यसलाई उपकरणको आन्तरिक भण्डारणमा कपी गर्नुहोस् र फेरि प्रयास गर्नुहोस्।';

  @override
  String get errorDetails => 'विवरण';

  @override
  String get previewNotAvailable =>
      'पूर्वावलोकन उपलब्ध छैन। भिडियो भने रूपान्तरण गर्न सकिन्छ।';

  @override
  String get previewNotAvailableLabel =>
      'पूर्वावलोकन उपलब्ध छैन\n(यो उपकरणका लागि रिजोल्युसन धेरै उच्च छ)';

  @override
  String get noVideoLoaded => 'कृपया पहिले भिडियो लोड गर्नुहोस्।';

  @override
  String get cancelConversionTitle => 'रूपान्तरण रद्द गर्ने?';

  @override
  String get cancelConversionContent => 'अहिलेसम्म भएको रूपान्तरण खेर जानेछ।';

  @override
  String get continueConversion => 'जारी राख्नुहोस्';

  @override
  String get cancel => 'रद्द गर्नुहोस्';

  @override
  String get discardVideoTitle => 'भिडियो खारेज गर्ने?';

  @override
  String get discardVideoContent =>
      'रूपान्तरित भिडियो मेटिनेछ र सुरक्षित गरिने छैन।';

  @override
  String get keep => 'राख्नुहोस्';

  @override
  String get discard => 'खारेज गर्नुहोस्';

  @override
  String get save => 'सुरक्षित गर्नुहोस्';

  @override
  String get saveVideoDialogTitle => 'भिडियो सुरक्षित गर्नुहोस्';

  @override
  String get savedSuccess => 'सुरक्षित भयो!';

  @override
  String get open => 'खोल्नुहोस्';

  @override
  String get openGallery => 'ग्यालेरी खोल्नुहोस्';

  @override
  String get openVideo => 'भिडियो खोल्नुहोस्';

  @override
  String get autoSaveTitle => 'भिडियोहरू ग्यालेरीमा स्वतः सुरक्षित गर्नुहोस्';

  @override
  String get autoSaveSubtitle =>
      'रूपान्तरणपछि भिडियोहरू स्वतः सुरक्षित हुन्छन्।';

  @override
  String get videoCodecTitle => 'भिडियो कोडेक';

  @override
  String get videoCodecSubtitle =>
      'सामान्य मोडमा रूपान्तरणका लागि भिडियो कोडेक';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC वा AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 ले उत्कृष्ट अनुकूलता दिन्छ र सामान्यतया छिटो रूपान्तरण गर्छ।\n\nH.265/HEVC ले उस्तै दृश्य गुणस्तरमा साना फाइलहरू बनाउन सक्छ, तर रूपान्तरणमा बढी समय लाग्छ। पुराना उपकरण वा एपहरूले नतिजा चलाउन नसक्ने हुन सक्छन्।\n\nAV1 साना फाइलहरूका लागि बनाइएको आधुनिक कोडेक हो। पुराना उपकरण र एपहरूले प्रायः यसको नतिजा चलाउन सक्दैनन्।\n\nसबै इन्कोडरहरू एपमै समावेश छन् र उपकरणमा इन्स्टल गरिएका कोडेकहरूमा निर्भर हुँदैनन्।';

  @override
  String get saveError =>
      'सुरक्षित गर्दा त्रुटि भयो। पर्याप्त भण्डारण ठाउँ नभएको हुन सक्छ।';

  @override
  String get saveErrorOutOfMemory =>
      'यो फाइल सुरक्षित गर्न पर्याप्त मेमोरी छैन। छोटो क्लिप छानेर वा गुणस्तर घटाएर फेरि प्रयास गर्नुहोस्।';

  @override
  String get conversionDone => 'सम्पन्न भयो!';

  @override
  String conversionProgress(String percent) {
    return 'रूपान्तरण हुँदैछ: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'रूपान्तरण असफल भयो: $error';
  }

  @override
  String get settingsTitle => 'सेटिङहरू';

  @override
  String get licensesTitle => 'इजाजतपत्रहरू';

  @override
  String get licensesSubtitle => 'यस एपका ओपन सोर्स इजाजतपत्रहरू';

  @override
  String get gplLicenseTitle => 'GPL-3.0 इजाजतपत्र पाठ';

  @override
  String get sourceCodeTitle => 'स्रोत कोड (GitHub)';

  @override
  String get privacyPolicyTitle => 'गोपनीयता नीति';

  @override
  String get adConsentTitle => 'गोपनीयता सेटिङहरू';

  @override
  String get imprintTitle => 'प्रकाशक विवरण';

  @override
  String get linkOpenError => 'लिङ्क खोल्न सकिएन।';

  @override
  String get muteTooltip => 'म्युटको व्याख्या';

  @override
  String get muteInfoContent =>
      'रूपान्तरित भिडियोबाट अडियो पूर्ण रूपमा हटाउँछ।\n\nपृष्ठभूमिको आवाज हटाउन वा फाइलको आकार घटाउन यो उपयोगी हुन्छ।';

  @override
  String estimatedSize(String size) {
    return 'अनुमानित आकार: $size MB';
  }

  @override
  String get convertButton => 'रूपान्तरण गर्नुहोस्';

  @override
  String get crfLabel => 'भिडियो गुणस्तर (CRF)';

  @override
  String get crfInfoTitle => 'CRF — भिडियो गुणस्तर';

  @override
  String get crfInfoContent =>
      '18 → हेर्दा लगभग क्षतिरहित\n23 → मानक (राम्रो सन्तुलन)\n28 → देखिने गुणस्तर ह्रास\n51 → सबैभन्दा कम गुणस्तर\n\nसिफारिस गरिएको: 18–28\n\nH.265: 28 ले H.264 को 23 भन्दा थोरै कम गुणस्तरमा निकै साना फाइलहरू दिन्छ।';

  @override
  String get crfInfoContentWideScale =>
      '25 → हेर्दा लगभग क्षतिरहित\n30 → मानक (राम्रो सन्तुलन)\n38 → देखिने गुणस्तर ह्रास\n63 → सबैभन्दा कम गुणस्तर\n\nसिफारिस गरिएको: 25–38\n\nVP9 र AV1 ले 0–63 स्केल प्रयोग गर्छन्: एउटै मानले H.264/H.265 भन्दा फरक गुणस्तर जनाउँछ।';

  @override
  String get resolutionLabel => 'रिजोल्युसन';

  @override
  String get resolutionInfoTitle => 'प्रचलित रिजोल्युसनहरू';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 ×  720 — HD\n 854 ×  480 — 480p\n 640 ×  360 — 360p\n 426 ×  240 — 240p\n\nसुझाव: एउटा फिल्ड खाली छोड्नुहोस् = अर्को अनुपातअनुसार स्वतः गणना हुन्छ।';

  @override
  String get widthLabel => 'चौडाइ';

  @override
  String get heightLabel => 'उचाइ';

  @override
  String get emptyEqualsOriginal => 'खाली = मूल';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'फ्रेम प्रति सेकेन्ड';

  @override
  String get fpsInfoContent =>
      'मूल → स्रोत भिडियोको FPS कायम राख्नुहोस्\n24 → सिनेमा मानक\n25 → PAL/TV मानक (युरोप)\n30 → NTSC/TV, सामाजिक सञ्जाल\n60 → स्मुथ, गेमिङ, खेलकुद';

  @override
  String get audioBitrateLabel => 'अडियो बिटरेट';

  @override
  String get silent => 'मौन';

  @override
  String get audioBitrateInfoContent =>
      'मौन → अडियो छैन\n64 kbps → बोली, पोडकास्ट\n96 kbps → बोलीको राम्रो गुणस्तर\n128 kbps → सामान्य सङ्गीत\n192 kbps → उच्च अडियो गुणस्तर\n320 kbps → अधिकतम MP3 गुणस्तर';

  @override
  String get audioCodecLabel => 'अडियो कोडेक';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → उत्कृष्ट अनुकूलता र सामान्यतया छिटो इन्कोडिङ\nH.265 → उस्तै गुणस्तरमा साना फाइल, ढिलो इन्कोडिङ\nVP9 → WebM र MKV का लागि प्रभावकारी खुला कोडेक, ढिलो सफ्टवेयर इन्कोडिङ\nAV1 → साना फाइलका लागि आधुनिक कोडेक, सफ्टवेयर इन्कोडिङ मात्र\nXvid → AVI र पुराना प्लेयरहरूका लागि पुरानो MPEG-4 कोडेक\n\nछानिएका भिडियो र अडियो कोडेकअनुसार तलका आउटपुट फर्म्याटहरू सक्षम हुन्छन्।';

  @override
  String get xvidLegacyLabel => 'Xvid (पुरानो)';

  @override
  String get av1SlowHint =>
      'AV1 ले सफ्टवेयर इन्कोडिङ मात्र प्रयोग गर्छ र H.264/H.265 भन्दा निकै ढिलो हुन्छ।';

  @override
  String get av1HighResHint =>
      'रिजोल्युसन 720p भन्दा माथि छ भने पहिले त्यसलाई घटाउने विचार गर्नुहोस्।';

  @override
  String get audioCodecInfoContent =>
      'AAC → MP4 का लागि मानक, उत्कृष्ट अनुकूलता\nMP3 → व्यापक रूपमा प्रयोग हुने पुरानो कोडेक\nOpus → आधुनिक र प्रभावकारी, WebM र MKV का लागि उपयुक्त\nAC3 → Dolby Digital, सराउन्ड स्रोतहरू (≥ 3 च्यानल) का लागि मात्र देखाइन्छ\nVorbis → WebM र MKV का लागि खुला कोडेक\n\nअसङ्गत आउटपुट फर्म्याटहरू स्वतः निष्क्रिय हुन्छन्।';

  @override
  String get outputFormatLabel => 'आउटपुट फर्म्याट';

  @override
  String get outputFormatInfoContent =>
      'MP4 → सर्वव्यापी, उत्कृष्ट अनुकूलता\nMKV → उपलब्ध सबै कोडेकका लागि लचिलो कन्टेनर\nMOV → Apple/QuickTime कार्यका लागि\nAVI → Xvid प्रयोग गर्ने पुरानो फर्म्याट\nMPEG-TS → TV र स्ट्रिमिङ ट्रान्सपोर्ट स्ट्रिम\nWebM → Opus वा Vorbis सँग VP9 प्रयोग गर्ने आधुनिक वेब फर्म्याट\n\nअसङ्गत फर्म्याटहरू मधुरो देखिन्छन्। कुनै छान्दा त्यसको पूर्वनिर्धारित भिडियो कोडेक र आवश्यक परे मिल्दो अडियो कोडेक स्वतः लागू हुन्छ।';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return 'यी फर्म्याटमा $videoCodec + $audioCodec प्रयोग गर्न मिल्छ: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'आउटपुट फर्म्याट $format मा परिवर्तन गरियो।';
  }

  @override
  String get orig => 'मूल';

  @override
  String get resolutionExplainTitle => 'रिजोल्युसनको अर्थ के हो?';

  @override
  String get resolutionExplainContent =>
      '360p  (640×360)   → धेरै सानो फाइल,\nजस्तै WhatsApp का लागि\n\n480p  (854×480)   → Standard Definition (SD)\n\n720p  (1280×720)  → HD, मोबाइल उपकरणका लागि राम्रो\n\n1080p (1920×1080) → Full HD, मानक रिजोल्युसन\n                          (YouTube र TV का लागि)\n\nएउटै रिजोल्युसनमा गुणस्तरका तह ‘उच्च’, ‘मध्यम’ र ‘कम’ हुन् — गुणस्तर जति उच्च, फाइल उति ठूलो।';

  @override
  String get resolutionTooltip => 'रिजोल्युसनको व्याख्या';

  @override
  String get trimArea => 'ट्रिम दायरा';

  @override
  String trimStartLabel(String time) {
    return 'सुरु: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'अन्त्य: $time';
  }

  @override
  String get trimStartHere => 'यहाँबाट सुरु';

  @override
  String get trimEndHere => 'यहाँ अन्त्य';

  @override
  String get trimNudgeEarlier => '0.1 से. अगाडि';

  @override
  String get trimNudgeLater => '0.1 से. पछाडि';

  @override
  String get adLoading => 'विज्ञापन लोड हुँदैछ…';

  @override
  String get convertedPrefix => 'रूपान्तरित_';

  @override
  String get removeAdsTitle => 'विज्ञापन हटाउनुहोस्';

  @override
  String removeAdsSubtitle(String price) {
    return 'एकपटकको खरिद – $price';
  }

  @override
  String get removeAdsActiveTitle => 'विज्ञापनरहित ✓';

  @override
  String get removeAdsActiveSubtitle => 'तपाईंको सहयोगका लागि धन्यवाद!';

  @override
  String get restorePurchasesTitle => 'खरिद पुनर्स्थापना गर्नुहोस्';

  @override
  String get purchaseButton => 'किन्नुहोस्';

  @override
  String get purchaseError => 'खरिद असफल भयो। कृपया फेरि प्रयास गर्नुहोस्।';

  @override
  String get purchaseSuccess => 'धन्यवाद! विज्ञापनहरू बन्द गरिएका छन्।';

  @override
  String get appName => 'भिडियो कन्भर्टर';

  @override
  String get audioOnly => 'अडियो मात्र';

  @override
  String get audioOnlyTooltip => 'अडियो मात्रको व्याख्या';

  @override
  String get audioOnlyInfoContent =>
      'भिडियोबाट अडियो ट्र्याक मात्र निकाल्छ — तस्बिर हुँदैन।\n\nसामान्य मोड: 192 kbps मा MP3।\nविशेषज्ञ मोड: अडियो सेटिङमा छानिएका कोडेक र बिटरेट प्रयोग हुन्छन्।\n\nभिडियोबाट सङ्गीत वा पोडकास्ट सुरक्षित गर्न यो उपयोगी हुन्छ।';

  @override
  String get aspectLocked => 'चौडाइ र उचाइको अनुपात लक गरिएको छ';

  @override
  String get aspectUnlocked => 'चौडाइ र उचाइको अनुपात अनलक गरिएको छ';

  @override
  String get cpuWarningTitle => 'ठूलो फाइल';

  @override
  String get cpuWarningContent =>
      'यो भिडियो 5 मिनेटभन्दा लामो छ। पुराना उपकरणमा रूपान्तरण गर्दा CPU मा बढी भार पर्न सक्छ। यो सामान्य हो।\n\nतपाईं फोन एकछेउमा राख्न सक्नुहुन्छ। एप पृष्ठभूमिमा चलिरहन्छ।';

  @override
  String get cpuWarningCheckbox => 'फेरि नदेखाउनुहोस्';

  @override
  String get storageWarningTitle => 'पर्याप्त भण्डारण छैन';

  @override
  String storageWarningContent(String available, String required) {
    return 'तपाईंको उपकरणमा $available MB मात्र खाली छ। रूपान्तरणका लागि लगभग $required MB आवश्यक पर्छ। कृपया पहिले केही ठाउँ खाली गर्नुहोस्।';
  }

  @override
  String get feedbackTitle => 'प्रतिक्रिया र सहयोग';

  @override
  String get feedbackSubtitle => 'त्रुटि, सुझाव वा प्रतिक्रिया पठाउनुहोस्';

  @override
  String get feedbackCategoryLabel => 'वर्ग';

  @override
  String get feedbackCategoryBug => 'त्रुटि रिपोर्ट गर्नुहोस्';

  @override
  String get feedbackCategoryFeature => 'सुविधाको अनुरोध';

  @override
  String get feedbackCategoryFeedback => 'सामान्य प्रतिक्रिया';

  @override
  String get feedbackMessageHint => 'आफ्नो समस्या वर्णन गर्नुहोस्…';

  @override
  String get feedbackSendButton => 'पठाउनुहोस्';

  @override
  String get notificationPermissionTitle => 'पृष्ठभूमि रूपान्तरण';

  @override
  String get notificationPermissionContent =>
      'तपाईंले अन्य एप प्रयोग गर्दा पनि रूपान्तरण जारी रहन सकोस् भनेर सूचनाहरूलाई अनुमति दिनुहोस्। योबिना एप खुला नै राख्नुपर्छ।';

  @override
  String get notificationPermissionNotNow => 'अहिले होइन';

  @override
  String get notificationPermissionAllow => 'अनुमति दिनुहोस्';

  @override
  String get notificationPermissionDenied =>
      'पृष्ठभूमिमा रूपान्तरण गर्न सेटिङहरूमा सूचनाहरू अन गर्नुहोस्।';

  @override
  String get notificationPermissionOpenSettings => 'सेटिङहरू';

  @override
  String get backButton => 'फर्कनुहोस्';

  @override
  String get appSettingsTitle => 'एप सेटिङहरू';

  @override
  String get appSettingsSubtitle =>
      'स्वतः सुरक्षित गर्ने र गोपनीयतासम्बन्धी सेटिङहरू';

  @override
  String get openSourceTitle => 'ओपन सोर्स';

  @override
  String get openSourceSubtitle => 'इजाजतपत्र र स्रोत कोड';

  @override
  String get openSourceLicensesTitle => 'ओपन सोर्स इजाजतपत्रहरू';

  @override
  String get legalSectionTitle => 'कानुनी';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'इन्कोडिङ मोड';

  @override
  String get encodingModeCrf => 'गुणस्तर (CRF)';

  @override
  String get encodingModeBitrate => 'बिटरेट';

  @override
  String get audioTrackLabel => 'अडियो ट्र्याक';

  @override
  String get audioTrackAll => 'सबै अडियो ट्र्याक';

  @override
  String get audioTrackDefault => 'पूर्वनिर्धारित ट्र्याक';

  @override
  String get audioTrackInfoContent =>
      'केही भिडियोमा धेरै अडियो ट्र्याक हुन्छन्, जस्तै फरक-फरक भाषामा। कुन राख्ने छान्नुहोस्।\n\nसबै अडियो ट्र्याक राख्नुभयो भने फाइल ठूलो हुन्छ। यो सुविधा भएका प्लेयरमा मात्र ट्र्याक बदल्न सकिन्छ।\n\nपूर्वावलोकनमा अर्को अडियो ट्र्याक बज्न सक्छ।';

  @override
  String get audioChannelsLabel => 'अडियो च्यानलहरू';

  @override
  String get audioChannelsInfoContent =>
      'मूल → स्रोतको च्यानल लेआउट कायम राख्नुहोस्\nस्टेरियो → 2.0 (आवश्यक परे डाउनमिक्स)\nमोनो → 1 च्यानल (सबैभन्दा सानो फाइल)\n5.1 → 6-च्यानल सराउन्ड (सराउन्ड स्रोतका लागि मात्र)\n\nडाउनमिक्सिङ (जस्तै 5.1 → स्टेरियो) समर्थित छ। अपमिक्सिङ उपलब्ध छैन।';

  @override
  String get audioChannelOriginal => 'मूल';

  @override
  String get audioChannelStereo => 'स्टेरियो';

  @override
  String get audioChannelMono => 'मोनो';

  @override
  String get targetBitrateLabel => 'लक्ष्य बिटरेट';

  @override
  String get targetBitrateInfoTitle => 'लक्ष्य बिटरेट';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → उच्च कम्प्रेसन, मेसेजिङ एपहरू\n4–8 Mbps → 1080p मा सामान्य/राम्रो गुणस्तर\n12 Mbps → 1080p मा उच्च / 4K मा कम गुणस्तर\n20 Mbps → 4K स्ट्रिमिङ गुणस्तर\n\nआफ्नै मान: पेन्सिल आइकन प्रयोग गर्नुहोस् (500–100000 kbps)\n\nCRF जस्तो नभई दृश्यअनुसार गुणस्तर फरक पर्न सक्छ। उस्तै फाइल आकारमा राम्रो नतिजाका लागि CRF प्रयोग गर्नुहोस्।';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 र AV1 ले यी बिटरेटको करिब आधामै उस्तै गुणस्तर प्राप्त गर्छन्।';

  @override
  String get rateAppTitle => 'एपलाई रेटिङ दिनुहोस्';

  @override
  String get proHintTitle => 'विज्ञापनबिना प्रयोग गर्नुहोस्';

  @override
  String get proHintBody =>
      'एकपटकको खरिदबाट तपाईं एपबाट विज्ञापनहरू स्थायी रूपमा हटाउन सक्नुहुन्छ।';

  @override
  String get proHintLater => 'पछि';

  @override
  String get restoreError =>
      'खरिदहरू पुनर्स्थापना गर्न सकिएन। Play Store अहिले उपलब्ध छैन — कृपया फेरि प्रयास गर्नुहोस्।';

  @override
  String get restoreNoPurchases => 'कुनै अघिल्लो खरिद फेला परेन।';

  @override
  String get hdrCodecSwitched =>
      'HDR भिडियो पत्ता लाग्यो — रङहरू सुरक्षित राख्न यो भिडियोका लागि H.265 प्रयोग गरिँदैछ।';

  @override
  String get themeTitle => 'स्वरूप';

  @override
  String get themeSubtitle =>
      'प्रणालीको थिम अपनाउनुहोस् वा उज्यालो वा अँध्यारो थिम छान्नुहोस्';

  @override
  String get themeSystem => 'प्रणाली';

  @override
  String get themeLight => 'उज्यालो';

  @override
  String get themeDark => 'अँध्यारो';

  @override
  String get targetBitrateEditTooltip => 'बिटरेट प्रविष्ट गर्नुहोस्';

  @override
  String targetBitrateRangeHint(String range) {
    return 'अनुमति दिइएको दायरा: $range';
  }

  @override
  String get hwEncoderTitle => 'हार्डवेयर इन्कोडर (छिटो)';

  @override
  String get hwEncoderSubtitle =>
      'निकै छिटो, तर उस्तै गुणस्तरका लागि करिब दोब्बर बिटरेट चाहिन्छ। बिटरेट मोडमा मात्र।';

  @override
  String get hwEncoderHdrHint =>
      'HDR भिडियो — HDR सुरक्षित राख्न यसलाई सफ्टवेयर इन्कोडरबाट रूपान्तरण गरिनेछ।';

  @override
  String get hwEncoderFallback =>
      'हार्डवेयर इन्कोडर असफल भयो — यसको सट्टा सफ्टवेयर इन्कोडरबाट रूपान्तरण गरिँदैछ।';

  @override
  String hwEncoderContainerHint(String format) {
    return '$format हार्डवेयर इन्कोडरद्वारा समर्थित छैन — यो फर्म्याट सफ्टवेयर इन्कोडरबाट रूपान्तरण गरिनेछ।';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'हार्डवेयर इन्कोडर बन्द गरियो — यसले बिटरेट मोड मात्र समर्थन गर्छ।';

  @override
  String get resolutionPresetLabel => 'प्रिसेट';

  @override
  String get resolutionOriginal => 'मूल';

  @override
  String get resolutionCustom => 'आफ्नै';

  @override
  String get aspectRatioLabel => 'चौडाइ र उचाइको अनुपात';

  @override
  String get aspectOriginal => 'मूल';

  @override
  String get aspectCustom => 'आफ्नै';

  @override
  String get fitModeLabel => 'फ्रेम मिलान';

  @override
  String get fitPad => 'कालो बार';

  @override
  String get fitCrop => 'क्रप';

  @override
  String get fitStretch => 'तन्काउने';

  @override
  String get fitModeInfoContent =>
      'आउटपुटको चौडाइ र उचाइको अनुपात मूल भिडियोको भन्दा फरक छ।\n\nकालो बार → पूरा तस्बिर देखिन्छ, बाँकी भाग कालो बारले भरिन्छ\nक्रप → बीचको भाग मात्र राखिन्छ र किनाराहरू हटाइन्छन्\nतन्काउने → फ्रेम भर्न तस्बिर तन्काउँदा त्यसको अनुपात बदलिन्छ';

  @override
  String get deleteOriginal => 'मूल मेट्नुहोस्';

  @override
  String get originalTrashed =>
      'मूल फाइल ट्र्यासमा सारियो — तपाईं त्यहाँबाट पुनर्स्थापना गर्न सक्नुहुन्छ।';

  @override
  String get originalTrashFailed => 'मूल फाइल मेट्न सकिएन।';

  @override
  String get burnInSubtitlesLabel => 'उपशीर्षक थप्नुहोस्';

  @override
  String get burnInSubtitlesInfoContent =>
      'स्थायी: उपशीर्षकहरू भिडियोको तस्बिरमै राखिन्छन्। हरेक प्लेयरमा देखिन्छन् र पछि बन्द गर्न मिल्दैन। HDR मै रहने भिडियोहरूमा यी धेरै उज्याला देखिन सक्छन्।\n\nअन/अफ मिल्ने: उपशीर्षकहरू छुट्टै ट्र्याकका रूपमा थपिन्छन् जसलाई प्लेयरमा अन वा अफ गर्न सकिन्छ। केही प्लेयरले यी देखाउँदैनन् र भिडियो सेयर गर्दा प्रायः हराउँछन्। AVI र MPEG-TS का लागि उपलब्ध छैन।\n\nSRT र ASS फाइलहरू समर्थित छन्। स्थायी रूपमा राख्दा र MKV फाइलहरूमा ASS को शैली र स्थान पूर्ण रूपमा सुरक्षित रहन्छन्। अन्य फर्म्याटहरूमा शैलीको केही अंश मात्र रहन्छ र स्थान सुरक्षित हुँदैन।';

  @override
  String get subtitleModeBurnIn => 'स्थायी';

  @override
  String get subtitleModeTrack => 'अन/अफ मिल्ने';

  @override
  String get subtitleTrackEmpty => 'भिडियोको छानिएको भागमा कुनै उपशीर्षक छैन।';

  @override
  String get sharedVideoBusy =>
      'कृपया पहिले हालको रूपान्तरण पूरा गर्नुहोस्, त्यसपछि भिडियो फेरि सेयर गर्नुहोस्।';

  @override
  String get burnInSubtitlesSelect => 'SRT वा ASS फाइल छान्नुहोस्';

  @override
  String get burnInSubtitlesRemove => 'उपशीर्षक फाइल हटाउनुहोस्';

  @override
  String get burnInSubtitlesUnsupported =>
      'कृपया .srt वा .ass फाइल छान्नुहोस्।';

  @override
  String get burnInSubtitlesInvalid =>
      'यो उपशीर्षक फाइल पढ्न सकिएन वा यसमा मान्य उपशीर्षक छैन।';

  @override
  String get burnInSubtitlesMissing =>
      'उपशीर्षक फाइल अब उपलब्ध छैन। कृपया फेरि छान्नुहोस्।';

  @override
  String get subtitleTextSizeLabel => 'अक्षरको आकार';

  @override
  String get subtitleTextSizeSmall => 'सानो';

  @override
  String get subtitleTextSizeMedium => 'मध्यम';

  @override
  String get subtitleTextSizeLarge => 'ठूलो';

  @override
  String get subtitlePositionLabel => 'स्थान';

  @override
  String get subtitlePositionBottom => 'तल';

  @override
  String get subtitlePositionTop => 'माथि';

  @override
  String get subtitleBackgroundTitle => 'खरानी रङको पृष्ठभूमि';

  @override
  String batchSummary(int count, String duration) {
    return '$count भिडियो · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'ट्रिम र उपशीर्षक एउटै भिडियोका लागि मात्र उपलब्ध छन्।';

  @override
  String batchUnreadable(int count) {
    return 'केही भिडियोहरू पढ्न सकिएन र छोडिए ($count)।';
  }

  @override
  String batchTruncated(int max) {
    return 'सुरुका $max भिडियोहरू मात्र थपिए।';
  }

  @override
  String get batchRemoveVideo => 'हटाउनुहोस्';

  @override
  String get batchAudioFolderTitle => 'अडियो फाइलहरू सुरक्षित गर्नुहोस्';

  @override
  String get batchAudioFolderContent =>
      'अडियो फाइलहरूका लागि फोल्डर छान्नुहोस्। यस ब्याचका सबै फाइलहरू त्यहीँ सुरक्षित हुनेछन्।';

  @override
  String get batchChooseFolder => 'फोल्डर छान्नुहोस्';

  @override
  String batchProgressTitle(int current, int total) {
    return '$total मध्ये भिडियो $current';
  }

  @override
  String get batchSkipVideo => 'भिडियो छोड्नुहोस्';

  @override
  String get batchCancelContent =>
      'पहिले नै पूरा भइसकेका भिडियोहरू सुरक्षित नै रहनेछन्।';

  @override
  String get batchStatusWaiting => 'प्रतीक्षामा';

  @override
  String get batchStatusSaved => 'सुरक्षित';

  @override
  String get batchStatusFailed => 'असफल';

  @override
  String get batchStatusSkipped => 'छोडिएको';

  @override
  String batchResult(int saved, int total) {
    return '$total मध्ये $saved सुरक्षित';
  }

  @override
  String get batchDeleteOriginals => 'मूल फाइलहरू मेट्नुहोस्';

  @override
  String get batchOriginalsTrashed =>
      'मूल फाइलहरू ट्र्यासमा सारिए — तपाईं त्यहाँबाट पुनर्स्थापना गर्न सक्नुहुन्छ।';

  @override
  String get batchStatusNoAudio => 'अडियो छैन';

  @override
  String get noAudioTrack => 'यस भिडियोमा अडियो ट्र्याक छैन।';

  @override
  String get batchNoAudioTracks =>
      'यीमध्ये कुनै पनि भिडियोमा अडियो ट्र्याक छैन।';

  @override
  String get welcomeTitle => 'भिडियो कन्भर्टरमा स्वागत छ';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return '“$selectButton” मा ट्याप गरेर गुणस्तर छान्नुहोस्, अनि “$convertButton” मा ट्याप गर्नुहोस्। सबै काम सीधै तपाईंको फोनमै हुन्छ। तपाईंका भिडियोहरू कहिल्यै अपलोड हुँदैनन्।';
  }

  @override
  String get welcomeDiscover => 'थप जान्नुहोस्';

  @override
  String get welcomeBatchTitle => 'एकैपटक धेरै भिडियोहरू';

  @override
  String get welcomeBatchDescription =>
      'फाइल छान्ने स्क्रिनमा एकभन्दा बढी भिडियो छान्नुहोस्। ती सबै उही सेटिङहरू प्रयोग गरी पालैपालो रूपान्तरण हुन्छन्।';

  @override
  String get welcomeShareTitle => 'सीधै ग्यालेरीबाट';

  @override
  String get welcomeShareDescription =>
      'आफ्नो ग्यालेरीमा भिडियोको “सेयर” बटनमा ट्याप गर्नुहोस् र “भिडियो कन्भर्टर” छान्नुहोस्।';

  @override
  String get welcomeExpertTitle => 'विशेषज्ञ मोड';

  @override
  String get welcomeExpertDescription =>
      'कोडेक, फर्म्याट, रिजोल्युसन र बिटरेट आफैँ छान्नुहोस् र उपशीर्षक थप्नुहोस्।';

  @override
  String get welcomeOutro => 'रूपान्तरणको आनन्द लिनुहोस्!';

  @override
  String get welcomeStart => 'सुरु गरौँ';

  @override
  String get presetLabel => 'प्रिसेट';

  @override
  String get presetDefault => 'पूर्वनिर्धारित';

  @override
  String get presetModified => 'प्रिसेट (परिवर्तित)';

  @override
  String get presetNew => 'नयाँ प्रिसेट';

  @override
  String get presetSave => 'प्रिसेट सुरक्षित गर्नुहोस्';

  @override
  String get presetName => 'नाम';

  @override
  String get presetSaveHint => 'उपशीर्षक फाइल र ट्रिम दायरा सुरक्षित हुँदैनन्।';

  @override
  String get presetNameTaken => 'यो नाम पहिले नै प्रयोगमा छ।';

  @override
  String presetOverwriteContent(String name) {
    return '“$name” पहिले नै छ। यसलाई प्रतिस्थापन गर्ने?';
  }

  @override
  String get presetOverwrite => 'प्रतिस्थापन गर्नुहोस्';

  @override
  String get presetRename => 'प्रिसेटको नाम बदल्नुहोस्';

  @override
  String get presetDelete => 'प्रिसेट मेट्नुहोस्';

  @override
  String presetDeleteContent(String name) {
    return '“$name” प्रिसेट मेट्ने?';
  }

  @override
  String presetSaved(String name) {
    return '“$name” प्रिसेट सुरक्षित भयो।';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'उपशीर्षकहरू भिडियोको तस्बिरमै स्थायी रूपमा राखिन्छन्। हरेक प्लेयरमा देखिन्छन् र पछि बन्द गर्न मिल्दैन।\n\nSRT र ASS फाइलहरू समर्थित छन्। अक्षरको आकार, स्थान र अन/अफ मिल्ने उपशीर्षकहरू विशेषज्ञ मोडमा उपलब्ध छन्।';

  @override
  String get streamCopyLabel => 'मूल (कपी)';

  @override
  String get streamCopyInfoContent =>
      'मूल (कपी) ले ट्र्याकलाई पुनः इन्कोड नगरी जस्ताको तस्तै राख्छ। यो धेरै छिटो हुन्छ र गुणस्तर घट्दैन, तर फाइलको आकार पनि सानो हुँदैन। कोडेक समर्थन नगर्ने फर्म्याटहरू निष्क्रिय हुन्छन्।';

  @override
  String get streamCopyVideoUse =>
      'तस्बिर यथावत् राखी आवाज मात्र रूपान्तरण गर्न चाहनुहुन्छ भने उपयोगी।';

  @override
  String get streamCopyAudioUse =>
      'आवाज यथावत् राखी भिडियो मात्र रूपान्तरण गर्न चाहनुहुन्छ भने सिफारिस गरिएको।';

  @override
  String get streamCopyVideoHint =>
      'भिडियो कुनै परिवर्तन नगरी कपी गरिन्छ। मूल भिडियोमा भएकै गुणस्तर, रिजोल्युसन र फ्रेम दर कायम रहन्छन्।';

  @override
  String streamCopyStartHint(String time) {
    return 'कपी गरिएको भिडियो कीफ्रेमबाट मात्र सुरु हुन सक्छ। यो $time बाट सुरु हुनेछ।';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return 'भिडियो कपी गर्दा $format ले उपशीर्षक राख्न सक्दैन। अर्को फर्म्याट छान्नुहोस् वा उपशीर्षक हटाउनुहोस्।';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'कपी गर्न नसकिने र पुनः इन्कोड गरिने भिडियोहरू: $count';
  }
}
