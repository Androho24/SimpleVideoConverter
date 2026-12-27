// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get qualityLabel => 'Kualitas';

  @override
  String get quality2160pHigh => '2160p Tinggi';

  @override
  String get quality2160pMedium => '2160p Sedang';

  @override
  String get quality2160pLow => '2160p Rendah';

  @override
  String get quality2160pVeryLow => '2160p Sangat Rendah';

  @override
  String get quality1440pHigh => '1440p Tinggi';

  @override
  String get quality1440pMedium => '1440p Sedang';

  @override
  String get quality1440pLow => '1440p Rendah';

  @override
  String get quality1440pVeryLow => '1440p Sangat Rendah';

  @override
  String get quality1080pHigh => '1080p Tinggi';

  @override
  String get quality1080pMedium => '1080p Sedang';

  @override
  String get quality1080pLow => '1080p Rendah';

  @override
  String get quality1080pVeryLow => '1080p Sangat Rendah';

  @override
  String get quality720pHigh => '720p Tinggi';

  @override
  String get quality720pMedium => '720p Sedang';

  @override
  String get quality720pLow => '720p Rendah';

  @override
  String get quality720pVeryLow => '720p Sangat Rendah';

  @override
  String get quality480pHigh => '480p Tinggi';

  @override
  String get quality480pMedium => '480p Sedang';

  @override
  String get quality480pLow => '480p Rendah';

  @override
  String get quality480pVeryLow => '480p Sangat Rendah';

  @override
  String get quality360pHigh => '360p Tinggi';

  @override
  String get quality360pMedium => '360p Sedang';

  @override
  String get quality360pLow => '360p Rendah';

  @override
  String get quality360pVeryLow => '360p Sangat Rendah';

  @override
  String get mute => 'Nonaktifkan Suara';

  @override
  String get ok => 'OK';

  @override
  String get selectVideo => 'Pilih Video';

  @override
  String get videoLoading => 'Video sedang dimuat…';

  @override
  String get modeNormal => 'Normal';

  @override
  String get modeExpert => 'Ahli';

  @override
  String get invalidVideoFile => 'Silakan pilih file video yang valid.';

  @override
  String sharedVideoReadError(String button) {
    return 'Video yang dibagikan tidak dapat dibaca. Buka video tersebut di aplikasi melalui “$button”.';
  }

  @override
  String get fileLoadError =>
      'Video tidak dapat dibaca. Salin ke penyimpanan internal, lalu coba lagi.';

  @override
  String get errorDetails => 'Detail';

  @override
  String get previewNotAvailable =>
      'Pratinjau tidak tersedia. Video tetap dapat dikonversi.';

  @override
  String get previewNotAvailableLabel =>
      'Pratinjau tidak tersedia\n(Resolusi terlalu tinggi untuk perangkat ini)';

  @override
  String get noVideoLoaded => 'Silakan muat video terlebih dahulu.';

  @override
  String get cancelConversionTitle => 'Batalkan konversi?';

  @override
  String get cancelConversionContent =>
      'Proses yang telah dilakukan akan hilang.';

  @override
  String get continueConversion => 'Lanjutkan';

  @override
  String get cancel => 'Batal';

  @override
  String get discardVideoTitle => 'Buang video?';

  @override
  String get discardVideoContent =>
      'Video yang telah dikonversi akan dihapus dan tidak disimpan.';

  @override
  String get keep => 'Pertahankan';

  @override
  String get discard => 'Buang';

  @override
  String get save => 'Simpan';

  @override
  String get saveVideoDialogTitle => 'Simpan Video';

  @override
  String get savedSuccess => 'Tersimpan!';

  @override
  String get open => 'Buka';

  @override
  String get openGallery => 'Buka galeri';

  @override
  String get openVideo => 'Buka video';

  @override
  String get autoSaveTitle => 'Simpan video secara otomatis ke galeri';

  @override
  String get autoSaveSubtitle =>
      'Video disimpan secara otomatis setelah dikonversi.';

  @override
  String get videoCodecTitle => 'Codec video';

  @override
  String get videoCodecSubtitle =>
      'Codec video untuk konversi dalam mode normal';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC, atau AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 menawarkan kompatibilitas terbaik dan biasanya mengonversi video lebih cepat.\n\nH.265/HEVC dapat menghasilkan file yang lebih kecil dengan kualitas gambar yang sebanding, tetapi konversinya lebih lama. Perangkat atau aplikasi lama mungkin tidak dapat memutar hasilnya.\n\nAV1 adalah codec modern yang dirancang untuk file berukuran kecil. Perangkat dan aplikasi lama sering kali tidak dapat memutar hasilnya.\n\nSemua encoder sudah disertakan dalam aplikasi dan tidak bergantung pada codec yang terpasang di perangkat.';

  @override
  String get saveError =>
      'Kesalahan saat menyimpan. Mungkin ruang penyimpanan tidak cukup.';

  @override
  String get saveErrorOutOfMemory =>
      'Memori tidak cukup untuk menyimpan file ini. Coba gunakan klip yang lebih pendek atau kurangi kualitasnya.';

  @override
  String get conversionDone => 'Selesai!';

  @override
  String conversionProgress(String percent) {
    return 'Konversi: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Konversi gagal: $error';
  }

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get licensesTitle => 'Lisensi';

  @override
  String get licensesSubtitle => 'Lisensi sumber terbuka aplikasi ini';

  @override
  String get gplLicenseTitle => 'Teks lisensi GPL-3.0';

  @override
  String get sourceCodeTitle => 'Kode sumber (GitHub)';

  @override
  String get privacyPolicyTitle => 'Kebijakan Privasi';

  @override
  String get adConsentTitle => 'Pengaturan Privasi';

  @override
  String get imprintTitle => 'Informasi penerbit';

  @override
  String get linkOpenError => 'Tautan tidak dapat dibuka.';

  @override
  String get muteTooltip => 'Penjelasan tentang mematikan suara';

  @override
  String get muteInfoContent =>
      'Menghapus suara sepenuhnya dari video yang dikonversi.\n\nBerguna misalnya untuk menghilangkan suara latar belakang atau mengurangi ukuran file.';

  @override
  String estimatedSize(String size) {
    return 'Ukuran Perkiraan: $size MB';
  }

  @override
  String get convertButton => 'Konversi';

  @override
  String get crfLabel => 'Kualitas Video (CRF)';

  @override
  String get crfInfoTitle => 'CRF — Kualitas Video';

  @override
  String get crfInfoContent =>
      '18 → hampir tanpa kehilangan kualitas secara visual\n23 → Standar (keseimbangan yang baik)\n28 → penurunan kualitas yang terlihat\n51 → kualitas terendah\n\nRekomendasi: 18–28\n\nH.265: 28 menghasilkan file jauh lebih kecil dengan kualitas sedikit lebih rendah daripada H.264 pada 23.';

  @override
  String get crfInfoContentWideScale =>
      '25 → hampir tanpa kehilangan kualitas secara visual\n30 → Standar (keseimbangan yang baik)\n38 → penurunan kualitas yang terlihat\n63 → kualitas terendah\n\nRekomendasi: 25–38\n\nVP9 dan AV1 memakai skala 0–63: angka yang sama berarti kualitas berbeda dibandingkan H.264/H.265.';

  @override
  String get resolutionLabel => 'Resolusi';

  @override
  String get resolutionInfoTitle => 'Resolusi Umum';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 × 720 — HD\n 854 × 480 — 480p\n 640 × 360 — 360p\n 426 × 240 — 240p\n\nTips: Biarkan satu kolom kosong = kolom lainnya akan dihitung secara proporsional.';

  @override
  String get widthLabel => 'Lebar';

  @override
  String get heightLabel => 'Tinggi';

  @override
  String get emptyEqualsOriginal => 'Kosong = Asli';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Frame per detik';

  @override
  String get fpsInfoContent =>
      'Orig → Pertahankan FPS video sumber\n24 → Standar bioskop\n25 → Standar PAL/TV (Eropa)\n30 → NTSC/TV, Media Sosial\n60 → Lancar, Game, Olahraga';

  @override
  String get audioBitrateLabel => 'Bitrate Audio';

  @override
  String get silent => 'Tanpa audio';

  @override
  String get audioBitrateInfoContent =>
      'Tanpa audio → tanpa suara\n64 kbps → Suara, Podcast\n96 kbps → kualitas suara yang baik\n128 kbps → Musik standar\n192 kbps → kualitas audio tinggi\n320 kbps → kualitas MP3 maksimal';

  @override
  String get audioCodecLabel => 'Codec Audio';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → kompatibilitas terbaik dan pengodean biasanya lebih cepat\nH.265 → file lebih kecil dengan kualitas setara, pengodean lebih lambat\nVP9 → codec terbuka yang efisien untuk WebM dan MKV, pengodean perangkat lunak lebih lambat\nAV1 → codec modern untuk file kecil, hanya pengodean perangkat lunak\nXvid → codec MPEG-4 lama untuk AVI dan pemutar lama\n\nFormat keluaran yang tersedia mengikuti codec video dan audio yang dipilih.';

  @override
  String get xvidLegacyLabel => 'Xvid (lama)';

  @override
  String get av1SlowHint =>
      'AV1 hanya dikodekan lewat perangkat lunak dan jauh lebih lambat daripada H.264/H.265.';

  @override
  String get av1HighResHint =>
      'Di atas 720p sebaiknya perkecil resolusi terlebih dahulu.';

  @override
  String get audioCodecInfoContent =>
      'AAC → standar untuk MP4, kompatibilitas terbaik\nMP3 → codec lama yang banyak digunakan\nOpus → modern dan efisien, ideal untuk WebM dan MKV\nAC3 → Dolby Digital, hanya untuk sumber surround (≥ 3 saluran)\nVorbis → codec terbuka untuk WebM dan MKV\n\nFormat keluaran yang tidak kompatibel dinonaktifkan secara otomatis.';

  @override
  String get outputFormatLabel => 'Format Keluaran';

  @override
  String get outputFormatInfoContent =>
      'MP4 → universal, kompatibilitas terbaik\nMKV → kontainer fleksibel untuk semua codec yang tersedia\nMOV → alur kerja Apple/QuickTime\nAVI → format lama dengan Xvid\nMPEG-TS → transport stream untuk TV dan streaming\nWebM → format web modern dengan VP9 dan Opus atau Vorbis\n\nFormat yang tidak kompatibel ditampilkan redup. Memilihnya akan otomatis menerapkan codec video bawaan dan, jika diperlukan, codec audio yang kompatibel.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '$videoCodec + $audioCodec didukung oleh: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'Format keluaran diubah menjadi $format.';
  }

  @override
  String get orig => 'Orig';

  @override
  String get resolutionExplainTitle => 'Apa arti resolusi?';

  @override
  String get resolutionExplainContent =>
      '360p (640×360) → file sangat kecil,\nmisalnya untuk WhatsApp\n\n480p (854×480) → Definisi Standar (SD)\n\n720p (1280×720) → HD, cocok untuk perangkat seluler\n\n1080p (1920×1080) → Full HD, standar untuk\n YouTube & TV\n\nTinggi/Sedang/Rendah menggambarkan kualitas pada resolusi yang sama — semakin tinggi = file semakin besar.';

  @override
  String get resolutionTooltip => 'Penjelasan resolusi';

  @override
  String get trimArea => 'Area pemotongan';

  @override
  String trimStartLabel(String time) {
    return 'Awal: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Akhir: $time';
  }

  @override
  String get trimStartHere => 'Awal di sini';

  @override
  String get trimEndHere => 'Akhir di sini';

  @override
  String get trimNudgeEarlier => '0,1 dtk lebih awal';

  @override
  String get trimNudgeLater => '0,1 dtk lebih akhir';

  @override
  String get adLoading => 'Iklan sedang dimuat…';

  @override
  String get convertedPrefix => 'dikonversi_';

  @override
  String get removeAdsTitle => 'Hapus Iklan';

  @override
  String removeAdsSubtitle(String price) {
    return 'Pembelian Satu Kali – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Tanpa Iklan ✓';

  @override
  String get removeAdsActiveSubtitle => 'Terima kasih atas dukungannya!';

  @override
  String get restorePurchasesTitle => 'Pulihkan Pembelian';

  @override
  String get purchaseButton => 'Beli';

  @override
  String get purchaseError => 'Pembelian gagal. Silakan coba lagi.';

  @override
  String get purchaseSuccess => 'Terima kasih! Iklan telah dinonaktifkan.';

  @override
  String get appName => 'Konverter Video';

  @override
  String get audioOnly => 'Hanya Audio';

  @override
  String get audioOnlyTooltip => 'Penjelasan Hanya Audio';

  @override
  String get audioOnlyInfoContent =>
      'Hanya mengekstrak trek audio dari video – tanpa gambar.\n\nMode Normal: MP3 dengan 192 kbps.\nMode Ahli: Codec dan bitrate dari pengaturan audio.\n\nBerguna, misalnya, untuk menyimpan musik atau podcast dari video.';

  @override
  String get aspectLocked => 'Rasio aspek terkunci';

  @override
  String get aspectUnlocked => 'Rasio aspek bebas';

  @override
  String get cpuWarningTitle => 'File besar';

  @override
  String get cpuWarningContent =>
      'Video ini berdurasi lebih dari 5 menit. Pada perangkat lama, proses konversi dapat menyebabkan penggunaan prosesor yang tinggi – hal ini normal.\n\nAnda dapat meletakkan ponsel di samping. Aplikasi akan tetap berjalan di latar belakang.';

  @override
  String get cpuWarningCheckbox => 'Jangan tampilkan lagi';

  @override
  String get storageWarningTitle => 'Ruang penyimpanan tidak cukup';

  @override
  String storageWarningContent(String available, String required) {
    return 'Perangkat Anda hanya memiliki sisa ruang $available MB. Konversi membutuhkan sekitar $required MB. Silakan kosongkan ruang penyimpanan terlebih dahulu.';
  }

  @override
  String get feedbackTitle => 'Umpan Balik & Dukungan';

  @override
  String get feedbackSubtitle => 'Kirim bug, saran perbaikan, atau umpan balik';

  @override
  String get feedbackCategoryLabel => 'Kategori';

  @override
  String get feedbackCategoryBug => 'Laporkan bug';

  @override
  String get feedbackCategoryFeature => 'Usulan fitur';

  @override
  String get feedbackCategoryFeedback => 'Umpan balik umum';

  @override
  String get feedbackMessageHint => 'Jelaskan masalah Anda…';

  @override
  String get feedbackSendButton => 'Kirim';

  @override
  String get notificationPermissionTitle => 'Konversi Latar Belakang';

  @override
  String get notificationPermissionContent =>
      'Izinkan pemberitahuan agar proses konversi dapat terus berjalan saat Anda menggunakan aplikasi lain. Tanpa izin ini, aplikasi harus tetap terbuka.';

  @override
  String get notificationPermissionNotNow => 'Tidak Sekarang';

  @override
  String get notificationPermissionAllow => 'Izinkan';

  @override
  String get notificationPermissionDenied =>
      'Aktifkan pemberitahuan di Pengaturan untuk konversi latar belakang.';

  @override
  String get notificationPermissionOpenSettings => 'Pengaturan';

  @override
  String get backButton => 'Kembali';

  @override
  String get appSettingsTitle => 'Pengaturan Aplikasi';

  @override
  String get appSettingsSubtitle => 'Pengaturan penyimpanan otomatis & privasi';

  @override
  String get openSourceTitle => 'Sumber Terbuka';

  @override
  String get openSourceSubtitle => 'Lisensi & kode sumber';

  @override
  String get openSourceLicensesTitle => 'Lisensi Sumber Terbuka';

  @override
  String get legalSectionTitle => 'Hukum';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Mode Pengodean';

  @override
  String get encodingModeCrf => 'Kualitas (CRF)';

  @override
  String get encodingModeBitrate => 'Bitrate';

  @override
  String get audioTrackLabel => 'Trek audio';

  @override
  String get audioTrackAll => 'Semua trek audio';

  @override
  String get audioTrackDefault => 'Trek bawaan';

  @override
  String get audioTrackInfoContent =>
      'Beberapa video berisi beberapa trek audio, misalnya dalam bahasa yang berbeda. Pilih trek yang ingin dipertahankan.\n\nJika semua trek audio dipertahankan, ukuran file menjadi lebih besar. Anda hanya dapat berpindah trek di pemutar yang mendukungnya.\n\nPratinjau mungkin memutar trek audio lain.';

  @override
  String get audioChannelsLabel => 'Saluran audio';

  @override
  String get audioChannelsInfoContent =>
      'Asli → pertahankan tata letak saluran sumber\nStereo → 2.0 (downmix jika diperlukan)\nMono → 1 saluran (file terkecil)\n5.1 → surround 6 saluran (hanya untuk sumber surround)\n\nDownmixing (mis. 5.1 → Stereo) didukung. Upmixing tidak ditawarkan.';

  @override
  String get audioChannelOriginal => 'Asli';

  @override
  String get audioChannelStereo => 'Stereo';

  @override
  String get audioChannelMono => 'Mono';

  @override
  String get targetBitrateLabel => 'Bitrate Tujuan';

  @override
  String get targetBitrateInfoTitle => 'Bitrate Tujuan';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → kompresi tinggi, untuk aplikasi pesan\n4–8 Mbps → kualitas normal/baik pada 1080p\n12 Mbps → kualitas tinggi pada 1080p / rendah pada 4K\n20 Mbps → kualitas streaming 4K\n\nNilai kustom: lewat ikon pensil (500–100000 kbps)\n\nTidak seperti CRF, kualitas dapat bervariasi antaradegan. Gunakan CRF untuk hasil yang lebih baik pada ukuran file yang sama.';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 dan AV1 mencapai kualitas yang sama dengan sekitar setengah dari bitrate ini.';

  @override
  String get rateAppTitle => 'Beri Peringkat Aplikasi';

  @override
  String get proHintTitle => 'Gunakan tanpa iklan';

  @override
  String get proHintBody =>
      'Dengan pembelian satu kali, Anda dapat menghapus iklan secara permanen dari aplikasi.';

  @override
  String get proHintLater => 'Nanti';

  @override
  String get restoreError =>
      'Tidak dapat memulihkan pembelian. Play Store saat ini sedang tidak tersedia — silakan coba lagi.';

  @override
  String get restoreNoPurchases => 'Tidak ditemukan pembelian sebelumnya.';

  @override
  String get hdrCodecSwitched =>
      'Video HDR terdeteksi — H.265 digunakan untuk video ini agar warnanya tetap terjaga.';

  @override
  String get themeTitle => 'Tampilan';

  @override
  String get themeSubtitle => 'Ikuti sistem atau pilih tema terang/gelap';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Terang';

  @override
  String get themeDark => 'Gelap';

  @override
  String get targetBitrateEditTooltip => 'Masukkan bitrate';

  @override
  String targetBitrateRangeHint(String range) {
    return 'Rentang yang diizinkan: $range';
  }

  @override
  String get hwEncoderTitle => 'Encoder perangkat keras (cepat)';

  @override
  String get hwEncoderSubtitle =>
      'Jauh lebih cepat, tetapi butuh sekitar dua kali bitrate untuk kualitas yang sama. Hanya mode Bitrate.';

  @override
  String get hwEncoderHdrHint =>
      'Video HDR — akan dikonversi dengan encoder perangkat lunak agar HDR tetap terjaga.';

  @override
  String get hwEncoderFallback =>
      'Encoder perangkat keras gagal — video dikonversi dengan encoder perangkat lunak.';

  @override
  String hwEncoderContainerHint(String format) {
    return 'Encoder perangkat keras tidak mendukung $format — format ini akan dikonversi dengan encoder perangkat lunak.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Encoder perangkat keras dimatikan — hanya mendukung mode Bitrate.';

  @override
  String get resolutionPresetLabel => 'Preset';

  @override
  String get resolutionOriginal => 'Asli';

  @override
  String get resolutionCustom => 'Kustom';

  @override
  String get aspectRatioLabel => 'Rasio aspek';

  @override
  String get aspectOriginal => 'Asli';

  @override
  String get aspectCustom => 'Kustom';

  @override
  String get fitModeLabel => 'Penyesuaian';

  @override
  String get fitPad => 'Bilah';

  @override
  String get fitCrop => 'Pangkas';

  @override
  String get fitStretch => 'Regangkan';

  @override
  String get fitModeInfoContent =>
      'Target memiliki rasio aspek yang berbeda dari video.\n\nBilah → seluruh gambar tetap terlihat, bilah hitam mengisi sisanya\nPangkas → bagian tengah tetap terlihat, tepinya dipotong\nRegangkan → gambar direntangkan hingga memenuhi bingkai sehingga proporsinya berubah';

  @override
  String get deleteOriginal => 'Hapus video asli';

  @override
  String get originalTrashed =>
      'Video asli dipindahkan ke sampah — Anda bisa memulihkannya dari sana.';

  @override
  String get originalTrashFailed => 'Video asli tidak dapat dihapus.';

  @override
  String get burnInSubtitlesLabel => 'Tambahkan Subtitle';

  @override
  String get burnInSubtitlesInfoContent =>
      'Permanen: Subtitle digambar pada gambar video. Subtitle terlihat di semua pemutar dan tidak dapat dimatikan nanti. Pada video yang tetap HDR, subtitle dapat terlihat sangat terang.\n\nBisa dimatikan: Subtitle ditambahkan sebagai trek terpisah yang dapat diaktifkan atau dinonaktifkan di pemutar. Tidak semua pemutar menampilkannya, dan subtitle sering hilang saat video dibagikan. Tidak tersedia untuk AVI dan MPEG-TS.\n\nMendukung file SRT dan ASS. Pemformatan dan posisi ASS dipertahankan sepenuhnya pada “Permanen” dan di file MKV. Format lain hanya mempertahankan sebagian pemformatan dan tidak mempertahankan posisi.';

  @override
  String get subtitleModeBurnIn => 'Permanen';

  @override
  String get subtitleModeTrack => 'Bisa dimatikan';

  @override
  String get subtitleTrackEmpty =>
      'Tidak ada subtitle di bagian video yang dipilih.';

  @override
  String get sharedVideoBusy =>
      'Selesaikan konversi saat ini terlebih dahulu, lalu bagikan video lagi.';

  @override
  String get burnInSubtitlesSelect => 'Pilih file SRT atau ASS';

  @override
  String get burnInSubtitlesRemove => 'Hapus file subtitle';

  @override
  String get burnInSubtitlesUnsupported => 'Silakan pilih file .srt atau .ass.';

  @override
  String get burnInSubtitlesInvalid =>
      'File subtitle ini tidak dapat dibaca atau tidak berisi subtitle yang valid.';

  @override
  String get burnInSubtitlesMissing =>
      'File subtitle tidak lagi tersedia. Silakan pilih lagi.';

  @override
  String get subtitleTextSizeLabel => 'Ukuran teks';

  @override
  String get subtitleTextSizeSmall => 'Kecil';

  @override
  String get subtitleTextSizeMedium => 'Sedang';

  @override
  String get subtitleTextSizeLarge => 'Besar';

  @override
  String get subtitlePositionLabel => 'Posisi';

  @override
  String get subtitlePositionBottom => 'Bawah';

  @override
  String get subtitlePositionTop => 'Atas';

  @override
  String get subtitleBackgroundTitle => 'Latar abu-abu';

  @override
  String batchSummary(int count, String duration) {
    return '$count video · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'Pemotongan durasi dan subtitle hanya tersedia untuk satu video.';

  @override
  String batchUnreadable(int count) {
    return 'Beberapa video tidak dapat dibaca dan dilewati ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'Hanya $max video pertama yang ditambahkan.';
  }

  @override
  String get batchRemoveVideo => 'Hapus';

  @override
  String get batchAudioFolderTitle => 'Simpan file audio';

  @override
  String get batchAudioFolderContent =>
      'Pilih folder untuk file audio. Semua file dari kumpulan ini akan disimpan di sana.';

  @override
  String get batchChooseFolder => 'Pilih folder';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Video $current dari $total';
  }

  @override
  String get batchSkipVideo => 'Lewati video';

  @override
  String get batchCancelContent => 'Video yang sudah selesai tetap tersimpan.';

  @override
  String get batchStatusWaiting => 'Menunggu';

  @override
  String get batchStatusSaved => 'Tersimpan';

  @override
  String get batchStatusFailed => 'Gagal';

  @override
  String get batchStatusSkipped => 'Dilewati';

  @override
  String batchResult(int saved, int total) {
    return '$saved dari $total tersimpan';
  }

  @override
  String get batchDeleteOriginals => 'Hapus video asli';

  @override
  String get batchOriginalsTrashed =>
      'Video asli dipindahkan ke sampah — Anda bisa memulihkannya dari sana.';

  @override
  String get batchStatusNoAudio => 'Tanpa audio';

  @override
  String get noAudioTrack => 'Video ini tidak memiliki trek audio.';

  @override
  String get batchNoAudioTracks =>
      'Tidak satu pun video ini memiliki trek audio.';

  @override
  String get welcomeTitle => 'Selamat datang di Konverter Video';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'Ketuk “$selectButton”, pilih kualitas, lalu ketuk “$convertButton”. Semuanya berlangsung langsung di ponsel Anda. Video Anda tidak diunggah ke mana pun.';
  }

  @override
  String get welcomeDiscover => 'Temukan kemampuan lainnya';

  @override
  String get welcomeBatchTitle => 'Banyak video sekaligus';

  @override
  String get welcomeBatchDescription =>
      'Tandai beberapa video di pemilih. Video akan dikonversi satu per satu dengan pengaturan yang sama.';

  @override
  String get welcomeShareTitle => 'Langsung dari galeri';

  @override
  String get welcomeShareDescription =>
      'Di galeri, ketuk “Bagikan” pada video, lalu pilih “Konverter Video”.';

  @override
  String get welcomeExpertTitle => 'Mode Ahli';

  @override
  String get welcomeExpertDescription =>
      'Tentukan sendiri codec, format, resolusi, dan bitrate, serta tambahkan subtitle.';

  @override
  String get welcomeOutro => 'Selamat mengonversi!';

  @override
  String get welcomeStart => 'Ayo mulai';

  @override
  String get presetLabel => 'Preset';

  @override
  String get presetDefault => 'Bawaan';

  @override
  String get presetModified => 'Preset (diubah)';

  @override
  String get presetNew => 'Preset baru';

  @override
  String get presetSave => 'Simpan preset';

  @override
  String get presetName => 'Nama';

  @override
  String get presetSaveHint =>
      'File subtitle dan area pemotongan tidak disimpan.';

  @override
  String get presetNameTaken => 'Nama ini sudah digunakan.';

  @override
  String presetOverwriteContent(String name) {
    return '“$name” sudah ada. Timpa?';
  }

  @override
  String get presetOverwrite => 'Timpa';

  @override
  String get presetRename => 'Ganti nama preset';

  @override
  String get presetDelete => 'Hapus preset';

  @override
  String presetDeleteContent(String name) {
    return 'Hapus preset “$name”?';
  }

  @override
  String presetSaved(String name) {
    return 'Preset “$name” disimpan.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'Subtitle digambar secara permanen ke dalam gambar. Subtitle terlihat di setiap pemutar dan tidak dapat dimatikan nanti.\n\nMendukung file SRT dan ASS. “Ukuran teks”, “Posisi”, dan mode subtitle “Bisa dimatikan” tersedia di Mode Ahli.';

  @override
  String get streamCopyLabel => 'Asli (salin)';

  @override
  String get streamCopyInfoContent =>
      'Asli (salin) mempertahankan trek apa adanya tanpa pengodean ulang. Prosesnya sangat cepat dan tanpa penurunan kualitas, tetapi ukuran file juga tidak mengecil. Format yang tidak mendukung codec dinonaktifkan.';

  @override
  String get streamCopyVideoUse =>
      'Berguna jika Anda hanya ingin mengonversi suara dan membiarkan gambar tetap sama.';

  @override
  String get streamCopyAudioUse =>
      'Disarankan jika Anda hanya ingin mengonversi video dan membiarkan suara tetap sama.';

  @override
  String get streamCopyVideoHint =>
      'Video disalin tanpa perubahan. Kualitas, resolusi, dan frame rate tetap seperti aslinya.';

  @override
  String streamCopyStartHint(String time) {
    return 'Video yang disalin hanya bisa dimulai pada keyframe. Video akan dimulai pada $time.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return '$format tidak bisa memuat subtitle saat video disalin. Pilih format lain atau hapus subtitle.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Video yang tidak bisa disalin dan akan dikodekan ulang: $count';
  }
}
