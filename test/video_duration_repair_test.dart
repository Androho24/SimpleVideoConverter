// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit_config.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:simple_video_converter/services/video_duration_repair.dart';

void main() {
  test('remux command copies video and optional audio without re-encoding', () {
    final arguments = FFmpegKitConfig.parseArguments(
      VideoDurationRepair.command(
        inputArg: '"/data/cache/abc/Aufnahme 1.webm"',
        outputPath: '/data/cache/remux_x/video.mkv',
      ),
    );
    expect(arguments, [
      '-y',
      '-i',
      '/data/cache/abc/Aufnahme 1.webm',
      '-map',
      '0:v:0',
      '-map',
      '0:a?',
      '-c',
      'copy',
      '-f',
      'matroska',
      '/data/cache/remux_x/video.mkv',
    ]);
  });
}
