// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit_config.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:simple_video_converter/models/audio_track.dart';
import 'package:simple_video_converter/models/burn_in_subtitle.dart';
import 'package:simple_video_converter/models/expert_settings.dart';
import 'package:simple_video_converter/models/quality_option.dart';
import 'package:simple_video_converter/models/video_metadata.dart';
import 'package:simple_video_converter/services/conversion_job_builder.dart';
import 'package:simple_video_converter/services/expert_settings_adapter.dart';
import 'package:simple_video_converter/services/ffmpeg_codec_options.dart';
import 'package:simple_video_converter/services/output_size_estimator.dart';
import 'package:simple_video_converter/services/stream_copy.dart';

const _german = AudioTrack(
  codec: 'aac',
  channels: 2,
  bitrateBps: 128000,
  language: 'ger',
);
const _english = AudioTrack(
  codec: 'ac3',
  channels: 6,
  bitrateBps: 384000,
  language: 'eng',
);
const _englishDefault = AudioTrack(
  codec: 'ac3',
  channels: 6,
  bitrateBps: 384000,
  language: 'eng',
  isDefault: true,
);
const _all = VideoMetadata.allAudioTracks;

VideoMetadata _meta(
  List<AudioTrack> tracks, {
  int? selection,
  int? textSubtitleTrack,
}) => VideoMetadata(
  durationMs: 60000,
  width: 1920,
  height: 1080,
  audioChannels: tracks.first.channels,
  audioTracks: tracks,
  textSubtitleTrack: textSubtitleTrack,
  videoCodec: 'h264',
  audioCodec: tracks.first.codec,
  videoBitrateBps: 8000000,
  audioBitrateBps: tracks.first.bitrateBps,
).withAudioTrack(selection);

String _command(
  VideoMetadata metadata, {
  ExpertSettings? expert,
  bool audioOnly = false,
  BurnInSubtitle? subtitle,
  String? trackSubtitlePath,
}) => ConversionJobBuilder.build(
  metadata: metadata,
  expertMode: expert != null,
  expert: expert ?? const ExpertSettings(),
  normal: NormalConversionSettings(
    quality: qualityOptions[9],
    videoCodec: 'h264',
    audioOnly: audioOnly,
  ),
  input: '"in.mkv"',
  outputDir: '/cache',
  baseName: 'video',
  convertedPrefix: 'converted_',
  startSec: 0,
  endSec: 60,
  timestampMs: 1,
  subtitle: subtitle,
  trackSubtitlePath: trackSubtitlePath,
).command;

List<String> _maps(String command) {
  final arguments = FFmpegKitConfig.parseArguments(command);
  return [
    for (var i = 0; i < arguments.length - 1; i++)
      if (arguments[i] == '-map') arguments[i + 1],
  ];
}

void main() {
  group('AudioTrack.fromProbe', () {
    test('reads codec, channels, language, title and default flag', () {
      final track = AudioTrack.fromProbe({
        'codec_name': 'ac3',
        'channels': 6,
        'bit_rate': '384000',
        'tags': {'language': 'ENG', 'title': 'Commentary'},
        'disposition': {'default': 1},
      });
      expect(track.codec, 'ac3');
      expect(track.channels, 6);
      expect(track.bitrateBps, 384000);
      expect(track.language, 'eng');
      expect(track.title, 'Commentary');
      expect(track.isDefault, isTrue);
    });

    test('treats an undetermined language as missing', () {
      expect(
        AudioTrack.fromProbe({
          'tags': {'language': 'und'},
        }).language,
        isNull,
      );
      expect(AudioTrack.fromProbe(const {}).language, isNull);
    });
  });

  group('withAudioTrack', () {
    test('takes the default track, otherwise the first', () {
      final flagged = _meta([_german, _englishDefault]);
      expect(flagged.selectedAudioTrack, 1);
      expect((flagged.audioCodec, flagged.audioChannels), ('ac3', 6));
      // Nicht die mit den meisten Kanälen, wie FFmpeg es täte.
      expect(_meta([_german, _english]).selectedAudioTrack, 0);
      expect(_meta([_german, _english], selection: 7).selectedAudioTrack, 0);
    });

    test('keeps the object when nothing changes', () {
      final meta = _meta([_german, _english]);
      expect(identical(meta.withAudioTrack(0), meta), isTrue);
      expect(identical(meta.withAudioTrack(null), meta), isTrue);
      const single = VideoMetadata(
        durationMs: 1,
        width: 1,
        height: 1,
        audioTracks: [_german],
      );
      expect(identical(single.withAudioTrack(_all), single), isTrue);
      expect(single.keepsAllAudioTracks, isFalse);
    });

    test('all tracks use the smallest channel count and every codec', () {
      final meta = _meta([_english, _german], selection: _all);
      expect(meta.keepsAllAudioTracks, isTrue);
      expect(meta.audioChannels, 2);
      expect(meta.outputAudioCodecs, {'aac', 'ac3'});
      expect(meta.forAudioOnly.selectedAudioTrack, 0);
      expect(meta.forAudioOnly.audioChannels, 6);
    });
  });

  group('command', () {
    test('a single track leaves the choice to FFmpeg', () {
      final meta = _meta([_german], textSubtitleTrack: 0);
      expect(_maps(_command(meta)), isEmpty);
      expect(_maps(_command(meta, audioOnly: true)), isEmpty);
      expect(_maps(_command(meta, expert: const ExpertSettings())), isEmpty);
    });

    test('every branch maps the chosen track', () {
      final meta = _meta([_german, _english], selection: 1);
      const maps = ['0:V:0', '0:a:1?'];
      expect(_maps(_command(meta)), maps);
      expect(_maps(_command(meta, audioOnly: true)), ['0:a:1']);
      expect(_maps(_command(meta, expert: const ExpertSettings())), maps);
      expect(
        _maps(
          _command(
            meta,
            expert: const ExpertSettings(copyVideo: true, copyAudio: true),
          ),
        ),
        maps,
      );
      expect(
        _maps(_command(meta, expert: const ExpertSettings(audioOnly: true))),
        ['0:a:1'],
      );
      const subtitle = BurnInSubtitle(
        path: '/a.srt',
        displayName: 'a.srt',
        format: SubtitleFormat.srt,
      );
      expect(
        _maps(
          _command(
            meta,
            expert: const ExpertSettings(subtitleMode: SubtitleMode.track),
            subtitle: subtitle,
            trackSubtitlePath: '/b.srt',
          ),
        ),
        [...maps, '1:0'],
      );
    });

    test('all tracks are mapped, but audio only keeps the default one', () {
      final meta = _meta([_german, _englishDefault], selection: _all);
      expect(_maps(_command(meta)), ['0:V:0', '0:a']);
      expect(_maps(_command(meta, audioOnly: true)), ['0:a:1']);
      expect(
        _maps(_command(meta, expert: const ExpertSettings(audioOnly: true))),
        ['0:a:1'],
      );
    });

    test('the source subtitle survives only where FFmpeg kept it before', () {
      final meta = _meta([_german, _english], textSubtitleTrack: 1);
      List<String> maps(String container, String video, String audio) => _maps(
        _command(
          meta,
          expert: ExpertSettings(
            container: container,
            videoCodec: video,
            audioCodec: audio,
          ),
        ),
      );
      expect(maps('mkv', 'h264', 'aac'), ['0:V:0', '0:a:0?', '0:s:1']);
      expect(maps('webm', 'vp9', 'opus'), ['0:V:0', '0:a:0?', '0:s:1']);
      expect(maps('mp4', 'h264', 'aac'), ['0:V:0', '0:a:0?']);
      expect(FfmpegCodecOptions.isTextSubtitle('subrip'), isTrue);
      expect(FfmpegCodecOptions.isTextSubtitle('hdmv_pgs_subtitle'), isFalse);
    });

    test('Opus gets a channel layout it accepts for surround only', () {
      const opus = ExpertSettings(audioCodec: 'opus', container: 'mkv');
      String command(int? selection, [ExpertSettings expert = opus]) =>
          _command(
            _meta([_german, _english], selection: selection),
            expert: expert,
          );
      expect(command(0), isNot(contains('aformat')));
      expect(command(1), contains('-af aformat=channel_layouts=mono|'));
      expect(command(_all), contains('-af aformat=channel_layouts=mono|'));
      expect(
        command(1, opus.copyWith(audioChannels: 2)),
        isNot(contains('aformat')),
      );
      expect(
        command(1, opus.copyWith(audioCodec: 'aac')),
        isNot(contains('aformat')),
      );
    });
  });

  test('copying all tracks needs a format that holds every codec', () {
    final meta = _meta([
      _german,
      const AudioTrack(codec: 'dts', channels: 6),
    ], selection: _all);
    expect(StreamCopy.canCopyAudio(meta, 'mp4'), isFalse);
    expect(StreamCopy.canCopyAudio(meta.withAudioTrack(0), 'mp4'), isTrue);
    expect(
      StreamCopy.canCopyAudio(
        _meta([_german, _english], selection: _all),
        'mp4',
      ),
      isTrue,
    );
  });

  test('changing the track drops audio options it cannot offer', () {
    const surround = ExpertSettings(
      audioCodec: 'ac3',
      audioBitrate: 384,
      audioChannels: 6,
    );
    final meta = _meta([_german, _english], selection: 1);
    expect(ExpertSettingsAdapter.fitAudio(surround, meta).audioCodec, 'ac3');
    final fitted = ExpertSettingsAdapter.fitAudio(
      surround,
      meta.withAudioTrack(0),
    );
    expect((fitted.audioCodec, fitted.audioChannels), ('aac', 0));
  });

  test('the estimate counts every kept track', () {
    double megabytes(int? selection, ExpertSettings settings) =>
        OutputSizeEstimator.estimateExpertMegabytes(
          durationSeconds: 60,
          metadata: _meta([_german, _english], selection: selection),
          settings: settings,
        );
    double audio(int kbps) => kbps * 1000 / 8 * 60 * 1.02 / (1024 * 1024);

    const encode = ExpertSettings();
    expect(
      megabytes(_all, encode) - megabytes(0, encode),
      closeTo(audio(128), 1e-9),
    );
    const copy = ExpertSettings(copyAudio: true);
    expect(
      megabytes(_all, copy) - megabytes(0, copy),
      closeTo(audio(384), 1e-9),
    );
    // „Nur Audio“ schreibt trotz „Alle“ nur eine Spur.
    const audioOnly = ExpertSettings(audioOnly: true);
    expect(megabytes(_all, audioOnly), megabytes(0, audioOnly));
  });
}
