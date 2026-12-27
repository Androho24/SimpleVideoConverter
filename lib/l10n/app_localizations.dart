// ignore_for_file: text_direction_code_point_in_literal, text_direction_code_point_in_comment
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_af.dart';
import 'app_localizations_ar.dart';
import 'app_localizations_az.dart';
import 'app_localizations_bg.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_bs.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_et.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_hy.dart';
import 'app_localizations_id.dart';
import 'app_localizations_is.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_kk.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_lt.dart';
import 'app_localizations_lv.dart';
import 'app_localizations_mk.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_ne.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_sq.dart';
import 'app_localizations_sr.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_sw.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('af'),
    Locale('ar'),
    Locale('az'),
    Locale('bg'),
    Locale('bn'),
    Locale('bs'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('es', '419'),
    Locale('et'),
    Locale('fa'),
    Locale('fi'),
    Locale('fil'),
    Locale('fr'),
    Locale('he'),
    Locale('hi'),
    Locale('hr'),
    Locale('hu'),
    Locale('hy'),
    Locale('id'),
    Locale('is'),
    Locale('it'),
    Locale('ja'),
    Locale('kk'),
    Locale('ko'),
    Locale('lt'),
    Locale('lv'),
    Locale('mk'),
    Locale('mr'),
    Locale('ms'),
    Locale('nb'),
    Locale('ne'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('ro'),
    Locale('ru'),
    Locale('sk'),
    Locale('sl'),
    Locale('sq'),
    Locale('sr'),
    Locale('sv'),
    Locale('sw'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
    Locale('zh', 'TW'),
  ];

  /// Label für das Qualitäts-Dropdown
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get qualityLabel;

  /// Qualitätsstufe 2160p, hohe Qualität (CRF 18)
  ///
  /// In en, this message translates to:
  /// **'2160p High'**
  String get quality2160pHigh;

  /// Qualitätsstufe 2160p, mittlere Qualität (CRF 23)
  ///
  /// In en, this message translates to:
  /// **'2160p Medium'**
  String get quality2160pMedium;

  /// Qualitätsstufe 2160p, niedrige Qualität (CRF 27)
  ///
  /// In en, this message translates to:
  /// **'2160p Low'**
  String get quality2160pLow;

  /// Qualitätsstufe 2160p, sehr niedrige Qualität (CRF 32)
  ///
  /// In en, this message translates to:
  /// **'2160p Very Low'**
  String get quality2160pVeryLow;

  /// Qualitätsstufe 1440p, hohe Qualität (CRF 18)
  ///
  /// In en, this message translates to:
  /// **'1440p High'**
  String get quality1440pHigh;

  /// Qualitätsstufe 1440p, mittlere Qualität (CRF 23)
  ///
  /// In en, this message translates to:
  /// **'1440p Medium'**
  String get quality1440pMedium;

  /// Qualitätsstufe 1440p, niedrige Qualität (CRF 27)
  ///
  /// In en, this message translates to:
  /// **'1440p Low'**
  String get quality1440pLow;

  /// Qualitätsstufe 1440p, sehr niedrige Qualität (CRF 32)
  ///
  /// In en, this message translates to:
  /// **'1440p Very Low'**
  String get quality1440pVeryLow;

  /// Qualitätsstufe 1080p, hohe Qualität (CRF 18)
  ///
  /// In en, this message translates to:
  /// **'1080p High'**
  String get quality1080pHigh;

  /// Qualitätsstufe 1080p, mittlere Qualität (CRF 23)
  ///
  /// In en, this message translates to:
  /// **'1080p Medium'**
  String get quality1080pMedium;

  /// Qualitätsstufe 1080p, niedrige Qualität (CRF 27)
  ///
  /// In en, this message translates to:
  /// **'1080p Low'**
  String get quality1080pLow;

  /// Qualitätsstufe 1080p, sehr niedrige Qualität (CRF 32)
  ///
  /// In en, this message translates to:
  /// **'1080p Very Low'**
  String get quality1080pVeryLow;

  /// Qualitätsstufe 720p, hohe Qualität (CRF 18)
  ///
  /// In en, this message translates to:
  /// **'720p High'**
  String get quality720pHigh;

  /// Qualitätsstufe 720p, mittlere Qualität (CRF 23)
  ///
  /// In en, this message translates to:
  /// **'720p Medium'**
  String get quality720pMedium;

  /// Qualitätsstufe 720p, niedrige Qualität (CRF 27)
  ///
  /// In en, this message translates to:
  /// **'720p Low'**
  String get quality720pLow;

  /// Qualitätsstufe 720p, sehr niedrige Qualität (CRF 32)
  ///
  /// In en, this message translates to:
  /// **'720p Very Low'**
  String get quality720pVeryLow;

  /// Qualitätsstufe 480p, hohe Qualität (CRF 18)
  ///
  /// In en, this message translates to:
  /// **'480p High'**
  String get quality480pHigh;

  /// Qualitätsstufe 480p, mittlere Qualität (CRF 23)
  ///
  /// In en, this message translates to:
  /// **'480p Medium'**
  String get quality480pMedium;

  /// Qualitätsstufe 480p, niedrige Qualität (CRF 27)
  ///
  /// In en, this message translates to:
  /// **'480p Low'**
  String get quality480pLow;

  /// Qualitätsstufe 480p, sehr niedrige Qualität (CRF 32)
  ///
  /// In en, this message translates to:
  /// **'480p Very Low'**
  String get quality480pVeryLow;

  /// Qualitätsstufe 360p, hohe Qualität (CRF 18)
  ///
  /// In en, this message translates to:
  /// **'360p High'**
  String get quality360pHigh;

  /// Qualitätsstufe 360p, mittlere Qualität (CRF 23)
  ///
  /// In en, this message translates to:
  /// **'360p Medium'**
  String get quality360pMedium;

  /// Qualitätsstufe 360p, niedrige Qualität (CRF 27)
  ///
  /// In en, this message translates to:
  /// **'360p Low'**
  String get quality360pLow;

  /// Qualitätsstufe 360p, sehr niedrige Qualität (CRF 32)
  ///
  /// In en, this message translates to:
  /// **'360p Very Low'**
  String get quality360pVeryLow;

  /// Entfernt Audio vom Video
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get mute;

  /// Bestätigungsknopf in Dialogen
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// Button zum Öffnen der Videogalerie
  ///
  /// In en, this message translates to:
  /// **'Select video'**
  String get selectVideo;

  /// Ladezustand beim Öffnen des Videos
  ///
  /// In en, this message translates to:
  /// **'Loading video…'**
  String get videoLoading;

  /// Normal-Modus Segment
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get modeNormal;

  /// Expert-Modus Segment
  ///
  /// In en, this message translates to:
  /// **'Expert'**
  String get modeExpert;

  /// Fehlermeldung ungültige Datei
  ///
  /// In en, this message translates to:
  /// **'Please select a valid video file.'**
  String get invalidVideoFile;

  /// SnackBar, wenn ein aus einer anderen App geteiltes Video nicht lesbar ist, meist fehlt die Berechtigung. {button} ist die Beschriftung aus selectVideo
  ///
  /// In en, this message translates to:
  /// **'The shared video could not be read. Open it in the app using “{button}”.'**
  String sharedVideoReadError(String button);

  /// Shown when Android cannot read the selected video, e.g. from an SD card or an offline cloud provider
  ///
  /// In en, this message translates to:
  /// **'The video could not be read. Copy it to the device\'s internal storage and try again.'**
  String get fileLoadError;

  /// Button on an error message that opens the technical details to copy
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get errorDetails;

  /// Hinweis wenn Vorschau nicht möglich (z.B. Auflösung zu hoch)
  ///
  /// In en, this message translates to:
  /// **'Preview not available. The video can still be converted.'**
  String get previewNotAvailable;

  /// Platzhaltertext im UI wenn keine Vorschau angezeigt werden kann
  ///
  /// In en, this message translates to:
  /// **'Preview not available\n(Resolution too high for this device)'**
  String get previewNotAvailableLabel;

  /// Hinweis wenn kein Video geladen
  ///
  /// In en, this message translates to:
  /// **'Please load a video first.'**
  String get noVideoLoaded;

  /// Dialog-Titel Konvertierung abbrechen
  ///
  /// In en, this message translates to:
  /// **'Cancel conversion?'**
  String get cancelConversionTitle;

  /// Dialog-Inhalt Konvertierung abbrechen
  ///
  /// In en, this message translates to:
  /// **'The conversion progress will be lost.'**
  String get cancelConversionContent;

  /// Button Konvertierung fortsetzen
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueConversion;

  /// Allgemeiner Abbrechen-Button
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Dialog-Titel Video verwerfen
  ///
  /// In en, this message translates to:
  /// **'Discard video?'**
  String get discardVideoTitle;

  /// Dialog-Inhalt Video verwerfen
  ///
  /// In en, this message translates to:
  /// **'The converted video will be deleted and not saved.'**
  String get discardVideoContent;

  /// Button Video behalten
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get keep;

  /// Button Video verwerfen
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// Button Video speichern
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Titel des nativen Speichern-Dialogs
  ///
  /// In en, this message translates to:
  /// **'Save video'**
  String get saveVideoDialogTitle;

  /// Snackbar Erfolgsmeldung nach dem Speichern
  ///
  /// In en, this message translates to:
  /// **'Saved!'**
  String get savedSuccess;

  /// Snackbar-Action gespeichertes Video öffnen
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// Button öffnet die System-Galerie-App nach erfolgreichem Speichern
  ///
  /// In en, this message translates to:
  /// **'Open gallery'**
  String get openGallery;

  /// Button öffnet das gespeicherte Video im System-Player (mit Album-Context via MediaStore-URI)
  ///
  /// In en, this message translates to:
  /// **'Open video'**
  String get openVideo;

  /// Settings-Switch: Auto-Save für Video-Output
  ///
  /// In en, this message translates to:
  /// **'Auto-save videos to gallery'**
  String get autoSaveTitle;

  /// Erklärungstext zum Auto-Save-Switch
  ///
  /// In en, this message translates to:
  /// **'Videos are saved automatically after conversion.'**
  String get autoSaveSubtitle;

  /// Titel der Video-Codec-Auswahl in den App-Einstellungen
  ///
  /// In en, this message translates to:
  /// **'Video codec'**
  String get videoCodecTitle;

  /// Untertitel der Video-Codec-Auswahl
  ///
  /// In en, this message translates to:
  /// **'Video codec for conversions in normal mode'**
  String get videoCodecSubtitle;

  /// Titel des Info-Dialogs zur Video-Codec-Auswahl
  ///
  /// In en, this message translates to:
  /// **'H.264, H.265/HEVC or AV1?'**
  String get videoCodecInfoTitle;

  /// Erklärung der Unterschiede zwischen H.264 und H.265/HEVC
  ///
  /// In en, this message translates to:
  /// **'H.264 offers the best compatibility and usually converts faster.\n\nH.265/HEVC can produce smaller files at comparable visual quality, but conversion takes longer. Older devices or apps may not be able to play the result.\n\nAV1 is a modern codec designed for small files. Older devices and apps often cannot play the result.\n\nAll encoders are included in the app and do not depend on codecs installed on the device.'**
  String get videoCodecInfoContent;

  /// Snackbar Fehler beim Speichern
  ///
  /// In en, this message translates to:
  /// **'Error saving. There may not be enough storage space.'**
  String get saveError;

  /// Snackbar Fehler beim Speichern – zu wenig RAM (Audio readAsBytes OOM)
  ///
  /// In en, this message translates to:
  /// **'Not enough memory to save this file. Try a shorter clip or lower quality.'**
  String get saveErrorOutOfMemory;

  /// Statustext nach abgeschlossener Konvertierung
  ///
  /// In en, this message translates to:
  /// **'Done!'**
  String get conversionDone;

  /// Fortschrittstext während der Konvertierung
  ///
  /// In en, this message translates to:
  /// **'Converting: {percent}%'**
  String conversionProgress(String percent);

  /// Fehlermeldung wenn Konvertierung fehlschlägt
  ///
  /// In en, this message translates to:
  /// **'Conversion failed: {error}'**
  String conversionFailed(String error);

  /// Titel der Einstellungsseite und Tooltip
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Lizenzen ListTile Titel
  ///
  /// In en, this message translates to:
  /// **'Licenses'**
  String get licensesTitle;

  /// Lizenzen ListTile Untertitel
  ///
  /// In en, this message translates to:
  /// **'Open-source licenses of this app'**
  String get licensesSubtitle;

  /// GPL-Lizenztext ListTile Titel
  ///
  /// In en, this message translates to:
  /// **'GPL-3.0 License Text'**
  String get gplLicenseTitle;

  /// Quellcode ListTile Titel
  ///
  /// In en, this message translates to:
  /// **'Source Code (GitHub)'**
  String get sourceCodeTitle;

  /// Datenschutz ListTile Titel
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicyTitle;

  /// Ad Consent Settings ListTile Titel
  ///
  /// In en, this message translates to:
  /// **'Privacy Settings'**
  String get adConsentTitle;

  /// Impressum ListTile Titel
  ///
  /// In en, this message translates to:
  /// **'Imprint'**
  String get imprintTitle;

  /// Snackbar wenn Link nicht geöffnet werden kann
  ///
  /// In en, this message translates to:
  /// **'The link could not be opened.'**
  String get linkOpenError;

  /// Tooltip am Info-Button für Stummschalten
  ///
  /// In en, this message translates to:
  /// **'Mute explained'**
  String get muteTooltip;

  /// Inhalt des Stummschalten-Info-Dialogs
  ///
  /// In en, this message translates to:
  /// **'Removes audio completely from the converted video.\n\nUseful e.g. to remove background noise or reduce file size.'**
  String get muteInfoContent;

  /// Geschätzte Dateigröße unter dem Konvertieren-Button
  ///
  /// In en, this message translates to:
  /// **'Estimated size: {size} MB'**
  String estimatedSize(String size);

  /// Haupt-Konvertieren-Button
  ///
  /// In en, this message translates to:
  /// **'Convert'**
  String get convertButton;

  /// Label für den CRF-Dropdown
  ///
  /// In en, this message translates to:
  /// **'Video quality (CRF)'**
  String get crfLabel;

  /// Titel des CRF-Info-Dialogs
  ///
  /// In en, this message translates to:
  /// **'CRF — Video quality'**
  String get crfInfoTitle;

  /// Inhalt des CRF-Info-Dialogs
  ///
  /// In en, this message translates to:
  /// **'18 → visually nearly lossless\n23 → standard (good balance)\n28 → visible quality loss\n51 → lowest quality\n\nRecommended: 18–28\n\nH.265: 28 gives much smaller files at slightly lower quality than H.264 at 23.'**
  String get crfInfoContent;

  /// CRF-Erklärung für die 0–63-Skala von VP9 und AV1
  ///
  /// In en, this message translates to:
  /// **'25 → visually nearly lossless\n30 → standard (good balance)\n38 → visible quality loss\n63 → lowest quality\n\nRecommended: 25–38\n\nVP9 and AV1 use a 0–63 scale: the same value corresponds to a different quality than with H.264/H.265.'**
  String get crfInfoContentWideScale;

  /// Label für die Breite/Höhe-Felder
  ///
  /// In en, this message translates to:
  /// **'Resolution'**
  String get resolutionLabel;

  /// Titel des Auflösungs-Info-Dialogs
  ///
  /// In en, this message translates to:
  /// **'Common resolutions'**
  String get resolutionInfoTitle;

  /// Inhalt des Auflösungs-Info-Dialogs
  ///
  /// In en, this message translates to:
  /// **'3840 × 2160 — 4K UHD\n2560 × 1440 — 2K QHD\n1920 × 1080 — Full HD\n1280 ×  720 — HD\n 854 ×  480 — 480p\n 640 ×  360 — 360p\n 426 ×  240 — 240p\n\nTip: Leave one field empty = the other will be calculated proportionally.'**
  String get resolutionInfoContent;

  /// Label für das Breite-Textfeld
  ///
  /// In en, this message translates to:
  /// **'Width'**
  String get widthLabel;

  /// Label für das Höhe-Textfeld
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get heightLabel;

  /// Hint-Text in den Breite/Höhe-Feldern
  ///
  /// In en, this message translates to:
  /// **'Empty = Original'**
  String get emptyEqualsOriginal;

  /// Label für die FPS-Auswahl
  ///
  /// In en, this message translates to:
  /// **'FPS'**
  String get fpsLabel;

  /// Titel des FPS-Info-Dialogs
  ///
  /// In en, this message translates to:
  /// **'Frames per second'**
  String get fpsInfoTitle;

  /// Inhalt des FPS-Info-Dialogs
  ///
  /// In en, this message translates to:
  /// **'Orig  → Keep source video FPS\n24    → Cinema standard\n25    → PAL/TV standard (Europe)\n30    → NTSC/TV, social media\n60    → Smooth, gaming, sports'**
  String get fpsInfoContent;

  /// Label für das Audio-Bitrate-Dropdown
  ///
  /// In en, this message translates to:
  /// **'Audio bitrate'**
  String get audioBitrateLabel;

  /// Audio-Bitrate-Eintrag für kein Audio
  ///
  /// In en, this message translates to:
  /// **'Silent'**
  String get silent;

  /// Inhalt des Audio-Bitrate-Info-Dialogs
  ///
  /// In en, this message translates to:
  /// **'Silent   → no audio\n64 kbps  → voice, podcasts\n96 kbps  → good voice quality\n128 kbps → standard music\n192 kbps → high audio quality\n320 kbps → maximum MP3 quality'**
  String get audioBitrateInfoContent;

  /// Label für die Audio-Codec-Auswahl
  ///
  /// In en, this message translates to:
  /// **'Audio codec'**
  String get audioCodecLabel;

  /// Erklärung der Video-Codecs im Expertenmodus
  ///
  /// In en, this message translates to:
  /// **'H.264 → best compatibility and usually faster encoding\nH.265 → smaller files at comparable quality, slower encoding\nVP9 → efficient open codec for WebM and MKV, slower software encoding\nAV1 → modern codec for small files, software-only encoding\nXvid → legacy MPEG-4 codec for AVI and older players\n\nThe output formats below are enabled according to the selected video and audio codecs.'**
  String get expertVideoCodecInfoContent;

  /// Label des Xvid-Codecs im Expertenmodus
  ///
  /// In en, this message translates to:
  /// **'Xvid (Legacy)'**
  String get xvidLegacyLabel;

  /// Warnhinweis zur Encoding-Dauer von AV1
  ///
  /// In en, this message translates to:
  /// **'AV1 uses software encoding only and is much slower than H.264/H.265.'**
  String get av1SlowHint;

  /// Zusatzhinweis für AV1 oberhalb von 720p
  ///
  /// In en, this message translates to:
  /// **'For resolutions above 720p, consider scaling down first.'**
  String get av1HighResHint;

  /// Inhalt des Audio-Codec-Info-Dialogs
  ///
  /// In en, this message translates to:
  /// **'AAC → standard for MP4, best compatibility\nMP3 → widely used legacy codec\nOpus → modern and efficient, ideal for WebM and MKV\nAC3 → Dolby Digital, shown only for surround sources (≥ 3 channels)\nVorbis → open codec for WebM and MKV\n\nIncompatible output formats are disabled automatically.'**
  String get audioCodecInfoContent;

  /// Label für die Output-Format-Auswahl
  ///
  /// In en, this message translates to:
  /// **'Output format'**
  String get outputFormatLabel;

  /// Inhalt des Output-Format-Info-Dialogs
  ///
  /// In en, this message translates to:
  /// **'MP4 → universal, best compatibility\nMKV → flexible container for all offered codecs\nMOV → Apple/QuickTime workflows\nAVI → legacy format using Xvid\nMPEG-TS → TV and streaming transport stream\nWebM → modern web format using VP9 with Opus or Vorbis\n\nIncompatible formats appear dimmed. Selecting one automatically applies its default video codec and, if needed, a compatible audio codec.'**
  String get outputFormatInfoContent;

  /// Hinweis auf kompatible Container
  ///
  /// In en, this message translates to:
  /// **'{videoCodec} + {audioCodec} is supported by: {formats}'**
  String compatibleFormatsHint(
    String videoCodec,
    String audioCodec,
    String formats,
  );

  /// Snackbar nach automatischem Containerwechsel
  ///
  /// In en, this message translates to:
  /// **'Output format changed to {format}.'**
  String outputFormatAdjusted(String format);

  /// FPS-Option: Original-Framerate des Quellvideos
  ///
  /// In en, this message translates to:
  /// **'Orig'**
  String get orig;

  /// Titel des Auflösungs-Erklärungs-Dialogs in QualitySelector
  ///
  /// In en, this message translates to:
  /// **'What do the resolutions mean?'**
  String get resolutionExplainTitle;

  /// Inhalt des Auflösungs-Erklärungs-Dialogs
  ///
  /// In en, this message translates to:
  /// **'360p  (640×360)   → very small file,\ne.g. for WhatsApp\n\n480p  (854×480)   → Standard Definition (SD)\n\n720p  (1280×720)  → HD, good for mobile devices\n\n1080p (1920×1080) → Full HD, standard for\n                          YouTube & TV\n\nHigh/Medium/Low describes quality at the same resolution — higher = larger file.'**
  String get resolutionExplainContent;

  /// Tooltip am Info-Button neben dem Qualitäts-Dropdown
  ///
  /// In en, this message translates to:
  /// **'Resolutions explained'**
  String get resolutionTooltip;

  /// Label über dem Trim-Slider
  ///
  /// In en, this message translates to:
  /// **'Trim range'**
  String get trimArea;

  /// Startzeit des Trim-Bereichs
  ///
  /// In en, this message translates to:
  /// **'Start: {time}'**
  String trimStartLabel(String time);

  /// Endzeit des Trim-Bereichs
  ///
  /// In en, this message translates to:
  /// **'End: {time}'**
  String trimEndLabel(String time);

  /// Tooltip des Scheren-Knopfs links unter dem Trim-Slider: setzt den Anfang auf die aktuelle Wiedergabeposition
  ///
  /// In en, this message translates to:
  /// **'Start here'**
  String get trimStartHere;

  /// Tooltip des Scheren-Knopfs rechts unter dem Trim-Slider: setzt das Ende auf die aktuelle Wiedergabeposition
  ///
  /// In en, this message translates to:
  /// **'End here'**
  String get trimEndHere;

  /// Tooltip des Pfeils links neben dem Scheren-Knopf: verschiebt den Griff 0,1 Sekunden früher
  ///
  /// In en, this message translates to:
  /// **'0.1 s earlier'**
  String get trimNudgeEarlier;

  /// Tooltip des Pfeils rechts neben dem Scheren-Knopf: verschiebt den Griff 0,1 Sekunden später
  ///
  /// In en, this message translates to:
  /// **'0.1 s later'**
  String get trimNudgeLater;

  /// Platzhaltertext während das Native Ad lädt
  ///
  /// In en, this message translates to:
  /// **'Loading ad…'**
  String get adLoading;

  /// Prefix für den vorausgefüllten Dateinamen im Speichern-Dialog
  ///
  /// In en, this message translates to:
  /// **'converted_'**
  String get convertedPrefix;

  /// Titel des IAP-Eintrags im Settings-Screen
  ///
  /// In en, this message translates to:
  /// **'Remove Ads'**
  String get removeAdsTitle;

  /// Untertitel mit dynamischem Preis aus dem Play Store
  ///
  /// In en, this message translates to:
  /// **'One-time purchase – {price}'**
  String removeAdsSubtitle(String price);

  /// Titel wenn IAP bereits gekauft wurde
  ///
  /// In en, this message translates to:
  /// **'Ad-free ✓'**
  String get removeAdsActiveTitle;

  /// Untertitel wenn IAP bereits gekauft wurde
  ///
  /// In en, this message translates to:
  /// **'Thank you for your support!'**
  String get removeAdsActiveSubtitle;

  /// Button zum Wiederherstellen eines früheren IAP-Kaufs
  ///
  /// In en, this message translates to:
  /// **'Restore purchase'**
  String get restorePurchasesTitle;

  /// Kauf-Button im Settings-Screen
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get purchaseButton;

  /// Fehlermeldung bei gescheitertem IAP
  ///
  /// In en, this message translates to:
  /// **'Purchase failed. Please try again.'**
  String get purchaseError;

  /// Erfolgsmeldung nach IAP-Kauf
  ///
  /// In en, this message translates to:
  /// **'Thanks! Ads have been disabled.'**
  String get purchaseSuccess;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Video Converter'**
  String get appName;

  /// Switch-Label für Audio-Only-Modus
  ///
  /// In en, this message translates to:
  /// **'Audio Only'**
  String get audioOnly;

  /// Tooltip am Info-Button für Nur-Audio
  ///
  /// In en, this message translates to:
  /// **'Audio Only explained'**
  String get audioOnlyTooltip;

  /// Inhalt des Nur-Audio-Info-Dialogs
  ///
  /// In en, this message translates to:
  /// **'Extracts only the audio track from the video — no picture.\n\nNormal mode: MP3 at 192 kbps.\nExpert mode: Codec and bitrate from the audio settings.\n\nUseful e.g. to save music or podcasts from videos.'**
  String get audioOnlyInfoContent;

  /// Tooltip des Seitenverhältnis-Lock-Buttons (gesperrt)
  ///
  /// In en, this message translates to:
  /// **'Aspect ratio locked'**
  String get aspectLocked;

  /// Tooltip des Seitenverhältnis-Lock-Buttons (entsperrt)
  ///
  /// In en, this message translates to:
  /// **'Aspect ratio unlocked'**
  String get aspectUnlocked;

  /// Titel des CPU-Warnhinweis-Dialogs bei großen Eingabedateien
  ///
  /// In en, this message translates to:
  /// **'Large file'**
  String get cpuWarningTitle;

  /// Inhalt des CPU-Warnhinweis-Dialogs
  ///
  /// In en, this message translates to:
  /// **'This video is longer than 5 minutes. On older devices, the conversion may cause high CPU usage — that\'s normal.\n\nYou can just put your phone aside; the app will keep running in the background.'**
  String get cpuWarningContent;

  /// Checkbox-Label im CPU-Warnhinweis-Dialog
  ///
  /// In en, this message translates to:
  /// **'Don\'t show again'**
  String get cpuWarningCheckbox;

  /// Titel des Speicherplatz-Warndialogs vor der Konvertierung
  ///
  /// In en, this message translates to:
  /// **'Not enough storage'**
  String get storageWarningTitle;

  /// No description provided for @storageWarningContent.
  ///
  /// In en, this message translates to:
  /// **'Your device only has {available} MB free. The conversion needs approximately {required} MB. Please free up some space first.'**
  String storageWarningContent(String available, String required);

  /// Titel des Feedback-Eintrags in den Einstellungen und des Screens
  ///
  /// In en, this message translates to:
  /// **'Feedback & Support'**
  String get feedbackTitle;

  /// Untertitel des Feedback-Eintrags in den Einstellungen
  ///
  /// In en, this message translates to:
  /// **'Send bugs, suggestions or feedback'**
  String get feedbackSubtitle;

  /// Label über dem Kategorie-Dropdown im Feedback-Screen
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get feedbackCategoryLabel;

  /// Dropdown-Option: Bug-Bericht
  ///
  /// In en, this message translates to:
  /// **'Report a Bug'**
  String get feedbackCategoryBug;

  /// Dropdown-Option: Feature-Wunsch
  ///
  /// In en, this message translates to:
  /// **'Feature Request'**
  String get feedbackCategoryFeature;

  /// Dropdown-Option: allgemeines Feedback
  ///
  /// In en, this message translates to:
  /// **'General Feedback'**
  String get feedbackCategoryFeedback;

  /// Placeholder-Text im Nachrichtenfeld des Feedback-Screens
  ///
  /// In en, this message translates to:
  /// **'Describe your issue…'**
  String get feedbackMessageHint;

  /// Beschriftung des Senden-Buttons im Feedback-Screen
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get feedbackSendButton;

  /// No description provided for @notificationPermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Background Conversion'**
  String get notificationPermissionTitle;

  /// No description provided for @notificationPermissionContent.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications so the conversion can continue while you use other apps. Without this, the app must stay open.'**
  String get notificationPermissionContent;

  /// No description provided for @notificationPermissionNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not Now'**
  String get notificationPermissionNotNow;

  /// No description provided for @notificationPermissionAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get notificationPermissionAllow;

  /// No description provided for @notificationPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Enable notifications in Settings to convert in the background.'**
  String get notificationPermissionDenied;

  /// No description provided for @notificationPermissionOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get notificationPermissionOpenSettings;

  /// No description provided for @backButton.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backButton;

  /// No description provided for @appSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'App Settings'**
  String get appSettingsTitle;

  /// No description provided for @appSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-save & privacy settings'**
  String get appSettingsSubtitle;

  /// No description provided for @openSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'Open Source'**
  String get openSourceTitle;

  /// No description provided for @openSourceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Licenses & source code'**
  String get openSourceSubtitle;

  /// No description provided for @openSourceLicensesTitle.
  ///
  /// In en, this message translates to:
  /// **'Open Source Licenses'**
  String get openSourceLicensesTitle;

  /// No description provided for @legalSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get legalSectionTitle;

  /// No description provided for @proSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Pro'**
  String get proSectionTitle;

  /// Label für den Encoding-Modus-Toggle (CRF vs. Bitrate)
  ///
  /// In en, this message translates to:
  /// **'Encoding Mode'**
  String get encodingModeLabel;

  /// Segment für CRF-Modus im Encoding-Toggle
  ///
  /// In en, this message translates to:
  /// **'Quality (CRF)'**
  String get encodingModeCrf;

  /// Segment für Bitrate-Modus im Encoding-Toggle
  ///
  /// In en, this message translates to:
  /// **'Bitrate'**
  String get encodingModeBitrate;

  /// Auswahlfeld für die Tonspur; erscheint nur bei mehreren. Mit angehängter Nummer auch Name einer Spur ohne Sprachangabe („Tonspur 2“)
  ///
  /// In en, this message translates to:
  /// **'Audio track'**
  String get audioTrackLabel;

  /// Eintrag der Tonspur-Auswahl: alle Spuren übernehmen
  ///
  /// In en, this message translates to:
  /// **'All audio tracks'**
  String get audioTrackAll;

  /// Eintrag der Tonspur-Auswahl im Batch: von jedem Video die als Standard markierte Spur
  ///
  /// In en, this message translates to:
  /// **'Default track'**
  String get audioTrackDefault;

  /// Info-Dialog zur Tonspur-Auswahl, in beiden Modi und im Batch
  ///
  /// In en, this message translates to:
  /// **'Some videos contain several audio tracks, for example in different languages. Choose which one to keep.\n\nIf you keep all audio tracks, the file gets larger. You can switch between them only in players that support this.\n\nThe preview may play a different audio track.'**
  String get audioTrackInfoContent;

  /// Label für die Audiokanal-Auswahl
  ///
  /// In en, this message translates to:
  /// **'Audio channels'**
  String get audioChannelsLabel;

  /// Inhalt des Audiokanal-Info-Dialogs
  ///
  /// In en, this message translates to:
  /// **'Original → keep source channel layout\nStereo → 2.0 (downmix if needed)\nMono → 1 channel (smallest file)\n5.1 → 6-channel surround (only for surround sources)\n\nDownmixing (e.g. 5.1 → Stereo) is supported. Upmixing is not offered.'**
  String get audioChannelsInfoContent;

  /// Audiokanal-Option: Quell-Layout beibehalten
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get audioChannelOriginal;

  /// Audiokanal-Option: Stereo (2.0). Knopf mit bis zu vier Segmenten, kurz halten
  ///
  /// In en, this message translates to:
  /// **'Stereo'**
  String get audioChannelStereo;

  /// Audiokanal-Option: Mono (1 Kanal). Knopf mit bis zu vier Segmenten, kurz halten
  ///
  /// In en, this message translates to:
  /// **'Mono'**
  String get audioChannelMono;

  /// Label für das Ziel-Bitrate-Dropdown
  ///
  /// In en, this message translates to:
  /// **'Target Bitrate'**
  String get targetBitrateLabel;

  /// Titel des Ziel-Bitrate-Info-Dialogs
  ///
  /// In en, this message translates to:
  /// **'Target Bitrate'**
  String get targetBitrateInfoTitle;

  /// Inhalt des Ziel-Bitrate-Info-Dialogs
  ///
  /// In en, this message translates to:
  /// **'500 kbps–2 Mbps → heavy compression, messaging apps\n4–8 Mbps → standard/good quality at 1080p\n12 Mbps → high quality at 1080p / low quality at 4K\n20 Mbps → 4K streaming quality\n\nCustom value: use the pencil icon (500–100000 kbps)\n\nUnlike CRF, quality may vary by scene. Use CRF for better results at the same file size.'**
  String get targetBitrateInfoContent;

  /// Bitraten-Zusatz für VP9 und AV1
  ///
  /// In en, this message translates to:
  /// **'VP9 and AV1 reach the same quality at roughly half of these bitrates.'**
  String get targetBitrateWideScaleHint;

  /// Settings-Eintrag, öffnet die Play-Store-Detailseite zum Bewerten
  ///
  /// In en, this message translates to:
  /// **'Rate the App'**
  String get rateAppTitle;

  /// Titel des Pro-Hinweis-Dialogs nach mehreren Konvertierungen
  ///
  /// In en, this message translates to:
  /// **'Use without ads'**
  String get proHintTitle;

  /// Text des Pro-Hinweis-Dialogs
  ///
  /// In en, this message translates to:
  /// **'With a one-time purchase, you can permanently remove ads from the app.'**
  String get proHintBody;

  /// Ablehnen-Button im Pro-Hinweis-Dialog
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get proHintLater;

  /// Fehlermeldung wenn restorePurchases scheitert (BillingClient nicht verbunden)
  ///
  /// In en, this message translates to:
  /// **'Could not restore purchases. The Play Store is currently unavailable — please try again.'**
  String get restoreError;

  /// Neutraler Hinweis nach restorePurchases, wenn nichts wiederherzustellen ist
  ///
  /// In en, this message translates to:
  /// **'No previous purchases found.'**
  String get restoreNoPurchases;

  /// SnackBar wenn eine HDR-Quelle den Codec fuer dieses Video auf H.265 umstellt
  ///
  /// In en, this message translates to:
  /// **'HDR video detected — using H.265 for this video so the colors are preserved.'**
  String get hdrCodecSwitched;

  /// Titel der Theme-Auswahl in den App-Einstellungen
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get themeTitle;

  /// Untertitel der Theme-Auswahl
  ///
  /// In en, this message translates to:
  /// **'Follow the system or choose a light or dark theme'**
  String get themeSubtitle;

  /// Theme-Option: dem Systemdesign folgen
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// Theme-Option: helles Design
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// Theme-Option: dunkles Design
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// Tooltip des Stift-Buttons neben der Ziel-Bitrate
  ///
  /// In en, this message translates to:
  /// **'Enter bitrate'**
  String get targetBitrateEditTooltip;

  /// Hinweis/Fehlertext im Bitraten-Dialog mit dem erlaubten Bereich
  ///
  /// In en, this message translates to:
  /// **'Allowed range: {range}'**
  String targetBitrateRangeHint(String range);

  /// Titel des Schalters fuer den Hardware-Encoder (hevc_mediacodec) unter H.265 im Expertenmodus
  ///
  /// In en, this message translates to:
  /// **'Hardware encoder (fast)'**
  String get hwEncoderTitle;

  /// Untertitel des Hardware-Encoder-Schalters: schneller, etwa doppelte Bitrate fuer gleiche Qualitaet, nur Bitraten-Modus
  ///
  /// In en, this message translates to:
  /// **'Much faster, but needs about twice the bitrate for the same quality. Bitrate mode only.'**
  String get hwEncoderSubtitle;

  /// Hinweis unter dem Hardware-Encoder-Schalter, wenn die Quelle HDR ist und deshalb mit libx265 konvertiert wird
  ///
  /// In en, this message translates to:
  /// **'HDR video — it will be converted with the software encoder so HDR is preserved.'**
  String get hwEncoderHdrHint;

  /// SnackBar, wenn der Hardware-Encoder scheitert und automatisch mit libx265 wiederholt wird
  ///
  /// In en, this message translates to:
  /// **'Hardware encoder failed — converting with the software encoder instead.'**
  String get hwEncoderFallback;

  /// Hinweis unter dem Hardware-Encoder-Schalter, wenn das gewaehlte Ausgabeformat (z. B. MKV) nicht mit hevc_mediacodec funktioniert und deshalb libx265 genutzt wird
  ///
  /// In en, this message translates to:
  /// **'{format} is not supported by the hardware encoder — this format will be converted with the software encoder.'**
  String hwEncoderContainerHint(String format);

  /// SnackBar, wenn der Nutzer bei eingeschaltetem Hardware-Encoder den CRF-Modus waehlt und der Schalter deshalb ausgeht
  ///
  /// In en, this message translates to:
  /// **'Hardware encoder turned off — it only supports bitrate mode.'**
  String get hwEncoderDisabledForCrf;

  /// Label des Auflösungs-Dropdowns im Expertenmodus (Stufen wie 1080p, 720p)
  ///
  /// In en, this message translates to:
  /// **'Preset'**
  String get resolutionPresetLabel;

  /// Eintrag im Auflösungs-Dropdown: Auflösung der Quelle beibehalten
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get resolutionOriginal;

  /// Anzeige im Auflösungs-Dropdown, wenn Breite/Höhe von Hand eingegeben wurden
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get resolutionCustom;

  /// Label des Seitenverhaeltnis-Dropdowns im Expertenmodus (Original, 16:9, 4:3, 1:1, 9:16)
  ///
  /// In en, this message translates to:
  /// **'Aspect ratio'**
  String get aspectRatioLabel;

  /// Eintrag im Seitenverhaeltnis-Dropdown: Verhaeltnis der Quelle beibehalten
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get aspectOriginal;

  /// Anzeige im Seitenverhaeltnis-Dropdown, wenn Breite/Hoehe ohne Kette frei eingegeben wurden
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get aspectCustom;

  /// Ueberschrift der Auswahl, wie ein Video an ein anderes Seitenverhaeltnis angepasst wird (Balken/Zuschneiden/Strecken)
  ///
  /// In en, this message translates to:
  /// **'Fit'**
  String get fitModeLabel;

  /// Anpassung: ganzes Bild mit schwarzen Balken (Letterbox/Pillarbox). Kurz, Segment-Button
  ///
  /// In en, this message translates to:
  /// **'Bars'**
  String get fitPad;

  /// Anpassung: Ausschnitt aus der Bildmitte. Kurz, Segment-Button
  ///
  /// In en, this message translates to:
  /// **'Crop'**
  String get fitCrop;

  /// Anpassung: Bild verzerren/strecken. Kurz, Segment-Button
  ///
  /// In en, this message translates to:
  /// **'Stretch'**
  String get fitStretch;

  /// Info-Dialog zur Anpassung bei anderem Seitenverhaeltnis
  ///
  /// In en, this message translates to:
  /// **'The target has a different aspect ratio than the video.\n\nBars → the whole picture stays visible, black bars fill the rest\nCrop → the center is cut out, the edges are lost\nStretch → the picture is distorted to fill the frame'**
  String get fitModeInfoContent;

  /// Button nach dem Speichern: Quellvideo in den Papierkorb legen (Android-Dialog bestaetigt)
  ///
  /// In en, this message translates to:
  /// **'Delete original'**
  String get deleteOriginal;

  /// SnackBar: Quellvideo liegt im Papierkorb und laesst sich dort wiederherstellen
  ///
  /// In en, this message translates to:
  /// **'Original moved to the trash — you can restore it from there.'**
  String get originalTrashed;

  /// SnackBar: Quellvideo konnte nicht in den Papierkorb gelegt werden
  ///
  /// In en, this message translates to:
  /// **'The original could not be deleted.'**
  String get originalTrashFailed;

  /// Expertenmodus: Überschrift der Option zum Hinzufügen von Untertiteln, direkt unter dem Output-Format
  ///
  /// In en, this message translates to:
  /// **'Add Subtitles'**
  String get burnInSubtitlesLabel;

  /// Expertenmodus: Info-Dialog zu Untertiteln, erklärt die Modi fest und zuschaltbar
  ///
  /// In en, this message translates to:
  /// **'Permanent: The subtitles are drawn into the video image. They are visible in every player and cannot be turned off later. On videos that stay in HDR, they can look very bright.\n\nSwitchable: The subtitles are added as a separate track that can be turned on or off in the player. Not every player shows them, and they are often lost when the video is shared. Not available for AVI and MPEG-TS.\n\nSupports SRT and ASS files. ASS styling and positions are fully kept when permanent and in MKV files. Other formats keep only part of the styling and no positions.'**
  String get burnInSubtitlesInfoContent;

  /// Expertenmodus: Segment – Untertitel fest ins Videobild gerendert, nicht abschaltbar. Muss kurz sein
  ///
  /// In en, this message translates to:
  /// **'Permanent'**
  String get subtitleModeBurnIn;

  /// Expertenmodus: Segment – Untertitel als eigene Spur, im Player zuschaltbar. Muss kurz sein
  ///
  /// In en, this message translates to:
  /// **'Switchable'**
  String get subtitleModeTrack;

  /// SnackBar: Für eine zuschaltbare Spur liegt kein Untertitel im gewählten Ausschnitt
  ///
  /// In en, this message translates to:
  /// **'There are no subtitles in the selected part of the video.'**
  String get subtitleTrackEmpty;

  /// SnackBar: Ein Video wurde über Teilen geschickt, während die App konvertiert oder lädt
  ///
  /// In en, this message translates to:
  /// **'Please finish the current conversion first, then share the video again.'**
  String get sharedVideoBusy;

  /// Expertenmodus: Button, der die Dateiauswahl für Untertitel öffnet
  ///
  /// In en, this message translates to:
  /// **'Select SRT or ASS file'**
  String get burnInSubtitlesSelect;

  /// Expertenmodus: Tooltip des Buttons, der die gewählte Untertiteldatei entfernt
  ///
  /// In en, this message translates to:
  /// **'Remove subtitle file'**
  String get burnInSubtitlesRemove;

  /// SnackBar: Gewählte Datei hat weder die Endung .srt noch .ass
  ///
  /// In en, this message translates to:
  /// **'Please select an .srt or .ass file.'**
  String get burnInSubtitlesUnsupported;

  /// SnackBar: Untertiteldatei ist unlesbar, zu groß oder enthält keine gültigen Untertitel
  ///
  /// In en, this message translates to:
  /// **'This subtitle file could not be read or contains no valid subtitles.'**
  String get burnInSubtitlesInvalid;

  /// SnackBar: Die zwischengespeicherte Untertiteldatei fehlt beim Start der Konvertierung
  ///
  /// In en, this message translates to:
  /// **'The subtitle file is no longer available. Please select it again.'**
  String get burnInSubtitlesMissing;

  /// Expertenmodus: Überschrift der Textgröße für SRT-Untertitel
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get subtitleTextSizeLabel;

  /// Textgröße der Untertitel: klein
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get subtitleTextSizeSmall;

  /// Textgröße der Untertitel: mittel
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get subtitleTextSizeMedium;

  /// Textgröße der Untertitel: groß
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get subtitleTextSizeLarge;

  /// Expertenmodus: Überschrift der Position von SRT-Untertiteln im Bild
  ///
  /// In en, this message translates to:
  /// **'Position'**
  String get subtitlePositionLabel;

  /// Position der Untertitel: unten im Bild
  ///
  /// In en, this message translates to:
  /// **'Bottom'**
  String get subtitlePositionBottom;

  /// Position der Untertitel: oben im Bild
  ///
  /// In en, this message translates to:
  /// **'Top'**
  String get subtitlePositionTop;

  /// Expertenmodus: Schalter für eine leicht durchsichtige graue Fläche hinter SRT-Untertiteln
  ///
  /// In en, this message translates to:
  /// **'Grey background'**
  String get subtitleBackgroundTitle;

  /// Batch: Kopfzeile der Videoliste, Anzahl der gewählten Videos und ihre Gesamtdauer (z. B. 1:02:03). count ist immer mindestens 2
  ///
  /// In en, this message translates to:
  /// **'{count} videos · {duration}'**
  String batchSummary(int count, String duration);

  /// Batch: Hinweis unter der Videoliste, dass Kürzen (trim) und Untertitel nur bei einem einzelnen Video gehen
  ///
  /// In en, this message translates to:
  /// **'Trimming and subtitles are only available for a single video.'**
  String get batchOnlySingleHint;

  /// Batch: SnackBar, einige der gewählten Videos ließen sich nicht lesen und fehlen in der Liste
  ///
  /// In en, this message translates to:
  /// **'Some videos could not be read and were left out ({count}).'**
  String batchUnreadable(int count);

  /// Batch: SnackBar, mehr Videos gewählt als erlaubt, nur die ersten wurden übernommen
  ///
  /// In en, this message translates to:
  /// **'Only the first {max} videos were added.'**
  String batchTruncated(int max);

  /// Batch: Tooltip des Knopfs, der ein Video aus der Liste entfernt
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get batchRemoveVideo;

  /// Batch: Dialogtitel vor der Ordnerauswahl für Audiodateien (Nur Audio)
  ///
  /// In en, this message translates to:
  /// **'Save audio files'**
  String get batchAudioFolderTitle;

  /// Batch: Dialogtext, alle Audiodateien des Batches landen in einem gewählten Ordner
  ///
  /// In en, this message translates to:
  /// **'Choose a folder for the audio files. All files from this batch will be saved there.'**
  String get batchAudioFolderContent;

  /// Batch: Knopf im Dialog, öffnet die Ordnerauswahl
  ///
  /// In en, this message translates to:
  /// **'Choose folder'**
  String get batchChooseFolder;

  /// Batch: Überschrift während der Konvertierung, laufendes Video von allen
  ///
  /// In en, this message translates to:
  /// **'Video {current} of {total}'**
  String batchProgressTitle(int current, int total);

  /// Batch: Knopf, bricht das laufende Video ab und macht mit dem nächsten weiter
  ///
  /// In en, this message translates to:
  /// **'Skip video'**
  String get batchSkipVideo;

  /// Batch: Text im Abbrechen-Dialog, fertige Videos bleiben gespeichert
  ///
  /// In en, this message translates to:
  /// **'Videos that are already finished stay saved.'**
  String get batchCancelContent;

  /// Batch: Status eines Videos, das noch nicht dran war
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get batchStatusWaiting;

  /// Batch: Status eines fertig konvertierten und gespeicherten Videos
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get batchStatusSaved;

  /// Batch: Status eines Videos, dessen Konvertierung oder Speichern scheiterte
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get batchStatusFailed;

  /// Batch: Status eines übersprungenen oder durch Abbruch nicht konvertierten Videos
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get batchStatusSkipped;

  /// Batch: Ergebnis am Ende, so viele von allen Videos gespeichert
  ///
  /// In en, this message translates to:
  /// **'{saved} of {total} saved'**
  String batchResult(int saved, int total);

  /// Batch: Knopf, legt die Originale der gespeicherten Videos in den Papierkorb
  ///
  /// In en, this message translates to:
  /// **'Delete originals'**
  String get batchDeleteOriginals;

  /// Batch: SnackBar, die Originale liegen im Papierkorb und lassen sich wiederherstellen
  ///
  /// In en, this message translates to:
  /// **'Originals moved to the trash — you can restore them from there.'**
  String get batchOriginalsTrashed;

  /// Batch: Status eines Videos, das bei „Nur Audio“ übersprungen wurde, weil es keine Tonspur hat. Kurz, steht in der Statusspalte der Liste
  ///
  /// In en, this message translates to:
  /// **'No audio'**
  String get batchStatusNoAudio;

  /// SnackBar beim Konvertieren mit „Nur Audio“: Das geladene Video hat keine Tonspur, es gibt nichts zu extrahieren
  ///
  /// In en, this message translates to:
  /// **'This video has no audio track.'**
  String get noAudioTrack;

  /// Batch: SnackBar beim Konvertieren mit „Nur Audio“, keines der gewählten Videos hat eine Tonspur
  ///
  /// In en, this message translates to:
  /// **'None of these videos has an audio track.'**
  String get batchNoAudioTracks;

  /// Willkommensdialog (einmalig nach Neuinstallation): Titel. App-Name fest im Satz, damit jede Sprache ihn richtig beugen kann
  ///
  /// In en, this message translates to:
  /// **'Welcome to Video Converter'**
  String get welcomeTitle;

  /// Willkommensdialog: Einleitung. Platzhalter sind die Beschriftungen der Knöpfe „Video auswählen“ (selectVideo) und „Konvertieren“ (convertButton), in Anführungszeichen der Sprache
  ///
  /// In en, this message translates to:
  /// **'Tap “{selectButton}”, choose a quality and then “{convertButton}”. Everything happens right on your phone, your videos are never uploaded.'**
  String welcomeIntro(String selectButton, String convertButton);

  /// Willkommensdialog: Zwischenüberschrift über den drei Funktionszeilen
  ///
  /// In en, this message translates to:
  /// **'Discover more'**
  String get welcomeDiscover;

  /// Willkommensdialog: Zeilentitel Batch-Konvertierung (mehrere Videos auf einmal)
  ///
  /// In en, this message translates to:
  /// **'Multiple videos at once'**
  String get welcomeBatchTitle;

  /// Willkommensdialog: in der Videoauswahl mehrere Videos markieren, sie werden nacheinander konvertiert
  ///
  /// In en, this message translates to:
  /// **'Select several videos in the picker. They are converted one after another with the same settings.'**
  String get welcomeBatchDescription;

  /// Willkommensdialog: Zeilentitel, Video aus der Galerie über das Teilen-Menü öffnen
  ///
  /// In en, this message translates to:
  /// **'Straight from your gallery'**
  String get welcomeShareTitle;

  /// Willkommensdialog: „Teilen“ ist der Systemknopf der Galerie, der App-Name der Eintrag im Teilen-Menü (Android-Ressource app_name, nicht appName)
  ///
  /// In en, this message translates to:
  /// **'In your gallery, tap “Share” on a video and choose “Video Converter”.'**
  String get welcomeShareDescription;

  /// Willkommensdialog: Zeilentitel Expert-Modus, Begriff wie in audioOnlyInfoContent
  ///
  /// In en, this message translates to:
  /// **'Expert mode'**
  String get welcomeExpertTitle;

  /// Willkommensdialog: was der Expert-Modus bietet
  ///
  /// In en, this message translates to:
  /// **'Choose the codec, format, resolution and bitrate yourself, and add subtitles.'**
  String get welcomeExpertDescription;

  /// Willkommensdialog: Schlusssatz
  ///
  /// In en, this message translates to:
  /// **'Have fun converting!'**
  String get welcomeOutro;

  /// Willkommensdialog: einziger Knopf, schließt den Dialog
  ///
  /// In en, this message translates to:
  /// **'Let\'s go'**
  String get welcomeStart;

  /// Expertenmodus: Beschriftung der Auswahl gespeicherter Konvertierungseinstellungen
  ///
  /// In en, this message translates to:
  /// **'Preset'**
  String get presetLabel;

  /// Eintrag der Auswahl: Ausgangswerte der App
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get presetDefault;

  /// Beschriftung der Auswahl (statt presetLabel), wenn die Einstellungen von der gewählten Voreinstellung abweichen
  ///
  /// In en, this message translates to:
  /// **'Preset (modified)'**
  String get presetModified;

  /// Tooltip des Plus-Knopfs und Titel des Dialogs für eine neue Voreinstellung
  ///
  /// In en, this message translates to:
  /// **'New preset'**
  String get presetNew;

  /// Tooltip des Speichern-Knopfs: Änderungen in die gewählte Voreinstellung übernehmen
  ///
  /// In en, this message translates to:
  /// **'Save preset'**
  String get presetSave;

  /// Beschriftung des Namensfelds
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get presetName;

  /// Hilfetext unter dem Namensfeld beim Speichern
  ///
  /// In en, this message translates to:
  /// **'The subtitle file and the trim range are not saved.'**
  String get presetSaveHint;

  /// Fehlertext beim Umbenennen auf einen vergebenen Namen
  ///
  /// In en, this message translates to:
  /// **'This name is already in use.'**
  String get presetNameTaken;

  /// Rückfrage beim Speichern unter einem vergebenen Namen
  ///
  /// In en, this message translates to:
  /// **'“{name}” already exists. Overwrite it?'**
  String presetOverwriteContent(String name);

  /// Knopf der Rückfrage zum Überschreiben
  ///
  /// In en, this message translates to:
  /// **'Overwrite'**
  String get presetOverwrite;

  /// Menüeintrag und Dialogtitel
  ///
  /// In en, this message translates to:
  /// **'Rename preset'**
  String get presetRename;

  /// Menüeintrag
  ///
  /// In en, this message translates to:
  /// **'Delete preset'**
  String get presetDelete;

  /// Rückfrage vor dem Löschen
  ///
  /// In en, this message translates to:
  /// **'Delete the preset “{name}”?'**
  String presetDeleteContent(String name);

  /// SnackBar nach dem Speichern
  ///
  /// In en, this message translates to:
  /// **'Preset “{name}” saved.'**
  String presetSaved(String name);

  /// Info-Dialog zu Untertiteln im Normal-Modus
  ///
  /// In en, this message translates to:
  /// **'The subtitles are drawn permanently into the picture. They are visible in every player and cannot be turned off later.\n\nSupports SRT and ASS files. Text size, position and switchable subtitles are available in Expert mode.'**
  String get normalSubtitlesInfoContent;

  /// Chip in der Codec-Auswahl: Spur ohne Neukodierung übernehmen. Kurz halten.
  ///
  /// In en, this message translates to:
  /// **'Original (copy)'**
  String get streamCopyLabel;

  /// Absatz im Info-Dialog zu Video- und Audio-Codec; nennt den Chip aus streamCopyLabel
  ///
  /// In en, this message translates to:
  /// **'Original (copy) keeps the track as it is, without re-encoding. This is very fast and loses no quality, but the file does not get smaller either. Formats that cannot hold the codec are disabled.'**
  String get streamCopyInfoContent;

  /// Letzter Satz zu streamCopyInfoContent im Info-Dialog zum Video-Codec; nicht wie der Schalter „Nur Audio“ formulieren, der das Bild weglässt
  ///
  /// In en, this message translates to:
  /// **'Useful if you only want to convert the sound and leave the picture unchanged.'**
  String get streamCopyVideoUse;

  /// Letzter Satz zu streamCopyInfoContent im Info-Dialog zum Audio-Codec
  ///
  /// In en, this message translates to:
  /// **'Recommended if you only want to convert the video and leave the sound unchanged.'**
  String get streamCopyAudioUse;

  /// Hinweis über den gesperrten Videoeinstellungen beim Kopieren
  ///
  /// In en, this message translates to:
  /// **'The video is copied unchanged. Quality, resolution and frame rate stay as in the original.'**
  String get streamCopyVideoHint;

  /// Unter dem Trim-Regler: tatsächlicher Start beim Kopieren
  ///
  /// In en, this message translates to:
  /// **'A copied video can only start at a keyframe. It will start at {time}.'**
  String streamCopyStartHint(String time);

  /// Untertitel gewählt, aber das Format kann beim Kopieren keine aufnehmen
  ///
  /// In en, this message translates to:
  /// **'{format} cannot hold subtitles when the video is copied. Choose another format or remove the subtitles.'**
  String streamCopySubtitlesHint(String format);

  /// Anzahl der Videos im Batch, die neu kodiert werden. Zahl am Ende, damit keine Pluralform nötig ist.
  ///
  /// In en, this message translates to:
  /// **'Videos that cannot be copied and will be re-encoded: {count}'**
  String streamCopyBatchHint(int count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'af',
    'ar',
    'az',
    'bg',
    'bn',
    'bs',
    'cs',
    'da',
    'de',
    'el',
    'en',
    'es',
    'et',
    'fa',
    'fi',
    'fil',
    'fr',
    'he',
    'hi',
    'hr',
    'hu',
    'hy',
    'id',
    'is',
    'it',
    'ja',
    'kk',
    'ko',
    'lt',
    'lv',
    'mk',
    'mr',
    'ms',
    'nb',
    'ne',
    'nl',
    'pl',
    'pt',
    'ro',
    'ru',
    'sk',
    'sl',
    'sq',
    'sr',
    'sv',
    'sw',
    'th',
    'tr',
    'uk',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'es':
      {
        switch (locale.countryCode) {
          case '419':
            return AppLocalizationsEs419();
        }
        break;
      }
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'TW':
            return AppLocalizationsZhTw();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'af':
      return AppLocalizationsAf();
    case 'ar':
      return AppLocalizationsAr();
    case 'az':
      return AppLocalizationsAz();
    case 'bg':
      return AppLocalizationsBg();
    case 'bn':
      return AppLocalizationsBn();
    case 'bs':
      return AppLocalizationsBs();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'et':
      return AppLocalizationsEt();
    case 'fa':
      return AppLocalizationsFa();
    case 'fi':
      return AppLocalizationsFi();
    case 'fil':
      return AppLocalizationsFil();
    case 'fr':
      return AppLocalizationsFr();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'hr':
      return AppLocalizationsHr();
    case 'hu':
      return AppLocalizationsHu();
    case 'hy':
      return AppLocalizationsHy();
    case 'id':
      return AppLocalizationsId();
    case 'is':
      return AppLocalizationsIs();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'kk':
      return AppLocalizationsKk();
    case 'ko':
      return AppLocalizationsKo();
    case 'lt':
      return AppLocalizationsLt();
    case 'lv':
      return AppLocalizationsLv();
    case 'mk':
      return AppLocalizationsMk();
    case 'mr':
      return AppLocalizationsMr();
    case 'ms':
      return AppLocalizationsMs();
    case 'nb':
      return AppLocalizationsNb();
    case 'ne':
      return AppLocalizationsNe();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sk':
      return AppLocalizationsSk();
    case 'sl':
      return AppLocalizationsSl();
    case 'sq':
      return AppLocalizationsSq();
    case 'sr':
      return AppLocalizationsSr();
    case 'sv':
      return AppLocalizationsSv();
    case 'sw':
      return AppLocalizationsSw();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
