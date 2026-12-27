// Copyright (C) 2026 Androho Software info@androho.com
// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:math';

import '../models/burn_in_subtitle.dart';
import '../models/video_metadata.dart';
import 'media_format_compatibility.dart';

class FfmpegCodecOptions {
  const FfmpegCodecOptions._();

  /// [hardware] wählt für H.265 den MediaCodec-Encoder des Geräts. Ob er für
  /// einen Auftrag greifen darf, entscheidet [usesHardwareEncoder].
  static String videoEncoder(String codec, {bool hardware = false}) =>
      switch (codec) {
        MediaFormatCompatibility.videoCodecH265 when hardware =>
          'hevc_mediacodec',
        MediaFormatCompatibility.videoCodecH265 => 'libx265',
        MediaFormatCompatibility.videoCodecVp9 => 'libvpx-vp9',
        MediaFormatCompatibility.videoCodecAv1 => 'libaom-av1',
        MediaFormatCompatibility.videoCodecXvid => 'libxvid',
        _ => 'libx264',
      };

  static String audioEncoder(String codec) => switch (codec) {
    MediaFormatCompatibility.audioCodecMp3 => 'libmp3lame',
    MediaFormatCompatibility.audioCodecOpus => 'libopus',
    MediaFormatCompatibility.audioCodecVorbis => 'libvorbis',
    MediaFormatCompatibility.audioCodecAc3 => 'ac3',
    _ => 'aac',
  };

  static String audioOnlyExtension(String codec) => switch (codec) {
    MediaFormatCompatibility.audioCodecAac => 'm4a',
    MediaFormatCompatibility.audioCodecMp3 => 'mp3',
    MediaFormatCompatibility.audioCodecOpus => 'opus',
    MediaFormatCompatibility.audioCodecVorbis => 'ogg',
    MediaFormatCompatibility.audioCodecAc3 => 'ac3',
    _ => 'm4a',
  };

  /// Kann [codec] eine HDR-Quelle als HDR ausgeben?
  ///
  /// HDR braucht 10 Bit. H.264 kann das zwar als High 10, aber Androids
  /// HDR-Pipeline und die meisten Player werten AVC-HDR nicht aus — das
  /// Ergebnis sähe auf fremden Geräten falsch aus. Bleibt HEVC (Main 10) und
  /// AV1; beide übernehmen die Farbtags direkt aus den `-color_*`-Optionen,
  /// encoder-spezifische Parameter braucht es nicht.
  static bool supportsHdr(String codec) =>
      codec == MediaFormatCompatibility.videoCodecH265 ||
      codec == MediaFormatCompatibility.videoCodecAv1;

  /// Container, in die `hevc_mediacodec` auf den Testgeräten zuverlässig
  /// schreibt. MKV fehlt bewusst: Dort scheitert der Hardware-Lauf auch mit
  /// `-flags:v -global_header` auf Pixel 10 und Xperia 5 V (Gerätetest
  /// 2026-09-27, MP4/MOV/TS liefen auf beiden durch). Der Rückfall auf libx265
  /// fing das zwar ab, aber nur nach einem verlorenen ersten Lauf.
  static const hardwareContainers = {'mp4', 'mov', 'ts'};

  static bool supportsHardwareContainer(String container) =>
      hardwareContainers.contains(container);

  /// Läuft dieser Auftrag über den Hardware-Encoder?
  ///
  /// Nur H.265 hat einen Hardware-Pfad. Eine HDR-Quelle bleibt bei libx265:
  /// Der MediaCodec-Wrapper nimmt nur 8 Bit (`yuv420p`/`nv12`) an, HDR ginge
  /// verloren. Ebenso ein Container außerhalb von [hardwareContainers]. Der
  /// Schalter bleibt in beiden Fällen an, nur dieser Auftrag weicht aus.
  static bool usesHardwareEncoder({
    required String codec,
    required String container,
    required bool hardwareEncoder,
    required bool hdrSource,
  }) =>
      hardwareEncoder &&
      !hdrSource &&
      codec == MediaFormatCompatibility.videoCodecH265 &&
      supportsHardwareContainer(container);

  /// Encoder-Optionen für `hevc_mediacodec`, ergänzend zu `-b:v` aus
  /// [videoQualityArguments] (nur Bitraten-Modus) und `-pix_fmt yuv420p`.
  ///
  /// Gemessen auf Pixel 10 und Xperia 5 V (2026-09-25/27, siehe
  /// `docs/codecs_av1_und_hardware_encoding.md` Abschnitt 1):
  ///   * `-flags:v -global_header` ist Pflicht: Ohne das Flag bricht das
  ///     Pixel nach MP4/MKV mit `IllegalStateException … Released state` ab,
  ///     das Xperia liefert nur einen einzigen Keyframe.
  ///   * `-g` explizit, sonst entscheidet der Hersteller (Pixel 1 s, Xperia
  ///     gar keiner). Ziel sind ~5 s. Bei „Original“ ([fps] 0) ist die
  ///     Quellrate unbekannt; mit 30 angenommen wird es bei 60-fps-Material
  ///     alle 2,5 s ein Keyframe, das ist unkritisch.
  ///   * `-bitrate_mode vbr`: CQ unterstützt keines der getesteten Geräte.
  ///   * yuv420p statt nv12, nv12 war langsamer.
  static String hardwareEncoderArguments({required int fps}) =>
      '-bitrate_mode vbr -flags:v -global_header '
      '-g ${(fps > 0 ? fps : 30) * 5}';

  /// Pixelformat und Farbtags, die eine HDR-Quelle unverändert erhalten.
  /// [transfer] ist `arib-std-b67` (HLG) oder `smpte2084` (PQ).
  static String hdrArguments(String transfer) =>
      '-pix_fmt yuv420p10le '
      '-color_primaries bt2020 -color_trc $transfer -colorspace bt2020nc';

  static String videoQualityArguments({
    required String codec,
    required String bitrateMode,
    required int crf,
    required int targetBitrateKbps,
  }) {
    if (bitrateMode == 'bitrate') return '-b:v ${targetBitrateKbps}k';
    // VP9 und AV1 nutzen eine 0–63-Skala und brauchen -b:v 0 für echtes CRF.
    if (codec == MediaFormatCompatibility.videoCodecVp9 ||
        codec == MediaFormatCompatibility.videoCodecAv1) {
      return '-crf ${crf.clamp(0, 63)} -b:v 0';
    }
    if (codec == MediaFormatCompatibility.videoCodecXvid) {
      final qscale = (1 + ((crf - 1).clamp(0, 50) * 30 / 50)).round();
      return '-q:v $qscale';
    }
    return '-crf ${crf.clamp(0, 51)}';
  }

  /// [hdr] unterdrückt die fest verdrahteten BT.709-Tags, damit sie die
  /// BT.2020-Tags aus [hdrArguments] nicht überschreiben.
  static String videoEncoderArguments(
    String codec, {
    bool hdr = false,
  }) => switch (codec) {
    MediaFormatCompatibility.videoCodecVp9 =>
      '-deadline good -cpu-used 4 '
          '-colorspace bt709 -color_primaries bt709 -color_trc bt709',
    // libaom ist auf Mobilgeräten sehr langsam. cpu-used 6 ist im Good-Quality-
    // Modus das Maximum ("0..6 in good mode" laut libaom); höhere Werte werden
    // zwar akzeptiert, laufen aber auf Stufe 6 hinaus. Zusätzliches Tempo kommt
    // hier aus dem verkürzten Lookahead (Default 19) — das spart die teure
    // Alt-Ref-Maschinerie. Die Kachelaufteilung bleibt bewusst automatisch,
    // sonst scheitert libaom bei kleinen Auflösungen.
    //
    // Bewusst kein -tune-content screen: die Option aktiviert Palettenmodus und
    // Intra Block Copy, die nur bei Bildschirmaufnahmen etwas bringen. Da das
    // Eingangsmaterial unbekannt ist, bleibt sie aus.
    //
    // -usage realtime schaltet einen völlig anderen Satz an Speed-Features
    // frei: gemessen 10 s statt 85 s für 3 s 720p-Material (2026-08-05). Preis:
    // deutlich schlechtere Qualität pro Bit. Bewusst beibehalten, solange AV1
    // nur hinter der Experimentell-Option in den App-Einstellungen bzw. im
    // Expertenmodus erreichbar ist — ohne Realtime ist AV1 auf Mobilgeräten
    // unbenutzbar langsam. Zwei Fallstricke:
    //   * cpu-used bleibt bei 8 — libaom erlaubt in Realtime zwar bis 10, aber
    //     FFmpegs Wrapper deckelt die Option bei 8 und lehnt höhere Werte mit
    //     "Error setting option cpu-used to value 9." ab. Anders als im Good
    //     Mode (dort endet die Skala effektiv bei 6) ist 8 hier wirksam.
    //   * Realtime verlangt Low-Delay, daher -lag-in-frames 0. libaom lehnt
    //     Zwischenwerte ab: "Set lag in frames to 0 (low delay) or >=
    //     (max-gf-interval + 2)".
    MediaFormatCompatibility.videoCodecAv1 =>
      '-usage realtime -cpu-used 8 -row-mt 1 -lag-in-frames 0 -g 240'
          '${hdr ? '' : ' -colorspace bt709 -color_primaries bt709 -color_trc bt709'}',
    _ => '',
  };

  static String codecTagArguments(String codec, String container) {
    final isMp4Family = container == 'mp4' || container == 'mov';
    if (!isMp4Family) return '';
    return switch (codec) {
      MediaFormatCompatibility.videoCodecH265 => '-tag:v hvc1',
      MediaFormatCompatibility.videoCodecAv1 => '-tag:v av01',
      _ => '',
    };
  }

  /// Nur MKV trägt ASS vollständig. MP4/MOV behalten Grundstile wie die Farbe,
  /// WebM nur Fett und Kursiv, beide keine Positionen (gegen FFmpeg 8 geprüft).
  static String subtitleTrackEncoder(String container, SubtitleFormat format) =>
      switch (container) {
        'mkv' => format == SubtitleFormat.ass ? 'ass' : 'srt',
        'webm' => 'webvtt',
        _ => 'mov_text',
      };

  /// Eingabe mit Trim-Bereich, normalerweise als Input-Seeking (`-ss/-to`
  /// vor `-i`).
  ///
  /// So springt FFmpeg direkt zum Keyframe vor dem Start, statt alles davor
  /// zu dekodieren und zu verwerfen. Beim Neukodieren bleibt der Schnitt
  /// trotzdem bildgenau (zum Kopieren siehe [copyVideoArguments]). `-to` vor `-i` ist weiter eine Zeit in
  /// der Quelle, keine Dauer. Gegen FFmpeg 8 gemessen (Bildschirmaufnahme
  /// 2424×1080 VFR, Ausschnitt 40,5–44 s): 0,6 s statt 3,5 s, die ersten 196
  /// Bilder bitgleich mit dem alten Weg, das Ende ±1 Bild.
  ///
  /// Ausnahme eingebrannte Untertitel ([seekBeforeInput] false): Mit
  /// Input-Seeking beginnt die Zeit am `subtitles`-Filter bei 0, die
  /// Untertitel liefen um den Startpunkt verschoben. Dort bleibt vorerst der
  /// alte, langsame Weg. Umstellen ginge mit einer zugeschnittenen Datei wie
  /// bei der Spur (`SubtitleService.clipForTrack`), braucht aber einen
  /// eigenen Gerätetest mit libass.
  static String trimmedInput(
    String input, {
    required double startSec,
    required double endSec,
    bool seekBeforeInput = true,
  }) => seekBeforeInput
      ? '-ss $startSec -to $endSec -i $input'
      : '-i $input -ss $startSec -to $endSec';

  /// Spuren beim Kopieren: genau das Video und die gewählte Tonspur (oder
  /// alle), deren Codecs geprüft sind (`StreamCopy`). FFmpegs eigene Wahl
  /// nähme die Tonspur mit den meisten Kanälen und in MKV eine
  /// Untertitelspur dazu.
  static String copyStreamMap(VideoMetadata metadata) =>
      '-map 0:V:0 ${audioStreamMap(metadata)}';

  /// Die gewählte Tonspur oder alle, siehe [VideoMetadata.withAudioTrack].
  /// [optional]: Ein Video ohne Ton wird trotzdem konvertiert, „Nur Audio“
  /// hat ohne Tonspur dagegen nichts zu tun.
  static String audioStreamMap(
    VideoMetadata metadata, {
    bool optional = true,
  }) => metadata.keepsAllAudioTracks
      ? '-map 0:a'
      : '-map 0:a:${max(0, metadata.selectedAudioTrack ?? 0)}'
            '${optional ? '?' : ''}';

  /// Spuren beim Neukodieren. Leer, solange die Quelle höchstens eine Tonspur
  /// hat: Dann wählt FFmpeg selbst richtig, und Dateien, deren einziges Bild
  /// ein Cover ist, laufen weiter (`0:V` schließt Cover aus).
  static String encodeStreamMap(
    VideoMetadata metadata, {
    required String container,
  }) {
    if (!metadata.hasSeveralAudioTracks) return '';
    return [
      copyStreamMap(metadata),
      sourceSubtitleMap(metadata, container: container),
    ].nonNulls.join(' ');
  }

  /// Ohne `-map` übernimmt FFmpeg nach MKV und WebM die erste
  /// Text-Untertitelspur der Quelle (gemessen mit FFmpeg 8). Mit `-map` für
  /// den Ton ginge sie verloren. In MP4 und den übrigen Formaten gab es sie
  /// nie, dort scheiterte `-map 0:s` sogar am fehlenden Standard-Encoder.
  static String? sourceSubtitleMap(
    VideoMetadata metadata, {
    required String container,
  }) =>
      metadata.textSubtitleTrack != null &&
          (container == 'mkv' || container == 'webm')
      ? '-map 0:s:${metadata.textSubtitleTrack}'
      : null;

  /// Bild-Untertitel (PGS, DVD) lassen sich nicht in Text umwandeln, ein
  /// `-map` darauf ließe die Konvertierung scheitern.
  static bool isTextSubtitle(Object? codec) => const {
    'subrip',
    'ass',
    'ssa',
    'mov_text',
    'webvtt',
    'text',
  }.contains(codec);

  /// libopus lehnt Kanalanordnungen wie 5.1(side) ab, die AC3 und E-AC3
  /// liefern, und mit ihm bricht die ganze Konvertierung ab. `aformat` wählt
  /// die nächstliegende, die der Encoder kennt; mono und stereo bleiben.
  /// Gemessen mit FFmpeg 8.
  static const opusLayoutFilter =
      '-af aformat=channel_layouts=mono|stereo|3.0|quad|5.0|5.1|6.1|7.1';

  /// Videoargumente zum Kopieren. [sourceCodec] ist FFprobes Name.
  ///
  /// [atKeyframe]: Der Start liegt auf einem Keyframe (`KeyframeFinder`).
  /// FFmpeg springt trotzdem gern einen Keyframe zu weit zurück, bei MKV mit
  /// B-Frames etwa. `-copypriorss 0` verwirft diesen Vorlauf. Ohne bekannten
  /// Keyframe darf es nicht stehen: Dann fehlte alles bis zum nächsten.
  ///
  /// `hvc1` wie beim Kodieren, sonst spielen Apple-Geräte ein aus MKV
  /// kopiertes H.265-Video nicht ab.
  static String copyVideoArguments({
    required String? sourceCodec,
    required String container,
    required bool atKeyframe,
  }) => [
    '-c:v copy',
    if (sourceCodec == 'hevc' && (container == 'mp4' || container == 'mov'))
      '-tag:v hvc1',
    if (atKeyframe) '-copypriorss 0',
  ].join(' ');

  /// Rückt den Start knapp vor den Keyframe: Seine Zeit ist gerundet, und
  /// schon eine Mikrosekunde danach begänne die Kopie erst beim nächsten.
  static const keyframeMarginSec = 0.001;

  /// Eingaben und Zuordnung für eine zuschaltbare Untertitelspur.
  ///
  /// `-ss/-to` steht wie bei [trimmedInput] vor dem `-i` des Videos (hier gab
  /// es das schon, bevor alle anderen Wege umgestellt wurden), und
  /// [subtitlePath] muss schon auf den Ausschnitt zugeschnitten sein
  /// (`SubtitleService.writeTrackFile`). Beides gegen FFmpeg 8 gemessen:
  ///   * `-ss` hinter `-i` verwirft Cues vor dem Schnitt, verschiebt die
  ///     übrigen aber nicht. Bei Schnitt ab 2 s bliebe ein Cue bei 3,5 s dort,
  ///     statt bei 1,5 s zu erscheinen.
  ///   * `-ss/-to` vor dem `-i` der Untertiteldatei verschiebt falsch (bei 2 s
  ///     nur um 1 s) und schneidet das Ende nicht ab. MKV und WebM würden
  ///     dadurch länger als das Video.
  ///
  /// `-map` ist nötig, weil die Datei eine zweite Eingabe ist. Dadurch fallen
  /// Untertitelspuren der Quelle bewusst weg, sonst stünden zwei Spuren zur
  /// Wahl. `0:V` statt `0:v` überspringt eingebettete Coverbilder.
  static String subtitleTrackArguments({
    required String input,
    required String subtitlePath,
    required double startSec,
    required double endSec,
    required String container,
    required SubtitleFormat format,
    String audioMap = '-map 0:a:0?',
  }) {
    final encoder = subtitleTrackEncoder(container, format);
    final videoInput = trimmedInput(input, startSec: startSec, endSec: endSec);
    return '$videoInput -i "$subtitlePath" '
        '-map 0:V:0 $audioMap -map 1:0 '
        '-c:s $encoder -disposition:s:0 default';
  }
}
