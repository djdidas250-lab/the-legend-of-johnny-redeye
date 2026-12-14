#!/usr/bin/env python3
"""Conservative dependency inventory for the Johnny Redeye Godot project.

Starts from project.godot, shipped scenes/scripts, the Android smoke-test
scene, export configuration, and build/QA workflows. Follows res:// script
and scene references, scans dynamic resource-path strings, and includes
source assets consumed by the build's animation-generation scripts.
It reports candidates; it never deletes files automatically.
"""
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]
SEEDS = [
    ROOT / "project.godot",
    ROOT / "export_presets.cfg",
    ROOT / "scenes/main.tscn",
    ROOT / "scripts/main.gd",
    ROOT / "tests/gameplay_smoke_test.tscn",
    ROOT / "tests/gameplay_smoke_test.gd",
    ROOT / ".github/workflows/build-android.yml",
    ROOT / ".github/workflows/stage-one-atmosphere-qa.yml",
    ROOT / ".github/workflows/export-stage-assets.yml",
    ROOT / "tools/prepare_john_animations.py",
    ROOT / "tools/prepare_davy_jones.py",
    ROOT / "tools/prepare_mattijuana.py",
    ROOT / "tools/create_mattijuana_previews.py",
    ROOT / "tools/normalize_clown_frames.py",
]
RESOURCE = re.compile(r"""["'](res://[^"']+)["']""")
SCRIPT_OR_SCENE = re.compile(r"""res://[^"'\s)]+\.(?:gd|tscn|tres)""")
ASSET_EXTS = {".png", ".jpg", ".jpeg", ".webp", ".svg", ".mp3", ".wav", ".ogg", ".ogv", ".mp4", ".zip"}

sources = {}
queue = [p for p in SEEDS if p.is_file()]
seen = set()
while queue:
    path = queue.pop()
    path = path.resolve()
    if path in seen or not path.is_file():
        continue
    seen.add(path)
    try:
        body = path.read_text(encoding="utf-8")
    except (UnicodeDecodeError, OSError):
        continue
    sources[path] = body
    for match in SCRIPT_OR_SCENE.findall(body):
        rel = match.removeprefix("res://")
        target = ROOT / rel
        if target.is_file() and target not in seen:
            queue.append(target)

corpus = "\n".join(sources.values())
tracked_assets = sorted(
    p for folder in (ROOT / "images", ROOT / "videos")
    if folder.exists() for p in folder.rglob("*")
    if p.is_file() and p.suffix.lower() in ASSET_EXTS
)
referenced = set()
for asset in tracked_assets:
    # Basename matching catches arrays and paths assembled at runtime, while
    # scanning all seed/dependency sources captures preload/load and workflow inputs.
    if asset.name in corpus or asset.relative_to(ROOT).as_posix() in corpus:
        referenced.add(asset)

# project.godot's application icon is a config reference; all source archives
# explicitly unpacked by the Android workflow are build inputs.
for literal in RESOURCE.findall((ROOT / "project.godot").read_text(encoding="utf-8")):
    p = ROOT / literal.removeprefix("res://")
    if p.is_file():
        referenced.add(p)
for archive in ("Dorval_Extracted_Sprite_Sheets.zip",):
    p = ROOT / archive
    if p.is_file():
        referenced.add(p)

orphans = []
for imp in ROOT.rglob("*.import"):
    source = Path(str(imp)[:-7])
    if not source.exists():
        orphans.append(imp.relative_to(ROOT).as_posix())

unused = [p for p in tracked_assets if p not in referenced]
print(f"DEPENDENCY_AUDIT_SOURCE_FILES={len(sources)}")
print(f"DEPENDENCY_AUDIT_TRACKED_MEDIA={len(tracked_assets)}")
print(f"DEPENDENCY_AUDIT_REFERENCED_MEDIA={len(referenced)}")
print(f"DEPENDENCY_AUDIT_UNUSED_MEDIA={len(unused)}")
print(f"DEPENDENCY_AUDIT_ORPHAN_IMPORTS={len(orphans)}")
for p in unused:
    print(f"UNREFERENCED_MEDIA {p.relative_to(ROOT)} {p.stat().st_size} bytes")
for p in orphans:
    print(f"ORPHAN_IMPORT {p}")
