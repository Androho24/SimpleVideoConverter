// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import '../services/output_file_name.dart';
import 'video_metadata.dart';

/// Ein Video einer Batch-Konvertierung, bereits per FFprobe gelesen.
class BatchVideo {
  /// `content://`-URI oder Pfad der Kopie im Cache, siehe `VideoSource`.
  final String source;
  final String? displayName;

  /// MediaStore-Verweis für „Originale löschen“, sonst null.
  final String? trashUri;
  final VideoMetadata metadata;

  const BatchVideo({
    required this.source,
    required this.metadata,
    this.displayName,
    this.trashUri,
  });

  /// Mit anderer Tonspur, siehe [VideoMetadata.withAudioTrack].
  BatchVideo withAudioTrack(int? selection) => BatchVideo(
    source: source,
    displayName: displayName,
    trashUri: trashUri,
    metadata: metadata.withAudioTrack(selection),
  );

  /// Name für Anzeige und Ausgabedatei.
  String get label => displayName ?? source.split('/').last;

  String get baseName => OutputFileName.baseName(displayName ?? source);
}
