// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bosnian (`bs`).
class AppLocalizationsBs extends AppLocalizations {
  AppLocalizationsBs([String locale = 'bs']) : super(locale);

  @override
  String get qualityLabel => 'Kvalitet';

  @override
  String get quality2160pHigh => '2160p Visok';

  @override
  String get quality2160pMedium => '2160p Srednji';

  @override
  String get quality2160pLow => '2160p Nizak';

  @override
  String get quality2160pVeryLow => '2160p Vrlo nizak';

  @override
  String get quality1440pHigh => '1440p Visok';

  @override
  String get quality1440pMedium => '1440p Srednji';

  @override
  String get quality1440pLow => '1440p Nizak';

  @override
  String get quality1440pVeryLow => '1440p Vrlo nizak';

  @override
  String get quality1080pHigh => '1080p Visok';

  @override
  String get quality1080pMedium => '1080p Srednji';

  @override
  String get quality1080pLow => '1080p Nizak';

  @override
  String get quality1080pVeryLow => '1080p Vrlo nizak';

  @override
  String get quality720pHigh => '720p Visok';

  @override
  String get quality720pMedium => '720p Srednji';

  @override
  String get quality720pLow => '720p Nizak';

  @override
  String get quality720pVeryLow => '720p Vrlo nizak';

  @override
  String get quality480pHigh => '480p Visok';

  @override
  String get quality480pMedium => '480p Srednji';

  @override
  String get quality480pLow => '480p Nizak';

  @override
  String get quality480pVeryLow => '480p Vrlo nizak';

  @override
  String get quality360pHigh => '360p Visok';

  @override
  String get quality360pMedium => '360p Srednji';

  @override
  String get quality360pLow => '360p Nizak';

  @override
  String get quality360pVeryLow => '360p Vrlo nizak';

  @override
  String get mute => 'Uklonite zvuk';

  @override
  String get ok => 'U redu';

  @override
  String get selectVideo => 'Odaberite video';

  @override
  String get videoLoading => 'Učitavanje videa…';

  @override
  String get modeNormal => 'Normalni';

  @override
  String get modeExpert => 'Stručni';

  @override
  String get invalidVideoFile => 'Odaberite ispravnu video datoteku.';

  @override
  String sharedVideoReadError(String button) {
    return 'Podijeljeni video se nije mogao pročitati. Otvorite ga u aplikaciji putem „$button“.';
  }

  @override
  String get fileLoadError =>
      'Video se nije mogao pročitati. Kopirajte ga u internu memoriju uređaja i pokušajte ponovo.';

  @override
  String get errorDetails => 'Detalji';

  @override
  String get previewNotAvailable =>
      'Pregled nije dostupan. Video se i dalje može konvertovati.';

  @override
  String get previewNotAvailableLabel =>
      'Pregled nije dostupan\n(Rezolucija je previsoka za ovaj uređaj)';

  @override
  String get noVideoLoaded => 'Prvo učitajte video.';

  @override
  String get cancelConversionTitle => 'Otkazati konvertovanje?';

  @override
  String get cancelConversionContent =>
      'Dosadašnji napredak konvertovanja bit će izgubljen.';

  @override
  String get continueConversion => 'Nastavite';

  @override
  String get cancel => 'Otkažite';

  @override
  String get discardVideoTitle => 'Odbaciti video?';

  @override
  String get discardVideoContent =>
      'Konvertovani video bit će izbrisan i neće biti sačuvan.';

  @override
  String get keep => 'Zadržite';

  @override
  String get discard => 'Odbacite';

  @override
  String get save => 'Sačuvajte';

  @override
  String get saveVideoDialogTitle => 'Sačuvajte video';

  @override
  String get savedSuccess => 'Sačuvano!';

  @override
  String get open => 'Otvorite';

  @override
  String get openGallery => 'Otvorite galeriju';

  @override
  String get openVideo => 'Otvorite video';

  @override
  String get autoSaveTitle => 'Automatsko čuvanje videa u galeriji';

  @override
  String get autoSaveSubtitle =>
      'Videi se automatski čuvaju nakon konvertovanja.';

  @override
  String get videoCodecTitle => 'Video kodek';

  @override
  String get videoCodecSubtitle =>
      'Video kodek za konvertovanje u normalnom režimu';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC ili AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 nudi najbolju kompatibilnost i obično omogućava brže konvertovanje.\n\nH.265/HEVC može proizvesti manje datoteke pri uporedivom vizuelnom kvalitetu, ali konvertovanje traje duže. Stariji uređaji ili aplikacije možda neće moći reprodukovati rezultat.\n\nAV1 je moderan kodek osmišljen za male datoteke. Stariji uređaji i aplikacije često ne mogu reprodukovati rezultat.\n\nSvi enkoderi su uključeni u aplikaciju i ne zavise od kodeka instaliranih na uređaju.';

  @override
  String get saveError =>
      'Greška pri čuvanju. Možda nema dovoljno slobodnog prostora.';

  @override
  String get saveErrorOutOfMemory =>
      'Nema dovoljno radne memorije za čuvanje ove datoteke. Pokušajte s kraćim isječkom ili nižim kvalitetom.';

  @override
  String get conversionDone => 'Gotovo!';

  @override
  String conversionProgress(String percent) {
    return 'Konvertovanje: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Konvertovanje nije uspjelo: $error';
  }

  @override
  String get settingsTitle => 'Postavke';

  @override
  String get licensesTitle => 'Licence';

  @override
  String get licensesSubtitle => 'Licence otvorenog koda ove aplikacije';

  @override
  String get gplLicenseTitle => 'Tekst licence GPL-3.0';

  @override
  String get sourceCodeTitle => 'Izvorni kod (GitHub)';

  @override
  String get privacyPolicyTitle => 'Politika privatnosti';

  @override
  String get adConsentTitle => 'Postavke privatnosti';

  @override
  String get imprintTitle => 'Impresum';

  @override
  String get linkOpenError => 'Link se nije mogao otvoriti.';

  @override
  String get muteTooltip => 'Uklonite zvuk — objašnjenje';

  @override
  String get muteInfoContent =>
      'Potpuno uklanja zvuk iz konvertovanog videa.\n\nKorisno npr. za uklanjanje pozadinske buke ili smanjenje veličine datoteke.';

  @override
  String estimatedSize(String size) {
    return 'Procijenjena veličina: $size MB';
  }

  @override
  String get convertButton => 'Konvertujte';

  @override
  String get crfLabel => 'Kvalitet videa (CRF)';

  @override
  String get crfInfoTitle => 'CRF — Kvalitet videa';

  @override
  String get crfInfoContent =>
      '18 → vizuelno gotovo bez gubitka\n23 → standardno (dobar balans)\n28 → vidljiv gubitak kvaliteta\n51 → najniži kvalitet\n\nPreporučeno: 18–28\n\nH.265: 28 daje znatno manje datoteke uz nešto niži kvalitet nego H.264 na 23.';

  @override
  String get crfInfoContentWideScale =>
      '25 → vizuelno gotovo bez gubitka\n30 → standardno (dobar balans)\n38 → vidljiv gubitak kvaliteta\n63 → najniži kvalitet\n\nPreporučeno: 25–38\n\nVP9 i AV1 koriste skalu 0–63: ista vrijednost odgovara drugačijem kvalitetu nego kod H.264/H.265.';

  @override
  String get resolutionLabel => 'Rezolucija';

  @override
  String get resolutionInfoTitle => 'Uobičajene rezolucije';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 ×  720 — HD\n 854 ×  480 — 480p\n 640 ×  360 — 360p\n 426 ×  240 — 240p\n\nSavjet: ostavite jedno polje prazno = drugo će se izračunati proporcionalno.';

  @override
  String get widthLabel => 'Širina';

  @override
  String get heightLabel => 'Visina';

  @override
  String get emptyEqualsOriginal => 'Prazno = Original';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Sličice u sekundi';

  @override
  String get fpsInfoContent =>
      'Orig  → Zadržava FPS izvornog videa\n24    → Standard za kino\n25    → PAL/TV standard (Evropa)\n30    → NTSC/TV, društvene mreže\n60    → Tečan prikaz, igre, sport';

  @override
  String get audioBitrateLabel => 'Bitrate zvuka';

  @override
  String get silent => 'Bez zvuka';

  @override
  String get audioBitrateInfoContent =>
      'Bez zvuka → nema zvuka\n64 kbps   → glas, podkasti\n96 kbps   → dobar kvalitet glasa\n128 kbps  → standardni kvalitet muzike\n192 kbps  → visok kvalitet zvuka\n320 kbps  → maksimalan MP3 kvalitet';

  @override
  String get audioCodecLabel => 'Audio kodek';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → najbolja kompatibilnost i obično brže kodiranje\nH.265 → manje datoteke pri uporedivom kvalitetu, sporije kodiranje\nVP9 → efikasan otvoreni kodek za WebM i MKV, sporije softversko kodiranje\nAV1 → moderan kodek za male datoteke, isključivo softversko kodiranje\nXvid → stariji MPEG-4 kodek za AVI i starije plejere\n\nIzlazni formati ispod su omogućeni u skladu s odabranim video i audio kodecima.';

  @override
  String get xvidLegacyLabel => 'Xvid (stariji)';

  @override
  String get av1SlowHint =>
      'AV1 koristi isključivo softversko kodiranje i mnogo je sporiji od H.264/H.265.';

  @override
  String get av1HighResHint =>
      'Za rezolucije iznad 720p razmislite o prethodnom smanjenju rezolucije.';

  @override
  String get audioCodecInfoContent =>
      'AAC → standard za MP4, najbolja kompatibilnost\nMP3 → široko rasprostranjen stariji kodek\nOpus → moderan i efikasan, idealan za WebM i MKV\nAC3 → Dolby Digital, prikazuje se samo za surround izvore (≥ 3 kanala)\nVorbis → otvoreni kodek za WebM i MKV\n\nNekompatibilni izlazni formati se automatski onemogućuju.';

  @override
  String get outputFormatLabel => 'Izlazni format';

  @override
  String get outputFormatInfoContent =>
      'MP4 → univerzalan, najbolja kompatibilnost\nMKV → fleksibilan kontejner za sve ponuđene kodeke\nMOV → Apple/QuickTime radni tokovi\nAVI → stariji format koji koristi Xvid\nMPEG-TS → transportni tok za TV i streaming\nWebM → moderan web format koji koristi VP9 s Opus ili Vorbis kodekom\n\nNekompatibilni formati su zatamnjeni. Odabirom jednog automatski se primjenjuje njegov podrazumijevani video kodek i, po potrebi, kompatibilan audio kodek.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return 'Kombinaciju $videoCodec + $audioCodec podržavaju sljedeći formati: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'Izlazni format je promijenjen u $format.';
  }

  @override
  String get orig => 'Orig';

  @override
  String get resolutionExplainTitle => 'Šta znače rezolucije?';

  @override
  String get resolutionExplainContent =>
      '360p  (640×360)   → veoma mala datoteka,\nnpr. za WhatsApp\n\n480p  (854×480)   → standardna definicija (SD)\n\n720p  (1280×720)  → HD, dobro za mobilne uređaje\n\n1080p (1920×1080) → Full HD, standard za\n                          YouTube i TV\n\nVisok/Srednji/Nizak opisuje kvalitet pri istoj rezoluciji — viši = veća datoteka.';

  @override
  String get resolutionTooltip => 'Objašnjenje rezolucija';

  @override
  String get trimArea => 'Opseg skraćivanja';

  @override
  String trimStartLabel(String time) {
    return 'Početak: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Kraj: $time';
  }

  @override
  String get trimStartHere => 'Početak ovdje';

  @override
  String get trimEndHere => 'Kraj ovdje';

  @override
  String get trimNudgeEarlier => '0,1 s ranije';

  @override
  String get trimNudgeLater => '0,1 s kasnije';

  @override
  String get adLoading => 'Učitavanje reklame…';

  @override
  String get convertedPrefix => 'konvertovano_';

  @override
  String get removeAdsTitle => 'Uklonite reklame';

  @override
  String removeAdsSubtitle(String price) {
    return 'Jednokratna kupovina – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Bez reklama ✓';

  @override
  String get removeAdsActiveSubtitle => 'Hvala vam na podršci!';

  @override
  String get restorePurchasesTitle => 'Vratite kupovinu';

  @override
  String get purchaseButton => 'Kupite';

  @override
  String get purchaseError => 'Kupovina nije uspjela. Pokušajte ponovo.';

  @override
  String get purchaseSuccess => 'Hvala! Reklame su isključene.';

  @override
  String get appName => 'Pretvarač videa';

  @override
  String get audioOnly => 'Samo zvuk';

  @override
  String get audioOnlyTooltip => 'Samo zvuk — objašnjenje';

  @override
  String get audioOnlyInfoContent =>
      'Izdvaja samo zvučnu traku iz videa — bez slike.\n\nNormalni režim: MP3 na 192 kbps.\nStručni režim: kodek i bitrate iz postavki zvuka.\n\nKorisno npr. za čuvanje muzike ili podkasta iz videa.';

  @override
  String get aspectLocked => 'Omjer slike zaključan';

  @override
  String get aspectUnlocked => 'Omjer slike otključan';

  @override
  String get cpuWarningTitle => 'Velika datoteka';

  @override
  String get cpuWarningContent =>
      'Ovaj video je duži od 5 minuta. Na starijim uređajima konvertovanje može uzrokovati visoko opterećenje procesora — to je normalno.\n\nMožete slobodno odložiti telefon; aplikacija će nastaviti raditi u pozadini.';

  @override
  String get cpuWarningCheckbox => 'Ne prikazujte više';

  @override
  String get storageWarningTitle => 'Nedovoljno prostora';

  @override
  String storageWarningContent(String available, String required) {
    return 'Na vašem uređaju ima samo $available MB slobodnog prostora. Za konvertovanje je potrebno približno $required MB. Prvo oslobodite malo prostora.';
  }

  @override
  String get feedbackTitle => 'Povratne informacije i podrška';

  @override
  String get feedbackSubtitle =>
      'Pošaljite prijave grešaka, prijedloge ili komentare';

  @override
  String get feedbackCategoryLabel => 'Kategorija';

  @override
  String get feedbackCategoryBug => 'Prijavite grešku';

  @override
  String get feedbackCategoryFeature => 'Prijedlog funkcije';

  @override
  String get feedbackCategoryFeedback => 'Opće povratne informacije';

  @override
  String get feedbackMessageHint => 'Opišite svoj problem…';

  @override
  String get feedbackSendButton => 'Pošaljite';

  @override
  String get notificationPermissionTitle => 'Konvertovanje u pozadini';

  @override
  String get notificationPermissionContent =>
      'Dozvolite obavještenja kako bi se konvertovanje moglo nastaviti dok koristite druge aplikacije. Bez toga aplikacija mora ostati otvorena.';

  @override
  String get notificationPermissionNotNow => 'Ne sada';

  @override
  String get notificationPermissionAllow => 'Dozvolite';

  @override
  String get notificationPermissionDenied =>
      'Otvorite „Postavke“ i omogućite obavještenja kako biste mogli konvertovati u pozadini.';

  @override
  String get notificationPermissionOpenSettings => 'Postavke';

  @override
  String get backButton => 'Nazad';

  @override
  String get appSettingsTitle => 'Postavke aplikacije';

  @override
  String get appSettingsSubtitle => 'Automatsko čuvanje i postavke privatnosti';

  @override
  String get openSourceTitle => 'Otvoreni kod';

  @override
  String get openSourceSubtitle => 'Licence i izvorni kod';

  @override
  String get openSourceLicensesTitle => 'Licence otvorenog koda';

  @override
  String get legalSectionTitle => 'Pravne informacije';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Režim kodiranja';

  @override
  String get encodingModeCrf => 'Kvalitet (CRF)';

  @override
  String get encodingModeBitrate => 'Bitrate';

  @override
  String get audioTrackLabel => 'Zvučna traka';

  @override
  String get audioTrackAll => 'Sve zvučne trake';

  @override
  String get audioTrackDefault => 'Podrazumijevana traka';

  @override
  String get audioTrackInfoContent =>
      'Neki videi sadrže više zvučnih traka, na primjer na različitim jezicima. Odaberite koju želite zadržati.\n\nAko zadržite sve zvučne trake, datoteka postaje veća. Između njih možete prelaziti samo u plejerima koji to podržavaju.\n\nPregled možda reproducira drugu zvučnu traku.';

  @override
  String get audioChannelsLabel => 'Audio kanali';

  @override
  String get audioChannelsInfoContent =>
      'Original → zadržava izvorni raspored kanala\nStereo → 2.0 (smanjenje broja kanala po potrebi)\nMono → 1 kanal (najmanja datoteka)\n5.1 → 6-kanalni surround (samo za surround izvore)\n\nSmanjenje broja kanala (npr. 5.1 → Stereo) je podržano. Povećanje broja kanala nije dostupno.';

  @override
  String get audioChannelOriginal => 'Original';

  @override
  String get audioChannelStereo => 'Stereo';

  @override
  String get audioChannelMono => 'Mono';

  @override
  String get targetBitrateLabel => 'Ciljani bitrate';

  @override
  String get targetBitrateInfoTitle => 'Ciljani bitrate';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → jaka kompresija za aplikacije za razmjenu poruka\n4–8 Mbps → standardan/dobar kvalitet pri 1080p\n12 Mbps → visok kvalitet pri 1080p / nizak kvalitet pri 4K\n20 Mbps → kvalitet za streaming u 4K\n\nPrilagođena vrijednost: koristite ikonu olovke (500–100000 kbps)\n\nZa razliku od CRF-a, kvalitet može varirati zavisno od scene. Koristite CRF za bolje rezultate pri istoj veličini datoteke.';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 i AV1 postižu isti kvalitet pri otprilike upola manjim vrijednostima bitratea.';

  @override
  String get rateAppTitle => 'Ocijenite aplikaciju';

  @override
  String get proHintTitle => 'Koristite bez reklama';

  @override
  String get proHintBody =>
      'Jednokratnom kupovinom možete trajno ukloniti reklame iz aplikacije.';

  @override
  String get proHintLater => 'Kasnije';

  @override
  String get restoreError =>
      'Kupovine se nisu mogle vratiti. Play Store trenutno nije dostupan — pokušajte ponovo.';

  @override
  String get restoreNoPurchases => 'Nisu pronađene prethodne kupovine.';

  @override
  String get hdrCodecSwitched =>
      'Prepoznat je HDR video — za ovaj video koristi se H.265 kako bi se sačuvale boje.';

  @override
  String get themeTitle => 'Izgled';

  @override
  String get themeSubtitle =>
      'Pratite sistem ili odaberite svijetlu ili tamnu temu';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Svijetla';

  @override
  String get themeDark => 'Tamna';

  @override
  String get targetBitrateEditTooltip => 'Unesite bitrate';

  @override
  String targetBitrateRangeHint(String range) {
    return 'Dozvoljeni raspon: $range';
  }

  @override
  String get hwEncoderTitle => 'Hardverski enkoder (brzo)';

  @override
  String get hwEncoderSubtitle =>
      'Mnogo brži, ali za isti kvalitet treba otprilike dvostruko veći bitrate. Samo u režimu bitratea.';

  @override
  String get hwEncoderHdrHint =>
      'HDR video — bit će konvertovan softverskim enkoderom kako bi se sačuvao HDR.';

  @override
  String get hwEncoderFallback =>
      'Hardverski enkoder nije uspio — konvertuje se softverskim enkoderom.';

  @override
  String hwEncoderContainerHint(String format) {
    return 'Hardverski enkoder ne podržava $format — za konvertovanje u taj format koristit će se softverski enkoder.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Hardverski enkoder je isključen — podržava samo režim bitratea.';

  @override
  String get resolutionPresetLabel => 'Predložak';

  @override
  String get resolutionOriginal => 'Original';

  @override
  String get resolutionCustom => 'Prilagođeno';

  @override
  String get aspectRatioLabel => 'Omjer slike';

  @override
  String get aspectOriginal => 'Original';

  @override
  String get aspectCustom => 'Prilagođeno';

  @override
  String get fitModeLabel => 'Uklapanje';

  @override
  String get fitPad => 'Trake';

  @override
  String get fitCrop => 'Izrezivanje';

  @override
  String get fitStretch => 'Razvlačenje';

  @override
  String get fitModeInfoContent =>
      'Odabrani omjer slike razlikuje se od omjera izvornog videa.\n\nTrake → cijela slika ostaje vidljiva, a ostatak ispunjavaju crne trake\nIzrezivanje → izrezuje se sredina slike, a rubovi se gube\nRazvlačenje → slika se izobličuje kako bi ispunila okvir';

  @override
  String get deleteOriginal => 'Izbrišite original';

  @override
  String get originalTrashed =>
      'Original je premješten u smeće — odatle ga možete vratiti.';

  @override
  String get originalTrashFailed => 'Original se nije mogao izbrisati.';

  @override
  String get burnInSubtitlesLabel => 'Dodajte titlove';

  @override
  String get burnInSubtitlesInfoContent =>
      'Trajni: Titlovi postaju dio slike videa. Vidljivi su u svakom plejeru i kasnije se ne mogu isključiti. Na videima koji ostaju u HDR-u mogu biti veoma svijetli.\n\nUklj./isklj.: Titlovi se dodaju kao zasebna traka koja se može uključiti ili isključiti u plejeru. Ne prikazuje ih svaki plejer, a često se gube pri dijeljenju videa. Nije dostupno za AVI i MPEG-TS.\n\nPodržava SRT i ASS datoteke. ASS stilovi i položaji u potpunosti se čuvaju u režimu „Trajni“ i u MKV datotekama. Ostali formati čuvaju samo dio stilova, bez položaja.';

  @override
  String get subtitleModeBurnIn => 'Trajni';

  @override
  String get subtitleModeTrack => 'Uklj./isklj.';

  @override
  String get subtitleTrackEmpty => 'U odabranom dijelu videa nema titlova.';

  @override
  String get sharedVideoBusy =>
      'Prvo završite trenutno konvertovanje, a zatim ponovo podijelite video.';

  @override
  String get burnInSubtitlesSelect => 'Odaberite SRT ili ASS datoteku';

  @override
  String get burnInSubtitlesRemove => 'Uklonite datoteku titlova';

  @override
  String get burnInSubtitlesUnsupported => 'Odaberite .srt ili .ass datoteku.';

  @override
  String get burnInSubtitlesInvalid =>
      'Ova datoteka titlova se nije mogla pročitati ili ne sadrži ispravne titlove.';

  @override
  String get burnInSubtitlesMissing =>
      'Datoteka titlova više nije dostupna. Odaberite je ponovo.';

  @override
  String get subtitleTextSizeLabel => 'Veličina teksta';

  @override
  String get subtitleTextSizeSmall => 'Mala';

  @override
  String get subtitleTextSizeMedium => 'Srednja';

  @override
  String get subtitleTextSizeLarge => 'Velika';

  @override
  String get subtitlePositionLabel => 'Položaj';

  @override
  String get subtitlePositionBottom => 'Dolje';

  @override
  String get subtitlePositionTop => 'Gore';

  @override
  String get subtitleBackgroundTitle => 'Siva pozadina';

  @override
  String batchSummary(int count, String duration) {
    return 'Broj videa: $count · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'Skraćivanje i titlovi dostupni su samo za jedan video.';

  @override
  String batchUnreadable(int count) {
    return 'Neki videi se nisu mogli pročitati i izostavljeni su ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'Dodani su samo prvi videi, ukupno $max.';
  }

  @override
  String get batchRemoveVideo => 'Uklonite';

  @override
  String get batchAudioFolderTitle => 'Sačuvajte audio datoteke';

  @override
  String get batchAudioFolderContent =>
      'Odaberite folder za audio datoteke. Sve datoteke iz ove serije bit će sačuvane tamo.';

  @override
  String get batchChooseFolder => 'Odaberite folder';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Video $current od $total';
  }

  @override
  String get batchSkipVideo => 'Preskočite video';

  @override
  String get batchCancelContent =>
      'Videi koji su već završeni ostaju sačuvani.';

  @override
  String get batchStatusWaiting => 'Čeka';

  @override
  String get batchStatusSaved => 'Sačuvano';

  @override
  String get batchStatusFailed => 'Neuspjelo';

  @override
  String get batchStatusSkipped => 'Preskočeno';

  @override
  String batchResult(int saved, int total) {
    return 'Sačuvano $saved od $total';
  }

  @override
  String get batchDeleteOriginals => 'Izbrišite originale';

  @override
  String get batchOriginalsTrashed =>
      'Originali su premješteni u smeće — odatle ih možete vratiti.';

  @override
  String get batchStatusNoAudio => 'Bez zvuka';

  @override
  String get noAudioTrack => 'Ovaj video nema zvučnu traku.';

  @override
  String get batchNoAudioTracks => 'Nijedan od ovih videa nema zvučnu traku.';

  @override
  String get welcomeTitle => 'Dobrodošli u Pretvarač videa';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'Dodirnite „$selectButton“, odaberite kvalitet, a zatim „$convertButton“. Sve se odvija direktno na vašem telefonu, vaši videi se nikada ne šalju na internet.';
  }

  @override
  String get welcomeDiscover => 'Otkrijte više';

  @override
  String get welcomeBatchTitle => 'Više videa odjednom';

  @override
  String get welcomeBatchDescription =>
      'Označite više videa prilikom odabira. Konvertuju se jedan za drugim s istim postavkama.';

  @override
  String get welcomeShareTitle => 'Direktno iz galerije';

  @override
  String get welcomeShareDescription =>
      'U galeriji za željeni video dodirnite „Dijeli“ i odaberite „Pretvarač videa“.';

  @override
  String get welcomeExpertTitle => 'Stručni režim';

  @override
  String get welcomeExpertDescription =>
      'Sami odaberite kodek, format, rezoluciju i bitrate te dodajte titlove.';

  @override
  String get welcomeOutro => 'Ugodno konvertovanje!';

  @override
  String get welcomeStart => 'Krenimo';

  @override
  String get presetLabel => 'Predložak';

  @override
  String get presetDefault => 'Podrazumijevano';

  @override
  String get presetModified => 'Predložak (izmijenjen)';

  @override
  String get presetNew => 'Novi predložak';

  @override
  String get presetSave => 'Sačuvajte predložak';

  @override
  String get presetName => 'Naziv';

  @override
  String get presetSaveHint =>
      'Datoteka titlova i opseg skraćivanja se ne čuvaju.';

  @override
  String get presetNameTaken => 'Ovaj naziv se već koristi.';

  @override
  String presetOverwriteContent(String name) {
    return '„$name“ već postoji. Želite li ga zamijeniti?';
  }

  @override
  String get presetOverwrite => 'Zamijenite';

  @override
  String get presetRename => 'Preimenujte predložak';

  @override
  String get presetDelete => 'Izbrišite predložak';

  @override
  String presetDeleteContent(String name) {
    return 'Izbrisati predložak „$name“?';
  }

  @override
  String presetSaved(String name) {
    return 'Predložak „$name“ je sačuvan.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'Titlovi postaju trajni dio slike. Vidljivi su u svakom plejeru i kasnije se ne mogu isključiti.\n\nPodržava SRT i ASS datoteke. Opcije „Veličina teksta“ i „Položaj“ te titlovi s oznakom „Uklj./isklj.“ dostupni su u režimu „Stručni“.';

  @override
  String get streamCopyLabel => 'Original (kopija)';

  @override
  String get streamCopyInfoContent =>
      'Original (kopija) zadržava traku kakva jeste, bez ponovnog kodiranja. Ovo je veoma brzo i bez gubitka kvaliteta, ali ni datoteka ne postaje manja. Formati koji ne mogu sadržavati taj kodek su onemogućeni.';

  @override
  String get streamCopyVideoUse =>
      'Korisno ako želite konvertovati samo zvuk, a sliku ostaviti nepromijenjenom.';

  @override
  String get streamCopyAudioUse =>
      'Preporučeno ako želite konvertovati samo video, a zvuk ostaviti nepromijenjenim.';

  @override
  String get streamCopyVideoHint =>
      'Video se kopira bez izmjena. Kvalitet, rezolucija i broj sličica u sekundi ostaju kao u originalu.';

  @override
  String streamCopyStartHint(String time) {
    return 'Kopirani video može početi samo na ključnom kadru. Stvarni početak: $time.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return '$format ne može sadržavati titlove kada se video kopira. Odaberite drugi format ili uklonite titlove.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Videi koji se ne mogu kopirati bit će ponovo kodirani: $count';
  }
}
