// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:video_player/video_player.dart';

import '../l10n/app_localizations.dart';
import '../models/batch_video.dart';
import '../models/burn_in_subtitle.dart';
import '../models/expert_preset.dart';
import '../models/expert_settings.dart';
import '../models/quality_option.dart';
import '../models/video_metadata.dart';
import '../screens/batch_conversion_screen.dart';
import '../screens/conversion_screen.dart';
import '../screens/settings_screen.dart';
import '../services/ad_config.dart';
import '../services/batch_conversion_controller.dart';
import '../services/batch_planner.dart';
import '../services/conversion_job_builder.dart';
import '../services/expert_preset_store.dart';
import '../services/expert_settings_adapter.dart';
import '../services/ffmpeg_codec_options.dart';
import '../services/gallery_service.dart';
import '../services/hardware_encoder_service.dart';
import '../services/keyframe_finder.dart';
import '../services/media_format_compatibility.dart';
import '../services/native_ad_preloader.dart';
import '../services/output_file_name.dart';
import '../services/output_size_estimator.dart';
import '../services/preferences_service.dart';
import '../services/pro_prompt_service.dart';
import '../services/review_service.dart';
import '../services/storage_service.dart';
import '../services/stream_copy.dart';
import '../services/subtitle_service.dart';
import '../services/video_loader.dart';
import '../services/video_scale_service.dart';
import '../services/video_source.dart';
import '../services/welcome_service.dart';
import '../widgets/app_header.dart';
import '../widgets/audio_track_selector.dart';
import '../widgets/batch_video_list.dart';
import '../widgets/convert_section.dart';
import '../widgets/expert_controls.dart';
import '../widgets/expert_preset_bar.dart';
import '../widgets/load_error_dialog.dart';
import '../widgets/normal_subtitle_row.dart';
import '../widgets/quality_selector.dart';
import '../widgets/trim_slider.dart';
import '../widgets/video_preview.dart';
import '../widgets/welcome_dialog.dart';

class VideoConverterApp extends StatefulWidget {
  const VideoConverterApp({super.key});

  @override
  State<VideoConverterApp> createState() => _VideoConverterAppState();
}

class _VideoConverterAppState extends State<VideoConverterApp> {
  // State
  // Dateipfad oder content://-URI (siehe VideoSource). FFmpeg bekommt sie
  // nie direkt, sondern über VideoSource.ffmpegPath.
  String? _videoSource;
  // Name des Originals für die Ausgabedatei; die URI verrät ihn nicht.
  String? _videoDisplayName;
  // Verweis auf das Original für „Original löschen“ nach dem Speichern.
  String? _originalTrashUri;
  VideoMetadata? _metadata;

  /// Gewählte Tonspur wie in [VideoMetadata.withAudioTrack], null = Standard.
  /// Gilt bis zum nächsten Video. Die Metadaten tragen die Wahl schon in sich,
  /// siehe [_applyAudioTrack].
  int? _audioTrack;
  double _trimStart = 0.0;
  double _trimEnd = 1.0;
  int _selectedQualityIndex = 0;
  bool _isMuted = false;
  double _estimatedSizeMb = 0.0;

  bool _isAudioOnly = false;
  bool _isLoading = false;
  // Kopierfortschritt beim Laden; null, solange er unbekannt ist (Auswahl
  // offen, Größe unbekannt oder Analyse nach dem Kopieren).
  double? _loadProgress;
  bool _isConverting = false;

  /// Der Konvertierungs-Screen ist offen. [_isConverting] gilt nur für die
  /// Vorbereitung davor.
  bool _conversionRunning = false;
  bool _checkingSharedVideo = false;
  late final Future<void> _cacheCleaned;
  bool _isExpertMode = false;
  int _selectedNavIndex = 0;
  bool _cpuWarningDismissed = false;
  String _videoCodec = PreferencesService.videoCodecH264;
  bool _hardwareHevcAvailable = false;
  ExpertSettings _expertSettings = const ExpertSettings();
  final _presetStore = ExpertPresetStore();

  /// Der Eintrag „Standard“: Ausgangswerte mit dem Codec, der beim Start in
  /// den Einstellungen stand.
  ExpertSettings _defaultExpertSettings = const ExpertSettings();
  bool _isPickingSubtitle = false;
  VideoPlayerController? _playerController;
  Timer? _seekDebounce;
  Timer? _keyframeDebounce;

  /// Letzte Keyframe-Suche für „Original (kopieren)“, samt den Werten, für die
  /// sie gilt. `keyframeSec` ist null, wenn sich keiner finden ließ.
  ({String source, double startSec, double? keyframeSec})? _keyframe;

  /// Batch: mindestens zwei Videos. Dann sind [_videoSource] und [_metadata]
  /// leer, und die Einstellungen arbeiten mit [_batchMetadata].
  List<BatchVideo> _batchVideos = const [];

  /// Stellvertreter für die Einstellungs-Widgets (BatchPlanner). Einmal pro
  /// Auswahl gebaut, nicht pro build: Ein neues Metadaten-Objekt gilt in
  /// ExpertControls als neues Video.
  VideoMetadata? _batchMetadata;

  bool get _isBatch => _batchVideos.length > 1;

  /// Metadaten, nach denen sich die Einstellungs-Oberfläche richtet.
  VideoMetadata? get _settingsMetadata => _isBatch ? _batchMetadata : _metadata;

  /// Quellen, deren Leseberechtigung bleiben muss.
  List<String> get _loadedSources =>
      _isBatch ? [for (final v in _batchVideos) v.source] : [?_videoSource];

  @override
  void initState() {
    super.initState();
    _loadPreferences();
    _cacheCleaned = _cleanAppCache();
    // Erst der Willkommensdialog (nur nach Neuinstallation), dann als Fallback
    // die Prompts, falls sie nach einer Konvertierung nicht gezeigt wurden
    // (App vorher geschlossen). Nacheinander, damit nie zwei Dialoge
    // übereinanderliegen.
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      await _maybeShowWelcome();
      if (mounted) _maybeShowEngagementPrompts();
    });
    if (Platform.isAndroid) {
      GalleryService.listenForSharedVideos(_openSharedVideo);
      WidgetsBinding.instance.addPostFrameCallback((_) => _openSharedVideo());
    }
  }

  /// Lädt ein über „Teilen“ geschicktes Video, wenn eines wartet.
  ///
  /// Während die App beschäftigt ist, wird es abgelehnt: Mitten in einer
  /// Konvertierung ein neues Video zu laden, würde deren Quelle austauschen.
  Future<void> _openSharedVideo() async {
    // Beim Start können Hinweis und eigene Nachfrage zusammentreffen.
    if (_checkingSharedVideo) return;
    _checkingSharedVideo = true;
    try {
      if (!await GalleryService.hasSharedVideo()) return;
      // Die Bereinigung löscht alle UUID-Ordner im Cache und damit sonst auch
      // die gerade entstehende Kopie des geteilten Videos.
      await _cacheCleaned;
      if (!mounted) return;
      if (_isLoading || _isConverting || _conversionRunning) {
        await GalleryService.discardSharedVideo();
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.sharedVideoBusy),
          ),
        );
        return;
      }
      Navigator.of(context).popUntil((route) => route.isFirst);
      setState(() {
        _isLoading = true;
        _loadProgress = null;
      });
    } finally {
      _checkingSharedVideo = false;
    }

    final PickedVideo? picked;
    try {
      picked = await GalleryService.takeSharedVideo(
        onCopyProgress: (fraction) {
          if (mounted) setState(() => _loadProgress = fraction);
        },
      );
    } catch (e) {
      _stopLoadingWithError(VideoLoadException.fromPlatform(e), shared: true);
      return;
    }
    if (!mounted) return;
    setState(() => _loadProgress = null);
    if (picked == null) {
      setState(() => _isLoading = false);
      return;
    }
    await _loadAndReleaseOtherVideos(
      picked.source,
      picked.displayName,
      picked.trashUri,
    );
  }

  /// [shared]: Beim Teilen fehlt meist nur die Leseberechtigung der anderen
  /// App. Dann hilft die eigene Auswahl, Kopieren in den internen Speicher
  /// dagegen nicht.
  void _stopLoadingWithError(VideoLoadException error, {bool shared = false}) {
    if (!mounted) return;
    setState(() {
      _isLoading = false;
      _loadProgress = null;
    });
    final l = AppLocalizations.of(context)!;
    final message = switch (error.problem) {
      VideoLoadProblem.unreadable when shared => l.sharedVideoReadError(
        l.selectVideo,
      ),
      VideoLoadProblem.unreadable => l.fileLoadError,
      VideoLoadProblem.invalid => l.invalidVideoFile,
      VideoLoadProblem.noSpace => l.storageWarningTitle,
    };
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        // Mit Aktion bliebe die Leiste sonst stehen, bis man sie antippt.
        persist: false,
        duration: const Duration(seconds: 8),
        action: SnackBarAction(
          label: l.errorDetails,
          textColor: Colors.white,
          onPressed: () {
            if (mounted) {
              showLoadErrorDialog(
                context,
                message: message,
                detail: error.detail,
              );
            }
          },
        ),
      ),
    );
  }

  /// Wirft [VideoLoadException].
  Future<(String, VideoMetadata)> _probeVideo(String source) async {
    try {
      return await const VideoLoader().load(
        source,
        cacheReady: _cacheCleaned,
        onCopyProgress: (fraction) {
          if (mounted) setState(() => _loadProgress = fraction);
        },
      );
    } finally {
      if (mounted && _loadProgress != null) {
        setState(() => _loadProgress = null);
      }
    }
  }

  /// Zeigt den Willkommensdialog, wenn er nach einer Neuinstallation noch
  /// aussteht.
  ///
  /// Kam der Start über „Teilen“, will der Nutzer gleich konvertieren: Der
  /// Dialog bleibt dann vorgemerkt und kommt beim nächsten normalen Start.
  /// Die Prüfung auf [_isLoading] fängt den Fall ab, dass [_openSharedVideo]
  /// das Video schon abgeholt hat, bevor hier die Antwort kam.
  Future<void> _maybeShowWelcome() async {
    if (!await WelcomeService.isPending()) return;
    if (Platform.isAndroid && await GalleryService.hasSharedVideo()) return;
    if (!mounted || _isLoading || _videoSource != null || _isBatch) return;
    if (!(ModalRoute.of(context)?.isCurrent ?? false)) return;
    await showWelcomeDialog(context);
    await WelcomeService.markShown();
  }

  /// Zeigt – falls fällig – nacheinander den Review-Dialog (ab 10 Konvertierungen)
  /// und den Pro-Hinweis (ab 20). Wird bei Rückkehr aus der Konvertierung und als
  /// Start-Fallback aufgerufen; jeder Prompt erscheint dank „shown"-Flag nur einmal.
  Future<void> _maybeShowEngagementPrompts() async {
    await ReviewService.maybeShowReview();
    if (!mounted) return;
    await ProPromptService.maybeShowProHint(context);
  }

  /// Bereinigt beim App-Start den Cache:
  /// - conversions/-Ordner (unsere Output-Dateien)
  /// - UUID-Ordner im Cache-Root (Kopien der Videoauswahl)
  Future<void> _cleanAppCache() async {
    try {
      // Unseren conversions/-Ordner bereinigen
      await ConversionScreen.cleanCacheDir();

      // Leseberechtigungen direkt gelesener Videos aus früheren Starts
      if (Platform.isAndroid) await GalleryService.releaseVideoAccess();

      // Die Videoauswahl (OriginalVideoPicker.kt bzw. image_picker auf iOS)
      // hinterlässt UUID-Ordner direkt im Cache-Root
      final cacheRoot = await getTemporaryDirectory();
      final entries = cacheRoot.listSync();
      for (final entry in entries) {
        if (entry is Directory &&
            entry.path != '${cacheRoot.path}/conversions') {
          try {
            await entry.delete(recursive: true);
          } catch (_) {}
        }
      }
    } catch (_) {}
  }

  Future<void> _loadPreferences() async {
    final expert = await PreferencesService.getExpertMode();
    final dismissed = await PreferencesService.getCpuWarningDismissed();
    final quality = await PreferencesService.getLastQualityIndex();
    final videoCodec = await PreferencesService.getVideoCodec();
    final hardwareHevc = await HardwareEncoderService.hasHardwareHevcEncoder();
    await _presetStore.load();
    if (mounted) {
      setState(() {
        _hardwareHevcAvailable = hardwareHevc;
        _isExpertMode = expert;
        _selectedNavIndex = expert ? 1 : 0;
        _cpuWarningDismissed = dismissed;
        _selectedQualityIndex = quality;
        _videoCodec = videoCodec;
        _defaultExpertSettings = ExpertSettings(videoCodec: videoCodec);
        _expertSettings = _applyToCurrentVideo(_presetTemplate);
      });
    }
  }

  // -------------------------------------------------------------------------
  // Voreinstellungen des Expertenmodus
  // -------------------------------------------------------------------------

  ExpertSettings get _presetTemplate =>
      _presetStore.active?.settings ?? _defaultExpertSettings;

  bool get _presetModified => ExpertSettingsAdapter.isModified(
    _expertSettings,
    template: _presetTemplate,
    metadata: _settingsMetadata,
    hardwareEncoderAvailable: _hardwareHevcAvailable,
  );

  ExpertSettings _applyToCurrentVideo(ExpertSettings template) =>
      ExpertSettingsAdapter.apply(
        template,
        current: _expertSettings,
        metadata: _settingsMetadata,
        hardwareEncoderAvailable: _hardwareHevcAvailable,
      );

  /// Experteneinstellungen für ein neu geladenes Video. Vor dem Wechsel der
  /// Metadaten aufrufen: Ob die Voreinstellung verändert wurde, entscheidet
  /// sich am bisherigen Video. Eigene Änderungen daran bleiben erhalten.
  ExpertSettings _expertSettingsForNewVideo(VideoMetadata meta) {
    final preset = _presetStore.active;
    if (preset == null) {
      return ExpertSettingsAdapter.forNewVideo(_expertSettings, meta);
    }
    return ExpertSettingsAdapter.apply(
      _presetModified ? _expertSettings : preset.settings,
      current: _expertSettings,
      metadata: meta,
      hardwareEncoderAvailable: _hardwareHevcAvailable,
    );
  }

  Future<void> _selectPreset(ExpertPreset? preset) async {
    await _presetStore.select(preset);
    if (!mounted) return;
    setState(() => _expertSettings = _applyToCurrentVideo(_presetTemplate));
    _applyAudioTrack();
    _updateEstimatedSize();
  }

  Future<void> _addPreset() async {
    final name = await showNewPresetDialog(
      context,
      store: _presetStore,
      initialName: _presetStore.suggestName(_expertSettings),
    );
    if (name != null) await _savePresetAs(name);
  }

  Future<void> _savePresetAs(String name) async {
    await _presetStore.save(name, _expertSettings);
    if (!mounted) return;
    setState(() {});
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.presetSaved(name)),
        ),
      );
  }

  Future<void> _renamePreset(ExpertPreset preset) async {
    final name = await showRenamePresetDialog(
      context,
      store: _presetStore,
      preset: preset,
    );
    if (name == null) return;
    await _presetStore.rename(preset, name);
    if (mounted) setState(() {});
  }

  /// Die Einstellungen bleiben stehen, nur der gespeicherte Eintrag geht.
  Future<void> _deletePreset(ExpertPreset preset) async {
    if (!await confirmDeletePreset(context, preset)) return;
    await _presetStore.delete(preset);
    if (mounted) setState(() {});
  }

  Future<void> _refreshCodecPreferences() async {
    final videoCodec = await PreferencesService.getVideoCodec();
    if (!mounted || _videoCodec == videoCodec) return;
    setState(() => _videoCodec = videoCodec);
    _updateEstimatedSize();
  }

  Future<void> _requestNotificationPermission() async {
    if (!Platform.isAndroid) return;
    final status = await Permission.notification.status;
    if (status.isGranted) return;
    if (!mounted) return;
    final l = AppLocalizations.of(context)!;

    if (status.isPermanentlyDenied) return;

    // Rationale-Dialog nur einmal zeigen
    final alreadyShown =
        await PreferencesService.getNotificationRationaleDismissed();
    if (alreadyShown) {
      await Permission.notification.request();
      return;
    }

    if (!mounted) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.notificationPermissionTitle),
        content: Text(l.notificationPermissionContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.notificationPermissionNotNow),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.notificationPermissionAllow),
          ),
        ],
      ),
    );
    await PreferencesService.setNotificationRationaleDismissed();
    if (confirmed == true) await Permission.notification.request();
  }

  @override
  void dispose() {
    _keyframeDebounce?.cancel();
    if (Platform.isAndroid) GalleryService.listenForSharedVideos(null);
    _seekDebounce?.cancel();
    _playerController?.dispose();
    super.dispose();
  }

  // -------------------------------------------------------------------------
  // Video auswählen
  // -------------------------------------------------------------------------

  Future<void> _pickVideo() async {
    setState(() {
      _isLoading = true;
      _loadProgress = null;
    });

    final PickedVideos? picked;
    try {
      if (Platform.isAndroid) {
        picked = await GalleryService.pickVideos(
          onCopyProgress: (fraction) {
            if (mounted) setState(() => _loadProgress = fraction);
          },
        );
        if (mounted) setState(() => _loadProgress = null);
      } else {
        final path = (await ImagePicker().pickVideo(
          source: ImageSource.gallery,
        ))?.path;
        picked = path == null
            ? null
            : PickedVideos(videos: [PickedVideo(source: path)]);
      }
    } catch (e) {
      // Die Auswahl kann scheitern, wenn sich die gewählte Datei nicht lesen
      // lässt (Cloud-Anbieter offline, exotische Dokument-Anbieter).
      _stopLoadingWithError(VideoLoadException.fromPlatform(e));
      return;
    }
    if (picked == null) {
      setState(() => _isLoading = false);
      return;
    }
    if (mounted && picked.truncated) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(
              context,
            )!.batchTruncated(picked.videos.length + picked.failedCount),
          ),
        ),
      );
    }

    if (picked.videos.length == 1) {
      final video = picked.videos.single;
      await _loadAndReleaseOtherVideos(
        video.source,
        video.displayName,
        video.trashUri,
      );
      _showUnreadableHint(picked.failedCount);
      return;
    }
    try {
      await _loadBatch(picked.videos, unreadable: picked.failedCount);
    } finally {
      if (Platform.isAndroid) {
        unawaited(GalleryService.releaseVideoAccess(keep: _loadedSources));
      }
    }
  }

  /// „Nur Audio“ ohne Tonspur: FFmpeg schiede mit „Output file does not
  /// contain any stream“, deshalb gar nicht erst starten.
  void _showNoAudioHint(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.orange),
    );
  }

  void _showUnreadableHint(int count) {
    if (count <= 0 || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppLocalizations.of(context)!.batchUnreadable(count)),
        backgroundColor: Colors.orange,
      ),
    );
  }

  /// Liest alle Videos einer Mehrfachauswahl per FFprobe. Nicht lesbare
  /// fallen heraus; bleibt nur eines übrig, läuft es als Einzelvideo mit
  /// Vorschau und Trimmen.
  Future<void> _loadBatch(
    List<PickedVideo> picked, {
    required int unreadable,
  }) async {
    final loaded = <BatchVideo>[];
    var failed = unreadable;
    VideoLoadException? firstError;
    for (final video in picked) {
      final String source;
      final VideoMetadata meta;
      try {
        (source, meta) = await _probeVideo(video.source);
      } on VideoLoadException catch (e) {
        firstError ??= e;
        failed++;
        continue;
      }
      loaded.add(
        BatchVideo(
          source: source,
          displayName: video.displayName,
          trashUri: video.trashUri,
          metadata: meta,
        ),
      );
    }
    if (!mounted) return;
    if (loaded.isEmpty) {
      // picked ist nie leer (GalleryService.pickVideos), also gab es einen.
      _stopLoadingWithError(firstError!);
      return;
    }
    if (loaded.length == 1) {
      final video = loaded.single;
      await _loadPickedVideo(video.source, video.displayName, video.trashUri);
      _showUnreadableHint(failed);
      return;
    }

    _showBatch(loaded);
    _showUnreadableHint(failed);
    await _maybeShowCpuWarning(BatchPlanner.totalDurationMs(loaded));
    final representative = _batchMetadata;
    if (representative != null) await _maybeShowHdrCodecHint(representative);
  }

  /// Wechselt in die Batch-Ansicht. Ein geladenes Einzelvideo samt Vorschau
  /// und Untertitel fällt weg: Beides gehört zu genau einem Video.
  void _showBatch(List<BatchVideo> videos) {
    final oldController = _playerController;
    final representative = BatchPlanner.representativeMetadata(videos);
    final quality = _adjustedQualityIndex(representative);
    final expertSettings = _expertSettingsForNewVideo(representative);
    setState(() {
      _expertSettings = expertSettings;
      _isLoading = false;
      _videoSource = null;
      _videoDisplayName = null;
      _originalTrashUri = null;
      _metadata = null;
      _playerController = null;
      _batchVideos = videos;
      _batchMetadata = representative;
      _audioTrack = null;
      _trimStart = 0.0;
      _trimEnd = 1.0;
      _isMuted = false;
      _selectedQualityIndex = quality;
    });
    oldController?.dispose();
    _removeSubtitle();
    _updateEstimatedSize();
  }

  void _clearBatch() {
    _batchVideos = const [];
    _batchMetadata = null;
  }

  /// Nimmt ein Video aus der Liste. Bleibt nur eines, wird es wie ein
  /// einzeln gewähltes geladen (Vorschau, Trimmen, Untertitel).
  Future<void> _removeBatchVideo(int index) async {
    final remaining = [..._batchVideos]..removeAt(index);
    await _replaceBatch(remaining);
  }

  Future<void> _replaceBatch(List<BatchVideo> remaining) async {
    if (remaining.length >= 2) {
      final representative = BatchPlanner.representativeMetadata(remaining);
      final expertSettings = _expertSettingsForNewVideo(representative);
      setState(() {
        _expertSettings = expertSettings;
        _batchVideos = remaining;
        _batchMetadata = representative;
        _selectedQualityIndex = _adjustedQualityIndex(representative);
      });
      _updateEstimatedSize();
    } else if (remaining.length == 1) {
      final video = remaining.single;
      setState(() {
        _isLoading = true;
        _loadProgress = null;
      });
      await _loadAndReleaseOtherVideos(
        video.source,
        video.displayName,
        video.trashUri,
      );
      return;
    } else {
      setState(_clearBatch);
    }
    if (Platform.isAndroid) {
      unawaited(GalleryService.releaseVideoAccess(keep: _loadedSources));
    }
  }

  /// Nach „Originale löschen“ im Batch: Direkt gelesene Videos gibt es nicht
  /// mehr, Kopien im Cache bleiben konvertierbar, nur ohne Löschen-Verweis.
  void _onBatchOriginalsTrashed(List<String> trashUris) {
    if (!mounted || !_isBatch) return;
    final trashed = trashUris.toSet();
    final remaining = <BatchVideo>[
      for (final v in _batchVideos)
        if (!trashed.contains(v.trashUri))
          v
        else if (!VideoSource.isContentUri(v.source))
          BatchVideo(
            source: v.source,
            displayName: v.displayName,
            metadata: v.metadata,
          ),
    ];
    unawaited(_replaceBatch(remaining));
  }

  /// Gewählte Qualitätsstufe, gekappt auf das, was die Quelle hergibt.
  int _adjustedQualityIndex(VideoMetadata meta) {
    final videoShortSide = VideoScaleService.sourceShortSide(
      meta.width,
      meta.height,
    );
    final selectableShortSide = max(
      videoShortSide,
      qualityOptions.last.shortSide,
    );
    int adjustedQualityIndex = _selectedQualityIndex;
    if (qualityOptions[_selectedQualityIndex].shortSide > selectableShortSide) {
      final firstValid = qualityOptions.indexWhere(
        (q) => q.shortSide <= selectableShortSide,
      );
      if (firstValid != -1) adjustedQualityIndex = firstValid;
    }
    if (adjustedQualityIndex != _selectedQualityIndex) {
      PreferencesService.setLastQualityIndex(adjustedQualityIndex);
    }
    return adjustedQualityIndex;
  }

  Future<void> _loadAndReleaseOtherVideos(
    String source,
    String? displayName,
    String? trashUri,
  ) async {
    try {
      await _loadPickedVideo(source, displayName, trashUri);
    } finally {
      // Hält nur die Berechtigung des Videos, das jetzt geladen ist — beim
      // abgelehnten neuen Video also weiter die des alten.
      if (Platform.isAndroid) {
        unawaited(GalleryService.releaseVideoAccess(keep: _loadedSources));
      }
    }
  }

  Future<void> _loadPickedVideo(
    String pickedSource,
    String? displayName,
    String? trashUri,
  ) async {
    final String source;
    final VideoMetadata meta;
    try {
      (source, meta) = await _probeVideo(pickedSource);
    } on VideoLoadException catch (e) {
      _stopLoadingWithError(e);
      return;
    }

    final oldController = _playerController;
    setState(() => _playerController = null);
    await oldController?.dispose();

    // platformView (SurfaceView) statt des Default-textureView: Screen
    // Recordings laufen mit 60 fps, und der Texture-Pfad schickt jeden Frame
    // durch Flutters Raster-Pipeline. Das schafft der Compositor bei 1080p60
    // nicht — ExoPlayer verwirft dann Frames, während die Audiouhr weiterläuft
    // (Bild wie 10 fps, Ton über eine Sekunde voraus). Die SurfaceView gibt
    // die Frames direkt an die Display-Pipeline, wie es andere Player tun.
    // Nur Android: auf iOS ist der Texture-Pfad unauffällig.
    final viewType = Platform.isAndroid
        ? VideoViewType.platformView
        : VideoViewType.textureView;

    final VideoPlayerController controller;
    if (VideoSource.isContentUri(source)) {
      controller = VideoPlayerController.contentUri(
        Uri.parse(source),
        viewType: viewType,
      );
    } else {
      controller = VideoPlayerController.file(File(source), viewType: viewType);
    }

    bool previewFailed = false;
    try {
      await controller.initialize();
      controller.setLooping(true);
    } catch (_) {
      previewFailed = true;
    }
    // Der platformView-Pfad meldet 0×0, wenn ExoPlayer READY erreicht, ohne je
    // ein Video-Format zu liefern — etwa weil für den Codec kein Decoder da ist
    // (siehe third_party/video_player_android/PATCHES.md). Die Vorschau würde
    // dann nur Ton über schwarzem Bild abspielen, gelayoutet mit 1:1.
    if (!previewFailed && controller.value.size.isEmpty) {
      previewFailed = true;
    }
    if (previewFailed) {
      await controller.dispose();
    }

    if (!mounted) return;

    // Untertitel gehören zu genau einem Video: sie dürfen nicht unbemerkt im
    // nächsten landen. Wer sie vor dem ersten Video wählt, behält sie.
    final replacesVideo = _videoSource != null;

    final adjustedQualityIndex = _adjustedQualityIndex(meta);
    final expertSettings = _expertSettingsForNewVideo(meta);

    setState(() {
      _clearBatch();
      _expertSettings = expertSettings;
      _isLoading = false;
      _videoSource = source;
      _videoDisplayName = displayName;
      _originalTrashUri = trashUri;
      _metadata = meta;
      _audioTrack = null;
      _trimStart = 0.0;
      _trimEnd = 1.0;
      _isMuted = false;
      _selectedQualityIndex = adjustedQualityIndex;
      _playerController = previewFailed ? null : controller;
    });
    if (replacesVideo) _removeSubtitle();

    _updateEstimatedSize();
    await _maybeShowCpuWarning(_metadata!.durationMs);

    if (previewFailed && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.previewNotAvailable),
          backgroundColor: Colors.orange,
        ),
      );
    }

    await _maybeShowHdrCodecHint(meta);
  }

  // -------------------------------------------------------------------------
  // CPU-Warndialog bei großen Eingabedateien
  // -------------------------------------------------------------------------

  Future<void> _maybeShowCpuWarning(int durationMs) async {
    const thresholdMs = 5 * 60 * 1000; // 5 Minuten
    if (durationMs < thresholdMs || _cpuWarningDismissed) return;
    if (!mounted) return;

    final l = AppLocalizations.of(context)!;
    bool dontShowAgain = false;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(l.cpuWarningTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.cpuWarningContent),
              const SizedBox(height: 12),
              Row(
                children: [
                  Checkbox(
                    value: dontShowAgain,
                    onChanged: (v) =>
                        setDialogState(() => dontShowAgain = v ?? false),
                  ),
                  Expanded(child: Text(l.cpuWarningCheckbox)),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                // Erst den Dialog schließen — sonst kann ein zwischengeschalteter
                // Back-Press die Route entfernen, bevor der await zurückkommt.
                final remember = dontShowAgain;
                Navigator.pop(ctx);
                if (remember) {
                  PreferencesService.setCpuWarningDismissed();
                  if (mounted) setState(() => _cpuWarningDismissed = true);
                }
              },
              child: Text(l.ok),
            ),
          ],
        ),
      ),
    );
  }

  // -------------------------------------------------------------------------
  // HDR
  // -------------------------------------------------------------------------

  /// Den Codec-Wechsel selbst macht `ConversionJobBuilder.normalVideoCodec`.
  /// Weist auf den automatischen Codec-Wechsel hin, sobald ein HDR-Video
  /// geladen wird und die Einstellung ihn nicht halten könnte.
  Future<void> _maybeShowHdrCodecHint(VideoMetadata meta) async {
    if (!meta.isHdr || _isExpertMode) return;
    final preferred = await PreferencesService.getVideoCodec();
    if (FfmpegCodecOptions.supportsHdr(preferred)) return;
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppLocalizations.of(context)!.hdrCodecSwitched),
        duration: const Duration(seconds: 5),
      ),
    );
  }

  // -------------------------------------------------------------------------
  // Hilfsmethoden
  // -------------------------------------------------------------------------

  /// Wechselt den Modus-Tab. Die Größenschätzung muss dabei immer mitlaufen:
  /// Normal- und Expertenmodus haben eigene Einstellungen und damit eine eigene
  /// Ausgabegröße. Deshalb liegt der Wechsel an einer Stelle statt an jedem
  /// Aufrufer — sonst fehlt die Neuberechnung irgendwo wieder.
  void _selectNavIndex(int index) {
    final isExpert = index == 1;
    setState(() {
      _selectedNavIndex = index;
      _isExpertMode = isExpert;
    });
    PreferencesService.setExpertMode(isExpert);
    _applyAudioTrack();
    _updateEstimatedSize();
  }

  /// „Video wird geladen…“, beim Kopieren mit Prozentangabe. Das Prozentformat
  /// kommt aus intl, damit es ohne neuen Übersetzungstext zur Sprache passt.
  String _loadingLabel(BuildContext context) {
    final label = AppLocalizations.of(context)!.videoLoading;
    final progress = _loadProgress;
    if (progress == null) return label;
    final percent = NumberFormat.percentPattern(
      Localizations.localeOf(context).toString(),
    ).format(progress);
    return '$label $percent';
  }

  /// Große Ladeanzeige an Stelle des Platzhalters. Ohne Kopierfortschritt
  /// dreht der Kreis unbestimmt (Analyse, Vorschau, unbekannte Größe).
  Widget _buildLoadingPlaceholder(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 56,
          height: 56,
          child: CircularProgressIndicator(
            value: _loadProgress,
            strokeWidth: 5,
            color: colors.primary,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          _loadingLabel(context),
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        ),
      ],
    );
  }

  /// Das Original liegt im Papierkorb. „Original löschen“ darf nicht noch
  /// einmal kommen. Eine Kopie im Cache bleibt konvertierbar, ein direkt
  /// gelesenes Video ist dagegen weg und wird entladen.
  void _onOriginalTrashed() {
    if (!mounted) return;
    if (VideoSource.isContentUri(_videoSource ?? '')) {
      _unloadVideo();
    } else {
      setState(() => _originalTrashUri = null);
    }
  }

  /// Zurück zum leeren Platzhalter, etwa wenn die Quelle nicht mehr lesbar ist.
  void _unloadVideo() {
    final controller = _playerController;
    setState(() {
      _videoSource = null;
      _videoDisplayName = null;
      _originalTrashUri = null;
      _metadata = null;
      _playerController = null;
    });
    _removeSubtitle();
    controller?.dispose();
    if (Platform.isAndroid) unawaited(GalleryService.releaseVideoAccess());
  }

  // -------------------------------------------------------------------------
  // Untertitel einbrennen
  // -------------------------------------------------------------------------

  Future<void> _pickSubtitle() async {
    if (_isPickingSubtitle) return;
    _isPickingSubtitle = true;
    final l = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final localeTag = Localizations.localeOf(context).toString();
    try {
      final subtitle = await SubtitleService.pick(localeTag: localeTag);
      if (subtitle == null || !mounted) return;
      final previous = _expertSettings.burnInSubtitle;
      setState(
        () => _expertSettings = _expertSettings.copyWith(
          burnInSubtitle: subtitle,
        ),
      );
      if (previous != null) unawaited(SubtitleService.delete(previous));
    } on SubtitleFileException catch (e) {
      // Eine abgelehnte Datei lässt die bisherige Auswahl stehen.
      messenger.showSnackBar(
        SnackBar(
          content: Text(switch (e.error) {
            SubtitleFileError.unsupportedFormat => l.burnInSubtitlesUnsupported,
            SubtitleFileError.invalid => l.burnInSubtitlesInvalid,
          }),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      _isPickingSubtitle = false;
    }
  }

  void _removeSubtitle() {
    final subtitle = _expertSettings.burnInSubtitle;
    if (subtitle == null) return;
    setState(
      () =>
          _expertSettings = _expertSettings.copyWith(clearBurnInSubtitle: true),
    );
    unawaited(SubtitleService.delete(subtitle));
  }

  // -------------------------------------------------------------------------
  // Tonspur
  // -------------------------------------------------------------------------

  bool get _producesAudioOnly =>
      _isExpertMode ? _expertSettings.audioOnly : _isAudioOnly;

  /// Die Wahl, wie sie gerade gilt. „Nur Audio“ kann nicht alle Spuren
  /// aufnehmen; [_audioTrack] bleibt dabei stehen und gilt danach wieder.
  int? get _effectiveAudioTrack =>
      _producesAudioOnly && _audioTrack == VideoMetadata.allAudioTracks
      ? null
      : _audioTrack;

  void _selectAudioTrack(int? selection) {
    _audioTrack = selection;
    _applyAudioTrack();
    _updateEstimatedSize();
  }

  /// Überträgt die Wahl in die Metadaten, aus denen sich Größenschätzung,
  /// Kopieren und FFmpeg-Befehl bedienen. Nach jeder Änderung aufrufen, die
  /// [_effectiveAudioTrack] betrifft.
  void _applyAudioTrack() {
    final selection = _effectiveAudioTrack;
    if (_isBatch) {
      if (!_batchVideos.any((v) => v.metadata.hasSeveralAudioTracks)) return;
      final videos = [
        for (final video in _batchVideos) video.withAudioTrack(selection),
      ];
      final representative = BatchPlanner.representativeMetadata(videos);
      setState(() {
        _batchVideos = videos;
        _batchMetadata = representative;
        _expertSettings = ExpertSettingsAdapter.fitAudio(
          _expertSettings,
          representative,
        );
      });
      return;
    }
    final current = _metadata;
    final updated = current?.withAudioTrack(selection);
    if (updated == null || identical(updated, current)) return;
    setState(() {
      _metadata = updated;
      _expertSettings = ExpertSettingsAdapter.fitAudio(
        _expertSettings,
        updated,
      );
    });
  }

  /// Null, wenn es nichts zu wählen gibt.
  Widget? _buildAudioTrackSelector() {
    final muted = _isExpertMode ? _expertSettings.audioBitrate == 0 : _isMuted;
    if (muted && !_producesAudioOnly) return null;
    if (_isBatch) {
      // Nur die Standardspur zur Wahl zu stellen, wäre keine.
      if (_producesAudioOnly ||
          !_batchVideos.any((v) => v.metadata.hasSeveralAudioTracks)) {
        return null;
      }
      return AudioTrackSelector(
        tracks: const [],
        selected: _effectiveAudioTrack,
        onChanged: _selectAudioTrack,
      );
    }
    final meta = _metadata;
    if (meta == null || !meta.hasSeveralAudioTracks) return null;
    return AudioTrackSelector(
      tracks: meta.audioTracks,
      selected: meta.selectedAudioTrack,
      allowAll: !_producesAudioOnly,
      onChanged: _selectAudioTrack,
    );
  }

  NormalConversionSettings _normalSettings(String videoCodec) =>
      NormalConversionSettings(
        quality: qualityOptions[_selectedQualityIndex],
        videoCodec: videoCodec,
        muted: _isMuted,
        audioOnly: _isAudioOnly,
      );

  void _updateEstimatedSize() {
    _scheduleKeyframeLookup();
    if (_isBatch) {
      setState(
        () => _estimatedSizeMb = BatchPlanner.estimateMegabytes(
          videos: _batchVideos,
          expertMode: _isExpertMode,
          expert: _expertSettings,
          normal: _normalSettings(_videoCodec),
        ),
      );
      return;
    }
    if (_metadata == null) return;
    final durationSec =
        (_trimEnd - _trimStart) * _metadata!.durationMs / 1000.0;

    if (_isExpertMode) {
      setState(
        () => _estimatedSizeMb = OutputSizeEstimator.estimateExpertMegabytes(
          durationSeconds: durationSec,
          metadata: _metadata!,
          settings: _expertSettings,
        ),
      );
      return;
    }

    // Normal-Modus
    if (_isAudioOnly) {
      setState(
        () => _estimatedSizeMb =
            OutputSizeEstimator.estimateNormalAudioOnlyMegabytes(durationSec),
      );
      return;
    }
    final quality = qualityOptions[_selectedQualityIndex];
    setState(
      () => _estimatedSizeMb = OutputSizeEstimator.estimateNormalMegabytes(
        durationSeconds: durationSec,
        metadata: _metadata!,
        quality: quality,
        videoCodec: _videoCodec,
        muted: _isMuted,
      ),
    );
  }

  // -------------------------------------------------------------------------
  // Startpunkt beim Kopieren
  // -------------------------------------------------------------------------

  double get _trimStartSec =>
      _metadata == null ? 0 : _trimStart * _metadata!.durationMs / 1000.0;

  /// Beginnt die Ausgabe an einem Keyframe statt genau am Trim-Start?
  bool get _startsAtKeyframe {
    final meta = _metadata;
    return _isExpertMode &&
        meta != null &&
        _trimStartSec > 0 &&
        StreamCopy.resolve(_expertSettings, meta).copyVideo;
  }

  /// Startzeit, die der TrimSlider neben der gewählten anzeigt.
  int? get _keyframeStartMs {
    final found = _keyframe;
    final keyframeSec = found?.keyframeSec;
    if (keyframeSec == null ||
        !_startsAtKeyframe ||
        found!.source != _videoSource ||
        found.startSec != _trimStartSec) {
      return null;
    }
    return (keyframeSec * 1000).round();
  }

  /// Sucht den Keyframe erst, wenn der Griff zur Ruhe kommt: Jede Suche ist
  /// ein FFprobe-Lauf. Hängt an [_updateEstimatedSize], das bei jeder
  /// Änderung an Video, Modus, Trimmen und Einstellungen läuft.
  void _scheduleKeyframeLookup() {
    _keyframeDebounce?.cancel();
    if (!_startsAtKeyframe) return;
    _keyframeDebounce = Timer(const Duration(milliseconds: 300), () async {
      if (!mounted || !_startsAtKeyframe) return;
      await _keyframeBeforeStart();
      if (mounted) setState(() {});
    });
  }

  /// Der Keyframe zum aktuellen Trim-Start, aus der letzten Suche oder neu.
  Future<double?> _keyframeBeforeStart() async {
    final source = _videoSource;
    final meta = _metadata;
    if (source == null || meta == null) return null;
    final startSec = _trimStartSec;
    final known = _keyframe;
    if (known != null && known.source == source && known.startSec == startSec) {
      return known.keyframeSec;
    }
    final keyframeSec = await KeyframeFinder.before(
      source,
      startSec,
      sourceStartSec: meta.startTimeSec,
    );
    _keyframe = (source: source, startSec: startSec, keyframeSec: keyframeSec);
    return keyframeSec;
  }

  // -------------------------------------------------------------------------
  // Konvertierung (FFmpegKit)
  // -------------------------------------------------------------------------

  /// Prüft ob genug freier Speicher für die geschätzte Output-Datei vorhanden ist.
  /// Gibt false zurück und zeigt einen Dialog, wenn der Speicher nicht reicht.
  Future<bool> _checkStorage() async {
    if (_estimatedSizeMb <= 0) return true;
    final freeSpaceMb = await StorageService.freeCacheMegabytes();
    if (freeSpaceMb == null) return true; // Nicht ermittelbar: nicht blockieren
    final requiredMb = _estimatedSizeMb * 1.5;
    if (freeSpaceMb >= requiredMb) return true;

    if (!mounted) return false;
    final l = AppLocalizations.of(context)!;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.storageWarningTitle),
        content: Text(
          l.storageWarningContent(
            freeSpaceMb.toStringAsFixed(0),
            requiredMb.toStringAsFixed(0),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.ok)),
        ],
      ),
    );
    return false;
  }

  /// Ordner für die Audiodateien eines Batches; null bei Abbruch.
  Future<String?> _chooseAudioFolder() async {
    final l = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.batchAudioFolderTitle),
        content: Text(l.batchAudioFolderContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.batchChooseFolder),
          ),
        ],
      ),
    );
    if (confirmed != true) return null;
    try {
      return await GalleryService.pickOutputFolder();
    } catch (_) {
      return null;
    }
  }

  /// Startet die Batch-Konvertierung mit den aktuellen Einstellungen. Den
  /// Befehl baut der Controller pro Video selbst (ConversionJobBuilder).
  Future<void> _convertBatch() async {
    if (_isConverting) return;
    final audioOnly = _isExpertMode ? _expertSettings.audioOnly : _isAudioOnly;
    // Einzelne Videos ohne Ton überspringt der Controller; hat keines Ton,
    // gar nicht erst nach dem Zielordner fragen.
    if (audioOnly && !_batchVideos.any((v) => v.metadata.hasAudio)) {
      _showNoAudioHint(AppLocalizations.of(context)!.batchNoAudioTracks);
      return;
    }
    setState(() => _isConverting = true);
    // Wie beim Einzelvideo vorladen, aber mit der Batch-Einheit; Pro-Nutzer
    // überspringt der Preloader.
    NativeAdPreloader.preload(
      Theme.of(context).brightness,
      adUnitId: AdConfig.nativeBatchAdUnitId,
    );

    if (!await _checkStorage()) {
      if (mounted) setState(() => _isConverting = false);
      return;
    }

    String? audioFolder;
    if (audioOnly) {
      audioFolder = await _chooseAudioFolder();
      if (audioFolder == null) {
        if (mounted) setState(() => _isConverting = false);
        return;
      }
    }
    if (!mounted) return;
    final convertedPrefix = AppLocalizations.of(context)!.convertedPrefix;
    // Wie beim Einzelvideo: Die HDR-Ausweichregel greift pro Video im
    // Builder, die gespeicherte Einstellung bleibt unangetastet.
    final preferredCodec = await PreferencesService.getVideoCodec();
    final showAd = !await PreferencesService.getIsPro();
    final controller = BatchConversionController(
      videos: _batchVideos,
      expertMode: _isExpertMode,
      expert: _expertSettings,
      normal: _normalSettings(preferredCodec),
      convertedPrefix: convertedPrefix,
      audioFolder: audioFolder,
    );

    await _requestNotificationPermission();

    if (!mounted) {
      controller.dispose();
      return;
    }
    _conversionRunning = true;
    setState(() => _isConverting = false);
    await Navigator.push(
      context,
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => BatchConversionScreen(
          controller: controller,
          showAd: showAd,
          onOriginalsTrashed: _onBatchOriginalsTrashed,
        ),
      ),
    );
    _conversionRunning = false;
    // Ein Batch zählt als eine Konvertierung, damit Bewertungs- und
    // Pro-Hinweis nicht nach einem einzigen großen Batch auf einmal kommen.
    if (controller.savedCount > 0) {
      unawaited(ReviewService.recordSuccessfulConversion());
    }
    controller.dispose();
    if (audioFolder != null) {
      unawaited(GalleryService.releaseFolderAccess(audioFolder));
    }
    if (mounted) await _maybeShowEngagementPrompts();
  }

  Future<void> _convertVideo() async {
    if (_isBatch) return _convertBatch();
    if (_isConverting) return;
    final source = _videoSource;
    if (source == null || _metadata == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.noVideoLoaded)),
      );
      return;
    }
    final audioOnly = _isExpertMode ? _expertSettings.audioOnly : _isAudioOnly;
    if (audioOnly && !_metadata!.hasAudio) {
      _showNoAudioHint(AppLocalizations.of(context)!.noAudioTrack);
      return;
    }
    if (_isExpertMode && _expertSettings.subtitleBlockedByCopy) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.streamCopySubtitlesHint(
              MediaFormatCompatibility.labelFor(_expertSettings.container),
            ),
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    setState(() => _isConverting = true);

    // Native-Ad parallel zum FFmpeg-Setup vorladen, damit sie auf dem
    // Conversion-Screen ohne Ladephase erscheint. Pro-User: skippt intern.
    NativeAdPreloader.preload(Theme.of(context).brightness);

    if (!await _checkStorage()) {
      if (mounted) setState(() => _isConverting = false);
      return;
    }

    // Vor dem saf-Verweis weiter unten: der ließe sich nicht zurückgeben.
    // Ohne Datei abbrechen statt ohne Untertitel konvertieren, sonst fällt das
    // Fehlen erst im fertigen Video auf.
    final subtitle = audioOnly ? null : _expertSettings.burnInSubtitle;
    if (subtitle != null &&
        !await SubtitleService.prepareForConversion(subtitle)) {
      if (!mounted) return;
      setState(() => _isConverting = false);
      _removeSubtitle();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.burnInSubtitlesMissing),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (!mounted) return;
    final convertedPrefix = AppLocalizations.of(context)!.convertedPrefix;

    final cacheDir = await ConversionScreen.getCacheDir();
    final metadata = _metadata!;
    // Vor den Untertiteln: Auch die Spur muss am Keyframe beginnen.
    final keyframeSec = _startsAtKeyframe ? await _keyframeBeforeStart() : null;
    final startSec = keyframeSec ?? _trimStartSec;
    final endSec = _trimEnd * metadata.durationMs / 1000.0;
    // Im Normal-Modus immer eingebrannt, die Wahl gehört dem Expertenmodus.
    final subtitleAsTrack =
        _isExpertMode &&
        subtitle != null &&
        _expertSettings.effectiveSubtitleMode == SubtitleMode.track;
    String? trackSubtitlePath;
    if (subtitleAsTrack) {
      // Auch hier vor dem saf-Verweis. Abbrechen statt ohne Spur konvertieren,
      // wie oben bei fehlender Datei.
      trackSubtitlePath = await SubtitleService.writeTrackFile(
        subtitle,
        startMs: (startSec * 1000).round(),
        endMs: (endSec * 1000).round(),
      );
      if (trackSubtitlePath == null) {
        if (!mounted) return;
        setState(() => _isConverting = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.subtitleTrackEmpty),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }
    }
    // Eigener saf-Verweis für diesen Lauf (VideoSource). Scheitert er, ist
    // das direkt gelesene Original inzwischen weg oder nicht mehr lesbar.
    final String inputArg;
    try {
      inputArg = await VideoSource.ffmpegArgument(source);
    } catch (_) {
      if (!mounted) return;
      setState(() => _isConverting = false);
      _unloadVideo();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.invalidVideoFile),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    // Der Ersatzlauf ohne Hardware-Encoder braucht einen eigenen saf-Verweis,
    // den ersten hat der Hardware-Lauf beim Schließen verbraucht. Ohne ihn
    // läuft der Auftrag eben ohne Rückfall.
    String? fallbackInputArg;
    if (ConversionJobBuilder.usesHardwareEncoder(
      expertMode: _isExpertMode,
      expert: _expertSettings,
      metadata: metadata,
    )) {
      try {
        fallbackInputArg = await VideoSource.ffmpegArgument(source);
      } catch (_) {}
    }

    // Im Normal-Modus weicht eine HDR-Quelle auf H.265 aus (im Builder), die
    // gespeicherte Codec-Einstellung bleibt unangetastet. Im Expertenmodus
    // zählt die ausdrückliche Wahl des Nutzers.
    final preferredCodec = await PreferencesService.getVideoCodec();
    // Videos tragen den Namen des Originals, weil Gal ihn in die Galerie
    // übernimmt. Audio geht über den Speichern-Dialog mit defaultFileName.
    final job = ConversionJobBuilder.build(
      metadata: metadata,
      expertMode: _isExpertMode,
      expert: _expertSettings,
      normal: NormalConversionSettings(
        quality: qualityOptions[_selectedQualityIndex],
        videoCodec: preferredCodec,
        muted: _isMuted,
        audioOnly: _isAudioOnly,
      ),
      input: inputArg,
      fallbackInput: fallbackInputArg,
      outputDir: cacheDir.path,
      baseName: OutputFileName.baseName(_videoDisplayName ?? source),
      convertedPrefix: convertedPrefix,
      startSec: startSec,
      endSec: endSec,
      timestampMs: DateTime.now().millisecondsSinceEpoch,
      subtitle: subtitle,
      trackSubtitlePath: trackSubtitlePath,
      startsAtKeyframe: keyframeSec != null,
    );

    await _requestNotificationPermission();

    if (!mounted) return;
    _conversionRunning = true;
    setState(() => _isConverting = false);
    await Navigator.push(
      context,
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => ConversionScreen(
          command: job.command,
          fallbackCommand: job.fallbackCommand,
          originalTrashUri: _originalTrashUri,
          onOriginalTrashed: _onOriginalTrashed,
          outputPath: job.outputPath,
          totalDurationMs: job.totalDurationMs,
          estimatedSizeBytes: (_estimatedSizeMb * 1024 * 1024).round(),
          defaultFileName: job.defaultFileName,
        ),
      ),
    );
    _conversionRunning = false;
    // Zurück in der Hauptansicht (Konvertierung ist gespeichert/verworfen) →
    // jetzt ggf. Review-/Pro-Prompt zeigen, ohne den Speichern-Flow zu stören.
    if (mounted) await _maybeShowEngagementPrompts();
  }

  // -------------------------------------------------------------------------
  // UI
  // -------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final hasVideo = _videoSource != null && _metadata != null;

    final l = AppLocalizations.of(context)!;
    return PopScope(
      canPop: _selectedNavIndex == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _selectNavIndex(0);
      },
      child: Scaffold(
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedNavIndex,
          onDestinationSelected: (index) async {
            if (index == 2) {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SettingsScreen(onNavigate: _selectNavIndex),
                ),
              );
              await _refreshCodecPreferences();
            } else {
              _selectNavIndex(index);
            }
          },
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.tune),
              label: l.modeNormal,
            ),
            NavigationDestination(
              icon: const Icon(Icons.settings_applications),
              label: l.modeExpert,
            ),
            NavigationDestination(
              icon: const Icon(Icons.settings_outlined),
              label: l.settingsTitle,
            ),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const AppHeader(),
                const SizedBox(height: 12),

                ElevatedButton.icon(
                  icon: _isLoading
                      ? SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        )
                      : const Icon(Icons.video_library),
                  label: Text(
                    _isLoading
                        ? _loadingLabel(context)
                        : AppLocalizations.of(context)!.selectVideo,
                  ),
                  onPressed: _isLoading ? null : _pickVideo,
                ),

                const SizedBox(height: 16),
                if (_isBatch && !_isLoading)
                  BatchVideoList(
                    videos: _batchVideos,
                    onRemove: _removeBatchVideo,
                  )
                else if (!hasVideo)
                  // Platzhalter – gleiche Größe wie der Videoplayer, kein Layout-Sprung beim Laden
                  Card(
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: _isLoading ? null : _pickVideo,
                      child: AspectRatio(
                        aspectRatio: 16 / 9,
                        child: _isLoading
                            ? _buildLoadingPlaceholder(context)
                            : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.movie_outlined,
                                    size: 64,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.outlineVariant,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    AppLocalizations.of(context)!.selectVideo,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.outlineVariant,
                                        ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  )
                else ...[
                  if (_playerController != null)
                    VideoPreview(
                      controller: _playerController!,
                      trimStart: _trimStart,
                      trimEnd: _trimEnd,
                    )
                  else
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          children: [
                            Icon(
                              Icons.videocam_off,
                              size: 48,
                              color: Theme.of(context).colorScheme.outline,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              AppLocalizations.of(
                                context,
                              )!.previewNotAvailableLabel,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.outline,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  const SizedBox(height: 8),
                  TrimSlider(
                    trimStart: _trimStart,
                    trimEnd: _trimEnd,
                    isConverting: false,
                    metadata: _metadata!,
                    copyStartMs: _keyframeStartMs,
                    readPositionMs: _playerController == null
                        ? null
                        : () async {
                            final pos = await _playerController?.position;
                            return pos?.inMilliseconds;
                          },
                    onChanged: (values) {
                      final seekFraction = values.start != _trimStart
                          ? values.start
                          : values.end;
                      setState(() {
                        _trimStart = values.start;
                        _trimEnd = values.end;
                      });
                      _seekDebounce?.cancel();
                      _seekDebounce = Timer(
                        const Duration(milliseconds: 120),
                        () {
                          _playerController?.seekTo(
                            Duration(
                              milliseconds:
                                  (seekFraction * _metadata!.durationMs)
                                      .toInt(),
                            ),
                          );
                        },
                      );
                      _updateEstimatedSize();
                    },
                  ),
                ],

                const SizedBox(height: 16),

                if (_isExpertMode) ...[
                  ExpertPresetBar(
                    presets: _presetStore.presets,
                    active: _presetStore.active,
                    modified: _presetModified,
                    onSelected: _selectPreset,
                    onSave: (preset) => _savePresetAs(preset.name),
                    onAdd: _addPreset,
                    onRename: _renamePreset,
                    onDelete: _deletePreset,
                  ),
                  const SizedBox(height: 16),
                  ExpertControls(
                    settings: _expertSettings,
                    isConverting: false,
                    hardwareHevcAvailable: _hardwareHevcAvailable,
                    metadata: _settingsMetadata,
                    onChanged: (s) {
                      setState(() => _expertSettings = s);
                      _updateEstimatedSize();
                    },
                    onPickSubtitle: _pickSubtitle,
                    onRemoveSubtitle: _removeSubtitle,
                    showSubtitles: !_isBatch,
                    batchMetadata: [
                      for (final video in _batchVideos) video.metadata,
                    ],
                    audioTrackSelector: _buildAudioTrackSelector(),
                  ),
                  const SizedBox(height: 8),
                  ConvertSection(
                    isMuted: _expertSettings.audioBitrate == 0,
                    showMute: false,
                    isAudioOnly: _expertSettings.audioOnly,
                    audioOnlySwitchEnabled: _expertSettings.audioBitrate != 0,
                    estimatedSizeMb: _estimatedSizeMb,
                    onMuteChanged: (val) {
                      setState(
                        () => _expertSettings = _expertSettings.copyWith(
                          audioBitrate: val ? 0 : 128,
                        ),
                      );
                      _updateEstimatedSize();
                    },
                    onAudioOnlyChanged: (val) {
                      // Ob sich der Ton kopieren lässt, hängt bei „Nur Audio“
                      // an anderen Formaten.
                      setState(
                        () => _expertSettings = StreamCopy.fit(
                          _expertSettings.copyWith(audioOnly: val),
                          _isBatch
                              ? [for (final v in _batchVideos) v.metadata]
                              : [?_metadata],
                        ),
                      );
                      _applyAudioTrack();
                      _updateEstimatedSize();
                    },
                    onConvert: _convertVideo,
                  ),
                ] else ...[
                  QualitySelector(
                    selectedIndex: _selectedQualityIndex,
                    isConverting: false,
                    videoShortSide: _settingsMetadata != null
                        ? VideoScaleService.sourceShortSide(
                            _settingsMetadata!.width,
                            _settingsMetadata!.height,
                          )
                        : null,
                    onChanged: (val) {
                      setState(() => _selectedQualityIndex = val);
                      PreferencesService.setLastQualityIndex(val);
                      _updateEstimatedSize();
                    },
                  ),
                  const SizedBox(height: 8),
                  if (_buildAudioTrackSelector() case final selector?) ...[
                    const SizedBox(height: 8),
                    selector,
                    const SizedBox(height: 8),
                  ],
                  if (!_isBatch && !_isAudioOnly)
                    NormalSubtitleRow(
                      subtitle: _expertSettings.burnInSubtitle,
                      onPick: _pickSubtitle,
                      onRemove: _removeSubtitle,
                    ),
                  ConvertSection(
                    isMuted: _isMuted,
                    isAudioOnly: _isAudioOnly,
                    estimatedSizeMb: _estimatedSizeMb,
                    onMuteChanged: (val) {
                      setState(() => _isMuted = val);
                      _updateEstimatedSize();
                    },
                    onAudioOnlyChanged: (val) {
                      setState(() => _isAudioOnly = val);
                      _applyAudioTrack();
                      _updateEstimatedSize();
                    },
                    onConvert: _convertVideo,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
