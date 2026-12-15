#!/usr/bin/env python3
"""Extract fourteen complete clown poses from the authored 2x7 atlas."""
from __future__ import annotations

from io import BytesIO
from pathlib import Path
import subprocess

import cv2
import numpy as np
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "images" / "Clown_walk_new.png"
OUTPUT = ROOT / "images" / "sprites" / "clown_enemy" / "clown_walk_14.png"
FRAME_W, FRAME_H = 256, 192
FRAME_COUNT, ROWS, COLS = 14, 2, 7
GROUND_ROW = 190
SAFE_MARGIN = 8
MAX_CONTENT_W = FRAME_W - SAFE_MARGIN * 2
MAX_CONTENT_H = GROUND_ROW - SAFE_MARGIN


def load_source() -> Image.Image:
    """Load the authored atlas, fetching origin/main on shallow checkouts."""
    if SOURCE.is_file():
        return Image.open(SOURCE).convert("RGBA")

    try:
        has_remote_main = subprocess.run(
            ["git", "show-ref", "--verify", "--quiet", "refs/remotes/origin/main"],
            cwd=ROOT, check=False,
        ).returncode == 0
        if not has_remote_main:
            subprocess.run(
                ["git", "fetch", "origin", "main:refs/remotes/origin/main", "--depth=1"],
                cwd=ROOT, check=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
            )
        raw = subprocess.run(
            ["git", "show", "origin/main:images/Clown_walk_new.png"],
            cwd=ROOT, check=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
        ).stdout
        return Image.open(BytesIO(raw)).convert("RGBA")
    except (subprocess.CalledProcessError, OSError) as exc:
        raise FileNotFoundError(
            "Cannot load images/Clown_walk_new.png locally or from origin/main"
        ) from exc


def cell_bounds(length: int, count: int, index: int) -> tuple[int, int]:
    # Integer partitioning preserves every source pixel when dimensions do
    # not divide evenly by the 7-column grid.
    return round(index * length / count), round((index + 1) * length / count)


def extract_alpha(cell: np.ndarray, frame_index: int) -> np.ndarray:
    """Return a full-figure alpha mask without rectangular frame slicing."""
    h, w = cell.shape[:2]
    source_alpha = cell[:, :, 3]
    if int(source_alpha.max()) > int(source_alpha.min()):
        alpha = source_alpha.copy()
        alpha[alpha < 8] = 0
        mask = (alpha > 0).astype(np.uint8)
    else:
        # Opaque atlas: GrabCut separates the complete foreground silhouette
        # from the cell background. A one-pixel definite-background guard is
        # used only as a segmentation seed, never as an output crop.
        bgr = cv2.cvtColor(cell[:, :, :3], cv2.COLOR_RGB2BGR)
        labels = np.full((h, w), cv2.GC_PR_FGD, dtype=np.uint8)
        labels[:2, :] = cv2.GC_BGD
        labels[-2:, :] = cv2.GC_BGD
        labels[:, :2] = cv2.GC_BGD
        labels[:, -2:] = cv2.GC_BGD
        # Pixels in the extreme outer ring are background seeds; the interior
        # remains probable foreground so narrow limbs and coat tails survive.
        bg_model = np.zeros((1, 65), np.float64)
        fg_model = np.zeros((1, 65), np.float64)
        try:
            cv2.grabCut(
                bgr, labels, None, bg_model, fg_model, 8, cv2.GC_INIT_WITH_MASK
            )
        except cv2.error as exc:
            raise RuntimeError(f"GrabCut failed for clown frame {frame_index + 1}") from exc
        mask = np.isin(labels, (cv2.GC_FGD, cv2.GC_PR_FGD)).astype(np.uint8)

    # Retain all meaningful connected components (hands, shoes, and coat
    # tails can be detached by anti-aliased edges); discard only tiny noise.
    count, components, stats, _ = cv2.connectedComponentsWithStats(mask, 8)
    cleaned = np.zeros_like(mask)
    min_area = max(3, int(h * w * 0.000015))
    for label in range(1, count):
        if stats[label, cv2.CC_STAT_AREA] >= min_area:
            cleaned[components == label] = 1

    ys, xs = np.where(cleaned > 0)
    if len(xs) == 0:
        raise RuntimeError(f"No clown silhouette detected in frame {frame_index + 1}")

    # If foreground reaches the source-cell edge, stop instead of silently
    # cutting off a hand, shoe, or coat tail at the atlas boundary.
    if xs.min() <= 1 or ys.min() <= 1 or xs.max() >= w - 2 or ys.max() >= h - 2:
        raise RuntimeError(
            f"Clown frame {frame_index + 1} silhouette touches its source-cell "
            "edge; refusing a clipped extraction"
        )

    return cleaned


def main() -> None:
    atlas = np.asarray(load_source(), dtype=np.uint8)
    height, width = atlas.shape[:2]
    if (width, height) != (1152, 864):
        raise RuntimeError(
            f"Expected authored 2x7 clown atlas 1152x864, got {width}x{height}"
        )

    out = np.zeros((FRAME_H, FRAME_W * FRAME_COUNT, 4), dtype=np.uint8)
    for frame_index in range(FRAME_COUNT):
        row, col = divmod(frame_index, COLS)
        x0, x1 = cell_bounds(width, COLS, col)
        y0, y1 = cell_bounds(height, ROWS, row)
        source_cell = atlas[y0:y1, x0:x1]
        alpha_mask = extract_alpha(source_cell, frame_index)

        ys, xs = np.where(alpha_mask > 0)
        x_min, x_max = int(xs.min()), int(xs.max()) + 1
        y_min, y_max = int(ys.min()), int(ys.max()) + 1
        rgba = source_cell[y_min:y_max, x_min:x_max].copy()
        local_alpha = alpha_mask[y_min:y_max, x_min:x_max] * 255
        rgba[:, :, 3] = local_alpha.astype(np.uint8)

        # Keep the entire silhouette; scale uniformly and center horizontally.
        crop_h, crop_w = rgba.shape[:2]
        scale = min(MAX_CONTENT_W / crop_w, MAX_CONTENT_H / crop_h)
        new_w = max(1, int(round(crop_w * scale)))
        new_h = max(1, int(round(crop_h * scale)))
        resized = cv2.resize(rgba, (new_w, new_h), interpolation=cv2.INTER_LANCZOS4)

        frame = np.zeros((FRAME_H, FRAME_W, 4), dtype=np.uint8)
        dest_x = (FRAME_W - new_w) // 2
        dest_y = GROUND_ROW - new_h
        if dest_x < 0 or dest_y < 0 or dest_x + new_w > FRAME_W or dest_y + new_h > FRAME_H:
            raise RuntimeError(f"Frame {frame_index + 1} would exceed its 256x192 cell")
        frame[dest_y:dest_y + new_h, dest_x:dest_x + new_w] = resized
        out[:, frame_index * FRAME_W:(frame_index + 1) * FRAME_W] = frame

    # This is the required hard contract: 14 RGBA cells, each 256x192.
    assert out.shape == (192, 3584, 4), f"Unexpected clown walk output shape: {out.shape}"
    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    Image.fromarray(out, mode="RGBA").save(OUTPUT, format="PNG", optimize=True)

    # Re-open the written PNG so a truncated or incorrectly encoded output
    # cannot pass the generator step.
    with Image.open(OUTPUT) as check:
        if check.mode != "RGBA" or check.size != (3584, 192):
            raise RuntimeError(
                f"Saved clown walk sheet must be RGBA 3584x192, got {check.mode} {check.size}"
            )
    print(f"Generated {OUTPUT.relative_to(ROOT)}: 3584x192 RGBA, 14 frames, ground Y={GROUND_ROW}")


if __name__ == "__main__":
    main()
