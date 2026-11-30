// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:async';
import 'dart:io';

import 'package:simple_video_converter/services/batch_conversion_controller.dart';

typedef BatchStats = void Function(int timeMs, double speed, int sizeBytes);

/// Spielt FFmpeg und die Plattform nach. Jeder Lauf wartet auf ein Ergebnis
/// aus [finish], damit Tests mitten in einem Video eingreifen können.
class FakeBatchPlatform implements BatchPlatform {
  final Directory dir = Directory.systemTemp.createTempSync('batch_test');
  final commands = <String>[];
  final inputs = <String>[];
  final savedVideos = <String>[];
  final savedAudio = <(String, String)>[];
  final failures = <String>[];
  final events = <String>[];
  final Set<String> unreadable;
  Completer<FfmpegRunResult>? _pending;
  BatchStats? stats;
  bool background = false;
  bool failSave = false;

  FakeBatchPlatform({this.unreadable = const {}});

  bool get isRunning => _pending != null && !_pending!.isCompleted;

  void finish(FfmpegOutcome outcome) {
    final pending = _pending!;
    _pending = null;
    pending.complete(FfmpegRunResult(outcome, 'log'));
  }

  @override
  Future<String> prepareCacheDir() async => dir.path;

  @override
  Future<String> inputArgument(String source) async {
    if (unreadable.contains(source)) throw StateError('weg');
    inputs.add(source);
    return '"saf:${inputs.length}"';
  }

  @override
  Future<FfmpegRunResult> run(String command, BatchStats onStats) {
    commands.add(command);
    stats = onStats;
    _pending = Completer();
    return _pending!.future;
  }

  @override
  Future<void> cancel() async {
    if (isRunning) finish(FfmpegOutcome.cancelled);
  }

  @override
  Future<void> saveVideo(String path) async {
    if (failSave) throw StateError('voll');
    savedVideos.add(path.split('/').last);
  }

  @override
  Future<void> saveToFolder({
    required String folder,
    required String path,
    required String displayName,
    required String mimeType,
  }) async => savedAudio.add((displayName, mimeType));

  @override
  Future<void> deleteDirectory(String path) async {}

  @override
  void reportFailure(String reason, String log) => failures.add(reason);

  @override
  bool get isInBackground => background;

  @override
  Future<void> startNotification(String title) async =>
      events.add('start $title');

  @override
  Future<void> updateNotification(
    int percent,
    String text,
    String title,
  ) async => events.add('update $percent $text $title');

  @override
  Future<void> finishNotification(String title) async =>
      events.add('finish $title');

  @override
  Future<void> stopNotification() async => events.add('stop');
}
