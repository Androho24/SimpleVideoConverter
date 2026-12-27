// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Latvian (`lv`).
class AppLocalizationsLv extends AppLocalizations {
  AppLocalizationsLv([String locale = 'lv']) : super(locale);

  @override
  String get qualityLabel => 'Kvalitāte';

  @override
  String get quality2160pHigh => '2160p augsta';

  @override
  String get quality2160pMedium => '2160p vidēja';

  @override
  String get quality2160pLow => '2160p zema';

  @override
  String get quality2160pVeryLow => '2160p ļoti zema';

  @override
  String get quality1440pHigh => '1440p augsta';

  @override
  String get quality1440pMedium => '1440p vidēja';

  @override
  String get quality1440pLow => '1440p zema';

  @override
  String get quality1440pVeryLow => '1440p ļoti zema';

  @override
  String get quality1080pHigh => '1080p augsta';

  @override
  String get quality1080pMedium => '1080p vidēja';

  @override
  String get quality1080pLow => '1080p zema';

  @override
  String get quality1080pVeryLow => '1080p ļoti zema';

  @override
  String get quality720pHigh => '720p augsta';

  @override
  String get quality720pMedium => '720p vidēja';

  @override
  String get quality720pLow => '720p zema';

  @override
  String get quality720pVeryLow => '720p ļoti zema';

  @override
  String get quality480pHigh => '480p augsta';

  @override
  String get quality480pMedium => '480p vidēja';

  @override
  String get quality480pLow => '480p zema';

  @override
  String get quality480pVeryLow => '480p ļoti zema';

  @override
  String get quality360pHigh => '360p augsta';

  @override
  String get quality360pMedium => '360p vidēja';

  @override
  String get quality360pLow => '360p zema';

  @override
  String get quality360pVeryLow => '360p ļoti zema';

  @override
  String get mute => 'Izslēgt skaņu';

  @override
  String get ok => 'Labi';

  @override
  String get selectVideo => 'Izvēlēties video';

  @override
  String get videoLoading => 'Ielādē video…';

  @override
  String get modeNormal => 'Parastais';

  @override
  String get modeExpert => 'Eksperta';

  @override
  String get invalidVideoFile => 'Lūdzu, izvēlieties derīgu video failu.';

  @override
  String sharedVideoReadError(String button) {
    return 'Kopīgoto video neizdevās nolasīt. Atveriet to lietotnē, izmantojot „$button”.';
  }

  @override
  String get fileLoadError =>
      'Video neizdevās nolasīt. Nokopējiet to ierīces iekšējā atmiņā un mēģiniet vēlreiz.';

  @override
  String get errorDetails => 'Sīkāk';

  @override
  String get previewNotAvailable =>
      'Priekšskatījums nav pieejams. Video joprojām var konvertēt.';

  @override
  String get previewNotAvailableLabel =>
      'Priekšskatījums nav pieejams\n(Šai ierīcei pārāk augsta izšķirtspēja)';

  @override
  String get noVideoLoaded => 'Lūdzu, vispirms ielādējiet video.';

  @override
  String get cancelConversionTitle => 'Vai atcelt konvertēšanu?';

  @override
  String get cancelConversionContent =>
      'Līdzšinējais konvertēšanas progress tiks zaudēts.';

  @override
  String get continueConversion => 'Turpināt';

  @override
  String get cancel => 'Atcelt';

  @override
  String get discardVideoTitle => 'Vai atmest video?';

  @override
  String get discardVideoContent =>
      'Konvertētais video tiks dzēsts un netiks saglabāts.';

  @override
  String get keep => 'Paturēt';

  @override
  String get discard => 'Atmest';

  @override
  String get save => 'Saglabāt';

  @override
  String get saveVideoDialogTitle => 'Saglabāt video';

  @override
  String get savedSuccess => 'Saglabāts!';

  @override
  String get open => 'Atvērt';

  @override
  String get openGallery => 'Atvērt galeriju';

  @override
  String get openVideo => 'Atvērt video';

  @override
  String get autoSaveTitle => 'Automātiski saglabāt video galerijā';

  @override
  String get autoSaveSubtitle =>
      'Pēc konvertēšanas video tiek saglabāti automātiski.';

  @override
  String get videoCodecTitle => 'Video kodeks';

  @override
  String get videoCodecSubtitle =>
      'Video kodeks konvertēšanai parastajā režīmā';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC vai AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 nodrošina vislabāko saderību, un konvertēšana ar to parasti ir ātrāka.\n\nH.265/HEVC var izveidot mazākus failus ar salīdzināmu attēla kvalitāti, taču konvertēšana aizņem vairāk laika. Vecākas ierīces vai lietotnes var nespēt atskaņot rezultātu.\n\nAV1 ir moderns kodeks maziem failiem. Vecākas ierīces un lietotnes bieži vien nespēj atskaņot rezultātu.\n\nVisi kodētāji ir iekļauti lietotnē un nav atkarīgi no ierīcē instalētajiem kodekiem.';

  @override
  String get saveError =>
      'Saglabāšanas kļūda. Iespējams, nepietiek brīvas vietas krātuvē.';

  @override
  String get saveErrorOutOfMemory =>
      'Nepietiek atmiņas šī faila saglabāšanai. Izmēģiniet īsāku klipu vai zemāku kvalitāti.';

  @override
  String get conversionDone => 'Gatavs!';

  @override
  String conversionProgress(String percent) {
    return 'Konvertē: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Konvertēšana neizdevās: $error';
  }

  @override
  String get settingsTitle => 'Iestatījumi';

  @override
  String get licensesTitle => 'Licences';

  @override
  String get licensesSubtitle => 'Šīs lietotnes atvērtā pirmkoda licences';

  @override
  String get gplLicenseTitle => 'GPL-3.0 licences teksts';

  @override
  String get sourceCodeTitle => 'Pirmkods (GitHub)';

  @override
  String get privacyPolicyTitle => 'Privātuma politika';

  @override
  String get adConsentTitle => 'Privātuma iestatījumi';

  @override
  String get imprintTitle => 'Izdevēja informācija';

  @override
  String get linkOpenError => 'Saiti neizdevās atvērt.';

  @override
  String get muteTooltip => 'Par skaņas izslēgšanu';

  @override
  String get muteInfoContent =>
      'Pilnībā noņem skaņu no konvertētā video.\n\nNoderīgi, piemēram, lai noņemtu fona trokšņus vai samazinātu faila izmēru.';

  @override
  String estimatedSize(String size) {
    return 'Aptuvenais izmērs: $size MB';
  }

  @override
  String get convertButton => 'Konvertēt';

  @override
  String get crfLabel => 'Video kvalitāte (CRF)';

  @override
  String get crfInfoTitle => 'CRF — video kvalitāte';

  @override
  String get crfInfoContent =>
      '18 → vizuāli gandrīz bez zudumiem\n23 → standarts (labs līdzsvars)\n28 → redzams kvalitātes zudums\n51 → zemākā kvalitāte\n\nIeteicams: 18–28\n\nH.265: 28 nodrošina ievērojami mazākus failus ar nedaudz zemāku kvalitāti nekā H.264 ar 23.';

  @override
  String get crfInfoContentWideScale =>
      '25 → vizuāli gandrīz bez zudumiem\n30 → standarts (labs līdzsvars)\n38 → redzams kvalitātes zudums\n63 → zemākā kvalitāte\n\nIeteicams: 25–38\n\nVP9 un AV1 izmanto 0–63 skalu: tā pati vērtība atbilst citai kvalitātei nekā H.264/H.265.';

  @override
  String get resolutionLabel => 'Izšķirtspēja';

  @override
  String get resolutionInfoTitle => 'Biežākās izšķirtspējas';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 ×  720 — HD\n 854 ×  480 — 480p\n 640 ×  360 — 360p\n 426 ×  240 — 240p\n\nPadoms: atstājiet vienu lauku tukšu = otrs tiks aprēķināts proporcionāli.';

  @override
  String get widthLabel => 'Platums';

  @override
  String get heightLabel => 'Augstums';

  @override
  String get emptyEqualsOriginal => 'Tukšs = oriģināls';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Kadri sekundē';

  @override
  String get fpsInfoContent =>
      'Oriģ. → saglabāt avota video FPS\n24    → kino standarts\n25    → PAL/TV standarts (Eiropa)\n30    → NTSC/TV, sociālie tīkli\n60    → plūstoša kustība, spēles, sports';

  @override
  String get audioBitrateLabel => 'Audio bitu ātrums';

  @override
  String get silent => 'Bez skaņas';

  @override
  String get audioBitrateInfoContent =>
      'Bez skaņas → bez audio celiņa\n64 kbps  → balss, raidieraksti\n96 kbps  → laba balss kvalitāte\n128 kbps → standarta mūzika\n192 kbps → augsta audio kvalitāte\n320 kbps → maksimālā MP3 kvalitāte';

  @override
  String get audioCodecLabel => 'Audio kodeks';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → vislabākā saderība un parasti ātrāka kodēšana\nH.265 → mazāki faili ar salīdzināmu kvalitāti, lēnāka kodēšana\nVP9 → efektīvs atvērts kodeks formātiem WebM un MKV, lēnāka programmatūras kodēšana\nAV1 → moderns kodeks maziem failiem, tikai programmatūras kodēšana\nXvid → novecojis MPEG-4 kodeks formātam AVI un vecākiem atskaņotājiem\n\nZemāk redzamie izvades formāti ir pieejami atkarībā no izvēlētajiem video un audio kodekiem.';

  @override
  String get xvidLegacyLabel => 'Xvid (novecojis)';

  @override
  String get av1SlowHint =>
      'AV1 izmanto tikai programmatūras kodēšanu un ir ievērojami lēnāks par H.264/H.265.';

  @override
  String get av1HighResHint =>
      'Ja izšķirtspēja ir lielāka par 720p, apsveriet iespēju vispirms to samazināt.';

  @override
  String get audioCodecInfoContent =>
      'AAC → standarts formātam MP4, vislabākā saderība\nMP3 → plaši izplatīts novecojis kodeks\nOpus → moderns un efektīvs, ideāli piemērots WebM un MKV\nAC3 → Dolby Digital, tiek rādīts tikai telpiskās skaņas avotiem (≥ 3 kanāli)\nVorbis → atvērts kodeks formātiem WebM un MKV\n\nNesaderīgie izvades formāti tiek automātiski atspējoti.';

  @override
  String get outputFormatLabel => 'Izvades formāts';

  @override
  String get outputFormatInfoContent =>
      'MP4 → universāls, vislabākā saderība\nMKV → elastīgs konteiners visiem piedāvātajiem kodekiem\nMOV → Apple/QuickTime darbplūsmām\nAVI → novecojis formāts ar Xvid\nMPEG-TS → TV un straumēšanas transporta plūsma\nWebM → moderns tīmekļa formāts ar VP9 un Opus vai Vorbis\n\nNesaderīgie formāti ir blāvāki. Izvēloties kādu no tiem, automātiski tiek lietots tā noklusējuma video kodeks un, ja nepieciešams, saderīgs audio kodeks.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return 'Formāti, kas atbalsta kombināciju $videoCodec + $audioCodec: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'Izvades formāts mainīts uz $format.';
  }

  @override
  String get orig => 'Oriģ.';

  @override
  String get resolutionExplainTitle => 'Ko nozīmē izšķirtspējas?';

  @override
  String get resolutionExplainContent =>
      '360p  (640×360)   → ļoti mazs fails,\npiem., sūtīšanai ar WhatsApp\n\n480p  (854×480)   → standarta izšķirtspēja (SD)\n\n720p  (1280×720)  → HD, labi piemērota mobilajām ierīcēm\n\n1080p (1920×1080) → Full HD, standarta izšķirtspēja\n                          pakalpojumā YouTube un televīzijā\n\nApzīmējumi „augsta”, „vidēja” un „zema” norāda kvalitāti vienā un tajā pašā izšķirtspējā — jo augstāka kvalitāte, jo lielāks fails.';

  @override
  String get resolutionTooltip => 'Izšķirtspēju skaidrojums';

  @override
  String get trimArea => 'Saīsināšanas diapazons';

  @override
  String trimStartLabel(String time) {
    return 'Sākums: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Beigas: $time';
  }

  @override
  String get trimStartHere => 'Sākt šeit';

  @override
  String get trimEndHere => 'Beigt šeit';

  @override
  String get trimNudgeEarlier => '0,1 s agrāk';

  @override
  String get trimNudgeLater => '0,1 s vēlāk';

  @override
  String get adLoading => 'Ielādē reklāmu…';

  @override
  String get convertedPrefix => 'konvertēts_';

  @override
  String get removeAdsTitle => 'Noņemt reklāmas';

  @override
  String removeAdsSubtitle(String price) {
    return 'Vienreizējs pirkums – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Bez reklāmām ✓';

  @override
  String get removeAdsActiveSubtitle => 'Paldies par jūsu atbalstu!';

  @override
  String get restorePurchasesTitle => 'Atjaunot pirkumu';

  @override
  String get purchaseButton => 'Pirkt';

  @override
  String get purchaseError => 'Pirkums neizdevās. Lūdzu, mēģiniet vēlreiz.';

  @override
  String get purchaseSuccess => 'Paldies! Reklāmas ir atspējotas.';

  @override
  String get appName => 'Video pārveidotājs';

  @override
  String get audioOnly => 'Tikai audio';

  @override
  String get audioOnlyTooltip => 'Par režīmu „Tikai audio”';

  @override
  String get audioOnlyInfoContent =>
      'No video iegūst tikai audio celiņu — bez attēla.\n\nParastais režīms: MP3 ar 192 kbps.\nEksperta režīms: kodeks un bitu ātrums no audio iestatījumiem.\n\nNoderīgi, piemēram, lai saglabātu mūziku vai raidierakstus no video.';

  @override
  String get aspectLocked => 'Malu attiecība fiksēta';

  @override
  String get aspectUnlocked => 'Malu attiecība brīva';

  @override
  String get cpuWarningTitle => 'Liels fails';

  @override
  String get cpuWarningContent =>
      'Šis video ir garāks par 5 minūtēm. Vecākās ierīcēs konvertēšana var radīt augstu procesora noslodzi — tas ir normāli.\n\nJūs varat mierīgi nolikt tālruni malā; lietotne turpinās darboties fonā.';

  @override
  String get cpuWarningCheckbox => 'Vairs nerādīt';

  @override
  String get storageWarningTitle => 'Nepietiek krātuves vietas';

  @override
  String storageWarningContent(String available, String required) {
    return 'Jūsu ierīcē ir tikai $available MB brīvas vietas. Konvertēšanai nepieciešami aptuveni $required MB. Lūdzu, vispirms atbrīvojiet vietu.';
  }

  @override
  String get feedbackTitle => 'Atsauksmes un atbalsts';

  @override
  String get feedbackSubtitle =>
      'Sūtīt kļūdu ziņojumus, ieteikumus vai atsauksmes';

  @override
  String get feedbackCategoryLabel => 'Kategorija';

  @override
  String get feedbackCategoryBug => 'Ziņot par kļūdu';

  @override
  String get feedbackCategoryFeature => 'Funkcijas ieteikums';

  @override
  String get feedbackCategoryFeedback => 'Vispārīga atsauksme';

  @override
  String get feedbackMessageHint => 'Aprakstiet savu problēmu…';

  @override
  String get feedbackSendButton => 'Sūtīt';

  @override
  String get notificationPermissionTitle => 'Konvertēšana fonā';

  @override
  String get notificationPermissionContent =>
      'Atļaujiet paziņojumus, lai konvertēšana varētu turpināties, kamēr izmantojat citas lietotnes. Bez šīs atļaujas lietotnei jāpaliek atvērtai.';

  @override
  String get notificationPermissionNotNow => 'Ne tagad';

  @override
  String get notificationPermissionAllow => 'Atļaut';

  @override
  String get notificationPermissionDenied =>
      'Iespējojiet paziņojumus sadaļā „Iestatījumi”, lai konvertētu fonā.';

  @override
  String get notificationPermissionOpenSettings => 'Iestatījumi';

  @override
  String get backButton => 'Atpakaļ';

  @override
  String get appSettingsTitle => 'Lietotnes iestatījumi';

  @override
  String get appSettingsSubtitle =>
      'Automātiskā saglabāšana un privātuma iestatījumi';

  @override
  String get openSourceTitle => 'Atvērtais pirmkods';

  @override
  String get openSourceSubtitle => 'Licences un pirmkods';

  @override
  String get openSourceLicensesTitle => 'Atvērtā pirmkoda licences';

  @override
  String get legalSectionTitle => 'Juridiskā informācija';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Kodēšanas režīms';

  @override
  String get encodingModeCrf => 'Kvalitāte (CRF)';

  @override
  String get encodingModeBitrate => 'Bitu ātrums';

  @override
  String get audioTrackLabel => 'Audio celiņš';

  @override
  String get audioTrackAll => 'Visi audio celiņi';

  @override
  String get audioTrackDefault => 'Noklusējuma celiņš';

  @override
  String get audioTrackInfoContent =>
      'Dažos video ir vairāki audio celiņi, piemēram, dažādās valodās. Izvēlieties, kuru paturēt.\n\nJa paturēsiet visus audio celiņus, fails būs lielāks. Pārslēgties starp tiem var tikai atskaņotājos, kas to atbalsta.\n\nPriekšskatījumā var tikt atskaņots cits audio celiņš.';

  @override
  String get audioChannelsLabel => 'Audio kanāli';

  @override
  String get audioChannelsInfoContent =>
      'Oriģināls → saglabāt avota kanālu izkārtojumu\nStereo → 2.0 (samazinot kanālu skaitu, ja nepieciešams)\nMono → 1 kanāls (mazākais fails)\n5.1 → 6 kanālu telpiskā skaņa (tikai telpiskās skaņas avotiem)\n\nTiek atbalstīta kanālu skaita samazināšana (piem., 5.1 → Stereo). Palielināšana netiek piedāvāta.';

  @override
  String get audioChannelOriginal => 'Oriģināls';

  @override
  String get audioChannelStereo => 'Stereo';

  @override
  String get audioChannelMono => 'Mono';

  @override
  String get targetBitrateLabel => 'Mērķa bitu ātrums';

  @override
  String get targetBitrateInfoTitle => 'Mērķa bitu ātrums';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → spēcīga saspiešana, ziņapmaiņas lietotnēm\n4–8 Mbps → standarta/laba kvalitāte ar 1080p\n12 Mbps → augsta kvalitāte ar 1080p / zema kvalitāte ar 4K\n20 Mbps → 4K straumēšanas kvalitāte\n\nPielāgota vērtība: izmantojiet zīmuļa ikonu (500–100000 kbps)\n\nAtšķirībā no CRF kvalitāte dažādās ainās var mainīties. Labākam rezultātam pie tāda paša faila izmēra izmantojiet CRF.';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 un AV1 sasniedz tādu pašu kvalitāti ar aptuveni uz pusi mazāku bitu ātrumu.';

  @override
  String get rateAppTitle => 'Novērtēt lietotni';

  @override
  String get proHintTitle => 'Lietot bez reklāmām';

  @override
  String get proHintBody =>
      'Ar vienreizēju pirkumu jūs varat neatgriezeniski noņemt reklāmas no lietotnes.';

  @override
  String get proHintLater => 'Vēlāk';

  @override
  String get restoreError =>
      'Neizdevās atjaunot pirkumus. Play Store pašlaik nav pieejams — lūdzu, mēģiniet vēlreiz.';

  @override
  String get restoreNoPurchases => 'Iepriekšēji pirkumi netika atrasti.';

  @override
  String get hdrCodecSwitched =>
      'Noteikts HDR video — šim video tiek izmantots H.265, lai saglabātu krāsas.';

  @override
  String get themeTitle => 'Izskats';

  @override
  String get themeSubtitle =>
      'Izmantot sistēmas iestatījumu vai izvēlēties gaišu vai tumšu motīvu';

  @override
  String get themeSystem => 'Sistēmas';

  @override
  String get themeLight => 'Gaišs';

  @override
  String get themeDark => 'Tumšs';

  @override
  String get targetBitrateEditTooltip => 'Ievadīt bitu ātrumu';

  @override
  String targetBitrateRangeHint(String range) {
    return 'Atļautais diapazons: $range';
  }

  @override
  String get hwEncoderTitle => 'Aparatūras kodētājs (ātrs)';

  @override
  String get hwEncoderSubtitle =>
      'Ievērojami ātrāks, bet tai pašai kvalitātei nepieciešams aptuveni divreiz lielāks bitu ātrums. Tikai bitu ātruma režīmā.';

  @override
  String get hwEncoderHdrHint =>
      'HDR video — tas tiks konvertēts ar programmatūras kodētāju, lai saglabātu HDR.';

  @override
  String get hwEncoderFallback =>
      'Aparatūras kodētāja kļūda — tā vietā tiek izmantots programmatūras kodētājs.';

  @override
  String hwEncoderContainerHint(String format) {
    return 'Aparatūras kodētājs neatbalsta $format — video šajā formātā tiks konvertēts ar programmatūras kodētāju.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Aparatūras kodētājs tika izslēgts — tas atbalsta tikai bitu ātruma režīmu.';

  @override
  String get resolutionPresetLabel => 'Sagatave';

  @override
  String get resolutionOriginal => 'Oriģinālā';

  @override
  String get resolutionCustom => 'Pielāgota';

  @override
  String get aspectRatioLabel => 'Malu attiecība';

  @override
  String get aspectOriginal => 'Oriģinālā';

  @override
  String get aspectCustom => 'Pielāgota';

  @override
  String get fitModeLabel => 'Pielāgošana';

  @override
  String get fitPad => 'Joslas';

  @override
  String get fitCrop => 'Apgriezt';

  @override
  String get fitStretch => 'Izstiept';

  @override
  String get fitModeInfoContent =>
      'Izvades video malu attiecība atšķiras no avota video malu attiecības.\n\nJoslas → paliek redzams viss attēls, pārējo aizpilda melnas joslas\nApgriezt → attēla vidusdaļa paliek redzama, malas tiek nogrieztas\nIzstiept → attēls tiek deformēts, lai aizpildītu kadru';

  @override
  String get deleteOriginal => 'Dzēst oriģinālu';

  @override
  String get originalTrashed =>
      'Oriģināls pārvietots uz atkritni — no turienes to varat atjaunot.';

  @override
  String get originalTrashFailed => 'Oriģinālu neizdevās dzēst.';

  @override
  String get burnInSubtitlesLabel => 'Pievienot subtitrus';

  @override
  String get burnInSubtitlesInfoContent =>
      'Pastāvīgi: subtitri tiek iestrādāti tieši video attēlā. Tie ir redzami katrā atskaņotājā un vēlāk tos nevar izslēgt. Videoklipos, kuriem saglabāts HDR, subtitri var izskatīties ļoti spilgti.\n\nPārslēdzami: subtitri tiek pievienoti kā atsevišķs celiņš, ko atskaņotājā var ieslēgt vai izslēgt. Ne katrs atskaņotājs tos parāda, un, kopīgojot video, tie bieži pazūd. Šī iespēja nav pieejama AVI un MPEG-TS formātiem.\n\nAtbalsta SRT un ASS failus. ASS stils un novietojums tiek pilnībā saglabāti režīmā „Pastāvīgi” un MKV failos. Citi formāti saglabā tikai daļu stila un nesaglabā novietojumu.';

  @override
  String get subtitleModeBurnIn => 'Pastāvīgi';

  @override
  String get subtitleModeTrack => 'Pārslēdzami';

  @override
  String get subtitleTrackEmpty => 'Izvēlētajā video daļā nav subtitru.';

  @override
  String get sharedVideoBusy =>
      'Lūdzu, vispirms pabeidziet pašreizējo konvertēšanu un pēc tam kopīgojiet video vēlreiz.';

  @override
  String get burnInSubtitlesSelect => 'Izvēlēties SRT vai ASS failu';

  @override
  String get burnInSubtitlesRemove => 'Noņemt subtitru failu';

  @override
  String get burnInSubtitlesUnsupported =>
      'Lūdzu, izvēlieties .srt vai .ass failu.';

  @override
  String get burnInSubtitlesInvalid =>
      'Šo subtitru failu neizdevās nolasīt vai tajā nav derīgu subtitru.';

  @override
  String get burnInSubtitlesMissing =>
      'Subtitru fails vairs nav pieejams. Lūdzu, izvēlieties to vēlreiz.';

  @override
  String get subtitleTextSizeLabel => 'Teksta izmērs';

  @override
  String get subtitleTextSizeSmall => 'Mazs';

  @override
  String get subtitleTextSizeMedium => 'Vidējs';

  @override
  String get subtitleTextSizeLarge => 'Liels';

  @override
  String get subtitlePositionLabel => 'Novietojums';

  @override
  String get subtitlePositionBottom => 'Apakšā';

  @override
  String get subtitlePositionTop => 'Augšā';

  @override
  String get subtitleBackgroundTitle => 'Pelēks fons';

  @override
  String batchSummary(int count, String duration) {
    return '$count videoklipi · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'Saīsināšana un subtitri ir pieejami tikai vienam video.';

  @override
  String batchUnreadable(int count) {
    return 'Dažus videoklipus neizdevās nolasīt, un tie tika izlaisti ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'Tika pievienoti tikai pirmie $max videoklipi.';
  }

  @override
  String get batchRemoveVideo => 'Noņemt';

  @override
  String get batchAudioFolderTitle => 'Saglabāt audio failus';

  @override
  String get batchAudioFolderContent =>
      'Izvēlieties mapi audio failiem. Tajā tiks saglabāti visi šīs sērijas faili.';

  @override
  String get batchChooseFolder => 'Izvēlēties mapi';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Video $current no $total';
  }

  @override
  String get batchSkipVideo => 'Izlaist video';

  @override
  String get batchCancelContent => 'Jau pabeigtie videoklipi paliks saglabāti.';

  @override
  String get batchStatusWaiting => 'Gaida';

  @override
  String get batchStatusSaved => 'Saglabāts';

  @override
  String get batchStatusFailed => 'Neizdevās';

  @override
  String get batchStatusSkipped => 'Izlaists';

  @override
  String batchResult(int saved, int total) {
    return 'Saglabāti $saved no $total';
  }

  @override
  String get batchDeleteOriginals => 'Dzēst oriģinālus';

  @override
  String get batchOriginalsTrashed =>
      'Oriģināli pārvietoti uz atkritni — no turienes tos varat atjaunot.';

  @override
  String get batchStatusNoAudio => 'Bez skaņas';

  @override
  String get noAudioTrack => 'Šim video nav audio celiņa.';

  @override
  String get batchNoAudioTracks =>
      'Nevienam no šiem videoklipiem nav audio celiņa.';

  @override
  String get welcomeTitle => 'Laipni lūdzam lietotnē „Video pārveidotājs”';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'Pieskarieties pogai „$selectButton”, izvēlieties kvalitāti un pēc tam pieskarieties pogai „$convertButton”. Viss notiek tieši jūsu tālrunī — jūsu video nekad netiek augšupielādēti.';
  }

  @override
  String get welcomeDiscover => 'Uzziniet vairāk';

  @override
  String get welcomeBatchTitle => 'Vairāki video vienlaikus';

  @override
  String get welcomeBatchDescription =>
      'Izvēloties failus, atzīmējiet vairākus videoklipus. Tie tiks konvertēti cits pēc cita ar tiem pašiem iestatījumiem.';

  @override
  String get welcomeShareTitle => 'Tieši no galerijas';

  @override
  String get welcomeShareDescription =>
      'Galerijā pie video pieskarieties pogai „Kopīgot” un izvēlieties „Video pārveidotājs”.';

  @override
  String get welcomeExpertTitle => 'Eksperta režīms';

  @override
  String get welcomeExpertDescription =>
      'Varat pēc saviem ieskatiem izvēlēties kodeku, formātu, izšķirtspēju un bitu ātrumu, kā arī pievienot subtitrus.';

  @override
  String get welcomeOutro => 'Patīkamu konvertēšanu!';

  @override
  String get welcomeStart => 'Aiziet!';

  @override
  String get presetLabel => 'Sagatave';

  @override
  String get presetDefault => 'Noklusējuma';

  @override
  String get presetModified => 'Sagatave (mainīta)';

  @override
  String get presetNew => 'Jauna sagatave';

  @override
  String get presetSave => 'Saglabāt sagatavi';

  @override
  String get presetName => 'Nosaukums';

  @override
  String get presetSaveHint =>
      'Subtitru fails un saīsināšanas diapazons netiek saglabāti.';

  @override
  String get presetNameTaken => 'Šis nosaukums jau tiek izmantots.';

  @override
  String presetOverwriteContent(String name) {
    return '„$name” jau eksistē. Vai pārrakstīt?';
  }

  @override
  String get presetOverwrite => 'Pārrakstīt';

  @override
  String get presetRename => 'Pārdēvēt sagatavi';

  @override
  String get presetDelete => 'Dzēst sagatavi';

  @override
  String presetDeleteContent(String name) {
    return 'Vai dzēst sagatavi „$name”?';
  }

  @override
  String presetSaved(String name) {
    return 'Sagatave „$name” saglabāta.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'Subtitri tiek pastāvīgi iestrādāti attēlā. Tie ir redzami katrā atskaņotājā un vēlāk tos nevar izslēgt.\n\nAtbalsta SRT un ASS failus. Teksta izmērs, novietojums un pārslēdzami subtitri ir pieejami eksperta režīmā.';

  @override
  String get streamCopyLabel => 'Oriģināls (kopēt)';

  @override
  String get streamCopyInfoContent =>
      'Oriģināls (kopēt) saglabā celiņu nemainītu, bez pārkodēšanas. Tas notiek ļoti ātri un bez kvalitātes zuduma, taču arī fails nekļūst mazāks. Formāti, kas neatbalsta šo kodeku, ir atspējoti.';

  @override
  String get streamCopyVideoUse =>
      'Noderīgi, ja vēlaties konvertēt tikai skaņu un atstāt attēlu nemainītu.';

  @override
  String get streamCopyAudioUse =>
      'Ieteicams, ja vēlaties konvertēt tikai video un atstāt skaņu nemainītu.';

  @override
  String get streamCopyVideoHint =>
      'Video tiek kopēts bez izmaiņām. Kvalitāte, izšķirtspēja un kadru ātrums nemainās.';

  @override
  String streamCopyStartHint(String time) {
    return 'Kopēts video var sākties tikai ar atslēgkadru. Sākuma laiks: $time.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return '$format nevar ietvert subtitrus, kad video tiek kopēts. Izvēlieties citu formātu vai noņemiet subtitrus.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Videoklipi, kurus nevar kopēt un kuri tiks pārkodēti: $count';
  }
}
