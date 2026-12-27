// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_video_converter/models/burn_in_subtitle.dart';
import 'package:simple_video_converter/models/expert_preset.dart';
import 'package:simple_video_converter/models/expert_settings.dart';
import 'package:simple_video_converter/models/video_metadata.dart';
import 'package:simple_video_converter/services/expert_preset_store.dart';
import 'package:simple_video_converter/services/expert_settings_adapter.dart';

const _landscape = VideoMetadata(
  durationMs: 1000,
  width: 1920,
  height: 1080,
  audioChannels: 6,
);
const _portrait = VideoMetadata(
  durationMs: 1000,
  width: 1080,
  height: 1920,
  audioChannels: 2,
);
const _subtitle = BurnInSubtitle(
  path: '/cache/a.srt',
  displayName: 'a.srt',
  format: SubtitleFormat.srt,
);

/// Kein Feld steht auf seinem Standardwert.
const _everything = ExpertSettings(
  crf: 28,
  bitrateMode: 'bitrate',
  targetBitrateKbps: 8000,
  resolutionPreset: 720,
  aspectRatio: '9:16',
  fitMode: 'crop',
  fps: 30,
  videoCodec: 'h265',
  audioBitrate: 192,
  audioCodec: 'opus',
  audioChannels: 1,
  container: 'mkv',
  audioOnly: true,
  hardwareEncoder: true,
  copyVideo: true,
  copyAudio: true,
  subtitleMode: SubtitleMode.track,
  subtitleTextSize: SubtitleTextSize.large,
  subtitlePosition: SubtitlePosition.top,
  subtitleBackground: true,
);

ExpertSettings _apply(
  ExpertSettings template,
  VideoMetadata? metadata, {
  ExpertSettings current = const ExpertSettings(),
  bool hardware = true,
}) => ExpertSettingsAdapter.apply(
  template,
  current: current,
  metadata: metadata,
  hardwareEncoderAvailable: hardware,
);

bool _modified(
  ExpertSettings settings,
  ExpertSettings template,
  VideoMetadata? metadata, {
  bool hardware = true,
}) => ExpertSettingsAdapter.isModified(
  settings,
  template: template,
  metadata: metadata,
  hardwareEncoderAvailable: hardware,
);

void main() {
  group('ExpertPreset', () {
    test('survives a JSON round trip with every option', () {
      final json = jsonDecode(
        jsonEncode(
          ExpertPreset(id: '1', name: 'A', settings: _everything).toJson(),
        ),
      );
      final defaults = ExpertPreset.settingsToJson(const ExpertSettings());
      final stored = json['settings'] as Map<String, dynamic>;
      for (final key in defaults.keys.toSet()..removeAll({'width', 'height'})) {
        expect(stored[key], isNot(defaults[key]), reason: key);
      }

      final restored = ExpertPreset.fromJson(json)!;
      expect(restored.name, 'A');
      expect(ExpertPreset.settingsToJson(restored.settings), stored);
    });

    test('stores the resolution step instead of the pixels of one video', () {
      final preset = ExpertPreset(
        id: '1',
        name: 'A',
        settings: const ExpertSettings(
          resolutionPreset: 720,
          width: 1280,
          height: 720,
          burnInSubtitle: _subtitle,
        ),
      );
      expect((preset.settings.width, preset.settings.height), (0, 0));
      expect(preset.settings.burnInSubtitle, isNull);
    });

    test('replaces unknown and invalid values one by one', () {
      final s = ExpertPreset.settingsFromJson({
        'videoCodec': 'h266',
        'crf': 400,
        'fps': 17,
        'audioCodec': 'opus',
        'container': 'mp4',
        'aspectRatio': '5:1',
        'subtitlePosition': 'left',
        'audioBitrate': 'loud',
        'hardwareEncoder': true,
      });
      expect(s.videoCodec, 'h264');
      expect(s.crf, 51);
      expect(s.fps, 0);
      expect(s.audioCodec, 'opus');
      expect(s.container, 'mkv');
      expect(s.aspectRatio, ExpertSettings.aspectOriginal);
      expect(s.subtitlePosition, SubtitlePosition.bottom);
      expect(s.audioBitrate, 128);
      expect(s.hardwareEncoder, isFalse);
    });

    test('suggests a name from the settings', () {
      expect(
        ExpertPreset.suggestName(
          const ExpertSettings(
            videoCodec: 'h265',
            container: 'mkv',
            resolutionPreset: 1080,
          ),
        ),
        'H.265 · MKV · 1080p',
      );
      expect(ExpertPreset.suggestName(const ExpertSettings()), 'H.264 · MP4');
      expect(
        ExpertPreset.suggestName(_everything.copyWith(copyAudio: false)),
        'Opus · 192 kbps',
      );
    });
  });

  group('ExpertSettingsAdapter', () {
    const preset = ExpertSettings(resolutionPreset: 720, crf: 28);

    test('scales the preset to the orientation of the video', () {
      final landscape = _apply(preset, _landscape);
      expect((landscape.width, landscape.height), (1280, 720));
      final portrait = _apply(preset, _portrait);
      expect((portrait.width, portrait.height), (720, 1280));
    });

    test('never upscales a smaller video', () {
      const small = VideoMetadata(durationMs: 1, width: 640, height: 360);
      final s = _apply(preset, small);
      expect((s.width, s.height), (640, 360));
      expect(_modified(s, preset, small), isFalse);
    });

    test('keeps the subtitle file of the current video', () {
      const current = ExpertSettings(burnInSubtitle: _subtitle);
      expect(
        _apply(preset, _landscape, current: current).burnInSubtitle,
        _subtitle,
      );
      expect(_modified(current, const ExpertSettings(), null), isFalse);
    });

    test('adjusting audio to the video is not a modification', () {
      const surround = ExpertSettings(
        audioCodec: 'ac3',
        audioBitrate: 384,
        audioChannels: 6,
      );
      final onStereo = _apply(surround, _portrait);
      expect(onStereo.audioCodec, 'aac');
      expect(onStereo.audioChannels, 0);
      expect(_modified(onStereo, surround, _portrait), isFalse);
      expect(_apply(surround, _landscape).audioCodec, 'ac3');
    });

    test('turns the hardware encoder off on devices without one', () {
      const hardware = ExpertSettings(
        videoCodec: 'h265',
        bitrateMode: 'bitrate',
        hardwareEncoder: true,
      );
      final s = _apply(hardware, _landscape, hardware: false);
      expect(s.hardwareEncoder, isFalse);
      expect(_modified(s, hardware, _landscape, hardware: false), isFalse);
    });

    test('keeps a typed size exactly for the same shape', () {
      const typed = ExpertSettings(
        resolutionPreset: ExpertSettings.customResolution,
        width: 1000,
        height: 562,
      );
      final same = _apply(typed, _landscape);
      expect((same.width, same.height), (1000, 562));
      expect(_modified(same, typed, _landscape), isFalse);

      final portrait = _apply(typed, _portrait);
      expect(portrait.width, 562);
      expect(portrait.height, greaterThan(portrait.width));
      expect(_modified(portrait, typed, _portrait), isFalse);
    });

    test('detects a real change', () {
      final s = _apply(preset, _landscape);
      expect(_modified(s, preset, _landscape), isFalse);
      expect(_modified(s.copyWith(crf: 20), preset, _landscape), isTrue);
      expect(
        _modified(s.copyWith(resolutionPreset: 480), preset, _landscape),
        isTrue,
      );
    });

    test('a new video without a preset starts at its own size', () {
      final s = ExpertSettingsAdapter.forNewVideo(
        const ExpertSettings(
          resolutionPreset: 720,
          aspectRatio: '16:9',
          width: 1280,
          height: 720,
          crf: 28,
        ),
        _portrait,
      );
      expect((s.width, s.height), (1080, 1920));
      expect(s.resolutionPreset, 0);
      expect(s.aspectRatio, ExpertSettings.aspectOriginal);
      expect(s.crf, 28);
    });
  });

  group('ExpertPresetStore', () {
    Future<ExpertPresetStore> reload() async {
      final store = ExpertPresetStore();
      await store.load();
      return store;
    }

    setUp(() => SharedPreferences.setMockInitialValues({}));

    test('starts with the default selected', () async {
      final store = await reload();
      expect(store.presets, isEmpty);
      expect(store.active, isNull);
    });

    test('remembers presets and the selection', () async {
      final store = await reload();
      await store.save(' Phone ', const ExpertSettings(crf: 30));

      final again = await reload();
      expect(again.active?.name, 'Phone');
      expect(again.active?.settings.crf, 30);
      await again.select(null);
      expect((await reload()).active, isNull);
    });

    test('overwrites a preset of the same name', () async {
      final store = await reload();
      await store.save('Phone', const ExpertSettings(crf: 30));
      await store.save('Other', const ExpertSettings());
      await store.save('phone', const ExpertSettings(crf: 18));

      final again = await reload();
      expect(again.presets.map((p) => p.name), ['phone', 'Other']);
      expect(again.active?.settings.crf, 18);
    });

    test('renames without losing the selection', () async {
      final store = await reload();
      await store.save('Phone', const ExpertSettings());
      await store.rename(store.active!, 'Tablet');
      expect((await reload()).active?.name, 'Tablet');
    });

    test('deleting the selected preset returns to the default', () async {
      final store = await reload();
      await store.save('Phone', const ExpertSettings());
      await store.delete(store.active!);
      final again = await reload();
      expect(again.presets, isEmpty);
      expect(again.active, isNull);
    });

    test('an unreadable entry does not cost the others', () async {
      SharedPreferences.setMockInitialValues({
        'expertPresets': jsonEncode([
          {'name': 'broken'},
          'nonsense',
          ExpertPreset(
            id: '7',
            name: 'Good',
            settings: const ExpertSettings(),
          ).toJson(),
        ]),
      });
      expect((await reload()).presets.map((p) => p.name), ['Good']);

      SharedPreferences.setMockInitialValues({'expertPresets': '{oops'});
      expect((await reload()).presets, isEmpty);
    });

    test('suggests a free name', () async {
      final store = await reload();
      await store.save('H.264 · MP4', const ExpertSettings());
      expect(store.suggestName(const ExpertSettings()), 'H.264 · MP4 (2)');
    });
  });
}
