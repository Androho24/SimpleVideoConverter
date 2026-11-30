// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit_config.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:simple_video_converter/models/expert_settings.dart';
import 'package:simple_video_converter/models/quality_option.dart';
import 'package:simple_video_converter/models/video_metadata.dart';
import 'package:simple_video_converter/services/conversion_job_builder.dart';

const _landscape = VideoMetadata(
  durationMs: 60000,
  width: 1920,
  height: 1080,
  audioChannels: 2,
);
const _portrait = VideoMetadata(
  durationMs: 30000,
  width: 1080,
  height: 1920,
  audioChannels: 1,
);
const _hlg = VideoMetadata(
  durationMs: 10000,
  width: 3840,
  height: 2160,
  audioChannels: 2,
  hdrTransfer: 'arib-std-b67',
);

ConversionJob _build({
  VideoMetadata metadata = _landscape,
  bool expertMode = false,
  ExpertSettings expert = const ExpertSettings(),
  NormalConversionSettings? normal,
  String? fallbackInput,
  double startSec = 0,
  double endSec = 60,
}) => ConversionJobBuilder.build(
  metadata: metadata,
  expertMode: expertMode,
  expert: expert,
  normal:
      normal ??
      NormalConversionSettings(
        quality: qualityOptions[9], // 1080p Medium
        videoCodec: 'h264',
      ),
  input: '"saf:7.mp4"',
  fallbackInput: fallbackInput,
  outputDir: '/cache/conversions',
  baseName: 'Urlaub 2026',
  convertedPrefix: 'converted_',
  startSec: startSec,
  endSec: endSec,
  timestampMs: 1234,
);

void main() {
  group('ConversionJobBuilder.build', () {
    test('builds the normal-mode H.264 command', () {
      final job = _build();
      expect(job.outputPath, '/cache/conversions/Urlaub 2026.mp4');
      expect(job.defaultFileName, 'converted_Urlaub 2026.mp4');
      expect(job.fallbackCommand, isNull);
      expect(job.isAudioOutput, isFalse);
      expect(job.command, startsWith('-i "saf:7.mp4" -ss 0.0 -to 60.0 -vf '));
      expect(job.command, contains('-c:v libx264 '));
      expect(job.command, contains('-crf 23'));
      expect(job.command, contains('-c:a aac -b:a 128k'));
      expect(job.command, endsWith('-y "/cache/conversions/Urlaub 2026.mp4"'));
    });

    test('keeps the output path in one argument for FFmpegKit', () {
      final arguments = FFmpegKitConfig.parseArguments(_build().command);
      expect(arguments.last, '/cache/conversions/Urlaub 2026.mp4');
      expect(arguments[1], 'saf:7.mp4');
    });

    test('reports the trimmed length, not the source length', () {
      final job = _build(startSec: 10, endSec: 25);
      expect(job.totalDurationMs, 15000);
    });

    test('switches an HDR source to H.265 in normal mode only for the job', () {
      expect(ConversionJobBuilder.normalVideoCodec('h264', _hlg), 'h265');
      expect(ConversionJobBuilder.normalVideoCodec('av1', _hlg), 'av1');
      expect(ConversionJobBuilder.normalVideoCodec('h264', _landscape), 'h264');

      final job = _build(metadata: _hlg);
      expect(job.command, contains('-c:v libx265 '));
      expect(job.command, contains('-pix_fmt yuv420p10le'));
      expect(job.command, isNot(contains('tonemap')));
    });

    test('does not switch the codec for an HDR source in expert mode', () {
      final job = _build(
        metadata: _hlg,
        expertMode: true,
        expert: const ExpertSettings(width: 3840, height: 2160),
      );
      expect(job.command, contains('-c:v libx264 '));
      expect(job.command, contains('tonemap'));
    });

    test('extracts MP3 audio in normal mode', () {
      final job = _build(
        normal: NormalConversionSettings(
          quality: qualityOptions[9],
          videoCodec: 'h264',
          audioOnly: true,
        ),
      );
      expect(job.outputPath, '/cache/conversions/converted_1234.mp3');
      expect(job.defaultFileName, 'converted_Urlaub 2026.mp3');
      expect(job.isAudioOutput, isTrue);
      expect(job.command, contains('-vn -c:a libmp3lame -b:a 192k'));
    });

    test('builds the software fallback only with its own input', () {
      const hardware = ExpertSettings(
        videoCodec: 'h265',
        bitrateMode: 'bitrate',
        hardwareEncoder: true,
        width: 1920,
        height: 1080,
      );
      expect(
        ConversionJobBuilder.usesHardwareEncoder(
          expertMode: true,
          expert: hardware,
          metadata: _landscape,
        ),
        isTrue,
      );
      final withoutFallback = _build(expertMode: true, expert: hardware);
      expect(withoutFallback.command, contains('hevc_mediacodec'));
      expect(withoutFallback.fallbackCommand, isNull);

      final job = _build(
        expertMode: true,
        expert: hardware,
        fallbackInput: '"saf:8.mp4"',
      );
      expect(job.fallbackCommand, startsWith('-i "saf:8.mp4" '));
      expect(job.fallbackCommand, contains('-c:v libx265 '));
    });

    test('never uses the hardware encoder in normal mode', () {
      expect(
        ConversionJobBuilder.usesHardwareEncoder(
          expertMode: false,
          expert: const ExpertSettings(
            videoCodec: 'h265',
            hardwareEncoder: true,
          ),
          metadata: _landscape,
        ),
        isFalse,
      );
    });
  });

  group('ConversionJobBuilder.resolveExpertSettings', () {
    (int, int) dims(ExpertSettings s, VideoMetadata m) {
      final r = ConversionJobBuilder.resolveExpertSettings(s, m);
      return (r.width, r.height);
    }

    test('keeps the original size of every video', () {
      // Gewählt an einem Querformat-Video: absolute Maße 1920×1080.
      const s = ExpertSettings(width: 1920, height: 1080);
      expect(dims(s, _landscape), (1920, 1080));
      expect(dims(s, _portrait), (1080, 1920));
    });

    test('applies a resolution step to the short side of each video', () {
      const s = ExpertSettings(resolutionPreset: 720, width: 1280, height: 720);
      expect(dims(s, _landscape), (1280, 720));
      expect(dims(s, _portrait), (720, 1280));
    });

    test('never upscales a smaller video', () {
      const small = VideoMetadata(durationMs: 1000, width: 640, height: 360);
      const s = ExpertSettings(
        resolutionPreset: 1080,
        width: 1920,
        height: 1080,
      );
      expect(dims(s, small), (640, 360));
    });

    test('fits each video into the chosen aspect ratio', () {
      const s = ExpertSettings(aspectRatio: '9:16', width: 1080, height: 1920);
      expect(dims(s, _landscape), (1080, 1920));
      expect(dims(s, _portrait), (1080, 1920));
    });

    test('treats typed dimensions with the chain as a resolution step', () {
      const s = ExpertSettings(
        resolutionPreset: ExpertSettings.customResolution,
        width: 1280,
        height: 720,
      );
      expect(dims(s, _portrait), (720, 1280));
    });

    test('keeps free dimensions without the chain for every video', () {
      const s = ExpertSettings(
        resolutionPreset: ExpertSettings.customResolution,
        aspectRatio: ExpertSettings.aspectCustom,
        width: 1000,
        height: 1000,
      );
      expect(dims(s, _landscape), (1000, 1000));
      expect(dims(s, _portrait), (1000, 1000));
    });

    test('drops channel layouts the source does not have', () {
      const stereo = ExpertSettings(audioChannels: 2);
      const surround = ExpertSettings(audioChannels: 6);
      expect(
        ConversionJobBuilder.resolveExpertSettings(
          stereo,
          _portrait,
        ).audioChannels,
        0,
      );
      expect(
        ConversionJobBuilder.resolveExpertSettings(
          stereo,
          _landscape,
        ).audioChannels,
        2,
      );
      expect(
        ConversionJobBuilder.resolveExpertSettings(
          surround,
          _landscape,
        ).audioChannels,
        0,
      );
    });
  });
}
