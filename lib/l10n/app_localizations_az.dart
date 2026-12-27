// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Azerbaijani (`az`).
class AppLocalizationsAz extends AppLocalizations {
  AppLocalizationsAz([String locale = 'az']) : super(locale);

  @override
  String get qualityLabel => 'Keyfiyyət';

  @override
  String get quality2160pHigh => '2160p Yüksək';

  @override
  String get quality2160pMedium => '2160p Orta';

  @override
  String get quality2160pLow => '2160p Aşağı';

  @override
  String get quality2160pVeryLow => '2160p Çox aşağı';

  @override
  String get quality1440pHigh => '1440p Yüksək';

  @override
  String get quality1440pMedium => '1440p Orta';

  @override
  String get quality1440pLow => '1440p Aşağı';

  @override
  String get quality1440pVeryLow => '1440p Çox aşağı';

  @override
  String get quality1080pHigh => '1080p Yüksək';

  @override
  String get quality1080pMedium => '1080p Orta';

  @override
  String get quality1080pLow => '1080p Aşağı';

  @override
  String get quality1080pVeryLow => '1080p Çox aşağı';

  @override
  String get quality720pHigh => '720p Yüksək';

  @override
  String get quality720pMedium => '720p Orta';

  @override
  String get quality720pLow => '720p Aşağı';

  @override
  String get quality720pVeryLow => '720p Çox aşağı';

  @override
  String get quality480pHigh => '480p Yüksək';

  @override
  String get quality480pMedium => '480p Orta';

  @override
  String get quality480pLow => '480p Aşağı';

  @override
  String get quality480pVeryLow => '480p Çox aşağı';

  @override
  String get quality360pHigh => '360p Yüksək';

  @override
  String get quality360pMedium => '360p Orta';

  @override
  String get quality360pLow => '360p Aşağı';

  @override
  String get quality360pVeryLow => '360p Çox aşağı';

  @override
  String get mute => 'Səsi söndür';

  @override
  String get ok => 'OK';

  @override
  String get selectVideo => 'Video seç';

  @override
  String get videoLoading => 'Video yüklənir…';

  @override
  String get modeNormal => 'Adi';

  @override
  String get modeExpert => 'Ekspert';

  @override
  String get invalidVideoFile => 'Zəhmət olmasa, düzgün video faylı seçin.';

  @override
  String sharedVideoReadError(String button) {
    return 'Paylaşılan videonu oxumaq mümkün olmadı. Onu tətbiqdə «$button» ilə açın.';
  }

  @override
  String get fileLoadError =>
      'Videonu oxumaq mümkün olmadı. Onu cihazın daxili yaddaşına kopyalayın və yenidən cəhd edin.';

  @override
  String get errorDetails => 'Təfərrüatlar';

  @override
  String get previewNotAvailable =>
      'Önbaxış əlçatan deyil. Video yenə də çevrilə bilər.';

  @override
  String get previewNotAvailableLabel =>
      'Önbaxış əlçatan deyil\n(Təsvir ölçüsü bu cihaz üçün çox yüksəkdir)';

  @override
  String get noVideoLoaded => 'Zəhmət olmasa, əvvəlcə video yükləyin.';

  @override
  String get cancelConversionTitle => 'Çevirmə ləğv edilsin?';

  @override
  String get cancelConversionContent => 'Çevirmə gedişatı itiriləcək.';

  @override
  String get continueConversion => 'Davam et';

  @override
  String get cancel => 'Ləğv et';

  @override
  String get discardVideoTitle => 'Video silinsin?';

  @override
  String get discardVideoContent =>
      'Çevrilmiş video silinəcək və yadda saxlanılmayacaq.';

  @override
  String get keep => 'Saxla';

  @override
  String get discard => 'Sil';

  @override
  String get save => 'Yadda saxla';

  @override
  String get saveVideoDialogTitle => 'Videonu yadda saxla';

  @override
  String get savedSuccess => 'Yadda saxlanıldı!';

  @override
  String get open => 'Aç';

  @override
  String get openGallery => 'Qalereyanı aç';

  @override
  String get openVideo => 'Videonu aç';

  @override
  String get autoSaveTitle => 'Videoları qalereyada avtomatik yadda saxla';

  @override
  String get autoSaveSubtitle =>
      'Videolar çevirmədən sonra avtomatik olaraq yadda saxlanılır.';

  @override
  String get videoCodecTitle => 'Video kodeki';

  @override
  String get videoCodecSubtitle => 'Adi rejimdə çevirmələr üçün video kodeki';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC, yoxsa AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 ən yaxşı uyğunluğu təmin edir və onunla çevirmə adətən daha tez başa çatır.\n\nH.265/HEVC oxşar vizual keyfiyyətdə daha kiçik fayllar yarada bilər, lakin çevirmə daha uzun çəkir. Nəticə köhnə cihazlarda və ya tətbiqlərdə oynadılmaya bilər.\n\nAV1 kiçik fayllar üçün nəzərdə tutulmuş müasir kodekdir. Köhnə cihazlar və tətbiqlər nəticəni çox vaxt oynada bilmir.\n\nBütün kodlayıcılar tətbiqin daxilindədir və cihazda quraşdırılmış kodeklərdən asılı deyil.';

  @override
  String get saveError =>
      'Yadda saxlama xətası. Kifayət qədər yaddaş yeri olmaya bilər.';

  @override
  String get saveErrorOutOfMemory =>
      'Bu faylı yadda saxlamaq üçün kifayət qədər operativ yaddaş yoxdur. Daha qısa kliplə və ya daha aşağı keyfiyyətlə yenidən cəhd edin.';

  @override
  String get conversionDone => 'Hazırdır!';

  @override
  String conversionProgress(String percent) {
    return 'Çevrilir: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Çevirmə alınmadı: $error';
  }

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get licensesTitle => 'Lisenziyalar';

  @override
  String get licensesSubtitle => 'Bu tətbiqin açıq mənbə lisenziyaları';

  @override
  String get gplLicenseTitle => 'GPL-3.0 lisenziya mətni';

  @override
  String get sourceCodeTitle => 'Mənbə kodu (GitHub)';

  @override
  String get privacyPolicyTitle => 'Məxfilik siyasəti';

  @override
  String get adConsentTitle => 'Məxfilik ayarları';

  @override
  String get imprintTitle => 'Hüquqi bildiriş';

  @override
  String get linkOpenError => 'Keçidi açmaq mümkün olmadı.';

  @override
  String get muteTooltip => '«Səsi söndür» haqqında';

  @override
  String get muteInfoContent =>
      'Çevrilmiş videodan səsi tamamilə çıxarır.\n\nMəsələn, fon səs-küyünü silmək və ya fayl ölçüsünü azaltmaq üçün faydalıdır.';

  @override
  String estimatedSize(String size) {
    return 'Təxmini ölçü: $size MB';
  }

  @override
  String get convertButton => 'Çevir';

  @override
  String get crfLabel => 'Video keyfiyyəti (CRF)';

  @override
  String get crfInfoTitle => 'CRF — Video keyfiyyəti';

  @override
  String get crfInfoContent =>
      '18 → vizual olaraq demək olar ki, itkisiz\n23 → standart (yaxşı balans)\n28 → nəzərəçarpan keyfiyyət itkisi\n51 → ən aşağı keyfiyyət\n\nTövsiyə olunur: 18–28\n\nH.265: 28 dəyəri H.264-dəki 23 ilə müqayisədə bir qədər aşağı keyfiyyətlə xeyli kiçik fayllar verir.';

  @override
  String get crfInfoContentWideScale =>
      '25 → vizual olaraq demək olar ki, itkisiz\n30 → standart (yaxşı balans)\n38 → nəzərəçarpan keyfiyyət itkisi\n63 → ən aşağı keyfiyyət\n\nTövsiyə olunur: 25–38\n\nVP9 və AV1 0–63 şkalasından istifadə edir: eyni dəyər H.264/H.265-dəkindən fərqli keyfiyyətə uyğun gəlir.';

  @override
  String get resolutionLabel => 'Təsvir ölçüsü';

  @override
  String get resolutionInfoTitle => 'Geniş yayılmış təsvir ölçüləri';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 ×  720 — HD\n 854 ×  480 — 480p\n 640 ×  360 — 360p\n 426 ×  240 — 240p\n\nMəsləhət: Bir xananı boş buraxın = digəri proporsional olaraq hesablanacaq.';

  @override
  String get widthLabel => 'En';

  @override
  String get heightLabel => 'Hündürlük';

  @override
  String get emptyEqualsOriginal => 'Boş = Orijinal';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Saniyədə kadr sayı';

  @override
  String get fpsInfoContent =>
      'Orijinal → Videonun kadr tezliyi saxlanılır\n24       → Kino standartı\n25       → PAL/TV standartı (Avropa)\n30       → NTSC/TV, sosial media\n60       → Axıcı, oyunlar, idman';

  @override
  String get audioBitrateLabel => 'Səs bitreyti';

  @override
  String get silent => 'Səssiz';

  @override
  String get audioBitrateInfoContent =>
      'Səssiz   → səs yoxdur\n64 kbps  → danışıq, podkastlar\n96 kbps  → yaxşı danışıq keyfiyyəti\n128 kbps → standart musiqi\n192 kbps → yüksək səs keyfiyyəti\n320 kbps → maksimum MP3 keyfiyyəti';

  @override
  String get audioCodecLabel => 'Səs kodeki';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → ən yaxşı uyğunluq və adətən daha sürətli kodlaşdırma\nH.265 → oxşar keyfiyyətdə daha kiçik fayllar, daha yavaş kodlaşdırma\nVP9 → WebM və MKV üçün səmərəli açıq kodek, daha yavaş proqram kodlaşdırması\nAV1 → kiçik fayllar üçün müasir kodek, yalnız proqram kodlaşdırması\nXvid → AVI və köhnə pleyerlər üçün köhnə MPEG-4 kodeki\n\nAşağıdakı çıxış formatları seçilmiş video və səs kodeklərinə uyğun olaraq aktivləşdirilir.';

  @override
  String get xvidLegacyLabel => 'Xvid (köhnə)';

  @override
  String get av1SlowHint =>
      'AV1 yalnız proqram kodlaşdırmasından istifadə edir və H.264/H.265-dən xeyli yavaşdır.';

  @override
  String get av1HighResHint =>
      '720p-dən yüksək təsvir ölçüləri üçün əvvəlcə ölçünü azaltmağı düşünün.';

  @override
  String get audioCodecInfoContent =>
      'AAC → MP4 üçün standart, ən yaxşı uyğunluq\nMP3 → geniş yayılmış köhnə kodek\nOpus → müasir və səmərəli, WebM və MKV üçün ideal\nAC3 → Dolby Digital, yalnız ətraf səs mənbələri üçün görünür (≥ 3 kanal)\nVorbis → WebM və MKV üçün açıq kodek\n\nUyğun olmayan çıxış formatları avtomatik olaraq deaktiv edilir.';

  @override
  String get outputFormatLabel => 'Çıxış formatı';

  @override
  String get outputFormatInfoContent =>
      'MP4 → universal, ən yaxşı uyğunluq\nMKV → təklif olunan bütün kodeklər üçün çevik konteyner\nMOV → Apple/QuickTime iş axınları\nAVI → Xvid ilə köhnə format\nMPEG-TS → TV və yayım üçün transport axını\nWebM → VP9 və Opus və ya Vorbis ilə müasir veb formatı\n\nUyğun olmayan formatlar solğun görünür. Onlardan birini seçdikdə standart video kodeki və lazım gələrsə, uyğun səs kodeki avtomatik tətbiq olunur.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '$videoCodec + $audioCodec bu formatlarda dəstəklənir: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'Çıxış formatı dəyişdirildi: $format.';
  }

  @override
  String get orig => 'Orijinal';

  @override
  String get resolutionExplainTitle => 'Təsvir ölçüləri nə deməkdir?';

  @override
  String get resolutionExplainContent =>
      '360p  (640×360)   → çox kiçik fayl,\nməs. WhatsApp üçün\n\n480p  (854×480)   → Standart təsvir ölçüsü (SD)\n\n720p  (1280×720)  → HD, mobil cihazlar üçün uyğundur\n\n1080p (1920×1080) → Full HD,\n                    YouTube və TV üçün standart\n\nYüksək/Orta/Aşağı eyni təsvir ölçüsündə keyfiyyəti göstərir — daha yüksək = daha böyük fayl.';

  @override
  String get resolutionTooltip => 'Təsvir ölçüləri haqqında';

  @override
  String get trimArea => 'Kəsmə aralığı';

  @override
  String trimStartLabel(String time) {
    return 'Başlanğıc: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Son: $time';
  }

  @override
  String get trimStartHere => 'Başlanğıcı buraya qoy';

  @override
  String get trimEndHere => 'Sonu buraya qoy';

  @override
  String get trimNudgeEarlier => '0,1 s əvvəl';

  @override
  String get trimNudgeLater => '0,1 s sonra';

  @override
  String get adLoading => 'Reklam yüklənir…';

  @override
  String get convertedPrefix => 'çevrilmiş_';

  @override
  String get removeAdsTitle => 'Reklamları sil';

  @override
  String removeAdsSubtitle(String price) {
    return 'Birdəfəlik alış – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Reklamsız ✓';

  @override
  String get removeAdsActiveSubtitle => 'Dəstəyiniz üçün təşəkkür edirik!';

  @override
  String get restorePurchasesTitle => 'Alışı bərpa et';

  @override
  String get purchaseButton => 'Al';

  @override
  String get purchaseError =>
      'Alış baş tutmadı. Zəhmət olmasa, yenidən cəhd edin.';

  @override
  String get purchaseSuccess => 'Təşəkkürlər! Reklamlar söndürüldü.';

  @override
  String get appName => 'Video çevirici';

  @override
  String get audioOnly => 'Yalnız səs';

  @override
  String get audioOnlyTooltip => '«Yalnız səs» haqqında';

  @override
  String get audioOnlyInfoContent =>
      'Videodan yalnız səs cığırını çıxarır — təsvirsiz.\n\nAdi rejim: 192 kbps MP3.\nEkspert rejimi: Səs ayarlarından seçilmiş kodek və bitreyt.\n\nMəsələn, videolardan musiqi və ya podkastları yadda saxlamaq üçün faydalıdır.';

  @override
  String get aspectLocked => 'Tərəf nisbəti kilidlidir';

  @override
  String get aspectUnlocked => 'Tərəf nisbəti sərbəstdir';

  @override
  String get cpuWarningTitle => 'Böyük fayl';

  @override
  String get cpuWarningContent =>
      'Bu video 5 dəqiqədən uzundur. Köhnə cihazlarda çevirmə yüksək prosessor yükünə səbəb ola bilər — bu normaldır.\n\nTelefonunuzu kənara qoya bilərsiniz; tətbiq arxa fonda işləməyə davam edəcək.';

  @override
  String get cpuWarningCheckbox => 'Bir daha göstərmə';

  @override
  String get storageWarningTitle => 'Yaddaşda kifayət qədər boş yer yoxdur';

  @override
  String storageWarningContent(String available, String required) {
    return 'Cihazınızda yalnız $available MB boş yer var. Çevirmə üçün təxminən $required MB lazımdır. Zəhmət olmasa, əvvəlcə bir az yer boşaldın.';
  }

  @override
  String get feedbackTitle => 'Rəy və dəstək';

  @override
  String get feedbackSubtitle => 'Xəta bildirin, təklif və ya rəy göndərin';

  @override
  String get feedbackCategoryLabel => 'Kateqoriya';

  @override
  String get feedbackCategoryBug => 'Xəta bildir';

  @override
  String get feedbackCategoryFeature => 'Funksiya təklifi';

  @override
  String get feedbackCategoryFeedback => 'Ümumi rəy';

  @override
  String get feedbackMessageHint => 'Məsələni təsvir edin…';

  @override
  String get feedbackSendButton => 'Göndər';

  @override
  String get notificationPermissionTitle => 'Arxa fonda çevirmə';

  @override
  String get notificationPermissionContent =>
      'Başqa tətbiqlərdən istifadə edərkən çevirmənin davam etməsi üçün bildirişlərə icazə verin. Bu icazə olmadan tətbiq açıq qalmalıdır.';

  @override
  String get notificationPermissionNotNow => 'İndi yox';

  @override
  String get notificationPermissionAllow => 'İcazə ver';

  @override
  String get notificationPermissionDenied =>
      'Arxa fonda çevirmək üçün Ayarlar bölməsində bildirişləri aktivləşdirin.';

  @override
  String get notificationPermissionOpenSettings => 'Ayarlar';

  @override
  String get backButton => 'Geri';

  @override
  String get appSettingsTitle => 'Tətbiq ayarları';

  @override
  String get appSettingsSubtitle =>
      'Avtomatik yadda saxlama və məxfilik ayarları';

  @override
  String get openSourceTitle => 'Açıq mənbə';

  @override
  String get openSourceSubtitle => 'Lisenziyalar və mənbə kodu';

  @override
  String get openSourceLicensesTitle => 'Açıq mənbə lisenziyaları';

  @override
  String get legalSectionTitle => 'Hüquqi məlumat';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Kodlaşdırma rejimi';

  @override
  String get encodingModeCrf => 'Keyfiyyət (CRF)';

  @override
  String get encodingModeBitrate => 'Bitreyt';

  @override
  String get audioTrackLabel => 'Səs cığırı';

  @override
  String get audioTrackAll => 'Bütün səs cığırları';

  @override
  String get audioTrackDefault => 'Standart cığır';

  @override
  String get audioTrackInfoContent =>
      'Bəzi videolarda bir neçə səs cığırı olur, məsələn, müxtəlif dillərdə. Hansının saxlanacağını seçin.\n\nBütün səs cığırlarını saxlasanız, fayl böyüyür. Onlar arasında yalnız bunu dəstəkləyən pleyerlərdə keçid edə bilərsiniz.\n\nÖnbaxış başqa səs cığırını oxuda bilər.';

  @override
  String get audioChannelsLabel => 'Səs kanalları';

  @override
  String get audioChannelsInfoContent =>
      'Orijinal → mənbənin kanal düzülüşü saxlanılır\nStereo → 2.0 (lazım gələrsə, kanal sayı azaldılır)\nMono → 1 kanal (ən kiçik fayl)\n5.1 → 6 kanallı ətraf səs (yalnız ətraf səs mənbələri üçün)\n\nKanal sayını azaltmaq mümkündür (məs. 5.1 → Stereo). Kanal sayını artırmaq seçimi yoxdur.';

  @override
  String get audioChannelOriginal => 'Orijinal';

  @override
  String get audioChannelStereo => 'Stereo';

  @override
  String get audioChannelMono => 'Mono';

  @override
  String get targetBitrateLabel => 'Hədəf bitreyt';

  @override
  String get targetBitrateInfoTitle => 'Hədəf bitreyt';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → güclü sıxılma, mesajlaşma tətbiqləri\n4–8 Mbps → 1080p üçün standart/yaxşı keyfiyyət\n12 Mbps → 1080p üçün yüksək / 4K üçün aşağı keyfiyyət\n20 Mbps → 4K yayım keyfiyyəti\n\nXüsusi dəyər: qələm işarəsindən istifadə edin (500–100000 kbps)\n\nCRF-dən fərqli olaraq, keyfiyyət səhnədən asılı olaraq dəyişə bilər. Eyni fayl ölçüsündə daha yaxşı nəticə üçün CRF-dən istifadə edin.';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 və AV1 bu bitreytlərin təxminən yarısı ilə eyni keyfiyyətə çatır.';

  @override
  String get rateAppTitle => 'Tətbiqi qiymətləndir';

  @override
  String get proHintTitle => 'Reklamsız istifadə edin';

  @override
  String get proHintBody =>
      'Birdəfəlik alışla reklamları tətbiqdən həmişəlik silə bilərsiniz.';

  @override
  String get proHintLater => 'Sonra';

  @override
  String get restoreError =>
      'Alışları bərpa etmək mümkün olmadı. Play Store hazırda əlçatan deyil — zəhmət olmasa, yenidən cəhd edin.';

  @override
  String get restoreNoPurchases => 'Əvvəlki alış tapılmadı.';

  @override
  String get hdrCodecSwitched =>
      'HDR video aşkarlandı — rənglərin qorunması üçün bu videoda H.265 istifadə olunur.';

  @override
  String get themeTitle => 'Görünüş';

  @override
  String get themeSubtitle =>
      'Sistem mövzusunu tətbiq edin, yaxud açıq və ya tünd mövzu seçin';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Açıq';

  @override
  String get themeDark => 'Tünd';

  @override
  String get targetBitrateEditTooltip => 'Bitreyt daxil edin';

  @override
  String targetBitrateRangeHint(String range) {
    return 'İcazə verilən aralıq: $range';
  }

  @override
  String get hwEncoderTitle => 'Aparat kodlayıcısı (sürətli)';

  @override
  String get hwEncoderSubtitle =>
      'Xeyli sürətlidir, lakin eyni keyfiyyət üçün təxminən ikiqat bitreyt tələb edir. Yalnız bitreyt rejimində.';

  @override
  String get hwEncoderHdrHint =>
      'HDR video — HDR-in qorunması üçün proqram kodlayıcısı ilə çevriləcək.';

  @override
  String get hwEncoderFallback =>
      'Aparat kodlayıcısı işləmədi — əvəzində proqram kodlayıcısı ilə çevrilir.';

  @override
  String hwEncoderContainerHint(String format) {
    return '$format aparat kodlayıcısı tərəfindən dəstəklənmir — bu format proqram kodlayıcısı ilə çevriləcək.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Aparat kodlayıcısı söndürüldü — o, yalnız bitreyt rejimini dəstəkləyir.';

  @override
  String get resolutionPresetLabel => 'Şablon';

  @override
  String get resolutionOriginal => 'Orijinal';

  @override
  String get resolutionCustom => 'Xüsusi';

  @override
  String get aspectRatioLabel => 'Tərəf nisbəti';

  @override
  String get aspectOriginal => 'Orijinal';

  @override
  String get aspectCustom => 'Xüsusi';

  @override
  String get fitModeLabel => 'Uyğunlaşdırma';

  @override
  String get fitPad => 'Zolaqlar';

  @override
  String get fitCrop => 'Qırpma';

  @override
  String get fitStretch => 'Dartma';

  @override
  String get fitModeInfoContent =>
      'Seçilmiş tərəf nisbəti videonun orijinal nisbətindən fərqlidir.\n\nZolaqlar → təsvir bütöv qalır, boş sahələr qara zolaqlarla doldurulur\nQırpma → təsvirin mərkəzi saxlanılır, kənarları kəsilir\nDartma → kadrı doldurmaq üçün təsvir dartılır və nisbətləri dəyişir';

  @override
  String get deleteOriginal => 'Orijinalı sil';

  @override
  String get originalTrashed =>
      'Orijinal zibil qutusuna köçürüldü — onu oradan bərpa edə bilərsiniz.';

  @override
  String get originalTrashFailed => 'Orijinalı silmək mümkün olmadı.';

  @override
  String get burnInSubtitlesLabel => 'Alt yazı əlavə et';

  @override
  String get burnInSubtitlesInfoContent =>
      'Daimi: Alt yazılar video təsvirinin üzərinə çəkilir. Onlar hər pleyerdə görünür və sonradan söndürülə bilməz. HDR qorunarsa, alt yazılar çox parlaq görünə bilər.\n\nAç/söndür: Alt yazılar pleyerdə açılıb-söndürülə bilən ayrıca cığır kimi əlavə olunur. Bəzi pleyerlər onları göstərmir və video paylaşıldıqda alt yazılar çox vaxt itir. AVI və MPEG-TS üçün əlçatan deyil.\n\nSRT və ASS fayllarını dəstəkləyir. ASS tərtibatı və mövqeləri «Daimi» rejimdə və MKV fayllarında tam qorunur. Digər formatlar tərtibatın yalnız bir hissəsini saxlayır və mövqeləri qorumur.';

  @override
  String get subtitleModeBurnIn => 'Daimi';

  @override
  String get subtitleModeTrack => 'Aç/söndür';

  @override
  String get subtitleTrackEmpty =>
      'Videonun seçilmiş hissəsində alt yazı yoxdur.';

  @override
  String get sharedVideoBusy =>
      'Zəhmət olmasa, əvvəlcə cari çevirməni tamamlayın, sonra videonu yenidən paylaşın.';

  @override
  String get burnInSubtitlesSelect => 'SRT və ya ASS faylı seç';

  @override
  String get burnInSubtitlesRemove => 'Alt yazı faylını çıxar';

  @override
  String get burnInSubtitlesUnsupported =>
      'Zəhmət olmasa, .srt və ya .ass faylı seçin.';

  @override
  String get burnInSubtitlesInvalid =>
      'Bu alt yazı faylını oxumaq mümkün olmadı və ya daxilində etibarlı alt yazı yoxdur.';

  @override
  String get burnInSubtitlesMissing =>
      'Alt yazı faylı artıq əlçatan deyil. Zəhmət olmasa, yenidən seçin.';

  @override
  String get subtitleTextSizeLabel => 'Mətn ölçüsü';

  @override
  String get subtitleTextSizeSmall => 'Kiçik';

  @override
  String get subtitleTextSizeMedium => 'Orta';

  @override
  String get subtitleTextSizeLarge => 'Böyük';

  @override
  String get subtitlePositionLabel => 'Mövqe';

  @override
  String get subtitlePositionBottom => 'Aşağı';

  @override
  String get subtitlePositionTop => 'Yuxarı';

  @override
  String get subtitleBackgroundTitle => 'Boz fon';

  @override
  String batchSummary(int count, String duration) {
    return '$count video · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'Kəsmə və alt yazılar yalnız tək video üçün əlçatandır.';

  @override
  String batchUnreadable(int count) {
    return 'Bəzi videoları oxumaq mümkün olmadı və onlar çıxarıldı ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'Yalnız ilk $max video əlavə edildi.';
  }

  @override
  String get batchRemoveVideo => 'Çıxar';

  @override
  String get batchAudioFolderTitle => 'Səs fayllarını yadda saxla';

  @override
  String get batchAudioFolderContent =>
      'Səs faylları üçün qovluq seçin. Bu topludakı bütün fayllar orada yadda saxlanılacaq.';

  @override
  String get batchChooseFolder => 'Qovluq seç';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Video $current / $total';
  }

  @override
  String get batchSkipVideo => 'Videonu ötür';

  @override
  String get batchCancelContent =>
      'Artıq çevrilmiş və yadda saxlanmış videolar silinməyəcək.';

  @override
  String get batchStatusWaiting => 'Gözləyir';

  @override
  String get batchStatusSaved => 'Saxlanıldı';

  @override
  String get batchStatusFailed => 'Alınmadı';

  @override
  String get batchStatusSkipped => 'Ötürüldü';

  @override
  String batchResult(int saved, int total) {
    return '$saved / $total saxlanıldı';
  }

  @override
  String get batchDeleteOriginals => 'Orijinalları sil';

  @override
  String get batchOriginalsTrashed =>
      'Orijinallar zibil qutusuna köçürüldü — onları oradan bərpa edə bilərsiniz.';

  @override
  String get batchStatusNoAudio => 'Səs yoxdur';

  @override
  String get noAudioTrack => 'Bu videoda səs cığırı yoxdur.';

  @override
  String get batchNoAudioTracks =>
      'Bu videoların heç birində səs cığırı yoxdur.';

  @override
  String get welcomeTitle => 'Video çeviriciyə xoş gəlmisiniz';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return '«$selectButton» düyməsinə toxunun, keyfiyyət seçin, sonra isə «$convertButton» düyməsinə toxunun. Hər şey birbaşa telefonunuzda baş verir, videolarınız heç yerə yüklənmir.';
  }

  @override
  String get welcomeDiscover => 'Daha çoxunu kəşf edin';

  @override
  String get welcomeBatchTitle => 'Eyni anda bir neçə video';

  @override
  String get welcomeBatchDescription =>
      'Seçim pəncərəsində bir neçə video seçin. Onlar eyni ayarlarla ardıcıl çevrilir.';

  @override
  String get welcomeShareTitle => 'Birbaşa qalereyanızdan';

  @override
  String get welcomeShareDescription =>
      'Qalereyanızda video üçün «Paylaş» düyməsinə toxunun və «Video çevirici» tətbiqini seçin.';

  @override
  String get welcomeExpertTitle => 'Ekspert rejimi';

  @override
  String get welcomeExpertDescription =>
      'Kodek, format, təsvir ölçüsü və bitreyti özünüz seçin, həmçinin alt yazılar əlavə edin.';

  @override
  String get welcomeOutro => 'Uğurlu çevirmələr!';

  @override
  String get welcomeStart => 'Başlayaq';

  @override
  String get presetLabel => 'Şablon';

  @override
  String get presetDefault => 'Standart';

  @override
  String get presetModified => 'Şablon (dəyişdirilib)';

  @override
  String get presetNew => 'Yeni şablon';

  @override
  String get presetSave => 'Şablonu yadda saxla';

  @override
  String get presetName => 'Ad';

  @override
  String get presetSaveHint =>
      'Alt yazı faylı və kəsmə aralığı yadda saxlanılmır.';

  @override
  String get presetNameTaken => 'Bu ad artıq istifadə olunur.';

  @override
  String presetOverwriteContent(String name) {
    return '«$name» artıq mövcuddur. Üzərinə yazılsın?';
  }

  @override
  String get presetOverwrite => 'Üzərinə yaz';

  @override
  String get presetRename => 'Şablonun adını dəyiş';

  @override
  String get presetDelete => 'Şablonu sil';

  @override
  String presetDeleteContent(String name) {
    return '«$name» şablonu silinsin?';
  }

  @override
  String presetSaved(String name) {
    return '«$name» şablonu yadda saxlanıldı.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'Alt yazılar təsvirin üzərinə həmişəlik yerləşdirilir. Onlar hər pleyerdə görünür və sonradan söndürülə bilməz.\n\nSRT və ASS fayllarını dəstəkləyir. «Mətn ölçüsü», «Mövqe» və «Aç/söndür» seçimləri Ekspert rejimində əlçatandır.';

  @override
  String get streamCopyLabel => 'Orijinal (kopya)';

  @override
  String get streamCopyInfoContent =>
      'Orijinal (kopya) cığırı yenidən kodlaşdırmadan olduğu kimi saxlayır. Bu üsul çox sürətlidir və keyfiyyət itkisi olmur, lakin faylın ölçüsü də azalmır. Kodeki dəstəkləməyən formatlar deaktiv edilir.';

  @override
  String get streamCopyVideoUse =>
      'Yalnız səsi çevirmək və təsviri dəyişməz saxlamaq istəyirsinizsə faydalıdır.';

  @override
  String get streamCopyAudioUse =>
      'Yalnız videonu çevirmək və səsi dəyişməz saxlamaq istəyirsinizsə tövsiyə olunur.';

  @override
  String get streamCopyVideoHint =>
      'Video dəyişdirilmədən kopyalanır. Keyfiyyət, təsvir ölçüsü və kadr tezliyi orijinaldakı kimi qalır.';

  @override
  String streamCopyStartHint(String time) {
    return 'Kopyalanmış video yalnız açar kadrdan başlaya bilər. $time nöqtəsindən başlayacaq.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return 'Video kopyalandıqda $format alt yazıları saxlaya bilmir. Başqa format seçin və ya alt yazıları çıxarın.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Kopyalana bilməyən və yenidən kodlaşdırılacaq videolar: $count';
  }
}
