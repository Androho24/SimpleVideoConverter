// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoPreview extends StatefulWidget {
  final VideoPlayerController controller;
  final double trimStart;
  final double trimEnd;

  const VideoPreview({
    super.key,
    required this.controller,
    required this.trimStart,
    required this.trimEnd,
  });

  @override
  State<VideoPreview> createState() => _VideoPreviewState();
}

class _VideoPreviewState extends State<VideoPreview> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onControllerUpdate);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onControllerUpdate);
    super.dispose();
  }

  void _onControllerUpdate() {
    _keepInsideTrimRange();
    setState(() {});
  }

  /// Läuft gerade ein Rücksprung? Bis der Seek durch ist, melden die
  /// 100-ms-Positionsabfragen noch die alte Position hinter dem Ende —
  /// ohne Sperre folgte darauf ein Seek pro Meldung.
  bool _wrapping = false;

  /// Abtastung um den Start herum: ExoPlayer meldet direkt nach einem Seek
  /// auf den Start teils ein paar Millisekunden davor.
  static const int _startToleranceMs = 250;

  /// Spielt nur den gewählten Bereich in Schleife: Am Ende (oder wenn die
  /// Wiedergabe vor dem Start steht, etwa nach dem Looping des ganzen Videos
  /// zurück auf 0) geht es zurück zum Start. So sieht man vor dem Konvertieren,
  /// ob beide Schnittpunkte sitzen.
  void _keepInsideTrimRange() {
    final controller = widget.controller;
    final value = controller.value;
    if (_wrapping || !value.isInitialized || !value.isPlaying) return;
    final totalMs = value.duration.inMilliseconds;
    if (totalMs <= 0) return;
    final startMs = (widget.trimStart * totalMs).round();
    final endMs = (widget.trimEnd * totalMs).round();
    final posMs = value.position.inMilliseconds;
    if (posMs < endMs && posMs >= startMs - _startToleranceMs) return;
    _wrapping = true;
    controller.seekTo(Duration(milliseconds: startMs)).whenComplete(() {
      _wrapping = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    return Column(
      children: [
        AspectRatio(
          aspectRatio: controller.value.aspectRatio,
          child: VideoPlayer(controller),
        ),
        const SizedBox(height: 4),
        // Wiedergabe-Knöpfe bleiben in jeder Sprache links → rechts, sonst
        // stünde „10 s vor“ auf Arabisch links neben „10 s zurück“.
        Row(
          textDirection: TextDirection.ltr,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.replay_10),
              onPressed: () {
                final totalMs = controller.value.duration.inMilliseconds;
                final minMs = (widget.trimStart * totalMs).toInt();
                final pos =
                    controller.value.position - const Duration(seconds: 10);
                final clamped = pos.inMilliseconds < minMs
                    ? Duration(milliseconds: minMs)
                    : pos;
                controller.seekTo(clamped);
              },
            ),
            IconButton(
              icon: Icon(
                controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
              ),
              onPressed: () {
                controller.value.isPlaying
                    ? controller.pause()
                    : controller.play();
              },
            ),
            IconButton(
              icon: const Icon(Icons.forward_10),
              onPressed: () {
                final totalMs = controller.value.duration.inMilliseconds;
                final maxMs = (widget.trimEnd * totalMs).toInt();
                final pos =
                    controller.value.position + const Duration(seconds: 10);
                final clamped = pos.inMilliseconds > maxMs
                    ? Duration(milliseconds: maxMs)
                    : pos;
                controller.seekTo(clamped);
              },
            ),
          ],
        ),
      ],
    );
  }
}
