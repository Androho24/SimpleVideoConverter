// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter_test/flutter_test.dart';
import 'package:simple_video_converter/models/batch_video.dart';
import 'package:simple_video_converter/models/expert_settings.dart';
import 'package:simple_video_converter/models/quality_option.dart';
import 'package:simple_video_converter/models/video_metadata.dart';
import 'package:simple_video_converter/services/batch_planner.dart';
import 'package:simple_video_converter/services/conversion_job_builder.dart';
import 'package:simple_video_converter/services/output_size_estimator.dart';

BatchVideo _video(VideoMetadata meta) =>
    BatchVideo(source: '/cache/x.mp4', metadata: meta);

void main() {
  const hd = VideoMetadata(
    durationMs: 60000,
    width: 1280,
    height: 720,
    audioChannels: 1,
  );
  const uhdPortrait = VideoMetadata(
    durationMs: 30000,
    width: 2160,
    height: 3840,
    audioChannels: 6,
    hdrTransfer: 'smpte2084',
  );

  test('representative takes the largest frame, most channels and HDR', () {
    final meta = BatchPlanner.representativeMetadata([
      _video(hd),
      _video(uhdPortrait),
    ]);
    expect((meta.width, meta.height), (2160, 3840));
    expect(meta.audioChannels, 6);
    expect(meta.isHdr, isTrue);
    expect(meta.durationMs, 90000);
  });

  test('estimate is the sum of per-video estimates', () {
    final videos = [_video(hd), _video(uhdPortrait)];
    final normal = NormalConversionSettings(
      quality: qualityOptions[9],
      videoCodec: 'h264',
    );
    final expected =
        OutputSizeEstimator.estimateNormalMegabytes(
          durationSeconds: 60,
          metadata: hd,
          quality: normal.quality,
          videoCodec: 'h264',
          muted: false,
        ) +
        OutputSizeEstimator.estimateNormalMegabytes(
          durationSeconds: 30,
          metadata: uhdPortrait,
          quality: normal.quality,
          videoCodec: 'h264',
          muted: false,
        );
    expect(
      BatchPlanner.estimateMegabytes(
        videos: videos,
        expertMode: false,
        expert: const ExpertSettings(),
        normal: normal,
      ),
      closeTo(expected, 1e-9),
    );
  });

  test('expert estimate resolves the frame per video', () {
    // „Original“, gewählt am 4K-Video: Das HD-Video darf nicht mit 4K-Maßen
    // geschätzt werden.
    const settings = ExpertSettings(width: 2160, height: 3840);
    final single = OutputSizeEstimator.estimateExpertMegabytes(
      durationSeconds: 60,
      metadata: hd,
      settings: settings.copyWith(width: 1280, height: 720),
    );
    expect(
      BatchPlanner.estimateMegabytes(
        videos: [_video(hd)],
        expertMode: true,
        expert: settings,
        normal: NormalConversionSettings(
          quality: qualityOptions[0],
          videoCodec: 'h264',
        ),
      ),
      closeTo(single, 1e-9),
    );
  });

  test('audio estimate leaves out videos without audio track', () {
    const silent = VideoMetadata(
      durationMs: 60000,
      width: 1280,
      height: 720,
      hasAudio: false,
    );
    final normal = NormalConversionSettings(
      quality: qualityOptions[9],
      videoCodec: 'h264',
      audioOnly: true,
    );
    expect(
      BatchPlanner.estimateMegabytes(
        videos: [_video(hd), _video(silent)],
        expertMode: false,
        expert: const ExpertSettings(),
        normal: normal,
      ),
      closeTo(OutputSizeEstimator.estimateNormalAudioOnlyMegabytes(60), 1e-9),
    );
    expect(
      BatchPlanner.representativeMetadata([_video(silent)]).hasAudio,
      isFalse,
    );
    expect(
      BatchPlanner.representativeMetadata([
        _video(silent),
        _video(hd),
      ]).hasAudio,
      isTrue,
    );
  });

  test('formats durations without locale', () {
    expect(BatchPlanner.formatDuration(65000), '1:05');
    expect(BatchPlanner.formatDuration(3723000), '1:02:03');
  });

  test('maps audio extensions to MIME types', () {
    expect(BatchPlanner.audioMimeType('a.mp3'), 'audio/mpeg');
    expect(BatchPlanner.audioMimeType('a.m4a'), 'audio/mp4');
    expect(BatchPlanner.audioMimeType('a.opus'), 'audio/ogg');
  });
}
