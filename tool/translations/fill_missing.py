#!/usr/bin/env python3
"""
Gleicht die Sprachen mit der englischen Quelle ab (ARB und strings.xml):
  * fehlende Keys kommen auf Englisch mit TODO-TRANSLATE-Markierung dazu,
  * Keys, die es im Englischen nicht mehr gibt, fliegen raus.
Unveränderte Dateien werden nicht neu geschrieben. Deutsch ist ausgenommen, das pflegen wir von Hand.

    python tool/translations/fill_missing.py              # alle vorhandenen Sprachen
    python tool/translations/fill_missing.py nl fr
    python tool/translations/fill_missing.py --new af ar  # neue Sprachen anlegen
    python tool/translations/fill_missing.py --mark key1 key2
        # englischer Text hat sich inhaltlich geändert: Key überall zurück auf Englisch + TODO
"""
import argparse
import sys

from l10n_files import (XML_ENTRY, XML_MARKER, arb_path, dump_arb, languages, load_arb, read, texts,
                        todo_keys, write, xml_path)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("languages", nargs="*")
    parser.add_argument("--new", action="store_true", help="fehlende Sprachdateien anlegen")
    parser.add_argument("--mark", nargs="+", default=[], metavar="KEY")
    args = parser.parse_args()
    sys.stdout.reconfigure(encoding="utf-8")

    source = texts(load_arb(arb_path("en")))
    xml_source = read(xml_path("en"))
    xml_keys = [m.group(1) for m in XML_ENTRY.finditer(xml_source)]
    unknown = set(args.mark) - set(source) - set(xml_keys)
    if unknown:
        raise SystemExit(f"Nicht in der Quelle: {', '.join(sorted(unknown))}")

    codes = args.languages if args.new else [c for c in languages(args.languages) if c != "de"]
    for code in codes:
        # ARB
        path = arb_path(code)
        pairs = load_arb(path) if path.exists() else []
        old = {k: v for k, v in texts(pairs).items() if k not in args.mark}
        added = [k for k in source if k not in old]
        removed = [k for k in old if k not in source]
        if added or removed:
            merged = {k: old.get(k, v) for k, v in source.items()}
            write(path, dump_arb(code, merged, set(added) | set(todo_keys(pairs))))

        # strings.xml: Aufbau der englischen Datei, vorhandene Texte bleiben
        xml = xml_path(code)
        before = read(xml) if xml.exists() else ""
        current = {m.group(1): m.group(2) for m in XML_ENTRY.finditer(before) if m.group(1) not in args.mark}
        open_before = {m.group(1) for m in XML_ENTRY.finditer(before)
                       if before[:m.start()].rstrip().endswith(XML_MARKER)}
        xml_added = [k for k in xml_keys if k not in current]
        xml_removed = [k for k in current if k not in xml_keys]
        if xml_added or xml_removed:
            def entry(match):
                key = match.group(1)
                marker = f"{XML_MARKER}\n    " if key in xml_added or key in open_before else ""
                return f'{marker}<string name="{key}">{current.get(key, match.group(2))}</string>'
            write(xml, XML_ENTRY.sub(entry, xml_source))
        if added or removed or xml_added or xml_removed:
            print(f"{code:7} ARB +{len(added)} -{len(removed)}   XML +{len(xml_added)} -{len(xml_removed)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
