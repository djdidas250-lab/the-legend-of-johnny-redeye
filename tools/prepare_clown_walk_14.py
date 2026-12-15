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


def row_foreground_mask(row: np.ndarray) -> np.ndarray:
    """Remove the white atlas background across the complete 1152px row."""
    rgb = row[:, :, :3].astype(np.int16)
    source_alpha = row[:, :, 3]
    # White/near-white pixels are background; use the darkest channel so
    # colored outlines and anti-aliased edges remain part of the silhouette.
    darkness = 255 - rgb.min(axis=2)
    mask = ((darkness >= 18) & (source_alpha >= 8)).astype(np.uint8)
    # Close tiny breaks in anti-aliased outlines without imposing any cell
    # boundaries or cutting off limbs that cross the old 1/7th divisions.
    kernel = cv2.getStructuringElement(cv2.MORPH_ELLIPSE, (3, 3))
    mask = cv2.morphologyEx(mask, cv2.MORPH_CLOSE, kernel)

    # The authored sheet can contain 1-2px of near-white/alpha fringe on
    # the outside of a source row. Treat that fringe as atlas bleed, not as
    # part of a pose. Clear it after morphology so closing cannot restore it.
    # Any silhouette continuing into the 3rd pixel is still caught by the
    # stricter pose-edge guard in locate_row_poses().
    border = 2
    mask[:border, :] = 0
    mask[-border:, :] = 0
    mask[:, :border] = 0
    mask[:, -border:] = 0
    return mask


def locate_row_poses(row: np.ndarray, row_number: int) -> list[tuple[np.ndarray, tuple[int, int, int, int]]]:
    """Group full-row connected components into seven left-to-right poses."""
    mask = row_foreground_mask(row)
    count, labels, stats, centroids = cv2.connectedComponentsWithStats(mask, 8)
    min_area = max(12, int(mask.shape[0] * mask.shape[1] * 0.000015))
    components = []
    for label in range(1, count):
        x, y, w, h, area = (int(v) for v in stats[label])
        if area >= min_area:
            components.append((label, x, y, w, h, area, float(centroids[label][0])))

    if len(components) < COLS:
        raise RuntimeError(
            f"Row {row_number + 1}: found only {len(components)} usable "
            f"foreground components; expected seven clown poses"
        )

    # The seven largest substantial components provide pose anchors. Enforce
    # horizontal separation so detached shoes/hands cannot become duplicate
    # anchors for the same clown.
    ranked = sorted(components, key=lambda item: item[5], reverse=True)
    anchors = []
    min_separation = max(48.0, row.shape[1] / (COLS * 2.4))
    for component in ranked:
        cx = component[6]
        if all(abs(cx - anchor[6]) >= min_separation for anchor in anchors):
            anchors.append(component)
            if len(anchors) == COLS:
                break
    if len(anchors) != COLS:
        raise RuntimeError(
            f"Row {row_number + 1}: could not identify seven distinct silhouette anchors"
        )
    anchors.sort(key=lambda item: item[6])

    # Assign every retained component (including detached costume details) to
    # its nearest anchor. This groups contours over the entire row rather than
    # clipping them at the atlas's former equal-width column guides.
    groups: list[list[int]] = [[] for _ in range(COLS)]
    for component in components:
        nearest = min(range(COLS), key=lambda i: abs(component[6] - anchors[i][6]))
        groups[nearest].append(component[0])

    poses = []
    for pose_index, group in enumerate(groups):
        pose_mask = np.isin(labels, group).astype(np.uint8)
        ys, xs = np.where(pose_mask > 0)
        if len(xs) == 0:
            raise RuntimeError(
                f"Row {row_number + 1}, pose {pose_index + 1}: empty silhouette group"
            )
        x0, x1 = int(xs.min()), int(xs.max()) + 1
        y0, y1 = int(ys.min()), int(ys.max()) + 1
        # A 1-2px outer border is intentionally ignored as background
        # bleed above. Reaching the 3rd pixel is not tolerated: it indicates
        # a genuinely edge-clipped pose rather than harmless atlas fringe.
        if x0 <= 2 or x1 >= row.shape[1] - 2 or y0 <= 2 or y1 >= row.shape[0] - 2:
            raise RuntimeError(
                f"Row {row_number + 1}, pose {pose_index + 1} touches the full-row "
                "atlas edge; refusing a clipped extraction"
            )
        poses.append((pose_mask[y0:y1, x0:x1], (x0, y0, x1, y1)))
    return poses


def main() -> None:
    atlas = np.asarray(load_source(), dtype=np.uint8)
    height, width = atlas.shape[:2]
    if (width, height) != (1152, 864):
        raise RuntimeError(
            f"Expected authored clown atlas 1152x864, got {width}x{height}"
        )

    # The only source partition is the two complete 432px-high rows.
    source_rows = [atlas[0:432, :], atlas[432:864, :]]
    extracted: list[tuple[np.ndarray, np.ndarray, int, int]] = []
    for row_number, source_row in enumerate(source_rows):
        for alpha_mask, (x0, y0, x1, y1) in locate_row_poses(source_row, row_number):
            rgba = source_row[y0:y1, x0:x1].copy()
            # Preserve antialiasing while making the white background truly
            # transparent. The binary component mask defines the full pose.
            rgba[:, :, 3] = np.where(alpha_mask > 0, rgba[:, :, 3], 0).astype(np.uint8)
            extracted.append((rgba, alpha_mask, row_number, y1 - 1))

    if len(extracted) != FRAME_COUNT:
        raise RuntimeError(f"Expected 14 extracted poses, got {len(extracted)}")

    # One shared scale, based on the widest/tallest pose, keeps every frame
    # visually consistent and guarantees transparent side margins.
    widest = max(item[0].shape[1] for item in extracted)
    tallest = max(item[0].shape[0] for item in extracted)
    scale = min(MAX_CONTENT_W / widest, MAX_CONTENT_H / tallest)
    if scale <= 0:
        raise RuntimeError("Invalid shared clown silhouette scale")

    # Preserve the original per-row vertical bounce: each pose's foot position
    # remains offset from that row's lowest detected foot, while the baseline
    # lands on the requested Y=190 ground contact.
    row_foot_baselines = {}
    for row_number in range(ROWS):
        row_bottoms = [
            source_bottom
            for _, mask, source_row_number, source_bottom in extracted
            if source_row_number == row_number
        ]
        row_foot_baselines[row_number] = max(row_bottoms)

    out = np.zeros((FRAME_H, FRAME_W * FRAME_COUNT, 4), dtype=np.uint8)
    for frame_index, (rgba, alpha_mask, row_number, source_bottom) in enumerate(extracted):
        crop_h, crop_w = rgba.shape[:2]
        new_w = max(1, int(round(crop_w * scale)))
        new_h = max(1, int(round(crop_h * scale)))
        resized = cv2.resize(rgba, (new_w, new_h), interpolation=cv2.INTER_LANCZOS4)

        frame = np.zeros((FRAME_H, FRAME_W, 4), dtype=np.uint8)
        dest_x = (FRAME_W - new_w) // 2
        baseline_offset = int(round(
            (row_foot_baselines[row_number] - source_bottom) * scale
        ))
        dest_y = GROUND_ROW - new_h - baseline_offset
        if dest_x < SAFE_MARGIN or dest_x + new_w > FRAME_W - SAFE_MARGIN:
            raise RuntimeError(f"Frame {frame_index + 1} lacks clean transparent side margins")
        if dest_y < 0 or dest_y + new_h > FRAME_H:
            raise RuntimeError(f"Frame {frame_index + 1} would exceed its 256x192 cell")
        frame[dest_y:dest_y + new_h, dest_x:dest_x + new_w] = resized
        out[:, frame_index * FRAME_W:(frame_index + 1) * FRAME_W] = frame

    assert out.shape == (192, 3584, 4), f"Unexpected clown walk output shape: {out.shape}"
    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    Image.fromarray(out, mode="RGBA").save(OUTPUT, format="PNG", optimize=True)
    with Image.open(OUTPUT) as check:
        if check.mode != "RGBA" or check.size != (3584, 192):
            raise RuntimeError(
                f"Saved clown walk sheet must be RGBA 3584x192, got {check.mode} {check.size}"
            )
    print(
        f"Generated {OUTPUT.relative_to(ROOT)}: 3584x192 RGBA, "
        f"14 full-row poses, shared scale={scale:.5f}, ground Y={GROUND_ROW}"
    )


if __name__ == "__main__":
    main()
