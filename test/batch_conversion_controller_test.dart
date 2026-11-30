// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter_test/flutter_test.dart';
import 'package:simple_video_converter/models/batch_video.dart';
import 'package:simple_video_converter/models/expert_settings.dart';
import 'package:simple_video_converter/models/quality_option.dart';
import 'package:simple_video_converter/models/video_metadata.dart';
import 'package:simple_video_converter/services/batch_conversion_controller.dart';
import 'package:simple_video_converter/services/conversion_job_builder.dart';

import 'support/fake_batch_platform.dart';

const _landscape = VideoMetadata(
  durationMs: 10000,
  width: 1920,
  height: 1080,
  audioChannels: 2,
);
const _portrait = VideoMetadata(
  durationMs: 30000,
  width: 1080,
  height: 1920,
  audioChannels: 2,
);

BatchVideo _video(String name, VideoMetadata meta, {String? trashUri}) =>
    BatchVideo(
      source: 'content://media/$name',
      displayName: '$name.mp4',
      trashUri: trashUri,
      metadata: meta,
    );

BatchConversionController _controller(
  FakeBatchPlatform platform, {
  List<BatchVideo>? videos,
  bool expertMode = false,
  ExpertSettings expert = const ExpertSettings(),
  bool audioOnly = false,
  String? audioFolder,
}) => BatchConversionController(
  videos: videos ?? [_video('a', _landscape), _video('b', _portrait)],
  expertMode: expertMode,
  expert: expert,
  normal: NormalConversionSettings(
    quality: qualityOptions[13], // 720p Medium
    videoCodec: 'h264',
    audioOnly: audioOnly,
  ),
  convertedPrefix: 'converted_',
  audioFolder: audioFolder,
  platform: platform,
);

/// Lässt den Controller bis zum nächsten FFmpeg-Lauf (oder Ende) arbeiten.
/// Pollt statt Microtasks zu zählen: Der Arbeitsordner pro Video wird mit
/// echtem Datei-IO angelegt.
Future<void> _settle(
  FakeBatchPlatform platform,
  BatchConversionController c,
) async {
  for (var i = 0; i < 2000; i++) {
    if (platform.isRunning || c.isFinished) return;
    await Future<void>.delayed(const Duration(milliseconds: 1));
  }
  fail('Controller kam nicht zum nächsten Lauf');
}

void main() {
  test('converts every video in order and saves each right away', () async {
    final platform = FakeBatchPlatform();
    final c = _controller(platform);
    final done = c.run();
    await _settle(platform, c);

    expect(c.currentIndex, 0);
    expect(c.statuses, [BatchItemStatus.running, BatchItemStatus.waiting]);
    platform.finish(FfmpegOutcome.success);
    await _settle(platform, c);
    expect(platform.savedVideos, ['a.mp4']);
    expect(c.statuses.first, BatchItemStatus.saved);

    platform.finish(FfmpegOutcome.success);
    await done;
    expect(platform.savedVideos, ['a.mp4', 'b.mp4']);
    expect(c.isFinished, isTrue);
    expect(c.savedCount, 2);
    expect(c.overallProgress, 1.0);
    expect(platform.events.first, 'start a.mp4');
    expect(platform.events.last, 'stop');
  });

  test('builds each command from its own video', () async {
    final platform = FakeBatchPlatform();
    final c = _controller(
      platform,
      expertMode: true,
      // An einem Querformat-Video gewählt: 720p-Stufe, Maße 1280×720.
      expert: const ExpertSettings(
        resolutionPreset: 720,
        width: 1280,
        height: 720,
      ),
    );
    final done = c.run();
    await _settle(platform, c);
    platform.finish(FfmpegOutcome.success);
    await _settle(platform, c);
    platform.finish(FfmpegOutcome.success);
    await done;

    expect(platform.commands[0], contains('scale=1280:720'));
    expect(platform.commands[1], contains('scale=720:1280'));
    expect(platform.commands[0], contains('-to 10.0 '));
    expect(platform.commands[1], contains('-to 30.0 '));
  });

  test('keeps going after a failed video and reports it', () async {
    final platform = FakeBatchPlatform();
    final c = _controller(platform);
    final done = c.run();
    await _settle(platform, c);
    platform.finish(FfmpegOutcome.failed);
    await _settle(platform, c);
    platform.finish(FfmpegOutcome.success);
    await done;

    expect(c.statuses, [BatchItemStatus.failed, BatchItemStatus.saved]);
    expect(platform.failures, ['FFmpeg conversion failed']);
    expect(platform.savedVideos, ['b.mp4']);
  });

  test(
    'marks an unreadable original as failed without running FFmpeg',
    () async {
      final platform = FakeBatchPlatform(unreadable: {'content://media/a'});
      final c = _controller(platform);
      final done = c.run();
      await _settle(platform, c);
      expect(platform.commands, hasLength(1));
      platform.finish(FfmpegOutcome.success);
      await done;
      expect(c.statuses, [BatchItemStatus.failed, BatchItemStatus.saved]);
    },
  );

  test('counts a failed save as a failed video', () async {
    final platform = FakeBatchPlatform()..failSave = true;
    final c = _controller(platform, videos: [_video('a', _landscape)]);
    final done = c.run();
    await _settle(platform, c);
    platform.finish(FfmpegOutcome.success);
    await done;
    expect(c.statuses, [BatchItemStatus.failed]);
  });

  test(
    'retries a failed hardware run once with the software encoder',
    () async {
      final platform = FakeBatchPlatform();
      final c = _controller(
        platform,
        videos: [_video('a', _landscape)],
        expertMode: true,
        expert: const ExpertSettings(
          videoCodec: 'h265',
          bitrateMode: 'bitrate',
          hardwareEncoder: true,
        ),
      );
      final done = c.run();
      await _settle(platform, c);
      expect(platform.commands.single, contains('hevc_mediacodec'));
      platform.finish(FfmpegOutcome.failed);
      await _settle(platform, c);
      expect(platform.commands.last, contains('libx265'));
      // Eigener saf-Verweis für den Ersatzlauf.
      expect(platform.commands.last, startsWith('-i "saf:2"'));
      platform.finish(FfmpegOutcome.success);
      await done;

      expect(c.statuses, [BatchItemStatus.saved]);
      expect(platform.failures, ['FFmpeg hardware encoder failed']);
    },
  );

  test('skips the running video and continues with the next', () async {
    final platform = FakeBatchPlatform();
    final c = _controller(platform);
    final done = c.run();
    await _settle(platform, c);
    c.skipCurrent();
    await _settle(platform, c);
    expect(c.statuses.first, BatchItemStatus.skipped);
    expect(c.currentIndex, 1);
    platform.finish(FfmpegOutcome.success);
    await done;
    expect(c.statuses, [BatchItemStatus.skipped, BatchItemStatus.saved]);
    expect(platform.failures, isEmpty);
  });

  test('cancel stops the batch and keeps finished videos', () async {
    final platform = FakeBatchPlatform();
    final c = _controller(
      platform,
      videos: [
        _video('a', _landscape),
        _video('b', _landscape),
        _video('c', _landscape),
      ],
    );
    final done = c.run();
    await _settle(platform, c);
    platform.finish(FfmpegOutcome.success);
    await _settle(platform, c);
    c.cancelAll();
    await done;

    expect(c.statuses, [
      BatchItemStatus.saved,
      BatchItemStatus.skipped,
      BatchItemStatus.skipped,
    ]);
    expect(platform.savedVideos, ['a.mp4']);
    // Gestoppt beim Abbruch, kein zweites Stoppen am Ende.
    expect(platform.events.where((e) => e == 'stop'), hasLength(1));
    expect(platform.events.last, 'stop');
  });

  test('leaves a done notification when finished in the background', () async {
    final platform = FakeBatchPlatform()..background = true;
    final c = _controller(platform, videos: [_video('a', _landscape)]);
    final done = c.run();
    await _settle(platform, c);
    platform.finish(FfmpegOutcome.success);
    await done;
    expect(platform.events.last, 'finish a.mp4');
  });

  test('saves audio into the chosen folder under the original name', () async {
    final platform = FakeBatchPlatform();
    final c = _controller(
      platform,
      videos: [_video('a', _landscape)],
      audioOnly: true,
      audioFolder: 'content://tree/music',
    );
    expect(c.producesAudio, isTrue);
    final done = c.run();
    await _settle(platform, c);
    platform.finish(FfmpegOutcome.success);
    await done;
    expect(platform.savedAudio, [('converted_a.mp3', 'audio/mpeg')]);
    expect(platform.savedVideos, isEmpty);
  });

  test('skips videos without audio track when extracting audio', () async {
    const silent = VideoMetadata(
      durationMs: 10000,
      width: 1920,
      height: 1080,
      hasAudio: false,
    );
    final platform = FakeBatchPlatform();
    final c = _controller(
      platform,
      videos: [_video('a', silent), _video('b', _landscape)],
      audioOnly: true,
      audioFolder: 'content://tree/music',
    );
    final done = c.run();
    await _settle(platform, c);
    // Nur b läuft: Für a gibt es weder FFmpeg-Lauf noch Fehlerbericht.
    expect(platform.commands, hasLength(1));
    expect(c.statuses.first, BatchItemStatus.noAudio);
    platform.finish(FfmpegOutcome.success);
    await done;
    expect(c.statuses, [BatchItemStatus.noAudio, BatchItemStatus.saved]);
    expect(platform.failures, isEmpty);
    expect(platform.savedAudio, [('converted_b.mp3', 'audio/mpeg')]);
  });

  test('converts videos without audio track normally', () async {
    const silent = VideoMetadata(
      durationMs: 10000,
      width: 1920,
      height: 1080,
      hasAudio: false,
    );
    final platform = FakeBatchPlatform();
    final c = _controller(platform, videos: [_video('a', silent)]);
    final done = c.run();
    await _settle(platform, c);
    platform.finish(FfmpegOutcome.success);
    await done;
    expect(c.statuses, [BatchItemStatus.saved]);
  });

  test('progress is weighted by duration and never moves backwards', () async {
    final platform = FakeBatchPlatform();
    // 10 s und 30 s: Das erste Video ist ein Viertel der Gesamtlänge.
    final c = _controller(platform);
    final done = c.run();
    await _settle(platform, c);
    platform.stats!(5000, 2.0, 100);
    expect(c.currentProgress, 0.5);
    expect(c.overallProgress, closeTo(0.125, 1e-9));
    platform.stats!(-1, 2.0, 100); // time=N/A
    platform.stats!(2000, 2.0, 100);
    expect(c.currentProgress, 0.5);
    expect(platform.events.last, contains('1/2 · 2.0×'));
    platform.finish(FfmpegOutcome.success);
    await _settle(platform, c);
    expect(c.overallProgress, closeTo(0.25, 1e-9));
    platform.finish(FfmpegOutcome.success);
    await done;
  });

  test('offers only originals of saved videos for the trash', () async {
    final platform = FakeBatchPlatform();
    final c = _controller(
      platform,
      videos: [
        _video('a', _landscape, trashUri: 'trash://a'),
        _video('b', _landscape, trashUri: 'trash://b'),
        _video('c', _landscape),
      ],
    );
    final done = c.run();
    await _settle(platform, c);
    platform.finish(FfmpegOutcome.success);
    await _settle(platform, c);
    platform.finish(FfmpegOutcome.failed);
    await _settle(platform, c);
    platform.finish(FfmpegOutcome.success);
    await done;
    expect(c.savedTrashUris, ['trash://a']);
  });
}
