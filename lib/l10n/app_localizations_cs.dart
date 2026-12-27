// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get qualityLabel => 'Kvalita';

  @override
  String get quality2160pHigh => '2160p vysoká';

  @override
  String get quality2160pMedium => '2160p střední';

  @override
  String get quality2160pLow => '2160p nízká';

  @override
  String get quality2160pVeryLow => '2160p velmi nízká';

  @override
  String get quality1440pHigh => '1440p vysoká';

  @override
  String get quality1440pMedium => '1440p střední';

  @override
  String get quality1440pLow => '1440p nízká';

  @override
  String get quality1440pVeryLow => '1440p velmi nízká';

  @override
  String get quality1080pHigh => '1080p vysoká';

  @override
  String get quality1080pMedium => '1080p střední';

  @override
  String get quality1080pLow => '1080p nízká';

  @override
  String get quality1080pVeryLow => '1080p velmi nízká';

  @override
  String get quality720pHigh => '720p vysoká';

  @override
  String get quality720pMedium => '720p střední';

  @override
  String get quality720pLow => '720p nízká';

  @override
  String get quality720pVeryLow => '720p velmi nízká';

  @override
  String get quality480pHigh => '480p vysoká';

  @override
  String get quality480pMedium => '480p střední';

  @override
  String get quality480pLow => '480p nízká';

  @override
  String get quality480pVeryLow => '480p velmi nízká';

  @override
  String get quality360pHigh => '360p vysoká';

  @override
  String get quality360pMedium => '360p střední';

  @override
  String get quality360pLow => '360p nízká';

  @override
  String get quality360pVeryLow => '360p velmi nízká';

  @override
  String get mute => 'Ztlumit';

  @override
  String get ok => 'OK';

  @override
  String get selectVideo => 'Vybrat video';

  @override
  String get videoLoading => 'Načítání videa…';

  @override
  String get modeNormal => 'Normální';

  @override
  String get modeExpert => 'Expert';

  @override
  String get invalidVideoFile => 'Vyberte prosím platný videosoubor.';

  @override
  String sharedVideoReadError(String button) {
    return 'Sdílené video se nepodařilo přečíst. Otevřete ho v aplikaci pomocí „$button“.';
  }

  @override
  String get fileLoadError =>
      'Video se nepodařilo přečíst. Zkopírujte ho do interního úložiště a zkuste to znovu.';

  @override
  String get errorDetails => 'Podrobnosti';

  @override
  String get previewNotAvailable =>
      'Náhled není k dispozici. Video lze přesto převést.';

  @override
  String get previewNotAvailableLabel =>
      'Náhled není k dispozici\n(Rozlišení je pro toto zařízení příliš vysoké)';

  @override
  String get noVideoLoaded => 'Nejprve načtěte video.';

  @override
  String get cancelConversionTitle => 'Zrušit převod?';

  @override
  String get cancelConversionContent => 'Dosavadní zpracování bude ztraceno.';

  @override
  String get continueConversion => 'Pokračovat';

  @override
  String get cancel => 'Zrušit';

  @override
  String get discardVideoTitle => 'Zahodit video?';

  @override
  String get discardVideoContent =>
      'Převedené video bude smazáno a nebude uloženo.';

  @override
  String get keep => 'Ponechat';

  @override
  String get discard => 'Zahodit';

  @override
  String get save => 'Uložit';

  @override
  String get saveVideoDialogTitle => 'Uložit video';

  @override
  String get savedSuccess => 'Uloženo!';

  @override
  String get open => 'Otevřít';

  @override
  String get openGallery => 'Otevřít galerii';

  @override
  String get openVideo => 'Otevřít video';

  @override
  String get autoSaveTitle => 'Automatické ukládání videí do galerie';

  @override
  String get autoSaveSubtitle => 'Videa se po převodu ukládají automaticky.';

  @override
  String get videoCodecTitle => 'Kodek videa';

  @override
  String get videoCodecSubtitle => 'Kodek videa pro převody v režimu Normální';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC nebo AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 nabízí nejlepší kompatibilitu a převod je obvykle rychlejší.\n\nH.265/HEVC může při srovnatelné kvalitě obrazu vytvářet menší soubory, převod však trvá déle. Starší zařízení nebo aplikace nemusí výsledné video přehrát.\n\nAV1 je moderní kodek navržený pro malé soubory. Starší zařízení a aplikace výsledné video často nepřehrají.\n\nVšechny enkodéry jsou součástí aplikace a nezávisí na kodecích nainstalovaných v zařízení.';

  @override
  String get saveError => 'Chyba při ukládání. Možná nemáte dostatek místa.';

  @override
  String get saveErrorOutOfMemory =>
      'Není dostatek paměti pro uložení tohoto souboru. Zkuste použít kratší klip nebo nižší kvalitu.';

  @override
  String get conversionDone => 'Hotovo!';

  @override
  String conversionProgress(String percent) {
    return 'Převod: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Převod se nezdařil: $error';
  }

  @override
  String get settingsTitle => 'Nastavení';

  @override
  String get licensesTitle => 'Licence';

  @override
  String get licensesSubtitle => 'Open-source licence této aplikace';

  @override
  String get gplLicenseTitle => 'Text licence GPL-3.0';

  @override
  String get sourceCodeTitle => 'Zdrojový kód (GitHub)';

  @override
  String get privacyPolicyTitle => 'Zásady ochrany osobních údajů';

  @override
  String get adConsentTitle => 'Nastavení soukromí';

  @override
  String get imprintTitle => 'Údaje o provozovateli';

  @override
  String get linkOpenError => 'Odkaz se nepodařilo otevřít.';

  @override
  String get muteTooltip => 'Vysvětlení funkce ztlumení';

  @override
  String get muteInfoContent =>
      'Úplně odstraní zvuk z převedeného videa.\n\nUžitečné např. k odstranění šumu v pozadí nebo ke zmenšení velikosti souboru.';

  @override
  String estimatedSize(String size) {
    return 'Odhadovaná velikost: $size MB';
  }

  @override
  String get convertButton => 'Převést';

  @override
  String get crfLabel => 'Kvalita videa (CRF)';

  @override
  String get crfInfoTitle => 'CRF — Kvalita videa';

  @override
  String get crfInfoContent =>
      '18 → vizuálně téměř bezztrátové\n23 → standardní (dobrá rovnováha)\n28 → viditelné ztráty kvality\n51 → nejnižší kvalita\n\nDoporučení: 18–28\n\nH.265: hodnota 28 dává mnohem menší soubory s o něco nižší kvalitou než H.264 s hodnotou 23.';

  @override
  String get crfInfoContentWideScale =>
      '25 → vizuálně téměř bezztrátové\n30 → standardní (dobrá rovnováha)\n38 → viditelné ztráty kvality\n63 → nejnižší kvalita\n\nDoporučení: 25–38\n\nVP9 a AV1 používají škálu 0–63: stejné číslo znamená jinou kvalitu než u H.264/H.265.';

  @override
  String get resolutionLabel => 'Rozlišení';

  @override
  String get resolutionInfoTitle => 'Běžná rozlišení';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 × 720 — HD\n 854 × 480 — 480p\n 640 × 360 — 360p\n 426 × 240 — 240p\n\nTip: Nechte jedno pole prázdné = druhé se vypočítá proporcionálně.';

  @override
  String get widthLabel => 'Šířka';

  @override
  String get heightLabel => 'Výška';

  @override
  String get emptyEqualsOriginal => 'Prázdné = originál';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Snímky za sekundu';

  @override
  String get fpsInfoContent =>
      'Orig → Zachovat FPS zdrojového videa\n24 → Kinový standard\n25 → Standard PAL/TV (Evropa)\n30 → NTSC/TV, sociální média\n60 → Plynulé, hry, sport';

  @override
  String get audioBitrateLabel => 'Datový tok zvuku';

  @override
  String get silent => 'Ztlumeno';

  @override
  String get audioBitrateInfoContent =>
      'Ztlumeno → žádný zvuk\n64 kbps → řeč, podcasty\n96 kbps → dobrá kvalita řeči\n128 kbps → standardní hudba\n192 kbps → vysoká kvalita zvuku\n320 kbps → maximální kvalita MP3';

  @override
  String get audioCodecLabel => 'Zvukový kodek';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → nejlepší kompatibilita a obvykle rychlejší kódování\nH.265 → menší soubory při srovnatelné kvalitě, pomalejší kódování\nVP9 → efektivní otevřený kodek pro WebM a MKV, pomalejší softwarové kódování\nAV1 → moderní kodek pro malé soubory, pouze softwarové kódování\nXvid → starší kodek MPEG-4 pro AVI a starší přehrávače\n\nDostupné výstupní formáty se řídí zvolenými kodeky videa a zvuku.';

  @override
  String get xvidLegacyLabel => 'Xvid (starší)';

  @override
  String get av1SlowHint =>
      'AV1 se kóduje pouze softwarově a je výrazně pomalejší než H.264/H.265.';

  @override
  String get av1HighResHint => 'Nad 720p se vyplatí video nejprve zmenšit.';

  @override
  String get audioCodecInfoContent =>
      'AAC → standard pro MP4, nejlepší kompatibilita\nMP3 → široce používaný starší kodek\nOpus → moderní a efektivní, ideální pro WebM a MKV\nAC3 → Dolby Digital, pouze pro zdroje s prostorovým zvukem (≥ 3 kanály)\nVorbis → otevřený kodek pro WebM a MKV\n\nNekompatibilní výstupní formáty se automaticky deaktivují.';

  @override
  String get outputFormatLabel => 'Výstupní formát';

  @override
  String get outputFormatInfoContent =>
      'MP4 → univerzální, nejlepší kompatibilita\nMKV → flexibilní kontejner pro všechny nabízené kodeky\nMOV → pracovní postupy Apple/QuickTime\nAVI → starší formát s Xvid\nMPEG-TS → transportní proud pro TV a streamování\nWebM → moderní webový formát s VP9 a Opus nebo Vorbis\n\nNekompatibilní formáty jsou zobrazeny ztlumeně. Při výběru se automaticky nastaví výchozí kodek videa a v případě potřeby kompatibilní zvukový kodek.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return 'Kombinaci $videoCodec + $audioCodec podporují: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'Výstupní formát byl změněn na $format.';
  }

  @override
  String get orig => 'Orig';

  @override
  String get resolutionExplainTitle => 'Co znamenají rozlišení?';

  @override
  String get resolutionExplainContent =>
      '360p (640×360) → velmi malý soubor,\n např. pro WhatsApp\n\n480p (854×480) → standardní rozlišení (SD)\n\n720p (1280×720) → HD, vhodné pro mobilní zařízení\n\n1080p (1920×1080) → Full HD, standard pro\n YouTube a televizi\n\nOznačení „vysoká“, „střední“ a „nízká“ popisují kvalitu při stejném rozlišení — vyšší kvalita = větší soubor.';

  @override
  String get resolutionTooltip => 'Vysvětlení rozlišení';

  @override
  String get trimArea => 'Rozsah střihu';

  @override
  String trimStartLabel(String time) {
    return 'Začátek: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Konec: $time';
  }

  @override
  String get trimStartHere => 'Začátek zde';

  @override
  String get trimEndHere => 'Konec zde';

  @override
  String get trimNudgeEarlier => 'O 0,1 s dříve';

  @override
  String get trimNudgeLater => 'O 0,1 s později';

  @override
  String get adLoading => 'Načítání reklamy…';

  @override
  String get convertedPrefix => 'převedeno_';

  @override
  String get removeAdsTitle => 'Odstranit reklamy';

  @override
  String removeAdsSubtitle(String price) {
    return 'Jednorázový nákup – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Bez reklam ✓';

  @override
  String get removeAdsActiveSubtitle => 'Děkujeme za podporu!';

  @override
  String get restorePurchasesTitle => 'Obnovit nákup';

  @override
  String get purchaseButton => 'Koupit';

  @override
  String get purchaseError => 'Nákup se nezdařil. Zkuste to prosím znovu.';

  @override
  String get purchaseSuccess => 'Děkujeme! Reklama byla deaktivována.';

  @override
  String get appName => 'Převodník videa';

  @override
  String get audioOnly => 'Pouze zvuk';

  @override
  String get audioOnlyTooltip => 'Vysvětlení funkce Pouze zvuk';

  @override
  String get audioOnlyInfoContent =>
      'Extrahuje z videa pouze zvukovou stopu – bez obrazu.\n\nRežim Normální: MP3 s 192 kbps.\nRežim Expert: Kodek a datový tok podle nastavení zvuku.\n\nUžitečné například pro ukládání hudby nebo podcastů z videí.';

  @override
  String get aspectLocked => 'Poměr stran uzamčen';

  @override
  String get aspectUnlocked => 'Poměr stran volný';

  @override
  String get cpuWarningTitle => 'Velký soubor';

  @override
  String get cpuWarningContent =>
      'Toto video je delší než 5 minut. Na starších zařízeních může převod vést k vysokému zatížení procesoru – to je normální.\n\nMůžete telefon jednoduše odložit, aplikace bude pokračovat v běhu na pozadí.';

  @override
  String get cpuWarningCheckbox => 'Již nezobrazovat';

  @override
  String get storageWarningTitle => 'Nedostatek místa';

  @override
  String storageWarningContent(String available, String required) {
    return 'Vaše zařízení má volných pouze $available MB. Pro převod je potřeba přibližně $required MB. Nejprve uvolněte místo.';
  }

  @override
  String get feedbackTitle => 'Zpětná vazba a podpora';

  @override
  String get feedbackSubtitle =>
      'Nahlásit chybu, poslat návrh na vylepšení nebo zpětnou vazbu';

  @override
  String get feedbackCategoryLabel => 'Kategorie';

  @override
  String get feedbackCategoryBug => 'Nahlásit chybu';

  @override
  String get feedbackCategoryFeature => 'Návrh na vylepšení';

  @override
  String get feedbackCategoryFeedback => 'Obecná zpětná vazba';

  @override
  String get feedbackMessageHint => 'Popište svůj problém…';

  @override
  String get feedbackSendButton => 'Odeslat';

  @override
  String get notificationPermissionTitle => 'Převod na pozadí';

  @override
  String get notificationPermissionContent =>
      'Povolte oznámení, aby převod mohl pokračovat i při používání jiných aplikací. Bez tohoto oprávnění musí aplikace zůstat otevřená.';

  @override
  String get notificationPermissionNotNow => 'Ne teď';

  @override
  String get notificationPermissionAllow => 'Povolit';

  @override
  String get notificationPermissionDenied =>
      'Zapněte oznámení v Nastavení, aby mohl převod probíhat na pozadí.';

  @override
  String get notificationPermissionOpenSettings => 'Nastavení';

  @override
  String get backButton => 'Zpět';

  @override
  String get appSettingsTitle => 'Nastavení aplikace';

  @override
  String get appSettingsSubtitle =>
      'Nastavení automatického ukládání a ochrany osobních údajů';

  @override
  String get openSourceTitle => 'Open Source';

  @override
  String get openSourceSubtitle => 'Licence a zdrojový kód';

  @override
  String get openSourceLicensesTitle => 'Licence Open Source';

  @override
  String get legalSectionTitle => 'Právní informace';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Režim kódování';

  @override
  String get encodingModeCrf => 'Kvalita (CRF)';

  @override
  String get encodingModeBitrate => 'Datový tok';

  @override
  String get audioTrackLabel => 'Zvuková stopa';

  @override
  String get audioTrackAll => 'Všechny zvukové stopy';

  @override
  String get audioTrackDefault => 'Výchozí stopa';

  @override
  String get audioTrackInfoContent =>
      'Některá videa obsahují více zvukových stop, například v různých jazycích. Vyberte, která se má zachovat.\n\nPokud zachováte všechny zvukové stopy, soubor bude větší. Přepínat mezi nimi lze jen v přehrávačích, které to podporují.\n\nNáhled může přehrávat jinou zvukovou stopu.';

  @override
  String get audioChannelsLabel => 'Zvukové kanály';

  @override
  String get audioChannelsInfoContent =>
      'Původní → zachovat rozložení zdrojových kanálů\nStereo → 2.0 (v případě potřeby downmix)\nMono → 1 kanál (nejmenší soubor)\n5.1 → 6kanálový prostorový zvuk (pouze pro zdroje s prostorovým zvukem)\n\nDownmix (např. 5.1 → Stereo) je podporován. Upmix není k dispozici.';

  @override
  String get audioChannelOriginal => 'Původní';

  @override
  String get audioChannelStereo => 'Stereo';

  @override
  String get audioChannelMono => 'Mono';

  @override
  String get targetBitrateLabel => 'Cílový datový tok';

  @override
  String get targetBitrateInfoTitle => 'Cílový datový tok';

  @override
  String get targetBitrateInfoContent =>
      '500 kbps–2 Mbps → silná komprese, pro posílání zpráv\n4–8 Mbps → normální/dobrá kvalita v 1080p\n12 Mbps → vysoká kvalita v 1080p / nízká ve 4K\n20 Mbps → kvalita streamování ve 4K\n\nVlastní hodnota: přes ikonu tužky (500–100000 kbps)\n\nNa rozdíl od CRF se kvalita může lišit mezi jednotlivými scénami. Pro lepší výsledky při stejné velikosti souboru použijte CRF.';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 a AV1 dosáhnou stejné kvality přibližně při polovině těchto datových toků.';

  @override
  String get rateAppTitle => 'Ohodnotit aplikaci';

  @override
  String get proHintTitle => 'Používat bez reklam';

  @override
  String get proHintBody =>
      'Jednorázovým nákupem trvale odstraníte reklamy z aplikace.';

  @override
  String get proHintLater => 'Později';

  @override
  String get restoreError =>
      'Nákupy se nepodařilo obnovit. Obchod Play není momentálně k dispozici – zkuste to prosím znovu.';

  @override
  String get restoreNoPurchases => 'Nebyly nalezeny žádné předchozí nákupy.';

  @override
  String get hdrCodecSwitched =>
      'Rozpoznáno HDR video — pro toto video se použije H.265, aby se zachovaly barvy.';

  @override
  String get themeTitle => 'Vzhled';

  @override
  String get themeSubtitle => 'Podle systému nebo světlý/tmavý motiv';

  @override
  String get themeSystem => 'Systém';

  @override
  String get themeLight => 'Světlý';

  @override
  String get themeDark => 'Tmavý';

  @override
  String get targetBitrateEditTooltip => 'Zadat datový tok';

  @override
  String targetBitrateRangeHint(String range) {
    return 'Povolený rozsah: $range';
  }

  @override
  String get hwEncoderTitle => 'Hardwarový enkodér (rychlý)';

  @override
  String get hwEncoderSubtitle =>
      'Mnohem rychlejší, ale pro stejnou kvalitu potřebuje zhruba dvojnásobný datový tok. Pouze v režimu datového toku.';

  @override
  String get hwEncoderHdrHint =>
      'HDR video — převede se softwarovým enkodérem, aby se HDR zachovalo.';

  @override
  String get hwEncoderFallback =>
      'Hardwarový enkodér selhal — převádí se softwarovým enkodérem.';

  @override
  String hwEncoderContainerHint(String format) {
    return 'Hardwarový enkodér nepodporuje $format — tento formát se převede softwarovým enkodérem.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Hardwarový enkodér vypnut — podporuje pouze režim datového toku.';

  @override
  String get resolutionPresetLabel => 'Předvolba';

  @override
  String get resolutionOriginal => 'Původní';

  @override
  String get resolutionCustom => 'Vlastní';

  @override
  String get aspectRatioLabel => 'Poměr stran';

  @override
  String get aspectOriginal => 'Původní';

  @override
  String get aspectCustom => 'Vlastní';

  @override
  String get fitModeLabel => 'Přizpůsobení';

  @override
  String get fitPad => 'Pruhy';

  @override
  String get fitCrop => 'Oříznout';

  @override
  String get fitStretch => 'Roztáhnout';

  @override
  String get fitModeInfoContent =>
      'Cíl má jiný poměr stran než video.\n\nPruhy → celý obraz zůstane viditelný, zbytek vyplní černé pruhy\nOříznout → vyřízne se střed obrazu, okraje se ztratí\nRoztáhnout → obraz se zdeformuje, aby vyplnil rámeček';

  @override
  String get deleteOriginal => 'Smazat originál';

  @override
  String get originalTrashed =>
      'Originál byl přesunut do koše — odtud ho lze obnovit.';

  @override
  String get originalTrashFailed => 'Originál se nepodařilo smazat.';

  @override
  String get burnInSubtitlesLabel => 'Přidat titulky';

  @override
  String get burnInSubtitlesInfoContent =>
      'Trvalé: titulky se vykreslí do obrazu videa. Jsou viditelné v každém přehrávači a později je nelze vypnout. U videí, která zůstanou v HDR, mohou působit velmi jasně.\n\nPřepínatelné: titulky se přidají jako samostatná stopa, kterou lze v přehrávači zapnout nebo vypnout. Ne každý přehrávač je zobrazí a při sdílení videa se často ztratí. Není k dispozici pro AVI a MPEG-TS.\n\nPodporuje soubory SRT a ASS. Formátování a pozice ASS zůstanou plně zachovány u možnosti „Trvalé“ a v souborech MKV. Ostatní formáty zachovají jen část formátování a žádné pozice.';

  @override
  String get subtitleModeBurnIn => 'Trvalé';

  @override
  String get subtitleModeTrack => 'Přepínatelné';

  @override
  String get subtitleTrackEmpty =>
      'Ve vybrané části videa nejsou žádné titulky.';

  @override
  String get sharedVideoBusy =>
      'Nejprve dokončete aktuální převod a poté video sdílejte znovu.';

  @override
  String get burnInSubtitlesSelect => 'Vybrat soubor SRT nebo ASS';

  @override
  String get burnInSubtitlesRemove => 'Odebrat soubor titulků';

  @override
  String get burnInSubtitlesUnsupported =>
      'Vyberte prosím soubor .srt nebo .ass.';

  @override
  String get burnInSubtitlesInvalid =>
      'Tento soubor titulků nelze přečíst nebo neobsahuje platné titulky.';

  @override
  String get burnInSubtitlesMissing =>
      'Soubor titulků už není k dispozici. Vyberte ho prosím znovu.';

  @override
  String get subtitleTextSizeLabel => 'Velikost textu';

  @override
  String get subtitleTextSizeSmall => 'Malá';

  @override
  String get subtitleTextSizeMedium => 'Střední';

  @override
  String get subtitleTextSizeLarge => 'Velká';

  @override
  String get subtitlePositionLabel => 'Pozice';

  @override
  String get subtitlePositionBottom => 'Dole';

  @override
  String get subtitlePositionTop => 'Nahoře';

  @override
  String get subtitleBackgroundTitle => 'Šedé pozadí';

  @override
  String batchSummary(int count, String duration) {
    return 'Videa: $count · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'Střih a titulky jsou dostupné jen pro jedno video.';

  @override
  String batchUnreadable(int count) {
    return 'Některá videa nešlo načíst a byla vynechána ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'Bylo přidáno jen prvních $max videí.';
  }

  @override
  String get batchRemoveVideo => 'Odebrat';

  @override
  String get batchAudioFolderTitle => 'Uložit zvukové soubory';

  @override
  String get batchAudioFolderContent =>
      'Vyberte složku pro zvukové soubory. Uloží se do ní všechny soubory z této dávky.';

  @override
  String get batchChooseFolder => 'Vybrat složku';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Video $current z $total';
  }

  @override
  String get batchSkipVideo => 'Přeskočit video';

  @override
  String get batchCancelContent => 'Hotová videa zůstanou uložená.';

  @override
  String get batchStatusWaiting => 'Čeká';

  @override
  String get batchStatusSaved => 'Uloženo';

  @override
  String get batchStatusFailed => 'Nezdařilo se';

  @override
  String get batchStatusSkipped => 'Přeskočeno';

  @override
  String batchResult(int saved, int total) {
    return 'Uloženo $saved z $total';
  }

  @override
  String get batchDeleteOriginals => 'Smazat originály';

  @override
  String get batchOriginalsTrashed =>
      'Originály byly přesunuty do koše — odtud je lze obnovit.';

  @override
  String get batchStatusNoAudio => 'Bez zvuku';

  @override
  String get noAudioTrack => 'Toto video nemá zvukovou stopu.';

  @override
  String get batchNoAudioTracks => 'Žádné z těchto videí nemá zvukovou stopu.';

  @override
  String get welcomeTitle => 'Vítejte v aplikaci Převodník videa';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'Klepněte na „$selectButton“, zvolte kvalitu a potom klepněte na „$convertButton“. Vše probíhá přímo ve vašem telefonu, vaše videa se nikam nenahrávají.';
  }

  @override
  String get welcomeDiscover => 'Objevte další možnosti';

  @override
  String get welcomeBatchTitle => 'Více videí najednou';

  @override
  String get welcomeBatchDescription =>
      'Ve výběru označte více videí. Převedou se postupně se stejným nastavením.';

  @override
  String get welcomeShareTitle => 'Přímo z galerie';

  @override
  String get welcomeShareDescription =>
      'V galerii klepněte u videa na „Sdílet“ a zvolte „Převodník videa“.';

  @override
  String get welcomeExpertTitle => 'Režim Expert';

  @override
  String get welcomeExpertDescription =>
      'Sami určete kodek, formát, rozlišení a datový tok a přidejte titulky.';

  @override
  String get welcomeOutro => 'Příjemné převádění!';

  @override
  String get welcomeStart => 'Pojďme na to';

  @override
  String get presetLabel => 'Předvolba';

  @override
  String get presetDefault => 'Výchozí';

  @override
  String get presetModified => 'Předvolba (změněná)';

  @override
  String get presetNew => 'Nová předvolba';

  @override
  String get presetSave => 'Uložit předvolbu';

  @override
  String get presetName => 'Název';

  @override
  String get presetSaveHint =>
      'Soubor s titulky a rozsah střihu se neukládají.';

  @override
  String get presetNameTaken => 'Tento název se už používá.';

  @override
  String presetOverwriteContent(String name) {
    return '„$name“ už existuje. Přepsat?';
  }

  @override
  String get presetOverwrite => 'Přepsat';

  @override
  String get presetRename => 'Přejmenovat předvolbu';

  @override
  String get presetDelete => 'Smazat předvolbu';

  @override
  String presetDeleteContent(String name) {
    return 'Smazat předvolbu „$name“?';
  }

  @override
  String presetSaved(String name) {
    return 'Předvolba „$name“ byla uložena.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'Titulky se natrvalo vykreslí do obrazu. Jsou vidět v každém přehrávači a později je nelze vypnout.\n\nPodporuje soubory SRT a ASS. Velikost textu, pozici a přepínatelné titulky najdete v režimu Expert.';

  @override
  String get streamCopyLabel => 'Originál (kopírovat)';

  @override
  String get streamCopyInfoContent =>
      'Originál (kopírovat) zachová stopu beze změny a bez nového kódování. Je to velmi rychlé a bez ztráty kvality, soubor se ale ani nezmenší. Formáty, které kodek nepodporují, jsou zakázány.';

  @override
  String get streamCopyVideoUse =>
      'Hodí se, když chcete převést jen zvuk a obraz má zůstat beze změny.';

  @override
  String get streamCopyAudioUse =>
      'Doporučeno, když chcete převést jen video a zvuk má zůstat beze změny.';

  @override
  String get streamCopyVideoHint =>
      'Video se zkopíruje beze změny. Kvalita, rozlišení a snímková frekvence zůstanou jako v originálu.';

  @override
  String streamCopyStartHint(String time) {
    return 'Zkopírované video může začínat jen na klíčovém snímku. Začne v čase $time.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return '$format nemůže při kopírování videa obsahovat titulky. Zvolte jiný formát nebo titulky odeberte.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Videa, která nelze zkopírovat a budou znovu zakódována: $count';
  }
}
