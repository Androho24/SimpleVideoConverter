// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get qualityLabel => 'गुणवत्ता';

  @override
  String get quality2160pHigh => '2160p उच्च';

  @override
  String get quality2160pMedium => '2160p मध्यम';

  @override
  String get quality2160pLow => '2160p निम्न';

  @override
  String get quality2160pVeryLow => '2160p बहुत कम';

  @override
  String get quality1440pHigh => '1440p उच्च';

  @override
  String get quality1440pMedium => '1440p मध्यम';

  @override
  String get quality1440pLow => '1440p निम्न';

  @override
  String get quality1440pVeryLow => '1440p बहुत कम';

  @override
  String get quality1080pHigh => '1080p उच्च';

  @override
  String get quality1080pMedium => '1080p मध्यम';

  @override
  String get quality1080pLow => '1080p निम्न';

  @override
  String get quality1080pVeryLow => '1080p बहुत कम';

  @override
  String get quality720pHigh => '720p उच्च';

  @override
  String get quality720pMedium => '720p मध्यम';

  @override
  String get quality720pLow => '720p निम्न';

  @override
  String get quality720pVeryLow => '720p बहुत कम';

  @override
  String get quality480pHigh => '480p उच्च';

  @override
  String get quality480pMedium => '480p मध्यम';

  @override
  String get quality480pLow => '480p निम्न';

  @override
  String get quality480pVeryLow => '480p बहुत कम';

  @override
  String get quality360pHigh => '360p उच्च';

  @override
  String get quality360pMedium => '360p मध्यम';

  @override
  String get quality360pLow => '360p निम्न';

  @override
  String get quality360pVeryLow => '360p बहुत कम';

  @override
  String get mute => 'म्यूट';

  @override
  String get ok => 'OK';

  @override
  String get selectVideo => 'वीडियो चुनें';

  @override
  String get videoLoading => 'वीडियो लोड हो रहा है…';

  @override
  String get modeNormal => 'सामान्य';

  @override
  String get modeExpert => 'विशेषज्ञ';

  @override
  String get invalidVideoFile => 'कृपया एक मान्य वीडियो फ़ाइल चुनें।';

  @override
  String sharedVideoReadError(String button) {
    return 'शेयर किया गया वीडियो पढ़ा नहीं जा सका। इसे ऐप में “$button” से खोलें।';
  }

  @override
  String get fileLoadError =>
      'वीडियो पढ़ा नहीं जा सका। इसे डिवाइस के इंटरनल स्टोरेज में कॉपी करें और फिर से कोशिश करें।';

  @override
  String get errorDetails => 'विवरण';

  @override
  String get previewNotAvailable =>
      'पूर्वावलोकन उपलब्ध नहीं है। वीडियो को फिर भी परिवर्तित किया जा सकता है।';

  @override
  String get previewNotAvailableLabel =>
      'पूर्वावलोकन उपलब्ध नहीं है\n(इस डिवाइस के लिए रिज़ॉल्यूशन बहुत अधिक है)';

  @override
  String get noVideoLoaded => 'कृपया पहले एक वीडियो लोड करें।';

  @override
  String get cancelConversionTitle => 'कन्वर्ज़न रद्द करें?';

  @override
  String get cancelConversionContent => 'अब तक हुई सारी प्रगति चली जाएगी।';

  @override
  String get continueConversion => 'जारी रखें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get discardVideoTitle => 'वीडियो हटाएं?';

  @override
  String get discardVideoContent =>
      'परिवर्तित वीडियो हटा दिया जाएगा और सहेजा नहीं जाएगा।';

  @override
  String get keep => 'रखें';

  @override
  String get discard => 'हटाएँ';

  @override
  String get save => 'सहेजें';

  @override
  String get saveVideoDialogTitle => 'वीडियो सहेजें';

  @override
  String get savedSuccess => 'सहेज लिया गया!';

  @override
  String get open => 'खोलें';

  @override
  String get openGallery => 'गैलरी खोलें';

  @override
  String get openVideo => 'वीडियो खोलें';

  @override
  String get autoSaveTitle => 'वीडियो स्वचालित रूप से गैलरी में सहेजे जाएँ';

  @override
  String get autoSaveSubtitle =>
      'कन्वर्ज़न के बाद वीडियो स्वचालित रूप से सहेजे जाते हैं।';

  @override
  String get videoCodecTitle => 'वीडियो कोडेक';

  @override
  String get videoCodecSubtitle =>
      'सामान्य मोड में कन्वर्ज़न के लिए वीडियो कोडेक';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC या AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 सबसे अच्छी संगतता देता है और आम तौर पर तेज़ी से कन्वर्ट होता है।\n\nH.265/HEVC समान चित्र गुणवत्ता पर छोटी फ़ाइलें बना सकता है, लेकिन कन्वर्ज़न में अधिक समय लगता है। पुराने डिवाइस या ऐप परिणाम को चलाने में सक्षम नहीं हो सकते।\n\nAV1 छोटी फ़ाइलों के लिए बनाया गया एक आधुनिक कोडेक है। पुराने डिवाइस और ऐप अक्सर परिणाम को नहीं चला पाते।\n\nसभी एनकोडर ऐप में शामिल हैं और डिवाइस पर इंस्टॉल किए गए कोडेक पर निर्भर नहीं हैं।';

  @override
  String get saveError =>
      'सहेजने में त्रुटि। संभवतः पर्याप्त भंडारण स्थान नहीं है।';

  @override
  String get saveErrorOutOfMemory =>
      'इस फ़ाइल को सहेजने के लिए पर्याप्त मेमोरी नहीं है। छोटी क्लिप या कम गुणवत्ता आज़माएँ।';

  @override
  String get conversionDone => 'हो गया!';

  @override
  String conversionProgress(String percent) {
    return 'कन्वर्ज़न: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'कन्वर्ज़न विफल हो गया: $error';
  }

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get licensesTitle => 'लाइसेंस';

  @override
  String get licensesSubtitle => 'इस ऐप के लिए ओपन-सोर्स लाइसेंस';

  @override
  String get gplLicenseTitle => 'GPL-3.0 लाइसेंस टेक्स्ट';

  @override
  String get sourceCodeTitle => 'सोर्स कोड (GitHub)';

  @override
  String get privacyPolicyTitle => 'गोपनीयता नीति';

  @override
  String get adConsentTitle => 'गोपनीयता सेटिंग्स';

  @override
  String get imprintTitle => 'कानूनी सूचना';

  @override
  String get linkOpenError => 'लिंक खोलने में असमर्थ।';

  @override
  String get muteTooltip => 'म्यूट समझाया गया';

  @override
  String get muteInfoContent =>
      'परिवर्तित वीडियो से सभी ऑडियो हटाता है।\n\nउपयोगी, उदाहरण के लिए, पृष्ठभूमि शोर को हटाने या फ़ाइल के आकार को कम करने के लिए।';

  @override
  String estimatedSize(String size) {
    return 'अनुमानित आकार: $size एमबी';
  }

  @override
  String get convertButton => 'कन्वर्ट करें';

  @override
  String get crfLabel => 'वीडियो गुणवत्ता (CRF)';

  @override
  String get crfInfoTitle => 'CRF — वीडियो गुणवत्ता';

  @override
  String get crfInfoContent =>
      '18 → दिखने में गुणवत्ता लगभग बरकरार\n23 → मानक (अच्छा संतुलन)\n28 → गुणवत्ता में स्पष्ट कमी\n51 → सबसे कम गुणवत्ता\n\nअनुशंसा: 18–28\n\nH.265: 28 पर फ़ाइलें काफ़ी छोटी होती हैं, लेकिन गुणवत्ता 23 वाले H.264 से थोड़ी कम होती है।';

  @override
  String get crfInfoContentWideScale =>
      '25 → दिखने में गुणवत्ता लगभग बरकरार\n30 → मानक (अच्छा संतुलन)\n38 → गुणवत्ता में स्पष्ट कमी\n63 → सबसे कम गुणवत्ता\n\nअनुशंसा: 25–38\n\nVP9 और AV1 0–63 पैमाने का उपयोग करते हैं: वही संख्या H.264/H.265 की तुलना में अलग गुणवत्ता दर्शाती है।';

  @override
  String get resolutionLabel => 'रिज़ॉल्यूशन';

  @override
  String get resolutionInfoTitle => 'सामान्य रिज़ॉल्यूशन';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 × 720 — HD\n 854 × 480 — 480p\n 640 × 360 — 360p\n 426 × 240 — 240p\n\nसुझाव: एक फ़ील्ड खाली छोड़ें = दूसरे का मान आनुपातिक रूप से निकाला जाएगा।';

  @override
  String get widthLabel => 'चौड़ाई';

  @override
  String get heightLabel => 'ऊंचाई';

  @override
  String get emptyEqualsOriginal => 'खाली = मूल';

  @override
  String get fpsLabel => 'एफपीएस';

  @override
  String get fpsInfoTitle => 'प्रति सेकंड फ्रेम';

  @override
  String get fpsInfoContent =>
      'मूल → स्रोत वीडियो का FPS बनाए रखें\n24 → सिनेमा मानक\n25 → PAL/टीवी मानक (यूरोप)\n30 → NTSC/टीवी, सोशल मीडिया\n60 → स्मूथ, गेमिंग, स्पोर्ट';

  @override
  String get audioBitrateLabel => 'ऑडियो बिटरेट';

  @override
  String get silent => 'म्यूट';

  @override
  String get audioBitrateInfoContent =>
      'म्यूट → कोई ऑडियो नहीं\n64 kbps → भाषण, पॉडकास्ट\n96 kbps → आवाज़ की अच्छी गुणवत्ता\n128 kbps → मानक संगीत\n192 kbps → उच्च ऑडियो गुणवत्ता\n320 kbps → अधिकतम MP3 गुणवत्ता';

  @override
  String get audioCodecLabel => 'ऑडियो कोडेक';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → सर्वोत्तम संगतता और आम तौर पर तेज़ एन्कोडिंग\nH.265 → समान गुणवत्ता पर छोटी फ़ाइलें, धीमी एन्कोडिंग\nVP9 → WebM और MKV के लिए कुशल ओपन कोडेक, सॉफ़्टवेयर एन्कोडिंग धीमी\nAV1 → छोटी फ़ाइलों के लिए आधुनिक कोडेक, केवल सॉफ़्टवेयर एन्कोडिंग\nXvid → AVI और पुराने प्लेयर के लिए पुराना MPEG-4 कोडेक\n\nउपलब्ध आउटपुट प्रारूप चुने गए वीडियो और ऑडियो कोडेक पर निर्भर करते हैं।';

  @override
  String get xvidLegacyLabel => 'Xvid (पुराना)';

  @override
  String get av1SlowHint =>
      'AV1 केवल सॉफ़्टवेयर में एन्कोड होता है और H.264/H.265 से काफ़ी धीमा है।';

  @override
  String get av1HighResHint => '720p से ऊपर पहले रिज़ॉल्यूशन घटाना बेहतर है।';

  @override
  String get audioCodecInfoContent =>
      'AAC → MP4 के लिए मानक, सर्वोत्तम संगतता\nMP3 → व्यापक रूप से उपयोग किया जाने वाला पुराना कोडेक\nOpus → आधुनिक और कुशल, WebM और MKV के लिए आदर्श\nAC3 → Dolby Digital, केवल सराउंड स्रोतों के लिए (≥ 3 चैनल)\nVorbis → WebM और MKV के लिए ओपन कोडेक\n\nअसंगत आउटपुट प्रारूप अपने आप निष्क्रिय हो जाते हैं।';

  @override
  String get outputFormatLabel => 'आउटपुट प्रारूप';

  @override
  String get outputFormatInfoContent =>
      'MP4 → सार्वभौमिक, सर्वोत्तम संगतता\nMKV → सभी उपलब्ध कोडेक के लिए लचीला कंटेनर\nMOV → Apple/QuickTime वर्कफ़्लो\nAVI → Xvid वाला पुराना प्रारूप\nMPEG-TS → टीवी और स्ट्रीमिंग ट्रांसपोर्ट स्ट्रीम\nWebM → VP9 और Opus या Vorbis वाला आधुनिक वेब प्रारूप\n\nअसंगत प्रारूप हल्के दिखाई देते हैं। किसी को चुनने पर उसका डिफ़ॉल्ट वीडियो कोडेक और, यदि ज़रूरी हो, एक संगत ऑडियो कोडेक स्वचालित रूप से सेट हो जाता है।';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '$videoCodec + $audioCodec इनके द्वारा समर्थित है: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'आउटपुट प्रारूप $format में बदल दिया गया।';
  }

  @override
  String get orig => 'मूल';

  @override
  String get resolutionExplainTitle => 'रिज़ॉल्यूशन का क्या मतलब है?';

  @override
  String get resolutionExplainContent =>
      '360p (640×360) → बहुत छोटी फ़ाइल,\nजैसे WhatsApp पर भेजने के लिए\n\n480p (854×480) → स्टैंडर्ड डेफ़िनिशन (SD)\n\n720p (1280×720) → HD, मोबाइल डिवाइस के लिए अच्छा\n\n1080p (1920×1080) → Full HD,\nYouTube और टीवी के लिए मानक\n\nउच्च/मध्यम/निम्न समान रिज़ॉल्यूशन पर गुणवत्ता का वर्णन करते हैं — उच्च = बड़ी फ़ाइल।';

  @override
  String get resolutionTooltip => 'रिज़ॉल्यूशन समझाया गया';

  @override
  String get trimArea => 'ट्रिम क्षेत्र';

  @override
  String trimStartLabel(String time) {
    return 'शुरुआत: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'अंत: $time';
  }

  @override
  String get trimStartHere => 'शुरुआत यहाँ';

  @override
  String get trimEndHere => 'अंत यहाँ';

  @override
  String get trimNudgeEarlier => '0.1 से. पहले';

  @override
  String get trimNudgeLater => '0.1 से. बाद';

  @override
  String get adLoading => 'विज्ञापन लोड हो रहा है…';

  @override
  String get convertedPrefix => 'परिवर्तित_';

  @override
  String get removeAdsTitle => 'विज्ञापन हटाएँ';

  @override
  String removeAdsSubtitle(String price) {
    return 'एक बार की खरीदारी – $price';
  }

  @override
  String get removeAdsActiveTitle => 'विज्ञापन-मुक्त ✓';

  @override
  String get removeAdsActiveSubtitle => 'आपके समर्थन के लिए धन्यवाद!';

  @override
  String get restorePurchasesTitle => 'खरीदारी पुनर्स्थापित करें';

  @override
  String get purchaseButton => 'खरीदें';

  @override
  String get purchaseError => 'खरीद विफल हो गई। कृपया फिर से प्रयास करें।';

  @override
  String get purchaseSuccess => 'धन्यवाद! विज्ञापन अक्षम कर दिए गए हैं।';

  @override
  String get appName => 'वीडियो कनवर्टर';

  @override
  String get audioOnly => 'केवल ऑडियो';

  @override
  String get audioOnlyTooltip => 'केवल ऑडियो की जानकारी';

  @override
  String get audioOnlyInfoContent =>
      'वीडियो से केवल ऑडियो ट्रैक निकालता है – कोई वीडियो नहीं।\n\nसामान्य मोड: 192 kbps पर MP3।\nविशेषज्ञ मोड: ऑडियो सेटिंग्स से कोडेक और बिटरेट।\n\nउदाहरण के लिए, वीडियो से संगीत या पॉडकास्ट सहेजने के लिए उपयोगी है।';

  @override
  String get aspectLocked => 'आस्पेक्ट रेशियो लॉक्ड';

  @override
  String get aspectUnlocked => 'आस्पेक्ट रेशियो अनलॉक्ड';

  @override
  String get cpuWarningTitle => 'बड़ी फ़ाइल';

  @override
  String get cpuWarningContent =>
      'यह वीडियो 5 मिनट से लंबा है। पुराने डिवाइसों पर, कन्वर्ज़न के कारण उच्च सीपीयू उपयोग हो सकता है – यह सामान्य है।\n\nआप बस अपने फ़ोन को एक तरफ रख सकते हैं; ऐप बैकग्राउंड में चलता रहेगा।';

  @override
  String get cpuWarningCheckbox => 'फिर न दिखाएँ';

  @override
  String get storageWarningTitle => 'पर्याप्त स्टोरेज स्थान नहीं है';

  @override
  String storageWarningContent(String available, String required) {
    return 'आपके डिवाइस में केवल $available एमबी जगह खाली है। कन्वर्ज़न के लिए लगभग $required एमबी की आवश्यकता है। कृपया पहले कुछ स्टोरेज खाली करें।';
  }

  @override
  String get feedbackTitle => 'प्रतिक्रिया और सहायता';

  @override
  String get feedbackSubtitle =>
      'बग्स की रिपोर्ट करें, सुधार का सुझाव दें या प्रतिक्रिया भेजें';

  @override
  String get feedbackCategoryLabel => 'श्रेणी';

  @override
  String get feedbackCategoryBug => 'बग रिपोर्ट करें';

  @override
  String get feedbackCategoryFeature => 'सुधार के लिए सुझाव';

  @override
  String get feedbackCategoryFeedback => 'सामान्य प्रतिक्रिया';

  @override
  String get feedbackMessageHint => 'अपनी समस्या का वर्णन करें…';

  @override
  String get feedbackSendButton => 'भेजें';

  @override
  String get notificationPermissionTitle => 'पृष्ठभूमि कन्वर्ज़न';

  @override
  String get notificationPermissionContent =>
      'सूचनाओं की अनुमति दें ताकि आप अन्य ऐप्स का उपयोग करते समय कन्वर्ज़न जारी रख सकें। इस अनुमति के बिना, ऐप खुला रहना चाहिए।';

  @override
  String get notificationPermissionNotNow => 'अभी नहीं';

  @override
  String get notificationPermissionAllow => 'अनुमति दें';

  @override
  String get notificationPermissionDenied =>
      'पृष्ठभूमि में कन्वर्ज़न करने के लिए सेटिंग्स में सूचनाएँ चालू करें।';

  @override
  String get notificationPermissionOpenSettings => 'सेटिंग्स';

  @override
  String get backButton => 'वापस';

  @override
  String get appSettingsTitle => 'ऐप सेटिंग्स';

  @override
  String get appSettingsSubtitle => 'स्वतः सहेजना और गोपनीयता सेटिंग्स';

  @override
  String get openSourceTitle => 'ओपन सोर्स';

  @override
  String get openSourceSubtitle => 'लाइसेंस और स्रोत कोड';

  @override
  String get openSourceLicensesTitle => 'ओपन सोर्स लाइसेंस';

  @override
  String get legalSectionTitle => 'कानूनी';

  @override
  String get proSectionTitle => 'प्रो';

  @override
  String get encodingModeLabel => 'एन्कोडिंग मोड';

  @override
  String get encodingModeCrf => 'गुणवत्ता (CRF)';

  @override
  String get encodingModeBitrate => 'बिटरेट';

  @override
  String get audioTrackLabel => 'ऑडियो ट्रैक';

  @override
  String get audioTrackAll => 'सभी ऑडियो ट्रैक';

  @override
  String get audioTrackDefault => 'डिफ़ॉल्ट ट्रैक';

  @override
  String get audioTrackInfoContent =>
      'कुछ वीडियो में कई ऑडियो ट्रैक होते हैं, जैसे अलग-अलग भाषाओं में। चुनें कि कौन-सा रखना है।\n\nसभी ऑडियो ट्रैक रखने पर फ़ाइल बड़ी हो जाती है। इनके बीच केवल उन्हीं प्लेयर में स्विच किया जा सकता है जो इसका समर्थन करते हैं।\n\nपूर्वावलोकन में कोई दूसरा ऑडियो ट्रैक चल सकता है।';

  @override
  String get audioChannelsLabel => 'ऑडियो चैनल';

  @override
  String get audioChannelsInfoContent =>
      'मूल → स्रोत चैनल लेआउट बनाए रखें\nस्टीरियो → 2.0 (आवश्यकता पड़ने पर डाउनमिक्स)\nमोनो → 1 चैनल (सबसे छोटी फ़ाइल)\n5.1 → 6-चैनल सराउंड (केवल सराउंड स्रोतों के लिए)\n\nडाउनमिक्सिंग (जैसे 5.1 → स्टीरियो) समर्थित है। अपमिक्सिंग की पेशकश नहीं की जाती है।';

  @override
  String get audioChannelOriginal => 'मूल';

  @override
  String get audioChannelStereo => 'स्टीरियो';

  @override
  String get audioChannelMono => 'मोनो';

  @override
  String get targetBitrateLabel => 'लक्षित बिटरेट';

  @override
  String get targetBitrateInfoTitle => 'लक्षित बिटरेट';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → बहुत अधिक संपीड़न, मैसेजिंग के लिए\n4–8 Mbps → 1080p सामान्य/अच्छी गुणवत्ता\n12 Mbps → 1080p उच्च / 4K कम गुणवत्ता\n20 Mbps → 4K स्ट्रीमिंग गुणवत्ता\n\nकस्टम मान: पेंसिल आइकन से (500–100000 kbps)\n\nCRF के विपरीत, गुणवत्ता दृश्यों के बीच भिन्न हो सकती है। समान फ़ाइल आकार पर बेहतर परिणामों के लिए CRF का उपयोग करें।';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 और AV1 इनसे लगभग आधे बिटरेट पर समान गुणवत्ता देते हैं।';

  @override
  String get rateAppTitle => 'ऐप को रेट करें';

  @override
  String get proHintTitle => 'बिना विज्ञापन के इस्तेमाल करें';

  @override
  String get proHintBody =>
      'एक बार की खरीदारी से, आप ऐप से विज्ञापनों को स्थायी रूप से हटा सकते हैं।';

  @override
  String get proHintLater => 'बाद में';

  @override
  String get restoreError =>
      'पिछली खरीदारी पुनर्स्थापित नहीं की जा सकी। Play Store वर्तमान में उपलब्ध नहीं है — कृपया फिर से प्रयास करें।';

  @override
  String get restoreNoPurchases => 'कोई पिछली खरीदारी नहीं मिली।';

  @override
  String get hdrCodecSwitched =>
      'HDR वीडियो मिला — रंग सुरक्षित रखने के लिए इस वीडियो में H.265 का उपयोग किया जाएगा।';

  @override
  String get themeTitle => 'दिखावट';

  @override
  String get themeSubtitle => 'सिस्टम के अनुसार, हल्की या गहरी थीम';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeLight => 'हल्की';

  @override
  String get themeDark => 'गहरी';

  @override
  String get targetBitrateEditTooltip => 'बिटरेट दर्ज करें';

  @override
  String targetBitrateRangeHint(String range) {
    return 'मान्य सीमा: $range';
  }

  @override
  String get hwEncoderTitle => 'हार्डवेयर एन्कोडर (तेज़)';

  @override
  String get hwEncoderSubtitle =>
      'काफ़ी तेज़, लेकिन समान गुणवत्ता के लिए लगभग दोगुना बिटरेट चाहिए। केवल बिटरेट मोड में।';

  @override
  String get hwEncoderHdrHint =>
      'HDR वीडियो — HDR बनाए रखने के लिए इसे सॉफ़्टवेयर एन्कोडर से कन्वर्ट किया जाएगा।';

  @override
  String get hwEncoderFallback =>
      'हार्डवेयर एन्कोडर विफल रहा — अब सॉफ़्टवेयर एन्कोडर से कन्वर्ट किया जा रहा है।';

  @override
  String hwEncoderContainerHint(String format) {
    return 'हार्डवेयर एन्कोडर $format को सपोर्ट नहीं करता — इस फ़ॉर्मैट में कन्वर्ट करने के लिए सॉफ़्टवेयर एन्कोडर इस्तेमाल होगा।';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'हार्डवेयर एन्कोडर बंद किया गया — यह केवल बिटरेट मोड सपोर्ट करता है।';

  @override
  String get resolutionPresetLabel => 'प्रीसेट';

  @override
  String get resolutionOriginal => 'मूल';

  @override
  String get resolutionCustom => 'कस्टम';

  @override
  String get aspectRatioLabel => 'आस्पेक्ट रेशियो';

  @override
  String get aspectOriginal => 'मूल';

  @override
  String get aspectCustom => 'कस्टम';

  @override
  String get fitModeLabel => 'फ़िट';

  @override
  String get fitPad => 'पट्टियाँ';

  @override
  String get fitCrop => 'क्रॉप';

  @override
  String get fitStretch => 'खींचें';

  @override
  String get fitModeInfoContent =>
      'लक्ष्य का आस्पेक्ट रेशियो वीडियो से अलग है।\n\nपट्टियाँ → पूरी तस्वीर दिखती है, बाकी जगह काली पट्टियाँ भरती हैं\nक्रॉप → बीच का हिस्सा रखा जाता है, किनारे हट जाते हैं\nखींचें → फ़्रेम भरने के लिए तस्वीर खिंच जाती है';

  @override
  String get deleteOriginal => 'मूल वीडियो हटाएँ';

  @override
  String get originalTrashed =>
      'मूल वीडियो ट्रैश में भेजा गया — आप उसे वहाँ से वापस ला सकते हैं।';

  @override
  String get originalTrashFailed => 'मूल वीडियो हटाया नहीं जा सका।';

  @override
  String get burnInSubtitlesLabel => 'सबटाइटल जोड़ें';

  @override
  String get burnInSubtitlesInfoContent =>
      'स्थायी: सबटाइटल वीडियो की तस्वीर में जोड़ दिए जाते हैं। वे हर प्लेयर में दिखते हैं और बाद में बंद नहीं किए जा सकते। जो वीडियो HDR में ही रहते हैं, उनमें वे बहुत चमकीले दिख सकते हैं।\n\nचालू/बंद: सबटाइटल एक अलग ट्रैक के रूप में जोड़े जाते हैं, जिसे प्लेयर में चालू या बंद किया जा सकता है। कुछ प्लेयर उन्हें नहीं दिखाते, और वीडियो शेयर करने पर वे अक्सर हट जाते हैं। AVI और MPEG-TS के लिए उपलब्ध नहीं।\n\nSRT और ASS फ़ाइलें समर्थित हैं। “स्थायी” में और MKV फ़ाइलों में ASS की फ़ॉर्मैटिंग और स्थिति पूरी तरह बनी रहती है। अन्य फ़ॉर्मैट में फ़ॉर्मैटिंग का केवल कुछ हिस्सा रहता है और स्थिति नहीं रहती।';

  @override
  String get subtitleModeBurnIn => 'स्थायी';

  @override
  String get subtitleModeTrack => 'चालू/बंद';

  @override
  String get subtitleTrackEmpty =>
      'वीडियो के चुने गए हिस्से में कोई सबटाइटल नहीं है।';

  @override
  String get sharedVideoBusy =>
      'पहले मौजूदा कन्वर्ज़न पूरा करें, फिर वीडियो दोबारा शेयर करें।';

  @override
  String get burnInSubtitlesSelect => 'SRT या ASS फ़ाइल चुनें';

  @override
  String get burnInSubtitlesRemove => 'सबटाइटल फ़ाइल हटाएँ';

  @override
  String get burnInSubtitlesUnsupported => 'कृपया .srt या .ass फ़ाइल चुनें।';

  @override
  String get burnInSubtitlesInvalid =>
      'यह सबटाइटल फ़ाइल पढ़ी नहीं जा सकी या इसमें मान्य सबटाइटल नहीं हैं।';

  @override
  String get burnInSubtitlesMissing =>
      'सबटाइटल फ़ाइल अब उपलब्ध नहीं है। कृपया इसे फिर से चुनें।';

  @override
  String get subtitleTextSizeLabel => 'टेक्स्ट का आकार';

  @override
  String get subtitleTextSizeSmall => 'छोटा';

  @override
  String get subtitleTextSizeMedium => 'मध्यम';

  @override
  String get subtitleTextSizeLarge => 'बड़ा';

  @override
  String get subtitlePositionLabel => 'स्थिति';

  @override
  String get subtitlePositionBottom => 'नीचे';

  @override
  String get subtitlePositionTop => 'ऊपर';

  @override
  String get subtitleBackgroundTitle => 'ग्रे बैकग्राउंड';

  @override
  String batchSummary(int count, String duration) {
    return '$count वीडियो · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'ट्रिम करना और सबटाइटल सिर्फ़ एक वीडियो के लिए उपलब्ध हैं।';

  @override
  String batchUnreadable(int count) {
    return 'कुछ वीडियो पढ़े नहीं जा सके और छोड़ दिए गए ($count)।';
  }

  @override
  String batchTruncated(int max) {
    return 'सिर्फ़ पहले $max वीडियो जोड़े गए।';
  }

  @override
  String get batchRemoveVideo => 'हटाएँ';

  @override
  String get batchAudioFolderTitle => 'ऑडियो फ़ाइलें सेव करें';

  @override
  String get batchAudioFolderContent =>
      'ऑडियो फ़ाइलों के लिए एक फ़ोल्डर चुनें। इस बैच की सभी फ़ाइलें वहीं सेव होंगी।';

  @override
  String get batchChooseFolder => 'फ़ोल्डर चुनें';

  @override
  String batchProgressTitle(int current, int total) {
    return 'वीडियो $current / $total';
  }

  @override
  String get batchSkipVideo => 'वीडियो छोड़ें';

  @override
  String get batchCancelContent => 'जो वीडियो पूरे हो चुके हैं, वे सेव रहेंगे।';

  @override
  String get batchStatusWaiting => 'प्रतीक्षा में';

  @override
  String get batchStatusSaved => 'सेव हुआ';

  @override
  String get batchStatusFailed => 'विफल';

  @override
  String get batchStatusSkipped => 'छोड़ा गया';

  @override
  String batchResult(int saved, int total) {
    return '$total में से $saved सेव हुए';
  }

  @override
  String get batchDeleteOriginals => 'मूल वीडियो हटाएँ';

  @override
  String get batchOriginalsTrashed =>
      'मूल वीडियो ट्रैश में भेजे गए — आप उन्हें वहाँ से वापस ला सकते हैं।';

  @override
  String get batchStatusNoAudio => 'ऑडियो नहीं';

  @override
  String get noAudioTrack => 'इस वीडियो में कोई ऑडियो ट्रैक नहीं है।';

  @override
  String get batchNoAudioTracks =>
      'इनमें से किसी भी वीडियो में ऑडियो ट्रैक नहीं है।';

  @override
  String get welcomeTitle => 'वीडियो कनवर्टर में आपका स्वागत है';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return '“$selectButton” पर टैप करें, गुणवत्ता चुनें और फिर “$convertButton” पर टैप करें। सब कुछ सीधे आपके फ़ोन पर होता है, आपके वीडियो कहीं अपलोड नहीं किए जाते।';
  }

  @override
  String get welcomeDiscover => 'और सुविधाएँ जानें';

  @override
  String get welcomeBatchTitle => 'एक साथ कई वीडियो';

  @override
  String get welcomeBatchDescription =>
      'चयन स्क्रीन में कई वीडियो चुनें। वे एक ही सेटिंग के साथ एक-एक करके कन्वर्ट होंगे।';

  @override
  String get welcomeShareTitle => 'सीधे गैलरी से';

  @override
  String get welcomeShareDescription =>
      'गैलरी में किसी वीडियो पर “शेयर करें” पर टैप करें और “वीडियो कनवर्टर” चुनें।';

  @override
  String get welcomeExpertTitle => 'विशेषज्ञ मोड';

  @override
  String get welcomeExpertDescription =>
      'कोडेक, फ़ॉर्मेट, रिज़ॉल्यूशन और बिटरेट खुद चुनें और सबटाइटल जोड़ें।';

  @override
  String get welcomeOutro => 'कन्वर्ट करने का आनंद लें!';

  @override
  String get welcomeStart => 'शुरू करें';

  @override
  String get presetLabel => 'प्रीसेट';

  @override
  String get presetDefault => 'डिफ़ॉल्ट';

  @override
  String get presetModified => 'प्रीसेट (बदला गया)';

  @override
  String get presetNew => 'नया प्रीसेट';

  @override
  String get presetSave => 'प्रीसेट सेव करें';

  @override
  String get presetName => 'नाम';

  @override
  String get presetSaveHint =>
      'सबटाइटल फ़ाइल और ट्रिम क्षेत्र सेव नहीं होते हैं।';

  @override
  String get presetNameTaken => 'यह नाम पहले से इस्तेमाल में है।';

  @override
  String presetOverwriteContent(String name) {
    return '“$name” पहले से मौजूद है। क्या इसे ओवरराइट करें?';
  }

  @override
  String get presetOverwrite => 'ओवरराइट करें';

  @override
  String get presetRename => 'प्रीसेट का नाम बदलें';

  @override
  String get presetDelete => 'प्रीसेट मिटाएँ';

  @override
  String presetDeleteContent(String name) {
    return 'प्रीसेट “$name” मिटाएँ?';
  }

  @override
  String presetSaved(String name) {
    return 'प्रीसेट “$name” सेव हो गया।';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'सबटाइटल स्थायी रूप से तस्वीर में जोड़ दिए जाते हैं। वे हर प्लेयर में दिखते हैं और बाद में बंद नहीं किए जा सकते।\n\nSRT और ASS फ़ाइलें समर्थित हैं। टेक्स्ट का आकार, स्थिति और “चालू/बंद” वाले सबटाइटल विशेषज्ञ मोड में उपलब्ध हैं।';

  @override
  String get streamCopyLabel => 'मूल (कॉपी)';

  @override
  String get streamCopyInfoContent =>
      'मूल (कॉपी) ट्रैक को दोबारा एन्कोड किए बिना ज्यों का त्यों रखता है। यह बहुत तेज़ है और गुणवत्ता नहीं घटती, लेकिन फ़ाइल भी छोटी नहीं होती। जो फ़ॉर्मैट इस कोडेक का समर्थन नहीं करते, वे बंद रहते हैं।';

  @override
  String get streamCopyVideoUse =>
      'तब उपयोगी, जब आप केवल ध्वनि कन्वर्ट करना चाहते हैं और चित्र को वैसा ही रखना चाहते हैं।';

  @override
  String get streamCopyAudioUse =>
      'तब अनुशंसित, जब आप केवल वीडियो कन्वर्ट करना चाहते हैं और ध्वनि को वैसा ही रखना चाहते हैं।';

  @override
  String get streamCopyVideoHint =>
      'वीडियो बिना बदलाव के कॉपी किया जाता है। गुणवत्ता, रिज़ॉल्यूशन और फ़्रेम रेट मूल जैसे ही रहते हैं।';

  @override
  String streamCopyStartHint(String time) {
    return 'कॉपी किया गया वीडियो केवल कीफ़्रेम से शुरू हो सकता है। यह $time से शुरू होगा।';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return 'वीडियो कॉपी करते समय $format में सबटाइटल नहीं रखे जा सकते। कोई दूसरा फ़ॉर्मैट चुनें या सबटाइटल हटाएँ।';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'वे वीडियो जो कॉपी नहीं हो सकते और दोबारा एन्कोड होंगे: $count';
  }
}
