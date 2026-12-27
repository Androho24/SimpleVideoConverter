"""Zeigt geänderte Texte: python tool/translations/diff_arb.py <ordner-mit-alten-arb> <code> …"""
import sys
from pathlib import Path

from l10n_files import arb_path, load_arb, texts

sys.stdout.reconfigure(encoding="utf-8")
for code in sys.argv[2:]:
    old = texts(load_arb(Path(sys.argv[1]) / f"app_{code}.arb"))
    new = texts(load_arb(arb_path(code)))
    changed = [k for k in new if new[k] != old.get(k)]
    print(f"== {code}: {len(changed)}")
    for key in changed:
        a, b = old.get(key, ""), new[key]
        start = 0
        while start < min(len(a), len(b)) and a[start] == b[start]:
            start += 1
        end = 0
        while end < min(len(a), len(b)) - start and a[-1 - end] == b[-1 - end]:
            end += 1
        left = max(0, start - 15)
        print(f"  {key}\n    - {a[left:len(a) - end + 10 if end > 10 else None]!r}\n    + {b[left:len(b) - end + 10 if end > 10 else None]!r}")
