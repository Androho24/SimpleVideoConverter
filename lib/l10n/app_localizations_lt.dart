// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Lithuanian (`lt`).
class AppLocalizationsLt extends AppLocalizations {
  AppLocalizationsLt([String locale = 'lt']) : super(locale);

  @override
  String get qualityLabel => 'Kokybė';

  @override
  String get quality2160pHigh => '2160p aukšta';

  @override
  String get quality2160pMedium => '2160p vidutinė';

  @override
  String get quality2160pLow => '2160p žema';

  @override
  String get quality2160pVeryLow => '2160p labai žema';

  @override
  String get quality1440pHigh => '1440p aukšta';

  @override
  String get quality1440pMedium => '1440p vidutinė';

  @override
  String get quality1440pLow => '1440p žema';

  @override
  String get quality1440pVeryLow => '1440p labai žema';

  @override
  String get quality1080pHigh => '1080p aukšta';

  @override
  String get quality1080pMedium => '1080p vidutinė';

  @override
  String get quality1080pLow => '1080p žema';

  @override
  String get quality1080pVeryLow => '1080p labai žema';

  @override
  String get quality720pHigh => '720p aukšta';

  @override
  String get quality720pMedium => '720p vidutinė';

  @override
  String get quality720pLow => '720p žema';

  @override
  String get quality720pVeryLow => '720p labai žema';

  @override
  String get quality480pHigh => '480p aukšta';

  @override
  String get quality480pMedium => '480p vidutinė';

  @override
  String get quality480pLow => '480p žema';

  @override
  String get quality480pVeryLow => '480p labai žema';

  @override
  String get quality360pHigh => '360p aukšta';

  @override
  String get quality360pMedium => '360p vidutinė';

  @override
  String get quality360pLow => '360p žema';

  @override
  String get quality360pVeryLow => '360p labai žema';

  @override
  String get mute => 'Nutildyti';

  @override
  String get ok => 'Gerai';

  @override
  String get selectVideo => 'Pasirinkti vaizdo įrašą';

  @override
  String get videoLoading => 'Atveriamas vaizdo įrašas…';

  @override
  String get modeNormal => 'Įprastas';

  @override
  String get modeExpert => 'Eksperto';

  @override
  String get invalidVideoFile => 'Pasirinkite tinkamą vaizdo įrašo failą.';

  @override
  String sharedVideoReadError(String button) {
    return 'Nepavyko nuskaityti bendrinto vaizdo įrašo. Atidarykite jį programėlėje naudodami „$button“.';
  }

  @override
  String get fileLoadError =>
      'Nepavyko nuskaityti vaizdo įrašo. Nukopijuokite jį į vidinę įrenginio atmintį ir bandykite dar kartą.';

  @override
  String get errorDetails => 'Išsamiau';

  @override
  String get previewNotAvailable =>
      'Peržiūra nepasiekiama. Vaizdo įrašą vis tiek galima konvertuoti.';

  @override
  String get previewNotAvailableLabel =>
      'Peržiūra nepasiekiama\n(Per didelė raiška šiam įrenginiui)';

  @override
  String get noVideoLoaded => 'Pirmiausia pasirinkite vaizdo įrašą.';

  @override
  String get cancelConversionTitle => 'Atšaukti konvertavimą?';

  @override
  String get cancelConversionContent => 'Konvertavimo eiga bus prarasta.';

  @override
  String get continueConversion => 'Tęsti';

  @override
  String get cancel => 'Atšaukti';

  @override
  String get discardVideoTitle => 'Atmesti vaizdo įrašą?';

  @override
  String get discardVideoContent =>
      'Konvertuotas vaizdo įrašas bus ištrintas ir nebus išsaugotas.';

  @override
  String get keep => 'Palikti';

  @override
  String get discard => 'Atmesti';

  @override
  String get save => 'Išsaugoti';

  @override
  String get saveVideoDialogTitle => 'Išsaugoti vaizdo įrašą';

  @override
  String get savedSuccess => 'Išsaugota!';

  @override
  String get open => 'Atidaryti';

  @override
  String get openGallery => 'Atidaryti galeriją';

  @override
  String get openVideo => 'Atidaryti įrašą';

  @override
  String get autoSaveTitle => 'Automatiškai išsaugoti galerijoje';

  @override
  String get autoSaveSubtitle =>
      'Po konvertavimo vaizdo įrašai išsaugomi automatiškai.';

  @override
  String get videoCodecTitle => 'Vaizdo kodekas';

  @override
  String get videoCodecSubtitle =>
      'Vaizdo kodekas konvertavimui įprastu režimu';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC ar AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 užtikrina geriausią suderinamumą ir paprastai konvertuoja greičiau.\n\nH.265/HEVC gali sukurti mažesnius failus esant panašiai vaizdo kokybei, tačiau konvertavimas trunka ilgiau. Senesni įrenginiai ar programėlės gali neatkurti rezultato.\n\nAV1 yra modernus kodekas, skirtas mažiems failams. Senesni įrenginiai ir programėlės dažnai negali atkurti rezultato.\n\nVisi koduotuvai yra įtraukti į programėlę ir nepriklauso nuo įrenginyje įdiegtų kodekų.';

  @override
  String get saveError =>
      'Klaida išsaugant. Gali trūkti laisvos vietos saugykloje.';

  @override
  String get saveErrorOutOfMemory =>
      'Nepakanka operatyviosios atminties šiam failui išsaugoti. Pabandykite pasirinkti trumpesnį įrašą arba žemesnę kokybę.';

  @override
  String get conversionDone => 'Atlikta!';

  @override
  String conversionProgress(String percent) {
    return 'Konvertuojama: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Konvertavimas nepavyko: $error';
  }

  @override
  String get settingsTitle => 'Nustatymai';

  @override
  String get licensesTitle => 'Licencijos';

  @override
  String get licensesSubtitle => 'Šios programėlės atvirojo kodo licencijos';

  @override
  String get gplLicenseTitle => 'GPL-3.0 licencijos tekstas';

  @override
  String get sourceCodeTitle => 'Pirminis kodas (GitHub)';

  @override
  String get privacyPolicyTitle => 'Privatumo politika';

  @override
  String get adConsentTitle => 'Privatumo nustatymai';

  @override
  String get imprintTitle => 'Rekvizitai';

  @override
  String get linkOpenError => 'Nepavyko atidaryti nuorodos.';

  @override
  String get muteTooltip => 'Apie nutildymą';

  @override
  String get muteInfoContent =>
      'Visiškai pašalina garsą iš konvertuoto vaizdo įrašo.\n\nNaudinga, pvz., norint pašalinti foninį triukšmą arba sumažinti failo dydį.';

  @override
  String estimatedSize(String size) {
    return 'Numatomas dydis: $size MB';
  }

  @override
  String get convertButton => 'Konvertuoti';

  @override
  String get crfLabel => 'Vaizdo kokybė (CRF)';

  @override
  String get crfInfoTitle => 'CRF — vaizdo kokybė';

  @override
  String get crfInfoContent =>
      '18 → vizualiai beveik be nuostolių\n23 → standartinė (geras balansas)\n28 → pastebimas kokybės sumažėjimas\n51 → žemiausia kokybė\n\nRekomenduojama: 18–28\n\nNaudojant H.265 (28), failai gerokai mažesni, o vaizdo kokybė šiek tiek prastesnė nei naudojant H.264 (23).';

  @override
  String get crfInfoContentWideScale =>
      '25 → vizualiai beveik be nuostolių\n30 → standartinė (geras balansas)\n38 → pastebimas kokybės sumažėjimas\n63 → žemiausia kokybė\n\nRekomenduojama: 25–38\n\nVP9 ir AV1 naudoja 0–63 skalę: ta pati reikšmė atitinka kitokią kokybę nei naudojant H.264/H.265.';

  @override
  String get resolutionLabel => 'Raiška';

  @override
  String get resolutionInfoTitle => 'Įprastos raiškos';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 ×  720 — HD\n 854 ×  480 — 480p\n 640 ×  360 — 360p\n 426 ×  240 — 240p\n\nPatarimas: palikite vieną lauką tuščią = kitas bus apskaičiuotas proporcingai.';

  @override
  String get widthLabel => 'Plotis';

  @override
  String get heightLabel => 'Aukštis';

  @override
  String get emptyEqualsOriginal => 'Tuščia = originalas';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Kadrai per sekundę';

  @override
  String get fpsInfoContent =>
      'Orig. → išlaikyti pradinį vaizdo įrašo FPS\n24    → kino standartas\n25    → PAL/TV standartas (Europa)\n30    → NTSC/TV, socialiniai tinklai\n60    → sklandus vaizdas, žaidimai, sportas';

  @override
  String get audioBitrateLabel => 'Garso bitų sparta';

  @override
  String get silent => 'Be garso';

  @override
  String get audioBitrateInfoContent =>
      'Be garso → jokio garso\n64 kbps  → balsas, tinklalaidės\n96 kbps  → gera balso kokybė\n128 kbps → įprasta muzikos kokybė\n192 kbps → aukšta garso kokybė\n320 kbps → maksimali MP3 kokybė';

  @override
  String get audioCodecLabel => 'Garso kodekas';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → geriausias suderinamumas ir paprastai greitesnis kodavimas\nH.265 → mažesni failai esant panašiai kokybei, lėtesnis kodavimas\nVP9 → efektyvus atvirasis kodekas, skirtas WebM ir MKV, lėtesnis programinis kodavimas\nAV1 → modernus kodekas mažiems failams, tik programinis kodavimas\nXvid → pasenęs MPEG-4 kodekas, skirtas AVI ir senesniems grotuvams\n\nŽemiau esantys išvesties formatai įjungiami pagal pasirinktus vaizdo ir garso kodekus.';

  @override
  String get xvidLegacyLabel => 'Xvid (pasenęs)';

  @override
  String get av1SlowHint =>
      'AV1 naudoja tik programinį kodavimą ir yra gerokai lėtesnis nei H.264/H.265.';

  @override
  String get av1HighResHint =>
      'Esant didesnei nei 720p raiškai, verta pirmiausia ją sumažinti.';

  @override
  String get audioCodecInfoContent =>
      'AAC → MP4 standartas, geriausias suderinamumas\nMP3 → plačiai naudojamas senesnis kodekas\nOpus → modernus ir efektyvus, idealiai tinka WebM ir MKV\nAC3 → Dolby Digital, rodomas tik erdvinio garso šaltiniams (≥ 3 kanalai)\nVorbis → atvirasis kodekas, skirtas WebM ir MKV\n\nNesuderinami išvesties formatai išjungiami automatiškai.';

  @override
  String get outputFormatLabel => 'Išvesties formatas';

  @override
  String get outputFormatInfoContent =>
      'MP4 → universalus, geriausias suderinamumas\nMKV → lankstus konteineris visiems siūlomiems kodekams\nMOV → „Apple“ / „QuickTime“ darbo eigoms\nAVI → pasenęs formatas su Xvid\nMPEG-TS → TV ir transliacijų transporto srautas\nWebM → modernus žiniatinklio formatas su VP9 ir Opus arba Vorbis\n\nNesuderinami formatai rodomi pritemdyti. Pasirinkus vieną jų, automatiškai pritaikomas numatytasis vaizdo kodekas ir, jei reikia, suderinamas garso kodekas.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return 'Šie formatai palaiko kodekų derinį $videoCodec + $audioCodec: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'Išvesties formatas pakeistas į $format.';
  }

  @override
  String get orig => 'Orig.';

  @override
  String get resolutionExplainTitle => 'Ką reiškia raiškos?';

  @override
  String get resolutionExplainContent =>
      '360p  (640×360)   → labai mažas failas,\npvz., siųsti per „WhatsApp“\n\n480p  (854×480)   → standartinė raiška (SD)\n\n720p  (1280×720)  → HD, tinka mobiliesiems įrenginiams\n\n1080p (1920×1080) → Full HD, standartinė raiška\n                          „YouTube“ platformai ir televizijai\n\nAukšta / vidutinė / žema nurodo kokybę esant tai pačiai raiškai — aukštesnė = didesnis failas.';

  @override
  String get resolutionTooltip => 'Apie raiškas';

  @override
  String get trimArea => 'Trumpinimo intervalas';

  @override
  String trimStartLabel(String time) {
    return 'Pradžia: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Pabaiga: $time';
  }

  @override
  String get trimStartHere => 'Pradėti čia';

  @override
  String get trimEndHere => 'Baigti čia';

  @override
  String get trimNudgeEarlier => '0,1 s anksčiau';

  @override
  String get trimNudgeLater => '0,1 s vėliau';

  @override
  String get adLoading => 'Įkeliama reklama…';

  @override
  String get convertedPrefix => 'konvertuotas_';

  @override
  String get removeAdsTitle => 'Pašalinti reklamą';

  @override
  String removeAdsSubtitle(String price) {
    return 'Vienkartinis pirkimas – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Be reklamos ✓';

  @override
  String get removeAdsActiveSubtitle => 'Ačiū už jūsų palaikymą!';

  @override
  String get restorePurchasesTitle => 'Atkurti pirkimą';

  @override
  String get purchaseButton => 'Pirkti';

  @override
  String get purchaseError => 'Pirkimas nepavyko. Bandykite dar kartą.';

  @override
  String get purchaseSuccess => 'Ačiū! Reklama išjungta.';

  @override
  String get appName => 'Vaizdo keitiklis';

  @override
  String get audioOnly => 'Tik garsas';

  @override
  String get audioOnlyTooltip => 'Apie režimą „Tik garsas“';

  @override
  String get audioOnlyInfoContent =>
      'Išskiria tik garso takelį iš vaizdo įrašo — be vaizdo.\n\nĮprastas režimas: MP3, 192 kbps.\nEksperto režimas: kodekas ir bitų sparta iš garso nustatymų.\n\nNaudinga, pvz., norint išsaugoti muziką ar tinklalaides iš vaizdo įrašų.';

  @override
  String get aspectLocked => 'Kraštinių santykis užrakintas';

  @override
  String get aspectUnlocked => 'Kraštinių santykis atrakintas';

  @override
  String get cpuWarningTitle => 'Didelis failas';

  @override
  String get cpuWarningContent =>
      'Šis vaizdo įrašas ilgesnis nei 5 minutės. Senesniuose įrenginiuose konvertavimas gali stipriai apkrauti procesorių — tai normalu.\n\nGalite tiesiog padėti telefoną į šalį, programėlė toliau veiks fone.';

  @override
  String get cpuWarningCheckbox => 'Daugiau nerodyti';

  @override
  String get storageWarningTitle => 'Nepakanka vietos saugykloje';

  @override
  String storageWarningContent(String available, String required) {
    return 'Jūsų įrenginyje liko tik $available MB laisvos vietos. Konvertavimui reikia maždaug $required MB. Pirmiausia atlaisvinkite vietos.';
  }

  @override
  String get feedbackTitle => 'Atsiliepimai ir pagalba';

  @override
  String get feedbackSubtitle =>
      'Siųskite klaidų pranešimus, pasiūlymus ar atsiliepimus';

  @override
  String get feedbackCategoryLabel => 'Kategorija';

  @override
  String get feedbackCategoryBug => 'Pranešti apie klaidą';

  @override
  String get feedbackCategoryFeature => 'Funkcijos pasiūlymas';

  @override
  String get feedbackCategoryFeedback => 'Bendras atsiliepimas';

  @override
  String get feedbackMessageHint => 'Aprašykite savo problemą…';

  @override
  String get feedbackSendButton => 'Siųsti';

  @override
  String get notificationPermissionTitle => 'Konvertavimas fone';

  @override
  String get notificationPermissionContent =>
      'Leiskite programėlei rodyti pranešimus, kad konvertavimas galėtų tęstis, kol naudojatės kitomis programėlėmis. Be šio leidimo programėlė turi likti atidaryta.';

  @override
  String get notificationPermissionNotNow => 'Ne dabar';

  @override
  String get notificationPermissionAllow => 'Leisti';

  @override
  String get notificationPermissionDenied =>
      'Įjunkite pranešimus skiltyje „Nustatymai“, kad galėtumėte konvertuoti fone.';

  @override
  String get notificationPermissionOpenSettings => 'Nustatymai';

  @override
  String get backButton => 'Atgal';

  @override
  String get appSettingsTitle => 'Programėlės nustatymai';

  @override
  String get appSettingsSubtitle =>
      'Automatinis išsaugojimas ir privatumo nustatymai';

  @override
  String get openSourceTitle => 'Atvirasis kodas';

  @override
  String get openSourceSubtitle => 'Licencijos ir pirminis kodas';

  @override
  String get openSourceLicensesTitle => 'Atvirojo kodo licencijos';

  @override
  String get legalSectionTitle => 'Teisinė informacija';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Kodavimo režimas';

  @override
  String get encodingModeCrf => 'Kokybė (CRF)';

  @override
  String get encodingModeBitrate => 'Bitų sparta';

  @override
  String get audioTrackLabel => 'Garso takelis';

  @override
  String get audioTrackAll => 'Visi garso takeliai';

  @override
  String get audioTrackDefault => 'Numatytasis takelis';

  @override
  String get audioTrackInfoContent =>
      'Kai kuriuose vaizdo įrašuose yra keli garso takeliai, pavyzdžiui, skirtingomis kalbomis. Pasirinkite, kurį palikti.\n\nJei paliksite visus garso takelius, failas bus didesnis. Perjungti juos galima tik grotuvuose, kurie tai palaiko.\n\nPeržiūroje gali būti leidžiamas kitas garso takelis.';

  @override
  String get audioChannelsLabel => 'Garso kanalai';

  @override
  String get audioChannelsInfoContent =>
      'Pradinis → išlaikyti pradinį kanalų išdėstymą\nStereo → 2.0 (prireikus sujungiama)\nMono → 1 kanalas (mažiausias failas)\n5.1 → 6 kanalų erdvinis garsas (tik erdvinio garso šaltiniams)\n\nPalaikomas kanalų sujungimas (pvz., 5.1 → Stereo). Kanalų skaičiaus didinimas nesiūlomas.';

  @override
  String get audioChannelOriginal => 'Pradinis';

  @override
  String get audioChannelStereo => 'Stereo';

  @override
  String get audioChannelMono => 'Mono';

  @override
  String get targetBitrateLabel => 'Tikslinė bitų sparta';

  @override
  String get targetBitrateInfoTitle => 'Tikslinė bitų sparta';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → stiprus glaudinimas, susirašinėjimo programėlėms\n4–8 Mbps → standartinė / gera kokybė esant 1080p\n12 Mbps → aukšta kokybė esant 1080p / žema kokybė esant 4K\n20 Mbps → 4K transliavimo kokybė\n\nPasirinktinė reikšmė: naudokite pieštuko piktogramą (500–100000 kbps)\n\nSkirtingai nei naudojant CRF, kokybė gali skirtis priklausomai nuo scenos. Norėdami geresnių rezultatų esant tam pačiam failo dydžiui, naudokite CRF.';

  @override
  String get targetBitrateWideScaleHint =>
      'Naudojant VP9 ir AV1, tai pačiai kokybei pasiekti pakanka maždaug pusės čia nurodytos bitų spartos.';

  @override
  String get rateAppTitle => 'Įvertinti programėlę';

  @override
  String get proHintTitle => 'Naudokite be reklamos';

  @override
  String get proHintBody =>
      'Vienkartiniu pirkimu galite visam laikui pašalinti reklamą iš programėlės.';

  @override
  String get proHintLater => 'Vėliau';

  @override
  String get restoreError =>
      'Nepavyko atkurti pirkimų. „Play Store“ šiuo metu nepasiekiama — bandykite dar kartą.';

  @override
  String get restoreNoPurchases => 'Ankstesnių pirkimų nerasta.';

  @override
  String get hdrCodecSwitched =>
      'Aptiktas HDR vaizdo įrašas — šiam įrašui naudojamas H.265, kad išliktų spalvos.';

  @override
  String get themeTitle => 'Išvaizda';

  @override
  String get themeSubtitle =>
      'Naudoti sistemos nustatymą arba šviesią ar tamsią temą';

  @override
  String get themeSystem => 'Sistemos';

  @override
  String get themeLight => 'Šviesi';

  @override
  String get themeDark => 'Tamsi';

  @override
  String get targetBitrateEditTooltip => 'Įvesti bitų spartą';

  @override
  String targetBitrateRangeHint(String range) {
    return 'Leistinas intervalas: $range';
  }

  @override
  String get hwEncoderTitle => 'Aparatinis koduotuvas (greitas)';

  @override
  String get hwEncoderSubtitle =>
      'Daug greitesnis, bet tai pačiai kokybei reikia maždaug dvigubai didesnės bitų spartos. Tik bitų spartos režimu.';

  @override
  String get hwEncoderHdrHint =>
      'HDR vaizdo įrašas — jis bus konvertuojamas programiniu koduotuvu, kad išliktų HDR.';

  @override
  String get hwEncoderFallback =>
      'Nepavyko panaudoti aparatinio koduotuvo — konvertuojama programiniu koduotuvu.';

  @override
  String hwEncoderContainerHint(String format) {
    return 'Aparatinis koduotuvas nepalaiko formato $format — vaizdo įrašas bus konvertuojamas programiniu koduotuvu.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Aparatinis koduotuvas išjungtas — jis palaiko tik bitų spartos režimą.';

  @override
  String get resolutionPresetLabel => 'Šablonas';

  @override
  String get resolutionOriginal => 'Originali';

  @override
  String get resolutionCustom => 'Pasirinktinė';

  @override
  String get aspectRatioLabel => 'Kraštinių santykis';

  @override
  String get aspectOriginal => 'Originalus';

  @override
  String get aspectCustom => 'Pasirinktinis';

  @override
  String get fitModeLabel => 'Pritaikymas';

  @override
  String get fitPad => 'Juostos';

  @override
  String get fitCrop => 'Apkirpimas';

  @override
  String get fitStretch => 'Ištempimas';

  @override
  String get fitModeInfoContent =>
      'Pasirinktas kraštinių santykis skiriasi nuo pradinio.\n\nJuostos → matomas visas vaizdas, likusią dalį užpildo juodos juostos\nApkirpimas → paliekamas vaizdo centras, kraštai pašalinami\nIštempimas → vaizdas ištempiamas ir iškraipomas, kad užpildytų kadrą';

  @override
  String get deleteOriginal => 'Ištrinti originalą';

  @override
  String get originalTrashed =>
      'Originalas perkeltas į šiukšlinę — iš ten galite jį atkurti.';

  @override
  String get originalTrashFailed => 'Nepavyko ištrinti originalo.';

  @override
  String get burnInSubtitlesLabel => 'Pridėti subtitrus';

  @override
  String get burnInSubtitlesInfoContent =>
      'Nuolatiniai: subtitrai įrašomi tiesiai į vaizdą. Jie matomi kiekviename grotuve ir vėliau jų nebegalima išjungti. Jei vaizdo įrašas išsaugomas su HDR, subtitrai gali atrodyti labai ryškūs.\n\nPerjungiami: subtitrai pridedami kaip atskiras takelis, kurį grotuve galima įjungti arba išjungti. Ne kiekvienas grotuvas juos rodo, o bendrinant vaizdo įrašą jie dažnai prarandami. Šio režimo negalima naudoti su AVI ir MPEG-TS.\n\nPalaikomi SRT ir ASS failai. ASS formatavimas ir subtitrų padėtys visiškai išsaugomi naudojant režimą „Nuolatiniai“ arba MKV formatą. Naudojant kitus formatus išlieka tik dalis formatavimo, o padėtys neišsaugomos.';

  @override
  String get subtitleModeBurnIn => 'Nuolatiniai';

  @override
  String get subtitleModeTrack => 'Perjungiami';

  @override
  String get subtitleTrackEmpty =>
      'Pasirinktoje vaizdo įrašo dalyje subtitrų nėra.';

  @override
  String get sharedVideoBusy =>
      'Pirmiausia užbaikite dabartinį konvertavimą, tada bendrinkite vaizdo įrašą dar kartą.';

  @override
  String get burnInSubtitlesSelect => 'Pasirinkti SRT arba ASS failą';

  @override
  String get burnInSubtitlesRemove => 'Pašalinti subtitrų failą';

  @override
  String get burnInSubtitlesUnsupported => 'Pasirinkite .srt arba .ass failą.';

  @override
  String get burnInSubtitlesInvalid =>
      'Šio subtitrų failo nepavyko nuskaityti arba jame nėra tinkamų subtitrų.';

  @override
  String get burnInSubtitlesMissing =>
      'Subtitrų failas nebepasiekiamas. Pasirinkite jį dar kartą.';

  @override
  String get subtitleTextSizeLabel => 'Teksto dydis';

  @override
  String get subtitleTextSizeSmall => 'Mažas';

  @override
  String get subtitleTextSizeMedium => 'Vidutinis';

  @override
  String get subtitleTextSizeLarge => 'Didelis';

  @override
  String get subtitlePositionLabel => 'Padėtis';

  @override
  String get subtitlePositionBottom => 'Apačioje';

  @override
  String get subtitlePositionTop => 'Viršuje';

  @override
  String get subtitleBackgroundTitle => 'Pilkas fonas';

  @override
  String batchSummary(int count, String duration) {
    return 'Vaizdo įrašai: $count · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'Trumpinimas ir subtitrai galimi tik vienam vaizdo įrašui.';

  @override
  String batchUnreadable(int count) {
    return 'Kai kurių vaizdo įrašų nepavyko nuskaityti, todėl jie neįtraukti ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'Pridėti tik pirmieji pasirinkti vaizdo įrašai ($max).';
  }

  @override
  String get batchRemoveVideo => 'Pašalinti';

  @override
  String get batchAudioFolderTitle => 'Išsaugoti garso failus';

  @override
  String get batchAudioFolderContent =>
      'Pasirinkite aplanką garso failams. Visi šios konvertavimo serijos garso failai bus išsaugoti šiame aplanke.';

  @override
  String get batchChooseFolder => 'Pasirinkti aplanką';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Vaizdo įrašas $current iš $total';
  }

  @override
  String get batchSkipVideo => 'Praleisti įrašą';

  @override
  String get batchCancelContent =>
      'Jau konvertuoti vaizdo įrašai liks išsaugoti.';

  @override
  String get batchStatusWaiting => 'Laukia';

  @override
  String get batchStatusSaved => 'Išsaugota';

  @override
  String get batchStatusFailed => 'Nepavyko';

  @override
  String get batchStatusSkipped => 'Praleista';

  @override
  String batchResult(int saved, int total) {
    return 'Išsaugota: $saved iš $total';
  }

  @override
  String get batchDeleteOriginals => 'Ištrinti originalus';

  @override
  String get batchOriginalsTrashed =>
      'Originalai perkelti į šiukšlinę — iš ten galite juos atkurti.';

  @override
  String get batchStatusNoAudio => 'Be garso';

  @override
  String get noAudioTrack => 'Šis vaizdo įrašas neturi garso takelio.';

  @override
  String get batchNoAudioTracks =>
      'Nė vienas iš šių vaizdo įrašų neturi garso takelio.';

  @override
  String get welcomeTitle => 'Sveiki atvykę į „Vaizdo keitiklį“';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'Palieskite „$selectButton“, pasirinkite kokybę ir tada palieskite „$convertButton“. Viskas vyksta tiesiogiai jūsų telefone, o vaizdo įrašai niekur neįkeliami.';
  }

  @override
  String get welcomeDiscover => 'Atraskite daugiau';

  @override
  String get welcomeBatchTitle => 'Keli vaizdo įrašai vienu metu';

  @override
  String get welcomeBatchDescription =>
      'Vaizdo įrašų pasirinkimo lange pažymėkite kelis įrašus. Jie bus konvertuojami vienas po kito naudojant tuos pačius nustatymus.';

  @override
  String get welcomeShareTitle => 'Tiesiai iš galerijos';

  @override
  String get welcomeShareDescription =>
      'Galerijoje prie vaizdo įrašo palieskite „Bendrinti“ ir pasirinkite „Vaizdo keitiklis“.';

  @override
  String get welcomeExpertTitle => 'Eksperto režimas';

  @override
  String get welcomeExpertDescription =>
      'Patys pasirinkite kodeką, formatą, raišką bei bitų spartą ir pridėkite subtitrus.';

  @override
  String get welcomeOutro => 'Smagaus konvertavimo!';

  @override
  String get welcomeStart => 'Pradėkime';

  @override
  String get presetLabel => 'Šablonas';

  @override
  String get presetDefault => 'Numatytasis';

  @override
  String get presetModified => 'Šablonas (pakeistas)';

  @override
  String get presetNew => 'Naujas šablonas';

  @override
  String get presetSave => 'Išsaugoti šabloną';

  @override
  String get presetName => 'Pavadinimas';

  @override
  String get presetSaveHint =>
      'Subtitrų failas ir trumpinimo intervalas neišsaugomi.';

  @override
  String get presetNameTaken => 'Šis pavadinimas jau naudojamas.';

  @override
  String presetOverwriteContent(String name) {
    return '„$name“ jau yra. Perrašyti?';
  }

  @override
  String get presetOverwrite => 'Perrašyti';

  @override
  String get presetRename => 'Pervadinti šabloną';

  @override
  String get presetDelete => 'Ištrinti šabloną';

  @override
  String presetDeleteContent(String name) {
    return 'Ištrinti šabloną „$name“?';
  }

  @override
  String presetSaved(String name) {
    return 'Šablonas „$name“ išsaugotas.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'Subtitrai įrašomi tiesiai į vaizdą visam laikui. Jie matomi kiekviename grotuve ir vėliau jų nebegalima išjungti.\n\nPalaikomi SRT ir ASS failai. Teksto dydis, padėtis ir perjungiami subtitrai pasiekiami eksperto režime.';

  @override
  String get streamCopyLabel => 'Originalas (kopija)';

  @override
  String get streamCopyInfoContent =>
      'Originalas (kopija) palieka takelį tokį, koks jis yra, be perkodavimo. Tai labai greita ir neprarandama kokybė, tačiau failas taip pat nesumažėja. Formatai, nepalaikantys šio kodeko, yra išjungti.';

  @override
  String get streamCopyVideoUse =>
      'Naudinga, jei norite konvertuoti tik garsą, o vaizdą palikti nepakeistą.';

  @override
  String get streamCopyAudioUse =>
      'Rekomenduojama, jei norite konvertuoti tik vaizdą, o garsą palikti nepakeistą.';

  @override
  String get streamCopyVideoHint =>
      'Vaizdas kopijuojamas nepakeistas. Kokybė, raiška ir kadrų dažnis išlieka tokie patys kaip originale.';

  @override
  String streamCopyStartHint(String time) {
    return 'Kopijuojamas vaizdo įrašas gali prasidėti tik nuo raktinio kadro. Jis prasidės ties $time.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return '$format nepalaiko subtitrų, kai vaizdas kopijuojamas. Pasirinkite kitą formatą arba pašalinkite subtitrus.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Vaizdo įrašai, kurių negalima nukopijuoti ir kurie bus perkoduoti: $count';
  }
}
