#!/usr/bin/env python3
"""Check that the plugin's translation catalogs stay consistent.

Runs without Qt: every key used by the QML and JS must exist in en.json, every
shipped catalog must carry the same keys, and each plural entry and %N
placeholder has to survive translation.
"""
import json
import pathlib
import re
import sys

root = pathlib.Path(__file__).resolve().parent.parent
catalog_dir = root / "i18n"

def load(code):
    path = catalog_dir / f"{code}.json"
    try:
        data = json.loads(path.read_text())
    except (OSError, json.JSONDecodeError) as error:
        raise SystemExit(f"{path}: {error}")
    if not isinstance(data, dict):
        raise SystemExit(f"{path}: catalog must be an object")
    return data

def placeholders(value):
    return sorted(re.findall(r"%[1-9]", str(value)))

def check_placeholders(key, source, translated, errors):
    if isinstance(source, dict):
        if not isinstance(translated, dict):
            errors.append(f"{key}: plural entry is not an object")
            return
        for category, text in source.items():
            if category == "one" and category not in translated:
                continue  # languages without a one form need only other
            if category not in translated:
                errors.append(f"{key}: missing plural category {category}")
            elif placeholders(text) != placeholders(translated[category]):
                errors.append(f"{key}: %N placeholders differ in {category}")
        return
    if not isinstance(translated, str):
        errors.append(f"{key}: translation is not a string")
    elif placeholders(source) != placeholders(translated):
        errors.append(f"{key}: %N placeholders differ")

def used_keys():
    keys = set()
    for path in root.glob("*.qml"):
        keys.update(re.findall(r'strings\.tn?\("([^"]+)"', path.read_text()))
    for path in root.glob("*.js"):
        text = path.read_text()
        keys.update(re.findall(r'tr\(i18n, "([^"]+)"', text))
        keys.update(re.findall(r'trn\(i18n, "([^"]+)"', text))
        # Error maps keep the key beside its English fallback: ["key", "text"].
        keys.update(re.findall(r'\["((?:model|notificationPolicy|sendState|fileShare|privateText|blueFerry|provider)\.[A-Za-z0-9]+)",\s*"', text))
    return keys

def main():
    errors = []
    english = load("en")
    for path in sorted(catalog_dir.glob("*.json")):
        code = path.stem
        if code == "en":
            continue
        catalog = load(code)
        for key in sorted(set(english) - set(catalog)):
            errors.append(f"{code}: missing key {key}")
        for key in sorted(set(catalog) - set(english)):
            errors.append(f"{code}: unknown key {key}")
        for key in sorted(set(english) & set(catalog)):
            check_placeholders(f"{code}:{key}", english[key], catalog[key], errors)

    for key in sorted(used_keys()):
        if key == "entry":
            continue
        if key not in english:
            errors.append(f"en: key used in source but absent: {key}")
        elif isinstance(english[key], dict) and "other" not in english[key]:
            errors.append(f"en:{key}: plural entry lacks an other form")

    if errors:
        print("\n".join(errors), file=sys.stderr)
        raise SystemExit(f"{len(errors)} translation problem(s)")
    print(f"i18n catalogs passed: {len(english)} keys, {len(list(catalog_dir.glob('*.json')))} catalogs")

if __name__ == "__main__":
    main()
