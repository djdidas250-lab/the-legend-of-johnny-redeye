#!/usr/bin/env python3
"""Normalize and clean the authored 2x7 clown walk atlas into a 14-frame RGBA strip."""
from pathlib import Path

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
GROUP_KERNEL = np.ones((9, 9), np.uint8)


def _largest_group_mask(alpha: np.ndarray, index: int) -> np.ndarray:
    """Keep one clown group using the smoke test's exact visibility semantics.

    Godot counts only pixels with normalized alpha > 0.01 and expands each
    visible pixel by four pixels in every direction (a 9x9 square). Match
    both rules here so faint antialias bridges cannot hide real fragments
    from the smoke test. Legitimate nearby parts remain grouped by the same
    four-pixel expansion; anything outside the main expanded group is removed.
    """
    # Image alpha is 8-bit. Godot's strict alpha > 0.01 test therefore means
    # alpha >= 3; values 0..2 must not participate in grouping or survive.
    foreground = (alpha >= 3).astype(np.uint8)
    grouped = cv2.dilate(foreground, GROUP_KERNEL, iterations=1)
    count, labels, stats, _ = cv2.connectedComponentsWithStats(grouped, connectivity=8)
    if count <= 1:
        raise ValueError(f"Frame {index} contains no visible clown silhouette.")
    group_label = 1 + int(np.argmax(stats[1:, cv2.CC_STAT_AREA]))
    main_group = labels == group_label

    # Retain only test-visible source pixels in the selected expanded group.
    keep = (foreground > 0) & main_group
    cleaned = np.where(keep, alpha, 0).astype(np.uint8)
    if not np.any(cleaned):
        raise ValueError(f"Frame {index} lost its main clown silhouette during cleanup.")

    # Verify the retained pixels still form exactly one component after the
    # same 9x9 expansion used by gameplay_smoke_test.gd.
    retained = (cleaned >= 3).astype(np.uint8)
    verified = cv2.dilate(retained, GROUP_KERNEL, iterations=1)
    verify_count, verify_labels = cv2.connectedComponents(verified, connectivity=8)
    if verify_count != 2:
        raise AssertionError(
            f"Frame {index} contains {verify_count - 1} grouped silhouettes after cleanup."
        )
    return cleaned

def clean_cell(cell: Image.Image, index: int) -> Image.Image:
    rgba = np.array(cell.convert("RGBA"), dtype=np.uint8)
    rgb = rgba[:, :, :3]
    spread = rgb.max(axis=2).astype(np.int16) - rgb.min(axis=2).astype(np.int16)
    near_white = ((rgb.min(axis=2) >= 218) & (spread <= 48)).astype(np.uint8)
    _, labels, _, _ = cv2.connectedComponentsWithStats(near_white, connectivity=8)
    h, w = near_white.shape
    border_labels = np.unique(np.concatenate((labels[0, :], labels[-1, :], labels[:, 0], labels[:, -1])))
    background_labels = border_labels[border_labels != 0]
    if background_labels.size:
        rgba[:, :, 3][np.isin(labels, background_labels)] = 0

    alpha = _largest_group_mask(rgba[:, :, 3], index)
    # Remove pale matte pixels adjacent to transparency without erasing enclosed
    # white costume details.
    transparent = (alpha == 0).astype(np.uint8)
    adjacent = cv2.dilate(transparent, np.ones((3, 3), np.uint8), iterations=1).astype(bool)
    pale = adjacent & (alpha > 0) & (rgb.min(axis=2) >= 232) & (spread <= 38)
    alpha[pale] = 0
    rgba[:, :, 3] = alpha
    return Image.fromarray(rgba, "RGBA")


def upper_body_center(frame: Image.Image, index: int) -> float:
    """Return the alpha-weighted center of head/torso, ignoring wide limbs."""
    alpha = np.asarray(frame.getchannel("A"), dtype=np.uint8)
    ys, xs = np.nonzero(alpha)
    if len(xs) == 0:
        raise ValueError(f"Frame {index} contains no visible clown pixels.")
    top, bottom = int(ys.min()), int(ys.max()) + 1
    upper_limit = top + max(1, int(round((bottom - top) * 0.62)))
    upper = alpha[:upper_limit, :]
    weights = upper.astype(np.float64)
    total = float(weights.sum())
    if total <= 0.0:
        raise ValueError(f"Frame {index} has no upper-body pixels for centering.")
    columns = np.arange(FRAME, dtype=np.float64)
    return float((weights.sum(axis=0) * columns).sum() / total)


def _remove_foot_band_fragments(alpha: np.ndarray, index: int) -> np.ndarray:
    """Remove detached neighbouring-pose debris from the aligned foot band.

    The gameplay smoke test expands pixels by four pixels before grouping.
    That tolerance can admit a clipped shoe tip sitting beside an otherwise
    connected foot. Once aligned, the largest raw-alpha component should be
    the clown's continuous body/legs/feet. If it reaches the ground band, any
    other component wholly confined to that band is a stray fragment and is
    removed. If the authored pose has no connected component reaching the
    ground band, preserve its two largest isolated foot masses instead.
    """
    visible = (alpha >= 3).astype(np.uint8)
    count, labels, stats, _ = cv2.connectedComponentsWithStats(visible, connectivity=8)
    if count <= 1:
        raise ValueError(f"Frame {index} has no visible pixels during foot cleanup.")
    main_label = 1 + int(np.argmax(stats[1:, cv2.CC_STAT_AREA]))
    main_top = int(stats[main_label, cv2.CC_STAT_TOP])
    main_height = int(stats[main_label, cv2.CC_STAT_HEIGHT])
    main_bottom = main_top + main_height - 1
    foot_top = max(0, GROUND_ROW - 36)
    candidates: list[tuple[int, int]] = []
    for label in range(1, count):
        if label == main_label:
            continue
        y = int(stats[label, cv2.CC_STAT_TOP])
        height = int(stats[label, cv2.CC_STAT_HEIGHT])
        bottom = y + height - 1
        area = int(stats[label, cv2.CC_STAT_AREA])
        if y >= foot_top and bottom <= GROUND_ROW and area > 0:
            candidates.append((area, label))
    if not candidates:
        return alpha
    candidates.sort(reverse=True)
    # When the main connected clown silhouette reaches the ground, all
    # additional fully-isolated objects in the foot band are clipping debris.
    # Otherwise, two separate feet may be legitimate; retain the two largest.
    keep_labels = set() if main_bottom >= foot_top else {label for _, label in candidates[:2]}
    cleaned = alpha.copy()
    removed = 0
    for _, label in candidates:
        if label in keep_labels:
            continue
        component = labels == label
        removed += int(component.sum())
        cleaned[component] = 0
    if removed:
        print(f"Frame {index}: removed {removed} detached foot-band fragment pixels.")
    return cleaned

def normalize_frame(frame: Image.Image, index: int) -> Image.Image:
    bbox = frame.getchannel("A").getbbox()
    if bbox is None:
        raise ValueError(f"Frame {index} contains no visible clown pixels.")
    # Translate by upper-body center, not the full pose bounds: extended legs and
    # swinging arms no longer pull the torso sideways between adjacent frames.
    center_x = upper_body_center(frame, index)
    offset_x = int(round((FRAME - 1) / 2.0 - center_x))
    offset_y = GROUND_ROW - bbox[3]
    normalized = Image.new("RGBA", (FRAME, FRAME), (0, 0, 0, 0))
    normalized.alpha_composite(frame, (offset_x, offset_y))
    aligned_bbox = normalized.getchannel("A").getbbox()
    if aligned_bbox is None or aligned_bbox[3] != GROUND_ROW:
        raise AssertionError(f"Frame {index} failed exact ground alignment: {aligned_bbox}")
    alpha = np.asarray(normalized.getchannel("A"))
    if alpha[0].max() or alpha[-1].max() or alpha[:, 0].max() or alpha[:, -1].max():
        raise AssertionError(f"Frame {index} touches the 192x192 canvas edge.")
    # Remove clipped neighbouring-pose fragments that sit close enough to
    # pass the smoke test's four-pixel grouping tolerance but are detached in
    # the actual foot area. Keep up to two genuine foot masses if both feet are
    # separate; connected legs/body and natural pose heights remain unchanged.
    alpha = _remove_foot_band_fragments(alpha, index)
    normalized.putalpha(Image.fromarray(alpha, "L"))
    # Re-run the grouped-silhouette check after translation and foot cleanup.
    _largest_group_mask(alpha, index)
    return normalized


def main() -> None:
    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    cells: list[Image.Image] = []
    if SOURCE.exists():
        with Image.open(SOURCE) as opened:
            source = opened.convert("RGBA")
            width, height = source.size
            if width < 7 or height < 2:
                raise ValueError(f"Unexpected source dimensions: {source.size}")
            for index in range(FRAME_COUNT):
                row, col = divmod(index, 7)
                x0, x1 = col * width // 7, (col + 1) * width // 7
                y0, y1 = row * height // 2, (row + 1) * height // 2
                cells.append(clean_cell(source.crop((x0, y0, x1, y1)), index))
    else:
        if not OUTPUT.exists():
            raise FileNotFoundError(f"Missing original source and normalized strip: {SOURCE}")
        with Image.open(OUTPUT) as existing:
            if existing.size != (FRAME * FRAME_COUNT, FRAME) or existing.mode != "RGBA":
                raise ValueError(f"Unexpected existing strip: {existing.size}, {existing.mode}")
            for index in range(FRAME_COUNT):
                raw = existing.crop((index * FRAME, 0, (index + 1) * FRAME, FRAME))
                cells.append(clean_cell(raw, index))

    # A common scale preserves consistent character height across all poses.
    cropped = []
    for index, cell in enumerate(cells):
        bbox = cell.getchannel("A").getbbox()
        if bbox is None:
            raise ValueError(f"Frame {index} is empty after component cleanup.")
        cropped.append((cell.crop(bbox), index))
    max_width = max(frame.width for frame, _ in cropped)
    max_height = max(frame.height for frame, _ in cropped)
    scale = min(CONTENT_LIMIT / max_width, CONTENT_LIMIT / max_height)
    if scale <= 0.0:
        raise ValueError(f"Invalid common scale factor: {scale}")

    strip = Image.new("RGBA", (FRAME * FRAME_COUNT, FRAME), (0, 0, 0, 0))
    for sprite, index in cropped:
        target_size = (max(1, int(round(sprite.width * scale))), max(1, int(round(sprite.height * scale))))
        sprite = sprite.resize(target_size, Image.Resampling.NEAREST)
        frame = Image.new("RGBA", (FRAME, FRAME), (0, 0, 0, 0))
        frame.alpha_composite(sprite, ((FRAME - target_size[0]) // 2, GROUND_ROW - target_size[1]))
        # Recenter after scaling using the same head/torso anchor for all poses.
        center_x = upper_body_center(frame, index)
        dx = int(round((FRAME - 1) / 2.0 - center_x))
        if dx:
            shifted = Image.new("RGBA", (FRAME, FRAME), (0, 0, 0, 0))
            shifted.alpha_composite(frame, (dx, 0))
            frame = shifted
        frame = normalize_frame(frame, index)
        strip.alpha_composite(frame, (index * FRAME, 0))

    strip.save(OUTPUT, format="PNG", optimize=True)
    with Image.open(OUTPUT) as check:
        assert check.size == (2688, 192), check.size
        assert check.mode == "RGBA", check.mode
        for index in range(FRAME_COUNT):
            cell = check.crop((index * FRAME, 0, (index + 1) * FRAME, FRAME))
            alpha = np.asarray(cell.getchannel("A"))
            assert not alpha[0].any() and not alpha[-1].any() and not alpha[:, 0].any() and not alpha[:, -1].any()
            _largest_group_mask(alpha, index)
            assert cell.getchannel("A").getbbox()[3] == GROUND_ROW
    print("Generated clean clown_walk_14.png: 2688x192 RGBA, 14 isolated silhouettes, torso-centered, exact Y=190 ground contact; natural pose heights preserved.")


if __name__ == "__main__":
    main()
