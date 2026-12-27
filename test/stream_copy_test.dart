// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit_config.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:simple_video_converter/models/batch_video.dart';
import 'package:simple_video_converter/models/burn_in_subtitle.dart';
import 'package:simple_video_converter/models/expert_preset.dart';
import 'package:simple_video_converter/models/expert_settings.dart';
import 'package:simple_video_converter/models/quality_option.dart';
import 'package:simple_video_converter/models/video_metadata.dart';
import 'package:simple_video_converter/services/batch_planner.dart';
import 'package:simple_video_converter/services/conversion_job_builder.dart';
import 'package:simple_video_converter/services/expert_settings_adapter.dart';
import 'package:simple_video_converter/services/keyframe_finder.dart';
import 'package:simple_video_converter/services/output_size_estimator.dart';
import 'package:simple_video_converter/services/stream_copy.dart';

VideoMetadata _meta({
  String? video = 'h264',
  String? audio = 'aac',
  bool rotated = false,
  bool hasAudio = true,
}) => VideoMetadata(
  durationMs: 60000,
  width: 1920,
  height: 1080,
  audioChannels: 2,
  hasAudio: hasAudio,
  videoCodec: video,
  audioCodec: hasAudio ? audio : null,
  videoBitrateBps: 8000000,
  audioBitrateBps: 192000,
  isRotated: rotated,
);

const _both = ExpertSettings(copyVideo: true, copyAudio: true);

String _command(
  ExpertSettings expert, {
  VideoMetadata? metadata,
  double startSec = 0,
  bool startsAtKeyframe = false,
  BurnInSubtitle? subtitle,
  String? trackSubtitlePath,
}) => _job(
  expert,
  metadata: metadata,
  startSec: startSec,
  startsAtKeyframe: startsAtKeyframe,
  subtitle: subtitle,
  trackSubtitlePath: trackSubtitlePath,
).command;

ConversionJob _job(
  ExpertSettings expert, {
  VideoMetadata? metadata,
  double startSec = 0,
  bool startsAtKeyframe = false,
  BurnInSubtitle? subtitle,
  String? trackSubtitlePath,
}) => ConversionJobBuilder.build(
  metadata: metadata ?? _meta(),
  expertMode: true,
  expert: expert,
  normal: NormalConversionSettings(
    quality: qualityOptions.first,
    videoCodec: 'h264',
  ),
  input: '"in.mp4"',
  outputDir: '/out',
  baseName: 'clip',
  convertedPrefix: 'converted_',
  startSec: startSec,
  endSec: 60,
  timestampMs: 1,
  subtitle: subtitle,
  trackSubtitlePath: trackSubtitlePath,
  startsAtKeyframe: startsAtKeyframe,
);

void main() {
  group('StreamCopy containers', () {
    test('accept only the codecs they can hold', () {
      final h264 = _meta();
      expect(StreamCopy.canCopyVideo(h264, 'mp4'), isTrue);
      expect(StreamCopy.canCopyVideo(h264, 'webm'), isFalse);
      expect(StreamCopy.canCopyVideo(_meta(video: 'vp9'), 'mov'), isFalse);
      expect(StreamCopy.canCopyAudio(_meta(audio: 'opus'), 'webm'), isTrue);
      expect(StreamCopy.canCopyAudio(_meta(audio: 'opus'), 'avi'), isFalse);
      expect(StreamCopy.isVideoCopyable(_meta(video: null)), isFalse);
    });

    test('without rotation support are not used for rotated videos', () {
      final rotated = _meta(rotated: true);
      expect(StreamCopy.canCopyVideo(rotated, 'mp4'), isTrue);
      expect(StreamCopy.canCopyVideo(rotated, 'mkv'), isTrue);
      expect(StreamCopy.canCopyVideo(rotated, 'ts'), isFalse);
    });
  });

  group('StreamCopy.fit', () {
    test('keeps a container that takes the copied streams', () {
      final fitted = StreamCopy.fit(_both.copyWith(container: 'ts'), [_meta()]);
      expect(fitted.container, 'ts');
      expect(fitted.copyVideo, isTrue);
      expect(fitted.copyAudio, isTrue);
    });

    test('changes a container that does not', () {
      final fitted = StreamCopy.fit(_both, [
        _meta(video: 'vp8', audio: 'vorbis'),
      ]);
      expect(fitted.container, 'mkv');
    });

    test('adapts the encoded audio codec to the copied video', () {
      // Gedrehtes VP9 passt nur in MP4 und MKV, MP3 kodiert die App nur in MKV.
      final fitted = StreamCopy.fit(
        const ExpertSettings(
          copyVideo: true,
          audioCodec: 'mp3',
          container: 'mp4',
        ),
        [_meta(video: 'vp9', rotated: true)],
      );
      expect(fitted.container, 'mkv');
      expect(fitted.audioCodec, 'mp3');
    });

    test('drops streams that cannot be copied', () {
      final fitted = StreamCopy.fit(_both, [
        _meta(video: 'wmv3', hasAudio: false),
      ]);
      expect(fitted.copyVideo, isFalse);
      expect(fitted.copyAudio, isFalse);
      expect(fitted.container, 'mp4');
    });

    test('keeps audio-only copying only for codecs with a file type', () {
      final audioOnly = _both.copyWith(audioOnly: true);
      expect(StreamCopy.fit(audioOnly, [_meta()]).copyAudio, isTrue);
      expect(
        StreamCopy.fit(audioOnly, [_meta(audio: 'pcm_s16le')]).copyAudio,
        isFalse,
      );
    });

    test('behaves as before when nothing is copied', () {
      const settings = ExpertSettings(videoCodec: 'vp9', audioCodec: 'opus');
      expect(StreamCopy.fit(settings, const []).container, 'webm');
    });
  });

  group('StreamCopy.resolve', () {
    test('re-encodes a stream the container cannot hold', () {
      final resolved = StreamCopy.resolve(
        _both.copyWith(container: 'webm'),
        _meta(audio: 'opus'),
      );
      expect(resolved.copyVideo, isFalse);
      expect(resolved.videoCodec, 'vp9');
      expect(resolved.copyAudio, isTrue);
    });

    test('lets silent win over copying', () {
      final resolved = StreamCopy.resolve(
        _both.copyWith(audioBitrate: 0),
        _meta(),
      );
      expect(resolved.copyVideo, isTrue);
      expect(resolved.copyAudio, isFalse);
    });

    test('leaves settings without copying alone', () {
      const settings = ExpertSettings(container: 'avi');
      expect(StreamCopy.resolve(settings, _meta()), same(settings));
    });
  });

  group('copy command', () {
    test('copies both streams without any video option', () {
      final command = _command(
        _both.copyWith(resolutionPreset: 720, width: 1280, height: 720),
      );
      expect(
        command,
        '-ss 0.0 -to 60.0 -i "in.mp4" -map 0:V:0 -map 0:a:0? '
        '-c:v copy -c:a copy -y "/out/clip.mp4"',
      );
    });

    test('starts just before the keyframe and drops earlier packets', () {
      final arguments = FFmpegKitConfig.parseArguments(
        _command(_both, startSec: 10, startsAtKeyframe: true),
      );
      expect(arguments.take(2), ['-ss', '9.999']);
      expect(arguments, containsAllInOrder(['-copypriorss', '0']));
    });

    test('lets FFmpeg choose the start without a known keyframe', () {
      final command = _command(_both, startSec: 12);
      expect(command, startsWith('-ss 12.0 '));
      expect(command, isNot(contains('copypriorss')));
    });

    test('cuts exactly when only the audio is copied', () {
      final command = _command(
        const ExpertSettings(copyAudio: true),
        startSec: 12,
        startsAtKeyframe: true,
      );
      expect(command, startsWith('-ss 12.0 '));
      expect(command, contains('-map 0:V:0 -map 0:a:0? '));
      expect(command, contains('-c:v libx264 '));
      expect(command, contains('-c:a copy '));
      expect(command, isNot(contains('copypriorss')));
    });

    test('tags copied H.265 for Apple players', () {
      expect(
        _command(_both, metadata: _meta(video: 'hevc')),
        contains('-c:v copy -tag:v hvc1 '),
      );
      expect(
        _command(
          _both.copyWith(container: 'mkv'),
          metadata: _meta(video: 'hevc'),
        ),
        isNot(contains('-tag:v')),
      );
    });

    test('adds subtitles as a track with a single stream mapping', () {
      final command = _command(
        _both,
        subtitle: const BurnInSubtitle(
          path: '/cache/a.srt',
          displayName: 'a.srt',
          format: SubtitleFormat.srt,
        ),
        trackSubtitlePath: '/cache/a_track.srt',
      );
      expect('-map 0:V:0'.allMatches(command), hasLength(1));
      expect(command, contains('-c:s mov_text'));
      expect(command, contains('-c:v copy'));
      expect(command, isNot(contains('-vf')));
    });

    test('names an audio-only copy after the source codec', () {
      final job = _job(
        _both.copyWith(audioOnly: true, audioCodec: 'mp3'),
        metadata: _meta(audio: 'flac'),
      );
      expect(job.outputPath, endsWith('.flac'));
      expect(job.isAudioOutput, isTrue);
      expect(job.command, contains('-vn -map 0:a:0 -c:a copy '));
      expect(BatchPlanner.audioMimeType(job.outputPath), 'audio/flac');
    });

    test('never uses the hardware encoder', () {
      expect(
        ConversionJobBuilder.usesHardwareEncoder(
          expertMode: true,
          expert: _both.copyWith(videoCodec: 'h265', hardwareEncoder: true),
          metadata: _meta(),
        ),
        isFalse,
      );
    });
  });

  test('estimates a copy from the source bitrates', () {
    final megabytes = OutputSizeEstimator.estimateExpertMegabytes(
      durationSeconds: 60,
      metadata: _meta(),
      settings: _both,
    );
    expect(megabytes, closeTo(8.192e6 / 8 * 60 * 1.02 / 1048576, 0.01));
  });

  group('batch', () {
    test('stays copyable when only some videos are', () {
      final videos = [
        BatchVideo(
          source: 'a',
          metadata: _meta(video: 'wmv3'),
        ),
        BatchVideo(
          source: 'b',
          metadata: _meta(video: 'hevc'),
        ),
      ];
      final representative = BatchPlanner.representativeMetadata(videos);
      expect(representative.videoCodec, 'hevc');
      expect(representative.audioCodec, 'aac');
      expect(
        BatchPlanner.reencodedCount([
          for (final v in videos) v.metadata,
        ], _both),
        1,
      );
    });

    test('does not count videos without audio as re-encoded', () {
      expect(BatchPlanner.reencodedCount([_meta(hasAudio: false)], _both), 0);
    });
  });

  group('presets', () {
    test('keep copying and its container', () {
      final settings = _both.copyWith(container: 'webm');
      final restored = ExpertPreset.settingsFromJson(
        ExpertPreset.settingsToJson(settings),
      );
      expect(restored.copyVideo, isTrue);
      expect(restored.copyAudio, isTrue);
      expect(restored.container, 'webm');
      expect(ExpertPreset.suggestName(settings), 'Original · WebM');
    });

    test('from older versions do not copy', () {
      final restored = ExpertPreset.settingsFromJson(const {});
      expect(restored.copyVideo, isFalse);
      expect(restored.copyAudio, isFalse);
    });

    test('are not modified by falling back to encoding', () {
      final metadata = _meta(video: 'wmv3');
      final applied = ExpertSettingsAdapter.apply(
        _both,
        current: const ExpertSettings(),
        metadata: metadata,
        hardwareEncoderAvailable: false,
      );
      expect(applied.copyVideo, isFalse);
      expect(applied.copyAudio, isTrue);
      expect(
        ExpertSettingsAdapter.isModified(
          applied,
          template: _both,
          metadata: metadata,
          hardwareEncoderAvailable: false,
        ),
        isFalse,
      );
    });
  });

  test('burning in is impossible while copying the video', () {
    const subtitle = BurnInSubtitle(
      path: 'a',
      displayName: 'a',
      format: SubtitleFormat.srt,
    );
    final mp4 = _both.copyWith(burnInSubtitle: subtitle);
    expect(mp4.effectiveSubtitleMode, SubtitleMode.track);
    expect(mp4.subtitleBlockedByCopy, isFalse);
    expect(mp4.copyWith(container: 'ts').subtitleBlockedByCopy, isTrue);
  });

  group('KeyframeFinder.lastKeyframe', () {
    test('takes the last keyframe up to the limit', () {
      const output = '5.005000,K__\r\n7.000000,___\r\n10.010000,K__\n15.0,K__';
      expect(KeyframeFinder.lastKeyframe(output, limitSec: 12), 10.01);
      expect(KeyframeFinder.lastKeyframe(output, limitSec: 10.01), 10.01);
    });

    test('ignores other packets and broken lines', () {
      expect(
        KeyframeFinder.lastKeyframe('11.9,___\nN/A,K__\n\nx', limitSec: 12),
        isNull,
      );
    });
  });
}
