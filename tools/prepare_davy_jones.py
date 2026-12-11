#!/usr/bin/env python3
"""Build isolated Davy Jones animation strips from the four approved PNG sheets."""
from pathlib import Path
import json
import numpy as np
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "images"
OUT = SOURCE / "sprites"
CANVAS = (320, 384)
PAD = 14
SHEETS = {
    "davy_intro.png": ("Davy Intro.png", 8, 16),
    "davy_walk.png": ("Davy Walk.png", 7, 14),
    "davy_attack.png": ("Davy Attack.png", 7, 14),
    "davy_fall.png": ("Davy Fall.png", 8, 16),
}

def extract(path: Path, columns: int, expected: int):
    sheet = Image.open(path).convert("RGBA")
    rows = 2
    if sheet.width % columns or sheet.height % rows:
        raise SystemExit(f"Invalid grid dimensions for {path.name}: {sheet.size}")
    cell_w, cell_h = sheet.width // columns, sheet.height // rows
    frames = []
    for index in range(expected):
        row, col = divmod(index, columns)
        cell = sheet.crop((col * cell_w, row * cell_h, (col + 1) * cell_w, (row + 1) * cell_h))
        alpha = np.asarray(cell.getchannel("A"))
        ys, xs = np.where(alpha > 8)
        if len(xs) == 0:
            raise SystemExit(f"Empty cell {index + 1} in {path.name}")
        box = (max(0, int(xs.min()) - PAD), max(0, int(ys.min()) - PAD),
               min(cell_w, int(xs.max()) + PAD + 1), min(cell_h, int(ys.max()) + PAD + 1))
        frames.append(cell.crop(box))
    if len(frames) != expected:
        raise SystemExit(f"{path.name}: expected {expected} frames, got {len(frames)}")
    return frames

def main():
    OUT.mkdir(parents=True, exist_ok=True)
    extracted = {name: extract(SOURCE / source, columns, count)
                 for name, (source, columns, count) in SHEETS.items()}
    # Use the walk cycle as the common scale reference. Each pose is uniformly
    # fitted into the same canvas and shares one ground baseline.
    walk_heights = [f.height for f in extracted["davy_walk.png"]]
    reference = float(np.median(walk_heights))
    all_frames = [f for frames in extracted.values() for f in frames]
    max_width = max(f.width for f in all_frames)
    max_height = max(f.height for f in all_frames)
    # Fit both axes. The previous implementation only constrained height,
    # which let the wide intro pose overflow the 320px frame.
    scale = min(
        1.0,
        (CANVAS[0] - 2 * PAD) / max(1.0, max_width),
        (CANVAS[1] - 2 * PAD) / max(1.0, max_height),
    )
    manifest = {"canvas": list(CANVAS), "walk_reference_height": reference, "scale": scale, "animations": {}}
    for name, frames in extracted.items():
        strip = Image.new("RGBA", (CANVAS[0] * len(frames), CANVAS[1]), (0, 0, 0, 0))
        for i, frame in enumerate(frames):
            resized = frame.resize((max(1, round(frame.width * scale)), max(1, round(frame.height * scale))), Image.Resampling.LANCZOS)
            if resized.width > CANVAS[0] - 2 * PAD or resized.height > CANVAS[1] - 2 * PAD:
                raise SystemExit(f"Frame {i + 1} in {name} exceeds safe canvas")
            x = (CANVAS[0] - resized.width) // 2
            y = CANVAS[1] - PAD - resized.height
            strip.alpha_composite(resized, (i * CANVAS[0] + x, y))
        strip.save(OUT / name, optimize=True)
        manifest["animations"][name] = {"frames": len(frames), "size": list(strip.size)}
    (OUT / "davy_jones_manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")
    print(json.dumps(manifest, indent=2))

if __name__ == "__main__":
    main()
