"""
Gemeinsame Hilfen für die Übersetzungs-Skripte.

Eine Sprache besteht aus zwei Dateien:
  * lib/l10n/app_<code>.arb                          (alle Texte der App, Flutter)
  * android/app/src/main/res/values-<ordner>/strings.xml  (Name unter dem Icon, Benachrichtigungen)

Offene Texte stehen auf Englisch da und sind markiert:
  * ARB:  "@key": {"description": "TODO-TRANSLATE"}  direkt nach dem Text
  * XML:  <!-- TODO-TRANSLATE -->                    direkt vor dem Eintrag
Beides stört weder gen-l10n noch aapt.
"""
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
ARB_DIR = ROOT / "lib" / "l10n"
RES_DIR = ROOT / "android" / "app" / "src" / "main" / "res"
TODO = "TODO-TRANSLATE"
XML_MARKER = f"<!-- {TODO} -->"

# Android-Ordner, die nicht wie der ARB-Code heißen. he/id: Android sucht unter den alten Codes iw/in.
ANDROID_DIRS = {
    "es_419": "values-b+es+419", "he": "values-iw", "id": "values-in", "pt_BR": "values-pt-rBR",
    "zh": "values-zh-rCN", "zh_TW": "values-zh-rTW", "en": "values",
}

RTL = {"ar", "fa", "he", "ur"}

XML_ENTRY = re.compile(r'<string name="([^"]+)">(.*?)</string>', re.S)


def arb_path(code: str) -> Path:
    return ARB_DIR / f"app_{code}.arb"


def xml_path(code: str) -> Path:
    return RES_DIR / ANDROID_DIRS.get(code, f"values-{code}") / "strings.xml"


def read(path: Path) -> str:
    return path.read_text(encoding="utf-8-sig")


def write(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8", newline="\n")


def load_arb(path: Path) -> list[tuple[str, object]]:
    """Alle Einträge in Dateireihenfolge, doppelte Keys bleiben sichtbar."""
    return json.loads(read(path), object_pairs_hook=lambda pairs: pairs)


def texts(pairs) -> dict[str, str]:
    return {k: v for k, v in pairs if not k.startswith("@")}


def todo_keys(pairs) -> list[str]:
    """Keys, deren Metadaten die Markierung tragen."""
    return [k[1:] for k, v in pairs
            if k.startswith("@") and k != "@@locale" and TODO in json.dumps(v)]


def languages(only: list[str] | None = None) -> list[str]:
    """ARB-Codes ohne Englisch (Quelle)."""
    codes = sorted(p.stem.removeprefix("app_") for p in ARB_DIR.glob("app_*.arb"))
    codes.remove("en")
    if only:
        unknown = set(only) - set(codes)
        if unknown:
            raise SystemExit(f"Unbekannte Sprachen: {', '.join(sorted(unknown))}")
        return [c for c in codes if c in only]
    return codes


def dump_arb(code: str, values: dict[str, str], todo: set[str]) -> str:
    """Ein Eintrag pro Zeile, Reihenfolge wie übergeben."""
    lines = [f'  "@@locale": {json.dumps(code)}']
    for key, value in values.items():
        lines.append(f"  {json.dumps(key)}: {json.dumps(value, ensure_ascii=False)}")
        if key in todo:
            lines.append(f'  "@{key}": {{"description": "{TODO}"}}')
    return "{\n" + ",\n".join(lines) + "\n}\n"
