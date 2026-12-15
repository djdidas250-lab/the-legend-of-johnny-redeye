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
MAX_CONTENT_WIDTH, MAX_CONTENT_HEIGHT = FRAME_W - 16, 184
CLOSE_KERNEL = cv2.getStructuringElement(cv2.MORPH_ELLIPSE, (13, 13))
GROUP_KERNEL = np.ones((9, 9), np.uint8)


def load_source() -> Image.Image:
    if SOURCE.exists():
        return Image.open(SOURCE).convert("RGBA")
    errors = []
    for ref in ("main", "origin/main"):
        try:
            raw = subprocess.run(["git", "show", f"{ref}:images/Clown_walk_new.png"], cwd=ROOT,
                                 check=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE).stdout
            return Image.open(BytesIO(raw)).convert("RGBA")
        except (subprocess.CalledProcessError, OSError) as exc:
            errors.append(f"{ref}: {exc}")
    raise FileNotFoundError("Missing Clown_walk_new.png locally and from main: " + "; ".join(errors))


def foreground_mask(source: Image.Image) -> np.ndarray:
    rgba = np.asarray(source, dtype=np.uint8).copy()
    rgb = rgba[:, :, :3]
    spread = rgb.max(axis=2).astype(np.int16) - rgb.min(axis=2).astype(np.int16)
    near_white = ((rgb.min(axis=2) >= 218) & (spread <= 48)).astype(np.uint8)
    _, labels, _, _ = cv2.connectedComponentsWithStats(near_white, connectivity=8)
    border = np.unique(np.concatenate((labels[0], labels[-1], labels[:, 0], labels[:, -1])))
    border = border[border != 0]
    if border.size:
        rgba[:, :, 3][np.isin(labels, border)] = 0
    return (rgba[:, :, 3] >= 3).astype(np.uint8)


def extract_poses(source: Image.Image) -> list[Image.Image]:
    mask = foreground_mask(source)
    closed = cv2.morphologyEx(mask, cv2.MORPH_CLOSE, CLOSE_KERNEL, iterations=1)
    _, labels, _, centroids = cv2.connectedComponentsWithStats(closed, connectivity=8)
    height, width = mask.shape
    anchors = [((col + 0.5) * width / COLS, (row + 0.5) * height / ROWS)
               for row in range(ROWS) for col in range(COLS)]
    assignments: list[list[int]] = [[] for _ in range(FRAME_COUNT)]
    for label in range(1, int(labels.max()) + 1):
        ys, xs = np.where(labels == label)
        if len(xs) < 3:
            continue
        cx, cy = centroids[label]
        distances = [((cx - sx) / (width / COLS)) ** 2 + ((cy - sy) / (height / ROWS)) ** 2
                     for sx, sy in anchors]
        assignments[int(np.argmin(distances))].append(label)
    rgb = np.asarray(source.convert("RGB"), dtype=np.uint8)
    poses = []
    for index, component_labels in enumerate(assignments):
        if not component_labels:
            raise ValueError(f"Pose {index + 1:02d} has no assigned silhouette components.")
        pose_alpha = np.where(np.isin(labels, component_labels), mask * 255, 0).astype(np.uint8)
        ys, xs = np.nonzero(pose_alpha)
        if len(xs) == 0:
            raise ValueError(f"Pose {index + 1:02d} is empty after grouping.")
        x0, x1 = max(0, int(xs.min()) - 2), min(width, int(xs.max()) + 3)
        y0, y1 = max(0, int(ys.min()) - 2), min(height, int(ys.max()) + 3)
        rgba = np.zeros((y1-y0, x1-x0, 4), dtype=np.uint8)
        rgba[:, :, :3] = rgb[y0:y1, x0:x1]
        rgba[:, :, 3] = pose_alpha[y0:y1, x0:x1]
        poses.append(Image.fromarray(rgba, "RGBA"))
    return poses


def normalize_poses(poses: list[Image.Image]) -> list[Image.Image]:
    boxes = [pose.getchannel("A").getbbox() for pose in poses]
    if any(box is None for box in boxes):
        raise ValueError("At least one pose has no visible alpha bounds.")
    widest = max(box[2] - box[0] for box in boxes)
    tallest = max(box[3] - box[1] for box in boxes)
    scale = min(MAX_CONTENT_WIDTH / widest, MAX_CONTENT_HEIGHT / tallest)
    if scale <= 0:
        raise ValueError(f"Invalid common scale: {scale}")
    result = []
    for index, (pose, box) in enumerate(zip(poses, boxes)):
        sprite = pose.crop(box)
        size = (max(1, round(sprite.width * scale)), max(1, round(sprite.height * scale)))
        sprite = sprite.resize(size, Image.Resampling.NEAREST)
        frame = Image.new("RGBA", (FRAME_W, FRAME_H), (0, 0, 0, 0))
        frame.alpha_composite(sprite, ((FRAME_W-size[0])//2, GROUND_ROW-size[1]))
        alpha = np.asarray(frame.getchannel("A"))
        closed = cv2.morphologyEx((alpha >= 3).astype(np.uint8), cv2.MORPH_CLOSE,
                                  cv2.getStructuringElement(cv2.MORPH_ELLIPSE, (13, 13)))
        n, labels, stats, _ = cv2.connectedComponentsWithStats(closed, connectivity=8)
        if n <= 1:
            raise ValueError(f"Pose {index+1:02d} lost all visible pixels.")
        main = 1 + int(np.argmax(stats[1:, cv2.CC_STAT_AREA]))
        cleaned = np.where(labels == main, alpha, 0).astype(np.uint8)
        frame.putalpha(Image.fromarray(cleaned, "L"))
        bounds = frame.getchannel("A").getbbox()
        if bounds is None or bounds[3] != GROUND_ROW:
            raise AssertionError(f"Pose {index+1:02d} failed Y=190 ground alignment: {bounds}")
        if cleaned[0].any() or cleaned[-1].any() or cleaned[:, 0].any() or cleaned[:, -1].any():
            raise AssertionError(f"Pose {index+1:02d} touches a frame border.")
        expanded = cv2.dilate((cleaned >= 3).astype(np.uint8), GROUP_KERNEL, iterations=1)
        final_count, _, _, _ = cv2.connectedComponentsWithStats(expanded, connectivity=8)
        if final_count != 2:
            raise AssertionError(f"Pose {index+1:02d} has {final_count-1} disconnected groups after cleanup.")
        component_count = len(component_labels)
        print(f"Frame {index+1:02d}: width={bounds[2]-bounds[0]} height={bounds[3]-bounds[1]} "
              f"components={component_count} left_border={bool(cleaned[:, 0].any())} "
              f"right_border={bool(cleaned[:, -1].any())}")
        result.append(frame)
    return result


def main() -> None:
    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    source = load_source()
    if source.size != (1152, 864):
        raise ValueError(f"Expected 1152x864 source, got {source.size}")
    frames = normalize_poses(extract_poses(source))
    strip = Image.new("RGBA", (FRAME_W * FRAME_COUNT, FRAME_H), (0, 0, 0, 0))
    for index, frame in enumerate(frames):
        strip.alpha_composite(frame, (index * FRAME_W, 0))
    strip.save(OUTPUT, format="PNG", optimize=True)
    with Image.open(OUTPUT) as check:
        if check.size != (3584, 192) or check.mode != "RGBA":
            raise AssertionError(f"Unexpected strip: {check.size}, {check.mode}")
    print("Generated clown_walk_14.png: 3584x192 RGBA, 14 full-pose frames, uniform scale, ground Y=190.")


if __name__ == "__main__":
    main()
