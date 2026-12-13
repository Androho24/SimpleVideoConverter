// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter_test/flutter_test.dart';
import 'package:simple_video_converter/services/trim_range.dart';

void main() {
  const duration = 60000; // 1 Minute

  TrimRange ms(int start, int end) =>
      TrimRange(start / duration, end / duration);

  group('format', () {
    test('shows tenths and minutes for videos under an hour', () {
      expect(TrimRange.format(0, durationMs: duration), '0:00.0');
      expect(TrimRange.format(12345, durationMs: duration), '0:12.3');
      expect(TrimRange.format(754900, durationMs: 1800000), '12:34.9');
    });

    test('truncates tenths instead of rounding up to a full second', () {
      expect(TrimRange.format(59960, durationMs: duration), '0:59.9');
    });

    test('adds hours once the video is an hour long', () {
      expect(TrimRange.format(3723400, durationMs: 4000000), '1:02:03.4');
      expect(TrimRange.format(5000, durationMs: 3600000), '0:00:05.0');
    });

    test('uses the given decimal separator', () {
      expect(
        TrimRange.format(12345, durationMs: duration, decimalSeparator: ','),
        '0:12,3',
      );
    });

    test('clamps negative values to zero', () {
      expect(TrimRange.format(-20, durationMs: duration), '0:00.0');
    });
  });

  group('nudge', () {
    test('moves the start by whole steps without float drift', () {
      var range = ms(12300, 50000);
      for (var i = 0; i < 7; i++) {
        range = range.nudgeStart(TrimRange.nudgeStepMs, duration);
      }
      expect(range.startMs(duration), 13000);
      expect(range.endMs(duration), 50000);
    });

    test('keeps the start at least minLength before the end', () {
      final range = ms(49950, 50000).nudgeStart(100, duration);
      expect(range.startMs(duration), 50000 - TrimRange.minLengthMs);
      expect(range.endMs(duration), 50000);
    });

    test('does not move the start below zero or the end past the video', () {
      expect(ms(50, 50000).nudgeStart(-100, duration).startMs(duration), 0);
      expect(ms(0, 59950).nudgeEnd(100, duration).endMs(duration), duration);
    });

    test('keeps the end at least minLength after the start', () {
      final range = ms(10000, 10150).nudgeEnd(-100, duration);
      expect(range.endMs(duration), 10000 + TrimRange.minLengthMs);
      expect(range.startMs(duration), 10000);
    });
  });

  group('set at position', () {
    test('start inside the range keeps the end', () {
      final range = ms(0, 50000).withStartAt(12345, duration);
      expect(range.startMs(duration), 12345);
      expect(range.endMs(duration), 50000);
    });

    test('start behind the end opens a new range to the video end', () {
      final range = ms(0, 20000).withStartAt(30000, duration);
      expect(range.startMs(duration), 30000);
      expect(range.endMs(duration), duration);
    });

    test('start at the very end leaves a minimal range', () {
      final range = ms(0, duration).withStartAt(duration, duration);
      expect(range.startMs(duration), duration - TrimRange.minLengthMs);
      expect(range.endMs(duration), duration);
    });

    test('end inside the range keeps the start', () {
      final range = ms(10000, duration).withEndAt(45000, duration);
      expect(range.startMs(duration), 10000);
      expect(range.endMs(duration), 45000);
    });

    test('end before the start opens a new range from the beginning', () {
      final range = ms(30000, duration).withEndAt(20000, duration);
      expect(range.startMs(duration), 0);
      expect(range.endMs(duration), 20000);
    });

    test('end at zero leaves a minimal range', () {
      final range = ms(0, duration).withEndAt(0, duration);
      expect(range.startMs(duration), 0);
      expect(range.endMs(duration), TrimRange.minLengthMs);
    });
  });

  test('leaves ranges of videos shorter than minLength untouched', () {
    const tiny = TrimRange(0, 1);
    expect(tiny.nudgeStart(100, 80), tiny);
    expect(tiny.withEndAt(10, 80), tiny);
  });
}
