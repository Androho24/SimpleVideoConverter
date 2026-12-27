// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:simple_video_converter/models/video_metadata.dart';
import 'package:simple_video_converter/services/video_loader.dart';

const _uri =
    'content://com.android.externalstorage.documents/document/1234-5678%3Aa.mp4';
const _copy = '/cache/uuid/a.mp4';
const _remuxed = '/cache/remux_x/video.mkv';

const _good = VideoProbe(
  metadata: VideoMetadata(durationMs: 1000, width: 640, height: 360),
);
const _noDuration = VideoProbe(
  metadata: VideoMetadata(durationMs: 0, width: 640, height: 360),
);
const _audioOnly = VideoProbe(
  metadata: VideoMetadata(durationMs: 1000, width: 0, height: 0),
);

void main() {
  late List<String> calls;
  setUp(() => calls = []);

  VideoLoader loader(
    Map<String, VideoProbe> probes, {
    Object? copyError,
    String? remuxed,
  }) => VideoLoader(
    probe: (source) async {
      calls.add('probe $source');
      return probes[source] ?? (throw StateError('Kein saf-Verweis'));
    },
    copyToCache: (source, {onCopyProgress}) async {
      calls.add('copy');
      if (copyError != null) throw copyError;
      onCopyProgress?.call(1);
      return _copy;
    },
    remux: (source) async {
      calls.add('remux $source');
      return remuxed;
    },
    discard: (path) async => calls.add('discard $path'),
  );

  Matcher fails(VideoLoadProblem problem, [Object detail = anything]) =>
      throwsA(
        isA<VideoLoadException>()
            .having((e) => e.problem, 'problem', problem)
            .having((e) => e.detail, 'detail', detail),
      );

  test('reads a good video directly without copying', () async {
    final (source, meta) = await loader({_uri: _good}).load(_uri);
    expect(source, _uri);
    expect(meta.durationMs, 1000);
    expect(calls, ['probe $_uri']);
  });

  test(
    'continues with a cache copy when direct reading finds nothing',
    () async {
      final progress = <double>[];
      final (source, _) = await loader({
        _uri: const VideoProbe.failed('Permission denied'),
        _copy: _good,
      }).load(_uri, onCopyProgress: progress.add);
      expect(source, _copy);
      expect(progress, [1]);
      expect(calls, ['probe $_uri', 'copy', 'probe $_copy']);
    },
  );

  test('also copies when no saf reference is available', () async {
    final (source, _) = await loader({_copy: _good}).load(_uri);
    expect(source, _copy);
  });

  test('reports unreadable with both causes when the copy fails', () async {
    await expectLater(
      loader(
        {_uri: const VideoProbe.failed('ffprobe exit 1')},
        copyError: PlatformException(code: 'copy_failed', message: 'EACCES'),
      ).load(_uri),
      fails(
        VideoLoadProblem.unreadable,
        allOf(contains('ffprobe exit 1'), contains('EACCES')),
      ),
    );
  });

  test('reports missing space instead of a read error', () async {
    await expectLater(
      loader(
        {},
        copyError: PlatformException(code: 'no_space', message: 'ENOSPC'),
      ).load(_uri),
      fails(VideoLoadProblem.noSpace),
    );
  });

  test(
    'reports invalid and drops the copy when it is no video either',
    () async {
      await expectLater(
        loader({
          _uri: const VideoProbe.failed('a'),
          _copy: const VideoProbe.failed('b'),
        }).load(_uri),
        fails(VideoLoadProblem.invalid),
      );
      expect(calls.last, 'discard $_copy');
    },
  );

  test(
    'does not copy readable files without a video or cached files',
    () async {
      await expectLater(
        loader({_uri: _audioOnly}).load(_uri),
        fails(VideoLoadProblem.invalid),
      );
      await expectLater(
        loader({_copy: const VideoProbe.failed('x')}).load(_copy),
        fails(VideoLoadProblem.invalid),
      );
      expect(calls, isNot(contains('copy')));
    },
  );

  test('remuxes a video without duration', () async {
    final (source, _) = await loader({
      _uri: _noDuration,
      _remuxed: _good,
    }, remuxed: _remuxed).load(_uri);
    expect(source, _remuxed);
    expect(calls, ['probe $_uri', 'remux $_uri', 'probe $_remuxed']);
  });

  test('drops the cache copy once it was remuxed', () async {
    final (source, _) = await loader({
      _copy: _noDuration,
      _remuxed: _good,
    }, remuxed: _remuxed).load(_uri);
    expect(source, _remuxed);
    expect(calls, contains('discard $_copy'));
    expect(calls, isNot(contains('discard $_remuxed')));
  });

  test('waits for the startup cleanup before writing to the cache', () async {
    var cleaned = false;
    final cleanup = Future<void>.delayed(
      const Duration(milliseconds: 10),
      () => cleaned = true,
    );
    final target = VideoLoader(
      probe: (source) async =>
          source == _uri ? const VideoProbe.failed('') : _good,
      copyToCache: (source, {onCopyProgress}) async {
        expect(cleaned, isTrue);
        return _copy;
      },
    );
    await target.load(_uri, cacheReady: cleanup);
  });

  test('other platform errors do not blame the storage', () {
    final error = VideoLoadException.fromPlatform(
      PlatformException(code: 'no_picker'),
    );
    expect(error.problem, VideoLoadProblem.invalid);
  });

  group('VideoLoader.frameRotation', () {
    test('reads the display matrix of the first frame', () {
      // Ausgabe von FFprobe auf Android für ein hochkant gefilmtes Video.
      const json =
          '{ "frames": [ { "side_data_list": [ { "rotation": 90 }, { } ] } ] }';
      expect(VideoLoader.frameRotation(json), 90);
      expect(VideoLoader.frameRotation(json.replaceAll('90', '-90')), 270);
    });

    test('is 0 without side data or output', () {
      expect(VideoLoader.frameRotation('{ "frames": [ { } ] }'), 0);
      expect(VideoLoader.frameRotation('{ "frames": [ ] }'), 0);
      expect(VideoLoader.frameRotation(''), 0);
    });
  });
}
