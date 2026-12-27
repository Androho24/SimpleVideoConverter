#!/usr/bin/env python3
"""
Technische Prüfung der Übersetzungen gegen Englisch (ARB und strings.xml).

FEHLER müssen weg (Exit-Code 1), HINWEISE einzeln anschauen.

    python tool/translations/check_translations.py nl
    python tool/translations/check_translations.py --all --quiet
"""
import argparse
import re
import sys
import xml.etree.ElementTree as ET
from collections import Counter

from l10n_files import (RTL, TODO, XML_ENTRY, arb_path, languages, load_arb, read, texts, todo_keys,
                        xml_path)

# Bleiben in jeder Sprache stehen, in gleicher Anzahl.
PROTECTED = ["FFmpeg", "H.264", "H.265", "HEVC", "VP9", "AV1", "Xvid", "AAC", "MP3", "Opus", "AC3",
             "Vorbis", "MP4", "MKV", "MOV", "AVI", "WebM", "MPEG-TS", "SRT", "ASS", "CRF", "HDR",
             "GPL", "→"]
# Ältere Sprachen schreiben Einheiten teils in ihrer Sprache (кбит/с, Mo): nur ein Hinweis.
UNITS = ["kbps", "Mbps", "MB"]

# Knöpfe mit mehreren Segmenten nebeneinander und Chips: harte Obergrenze in Zeichen.
MAX_LENGTH = {
    "fitPad": 14, "fitCrop": 14, "fitStretch": 14, "subtitleModeBurnIn": 14, "subtitleModeTrack": 14,
    "modeNormal": 14, "modeExpert": 14, "orig": 9, "themeSystem": 12, "themeLight": 12, "themeDark": 12,
    "audioChannelStereo": 9, "audioChannelMono": 9, "batchStatusNoAudio": 16, "streamCopyLabel": 26,
}
# Knöpfe und Menüpunkte: Hinweis, wenn deutlich länger als Englisch.
SHORT = {
    "mute", "audioOnly", "selectVideo", "convertButton", "cancel", "continueConversion", "keep", "discard",
    "save", "open", "openGallery", "openVideo", "purchaseButton", "feedbackSendButton", "backButton",
    "notificationPermissionNotNow", "notificationPermissionAllow", "proHintLater", "encodingModeCrf",
    "encodingModeBitrate", "subtitleTextSizeSmall", "subtitleTextSizeMedium", "subtitleTextSizeLarge",
    "subtitlePositionBottom", "subtitlePositionTop", "batchStatusWaiting", "batchStatusSaved",
    "batchStatusFailed", "batchStatusSkipped", "batchSkipVideo", "welcomeStart", "presetOverwrite",
}
SAME_OK = re.compile(r"^(\{|OK$|FPS$|Xvid|Original|Stereo$|Mono$|Orig|Normal$|Pro$|Bitrate$|Open Source)")
PLACEHOLDER = re.compile(r"\{(\w+)\}")
# Ausdrücke mit Zahlen, die in RTL-Texten ohne Isolierung verdreht erscheinen.
RTL_RISK = re.compile(r"\d+\s*[×–]\s*\d+|\d+\s*(?:kbps|Mbps|MB)\b")


def check_arb(code: str, source: dict[str, str]):
    errors, hints = [], []
    try:
        pairs = load_arb(arb_path(code))
    except ValueError as e:
        return [f"kein gültiges JSON: {e}"], hints, {}
    for key, count in Counter(k for k, _ in pairs).items():
        if count > 1:
            errors.append(f"{key}: doppelt")
    if dict(pairs).get("@@locale") != code:
        errors.append(f"@@locale muss {code} sein")
    values = texts(pairs)
    errors += [f"{k}: fehlt" for k in source if k not in values]
    errors += [f"{k}: gibt es im Englischen nicht" for k in values if k not in source]
    todo = set(todo_keys(pairs))
    if todo:
        errors.append(f"{len(todo)} x {TODO} in der ARB-Datei")

    for key, text in values.items():
        if key not in source:
            continue
        src = source[key]
        if not isinstance(text, str) or not text.strip():
            errors.append(f"{key}: leer")
            continue
        if Counter(PLACEHOLDER.findall(text)) != Counter(PLACEHOLDER.findall(src)):
            errors.append(f"{key}: Platzhalter weichen ab")
        if re.search(r"[{}]", PLACEHOLDER.sub("", text)):
            errors.append(f"{key}: zusätzliche geschweifte Klammer")
        if text.count("\n") != src.count("\n"):
            errors.append(f"{key}: {text.count(chr(10))} statt {src.count(chr(10))} Zeilenumbrüche")
        if text != text.strip():
            errors.append(f"{key}: Leerzeichen am Rand")
        if code in RTL:
            # In Leserichtung zeigt der Pfeil nach links, nur innerhalb von LRI…PDI nach rechts.
            if "→" in re.sub("\u2066[^\u2069]*\u2069", "", text):
                errors.append(f"{key}: in RTL-Sprachen ← statt → verwenden")
            text = text.replace("←", "→")
        for term in PROTECTED + UNITS:
            pattern = re.compile(rf"(?<![A-Za-z0-9]){re.escape(term)}(?![A-Za-z0-9])")
            want, got = len(pattern.findall(src)), len(pattern.findall(text))
            if want and not got and term not in UNITS:
                errors.append(f"{key}: „{term}“ fehlt")
            elif want != got:
                hints.append(f"{key}: „{term}“ {got}x statt {want}x")
        # Zahlen dürfen im Satz wandern, aber nicht fehlen. 0.1 / 0,1 / 0٫1 ist dasselbe.
        def numbers(s):
            return Counter(re.findall(r"[0-9]+", s))
        if numbers(text) != numbers(src):
            hints.append(f"{key}: Zahlen weichen ab (lateinische Ziffern verwenden)")
        if re.search(r"[٠-٩۰-۹०-९০-৯]", text):
            errors.append(f"{key}: landeseigene Ziffern, bitte 0-9")
        limit = MAX_LENGTH.get(key)
        if limit and len(text) > limit:
            hints.append(f"{key}: {len(text)} Zeichen, höchstens {limit}")
        if key in SHORT and len(text) > max(len(src) * 1.8, len(src) + 6):
            hints.append(f"{key}: deutlich länger als Englisch ({len(text)} statt {len(src)})")
        if key not in todo and text == src and re.search(r"[A-Za-z]{3}", src) and not SAME_OK.match(src):
            hints.append(f"{key}: identisch zum Englischen")
        if text.count("\u2066") != text.count("\u2069"):
            errors.append(f"{key}: LRI (U+2066) und PDI (U+2069) nicht paarweise")
        if code in RTL:
            bare = re.sub("\u2066[^\u2069]*\u2069", "", text)
            if RTL_RISK.search(bare):
                errors.append(f"{key}: „{RTL_RISK.search(bare).group(0)}“ in LRI…PDI einschließen")
        elif "\u2066" in text:
            errors.append(f"{key}: LRI/PDI nur in RTL-Sprachen")

    if "burnInSubtitlesInfoContent" in values:
        paragraphs = values["burnInSubtitlesInfoContent"].split("\n\n")
        for index, key in enumerate(("subtitleModeBurnIn", "subtitleModeTrack")):
            if index < len(paragraphs) and not paragraphs[index].startswith(values.get(key, "")):
                hints.append(f"burnInSubtitlesInfoContent: Absatz {index + 1} beginnt nicht mit {key}")
    if values.get("streamCopyLabel", "") not in values.get("streamCopyInfoContent", ""):
        errors.append("streamCopyInfoContent: nennt nicht genau den Text von streamCopyLabel")
    prefix = values.get("convertedPrefix", "")
    if not re.fullmatch(r"[^\s/\\:*?\"<>|']+_", prefix):
        errors.append("convertedPrefix: Dateinamen-Anfang, ohne Leer- und Sonderzeichen, endet mit _")
    return errors, hints, values


def check_xml(code: str, arb: dict[str, str]):
    errors, hints = [], []
    path = xml_path(code)
    if not path.exists():
        return [f"{path.parent.name}/strings.xml fehlt"], hints
    text = read(path)
    try:
        root = ET.fromstring(text.encode("utf-8"))
    except ET.ParseError as e:
        return [f"strings.xml nicht wohlgeformt: {e}"], hints
    if text.count(TODO):
        errors.append(f"{text.count(TODO)} x {TODO} in strings.xml")
    keys = [e.get("name") for e in root]
    wanted = [m.group(1) for m in XML_ENTRY.finditer(read(xml_path("en")))]
    if keys != wanted:
        errors.append(f"strings.xml: Einträge {keys} statt {wanted}")
    for element in root:
        value = element.text or ""
        if re.search(r"(?<!\\)['\"]", value):
            errors.append(f"{element.get('name')}: ' oder \" ohne Backslash")
        if value[:1] in ("@", "?"):
            errors.append(f"{element.get('name')}: beginnt mit @ oder ?")
        if element.get("name") == "app_name":
            name = value.replace("\\'", "'")
            if name not in arb.get("welcomeShareDescription", ""):
                errors.append(f"welcomeShareDescription: nennt nicht app_name „{name}“")
            if len(name) > 18:
                hints.append(f"app_name: {len(name)} Zeichen, wird unter dem Icon gekürzt")
    return errors, hints


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("languages", nargs="*")
    parser.add_argument("--all", action="store_true")
    parser.add_argument("--quiet", action="store_true", help="Hinweise ausblenden")
    args = parser.parse_args()
    if not args.languages and not args.all:
        parser.error("Sprache angeben (z. B. nl) oder --all")
    sys.stdout.reconfigure(encoding="utf-8")

    source = texts(load_arb(arb_path("en")))
    codes = languages(None if args.all else args.languages)
    failed = 0
    for code in codes:
        errors, hints, values = check_arb(code, source)
        xml_errors, xml_hints = check_xml(code, values)
        errors, hints = errors + xml_errors, hints + xml_hints
        print(f"== {code}: {f'{len(errors)} FEHLER' if errors else 'OK'}, {len(hints)} Hinweise")
        for message in errors:
            print(f"   FEHLER   {message}")
        if not args.quiet:
            for message in hints:
                print(f"   HINWEIS  {message}")
        failed += bool(errors)
    print(f"\n{len(codes) - failed}/{len(codes)} Sprachen ohne Fehler")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
