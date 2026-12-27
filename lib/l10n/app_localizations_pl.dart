// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get qualityLabel => 'Jakość';

  @override
  String get quality2160pHigh => '2160p Wysoka';

  @override
  String get quality2160pMedium => '2160p Średnia';

  @override
  String get quality2160pLow => '2160p Niska';

  @override
  String get quality2160pVeryLow => '2160p Bardzo niska';

  @override
  String get quality1440pHigh => '1440p Wysoka';

  @override
  String get quality1440pMedium => '1440p Średnia';

  @override
  String get quality1440pLow => '1440p Niska';

  @override
  String get quality1440pVeryLow => '1440p Bardzo niska';

  @override
  String get quality1080pHigh => '1080p Wysoka';

  @override
  String get quality1080pMedium => '1080p Średnia';

  @override
  String get quality1080pLow => '1080p Niska';

  @override
  String get quality1080pVeryLow => '1080p Bardzo niska';

  @override
  String get quality720pHigh => '720p Wysoka';

  @override
  String get quality720pMedium => '720p Średnia';

  @override
  String get quality720pLow => '720p Niska';

  @override
  String get quality720pVeryLow => '720p Bardzo niska';

  @override
  String get quality480pHigh => '480p Wysoka';

  @override
  String get quality480pMedium => '480p Średnia';

  @override
  String get quality480pLow => '480p Niska';

  @override
  String get quality480pVeryLow => '480p Bardzo niska';

  @override
  String get quality360pHigh => '360p Wysoka';

  @override
  String get quality360pMedium => '360p Średnia';

  @override
  String get quality360pLow => '360p Niska';

  @override
  String get quality360pVeryLow => '360p Bardzo niska';

  @override
  String get mute => 'Wycisz';

  @override
  String get ok => 'OK';

  @override
  String get selectVideo => 'Wybierz wideo';

  @override
  String get videoLoading => 'Wideo się ładuje…';

  @override
  String get modeNormal => 'Normalny';

  @override
  String get modeExpert => 'Ekspert';

  @override
  String get invalidVideoFile => 'Wybierz prawidłowy plik wideo.';

  @override
  String sharedVideoReadError(String button) {
    return 'Nie udało się odczytać udostępnionego filmu. Otwórz go w aplikacji za pomocą „$button”.';
  }

  @override
  String get fileLoadError =>
      'Nie udało się odczytać filmu. Skopiuj go do pamięci wewnętrznej i spróbuj ponownie.';

  @override
  String get errorDetails => 'Szczegóły';

  @override
  String get previewNotAvailable =>
      'Podgląd niedostępny. Film można jednak przekonwertować.';

  @override
  String get previewNotAvailableLabel =>
      'Podgląd niedostępny\n(rozdzielczość zbyt wysoka dla tego urządzenia)';

  @override
  String get noVideoLoaded => 'Najpierw załaduj film.';

  @override
  String get cancelConversionTitle => 'Anulować konwersję?';

  @override
  String get cancelConversionContent =>
      'Dotychczasowe przetwarzanie zostanie utracone.';

  @override
  String get continueConversion => 'Kontynuuj';

  @override
  String get cancel => 'Anuluj';

  @override
  String get discardVideoTitle => 'Odrzucić wideo?';

  @override
  String get discardVideoContent =>
      'Skonwertowane wideo zostanie usunięte i nie zostanie zapisane.';

  @override
  String get keep => 'Zachowaj';

  @override
  String get discard => 'Odrzuć';

  @override
  String get save => 'Zapisz';

  @override
  String get saveVideoDialogTitle => 'Zapisz film';

  @override
  String get savedSuccess => 'Zapisano!';

  @override
  String get open => 'Otwórz';

  @override
  String get openGallery => 'Otwórz galerię';

  @override
  String get openVideo => 'Otwórz film';

  @override
  String get autoSaveTitle => 'Automatyczne zapisywanie filmów w galerii';

  @override
  String get autoSaveSubtitle =>
      'Filmy są zapisywane automatycznie po konwersji.';

  @override
  String get videoCodecTitle => 'Kodek wideo';

  @override
  String get videoCodecSubtitle =>
      'Kodek wideo dla konwersji w trybie normalnym';

  @override
  String get videoCodecInfoTitle => 'H.264, H.265/HEVC czy AV1?';

  @override
  String get videoCodecInfoContent =>
      'H.264 zapewnia najlepszą zgodność i zwykle szybszą konwersję.\n\nH.265/HEVC może tworzyć mniejsze pliki przy porównywalnej jakości obrazu, ale konwersja trwa dłużej. Starsze urządzenia lub aplikacje mogą nie odtworzyć wyniku.\n\nAV1 to nowoczesny kodek zaprojektowany z myślą o małych plikach. Starsze urządzenia i aplikacje często nie odtworzą wyniku.\n\nWszystkie kodery są zawarte w aplikacji i nie zależą od kodeków zainstalowanych na urządzeniu.';

  @override
  String get saveError =>
      'Błąd podczas zapisywania. Być może brakuje miejsca na dysku.';

  @override
  String get saveErrorOutOfMemory =>
      'Za mało pamięci, aby zapisać ten plik. Spróbuj skrócić nagranie lub obniżyć jakość.';

  @override
  String get conversionDone => 'Gotowe!';

  @override
  String conversionProgress(String percent) {
    return 'Konwersja: $percent%';
  }

  @override
  String conversionFailed(String error) {
    return 'Konwersja nie powiodła się: $error';
  }

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get licensesTitle => 'Licencje';

  @override
  String get licensesSubtitle => 'Licencje open source tej aplikacji';

  @override
  String get gplLicenseTitle => 'Tekst licencji GPL-3.0';

  @override
  String get sourceCodeTitle => 'Kod źródłowy (GitHub)';

  @override
  String get privacyPolicyTitle => 'Polityka prywatności';

  @override
  String get adConsentTitle => 'Ustawienia prywatności';

  @override
  String get imprintTitle => 'Stopka redakcyjna';

  @override
  String get linkOpenError => 'Nie udało się otworzyć linku.';

  @override
  String get muteTooltip => 'Wyjaśnienie funkcji wyciszenia';

  @override
  String get muteInfoContent =>
      'Całkowicie usuwa dźwięk z przekonwertowanego wideo.\n\nPrzydatne np. do usuwania szumów tła lub zmniejszenia rozmiaru pliku.';

  @override
  String estimatedSize(String size) {
    return 'Szacowany rozmiar: $size MB';
  }

  @override
  String get convertButton => 'Konwertuj';

  @override
  String get crfLabel => 'Jakość wideo (CRF)';

  @override
  String get crfInfoTitle => 'CRF — Jakość wideo';

  @override
  String get crfInfoContent =>
      '18 → wizualnie niemal bezstratne\n23 → standardowe (dobra równowaga)\n28 → widoczna utrata jakości\n51 → najniższa jakość\n\nZalecenie: 18–28\n\nH.265: wartość 28 daje znacznie mniejsze pliki przy nieco niższej jakości niż H.264 z wartością 23.';

  @override
  String get crfInfoContentWideScale =>
      '25 → wizualnie niemal bezstratne\n30 → standardowe (dobra równowaga)\n38 → widoczna utrata jakości\n63 → najniższa jakość\n\nZalecenie: 25–38\n\nVP9 i AV1 używają skali 0–63: ta sama liczba oznacza inną jakość niż przy H.264/H.265.';

  @override
  String get resolutionLabel => 'Rozdzielczość';

  @override
  String get resolutionInfoTitle => 'Popularne rozdzielczości';

  @override
  String get resolutionInfoContent =>
      '3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 × 720 — HD\n 854 × 480 — 480p\n 640 × 360 — 360p\n 426 × 240 — 240p\n\nWskazówka: Pozostaw jedno pole puste = drugie zostanie obliczone proporcjonalnie.';

  @override
  String get widthLabel => 'Szerokość';

  @override
  String get heightLabel => 'Wysokość';

  @override
  String get emptyEqualsOriginal => 'Puste = oryginał';

  @override
  String get fpsLabel => 'FPS';

  @override
  String get fpsInfoTitle => 'Klatki na sekundę';

  @override
  String get fpsInfoContent =>
      'Orig → Zachowaj FPS źródłowego wideo\n24 → Standard kinowy\n25 → Standard PAL/TV (Europa)\n30 → NTSC/TV, media społecznościowe\n60 → Płynność, gry, sport';

  @override
  String get audioBitrateLabel => 'Przepływność audio';

  @override
  String get silent => 'Cisza';

  @override
  String get audioBitrateInfoContent =>
      'Cisza → brak dźwięku\n64 kbps → mowa, podcasty\n96 kbps → dobra jakość mowy\n128 kbps → standardowa muzyka\n192 kbps → wysoka jakość dźwięku\n320 kbps → maksymalna jakość MP3';

  @override
  String get audioCodecLabel => 'Kodek audio';

  @override
  String get expertVideoCodecInfoContent =>
      'H.264 → najlepsza kompatybilność i zwykle szybsze kodowanie\nH.265 → mniejsze pliki przy porównywalnej jakości, wolniejsze kodowanie\nVP9 → wydajny otwarty kodek dla WebM i MKV, wolniejsze kodowanie programowe\nAV1 → nowoczesny kodek do małych plików, kodowanie wyłącznie programowe\nXvid → starszy kodek MPEG-4 dla AVI i starszych odtwarzaczy\n\nDostępne formaty wyjściowe zależą od wybranych kodeków obrazu i dźwięku.';

  @override
  String get xvidLegacyLabel => 'Xvid (starszy)';

  @override
  String get av1SlowHint =>
      'AV1 jest kodowany wyłącznie programowo i jest znacznie wolniejszy niż H.264/H.265.';

  @override
  String get av1HighResHint =>
      'Powyżej 720p warto najpierw zmniejszyć rozdzielczość.';

  @override
  String get audioCodecInfoContent =>
      'AAC → standard dla MP4, najlepsza kompatybilność\nMP3 → powszechnie używany starszy kodek\nOpus → nowoczesny i wydajny, idealny dla WebM i MKV\nAC3 → Dolby Digital, tylko dla źródeł surround (≥ 3 kanały)\nVorbis → otwarty kodek dla WebM i MKV\n\nNiezgodne formaty wyjściowe są automatycznie wyłączane.';

  @override
  String get outputFormatLabel => 'Format wyjściowy';

  @override
  String get outputFormatInfoContent =>
      'MP4 → uniwersalny, najlepsza kompatybilność\nMKV → elastyczny kontener dla wszystkich oferowanych kodeków\nMOV → zastosowania Apple/QuickTime\nAVI → starszy format z Xvid\nMPEG-TS → strumień transportowy dla TV i streamingu\nWebM → nowoczesny format internetowy z VP9 i Opus lub Vorbis\n\nNiekompatybilne formaty są przyciemnione. Po wybraniu automatycznie ustawiany jest domyślny kodek wideo oraz, w razie potrzeby, zgodny kodek audio.';

  @override
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  ) {
    return 'Formaty obsługujące $videoCodec + $audioCodec: $formats';
  }

  @override
  String outputFormatAdjusted(String format) {
    return 'Format wyjściowy zmieniono na $format.';
  }

  @override
  String get orig => 'Orig';

  @override
  String get resolutionExplainTitle => 'Co oznaczają rozdzielczości?';

  @override
  String get resolutionExplainContent =>
      '360p (640×360) → bardzo mały plik,\n np. dla WhatsApp\n\n480p (854×480) → Standard Definition (SD)\n\n720p (1280×720) → HD, dobre dla urządzeń mobilnych\n\n1080p (1920×1080) → Full HD, standard dla\n YouTube i telewizji\n\nWysoka/Średnia/Niska opisuje jakość przy tej samej rozdzielczości — wyższa = większy plik.';

  @override
  String get resolutionTooltip => 'Wyjaśnienie rozdzielczości';

  @override
  String get trimArea => 'Obszar przycinania';

  @override
  String trimStartLabel(String time) {
    return 'Początek: $time';
  }

  @override
  String trimEndLabel(String time) {
    return 'Koniec: $time';
  }

  @override
  String get trimStartHere => 'Początek tutaj';

  @override
  String get trimEndHere => 'Koniec tutaj';

  @override
  String get trimNudgeEarlier => '0,1 s wcześniej';

  @override
  String get trimNudgeLater => '0,1 s później';

  @override
  String get adLoading => 'Ładowanie reklam…';

  @override
  String get convertedPrefix => 'skonwertowane_';

  @override
  String get removeAdsTitle => 'Usuń reklamy';

  @override
  String removeAdsSubtitle(String price) {
    return 'Jednorazowy zakup – $price';
  }

  @override
  String get removeAdsActiveTitle => 'Bez reklam ✓';

  @override
  String get removeAdsActiveSubtitle => 'Dziękujemy za wsparcie!';

  @override
  String get restorePurchasesTitle => 'Przywróć zakup';

  @override
  String get purchaseButton => 'Kup';

  @override
  String get purchaseError => 'Nie udało się dokonać zakupu. Spróbuj ponownie.';

  @override
  String get purchaseSuccess => 'Dziękujemy! Reklamy zostały wyłączone.';

  @override
  String get appName => 'Konwerter wideo';

  @override
  String get audioOnly => 'Tylko audio';

  @override
  String get audioOnlyTooltip => 'Wyjaśnienie opcji Tylko audio';

  @override
  String get audioOnlyInfoContent =>
      'Wyodrębnia tylko ścieżkę audio z filmu – bez obrazu.\n\nTryb normalny: MP3 z przepływnością 192 kbps.\nTryb ekspercki: kodek i przepływność z ustawień audio.\n\nPrzydatne np. do zapisywania muzyki lub podcastów z filmów.';

  @override
  String get aspectLocked => 'Zablokowany współczynnik proporcji';

  @override
  String get aspectUnlocked => 'Swobodny współczynnik proporcji';

  @override
  String get cpuWarningTitle => 'Duży plik';

  @override
  String get cpuWarningContent =>
      'Ten film ma długość ponad 5 minut. Na starszych urządzeniach konwersja może powodować wysokie obciążenie procesora – jest to normalne.\n\nMożesz po prostu odłożyć telefon na bok, aplikacja będzie nadal działać w tle.';

  @override
  String get cpuWarningCheckbox => 'Nie pokazuj więcej';

  @override
  String get storageWarningTitle => 'Za mało miejsca';

  @override
  String storageWarningContent(String available, String required) {
    return 'Na Twoim urządzeniu pozostało tylko $available MB wolnego miejsca. Do konwersji potrzeba około $required MB. Najpierw zwolnij miejsce.';
  }

  @override
  String get feedbackTitle => 'Opinie i wsparcie';

  @override
  String get feedbackSubtitle => 'Zgłoś błędy, sugestie ulepszeń lub opinie';

  @override
  String get feedbackCategoryLabel => 'Kategoria';

  @override
  String get feedbackCategoryBug => 'Zgłoś błąd';

  @override
  String get feedbackCategoryFeature => 'Propozycja ulepszenia';

  @override
  String get feedbackCategoryFeedback => 'Ogólna opinia';

  @override
  String get feedbackMessageHint => 'Opisz swoją sprawę…';

  @override
  String get feedbackSendButton => 'Wyślij';

  @override
  String get notificationPermissionTitle => 'Konwersja w tle';

  @override
  String get notificationPermissionContent =>
      'Zezwól na powiadomienia, aby konwersja mogła trwać podczas korzystania z innych aplikacji. Bez tego uprawnienia aplikacja musi pozostać otwarta.';

  @override
  String get notificationPermissionNotNow => 'Nie teraz';

  @override
  String get notificationPermissionAllow => 'Zezwól';

  @override
  String get notificationPermissionDenied =>
      'Włącz powiadomienia w Ustawieniach, aby konwertować w tle.';

  @override
  String get notificationPermissionOpenSettings => 'Ustawienia';

  @override
  String get backButton => 'Wstecz';

  @override
  String get appSettingsTitle => 'Ustawienia aplikacji';

  @override
  String get appSettingsSubtitle =>
      'Ustawienia automatycznego zapisywania i prywatności';

  @override
  String get openSourceTitle => 'Open Source';

  @override
  String get openSourceSubtitle => 'Licencje i kod źródłowy';

  @override
  String get openSourceLicensesTitle => 'Licencje Open Source';

  @override
  String get legalSectionTitle => 'Informacje prawne';

  @override
  String get proSectionTitle => 'Pro';

  @override
  String get encodingModeLabel => 'Tryb kodowania';

  @override
  String get encodingModeCrf => 'Jakość (CRF)';

  @override
  String get encodingModeBitrate => 'Przepływność';

  @override
  String get audioTrackLabel => 'Ścieżka dźwiękowa';

  @override
  String get audioTrackAll => 'Wszystkie ścieżki dźwiękowe';

  @override
  String get audioTrackDefault => 'Ścieżka domyślna';

  @override
  String get audioTrackInfoContent =>
      'Niektóre filmy zawierają kilka ścieżek dźwiękowych, na przykład w różnych językach. Wybierz, którą zachować.\n\nJeśli zachowasz wszystkie ścieżki dźwiękowe, plik będzie większy. Przełączać je można tylko w odtwarzaczach, które to obsługują.\n\nPodgląd może odtwarzać inną ścieżkę dźwiękową.';

  @override
  String get audioChannelsLabel => 'Kanały audio';

  @override
  String get audioChannelsInfoContent =>
      'Oryginalne → zachowaj układ kanałów źródłowych\nStereo → 2.0 (w razie potrzeby zredukuj miks)\nMono → 1 kanał (najmniejszy plik)\n5.1 → 6-kanałowy dźwięk przestrzenny (tylko dla źródeł przestrzennych)\n\nDownmixing (np. 5.1 → Stereo) jest obsługiwany. Upmixing nie jest dostępny.';

  @override
  String get audioChannelOriginal => 'Oryginalne';

  @override
  String get audioChannelStereo => 'Stereo';

  @override
  String get audioChannelMono => 'Mono';

  @override
  String get targetBitrateLabel => 'Docelowa przepływność';

  @override
  String get targetBitrateInfoTitle => 'Docelowa przepływność';

  @override
  String get targetBitrateInfoContent =>
      '500 kb/s–2 Mb/s → silna kompresja, komunikatory\n4–8 Mb/s → normalna/dobra jakość w 1080p\n12 Mb/s → wysoka jakość w 1080p / niska w 4K\n20 Mb/s → jakość strumieniowania 4K\n\nWłasna wartość: przez ikonę ołówka (500–100000 kb/s)\n\nW przeciwieństwie do CRF, jakość może się różnić w zależności od sceny. Użyj CRF, aby uzyskać lepsze wyniki przy tym samym rozmiarze pliku.';

  @override
  String get targetBitrateWideScaleHint =>
      'VP9 i AV1 osiągają tę samą jakość przy około połowie tych przepływności.';

  @override
  String get rateAppTitle => 'Oceń aplikację';

  @override
  String get proHintTitle => 'Korzystaj bez reklam';

  @override
  String get proHintBody =>
      'Jednorazowy zakup pozwoli na trwałe usunięcie reklam z aplikacji.';

  @override
  String get proHintLater => 'Później';

  @override
  String get restoreError =>
      'Nie udało się przywrócić zakupów. Sklep Play jest obecnie niedostępny — spróbuj ponownie.';

  @override
  String get restoreNoPurchases => 'Nie znaleziono wcześniejszych zakupów.';

  @override
  String get hdrCodecSwitched =>
      'Wykryto wideo HDR — dla tego wideo zostanie użyty H.265, aby zachować kolory.';

  @override
  String get themeTitle => 'Wygląd';

  @override
  String get themeSubtitle => 'Ustawienie systemowe albo motyw jasny/ciemny';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Jasny';

  @override
  String get themeDark => 'Ciemny';

  @override
  String get targetBitrateEditTooltip => 'Wprowadź przepływność';

  @override
  String targetBitrateRangeHint(String range) {
    return 'Dozwolony zakres: $range';
  }

  @override
  String get hwEncoderTitle => 'Koder sprzętowy (szybki)';

  @override
  String get hwEncoderSubtitle =>
      'Znacznie szybszy, ale przy tej samej jakości potrzebuje mniej więcej dwukrotnie wyższej przepływności. Tylko w trybie przepływności.';

  @override
  String get hwEncoderHdrHint =>
      'Wideo HDR — zostanie przekonwertowane koderem programowym, aby zachować HDR.';

  @override
  String get hwEncoderFallback =>
      'Koder sprzętowy zawiódł — konwersja koderem programowym.';

  @override
  String hwEncoderContainerHint(String format) {
    return 'Koder sprzętowy nie obsługuje formatu $format — ten format zostanie przekonwertowany koderem programowym.';
  }

  @override
  String get hwEncoderDisabledForCrf =>
      'Koder sprzętowy wyłączony — obsługuje tylko tryb przepływności.';

  @override
  String get resolutionPresetLabel => 'Ustawienie wstępne';

  @override
  String get resolutionOriginal => 'Oryginalna';

  @override
  String get resolutionCustom => 'Niestandardowa';

  @override
  String get aspectRatioLabel => 'Proporcje obrazu';

  @override
  String get aspectOriginal => 'Oryginalne';

  @override
  String get aspectCustom => 'Niestandardowe';

  @override
  String get fitModeLabel => 'Dopasowanie';

  @override
  String get fitPad => 'Pasy';

  @override
  String get fitCrop => 'Przytnij';

  @override
  String get fitStretch => 'Rozciągnij';

  @override
  String get fitModeInfoContent =>
      'Cel ma inne proporcje niż wideo.\n\nPasy → cały obraz pozostaje widoczny, resztę wypełniają czarne pasy\nPrzytnij → wycinany jest środek obrazu, krawędzie znikają\nRozciągnij → obraz zostaje zniekształcony, aby wypełnić ramkę';

  @override
  String get deleteOriginal => 'Usuń oryginał';

  @override
  String get originalTrashed =>
      'Oryginał przeniesiono do kosza — można go stamtąd przywrócić.';

  @override
  String get originalTrashFailed => 'Nie udało się usunąć oryginału.';

  @override
  String get burnInSubtitlesLabel => 'Dodaj napisy';

  @override
  String get burnInSubtitlesInfoContent =>
      'Stałe: napisy są rysowane na obrazie wideo. Są widoczne w każdym odtwarzaczu i nie można ich później wyłączyć. W filmach pozostających w HDR mogą wydawać się bardzo jasne.\n\nOpcjonalne: napisy są dodawane jako osobna ścieżka, którą można włączyć lub wyłączyć w odtwarzaczu. Nie każdy odtwarzacz je pokazuje, a podczas udostępniania filmu często znikają. Niedostępne dla AVI i MPEG-TS.\n\nObsługuje pliki SRT i ASS. Formatowanie i pozycje ASS są w pełni zachowane w trybie „Stałe” i w plikach MKV. Inne formaty zachowują tylko część formatowania i nie zachowują pozycji.';

  @override
  String get subtitleModeBurnIn => 'Stałe';

  @override
  String get subtitleModeTrack => 'Opcjonalne';

  @override
  String get subtitleTrackEmpty =>
      'W wybranym fragmencie filmu nie ma napisów.';

  @override
  String get sharedVideoBusy =>
      'Najpierw dokończ bieżącą konwersję, a potem udostępnij film ponownie.';

  @override
  String get burnInSubtitlesSelect => 'Wybierz plik SRT lub ASS';

  @override
  String get burnInSubtitlesRemove => 'Usuń plik napisów';

  @override
  String get burnInSubtitlesUnsupported => 'Wybierz plik .srt lub .ass.';

  @override
  String get burnInSubtitlesInvalid =>
      'Nie można odczytać tego pliku napisów lub nie zawiera on prawidłowych napisów.';

  @override
  String get burnInSubtitlesMissing =>
      'Plik napisów nie jest już dostępny. Wybierz go ponownie.';

  @override
  String get subtitleTextSizeLabel => 'Rozmiar tekstu';

  @override
  String get subtitleTextSizeSmall => 'Mały';

  @override
  String get subtitleTextSizeMedium => 'Średni';

  @override
  String get subtitleTextSizeLarge => 'Duży';

  @override
  String get subtitlePositionLabel => 'Pozycja';

  @override
  String get subtitlePositionBottom => 'Na dole';

  @override
  String get subtitlePositionTop => 'Na górze';

  @override
  String get subtitleBackgroundTitle => 'Szare tło';

  @override
  String batchSummary(int count, String duration) {
    return 'Filmy: $count · $duration';
  }

  @override
  String get batchOnlySingleHint =>
      'Przycinanie i napisy są dostępne tylko dla jednego filmu.';

  @override
  String batchUnreadable(int count) {
    return 'Niektórych filmów nie udało się odczytać i zostały pominięte ($count).';
  }

  @override
  String batchTruncated(int max) {
    return 'Dodano tylko pierwsze filmy (maks. $max).';
  }

  @override
  String get batchRemoveVideo => 'Usuń';

  @override
  String get batchAudioFolderTitle => 'Zapisz pliki audio';

  @override
  String get batchAudioFolderContent =>
      'Wybierz folder na pliki audio. Wszystkie pliki z tej serii zostaną w nim zapisane.';

  @override
  String get batchChooseFolder => 'Wybierz folder';

  @override
  String batchProgressTitle(int current, int total) {
    return 'Film $current z $total';
  }

  @override
  String get batchSkipVideo => 'Pomiń film';

  @override
  String get batchCancelContent => 'Gotowe filmy pozostaną zapisane.';

  @override
  String get batchStatusWaiting => 'Oczekuje';

  @override
  String get batchStatusSaved => 'Zapisano';

  @override
  String get batchStatusFailed => 'Niepowodzenie';

  @override
  String get batchStatusSkipped => 'Pominięto';

  @override
  String batchResult(int saved, int total) {
    return 'Zapisano $saved z $total';
  }

  @override
  String get batchDeleteOriginals => 'Usuń oryginały';

  @override
  String get batchOriginalsTrashed =>
      'Oryginały przeniesiono do kosza — można je stamtąd przywrócić.';

  @override
  String get batchStatusNoAudio => 'Brak dźwięku';

  @override
  String get noAudioTrack => 'Ten film nie ma ścieżki dźwiękowej.';

  @override
  String get batchNoAudioTracks =>
      'Żaden z tych filmów nie ma ścieżki dźwiękowej.';

  @override
  String get welcomeTitle => 'Witaj w Konwerterze wideo';

  @override
  String welcomeIntro(String selectButton, String convertButton) {
    return 'Stuknij „$selectButton”, wybierz jakość, a potem „$convertButton”. Wszystko dzieje się bezpośrednio na Twoim telefonie, Twoje filmy nie są nigdzie przesyłane.';
  }

  @override
  String get welcomeDiscover => 'Odkryj więcej możliwości';

  @override
  String get welcomeBatchTitle => 'Wiele filmów naraz';

  @override
  String get welcomeBatchDescription =>
      'Zaznacz kilka filmów w oknie wyboru. Zostaną przekonwertowane po kolei z tymi samymi ustawieniami.';

  @override
  String get welcomeShareTitle => 'Prosto z galerii';

  @override
  String get welcomeShareDescription =>
      'W galerii stuknij „Udostępnij” przy filmie i wybierz „Konwerter wideo”.';

  @override
  String get welcomeExpertTitle => 'Tryb ekspercki';

  @override
  String get welcomeExpertDescription =>
      'Samodzielnie wybierz kodek, format, rozdzielczość i przepływność oraz dodaj napisy.';

  @override
  String get welcomeOutro => 'Miłego konwertowania!';

  @override
  String get welcomeStart => 'Zaczynamy';

  @override
  String get presetLabel => 'Zestaw ustawień';

  @override
  String get presetDefault => 'Domyślne';

  @override
  String get presetModified => 'Zestaw ustawień (zmieniono)';

  @override
  String get presetNew => 'Nowy zestaw ustawień';

  @override
  String get presetSave => 'Zapisz zestaw ustawień';

  @override
  String get presetName => 'Nazwa';

  @override
  String get presetSaveHint =>
      'Plik napisów i obszar przycinania nie są zapisywane.';

  @override
  String get presetNameTaken => 'Ta nazwa jest już używana.';

  @override
  String presetOverwriteContent(String name) {
    return '„$name” już istnieje. Zastąpić?';
  }

  @override
  String get presetOverwrite => 'Zastąp';

  @override
  String get presetRename => 'Zmień nazwę zestawu';

  @override
  String get presetDelete => 'Usuń zestaw';

  @override
  String presetDeleteContent(String name) {
    return 'Usunąć zestaw „$name”?';
  }

  @override
  String presetSaved(String name) {
    return 'Zapisano zestaw „$name”.';
  }

  @override
  String get normalSubtitlesInfoContent =>
      'Napisy są na stałe nanoszone na obraz. Są widoczne w każdym odtwarzaczu i nie można ich później wyłączyć.\n\nObsługuje pliki SRT i ASS. Rozmiar tekstu, pozycja i napisy opcjonalne są dostępne w trybie eksperckim.';

  @override
  String get streamCopyLabel => 'Oryginał (kopiuj)';

  @override
  String get streamCopyInfoContent =>
      'Oryginał (kopiuj) zachowuje ścieżkę bez zmian i bez ponownego kodowania. Działa bardzo szybko i bez utraty jakości, ale plik nie staje się mniejszy. Formaty, które nie obsługują kodeka, są wyłączone.';

  @override
  String get streamCopyVideoUse =>
      'Przydatne, gdy chcesz przekonwertować tylko dźwięk, a obraz pozostawić bez zmian.';

  @override
  String get streamCopyAudioUse =>
      'Zalecane, gdy chcesz przekonwertować tylko wideo, a dźwięk pozostawić bez zmian.';

  @override
  String get streamCopyVideoHint =>
      'Wideo jest kopiowane bez zmian. Jakość, rozdzielczość i liczba klatek na sekundę pozostają jak w oryginale.';

  @override
  String streamCopyStartHint(String time) {
    return 'Skopiowane wideo może zaczynać się tylko od klatki kluczowej. Rozpocznie się od $time.';
  }

  @override
  String streamCopySubtitlesHint(String format) {
    return '$format nie może zawierać napisów, gdy wideo jest kopiowane. Wybierz inny format lub usuń napisy.';
  }

  @override
  String streamCopyBatchHint(int count) {
    return 'Filmy, których nie można skopiować i które zostaną ponownie zakodowane: $count';
  }
}
