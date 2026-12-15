#!/usr/bin/env python3
"""Normalize the supplied 2x7 clown walk atlas into a 14-frame RGBA strip."""
from pathlib import Path
import sys

import cv2
import numpy as np
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "images" / "Clown_walk_new.png"
OUTPUT = ROOT / "images" / "sprites" / "clown_enemy" / "clown_walk_14.png"
FRAME = 192
FRAME_COUNT = 14
GROUND_ROW = 190
CONTENT_LIMIT = 188


def remove_white_background(cell: Image.Image) -> Image.Image:
    rgba = np.array(cell.convert("RGBA"), dtype=np.uint8)
    rgb = rgba[:, :, :3]
    # Flood only near-white pixels connected to the cell perimeter. Enclosed
    # white costume details remain opaque; the background and its matte vanish.
    spread = rgb.max(axis=2).astype(np.int16) - rgb.min(axis=2).astype(np.int16)
    near_white = ((rgb.min(axis=2) >= 218) & (spread <= 48)).astype(np.uint8)
    count, labels, stats, _ = cv2.connectedComponentsWithStats(near_white, connectivity=8)
    background_labels = set()
    h, w = near_white.shape
    for label in np.unique(np.concatenate((labels[0, :], labels[-1, :], labels[:, 0], labels[:, -1]))):
        if label != 0:
            background_labels.add(int(label))
    background = np.isin(labels, list(background_labels)) if background_labels else np.zeros((h, w), dtype=bool)
    alpha = rgba[:, :, 3].copy()
    alpha[background] = 0

    # Remove any corner watermark or stray marks outside the main clown shape.
    # Keep secondary costume/shadow components only when they sit close to the
    # main silhouette; this avoids retaining a logo isolated in the cell corner.
    foreground = (alpha > 0).astype(np.uint8)
    n, component_labels, component_stats, _ = cv2.connectedComponentsWithStats(foreground, connectivity=8)
    if n > 1:
        main_label = 1 + int(np.argmax(component_stats[1:, cv2.CC_STAT_AREA]))
        x = int(component_stats[main_label, cv2.CC_STAT_LEFT])
        y = int(component_stats[main_label, cv2.CC_STAT_TOP])
        cw = int(component_stats[main_label, cv2.CC_STAT_WIDTH])
        ch = int(component_stats[main_label, cv2.CC_STAT_HEIGHT])
        pad = max(8, int(round(max(cw, ch) * 0.08)))
        bounds = (max(0, x - pad), max(0, y - pad), min(w, x + cw + pad), min(h, y + ch + pad))
        keep_labels = {main_label}
        for label in range(1, n):
            if label == main_label:
                continue
            lx = int(component_stats[label, cv2.CC_STAT_LEFT])
            ly = int(component_stats[label, cv2.CC_STAT_TOP])
            lw = int(component_stats[label, cv2.CC_STAT_WIDTH])
            lh = int(component_stats[label, cv2.CC_STAT_HEIGHT])
            area = int(component_stats[label, cv2.CC_STAT_AREA])
            intersects = lx < bounds[2] and lx + lw > bounds[0] and ly < bounds[3] and ly + lh > bounds[1]
            if intersects and area >= 3:
                keep_labels.add(label)
        keep = np.isin(component_labels, list(keep_labels))
        alpha[~keep] = 0

    # Remove the last pale fringe pixels that touch transparency. These are
    # white-matted antialias pixels, not the enclosed white costume areas.
    transparent = (alpha == 0).astype(np.uint8)
    adjacent = cv2.dilate(transparent, np.ones((3, 3), np.uint8), iterations=1).astype(bool)
    pale_edge = adjacent & (alpha > 0) & (rgb.min(axis=2) >= 232) & (spread <= 38)
    alpha[pale_edge] = 0
    rgba[:, :, 3] = alpha
    return Image.fromarray(rgba, "RGBA")


def align_frame_to_ground(frame: Image.Image, index: int) -> Image.Image:
    """Translate alpha pixels so their exclusive bottom edge is exactly row 190.

    This changes only the frame's vertical offset. It never scales or edits the
    sprite pixels, so each authored pose keeps its natural head/torso bounce.
    """
    bbox = frame.getchannel("A").getbbox()
    if bbox is None:
        raise AssertionError(f"Frame {index} contains no visible pixels.")
    offset_y = GROUND_ROW - bbox[3]
    if offset_y:
        aligned = Image.new("RGBA", (FRAME, FRAME), (0, 0, 0, 0))
        aligned.alpha_composite(frame, (0, offset_y))
        frame = aligned
    aligned_bbox = frame.getchannel("A").getbbox()
    if aligned_bbox is None or aligned_bbox[3] != GROUND_ROW:
        raise AssertionError(f"Frame {index} failed exact ground alignment: {aligned_bbox}")
    edge = np.array(frame.getchannel("A"))
    if edge[0].max() or edge[-1].max() or edge[:, 0].max() or edge[:, -1].max():
        raise AssertionError(f"Frame {index} has a non-transparent outer edge.")
    return frame


def main() -> None:
    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    source_cells = None
    if not SOURCE.exists():
        if not OUTPUT.exists():
            raise FileNotFoundError(f"Missing source sprite sheet and normalized strip: {SOURCE}")
        with Image.open(OUTPUT) as existing:
            assert existing.size == (FRAME * FRAME_COUNT, FRAME), existing.size
            assert existing.mode == "RGBA", existing.mode
            source_cells = [existing.crop((i * FRAME, 0, (i + 1) * FRAME, FRAME)) for i in range(FRAME_COUNT)]
    else:
        with Image.open(SOURCE) as opened:
            source = opened.convert("RGBA")
    width, height = source.size
    if width < FRAME_COUNT // 2 or height < 2:
        raise ValueError(f"Unexpected source dimensions: {source.size}")

    cells = []
    if source_cells is not None:
        # Re-align the already-generated strip in-place when the temporary
        # white-background source was removed by an earlier preparation run.
        cells = [(frame, index) for index, frame in enumerate(source_cells)]
    else:
        width, height = source.size
        for index in range(FRAME_COUNT):
            row, col = divmod(index, 7)
            x0 = col * width // 7
            x1 = (col + 1) * width // 7
            y0 = row * height // 2
            y1 = (row + 1) * height // 2
            cleaned = remove_white_background(source.crop((x0, y0, x1, y1)))
            bbox = cleaned.getchannel("A").getbbox()
            if bbox is None:
                raise ValueError(f"Frame {index} contains no visible clown pixels.")
            cells.append((cleaned.crop(bbox), index))

    # A single scale is measured over the largest visible extent of all poses.
    max_width = max(frame.width for frame, _ in cells)
    max_height = max(frame.height for frame, _ in cells)
    scale = min(CONTENT_LIMIT / max_width, CONTENT_LIMIT / max_height)
    if not (scale > 0.0):
        raise ValueError(f"Invalid common scale factor: {scale}")

    strip = Image.new("RGBA", (FRAME * FRAME_COUNT, FRAME), (0, 0, 0, 0))
    if source_cells is not None:
        for index, frame in enumerate(source_cells):
            strip.alpha_composite(align_frame_to_ground(frame, index), (index * FRAME, 0))
    else:
        for index, (sprite, _) in enumerate(cells):
            target_w = max(1, int(round(sprite.width * scale)))
            target_h = max(1, int(round(sprite.height * scale)))
            sprite = sprite.resize((target_w, target_h), Image.Resampling.NEAREST)
            target_x = (FRAME - target_w) // 2
            target_y = GROUND_ROW - target_h
            frame = Image.new("RGBA", (FRAME, FRAME), (0, 0, 0, 0))
            frame.alpha_composite(sprite, (target_x, target_y))
            strip.alpha_composite(align_frame_to_ground(frame, index), (index * FRAME, 0))

    strip.save(OUTPUT, format="PNG", optimize=True)
    with Image.open(OUTPUT) as check:
        assert check.size == (2688, 192), check.size
        assert check.mode == "RGBA", check.mode
    if SOURCE.exists():
        SOURCE.unlink()
    mode = "re-aligned existing" if source_cells is not None else "created"
    print(f"{mode.capitalize()} {OUTPUT.relative_to(ROOT)}: 2688x192 RGBA, 14 frames; exact Y=190 ground contact; natural pose heights preserved.")


if __name__ == "__main__":
    main()
