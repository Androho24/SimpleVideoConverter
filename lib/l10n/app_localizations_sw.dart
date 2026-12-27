// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swahili (`sw`).
class AppLocalizationsSw extends AppLocalizations {
  AppLocalizationsSw([String locale = 'sw']) : super(locale);

  @override
  String get qualityLabel => 'Ubora';

  @override
  String get quality2160pHigh => '2160p Juu';

  @override
  String get quality2160pMedium => '2160p Wastani';

  @override
  String get quality2160pLow => '2160p Chini';

  @override
  String get quality2160pVeryLow => '2160p Chini sana';

  @override
  String get quality1440pHigh => '1440p Juu';

  @override
  String get quality1440pMedium => '1440p Wastani';

  @override
  String get quality1440pLow => '1440p Chini';

  @override
  String get quality1440pVeryLow => '1440p Chini sana';

  @override
  String get quality1080pHigh => '1080p Juu';

  @override
  String get quality1080pMedium => '1080p Wastani';

  @override
  String get quality1080pLow => '1080p Chini';

  @override
  String get quality1080pVeryLow => '1080p Chini sana';

  @override
  String get quality720pHigh => '720p Juu';

  @override
  String get quality720pMedium => '720p Wastani';

  @override
  String get quality720pLow => '720p Chini';

  @override
  String get quality720pVeryLow => '720p Chini sana';

  @override
  String get quality480pHigh => '480p Juu';

  @override
  String get quality480pMedium => '480p Wastani';

  @override
  String get quality480pLow => '480p Chini';

  @override
  String get quality480pVeryLow => '480p Chini sana';

  @override
  String get quality360pHigh => '360p Juu';

  @override
  String get quality360pMedium => '360p Wastani';

  @override
  String get quality360pLow => '360p Chini';

  @override
  String get quality360pVeryLow => '360p Chini sana';

  @override
  String get mute => 'Ondoa sauti';

  @override
  String get ok => 'Sawa';

  @override
  String get selectVideo => 'Chagua video';

  @override
  String get videoLoading => 'Video inafunguliwa…';

  @override
  String get modeNormal => 'Kawaida';

  @override
  String get modeExpert => 'Mtaalamu';

  @override
  String get invalidVideoFile => 'Chagua faili halali la video.';

  @override
  String sharedVideoReadError(String button) {
    return 'Video iliyoshirikiwa haikuweza kusomwa. Ifungue kwenye programu kupitia “$button”.';
  }

  @override
  String get fileLoadError =>
      'Video haikuweza kusomwa. Nakili faili hilo kwenye hifadhi ya ndani ya kifaa chako kisha ujaribu tena.';

  @override
  String get errorDetails => 'Maelezo';

  @override
  String get previewNotAvailable =>
      'Hakuna onyesho la awali. Bado unaweza kugeuza video hiyo.';

  @override
  String get previewNotAvailableLabel =>
      'Hakuna onyesho la awali\n(Ubainifu ni wa juu mno kwa kifaa hiki)';

  @override
  String get noVideoLoaded => 'Fungua video kwanza.';

  @override
  String get cancelConversionTitle => 'Ungependa kughairi ugeuzaji?';

  @override
  String get cancelConversionContent =>
      'Ukighairi, itabidi uanze ugeuzaji upya.';

  @override
  String get continueConversion => 'Endelea';

  @override
  String get cancel => 'Ghairi';

  @override
  String get discardVideoTitle => 'Ungependa kutupa video?';

  @override
  String get discardVideoContent =>
      'Video iliyogeuzwa itafutwa bila kuhifadhiwa.';

  @override
  String get keep => 'Bakiza';

  @override
  String get discard => 'Tupa';

  @override
  String get save => 'Hifadhi';

  @override
  String get saveVideoDialogTitle => 'Hifadhi video';

  @override
  String get savedSuccess => 'Imehifadhiwa!';

  @override
  String get open => 'Fungua';

  @override
  String get openGallery => 'Fungua ghala';

  @override
  String get openVideo => 'Fungua video';

  @override
  String get autoSaveTitle => 'Hifadhi video kwenye ghala kiotomatiki';

  @override
  String get autoSaveSubtitle =>
      'Video zitahifadhiwa kiotomatiki baada ya kugeuzwa.';

  @override
  String get videoCodecTitle => 'Kodeki ya video';

  @override
  String get videoCodecSubtitle =>
      'Kodeki inayotumika kugeuza video katika hali ya Kawaida';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC au AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 inaoana na vifaa na programu nyingi zaidi na kwa kawaida hugeuza video kwa haraka zaidi.\n\nH.265/HEVC inaweza kutoa mafaili madogo yenye ubora wa picha unaokaribiana, lakini ugeuzaji huchukua muda zaidi. Vifaa au programu za zamani huenda zisicheze video iliyogeuzwa.\n\nAV1 ni kodeki ya kisasa iliyoundwa kutoa mafaili madogo. Mara nyingi vifaa na programu za zamani haziwezi kucheza video hiyo.\n\nVisimba vyote vinapatikana ndani ya programu hii na havitegemei kodeki zilizosakinishwa kwenye kifaa chako.';

  @override
  String get saveError =>
      'Faili halikuweza kuhifadhiwa. Huenda nafasi ya hifadhi haitoshi.';

  @override
  String get saveErrorOutOfMemory =>
      'Kumbukumbu ya kifaa haitoshi kuhifadhi faili hili. Jaribu kipande kifupi zaidi au ubora wa chini.';

  @override
  String get conversionDone => 'Imekamilika!';

  @override
  String conversionProgress(String percent) {
    return 'Inageuza: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Ugeuzaji umeshindikana: $error';
  }

  @override
  String get settingsTitle => 'Mipangilio';

  @override
  String get licensesTitle => 'Leseni';

  @override
  String get licensesSubtitle => 'Leseni za chanzo huria za programu hii';

  @override
  String get gplLicenseTitle => 'Maandishi ya leseni ya GPL-3.0';

  @override
  String get sourceCodeTitle => 'Msimbo chanzo (GitHub)';

  @override
  String get privacyPolicyTitle => 'Sera ya faragha';

  @override
  String get adConsentTitle => 'Mipangilio ya faragha';

  @override
  String get imprintTitle => 'Taarifa za mtoa huduma';

  @override
  String get linkOpenError => 'Kiungo hakikuweza kufunguliwa.';

  @override
  String get muteTooltip => 'Kuhusu kuondoa sauti';

  @override
  String get muteInfoContent =>
      'Huondoa sauti yote kwenye video iliyogeuzwa.\n\nTumia chaguo hili kuondoa kelele za chinichini au kupunguza ukubwa wa faili.';

  @override
  String estimatedSize(String size) {
    return 'Ukubwa unaokadiriwa: $size MB';
  }

  @override
  String get convertButton => 'Geuza';

  @override
  String get crfLabel => 'Ubora wa video (CRF)';

  @override
  String get crfInfoTitle => 'CRF — Ubora wa video';

  @override
  String get crfInfoContent =>
      '18 → ubora karibu sawa na wa video asili\n23 → kiwango cha kawaida (uwiano mzuri wa ubora na ukubwa wa faili)\n28 → kupungua kwa ubora kunaonekana\n51 → ubora wa chini zaidi\n\nKiwango kinachopendekezwa: 18–28\n\nKwa H.265, thamani ya 28 hutoa mafaili madogo zaidi, yenye ubora ulio chini kidogo kuliko H.264 yenye thamani ya 23.';

  @override
  String get crfInfoContentWideScale =>
      '25 → ubora karibu sawa na wa video asili\n30 → kiwango cha kawaida (uwiano mzuri wa ubora na ukubwa wa faili)\n38 → kupungua kwa ubora kunaonekana\n63 → ubora wa chini zaidi\n\nKiwango kinachopendekezwa: 25–38\n\nVP9 na AV1 hutumia kipimo cha 0–63. Thamani ileile hutoa ubora tofauti na ule wa H.264/H.265.';

  @override
  String get resolutionLabel => 'Ubainifu';

  @override
  String get resolutionInfoTitle => 'Viwango vya ubainifu vinavyotumika sana';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 ×  720 — HD\n 854 ×  480 — 480p\n 640 ×  360 — 360p\n 426 ×  240 — 240p\n\nDokezo: Acha kisanduku kimoja wazi, na kipimo chake kitakokotolewa kwa uwiano na kile ulichoingiza.';

  @override
  String get widthLabel => 'Upana';

  @override
  String get heightLabel => 'Urefu';

  @override
  String get emptyEqualsOriginal => 'Wazi = Asili';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Fremu kwa sekunde';

  @override
  String get fpsInfoContent =>
      'Asili → Bakiza FPS ya video asili\n24 → Kiwango cha sinema\n25 → Kiwango cha PAL/TV (Ulaya)\n30 → NTSC/TV, mitandao ya kijamii\n60 → Mwendo laini kwa michezo ya video na ya uwanjani';

  @override
  String get audioBitrateLabel => 'Kasi ya biti za sauti';

  @override
  String get silent => 'Bila sauti';

  @override
  String get audioBitrateInfoContent =>
      'Bila sauti → hakuna sauti kwenye faili\n64 kbps → mazungumzo, podikasti\n96 kbps → mazungumzo yenye sauti nzuri\n128 kbps → muziki wa ubora wa kawaida\n192 kbps → sauti ya ubora wa juu\n320 kbps → ubora wa juu zaidi wa MP3';

  @override
  String get audioCodecLabel => 'Kodeki ya sauti';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → inaoana zaidi na kwa kawaida husimbwa haraka zaidi\nH.265 → mafaili madogo yenye ubora unaokaribiana, lakini usimbaji huchukua muda zaidi\nVP9 → kodeki huria yenye ufanisi kwa WebM na MKV, lakini usimbaji kwa programu huchukua muda zaidi\nAV1 → kodeki ya kisasa kwa mafaili madogo, husimbwa kwa programu pekee\nXvid → kodeki ya zamani ya MPEG-4 kwa AVI na vichezaji vya zamani\n\nMiundo ya tokeo iliyo hapa chini inategemea kodeki za video na sauti ulizochagua.';

  @override
  String get xvidLegacyLabel => 'Xvid (ya zamani)';

  @override
  String get av1SlowHint =>
      'AV1 husimbwa kwa programu pekee na huchukua muda mrefu zaidi kuliko H.264/H.265.';

  @override
  String get av1HighResHint =>
      'Ikiwa ubainifu unazidi 720p, unaweza kuupunguza kwanza.';

  @override
  String get audioCodecInfoContent =>
      'AAC → kiwango cha kawaida cha MP4, inaoana zaidi\nMP3 → kodeki ya zamani inayotumika sana\nOpus → ya kisasa na yenye ufanisi, inafaa kwa WebM na MKV\nAC3 → Dolby Digital, huonekana tu ikiwa sauti asili ni ya kuzunguka (chaneli 3 au zaidi)\nVorbis → kodeki huria kwa WebM na MKV\n\nMiundo ya tokeo isiyooana huzimwa kiotomatiki.';

  @override
  String get outputFormatLabel => 'Muundo wa tokeo';

  @override
  String get outputFormatInfoContent =>
      'MP4 → hucheza kwenye vifaa na programu nyingi zaidi\nMKV → hubeba kodeki zote zinazopatikana hapa\nMOV → kwa kazi zinazotumia Apple/QuickTime\nAVI → muundo wa zamani unaotumia Xvid\nMPEG-TS → muundo wa kutiririsha data kwa TV na matangazo ya mtandaoni\nWebM → muundo wa kisasa wa wavuti unaotumia VP9 pamoja na Opus au Vorbis\n\nMiundo isiyooana huonekana ikiwa imefifishwa. Ukichagua mojawapo, programu itatumia kodeki yake ya video ya msingi na, ikihitajika, kodeki ya sauti inayooana.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return 'Miundo inayooana na $videoCodec + $audioCodec: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'Muundo wa tokeo umebadilishwa kuwa $format.';
  }

  @override
  String get orig => 'Asili';

  @override
  String get resolutionExplainTitle =>
      'Viwango hivi vya ubainifu vinamaanisha nini?';

  @override
  String get resolutionExplainContent =>
      '360p (640×360) → faili dogo sana,\nk.m. kwa WhatsApp\n\n480p (854×480) → ubainifu wa kawaida (SD)\n\n720p (1280×720) → HD, inafaa kwa simu\n\n1080p (1920×1080) → Full HD, kiwango cha kawaida cha\nYouTube na TV\n\nJuu/Wastani/Chini ni viwango vya ubora kwa ubainifu uleule. Ubora wa juu unatoa faili kubwa zaidi.';

  @override
  String get resolutionTooltip => 'Kuhusu ubainifu';

  @override
  String get trimArea => 'Sehemu ya kubakiza';

  @override
  String trimStartLabel(String time) {
    return 'Mwanzo: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Mwisho: $time';
  }

  @override
  String get trimStartHere => 'Anza hapa';

  @override
  String get trimEndHere => 'Malizia hapa';

  @override
  String get trimNudgeEarlier => 'Rudisha nyuma kwa sekunde 0.1';

  @override
  String get trimNudgeLater => 'Sogeza mbele kwa sekunde 0.1';

  @override
  String get adLoading => 'Tangazo linapakiwa…';

  @override
  String get convertedPrefix => 'iliyogeuzwa_';

  @override
  String get removeAdsTitle => 'Ondoa matangazo';

  @override
  String removeAdsSubtitle(String price) {
    return 'Malipo ya mara moja – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Bila matangazo ✓';

  @override
  String get removeAdsActiveSubtitle => 'Asante kwa kutuunga mkono!';

  @override
  String get restorePurchasesTitle => 'Rejesha ununuzi';

  @override
  String get purchaseButton => 'Nunua';

  @override
  String get purchaseError => 'Ununuzi umeshindikana. Jaribu tena.';

  @override
  String get purchaseSuccess => 'Asante! Matangazo yamezimwa.';

  @override
  String get appName => 'Kigeuzi cha Video';

  @override
  String get audioOnly => 'Sauti pekee';

  @override
  String get audioOnlyTooltip => 'Kuhusu Sauti pekee';

  @override
  String get audioOnlyInfoContent =>
      'Hutoa mkondo wa sauti pekee kutoka kwenye video, bila picha.\n\nHali ya Kawaida: MP3 kwa 192 kbps.\nHali ya Mtaalamu: Kodeki na kasi ya biti kutoka kwenye mipangilio ya sauti.\n\nTumia chaguo hili kuhifadhi muziki au podikasti kutoka kwenye video.';

  @override
  String get aspectLocked => 'Uwiano wa picha umefungwa';

  @override
  String get aspectUnlocked => 'Uwiano wa picha umefunguliwa';

  @override
  String get cpuWarningTitle => 'Faili kubwa';

  @override
  String get cpuWarningContent =>
      'Video hii ina zaidi ya dakika 5. Kwenye vifaa vya zamani, ugeuzaji unaweza kutumia sehemu kubwa ya uwezo wa kichakataji. Hilo ni jambo la kawaida.\n\nUnaweza kuweka simu yako kando. Programu itaendelea kufanya kazi chinichini.';

  @override
  String get cpuWarningCheckbox => 'Usionyeshe tena';

  @override
  String get storageWarningTitle => 'Nafasi ya hifadhi haitoshi';

  @override
  String storageWarningContent(String available, String required) {
    return 'Kifaa chako kimebaki na nafasi ya $available MB pekee. Ugeuzaji unahitaji takriban $required MB. Ongeza nafasi kwenye hifadhi kwanza.';
  }

  @override
  String get feedbackTitle => 'Maoni na usaidizi';

  @override
  String get feedbackSubtitle =>
      'Ripoti hitilafu, toa mapendekezo au tuma maoni';

  @override
  String get feedbackCategoryLabel => 'Aina';

  @override
  String get feedbackCategoryBug => 'Ripoti hitilafu';

  @override
  String get feedbackCategoryFeature => 'Pendekeza kipengele';

  @override
  String get feedbackCategoryFeedback => 'Maoni ya jumla';

  @override
  String get feedbackMessageHint => 'Eleza tatizo lako…';

  @override
  String get feedbackSendButton => 'Tuma';

  @override
  String get notificationPermissionTitle => 'Ugeuzaji chinichini';

  @override
  String get notificationPermissionContent =>
      'Ruhusu arifa ili ugeuzaji uendelee unapotumia programu nyingine. Bila ruhusa hiyo, programu hii lazima ibaki wazi.';

  @override
  String get notificationPermissionNotNow => 'Si sasa';

  @override
  String get notificationPermissionAllow => 'Ruhusu';

  @override
  String get notificationPermissionDenied =>
      'Washa arifa kwenye Mipangilio ili uweze kugeuza video chinichini.';

  @override
  String get notificationPermissionOpenSettings => 'Mipangilio';

  @override
  String get backButton => 'Rudi';

  @override
  String get appSettingsTitle => 'Mipangilio ya programu';

  @override
  String get appSettingsSubtitle =>
      'Kuhifadhi kiotomatiki na mipangilio ya faragha';

  @override
  String get openSourceTitle => 'Chanzo huria';

  @override
  String get openSourceSubtitle => 'Leseni na msimbo chanzo';

  @override
  String get openSourceLicensesTitle => 'Leseni za chanzo huria';

  @override
  String get legalSectionTitle => 'Taarifa za kisheria';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Hali ya usimbaji';

  @override
  String get encodingModeCrf => 'Ubora (CRF)';

  @override
  String get encodingModeBitrate => 'Kasi ya biti';

  @override
  String get audioTrackLabel => 'Mkondo wa sauti';

  @override
  String get audioTrackAll => 'Mikondo yote ya sauti';

  @override
  String get audioTrackDefault => 'Mkondo wa msingi';

  @override
  String get audioTrackInfoContent =>
      'Baadhi ya video zina mikondo kadhaa ya sauti, kwa mfano katika lugha tofauti. Chagua utakaohifadhiwa.\n\nUkihifadhi mikondo yote ya sauti, faili inakuwa kubwa zaidi. Unaweza kubadilisha kati ya mikondo kwenye vichezaji vinavyotumia kipengele hiki pekee.\n\nOnyesho la awali linaweza kucheza mkondo mwingine wa sauti.';

  @override
  String get audioChannelsLabel => 'Chaneli za sauti';

  @override
  String get audioChannelsInfoContent =>
      'Asili → bakiza mpangilio wa chaneli za sauti asili\nStereo → 2.0 (unganisha chaneli ikihitajika)\nMono → chaneli 1 (faili dogo zaidi)\n5.1 → sauti inayozunguka yenye chaneli 6 (ikiwa sauti asili pia ni ya kuzunguka)\n\nUnaweza kuchanganya sauti kutoka chaneli nyingi hadi chache (k.m. 5.1 → Stereo). Kuongeza chaneli hakupatikani.';

  @override
  String get audioChannelOriginal => 'Asili';

  @override
  String get audioChannelStereo => 'Stereo';

  @override
  String get audioChannelMono => 'Mono';

  @override
  String get targetBitrateLabel => 'Kasi lengwa ya biti';

  @override
  String get targetBitrateInfoTitle => 'Kasi lengwa ya biti';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → mfinyazo mkubwa, kwa programu za kutuma ujumbe\n4–8 Mbps → ubora wa kawaida hadi mzuri kwa 1080p\n12 Mbps → ubora wa juu kwa 1080p / ubora wa chini kwa 4K\n20 Mbps → ubora wa kutiririsha video za 4K\n\nGusa aikoni ya penseli ili uweke thamani yako mwenyewe (500–100000 kbps)\n\nUkitumia kasi lengwa ya biti badala ya CRF, ubora unaweza kutofautiana kati ya mandhari za video. Tumia CRF kupata ubora zaidi kwa ukubwa uleule wa faili.';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 na AV1 hutoa ubora uleule kwa takriban nusu ya kasi hizi za biti.';

  @override
  String get rateAppTitle => 'Kadiria programu';

  @override
  String get proHintTitle => 'Tumia bila matangazo';

  @override
  String get proHintBody =>
      'Lipa mara moja ili uondoe matangazo kwenye programu kabisa.';

  @override
  String get proHintLater => 'Baadaye';

  @override
  String get restoreError =>
      'Ununuzi haukuweza kurejeshwa. Play Store haipatikani kwa sasa. Jaribu tena.';

  @override
  String get restoreNoPurchases => 'Hakuna ununuzi wa awali uliopatikana.';

  @override
  String get hdrCodecSwitched =>
      'Video hii ni ya HDR. Itageuzwa kwa H.265 ili kuhifadhi rangi zake.';

  @override
  String get themeTitle => 'Mwonekano';

  @override
  String get themeSubtitle =>
      'Fuata mpangilio wa mfumo au chagua mwonekano wa mwanga au giza';

  @override
  String get themeSystem => 'Mfumo';

  @override
  String get themeLight => 'Mwanga';

  @override
  String get themeDark => 'Giza';

  @override
  String get targetBitrateEditTooltip => 'Weka kasi ya biti';

  @override
  String targetBitrateRangeHint(String range) {
    return 'Kiwango kinachoruhusiwa: $range';
  }

  @override
  String get hwEncoderTitle => 'Kisimba cha chipu (haraka)';

  @override
  String get hwEncoderSubtitle =>
      'Husimba kwa haraka zaidi, lakini kinahitaji karibu mara mbili ya kasi ya biti ili kupata ubora uleule. Hutumika tu katika hali ya Kasi ya biti.';

  @override
  String get hwEncoderHdrHint =>
      'Video hii ni ya HDR. Kisimba cha programu kitatumika ili HDR ibaki.';

  @override
  String get hwEncoderFallback =>
      'Kisimba cha chipu kimeshindwa. Ugeuzaji utaendelea kwa kutumia kisimba cha programu.';

  @override
  String hwEncoderContainerHint(String format) {
    return 'Kisimba cha chipu hakiungi mkono muundo wa $format. Ugeuzaji utatumia kisimba cha programu.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Kisimba cha chipu kimezimwa kwa sababu kinafanya kazi katika hali ya Kasi ya biti pekee.';

  @override
  String get resolutionPresetLabel => 'Chaguo lililowekwa';

  @override
  String get resolutionOriginal => 'Asili';

  @override
  String get resolutionCustom => 'Maalum';

  @override
  String get aspectRatioLabel => 'Uwiano wa picha';

  @override
  String get aspectOriginal => 'Asili';

  @override
  String get aspectCustom => 'Maalum';

  @override
  String get fitModeLabel => 'Kujaza fremu';

  @override
  String get fitPad => 'Mistari myeusi';

  @override
  String get fitCrop => 'Kata kingo';

  @override
  String get fitStretch => 'Nyosha';

  @override
  String get fitModeInfoContent =>
      'Uwiano wa picha unaolengwa unatofautiana na wa video asili.\n\nMistari myeusi → picha nzima inaonekana, mistari myeusi inajaza nafasi iliyobaki\nKata kingo → sehemu ya katikati inabaki, kingo zinakatwa\nNyosha → umbo la picha linabadilika ili ijae kwenye fremu';

  @override
  String get deleteOriginal => 'Futa video asili';

  @override
  String get originalTrashed =>
      'Video asili imehamishwa kwenye kikapu. Unaweza kuirejesha kutoka hapo.';

  @override
  String get originalTrashFailed => 'Video asili haikuweza kufutwa.';

  @override
  String get burnInSubtitlesLabel => 'Ongeza manukuu';

  @override
  String get burnInSubtitlesInfoContent =>
      'Ya kudumu: Manukuu yanakuwa sehemu ya picha ya video. Yanaonekana kwenye kila kichezaji na hayawezi kuzimwa baadaye. Yanaweza kung\'aa sana kwenye video zinazobaki katika HDR.\n\nWasha/Zima: Manukuu yanaongezwa kama mkondo tofauti unaoweza kuwashwa au kuzimwa kwenye kichezaji. Baadhi ya vichezaji havionyeshi manukuu hayo, na mara nyingi manukuu hupotea video inaposhirikiwa. Chaguo hili halipatikani kwa AVI na MPEG-TS.\n\nUnaweza kutumia mafaili ya SRT na ASS. Mitindo na nafasi za manukuu ya ASS huhifadhiwa kikamilifu ukichagua “Ya kudumu” au ukitumia mafaili ya MKV. Miundo mingine huhifadhi baadhi tu ya mitindo na haibakizi nafasi za manukuu.';

  @override
  String get subtitleModeBurnIn => 'Ya kudumu';

  @override
  String get subtitleModeTrack => 'Washa/Zima';

  @override
  String get subtitleTrackEmpty =>
      'Hakuna manukuu kwenye sehemu ya video uliyochagua.';

  @override
  String get sharedVideoBusy =>
      'Subiri ugeuzaji unaoendelea ukamilike, kisha ushiriki video tena.';

  @override
  String get burnInSubtitlesSelect => 'Chagua faili la SRT au ASS';

  @override
  String get burnInSubtitlesRemove => 'Ondoa faili la manukuu';

  @override
  String get burnInSubtitlesUnsupported => 'Chagua faili la .srt au .ass.';

  @override
  String get burnInSubtitlesInvalid =>
      'Faili hili halikuweza kusomwa au halina manukuu halali.';

  @override
  String get burnInSubtitlesMissing =>
      'Faili la manukuu halipatikani tena. Lichague upya.';

  @override
  String get subtitleTextSizeLabel => 'Ukubwa wa maandishi';

  @override
  String get subtitleTextSizeSmall => 'Mdogo';

  @override
  String get subtitleTextSizeMedium => 'Wastani';

  @override
  String get subtitleTextSizeLarge => 'Mkubwa';

  @override
  String get subtitlePositionLabel => 'Nafasi';

  @override
  String get subtitlePositionBottom => 'Chini';

  @override
  String get subtitlePositionTop => 'Juu';

  @override
  String get subtitleBackgroundTitle => 'Mandharinyuma ya kijivu';

  @override
  String batchSummary(int count, String duration) {
    return 'Video $count · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'Unaweza kufupisha video na kuongeza manukuu ukichagua video moja tu.';

  @override
  String batchUnreadable(int count) {
    return 'Baadhi ya video hazikuweza kusomwa na zimeachwa ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'Video $max za kwanza pekee ndizo zimeongezwa.';
  }

  @override
  String get batchRemoveVideo => 'Ondoa';

  @override
  String get batchAudioFolderTitle => 'Hifadhi mafaili ya sauti';

  @override
  String get batchAudioFolderContent =>
      'Chagua folda ya mafaili ya sauti. Mafaili yote ya kundi hili yatahifadhiwa humo.';

  @override
  String get batchChooseFolder => 'Chagua folda';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Video $current kati ya $total';
  }

  @override
  String get batchSkipVideo => 'Ruka video';

  @override
  String get batchCancelContent =>
      'Video ambazo zimekamilika zitabaki zimehifadhiwa.';

  @override
  String get batchStatusWaiting => 'Inasubiri';

  @override
  String get batchStatusSaved => 'Imehifadhiwa';

  @override
  String get batchStatusFailed => 'Imeshindikana';

  @override
  String get batchStatusSkipped => 'Imerukwa';

  @override
  String batchResult(int saved, int total) {
    return 'Zilizohifadhiwa: $saved kati ya $total';
  }

  @override
  String get batchDeleteOriginals => 'Futa video asili';

  @override
  String get batchOriginalsTrashed =>
      'Video asili zimehamishwa kwenye kikapu. Unaweza kuzirejesha kutoka hapo.';

  @override
  String get batchStatusNoAudio => 'Bila sauti';

  @override
  String get noAudioTrack => 'Video hii haina mkondo wa sauti.';

  @override
  String get batchNoAudioTracks =>
      'Hakuna hata video moja kati ya hizi yenye mkondo wa sauti.';

  @override
  String get welcomeTitle => 'Karibu kwenye Kigeuzi cha Video';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'Gusa “$selectButton”, chagua ubora, kisha gusa “$convertButton”. Kila hatua hufanyika kwenye simu yako. Video zako hazitumwi mtandaoni.';
  }

  @override
  String get welcomeDiscover => 'Gundua mengi zaidi';

  @override
  String get welcomeBatchTitle => 'Video kadhaa kwa mkupuo mmoja';

  @override
  String get welcomeBatchDescription =>
      'Chagua video kadhaa kwenye orodha ya video. Zitageuzwa moja baada ya nyingine kwa mipangilio ileile.';

  @override
  String get welcomeShareTitle => 'Moja kwa moja kutoka kwenye ghala';

  @override
  String get welcomeShareDescription =>
      'Kwenye ghala lako, gusa “Shiriki” kwenye video, kisha chagua “Kigeuzi cha Video”.';

  @override
  String get welcomeExpertTitle => 'Hali ya Mtaalamu';

  @override
  String get welcomeExpertDescription =>
      'Chagua kodeki, muundo, ubainifu na kasi ya biti, kisha ongeza manukuu ukipenda.';

  @override
  String get welcomeOutro => 'Furahia kugeuza video zako!';

  @override
  String get welcomeStart => 'Twende';

  @override
  String get presetLabel => 'Chaguo lililowekwa';

  @override
  String get presetDefault => 'Chaguo la msingi';

  @override
  String get presetModified => 'Chaguo lililowekwa (limebadilishwa)';

  @override
  String get presetNew => 'Weka chaguo jipya';

  @override
  String get presetSave => 'Hifadhi chaguo';

  @override
  String get presetName => 'Jina';

  @override
  String get presetSaveHint =>
      'Faili la manukuu halihifadhiwi, na chaguo la “Sehemu ya kubakiza” halihifadhiwi pia.';

  @override
  String get presetNameTaken => 'Jina hili tayari linatumika.';

  @override
  String presetOverwriteContent(String name) {
    return '“$name” tayari lipo. Ungependa kulibadilisha?';
  }

  @override
  String get presetOverwrite => 'Badilisha';

  @override
  String get presetRename => 'Badili jina la chaguo';

  @override
  String get presetDelete => 'Futa chaguo';

  @override
  String presetDeleteContent(String name) {
    return 'Ungependa kufuta chaguo lililowekwa “$name”?';
  }

  @override
  String presetSaved(String name) {
    return 'Chaguo “$name” limehifadhiwa.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'Manukuu yanakuwa sehemu ya picha ya video. Yanaonekana kwenye kila kichezaji na hayawezi kuzimwa baadaye.\n\nUnaweza kutumia mafaili ya SRT na ASS. Katika hali ya Mtaalamu, unaweza kutumia “Ukubwa wa maandishi”, “Nafasi” na “Washa/Zima”.';

  @override
  String get streamCopyLabel => 'Asili (nakili)';

  @override
  String get streamCopyInfoContent =>
      'Asili (nakili) hunakili mkondo bila kuusimba upya. Hii ni haraka sana na ubora haupungui, lakini kunakili pekee hakupunguzi ukubwa wa faili. Miundo isiyoweza kubeba kodeki hiyo imezimwa.';

  @override
  String get streamCopyVideoUse =>
      'Tumia chaguo hili ukitaka kugeuza sauti pekee na kubakiza picha kama ilivyo.';

  @override
  String get streamCopyAudioUse =>
      'Chaguo hili linafaa ukitaka kugeuza video pekee na kubakiza sauti kama ilivyo.';

  @override
  String get streamCopyVideoHint =>
      'Video inanakiliwa kama ilivyo. Ubora, ubainifu na kiwango cha fremu vinabaki kama vya video asili.';

  @override
  String streamCopyStartHint(String time) {
    return 'Video inayonakiliwa inaweza kuanza tu kwenye fremu muhimu. Itaanza kwenye $time.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return 'Muundo wa $format hauwezi kubeba manukuu unapoinakili video. Chagua muundo mwingine au ondoa manukuu.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Video zisizoweza kunakiliwa na zitakazosimbwa upya: $count';
  }
}
