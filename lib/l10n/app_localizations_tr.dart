// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get qualityLabel => 'Kalite';

  @override
  String get quality2160pHigh => '2160p Yüksek';

  @override
  String get quality2160pMedium => '2160p Orta';

  @override
  String get quality2160pLow => '2160p Düşük';

  @override
  String get quality2160pVeryLow => '2160p Çok Düşük';

  @override
  String get quality1440pHigh => '1440p Yüksek';

  @override
  String get quality1440pMedium => '1440p Orta';

  @override
  String get quality1440pLow => '1440p Düşük';

  @override
  String get quality1440pVeryLow => '1440p Çok Düşük';

  @override
  String get quality1080pHigh => '1080p Yüksek';

  @override
  String get quality1080pMedium => '1080p Orta';

  @override
  String get quality1080pLow => '1080p Düşük';

  @override
  String get quality1080pVeryLow => '1080p Çok Düşük';

  @override
  String get quality720pHigh => '720p Yüksek';

  @override
  String get quality720pMedium => '720p Orta';

  @override
  String get quality720pLow => '720p Düşük';

  @override
  String get quality720pVeryLow => '720p Çok Düşük';

  @override
  String get quality480pHigh => '480p Yüksek';

  @override
  String get quality480pMedium => '480p Orta';

  @override
  String get quality480pLow => '480p Düşük';

  @override
  String get quality480pVeryLow => '480p Çok Düşük';

  @override
  String get quality360pHigh => '360p Yüksek';

  @override
  String get quality360pMedium => '360p Orta';

  @override
  String get quality360pLow => '360p Düşük';

  @override
  String get quality360pVeryLow => '360p Çok Düşük';

  @override
  String get mute => 'Sesi Kapat';

  @override
  String get ok => 'Tamam';

  @override
  String get selectVideo => 'Video seç';

  @override
  String get videoLoading => 'Video yükleniyor…';

  @override
  String get modeNormal => 'Normal';

  @override
  String get modeExpert => 'Uzman';

  @override
  String get invalidVideoFile => 'Lütfen geçerli bir video dosyası seçin.';

  @override
  String sharedVideoReadError(String button) {
    return 'Paylaşılan video okunamadı. Uygulamada “$button” ile açın.';
  }

  @override
  String get fileLoadError =>
      'Video okunamadı. Dahili depolamaya kopyalayıp tekrar deneyin.';

  @override
  String get errorDetails => 'Ayrıntılar';

  @override
  String get previewNotAvailable =>
      'Önizleme mevcut değil. Video yine de dönüştürülebilir.';

  @override
  String get previewNotAvailableLabel =>
      'Önizleme mevcut değil\n(Bu cihaz için çözünürlük çok yüksek)';

  @override
  String get noVideoLoaded => 'Lütfen önce bir video yükleyin.';

  @override
  String get cancelConversionTitle =>
      'Dönüştürmeyi iptal etmek istiyor musunuz?';

  @override
  String get cancelConversionContent =>
      'Şu ana kadar yapılan işlemler kaybolacaktır.';

  @override
  String get continueConversion => 'Devam et';

  @override
  String get cancel => 'İptal';

  @override
  String get discardVideoTitle => 'Videoyu silmek istiyor musunuz?';

  @override
  String get discardVideoContent =>
      'Dönüştürülen video silinecek ve kaydedilmeyecektir.';

  @override
  String get keep => 'Sakla';

  @override
  String get discard => 'Sil';

  @override
  String get save => 'Kaydet';

  @override
  String get saveVideoDialogTitle => 'Videoyu kaydet';

  @override
  String get savedSuccess => 'Kaydedildi!';

  @override
  String get open => 'Aç';

  @override
  String get openGallery => 'Galeriyi aç';

  @override
  String get openVideo => 'Videoyu aç';

  @override
  String get autoSaveTitle => 'Videoları galeriye otomatik olarak kaydet';

  @override
  String get autoSaveSubtitle =>
      'Videolar dönüştürüldükten sonra otomatik olarak kaydedilir.';

  @override
  String get videoCodecTitle => 'Video kodeği';

  @override
  String get videoCodecSubtitle =>
      'Normal moddaki dönüştürmeler için video kodeği';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC veya AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 en iyi uyumluluğu sunar ve genellikle daha hızlı dönüştürülür.\n\nH.265/HEVC, benzer görüntü kalitesinde daha küçük dosyalar oluşturabilir ancak dönüştürme daha uzun sürer. Eski cihazlar veya uygulamalar sonucu oynatamayabilir.\n\nAV1, küçük dosyalar için tasarlanmış modern bir kodektir. Eski cihazlar ve uygulamalar sonucu çoğu zaman oynatamaz.\n\nTüm kodlayıcılar uygulamaya dahildir ve cihazda yüklü kodeklere bağlı değildir.';

  @override
  String get saveError =>
      'Kaydetme hatası. Yeterli depolama alanı olmayabilir.';

  @override
  String get saveErrorOutOfMemory =>
      'Bu dosyayı kaydetmek için yeterli bellek yok. Daha kısa bir klip veya daha düşük kalite deneyin.';

  @override
  String get conversionDone => 'Tamam!';

  @override
  String conversionProgress(String percent) {
    return 'Dönüştürme: %$percent';
  }

  @override
  String conversionFailed(String error) {
    return 'Dönüştürme başarısız: $error';
  }

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get licensesTitle => 'Lisanslar';

  @override
  String get licensesSubtitle => 'Bu uygulamanın açık kaynak lisansları';

  @override
  String get gplLicenseTitle => 'GPL-3.0 Lisans Metni';

  @override
  String get sourceCodeTitle => 'Kaynak Kodu (GitHub)';

  @override
  String get privacyPolicyTitle => 'Gizlilik Politikası';

  @override
  String get adConsentTitle => 'Gizlilik Ayarları';

  @override
  String get imprintTitle => 'Yasal Uyarı';

  @override
  String get linkOpenError => 'Bağlantı açılamadı.';

  @override
  String get muteTooltip => 'Sessize alma hakkında';

  @override
  String get muteInfoContent =>
      'Dönüştürülen videodan sesi tamamen kaldırır.\n\nÖrneğin arka plan seslerini kaldırmak veya dosya boyutunu küçültmek için kullanışlıdır.';

  @override
  String estimatedSize(String size) {
    return 'Tahmini boyut: $size MB';
  }

  @override
  String get convertButton => 'Dönüştür';

  @override
  String get crfLabel => 'Video kalitesi (CRF)';

  @override
  String get crfInfoTitle => 'CRF — Video kalitesi';

  @override
  String get crfInfoContent =>
      '18 → görsel olarak neredeyse kayıpsız\n23 → Standart (iyi denge)\n28 → gözle görülür kalite kaybı\n51 → en düşük kalite\n\nÖneri: 18–28\n\nH.265: 28 değeri, 23 değerindeki H.264\'e göre biraz daha düşük kaliteyle çok daha küçük dosyalar verir.';

  @override
  String get crfInfoContentWideScale =>
      '25 → görsel olarak neredeyse kayıpsız\n30 → Standart (iyi denge)\n38 → gözle görülür kalite kaybı\n63 → en düşük kalite\n\nÖneri: 25–38\n\nVP9 ve AV1 0–63 ölçeğini kullanır: aynı sayı H.264/H.265’tekinden farklı bir kalite anlamına gelir.';

  @override
  String get resolutionLabel => 'Çözünürlük';

  @override
  String get resolutionInfoTitle => 'Yaygın çözünürlükler';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 × 720 — HD\n 854 × 480 — 480p\n 640 × 360 — 360p\n 426 × 240 — 240p\n\nİpucu: Bir alanı boş bırakın = diğeri orantılı olarak hesaplanır.';

  @override
  String get widthLabel => 'Genişlik';

  @override
  String get heightLabel => 'Yükseklik';

  @override
  String get emptyEqualsOriginal => 'Boş = Orijinal';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Saniye Başına Kare Sayısı';

  @override
  String get fpsInfoContent =>
      'Orig → Kaynak videonun FPS\'sini koru\n24 → Sinema standardı\n25 → PAL/TV standardı (Avrupa)\n30 → NTSC/TV, Sosyal Medya\n60 → Akıcı, Oyun, Spor';

  @override
  String get audioBitrateLabel => 'Ses Bit Hızı';

  @override
  String get silent => 'Sessiz';

  @override
  String get audioBitrateInfoContent =>
      'Sessiz → ses yok\n64 kbps → konuşma, podcast\'ler\n96 kbps → iyi konuşma kalitesi\n128 kbps → standart müzik\n192 kbps → yüksek ses kalitesi\n320 kbps → maksimum MP3 kalitesi';

  @override
  String get audioCodecLabel => 'Ses kodeği';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → en iyi uyumluluk ve genellikle daha hızlı kodlama\nH.265 → benzer kalitede daha küçük dosyalar, daha yavaş kodlama\nVP9 → WebM ve MKV için verimli açık kodek, yazılımsal kodlama daha yavaş\nAV1 → küçük dosyalar için modern kodek, yalnızca yazılımsal kodlama\nXvid → AVI ve eski oynatıcılar için eski MPEG-4 kodeği\n\nKullanılabilir çıkış formatları seçilen video ve ses kodeklerine bağlıdır.';

  @override
  String get xvidLegacyLabel => 'Xvid (eski)';

  @override
  String get av1SlowHint =>
      'AV1 yalnızca yazılımla kodlanır ve H.264/H.265\'ten çok daha yavaştır.';

  @override
  String get av1HighResHint =>
      '720p üzerinde önce çözünürlüğü düşürmek daha iyidir.';

  @override
  String get audioCodecInfoContent =>
      'AAC → MP4 için standart, en iyi uyumluluk\nMP3 → yaygın kullanılan eski kodek\nOpus → modern ve verimli, WebM ve MKV için ideal\nAC3 → Dolby Digital, yalnızca surround kaynaklar için (≥ 3 kanal)\nVorbis → WebM ve MKV için açık kodek\n\nUyumsuz çıkış formatları otomatik olarak devre dışı bırakılır.';

  @override
  String get outputFormatLabel => 'Çıkış Formatı';

  @override
  String get outputFormatInfoContent =>
      'MP4 → evrensel, en iyi uyumluluk\nMKV → sunulan tüm kodekler için esnek kapsayıcı\nMOV → Apple/QuickTime iş akışları\nAVI → Xvid kullanan eski format\nMPEG-TS → TV ve akış için aktarım akışı\nWebM → VP9 ile Opus veya Vorbis kullanan modern web formatı\n\nUyumsuz formatlar soluk gösterilir. Seçildiğinde varsayılan video kodeği ve gerekirse uyumlu bir ses kodeği otomatik olarak ayarlanır.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '$videoCodec + $audioCodec şunlar tarafından desteklenir: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'Çıkış formatı $format olarak değiştirildi.';
  }

  @override
  String get orig => 'Orig';

  @override
  String get resolutionExplainTitle => 'Çözünürlükler ne anlama geliyor?';

  @override
  String get resolutionExplainContent =>
      '360p (640×360) → çok küçük dosya,\nörneğin WhatsApp için\n\n480p (854×480) → Standart Çözünürlük (SD)\n\n720p (1280×720) → HD, mobil cihazlar için uygun\n\n1080p (1920×1080) → Full HD,\nYouTube ve TV için standart\n\nYüksek/Orta/Düşük, aynı çözünürlükte kaliteyi tanımlar — daha yüksek = daha büyük dosya.';

  @override
  String get resolutionTooltip => 'Çözünürlükler hakkında açıklama';

  @override
  String get trimArea => 'Kesme aralığı';

  @override
  String trimStartLabel(String time) {
    return 'Başlangıç: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Bitiş: $time';
  }

  @override
  String get trimStartHere => 'Burada başla';

  @override
  String get trimEndHere => 'Burada bitir';

  @override
  String get trimNudgeEarlier => '0,1 sn önce';

  @override
  String get trimNudgeLater => '0,1 sn sonra';

  @override
  String get adLoading => 'Reklam yükleniyor…';

  @override
  String get convertedPrefix => 'dönüştürülmüş_';

  @override
  String get removeAdsTitle => 'Reklamları kaldır';

  @override
  String removeAdsSubtitle(String price) {
    return 'Tek seferlik satın alma – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Reklamsız ✓';

  @override
  String get removeAdsActiveSubtitle => 'Desteğiniz için teşekkürler!';

  @override
  String get restorePurchasesTitle => 'Satın almayı geri yükle';

  @override
  String get purchaseButton => 'Satın al';

  @override
  String get purchaseError =>
      'Satın alma işlemi başarısız. Lütfen tekrar deneyin.';

  @override
  String get purchaseSuccess => 'Teşekkürler! Reklamlar devre dışı bırakıldı.';

  @override
  String get appName => 'Video Dönüştürücü';

  @override
  String get audioOnly => 'Sadece Ses';

  @override
  String get audioOnlyTooltip => 'Sadece Ses Açıklaması';

  @override
  String get audioOnlyInfoContent =>
      'Videodan sadece ses parçasını çıkarır – görüntü yok.\n\nNormal Mod: 192 kbps MP3.\nUzman Mod: Ses ayarlarından kodek ve bit hızı.\n\nÖrneğin videolardan müzik veya podcast\'leri kaydetmek için kullanışlıdır.';

  @override
  String get aspectLocked => 'En boy oranı kilitli';

  @override
  String get aspectUnlocked => 'En boy oranı serbest';

  @override
  String get cpuWarningTitle => 'Büyük dosya';

  @override
  String get cpuWarningContent =>
      'Bu video 5 dakikadan uzun. Eski cihazlarda dönüştürme işlemi işlemci yükünü artırabilir – bu normaldir.\n\nTelefonu bir kenara bırakabilirsiniz, uygulama arka planda çalışmaya devam eder.';

  @override
  String get cpuWarningCheckbox => 'Bir daha gösterme';

  @override
  String get storageWarningTitle => 'Yeterli depolama alanı yok';

  @override
  String storageWarningContent(String available, String required) {
    return 'Cihazınızda sadece $available MB boş alan kaldı. Dönüştürme işlemi için yaklaşık $required MB gereklidir. Lütfen önce depolama alanını boşaltın.';
  }

  @override
  String get feedbackTitle => 'Geri Bildirim & Destek';

  @override
  String get feedbackSubtitle =>
      'Hatalar, iyileştirmeler veya geri bildirim gönder';

  @override
  String get feedbackCategoryLabel => 'Kategori';

  @override
  String get feedbackCategoryBug => 'Hata bildir';

  @override
  String get feedbackCategoryFeature => 'İyileştirme önerisi';

  @override
  String get feedbackCategoryFeedback => 'Genel geri bildirim';

  @override
  String get feedbackMessageHint => 'Sorununuzu açıklayın…';

  @override
  String get feedbackSendButton => 'Gönder';

  @override
  String get notificationPermissionTitle => 'Arka planda dönüştürme';

  @override
  String get notificationPermissionContent =>
      'Diğer uygulamaları kullanırken dönüştürme işleminin devam edebilmesi için bildirimlere izin verin. Bu izin verilmezse, uygulamanın açık kalması gerekir.';

  @override
  String get notificationPermissionNotNow => 'Şimdi değil';

  @override
  String get notificationPermissionAllow => 'İzin ver';

  @override
  String get notificationPermissionDenied =>
      'Arka planda dönüştürme için Ayarlar\'dan bildirimleri etkinleştirin.';

  @override
  String get notificationPermissionOpenSettings => 'Ayarlar';

  @override
  String get backButton => 'Geri';

  @override
  String get appSettingsTitle => 'Uygulama Ayarları';

  @override
  String get appSettingsSubtitle => 'Otomatik kaydetme ve gizlilik ayarları';

  @override
  String get openSourceTitle => 'Açık Kaynak';

  @override
  String get openSourceSubtitle => 'Lisanslar ve kaynak kodu';

  @override
  String get openSourceLicensesTitle => 'Açık Kaynak Lisansları';

  @override
  String get legalSectionTitle => 'Yasal';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Kodlama Modu';

  @override
  String get encodingModeCrf => 'Kalite (CRF)';

  @override
  String get encodingModeBitrate => 'Bit Hızı';

  @override
  String get audioTrackLabel => 'Ses parçası';

  @override
  String get audioTrackAll => 'Tüm ses parçaları';

  @override
  String get audioTrackDefault => 'Varsayılan parça';

  @override
  String get audioTrackInfoContent =>
      'Bazı videolar, örneğin farklı dillerde birden fazla ses parçası içerir. Hangisinin korunacağını seçin.\n\nTüm ses parçalarını korursanız dosya büyür. Parçalar arasında yalnızca bunu destekleyen oynatıcılarda geçiş yapabilirsiniz.\n\nÖnizleme başka bir ses parçasını oynatabilir.';

  @override
  String get audioChannelsLabel => 'Ses kanalları';

  @override
  String get audioChannelsInfoContent =>
      'Orijinal → kaynak kanal düzenini koru\nStereo → 2.0 (gerekirse aşağı karıştırma)\nMono → 1 kanal (en küçük dosya)\n5.1 → 6 kanallı surround (sadece surround kaynaklar için)\n\nAşağı karıştırma (ör. 5.1 → Stereo) desteklenir. Yukarı karıştırma sunulmamaktadır.';

  @override
  String get audioChannelOriginal => 'Orijinal';

  @override
  String get audioChannelStereo => 'Stereo';

  @override
  String get audioChannelMono => 'Mono';

  @override
  String get targetBitrateLabel => 'Hedef Bit Hızı';

  @override
  String get targetBitrateInfoTitle => 'Hedef Bit Hızı';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → yoğun sıkıştırma, mesajlaşma uygulamaları\n4–8 Mbps → 1080p\'de normal/iyi kalite\n12 Mbps → 1080p\'de yüksek / 4K\'da düşük kalite\n20 Mbps → 4K akış kalitesi\n\nÖzel değer: kalem simgesiyle (500–100000 kbps)\n\nCRF\'den farklı olarak, kalite sahneler arasında değişebilir. Aynı dosya boyutunda daha iyi sonuçlar için CRF\'yi kullanın.';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 ve AV1 aynı kaliteye bu bit hızlarının yaklaşık yarısıyla ulaşır.';

  @override
  String get rateAppTitle => 'Uygulamayı Değerlendir';

  @override
  String get proHintTitle => 'Reklamsız kullan';

  @override
  String get proHintBody =>
      'Tek seferlik bir satın alma ile uygulamadaki reklamları kalıcı olarak kaldırabilirsiniz.';

  @override
  String get proHintLater => 'Daha sonra';

  @override
  String get restoreError =>
      'Satın alınanlar geri yüklenemedi. Play Store şu anda kullanılamıyor — lütfen daha sonra tekrar deneyin.';

  @override
  String get restoreNoPurchases => 'Önceki satın alımlar bulunamadı.';

  @override
  String get hdrCodecSwitched =>
      'HDR video algılandı — renklerin korunması için bu videoda H.265 kullanılacak.';

  @override
  String get themeTitle => 'Görünüm';

  @override
  String get themeSubtitle => 'Sistemi kullan veya açık/koyu tema seç';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeDark => 'Koyu';

  @override
  String get targetBitrateEditTooltip => 'Bit hızını gir';

  @override
  String targetBitrateRangeHint(String range) {
    return 'İzin verilen aralık: $range';
  }

  @override
  String get hwEncoderTitle => 'Donanım kodlayıcı (hızlı)';

  @override
  String get hwEncoderSubtitle =>
      'Çok daha hızlı, ancak aynı kalite için yaklaşık iki kat bit hızı gerekir. Yalnızca bit hızı modunda.';

  @override
  String get hwEncoderHdrHint =>
      'HDR video — HDR\'nin korunması için yazılım kodlayıcıyla dönüştürülecek.';

  @override
  String get hwEncoderFallback =>
      'Donanım kodlayıcı başarısız oldu — yazılım kodlayıcıyla dönüştürülüyor.';

  @override
  String hwEncoderContainerHint(String format) {
    return 'Donanım kodlayıcı $format formatını desteklemiyor — bu format yazılım kodlayıcıyla dönüştürülecek.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Donanım kodlayıcı kapatıldı — yalnızca bit hızı modunu destekler.';

  @override
  String get resolutionPresetLabel => 'Ön ayar';

  @override
  String get resolutionOriginal => 'Orijinal';

  @override
  String get resolutionCustom => 'Özel';

  @override
  String get aspectRatioLabel => 'En boy oranı';

  @override
  String get aspectOriginal => 'Orijinal';

  @override
  String get aspectCustom => 'Özel';

  @override
  String get fitModeLabel => 'Sığdırma';

  @override
  String get fitPad => 'Şeritler';

  @override
  String get fitCrop => 'Kırp';

  @override
  String get fitStretch => 'Uzat';

  @override
  String get fitModeInfoContent =>
      'Hedefin en boy oranı videodan farklı.\n\nŞeritler → görüntünün tamamı görünür, kalan alanı siyah şeritler doldurur\nKırp → ortası kesilir, kenarlar kaybolur\nUzat → görüntü çerçeveyi dolduracak şekilde bozulur';

  @override
  String get deleteOriginal => 'Orijinali sil';

  @override
  String get originalTrashed =>
      'Orijinal çöp kutusuna taşındı — oradan geri yükleyebilirsiniz.';

  @override
  String get originalTrashFailed => 'Orijinal silinemedi.';

  @override
  String get burnInSubtitlesLabel => 'Altyazı ekle';

  @override
  String get burnInSubtitlesInfoContent =>
      'Kalıcı: Altyazılar video görüntüsüne işlenir. Her oynatıcıda görünür ve daha sonra kapatılamaz. HDR olarak kalan videolarda çok parlak görünebilir.\n\nAçılabilir: Altyazılar, oynatıcıda açılıp kapatılabilen ayrı bir parça olarak eklenir. Her oynatıcı bunları göstermez ve video paylaşılırken çoğu zaman kaybolur. AVI ve MPEG-TS için kullanılamaz.\n\nSRT ve ASS dosyalarını destekler. ASS biçimlendirmesi ve konumları “Kalıcı” seçeneğinde ve MKV dosyalarında tamamen korunur. Diğer formatlar biçimlendirmenin yalnızca bir kısmını korur, konumları korumaz.';

  @override
  String get subtitleModeBurnIn => 'Kalıcı';

  @override
  String get subtitleModeTrack => 'Açılabilir';

  @override
  String get subtitleTrackEmpty => 'Videonun seçilen bölümünde altyazı yok.';

  @override
  String get sharedVideoBusy =>
      'Önce mevcut dönüştürmeyi tamamlayın, ardından videoyu yeniden paylaşın.';

  @override
  String get burnInSubtitlesSelect => 'SRT veya ASS dosyası seç';

  @override
  String get burnInSubtitlesRemove => 'Altyazı dosyasını kaldır';

  @override
  String get burnInSubtitlesUnsupported =>
      'Lütfen bir .srt veya .ass dosyası seçin.';

  @override
  String get burnInSubtitlesInvalid =>
      'Bu altyazı dosyası okunamadı veya geçerli altyazı içermiyor.';

  @override
  String get burnInSubtitlesMissing =>
      'Altyazı dosyası artık kullanılamıyor. Lütfen yeniden seçin.';

  @override
  String get subtitleTextSizeLabel => 'Metin boyutu';

  @override
  String get subtitleTextSizeSmall => 'Küçük';

  @override
  String get subtitleTextSizeMedium => 'Orta';

  @override
  String get subtitleTextSizeLarge => 'Büyük';

  @override
  String get subtitlePositionLabel => 'Konum';

  @override
  String get subtitlePositionBottom => 'Alt';

  @override
  String get subtitlePositionTop => 'Üst';

  @override
  String get subtitleBackgroundTitle => 'Gri arka plan';

  @override
  String batchSummary(int count, String duration) {
    return '$count video · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'Kesme ve altyazılar yalnızca tek bir video için kullanılabilir.';

  @override
  String batchUnreadable(int count) {
    return 'Bazı videolar okunamadı ve dışarıda bırakıldı ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'Yalnızca ilk $max video eklendi.';
  }

  @override
  String get batchRemoveVideo => 'Kaldır';

  @override
  String get batchAudioFolderTitle => 'Ses dosyalarını kaydet';

  @override
  String get batchAudioFolderContent =>
      'Ses dosyaları için bir klasör seçin. Bu gruptaki tüm dosyalar oraya kaydedilir.';

  @override
  String get batchChooseFolder => 'Klasör seç';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Video $current/$total';
  }

  @override
  String get batchSkipVideo => 'Videoyu atla';

  @override
  String get batchCancelContent => 'Tamamlanan videolar kayıtlı kalır.';

  @override
  String get batchStatusWaiting => 'Bekliyor';

  @override
  String get batchStatusSaved => 'Kaydedildi';

  @override
  String get batchStatusFailed => 'Başarısız';

  @override
  String get batchStatusSkipped => 'Atlandı';

  @override
  String batchResult(int saved, int total) {
    return '$total videodan $saved tanesi kaydedildi';
  }

  @override
  String get batchDeleteOriginals => 'Orijinalleri sil';

  @override
  String get batchOriginalsTrashed =>
      'Orijinaller çöp kutusuna taşındı — oradan geri yükleyebilirsiniz.';

  @override
  String get batchStatusNoAudio => 'Ses yok';

  @override
  String get noAudioTrack => 'Bu videoda ses parçası yok.';

  @override
  String get batchNoAudioTracks => 'Bu videoların hiçbirinde ses parçası yok.';

  @override
  String get welcomeTitle => 'Video Dönüştürücü\'ye hoş geldiniz';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return '“$selectButton” düğmesine dokunun, kaliteyi seçin, sonra “$convertButton” düğmesine dokunun. Her şey doğrudan telefonunuzda gerçekleşir, videolarınız hiçbir yere yüklenmez.';
  }

  @override
  String get welcomeDiscover => 'Daha fazla olanağı keşfedin';

  @override
  String get welcomeBatchTitle => 'Aynı anda birden fazla video';

  @override
  String get welcomeBatchDescription =>
      'Seçim ekranında birden fazla video işaretleyin. Hepsi aynı ayarlarla sırayla dönüştürülür.';

  @override
  String get welcomeShareTitle => 'Doğrudan galeriden';

  @override
  String get welcomeShareDescription =>
      'Galeride bir videoda “Paylaş” seçeneğine dokunun ve “Video Dönüştürücü”yü seçin.';

  @override
  String get welcomeExpertTitle => 'Uzman Mod';

  @override
  String get welcomeExpertDescription =>
      'Kodeği, formatı, çözünürlüğü ve bit hızını kendiniz belirleyin, altyazı ekleyin.';

  @override
  String get welcomeOutro => 'Keyifli dönüştürmeler!';

  @override
  String get welcomeStart => 'Haydi başlayalım';

  @override
  String get presetLabel => 'Ön ayar';

  @override
  String get presetDefault => 'Varsayılan';

  @override
  String get presetModified => 'Ön ayar (değiştirildi)';

  @override
  String get presetNew => 'Yeni ön ayar';

  @override
  String get presetSave => 'Ön ayarı kaydet';

  @override
  String get presetName => 'Ad';

  @override
  String get presetSaveHint => 'Altyazı dosyası ve kesme aralığı kaydedilmez.';

  @override
  String get presetNameTaken => 'Bu ad zaten kullanılıyor.';

  @override
  String presetOverwriteContent(String name) {
    return '“$name” zaten var. Üzerine yazılsın mı?';
  }

  @override
  String get presetOverwrite => 'Üzerine yaz';

  @override
  String get presetRename => 'Ön ayarı yeniden adlandır';

  @override
  String get presetDelete => 'Ön ayarı sil';

  @override
  String presetDeleteContent(String name) {
    return '“$name” ön ayarı silinsin mi?';
  }

  @override
  String presetSaved(String name) {
    return '“$name” ön ayarı kaydedildi.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'Altyazılar görüntüye kalıcı olarak işlenir. Her oynatıcıda görünür ve sonradan kapatılamaz.\n\nSRT ve ASS dosyalarını destekler. Metin boyutu, konum ve açılıp kapatılabilen altyazılar Uzman modunda bulunur.';

  @override
  String get streamCopyLabel => 'Orijinal (kopyala)';

  @override
  String get streamCopyInfoContent =>
      'Orijinal (kopyala), parçayı yeniden kodlamadan olduğu gibi korur. Çok hızlıdır ve kalite kaybı olmaz, ancak dosya da küçülmez. Kodeği desteklemeyen formatlar devre dışıdır.';

  @override
  String get streamCopyVideoUse =>
      'Yalnızca sesi dönüştürüp görüntüyü olduğu gibi bırakmak istediğinizde kullanışlıdır.';

  @override
  String get streamCopyAudioUse =>
      'Yalnızca videoyu dönüştürüp sesi olduğu gibi bırakmak istediğinizde önerilir.';

  @override
  String get streamCopyVideoHint =>
      'Video değiştirilmeden kopyalanır. Kalite, çözünürlük ve kare hızı orijinaldeki gibi kalır.';

  @override
  String streamCopyStartHint(String time) {
    return 'Kopyalanan bir video yalnızca bir anahtar karede başlayabilir. Başlangıç: $time.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return 'Video kopyalanırken $format altyazı içeremez. Başka bir format seçin veya altyazıları kaldırın.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Kopyalanamayan ve yeniden kodlanacak videolar: $count';
  }
}
