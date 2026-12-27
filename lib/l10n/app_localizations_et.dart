// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Estonian (`et`).
class AppLocalizationsEt extends AppLocalizations {
  AppLocalizationsEt([String locale = 'et']) : super(locale);

  @override
  String get qualityLabel => 'Kvaliteet';

  @override
  String get quality2160pHigh => '2160p kõrge';

  @override
  String get quality2160pMedium => '2160p keskmine';

  @override
  String get quality2160pLow => '2160p madal';

  @override
  String get quality2160pVeryLow => '2160p väga madal';

  @override
  String get quality1440pHigh => '1440p kõrge';

  @override
  String get quality1440pMedium => '1440p keskmine';

  @override
  String get quality1440pLow => '1440p madal';

  @override
  String get quality1440pVeryLow => '1440p väga madal';

  @override
  String get quality1080pHigh => '1080p kõrge';

  @override
  String get quality1080pMedium => '1080p keskmine';

  @override
  String get quality1080pLow => '1080p madal';

  @override
  String get quality1080pVeryLow => '1080p väga madal';

  @override
  String get quality720pHigh => '720p kõrge';

  @override
  String get quality720pMedium => '720p keskmine';

  @override
  String get quality720pLow => '720p madal';

  @override
  String get quality720pVeryLow => '720p väga madal';

  @override
  String get quality480pHigh => '480p kõrge';

  @override
  String get quality480pMedium => '480p keskmine';

  @override
  String get quality480pLow => '480p madal';

  @override
  String get quality480pVeryLow => '480p väga madal';

  @override
  String get quality360pHigh => '360p kõrge';

  @override
  String get quality360pMedium => '360p keskmine';

  @override
  String get quality360pLow => '360p madal';

  @override
  String get quality360pVeryLow => '360p väga madal';

  @override
  String get mute => 'Vaigista';

  @override
  String get ok => 'OK';

  @override
  String get selectVideo => 'Vali video';

  @override
  String get videoLoading => 'Video laadimine…';

  @override
  String get modeNormal => 'Tavaline';

  @override
  String get modeExpert => 'Ekspert';

  @override
  String get invalidVideoFile => 'Palun vali sobiv videofail.';

  @override
  String sharedVideoReadError(String button) {
    return 'Jagatud videot ei õnnestunud lugeda. Ava see rakenduses nupuga „$button“.';
  }

  @override
  String get fileLoadError =>
      'Videot ei õnnestunud lugeda. Kopeeri see seadme sisemällu ja proovi uuesti.';

  @override
  String get errorDetails => 'Üksikasjad';

  @override
  String get previewNotAvailable =>
      'Eelvaade pole saadaval. Videot saab siiski teisendada.';

  @override
  String get previewNotAvailableLabel =>
      'Eelvaade pole saadaval\n(Eraldusvõime on selle seadme jaoks liiga kõrge)';

  @override
  String get noVideoLoaded => 'Palun laadi esmalt video.';

  @override
  String get cancelConversionTitle => 'Kas katkestada teisendamine?';

  @override
  String get cancelConversionContent =>
      'Teisendamisel seni tehtud töö läheb kaotsi.';

  @override
  String get continueConversion => 'Jätka';

  @override
  String get cancel => 'Tühista';

  @override
  String get discardVideoTitle => 'Kas loobuda videost?';

  @override
  String get discardVideoContent =>
      'Teisendatud video kustutatakse ja seda ei salvestata.';

  @override
  String get keep => 'Säilita';

  @override
  String get discard => 'Loobu';

  @override
  String get save => 'Salvesta';

  @override
  String get saveVideoDialogTitle => 'Salvesta video';

  @override
  String get savedSuccess => 'Salvestatud!';

  @override
  String get open => 'Ava';

  @override
  String get openGallery => 'Ava galerii';

  @override
  String get openVideo => 'Ava video';

  @override
  String get autoSaveTitle => 'Salvesta videod automaatselt galeriisse';

  @override
  String get autoSaveSubtitle =>
      'Videod salvestatakse pärast teisendamist automaatselt.';

  @override
  String get videoCodecTitle => 'Videokoodek';

  @override
  String get videoCodecSubtitle => 'Videokoodek teisendamiseks tavarežiimis';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC või AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 pakub parimat ühilduvust ja teisendab tavaliselt kiiremini.\n\nH.265/HEVC suudab luua võrreldava pildikvaliteedi juures väiksemaid faile, kuid teisendamine võtab kauem aega. Vanemad seadmed või rakendused ei pruugi tulemust esitada.\n\nAV1 on kaasaegne koodek väikeste failide jaoks. Vanemad seadmed ja rakendused ei suuda tulemust sageli esitada.\n\nKõik kodeerijad on rakenduses kaasas ega sõltu seadmesse installitud koodekitest.';

  @override
  String get saveError =>
      'Salvestamisel tekkis viga. Võimalik, et vaba salvestusruumi pole piisavalt.';

  @override
  String get saveErrorOutOfMemory =>
      'Faili salvestamiseks pole piisavalt töömälu. Proovi lühemat klippi või madalamat kvaliteeti.';

  @override
  String get conversionDone => 'Valmis!';

  @override
  String conversionProgress(String percent) {
    return 'Teisendamine: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Teisendamine ebaõnnestus: $error';
  }

  @override
  String get settingsTitle => 'Seaded';

  @override
  String get licensesTitle => 'Litsentsid';

  @override
  String get licensesSubtitle => 'Selle rakenduse avatud lähtekoodi litsentsid';

  @override
  String get gplLicenseTitle => 'GPL-3.0 litsentsitekst';

  @override
  String get sourceCodeTitle => 'Lähtekood (GitHub)';

  @override
  String get privacyPolicyTitle => 'Privaatsuspoliitika';

  @override
  String get adConsentTitle => 'Privaatsusseaded';

  @override
  String get imprintTitle => 'Väljaandja andmed';

  @override
  String get linkOpenError => 'Linki ei õnnestunud avada.';

  @override
  String get muteTooltip => 'Vaigistamise selgitus';

  @override
  String get muteInfoContent =>
      'Eemaldab teisendatud videost heli täielikult.\n\nKasulik nt taustamüra eemaldamiseks või faili mahu vähendamiseks.';

  @override
  String estimatedSize(String size) {
    return 'Hinnanguline maht: $size MB';
  }

  @override
  String get convertButton => 'Teisenda';

  @override
  String get crfLabel => 'Videokvaliteet (CRF)';

  @override
  String get crfInfoTitle => 'CRF — Videokvaliteet';

  @override
  String get crfInfoContent =>
      '18 → visuaalselt peaaegu kadudeta\n23 → tavaline (hea tasakaal)\n28 → märgatav kvaliteedikadu\n51 → madalaim kvaliteet\n\nSoovitatav: 18–28\n\nH.265: väärtus 28 annab märksa väiksemad failid ja veidi madalama pildikvaliteedi kui H.264 väärtus 23.';

  @override
  String get crfInfoContentWideScale =>
      '25 → visuaalselt peaaegu kadudeta\n30 → tavaline (hea tasakaal)\n38 → märgatav kvaliteedikadu\n63 → madalaim kvaliteet\n\nSoovitatav: 25–38\n\nVP9 ja AV1 kasutavad skaalat 0–63: sama väärtus vastab teistsugusele kvaliteedile kui H.264/H.265 puhul.';

  @override
  String get resolutionLabel => 'Eraldusvõime';

  @override
  String get resolutionInfoTitle => 'Levinumad eraldusvõimed';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 ×  720 — HD\n 854 ×  480 — 480p\n 640 ×  360 — 360p\n 426 ×  240 — 240p\n\nVihje: jäta üks väli tühjaks = teine arvutatakse proportsionaalselt.';

  @override
  String get widthLabel => 'Laius';

  @override
  String get heightLabel => 'Kõrgus';

  @override
  String get emptyEqualsOriginal => 'Tühi = originaal';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Kaadrit sekundis';

  @override
  String get fpsInfoContent =>
      'Orig  → säilita lähtevideo kaadrisagedus\n24    → kinostandard\n25    → PAL/TV-standard (Euroopa)\n30    → NTSC/TV, sotsiaalmeedia\n60    → sujuv, mängud, sport';

  @override
  String get audioBitrateLabel => 'Heli bitikiirus';

  @override
  String get silent => 'Hääletu';

  @override
  String get audioBitrateInfoContent =>
      'Hääletu  → heli puudub\n64 kbps  → kõne, taskuhäälingud\n96 kbps  → hea kõnekvaliteet\n128 kbps → muusika tavakvaliteediga\n192 kbps → kõrge helikvaliteet\n320 kbps → maksimaalne MP3-kvaliteet';

  @override
  String get audioCodecLabel => 'Helikoodek';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → parim ühilduvus ja tavaliselt kiirem kodeerimine\nH.265 → väiksemad failid võrreldava kvaliteedi juures, aeglasem kodeerimine\nVP9 → tõhus avatud koodek WebM-i ja MKV jaoks, aeglasem tarkvaraline kodeerimine\nAV1 → kaasaegne koodek väikeste failide jaoks, ainult tarkvaraline kodeerimine\nXvid → vanem MPEG-4 koodek AVI ja vanemate videopleierite jaoks\n\nAllpool olevad väljundvormingud lubatakse vastavalt valitud video- ja helikoodekile.';

  @override
  String get xvidLegacyLabel => 'Xvid (vananenud)';

  @override
  String get av1SlowHint =>
      'AV1 kasutab ainult tarkvaralist kodeerimist ja on palju aeglasem kui H.264/H.265.';

  @override
  String get av1HighResHint =>
      'Üle 720p eraldusvõime puhul kaalu esmalt pildi vähendamist.';

  @override
  String get audioCodecInfoContent =>
      'AAC → MP4-vormingu standardkoodek, parim ühilduvus\nMP3 → laialt levinud vanem koodek\nOpus → kaasaegne ja tõhus, sobib suurepäraselt WebM-i ja MKV jaoks\nAC3 → Dolby Digital, kuvatakse ainult ruumiheliga allikate puhul (≥ 3 kanalit)\nVorbis → avatud koodek WebM-i ja MKV jaoks\n\nMitteühilduvad väljundvormingud keelatakse automaatselt.';

  @override
  String get outputFormatLabel => 'Väljundvorming';

  @override
  String get outputFormatInfoContent =>
      'MP4 → universaalne, parim ühilduvus\nMKV → paindlik konteiner kõigile pakutavatele koodekitele\nMOV → Apple/QuickTime töövoogudele\nAVI → vanem vorming koodekiga Xvid\nMPEG-TS → TV ja voogedastuse transpordivoog\nWebM → kaasaegne veebivorming: VP9 ning Opus või Vorbis\n\nMitteühilduvad vormingud kuvatakse tuhmina. Mõne sellise valimisel rakendatakse automaatselt selle vaikevideokoodek ja vajadusel ühilduv helikoodek.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return '$videoCodec + $audioCodec on toetatud vormingutes: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'Väljundvorminguks määrati $format.';
  }

  @override
  String get orig => 'Orig';

  @override
  String get resolutionExplainTitle => 'Mida eraldusvõimed tähendavad?';

  @override
  String get resolutionExplainContent =>
      '360p  (640×360)   → väga väike fail,\nnt WhatsAppi jaoks\n\n480p  (854×480)   → standardlahutus (SD)\n\n720p  (1280×720)  → HD, sobib hästi mobiilseadmetele\n\n1080p (1920×1080) → Full HD, standard\n                          YouTube\'i ja TV jaoks\n\n„kõrge“, „keskmine“ ja „madal“ tähistavad kvaliteeti sama eraldusvõime juures — kõrgem = suurem fail.';

  @override
  String get resolutionTooltip => 'Eraldusvõimete selgitus';

  @override
  String get trimArea => 'Lõikevahemik';

  @override
  String trimStartLabel(String time) {
    return 'Algus: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Lõpp: $time';
  }

  @override
  String get trimStartHere => 'Algus siit';

  @override
  String get trimEndHere => 'Lõpp siin';

  @override
  String get trimNudgeEarlier => '0,1 s varem';

  @override
  String get trimNudgeLater => '0,1 s hiljem';

  @override
  String get adLoading => 'Reklaami laadimine…';

  @override
  String get convertedPrefix => 'teisendatud_';

  @override
  String get removeAdsTitle => 'Eemalda reklaamid';

  @override
  String removeAdsSubtitle(String price) {
    return 'Ühekordne ost – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Reklaamivaba ✓';

  @override
  String get removeAdsActiveSubtitle => 'Aitäh toetuse eest!';

  @override
  String get restorePurchasesTitle => 'Taasta ost';

  @override
  String get purchaseButton => 'Osta';

  @override
  String get purchaseError => 'Ost ebaõnnestus. Palun proovi uuesti.';

  @override
  String get purchaseSuccess => 'Aitäh! Reklaamid on välja lülitatud.';

  @override
  String get appName => 'Videomuundur';

  @override
  String get audioOnly => 'Ainult heli';

  @override
  String get audioOnlyTooltip => 'Ainult heli selgitus';

  @override
  String get audioOnlyInfoContent =>
      'Eraldab videost ainult heliraja — ilma pildita.\n\nTavarežiim: MP3 bitikiirusega 192 kbps.\nEkspertrežiim: koodek ja bitikiirus heliseadetest.\n\nKasulik nt videost muusika või taskuhäälingute salvestamiseks.';

  @override
  String get aspectLocked => 'Kuvasuhe lukustatud';

  @override
  String get aspectUnlocked => 'Kuvasuhe lukustamata';

  @override
  String get cpuWarningTitle => 'Suur fail';

  @override
  String get cpuWarningContent =>
      'See video on pikem kui 5 minutit. Vanemates seadmetes võib teisendamine põhjustada suurt protsessorikoormust — see on normaalne.\n\nVõid telefoni lihtsalt kõrvale panna; rakendus töötab taustal edasi.';

  @override
  String get cpuWarningCheckbox => 'Ära enam näita';

  @override
  String get storageWarningTitle => 'Pole piisavalt salvestusruumi';

  @override
  String storageWarningContent(String available, String required) {
    return 'Sinu seadmes on vaba ainult $available MB. Teisendamiseks on vaja umbes $required MB. Palun vabasta esmalt ruumi.';
  }

  @override
  String get feedbackTitle => 'Tagasiside ja tugi';

  @override
  String get feedbackSubtitle =>
      'Saada veateateid, ettepanekuid või tagasisidet';

  @override
  String get feedbackCategoryLabel => 'Kategooria';

  @override
  String get feedbackCategoryBug => 'Teata veast';

  @override
  String get feedbackCategoryFeature => 'Funktsioonisoov';

  @override
  String get feedbackCategoryFeedback => 'Üldine tagasiside';

  @override
  String get feedbackMessageHint => 'Kirjelda oma probleemi…';

  @override
  String get feedbackSendButton => 'Saada';

  @override
  String get notificationPermissionTitle => 'Taustal teisendamine';

  @override
  String get notificationPermissionContent =>
      'Luba teavitused, et teisendamine saaks jätkuda ka teiste rakenduste kasutamise ajal. Ilma selleta peab rakendus jääma avatuks.';

  @override
  String get notificationPermissionNotNow => 'Mitte praegu';

  @override
  String get notificationPermissionAllow => 'Luba';

  @override
  String get notificationPermissionDenied =>
      'Taustal teisendamiseks lülita teavitused sisse jaotises Seaded.';

  @override
  String get notificationPermissionOpenSettings => 'Seaded';

  @override
  String get backButton => 'Tagasi';

  @override
  String get appSettingsTitle => 'Rakenduse seaded';

  @override
  String get appSettingsSubtitle =>
      'Automaatne salvestamine ja privaatsusseaded';

  @override
  String get openSourceTitle => 'Avatud lähtekood';

  @override
  String get openSourceSubtitle => 'Litsentsid ja lähtekood';

  @override
  String get openSourceLicensesTitle => 'Avatud lähtekoodi litsentsid';

  @override
  String get legalSectionTitle => 'Õiguslik teave';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Kodeerimisrežiim';

  @override
  String get encodingModeCrf => 'Kvaliteet (CRF)';

  @override
  String get encodingModeBitrate => 'Bitikiirus';

  @override
  String get audioTrackLabel => 'Helirada';

  @override
  String get audioTrackAll => 'Kõik helirajad';

  @override
  String get audioTrackDefault => 'Vaikerada';

  @override
  String get audioTrackInfoContent =>
      'Mõnes videos on mitu helirada, näiteks eri keeltes. Vali, milline alles jätta.\n\nKui jätad alles kõik helirajad, läheb fail suuremaks. Nende vahel saab vahetada ainult pleierites, mis seda toetavad.\n\nEelvaade võib esitada teist helirada.';

  @override
  String get audioChannelsLabel => 'Helikanalid';

  @override
  String get audioChannelsInfoContent =>
      'Originaal → säilita allika kanalite paigutus\nStereo → 2.0 (vajadusel miksitakse alla)\nMono → 1 kanal (väikseim fail)\n5.1 → 6-kanaliline ruumiheli (ainult ruumiheliga allikate puhul)\n\nAllamiksimine (nt 5.1 → Stereo) on toetatud. Ülesmiksimist ei pakuta.';

  @override
  String get audioChannelOriginal => 'Originaal';

  @override
  String get audioChannelStereo => 'Stereo';

  @override
  String get audioChannelMono => 'Mono';

  @override
  String get targetBitrateLabel => 'Sihtbitikiirus';

  @override
  String get targetBitrateInfoTitle => 'Sihtbitikiirus';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → tugev tihendamine, sõnumirakendused\n4–8 Mbps → tavaline/hea kvaliteet 1080p puhul\n12 Mbps → kõrge kvaliteet 1080p / madal kvaliteet 4K puhul\n20 Mbps → 4K voogedastuse kvaliteet\n\nKohandatud väärtus: kasuta pliiatsiikooni (500–100000 kbps)\n\nErinevalt CRF-ist võib kvaliteet stseeniti kõikuda. Sama failimahu juures parema tulemuse saamiseks kasuta CRF-i.';

  @override
  String get targetBitrateWideScaleHint =>
      'Sama kvaliteedi jaoks piisab VP9 ja AV1 puhul umbes poolest siin näidatud bitikiirusest.';

  @override
  String get rateAppTitle => 'Hinda rakendust';

  @override
  String get proHintTitle => 'Kasuta reklaamideta';

  @override
  String get proHintBody =>
      'Ühekordse ostuga saad reklaamid rakendusest jäädavalt eemaldada.';

  @override
  String get proHintLater => 'Hiljem';

  @override
  String get restoreError =>
      'Oste ei õnnestunud taastada. Play Store pole praegu saadaval — palun proovi uuesti.';

  @override
  String get restoreNoPurchases => 'Varasemaid oste ei leitud.';

  @override
  String get hdrCodecSwitched =>
      'Tuvastati HDR-video — selle video jaoks kasutatakse koodekit H.265, et värvid säiliksid.';

  @override
  String get themeTitle => 'Välimus';

  @override
  String get themeSubtitle =>
      'Järgi süsteemi seadeid või vali hele või tume kujundus';

  @override
  String get themeSystem => 'Süsteem';

  @override
  String get themeLight => 'Hele';

  @override
  String get themeDark => 'Tume';

  @override
  String get targetBitrateEditTooltip => 'Sisesta bitikiirus';

  @override
  String targetBitrateRangeHint(String range) {
    return 'Lubatud vahemik: $range';
  }

  @override
  String get hwEncoderTitle => 'Riistvaraline kodeerija (kiire)';

  @override
  String get hwEncoderSubtitle =>
      'Palju kiirem, kuid vajab sama kvaliteedi jaoks umbes kahekordset bitikiirust. Ainult bitikiiruse režiimis.';

  @override
  String get hwEncoderHdrHint =>
      'HDR-video — teisendatakse tarkvaralise kodeerijaga, et HDR säiliks.';

  @override
  String get hwEncoderFallback =>
      'Riistvaraline kodeerimine ebaõnnestus — teisendatakse tarkvaralise kodeerijaga.';

  @override
  String hwEncoderContainerHint(String format) {
    return 'Riistvaraline kodeerija ei toeta vormingut $format — video teisendatakse selles vormingus tarkvaralise kodeerijaga.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Riistvaraline kodeerija lülitati välja — see toetab ainult bitikiiruse režiimi.';

  @override
  String get resolutionPresetLabel => 'Eelseadistus';

  @override
  String get resolutionOriginal => 'Originaal';

  @override
  String get resolutionCustom => 'Kohandatud';

  @override
  String get aspectRatioLabel => 'Kuvasuhe';

  @override
  String get aspectOriginal => 'Originaal';

  @override
  String get aspectCustom => 'Kohandatud';

  @override
  String get fitModeLabel => 'Sobitamine';

  @override
  String get fitPad => 'Ribad';

  @override
  String get fitCrop => 'Kärbi';

  @override
  String get fitStretch => 'Venita';

  @override
  String get fitModeInfoContent =>
      'Sihtkuvasuhe erineb video kuvasuhtest.\n\nRibad → kogu pilt jääb nähtavale, ülejäänu täidavad mustad ribad\nKärbi → pildi keskosa jääb alles, servad lõigatakse ära\nVenita → pilti venitatakse kogu kaadri täitmiseks, nii et pildi proportsioonid moonduvad';

  @override
  String get deleteOriginal => 'Kustuta originaal';

  @override
  String get originalTrashed =>
      'Originaal teisaldati prügikasti — saad selle sealt taastada.';

  @override
  String get originalTrashFailed => 'Originaali ei õnnestunud kustutada.';

  @override
  String get burnInSubtitlesLabel => 'Lisa subtiitrid';

  @override
  String get burnInSubtitlesInfoContent =>
      'Püsivad: subtiitrid joonistatakse otse videopildile. Need on nähtavad igas videopleieris ja neid ei saa hiljem välja lülitada. Kui HDR säilib, võivad subtiitrid paista väga eredad.\n\nLülitatavad: subtiitrid lisatakse eraldi rajana, mida saab videopleieris sisse või välja lülitada. Kõik videopleierid neid ei kuva ja video jagamisel lähevad need sageli kaduma. Pole saadaval AVI- ja MPEG-TS-vormingus.\n\nToetab SRT- ja ASS-faile. ASS-subtiitrite kujundus ja paigutus säilivad täielikult režiimis „Püsivad“ ja MKV-failides. Teised vormingud säilitavad vaid osa kujundusest ega säilita paigutust.';

  @override
  String get subtitleModeBurnIn => 'Püsivad';

  @override
  String get subtitleModeTrack => 'Lülitatavad';

  @override
  String get subtitleTrackEmpty => 'Valitud videolõigus puuduvad subtiitrid.';

  @override
  String get sharedVideoBusy =>
      'Palun lõpeta esmalt praegune teisendamine ja jaga videot seejärel uuesti.';

  @override
  String get burnInSubtitlesSelect => 'Vali SRT- või ASS-fail';

  @override
  String get burnInSubtitlesRemove => 'Eemalda subtiitrifail';

  @override
  String get burnInSubtitlesUnsupported => 'Palun vali .srt- või .ass-fail.';

  @override
  String get burnInSubtitlesInvalid =>
      'Seda subtiitrifaili ei õnnestunud lugeda või see ei sisalda kehtivaid subtiitreid.';

  @override
  String get burnInSubtitlesMissing =>
      'Subtiitrifail pole enam saadaval. Palun vali see uuesti.';

  @override
  String get subtitleTextSizeLabel => 'Teksti suurus';

  @override
  String get subtitleTextSizeSmall => 'Väike';

  @override
  String get subtitleTextSizeMedium => 'Keskmine';

  @override
  String get subtitleTextSizeLarge => 'Suur';

  @override
  String get subtitlePositionLabel => 'Asukoht';

  @override
  String get subtitlePositionBottom => 'All';

  @override
  String get subtitlePositionTop => 'Üleval';

  @override
  String get subtitleBackgroundTitle => 'Hall taust';

  @override
  String batchSummary(int count, String duration) {
    return '$count videot · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'Lõikamine ja subtiitrid on saadaval ainult ühe video puhul.';

  @override
  String batchUnreadable(int count) {
    return 'Videod, mida ei õnnestunud lugeda, jäeti välja ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'Lisati ainult esimesed $max videot.';
  }

  @override
  String get batchRemoveVideo => 'Eemalda';

  @override
  String get batchAudioFolderTitle => 'Salvesta helifailid';

  @override
  String get batchAudioFolderContent =>
      'Vali helifailidele kaust. Kõik sellest videovalikust loodud helifailid salvestatakse sinna.';

  @override
  String get batchChooseFolder => 'Vali kaust';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Video $current / $total';
  }

  @override
  String get batchSkipVideo => 'Jäta video vahele';

  @override
  String get batchCancelContent => 'Juba valmis videod jäävad salvestatuks.';

  @override
  String get batchStatusWaiting => 'Ootel';

  @override
  String get batchStatusSaved => 'Salvestatud';

  @override
  String get batchStatusFailed => 'Ebaõnnestus';

  @override
  String get batchStatusSkipped => 'Vahele jäetud';

  @override
  String batchResult(int saved, int total) {
    return 'Salvestatud $saved / $total';
  }

  @override
  String get batchDeleteOriginals => 'Kustuta originaalid';

  @override
  String get batchOriginalsTrashed =>
      'Originaalid teisaldati prügikasti — saad need sealt taastada.';

  @override
  String get batchStatusNoAudio => 'Helita';

  @override
  String get noAudioTrack => 'Sellel videol puudub helirada.';

  @override
  String get batchNoAudioTracks => 'Ühelgi neist videotest pole helirada.';

  @override
  String get welcomeTitle => 'Tere tulemast rakendusse Videomuundur';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'Puuduta „$selectButton“, vali kvaliteet ja seejärel „$convertButton“. Kõik toimub otse sinu telefonis ja videoid ei laadita kunagi üles.';
  }

  @override
  String get welcomeDiscover => 'Avasta rohkem';

  @override
  String get welcomeBatchTitle => 'Mitu videot korraga';

  @override
  String get welcomeBatchDescription =>
      'Vali failivalijast mitu videot. Need teisendatakse järjest samade seadetega.';

  @override
  String get welcomeShareTitle => 'Otse galeriist';

  @override
  String get welcomeShareDescription =>
      'Puuduta galeriis video juures „Jaga“ ja vali „Videomuundur“.';

  @override
  String get welcomeExpertTitle => 'Ekspertrežiim';

  @override
  String get welcomeExpertDescription =>
      'Vali ise koodek, vorming, eraldusvõime ja bitikiirus ning lisa subtiitrid.';

  @override
  String get welcomeOutro => 'Head teisendamist!';

  @override
  String get welcomeStart => 'Alusta';

  @override
  String get presetLabel => 'Eelseadistus';

  @override
  String get presetDefault => 'Vaikimisi';

  @override
  String get presetModified => 'Eelseadistus (muudetud)';

  @override
  String get presetNew => 'Uus eelseadistus';

  @override
  String get presetSave => 'Salvesta eelseadistus';

  @override
  String get presetName => 'Nimi';

  @override
  String get presetSaveHint =>
      'Subtiitrifaili ja lõikevahemikku ei salvestata.';

  @override
  String get presetNameTaken => 'See nimi on juba kasutusel.';

  @override
  String presetOverwriteContent(String name) {
    return '„$name“ on juba olemas. Kas kirjutada üle?';
  }

  @override
  String get presetOverwrite => 'Kirjuta üle';

  @override
  String get presetRename => 'Nimeta eelseadistus ümber';

  @override
  String get presetDelete => 'Kustuta eelseadistus';

  @override
  String presetDeleteContent(String name) {
    return 'Kas kustutada eelseadistus „$name“?';
  }

  @override
  String presetSaved(String name) {
    return 'Eelseadistus „$name“ salvestati.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'Subtiitrid joonistatakse püsivalt pildile. Need on nähtavad igas videopleieris ja neid ei saa hiljem välja lülitada.\n\nToetab SRT- ja ASS-faile. Sätteid „Teksti suurus“ ja „Asukoht“ ning subtiitrirežiimi „Lülitatavad“ saad kasutada ekspertrežiimis.';

  @override
  String get streamCopyLabel => 'Originaal (kopeeri)';

  @override
  String get streamCopyInfoContent =>
      '„Originaal (kopeeri)“ jätab raja muutmata kujul alles, ilma uuesti kodeerimata. See on väga kiire ega vähenda kvaliteeti, kuid fail ei muutu ka väiksemaks. Vormingud, mis seda koodekit ei toeta, on keelatud.';

  @override
  String get streamCopyVideoUse =>
      'Kasulik, kui soovid teisendada ainult heli ja jätta pildi muutmata.';

  @override
  String get streamCopyAudioUse =>
      'Soovitatav, kui soovid teisendada ainult video ja jätta heli muutmata.';

  @override
  String get streamCopyVideoHint =>
      'Video kopeeritakse muutmata kujul. Kvaliteet, eraldusvõime ja kaadrisagedus jäävad samaks nagu originaalis.';

  @override
  String streamCopyStartHint(String time) {
    return 'Kopeeritud video saab alata ainult võtmekaadrist. Video algab ajahetkel $time.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return '$format ei toeta video kopeerimisel subtiitreid. Vali teine vorming või eemalda subtiitrid.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Videod, mida ei saa kopeerida ja mis kodeeritakse uuesti: $count';
  }
}
