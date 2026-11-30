// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter_test/flutter_test.dart';
import 'package:simple_video_converter/services/ad_refresh_schedule.dart';

void main() {
  test('refreshes after the given number of visible seconds', () {
    final schedule = AdRefreshSchedule(afterSeconds: 3);
    expect(schedule.tick(visible: true), isFalse);
    expect(schedule.tick(visible: true), isFalse);
    expect(schedule.tick(visible: true), isTrue);
  });

  test('time in the background or under a dialog does not count', () {
    final schedule = AdRefreshSchedule(afterSeconds: 2);
    expect(schedule.tick(visible: true), isFalse);
    for (var i = 0; i < 100; i++) {
      expect(schedule.tick(visible: false), isFalse);
    }
    expect(schedule.visibleSeconds, 1);
    expect(schedule.tick(visible: true), isTrue);
  });

  test('starts over after each load attempt', () {
    final schedule = AdRefreshSchedule(afterSeconds: 2);
    schedule.tick(visible: true);
    schedule.tick(visible: true);
    schedule.reset();
    expect(schedule.tick(visible: true), isFalse);
    expect(schedule.tick(visible: true), isTrue);
  });
}
