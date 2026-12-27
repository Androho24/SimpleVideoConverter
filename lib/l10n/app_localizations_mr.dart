// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get qualityLabel => 'गुणवत्ता';

  @override
  String get quality2160pHigh => '2160p उच्च';

  @override
  String get quality2160pMedium => '2160p मध्यम';

  @override
  String get quality2160pLow => '2160p कमी';

  @override
  String get quality2160pVeryLow => '2160p खूप कमी';

  @override
  String get quality1440pHigh => '1440p उच्च';

  @override
  String get quality1440pMedium => '1440p मध्यम';

  @override
  String get quality1440pLow => '1440p कमी';

  @override
  String get quality1440pVeryLow => '1440p खूप कमी';

  @override
  String get quality1080pHigh => '1080p उच्च';

  @override
  String get quality1080pMedium => '1080p मध्यम';

  @override
  String get quality1080pLow => '1080p कमी';

  @override
  String get quality1080pVeryLow => '1080p खूप कमी';

  @override
  String get quality720pHigh => '720p उच्च';

  @override
  String get quality720pMedium => '720p मध्यम';

  @override
  String get quality720pLow => '720p कमी';

  @override
  String get quality720pVeryLow => '720p खूप कमी';

  @override
  String get quality480pHigh => '480p उच्च';

  @override
  String get quality480pMedium => '480p मध्यम';

  @override
  String get quality480pLow => '480p कमी';

  @override
  String get quality480pVeryLow => '480p खूप कमी';

  @override
  String get quality360pHigh => '360p उच्च';

  @override
  String get quality360pMedium => '360p मध्यम';

  @override
  String get quality360pLow => '360p कमी';

  @override
  String get quality360pVeryLow => '360p खूप कमी';

  @override
  String get mute => 'म्यूट';

  @override
  String get ok => 'ठीक आहे';

  @override
  String get selectVideo => 'व्हिडिओ निवडा';

  @override
  String get videoLoading => 'व्हिडिओ लोड होत आहे…';

  @override
  String get modeNormal => 'सामान्य';

  @override
  String get modeExpert => 'तज्ज्ञ';

  @override
  String get invalidVideoFile => 'कृपया वैध व्हिडिओ फाइल निवडा.';

  @override
  String sharedVideoReadError(String button) {
    return 'शेअर केलेला व्हिडिओ वाचता आला नाही. तो ॲपमध्ये “$button” वापरून उघडा.';
  }

  @override
  String get fileLoadError =>
      'व्हिडिओ वाचता आला नाही. तो डिव्हाइसच्या अंतर्गत स्टोरेजमध्ये कॉपी करा आणि पुन्हा प्रयत्न करा.';

  @override
  String get errorDetails => 'तपशील';

  @override
  String get previewNotAvailable =>
      'प्रिव्ह्यू उपलब्ध नाही. तरीही व्हिडिओ रूपांतरित करता येईल.';

  @override
  String get previewNotAvailableLabel =>
      'प्रिव्ह्यू उपलब्ध नाही\n(या डिव्हाइससाठी रिझोल्यूशन खूप जास्त आहे)';

  @override
  String get noVideoLoaded => 'कृपया आधी व्हिडिओ लोड करा.';

  @override
  String get cancelConversionTitle => 'रूपांतरण रद्द करायचे का?';

  @override
  String get cancelConversionContent =>
      'रूपांतरणाची आतापर्यंतची प्रगती नष्ट होईल.';

  @override
  String get continueConversion => 'सुरू ठेवा';

  @override
  String get cancel => 'रद्द करा';

  @override
  String get discardVideoTitle => 'व्हिडिओ काढून टाकायचा का?';

  @override
  String get discardVideoContent =>
      'रूपांतरित केलेला व्हिडिओ हटवला जाईल आणि जतन केला जाणार नाही.';

  @override
  String get keep => 'ठेवा';

  @override
  String get discard => 'काढून टाका';

  @override
  String get save => 'जतन करा';

  @override
  String get saveVideoDialogTitle => 'व्हिडिओ जतन करा';

  @override
  String get savedSuccess => 'जतन झाले!';

  @override
  String get open => 'उघडा';

  @override
  String get openGallery => 'गॅलरी उघडा';

  @override
  String get openVideo => 'व्हिडिओ उघडा';

  @override
  String get autoSaveTitle => 'व्हिडिओ गॅलरीत आपोआप जतन करा';

  @override
  String get autoSaveSubtitle => 'रूपांतरणानंतर व्हिडिओ आपोआप जतन केले जातात.';

  @override
  String get videoCodecTitle => 'व्हिडिओ कोडेक';

  @override
  String get videoCodecSubtitle =>
      'सामान्य मोडमधील रूपांतरणांसाठी व्हिडिओ कोडेक';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC की AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 सर्वोत्तम सुसंगतता देतो आणि सहसा जलद रूपांतरण करतो.\n\nH.265/HEVC जवळपास तितक्याच दृश्य गुणवत्तेत लहान फाइल्स तयार करू शकतो, परंतु रूपांतरणाला जास्त वेळ लागतो. जुनी डिव्हाइस किंवा ॲप्स कदाचित तयार झालेला व्हिडिओ प्ले करू शकणार नाहीत.\n\nAV1 हा लहान फाइल्ससाठी तयार केलेला आधुनिक कोडेक आहे. जुनी डिव्हाइस आणि ॲप्स अनेकदा तयार झालेला व्हिडिओ प्ले करू शकत नाहीत.\n\nसर्व एन्कोडर या ॲपमध्ये समाविष्ट आहेत आणि डिव्हाइसवर इन्स्टॉल केलेल्या कोडेक्सवर अवलंबून नाहीत.';

  @override
  String get saveError =>
      'जतन करताना त्रुटी आली. कदाचित स्टोरेजमध्ये पुरेशी जागा नसेल.';

  @override
  String get saveErrorOutOfMemory =>
      'ही फाइल जतन करण्यासाठी पुरेशी मेमरी नाही. कमी कालावधीची क्लिप किंवा कमी गुणवत्ता वापरून पाहा.';

  @override
  String get conversionDone => 'पूर्ण झाले!';

  @override
  String conversionProgress(String percent) {
    return 'रूपांतरण सुरू आहे: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'रूपांतरण अयशस्वी: $error';
  }

  @override
  String get settingsTitle => 'सेटिंग्ज';

  @override
  String get licensesTitle => 'परवाने';

  @override
  String get licensesSubtitle => 'या ॲपचे ओपन-सोर्स परवाने';

  @override
  String get gplLicenseTitle => 'GPL-3.0 परवान्याचा मजकूर';

  @override
  String get sourceCodeTitle => 'सोर्स कोड (GitHub)';

  @override
  String get privacyPolicyTitle => 'गोपनीयता धोरण';

  @override
  String get adConsentTitle => 'गोपनीयता सेटिंग्ज';

  @override
  String get imprintTitle => 'कायदेशीर सूचना';

  @override
  String get linkOpenError => 'लिंक उघडता आली नाही.';

  @override
  String get muteTooltip => 'म्यूटबद्दल माहिती';

  @override
  String get muteInfoContent =>
      'रूपांतरित व्हिडिओमधून ऑडिओ पूर्णपणे काढून टाकला जातो.\n\nउदा. पार्श्वभूमीचा आवाज काढण्यासाठी किंवा फाइलचा आकार कमी करण्यासाठी उपयुक्त.';

  @override
  String estimatedSize(String size) {
    return 'अंदाजित आकार: $size MB';
  }

  @override
  String get convertButton => 'रूपांतरित करा';

  @override
  String get crfLabel => 'व्हिडिओ गुणवत्ता (CRF)';

  @override
  String get crfInfoTitle => 'CRF — व्हिडिओ गुणवत्ता';

  @override
  String get crfInfoContent =>
      '18 → मूळ चित्राशी तुलना करता गुणवत्तेतला फरक जवळजवळ जाणवत नाही\n23 → मानक (चांगला समतोल)\n28 → गुणवत्तेत दिसून येणारी घट\n51 → सर्वात कमी गुणवत्ता\n\nशिफारस: 18–28\n\nH.265: 28 वर H.264 च्या 23 पेक्षा थोड्या कमी गुणवत्तेत खूप लहान फाइल्स मिळतात.';

  @override
  String get crfInfoContentWideScale =>
      '25 → मूळ चित्राशी तुलना करता गुणवत्तेतला फरक जवळजवळ जाणवत नाही\n30 → मानक (चांगला समतोल)\n38 → गुणवत्तेत दिसून येणारी घट\n63 → सर्वात कमी गुणवत्ता\n\nशिफारस: 25–38\n\nVP9 आणि AV1 साठी 0–63 श्रेणी वापरली जाते: H.264/H.265 च्या तुलनेत समान मूल्याचा अर्थ वेगळी गुणवत्ता असा होतो.';

  @override
  String get resolutionLabel => 'रिझोल्यूशन';

  @override
  String get resolutionInfoTitle => 'सामान्य रिझोल्यूशन्स';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 ×  720 — HD\n 854 ×  480 — 480p\n 640 ×  360 — 360p\n 426 ×  240 — 240p\n\nटीप: एक फील्ड रिकामे ठेवा = दुसऱ्या फील्डचे मूल्य मूळ प्रमाणानुसार आपोआप ठरवले जाईल.';

  @override
  String get widthLabel => 'रुंदी';

  @override
  String get heightLabel => 'उंची';

  @override
  String get emptyEqualsOriginal => 'रिकामे = मूळ';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'फ्रेम्स प्रति सेकंद';

  @override
  String get fpsInfoContent =>
      'मूळ → मूळ व्हिडिओचा FPS कायम ठेवा\n24 → सिनेमा मानक\n25 → PAL/TV मानक (युरोप)\n30 → NTSC/TV, सोशल मीडिया\n60 → सुरळीत, गेमिंग, क्रीडा';

  @override
  String get audioBitrateLabel => 'ऑडिओ बिटरेट';

  @override
  String get silent => 'निःशब्द';

  @override
  String get audioBitrateInfoContent =>
      'निःशब्द → ऑडिओ नाही\n64 kbps → आवाज, पॉडकास्ट\n96 kbps → आवाजाची चांगली गुणवत्ता\n128 kbps → मानक संगीत\n192 kbps → उच्च ऑडिओ गुणवत्ता\n320 kbps → कमाल MP3 गुणवत्ता';

  @override
  String get audioCodecLabel => 'ऑडिओ कोडेक';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → सर्वोत्तम सुसंगतता आणि सहसा जलद एन्कोडिंग\nH.265 → जवळपास तितक्याच गुणवत्तेत लहान फाइल्स, मंद एन्कोडिंग\nVP9 → WebM आणि MKV साठी कार्यक्षम ओपन कोडेक, मंद सॉफ्टवेअर एन्कोडिंग\nAV1 → लहान फाइल्ससाठी आधुनिक कोडेक, फक्त सॉफ्टवेअर एन्कोडिंग\nXvid → AVI आणि जुन्या प्लेअरसाठी जुना MPEG-4 कोडेक\n\nनिवडलेल्या व्हिडिओ आणि ऑडिओ कोडेकनुसार खालीलपैकी कोणते आउटपुट फॉरमॅट्स निवडता येतील ते ठरते.';

  @override
  String get xvidLegacyLabel => 'Xvid (जुना)';

  @override
  String get av1SlowHint =>
      'AV1 फक्त सॉफ्टवेअर एन्कोडिंग वापरतो आणि H.264/H.265 पेक्षा खूप मंद आहे.';

  @override
  String get av1HighResHint =>
      '720p पेक्षा जास्त रिझोल्यूशनसाठी, आधी रिझोल्यूशन कमी करण्याचा विचार करा.';

  @override
  String get audioCodecInfoContent =>
      'AAC → MP4 साठी मानक, सर्वोत्तम सुसंगतता\nMP3 → मोठ्या प्रमाणावर वापरला जाणारा जुना कोडेक\nOpus → आधुनिक आणि कार्यक्षम, WebM आणि MKV साठी उत्तम\nAC3 → Dolby Digital, फक्त सराउंड स्रोतांसाठी दिसतो (≥ 3 चॅनेल्स)\nVorbis → WebM आणि MKV साठी ओपन कोडेक\n\nअसुसंगत आउटपुट फॉरमॅट्स आपोआप बंद केले जातात.';

  @override
  String get outputFormatLabel => 'आउटपुट फॉरमॅट';

  @override
  String get outputFormatInfoContent =>
      'MP4 → सर्वत्र चालणारे, सर्वोत्तम सुसंगतता\nMKV → सर्व उपलब्ध कोडेकसाठी लवचिक कंटेनर\nMOV → Apple/QuickTime कामांसाठी\nAVI → Xvid वापरणारे जुने फॉरमॅट\nMPEG-TS → TV आणि स्ट्रीमिंग ट्रान्सपोर्ट स्ट्रीम\nWebM → Opus किंवा Vorbis सह VP9 वापरणारे आधुनिक वेब फॉरमॅट\n\nअसुसंगत फॉरमॅट्स फिकट दिसतात. त्यातील एखादे निवडल्यास त्याचा डीफॉल्ट व्हिडिओ कोडेक आणि आवश्यक असल्यास सुसंगत ऑडिओ कोडेक आपोआप लागू होतो.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '$videoCodec + $audioCodec ही जोडी या फॉरमॅट्समध्ये वापरता येते: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'आउटपुट फॉरमॅट बदलून $format केले आहे.';
  }

  @override
  String get orig => 'मूळ';

  @override
  String get resolutionExplainTitle => 'रिझोल्यूशनचा अर्थ काय?';

  @override
  String get resolutionExplainContent =>
      '360p (640×360) → खूप लहान फाइल,\nउदा. WhatsApp साठी\n\n480p (854×480) → Standard Definition (SD)\n\n720p (1280×720) → HD, मोबाइल डिव्हाइससाठी चांगले\n\n1080p (1920×1080) → Full HD, YouTube आणि\nTV साठी मानक\n\nउच्च/मध्यम/कमी एकाच रिझोल्यूशनमधील गुणवत्ता दर्शवतात — जास्त = मोठी फाइल.';

  @override
  String get resolutionTooltip => 'रिझोल्यूशनबद्दल माहिती';

  @override
  String get trimArea => 'ट्रिम भाग';

  @override
  String trimStartLabel(String time) {
    return 'सुरुवात: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'शेवट: $time';
  }

  @override
  String get trimStartHere => 'येथून सुरू करा';

  @override
  String get trimEndHere => 'येथे संपवा';

  @override
  String get trimNudgeEarlier => '0.1 सेकंद आधी';

  @override
  String get trimNudgeLater => '0.1 सेकंद नंतर';

  @override
  String get adLoading => 'जाहिरात लोड होत आहे…';

  @override
  String get convertedPrefix => 'रूपांतरित_';

  @override
  String get removeAdsTitle => 'जाहिराती काढा';

  @override
  String removeAdsSubtitle(String price) {
    return 'एकदाच खरेदी – $price';
  }

  @override
  String get removeAdsActiveTitle => 'जाहिरात-मुक्त ✓';

  @override
  String get removeAdsActiveSubtitle => 'तुमच्या पाठिंब्याबद्दल धन्यवाद!';

  @override
  String get restorePurchasesTitle => 'खरेदी पुनर्संचयित करा';

  @override
  String get purchaseButton => 'खरेदी करा';

  @override
  String get purchaseError => 'खरेदी अयशस्वी झाली. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get purchaseSuccess => 'धन्यवाद! जाहिराती बंद केल्या आहेत.';

  @override
  String get appName => 'व्हिडिओ कन्व्हर्टर';

  @override
  String get audioOnly => 'फक्त ऑडिओ';

  @override
  String get audioOnlyTooltip => 'फक्त ऑडिओबद्दल माहिती';

  @override
  String get audioOnlyInfoContent =>
      'व्हिडिओमधून फक्त ऑडिओ ट्रॅक काढला जातो — चित्र नाही.\n\nसामान्य मोड: 192 kbps वर MP3.\nतज्ज्ञ मोड: ऑडिओ सेटिंग्जमधील कोडेक आणि बिटरेट.\n\nउदा. व्हिडिओमधून संगीत किंवा पॉडकास्ट जतन करण्यासाठी उपयुक्त.';

  @override
  String get aspectLocked => 'आस्पेक्ट रेशो लॉक केला आहे';

  @override
  String get aspectUnlocked => 'आस्पेक्ट रेशो अनलॉक केला आहे';

  @override
  String get cpuWarningTitle => 'मोठी फाइल';

  @override
  String get cpuWarningContent =>
      'या व्हिडिओचा कालावधी 5 मिनिटांपेक्षा जास्त आहे. जुन्या डिव्हाइसवर रूपांतरणामुळे CPU चा वापर जास्त होऊ शकतो — हे सामान्य आहे.\n\nतुम्ही फोन बाजूला ठेवू शकता; ॲप पार्श्वभूमीत सुरू राहील.';

  @override
  String get cpuWarningCheckbox => 'पुन्हा दाखवू नका';

  @override
  String get storageWarningTitle => 'पुरेशी मोकळी जागा नाही';

  @override
  String storageWarningContent(String available, String required) {
    return 'तुमच्या डिव्हाइसवर फक्त $available MB मोकळी जागा आहे. रूपांतरणासाठी अंदाजे $required MB आवश्यक आहेत. कृपया आधी थोडी जागा मोकळी करा.';
  }

  @override
  String get feedbackTitle => 'अभिप्राय आणि मदत';

  @override
  String get feedbackSubtitle => 'त्रुटी, सूचना किंवा अभिप्राय पाठवा';

  @override
  String get feedbackCategoryLabel => 'श्रेणी';

  @override
  String get feedbackCategoryBug => 'बग नोंदवा';

  @override
  String get feedbackCategoryFeature => 'नवीन वैशिष्ट्याची विनंती';

  @override
  String get feedbackCategoryFeedback => 'सामान्य अभिप्राय';

  @override
  String get feedbackMessageHint => 'तुमची समस्या लिहा…';

  @override
  String get feedbackSendButton => 'पाठवा';

  @override
  String get notificationPermissionTitle => 'पार्श्वभूमीत रूपांतरण';

  @override
  String get notificationPermissionContent =>
      'तुम्ही इतर ॲप्स वापरत असतानाही रूपांतरण सुरू राहण्यासाठी सूचनांना अनुमती द्या. याशिवाय ॲप उघडे ठेवावे लागेल.';

  @override
  String get notificationPermissionNotNow => 'आत्ता नको';

  @override
  String get notificationPermissionAllow => 'अनुमती द्या';

  @override
  String get notificationPermissionDenied =>
      'पार्श्वभूमीत रूपांतरण करण्यासाठी सेटिंग्जमध्ये सूचना सुरू करा.';

  @override
  String get notificationPermissionOpenSettings => 'सेटिंग्ज';

  @override
  String get backButton => 'मागे';

  @override
  String get appSettingsTitle => 'ॲप सेटिंग्ज';

  @override
  String get appSettingsSubtitle => 'स्वयंचलित जतन आणि गोपनीयता सेटिंग्ज';

  @override
  String get openSourceTitle => 'ओपन सोर्स';

  @override
  String get openSourceSubtitle => 'परवाने आणि सोर्स कोड';

  @override
  String get openSourceLicensesTitle => 'ओपन सोर्स परवाने';

  @override
  String get legalSectionTitle => 'कायदेशीर';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'एन्कोडिंग मोड';

  @override
  String get encodingModeCrf => 'गुणवत्ता (CRF)';

  @override
  String get encodingModeBitrate => 'बिटरेट';

  @override
  String get audioTrackLabel => 'ऑडिओ ट्रॅक';

  @override
  String get audioTrackAll => 'सर्व ऑडिओ ट्रॅक';

  @override
  String get audioTrackDefault => 'डीफॉल्ट ट्रॅक';

  @override
  String get audioTrackInfoContent =>
      'काही व्हिडिओंमध्ये अनेक ऑडिओ ट्रॅक असतात, उदाहरणार्थ वेगवेगळ्या भाषांमध्ये. कोणता ठेवायचा ते निवडा.\n\nसर्व ऑडिओ ट्रॅक ठेवल्यास फाइल मोठी होते. हे समर्थित असलेल्या प्लेअरमध्येच तुम्ही ट्रॅक बदलू शकता.\n\nप्रिव्ह्यूमध्ये वेगळा ऑडिओ ट्रॅक वाजू शकतो.';

  @override
  String get audioChannelsLabel => 'ऑडिओ चॅनेल्स';

  @override
  String get audioChannelsInfoContent =>
      'मूळ → स्रोताची चॅनेल रचना कायम ठेवा\nस्टिरीओ → 2.0 (आवश्यक असल्यास डाउनमिक्स)\nमोनो → 1 चॅनेल (सर्वात लहान फाइल)\n5.1 → 6-चॅनेल सराउंड (फक्त सराउंड स्रोतांसाठी)\n\nडाउनमिक्सिंग (उदा. 5.1 → स्टिरीओ) समर्थित आहे. अपमिक्सिंग उपलब्ध नाही.';

  @override
  String get audioChannelOriginal => 'मूळ';

  @override
  String get audioChannelStereo => 'स्टिरीओ';

  @override
  String get audioChannelMono => 'मोनो';

  @override
  String get targetBitrateLabel => 'लक्ष्य बिटरेट';

  @override
  String get targetBitrateInfoTitle => 'लक्ष्य बिटरेट';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → जास्त कॉम्प्रेशन, मेसेजिंग ॲप्ससाठी\n4–8 Mbps → 1080p वर मानक/चांगली गुणवत्ता\n12 Mbps → 1080p वर उच्च गुणवत्ता / 4K वर कमी गुणवत्ता\n20 Mbps → 4K स्ट्रीमिंग गुणवत्ता\n\nसानुकूल मूल्य: पेन्सिल चिन्ह वापरा (500–100000 kbps)\n\nCRF च्या विपरीत, दृश्यानुसार गुणवत्ता बदलू शकते. समान फाइल आकारात चांगल्या परिणामासाठी CRF वापरा.';

  @override
  String get targetBitrateWideScaleHint =>
      'दिलेल्या बिटरेटच्या सुमारे निम्म्या बिटरेटवर VP9 आणि AV1 मध्ये तितकीच गुणवत्ता मिळते.';

  @override
  String get rateAppTitle => 'ॲपला रेट करा';

  @override
  String get proHintTitle => 'जाहिरातींशिवाय वापरा';

  @override
  String get proHintBody =>
      'एकदाच खरेदी करून तुम्ही ॲपमधील जाहिराती कायमच्या काढून टाकू शकता.';

  @override
  String get proHintLater => 'नंतर';

  @override
  String get restoreError =>
      'खरेदी पुनर्संचयित करता आली नाही. Play Store सध्या उपलब्ध नाही — कृपया पुन्हा प्रयत्न करा.';

  @override
  String get restoreNoPurchases => 'पूर्वीची कोणतीही खरेदी आढळली नाही.';

  @override
  String get hdrCodecSwitched =>
      'HDR व्हिडिओ आढळला — रंग जपण्यासाठी या व्हिडिओसाठी H.265 वापरला जात आहे.';

  @override
  String get themeTitle => 'स्वरूप';

  @override
  String get themeSubtitle =>
      'सिस्टमची थीम वापरा किंवा लाइट आणि डार्क यांपैकी एक थीम निवडा';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeLight => 'लाइट';

  @override
  String get themeDark => 'डार्क';

  @override
  String get targetBitrateEditTooltip => 'बिटरेट प्रविष्ट करा';

  @override
  String targetBitrateRangeHint(String range) {
    return 'अनुमत श्रेणी: $range';
  }

  @override
  String get hwEncoderTitle => 'हार्डवेअर एन्कोडर (जलद)';

  @override
  String get hwEncoderSubtitle =>
      'खूप जलद, परंतु समान गुणवत्तेसाठी सुमारे दुप्पट बिटरेट लागतो. फक्त बिटरेट मोडसाठी.';

  @override
  String get hwEncoderHdrHint =>
      'HDR व्हिडिओ — HDR जपण्यासाठी सॉफ्टवेअर एन्कोडर वापरून व्हिडिओ रूपांतरित केला जाईल.';

  @override
  String get hwEncoderFallback =>
      'हार्डवेअर एन्कोडर अयशस्वी — त्याऐवजी सॉफ्टवेअर एन्कोडरने रूपांतरित केले जात आहे.';

  @override
  String hwEncoderContainerHint(String format) {
    return 'हार्डवेअर एन्कोडरमध्ये $format वापरता येत नाही — या फॉरमॅटमध्ये रूपांतरित करण्यासाठी सॉफ्टवेअर एन्कोडर वापरला जाईल.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'हार्डवेअर एन्कोडर बंद केला आहे — तो फक्त बिटरेट मोडला समर्थन देतो.';

  @override
  String get resolutionPresetLabel => 'प्रीसेट';

  @override
  String get resolutionOriginal => 'मूळ';

  @override
  String get resolutionCustom => 'सानुकूल';

  @override
  String get aspectRatioLabel => 'आस्पेक्ट रेशो';

  @override
  String get aspectOriginal => 'मूळ';

  @override
  String get aspectCustom => 'सानुकूल';

  @override
  String get fitModeLabel => 'जुळवणी';

  @override
  String get fitPad => 'पट्ट्या';

  @override
  String get fitCrop => 'क्रॉप';

  @override
  String get fitStretch => 'ताणणे';

  @override
  String get fitModeInfoContent =>
      'निवडलेला आस्पेक्ट रेशो व्हिडिओच्या आस्पेक्ट रेशोपेक्षा वेगळा आहे.\n\nपट्ट्या → संपूर्ण चित्र दिसते, उरलेली जागा काळ्या पट्ट्यांनी भरली जाते\nक्रॉप → मधला भाग ठेवला जातो आणि कडा कापल्या जातात\nताणणे → फ्रेम भरण्यासाठी चित्राचे प्रमाण बदलले जाते';

  @override
  String get deleteOriginal => 'मूळ फाइल हटवा';

  @override
  String get originalTrashed =>
      'मूळ फाइल ट्रॅशमध्ये हलवली आहे — तुम्ही ती तेथून पुनर्संचयित करू शकता.';

  @override
  String get originalTrashFailed => 'मूळ फाइल हटवता आली नाही.';

  @override
  String get burnInSubtitlesLabel => 'सबटायटल जोडा';

  @override
  String get burnInSubtitlesInfoContent =>
      'कायमचे: सबटायटल व्हिडिओच्या चित्रावर कायमचे जोडले जातात. ते प्रत्येक प्लेअरमध्ये दिसतात आणि नंतर बंद करता येत नाहीत. HDR स्वरूपात ठेवलेल्या व्हिडिओंमध्ये ते खूप उजळ दिसू शकतात.\n\nचालू/बंद: सबटायटल स्वतंत्र ट्रॅक म्हणून जोडले जातात. ते प्लेअरमध्ये चालू किंवा बंद करता येतात. प्रत्येक प्लेअर ते दाखवत नाही आणि शेअर केलेल्या व्हिडिओत ते अनेकदा राहत नाहीत. AVI आणि MPEG-TS साठी उपलब्ध नाही.\n\nSRT आणि ASS फाइल्स वापरता येतात. “कायमचे” मोडमध्ये आणि MKV फाइल्समध्ये ASS स्टाइलिंग व स्थाने पूर्णपणे टिकून राहतात. इतर फॉरमॅट्समध्ये फक्त काही स्टाइलिंग टिकते आणि स्थाने टिकत नाहीत.';

  @override
  String get subtitleModeBurnIn => 'कायमचे';

  @override
  String get subtitleModeTrack => 'चालू/बंद';

  @override
  String get subtitleTrackEmpty =>
      'व्हिडिओच्या निवडलेल्या भागात कोणतेही सबटायटल नाहीत.';

  @override
  String get sharedVideoBusy =>
      'कृपया आधी सध्याचे रूपांतरण पूर्ण होऊ द्या, नंतर व्हिडिओ पुन्हा शेअर करा.';

  @override
  String get burnInSubtitlesSelect => 'SRT किंवा ASS फाइल निवडा';

  @override
  String get burnInSubtitlesRemove => 'सबटायटल फाइल काढा';

  @override
  String get burnInSubtitlesUnsupported => 'कृपया .srt किंवा .ass फाइल निवडा.';

  @override
  String get burnInSubtitlesInvalid =>
      'ही सबटायटल फाइल वाचता आली नाही किंवा तिच्यात वैध सबटायटल नाहीत.';

  @override
  String get burnInSubtitlesMissing =>
      'सबटायटल फाइल आता उपलब्ध नाही. कृपया ती पुन्हा निवडा.';

  @override
  String get subtitleTextSizeLabel => 'मजकुराचा आकार';

  @override
  String get subtitleTextSizeSmall => 'लहान';

  @override
  String get subtitleTextSizeMedium => 'मध्यम';

  @override
  String get subtitleTextSizeLarge => 'मोठा';

  @override
  String get subtitlePositionLabel => 'स्थान';

  @override
  String get subtitlePositionBottom => 'तळाशी';

  @override
  String get subtitlePositionTop => 'वर';

  @override
  String get subtitleBackgroundTitle => 'करडी पार्श्वभूमी';

  @override
  String batchSummary(int count, String duration) {
    return '$count व्हिडिओ · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'ट्रिम करणे आणि सबटायटल फक्त एकाच व्हिडिओसाठी उपलब्ध आहेत.';

  @override
  String batchUnreadable(int count) {
    return 'काही व्हिडिओ वाचता आले नाहीत आणि ते वगळले गेले ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'फक्त पहिले $max व्हिडिओ जोडले गेले.';
  }

  @override
  String get batchRemoveVideo => 'काढा';

  @override
  String get batchAudioFolderTitle => 'ऑडिओ फाइल्स जतन करा';

  @override
  String get batchAudioFolderContent =>
      'ऑडिओ फाइल्ससाठी एक फोल्डर निवडा. या बॅचमधील सर्व फाइल्स तेथे जतन केल्या जातील.';

  @override
  String get batchChooseFolder => 'फोल्डर निवडा';

  @override
  String batchProgressTitle(int current, int total) {
    return '$total पैकी व्हिडिओ $current';
  }

  @override
  String get batchSkipVideo => 'व्हिडिओ वगळा';

  @override
  String get batchCancelContent =>
      'आधीच पूर्ण झालेले व्हिडिओ जतन केलेल्या ठिकाणी राहतील.';

  @override
  String get batchStatusWaiting => 'प्रतीक्षेत';

  @override
  String get batchStatusSaved => 'जतन झाले';

  @override
  String get batchStatusFailed => 'अयशस्वी';

  @override
  String get batchStatusSkipped => 'वगळले';

  @override
  String batchResult(int saved, int total) {
    return '$total पैकी $saved जतन झाले';
  }

  @override
  String get batchDeleteOriginals => 'मूळ फाइल्स हटवा';

  @override
  String get batchOriginalsTrashed =>
      'मूळ फाइल्स ट्रॅशमध्ये हलवल्या आहेत — तुम्ही त्या तेथून पुनर्संचयित करू शकता.';

  @override
  String get batchStatusNoAudio => 'ऑडिओ नाही';

  @override
  String get noAudioTrack => 'या व्हिडिओमध्ये ऑडिओ ट्रॅक नाही.';

  @override
  String get batchNoAudioTracks =>
      'यापैकी कोणत्याही व्हिडिओमध्ये ऑडिओ ट्रॅक नाही.';

  @override
  String get welcomeTitle => 'व्हिडिओ कन्व्हर्टरमध्ये तुमचे स्वागत आहे';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return '“$selectButton” वर टॅप करा, गुणवत्ता निवडा आणि नंतर “$convertButton” वर टॅप करा. सर्व काही थेट तुमच्या फोनवर होते, तुमचे व्हिडिओ कधीही अपलोड केले जात नाहीत.';
  }

  @override
  String get welcomeDiscover => 'आणखी वैशिष्ट्ये पाहा';

  @override
  String get welcomeBatchTitle => 'एकाच वेळी अनेक व्हिडिओ';

  @override
  String get welcomeBatchDescription =>
      'व्हिडिओ निवडण्याच्या स्क्रीनवर एकापेक्षा जास्त व्हिडिओ निवडा. ते समान सेटिंग्जसह एकामागून एक रूपांतरित केले जातात.';

  @override
  String get welcomeShareTitle => 'थेट तुमच्या गॅलरीमधून';

  @override
  String get welcomeShareDescription =>
      'तुमच्या गॅलरीत व्हिडिओवर “शेअर करा” वर टॅप करा आणि “व्हिडिओ कन्व्हर्टर” निवडा.';

  @override
  String get welcomeExpertTitle => 'तज्ज्ञ मोड';

  @override
  String get welcomeExpertDescription =>
      'कोडेक, फॉरमॅट, रिझोल्यूशन आणि बिटरेट स्वतः निवडा आणि सबटायटल जोडा.';

  @override
  String get welcomeOutro => 'रूपांतरणाचा आनंद घ्या!';

  @override
  String get welcomeStart => 'सुरू करूया';

  @override
  String get presetLabel => 'प्रीसेट';

  @override
  String get presetDefault => 'डीफॉल्ट';

  @override
  String get presetModified => 'प्रीसेट (बदललेला)';

  @override
  String get presetNew => 'नवीन प्रीसेट';

  @override
  String get presetSave => 'प्रीसेट जतन करा';

  @override
  String get presetName => 'नाव';

  @override
  String get presetSaveHint =>
      'सबटायटल फाइल आणि ट्रिम भाग प्रीसेटमध्ये जतन होत नाहीत.';

  @override
  String get presetNameTaken => 'हे नाव आधीच वापरात आहे.';

  @override
  String presetOverwriteContent(String name) {
    return '“$name” आधीच अस्तित्वात आहे. अधिलेखित करायचे का?';
  }

  @override
  String get presetOverwrite => 'अधिलेखित करा';

  @override
  String get presetRename => 'प्रीसेटचे नाव बदला';

  @override
  String get presetDelete => 'प्रीसेट हटवा';

  @override
  String presetDeleteContent(String name) {
    return '“$name” प्रीसेट हटवायचा का?';
  }

  @override
  String presetSaved(String name) {
    return '“$name” प्रीसेट जतन केला.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'सबटायटल चित्रावर कायमचे जोडले जातात. ते प्रत्येक प्लेअरमध्ये दिसतात आणि नंतर बंद करता येत नाहीत.\n\nSRT आणि ASS फाइल्स वापरता येतात. मजकुराचा आकार, स्थान आणि चालू/बंद सबटायटल हे पर्याय तज्ज्ञ मोडमध्ये उपलब्ध आहेत.';

  @override
  String get streamCopyLabel => 'मूळ (कॉपी)';

  @override
  String get streamCopyInfoContent =>
      'मूळ (कॉपी) पर्याय ट्रॅक पुन्हा एन्कोड न करता जसाच्या तसा ठेवतो. कॉपी करण्यास फार कमी वेळ लागतो आणि गुणवत्ता कायम राहते, पण फाइलचा आकार कमी होत नाही. ज्या फॉरमॅट्समध्ये हा कोडेक वापरता येत नाही, ते निवडता येत नाहीत.';

  @override
  String get streamCopyVideoUse =>
      'तुम्हाला फक्त आवाज रूपांतरित करायचा असल्यास आणि चित्र आहे तसेच ठेवायचे असल्यास उपयुक्त.';

  @override
  String get streamCopyAudioUse =>
      'फक्त व्हिडिओ रूपांतरित करायचा असेल आणि आवाज जसाच्या तसा ठेवायचा असेल, तर हा पर्याय वापरणे योग्य ठरेल.';

  @override
  String get streamCopyVideoHint =>
      'व्हिडिओ कोणत्याही बदलाशिवाय कॉपी केला जातो. गुणवत्ता, रिझोल्यूशन आणि फ्रेम रेट मूळप्रमाणेच राहतात.';

  @override
  String streamCopyStartHint(String time) {
    return 'कॉपी केलेला व्हिडिओ फक्त कीफ्रेमपासूनच सुरू होऊ शकतो. तो $time पासून सुरू होईल.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return 'व्हिडिओ कॉपी केला जात असताना $format मध्ये सबटायटल ठेवता येत नाहीत. दुसरे फॉरमॅट निवडा किंवा सबटायटल काढा.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'कॉपी करता न येणारे आणि पुन्हा एन्कोड केले जाणारे व्हिडिओ: $count';
  }
}
