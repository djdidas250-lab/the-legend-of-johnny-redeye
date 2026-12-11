#!/usr/bin/env python3
"""Build John's runtime animation atlases only from the three supplied reference images."""
from pathlib import Path
import numpy as np
from PIL import Image
from scipy import ndimage

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "images" / "sprites"
SIDE = ROOT / "images" / "image_d56e8eed.jpg"
NEW_SIDE_WALK = ROOT / "images" / "image_d65bb2ce.jpg"
ALT = ROOT / "images" / "image_276b3fc9.jpg"
SLING = ROOT / "images" / "Gemini_Generated_Image_hh4gsnhh4gsnhh4g.jpeg"
NEW_WALK = ROOT / "images" / "Johnny walk.png"
NEW_ATTACK = ROOT / "images" / "Johnny attack .png"
NEW_FALL = ROOT / "images" / "Johnny fall.png"
NEW_SLINGSHOT = ROOT / "images" / "Johnny Slingshot walk.png"
NEW_WALK_ATTACK = ROOT / "images" / "Johnny walking attacks.png"
NEW_WALK_UP = ROOT / "images" / "Johnny walk up.png"
NEW_WALK_DOWN = ROOT / "images" / "Johnny walk down.png"
CANVAS = (512, 184)
FOOT_Y = 166
VISIBLE_HEIGHT = 164


def remove_connected_neutral_matte(image):
    rgba = np.asarray(image.convert("RGBA")).copy()
    rgb = rgba[:, :, :3].astype(np.int16)
    # Remove only unmistakable near-white background pixels. John's shirt is white;
    # the previous broad neutral threshold erased shirt highlights and seams.
    neutral = ((rgb.max(axis=2) - rgb.min(axis=2) <= 10) &
               (rgb.min(axis=2) >= 242))
    edge = np.zeros(neutral.shape, dtype=bool)
    edge[0, :] = edge[-1, :] = True
    edge[:, 0] = edge[:, -1] = True
    matte = ndimage.binary_propagation(
        edge & neutral, mask=neutral, structure=np.ones((3, 3), dtype=bool))
    rgba[matte, 3] = 0

    # Decontaminate the one-pixel pale-neutral fringe left by JPEG/white-matte
    # blending. Only touch near-neutral pixels directly beside removed matte;
    # saturated skin/clothing colours and the opaque interior remain unchanged.
    fringe = ndimage.binary_dilation(matte, structure=np.ones((3, 3), dtype=bool)) & ~matte
    edge_rgb = rgba[:, :, :3].astype(np.float32)
    low = edge_rgb.min(axis=2)
    high = edge_rgb.max(axis=2)
    fringe_pixels = fringe & (low >= 175.0) & ((high - low) <= 38.0)
    if np.any(fringe_pixels):
        # For a white matte, observed = foreground*alpha + 255*(1-alpha).
        # Recover foreground colour and alpha rather than leaving a pale halo.
        alpha = (255.0 - low[fringe_pixels]).clip(20.0, 255.0) / 255.0
        matte_level = 255.0 * (1.0 - alpha)
        foreground = (edge_rgb[fringe_pixels] - matte_level[:, None]) / alpha[:, None]
        rgba[fringe_pixels, :3] = np.clip(foreground, 0.0, 255.0).astype(np.uint8)
        rgba[fringe_pixels, 3] = np.minimum(
            rgba[fringe_pixels, 3],
            np.round(alpha * 255.0).astype(np.uint8)
        )
    return Image.fromarray(rgba, "RGBA")



def horizontal_components(path, count):
    """Extract complete character silhouettes from the horizontal side-walk sheet."""
    source = remove_connected_neutral_matte(Image.open(path).convert("RGB"))
    alpha = np.asarray(source)[:, :, 3] > 0
    labels, n = ndimage.label(alpha, structure=np.ones((3, 3), dtype=bool))
    objects = ndimage.find_objects(labels)

    # Find the six complete character silhouettes first. The source artwork
    # does not keep every fist inside an evenly divided cell, so fixed-width
    # slicing can cut off the leading knuckles on the first pose.
    components = []
    for label, sl in enumerate(objects, 1):
        if sl is None:
            continue
        ys, xs = sl
        area = int(np.count_nonzero(labels[sl] == label))
        if area >= 1000:
            components.append([xs.start, xs.stop, ys.start, ys.stop, area, label])
    components.sort(key=lambda item: item[4], reverse=True)
    if len(components) < count:
        raise RuntimeError(
            f"{Path(path).name}: expected {count} character silhouettes, found {len(components)}"
        )
    components = components[:count]

    # Attach small detached details (such as a separated chain/shoe edge) to
    # their nearest character, but never merge two substantial character poses.
    for label, sl in enumerate(objects, 1):
        if sl is None:
            continue
        ys, xs = sl
        area = int(np.count_nonzero(labels[sl] == label))
        if area >= 1000:
            continue
        nearest = None
        best_gap = 10**9
        for index, box in enumerate(components):
            dx = max(box[0] - xs.stop, xs.start - box[1], 0)
            dy = max(box[2] - ys.stop, ys.start - box[3], 0)
            gap = dx + dy
            if gap < best_gap:
                best_gap, nearest = gap, index
        if nearest is not None and best_gap <= 24:
            box = components[nearest]
            box[0] = min(box[0], xs.start)
            box[1] = max(box[1], xs.stop)
            box[2] = min(box[2], ys.start)
            box[3] = max(box[3], ys.stop)

    components.sort(key=lambda item: item[0])
    frames = []
    for x0, x1, y0, y1, _area, _label in components:
        frames.append(source.crop((x0, y0, x1, y1)))
    return frames


def row_components(path, row, count):
    source = Image.open(path).convert("RGB")
    y0, y1 = round(row * source.height / 4), round((row + 1) * source.height / 4)
    band = remove_connected_neutral_matte(source.crop((0, y0, source.width, y1)))
    alpha = np.asarray(band)[:, :, 3] > 0
    labels, n = ndimage.label(alpha, structure=np.ones((3, 3), dtype=bool))
    objects = ndimage.find_objects(labels)
    found = []
    for label, sl in enumerate(objects, 1):
        if sl is None:
            continue
        ys, xs = sl
        area = int(np.count_nonzero(labels[sl] == label))
        if area >= 450:
            found.append((xs.start, xs.stop, ys.start, ys.stop, area, label))
    # Merge small detached effects/limbs into the nearest substantial silhouette.
    boxes = [list(v) for v in found]
    for label, sl in enumerate(objects, 1):
        if sl is None:
            continue
        ys, xs = sl
        area = int(np.count_nonzero(labels[sl] == label))
        if area >= 450:
            continue
        candidate = None
        best = 10**9
        for i, b in enumerate(boxes):
            dx = max(b[0] - xs.stop, xs.start - b[1], 0)
            dy = max(b[2] - ys.stop, ys.start - b[3], 0)
            gap = dx + dy
            if gap < best:
                best, candidate = gap, i
        if candidate is not None and best <= 24:
            b = boxes[candidate]
            b[0], b[1] = min(b[0], xs.start), max(b[1], xs.stop)
            b[2], b[3] = min(b[2], ys.start), max(b[3], ys.stop)
    boxes.sort(key=lambda b: b[0])
    if len(boxes) != count:
        raise RuntimeError(f"{Path(path).name} row {row + 1}: expected {count} poses, found {len(boxes)}; boxes={boxes}")
    frames = []
    for x0, x1, yy0, yy1, _area, label in boxes:
        # Crop the entire connected pose, including any adjacent detached details.
        crop = band.crop((x0, yy0, x1, yy1))
        frames.append(crop)
    return frames


def clean_depth_underarm_white_specks(frame):
    """Remove residual white matte slivers in each depth-walk underarm gap.

    The first pass only removed detached white islands. Some remaining slivers
    touch the shirt edge by a one-pixel bridge, so they were incorrectly
    classified as shirt. Build a stable shirt core by eroding the near-white
    mask, then preserve only pixels supported by that core inside the narrow
    underarm zones. The rest of the shirt and both sleeves are untouched.
    """
    rgba = np.asarray(frame.convert("RGBA")).copy()
    rgb = rgba[:, :, :3].astype(np.int16)
    visible = rgba[:, :, 3] > 0
    near_white = (
        visible &
        (rgb.min(axis=2) >= 226) &
        ((rgb.max(axis=2) - rgb.min(axis=2)) <= 32)
    )
    if not np.any(near_white):
        return frame

    height, width = near_white.shape
    # Erosion breaks the thin one-pixel bridges that caused stray matte pixels
    # to join the shirt component. The shirt's broad interior remains.
    core = ndimage.binary_erosion(
        near_white, structure=np.ones((3, 3), dtype=bool), iterations=1,
        border_value=0
    )
    labels, count = ndimage.label(core, structure=np.ones((3, 3), dtype=bool))
    if count == 0:
        return frame
    sizes = np.bincount(labels.ravel())
    sizes[0] = 0
    shirt_core = labels == int(np.argmax(sizes))
    supported = ndimage.binary_dilation(
        shirt_core, structure=np.ones((3, 3), dtype=bool), iterations=2
    )

    # These narrow bands follow the inner arm/body seams in the extracted
    # three-frame poses. They exclude the central shirt and outer sleeve edges.
    yy, xx = np.indices((height, width))
    nx = xx / max(width, 1)
    ny = yy / max(height, 1)
    underarm = (
        (ny >= 0.42) & (ny <= 0.84) &
        (((nx >= 0.10) & (nx <= 0.34)) |
         ((nx >= 0.66) & (nx <= 0.90)))
    )
    unsupported_white = near_white & underarm & ~supported
    rgba[unsupported_white, 3] = 0
    return Image.fromarray(rgba, "RGBA")


def _clean_pose(frame):
    rgba = np.asarray(frame.convert("RGBA")).copy()
    # Retain the complete silhouette; discard only isolated compression specks.
    mask = rgba[:, :, 3] > 0
    labels, _ = ndimage.label(mask, structure=np.ones((3, 3), dtype=bool))
    sizes = np.bincount(labels.ravel())
    tiny_labels = np.where((sizes < 10) & (np.arange(len(sizes)) != 0))[0]
    if len(tiny_labels):
        rgba[np.isin(labels, tiny_labels), 3] = 0
    art = Image.fromarray(rgba, "RGBA")
    bounds = art.getbbox()
    if not bounds:
        raise RuntimeError("Empty animation pose")
    return art.crop(bounds)


def write_strip(frames, name, shared_scale, keep_main_component_only=False, per_frame_scale_multipliers=None):
    """Write frames on a shared baseline, optionally normalizing pose area per frame."""
    cleaned = [_clean_pose(frame) for frame in frames]
    if per_frame_scale_multipliers is not None and len(per_frame_scale_multipliers) != len(cleaned):
        raise RuntimeError(f"{name}: per-frame scale count does not match frame count")
    strip = Image.new("RGBA", (CANVAS[0] * len(cleaned), CANVAS[1]), (0, 0, 0, 0))
    for i, art in enumerate(cleaned):
        frame_scale = shared_scale
        if per_frame_scale_multipliers is not None:
            frame_scale *= per_frame_scale_multipliers[i]
        size = (
            max(1, round(art.width * frame_scale)),
            max(1, round(art.height * frame_scale))
        )
        art = art.resize(size, Image.Resampling.LANCZOS)
        if keep_main_component_only:
            # Resampling can split antialiased edge pixels into tiny detached
            # islands. Keep the actual silhouette and discard those fragments.
            rgba = np.asarray(art.convert("RGBA")).copy()
            labels, count = ndimage.label(
                rgba[:, :, 3] > 8, structure=np.ones((3, 3), dtype=bool)
            )
            if count == 0:
                raise RuntimeError(f"{name}: frame {i + 1} became empty after cleanup")
            sizes = np.bincount(labels.ravel())
            sizes[0] = 0
            main_label = int(np.argmax(sizes))
            rgba[labels != main_label, 3] = 0
            art = Image.fromarray(rgba, "RGBA")
            _, check_count = ndimage.label(
                np.asarray(art.getchannel("A")) > 8,
                structure=np.ones((3, 3), dtype=bool)
            )
            if check_count != 1:
                raise RuntimeError(
                    f"{name}: frame {i + 1} retains {check_count} disconnected components"
                )
        cell = Image.new("RGBA", CANVAS, (0, 0, 0, 0))
        cell.alpha_composite(art, ((CANVAS[0] - art.width) // 2, FOOT_Y - art.height))
        strip.alpha_composite(cell, (i * CANVAS[0], 0))
    strip.save(OUT / name, optimize=True)
    print(f"{name}: {len(cleaned)} frames, shared_scale={shared_scale:.5f}, {strip.size}")
    return [
        strip.crop((i * CANVAS[0], 0, (i + 1) * CANVAS[0], CANVAS[1]))
        for i in range(len(cleaned))
    ]


def save_previews(frames, label):
    """Create contact sheets and GIFs from the exact runtime frames."""
    from PIL import ImageDraw
    preview_dir = ROOT / "build" / "johnny_previews"
    preview_dir.mkdir(parents=True, exist_ok=True)
    thumb_size = (256, 184)
    cols = 4
    rows = (len(frames) + cols - 1) // cols
    sheet = Image.new("RGB", (cols * thumb_size[0], rows * thumb_size[1]), (30, 32, 38))
    draw = ImageDraw.Draw(sheet)
    thumbs = []
    for index, frame in enumerate(frames):
        thumb = frame.resize(thumb_size, Image.Resampling.LANCZOS)
        thumbs.append(thumb)
        x, y = (index % cols) * thumb_size[0], (index // cols) * thumb_size[1]
        sheet.paste(thumb, (x, y), thumb)
        draw.rectangle((x + 4, y + 4, x + 30, y + 25), fill=(0, 0, 0))
        draw.text((x + 11, y + 8), str(index + 1), fill=(255, 255, 255))
    sheet.save(preview_dir / f"{label}_contact.png", optimize=True)
    gif_frames = []
    for thumb in thumbs:
        matte = Image.new("RGBA", thumb.size, (30, 32, 38, 255))
        matte.alpha_composite(thumb)
        gif_frames.append(matte.convert("P", palette=Image.Palette.ADAPTIVE, colors=128))
    gif_frames[0].save(
        preview_dir / f"{label}.gif", save_all=True,
        append_images=gif_frames[1:], duration=140, loop=0,
        optimize=True, disposal=2
    )


def build_enemy_compatibility_atlas():
    """Pack the existing enemy construction poses into the runtime's legacy cell size."""
    source_path = OUT / "enemy_construction.png"
    if not source_path.is_file():
        raise FileNotFoundError(source_path)
    # Remove only edge-connected near-white matte pixels and decontaminate
    # their pale fringe before cropping. This preserves white clothing details
    # inside each opponent while eliminating the bright halo around silhouettes.
    # Preserve the source alpha channel. Converting to RGB here turned the
    # transparent canvas into opaque black, producing a black rectangle around
    # every opponent in the game.
    source = remove_connected_neutral_matte(Image.open(source_path).convert("RGBA"))
    frame_w, frame_h = 360, 380
    count = max(1, source.width // frame_w)
    frames = []
    for index in range(count):
        frame = source.crop((index * frame_w, 0, (index + 1) * frame_w, frame_h))
        # Crop from alpha only; hidden RGB values in transparent pixels must not
        # be mistaken for visible sprite content.
        bounds = frame.getchannel("A").getbbox()
        if bounds:
            frame = frame.crop(bounds)
        frame.thumbnail((CANVAS[0] - 16, VISIBLE_HEIGHT), Image.Resampling.LANCZOS)
        cell = Image.new("RGBA", CANVAS, (0, 0, 0, 0))
        cell.alpha_composite(frame, ((CANVAS[0] - frame.width) // 2, FOOT_Y - frame.height))
        frames.append(cell)
    strip = Image.new("RGBA", (CANVAS[0] * len(frames), CANVAS[1]), (0, 0, 0, 0))
    for index, frame in enumerate(frames):
        strip.alpha_composite(frame, (index * CANVAS[0], 0))
    strip.save(OUT / "enemy_updated.png", optimize=True)
    print(f"enemy_updated.png: {len(frames)} existing enemy frames, {strip.size}")




def alpha_grid_pose_frames(path, cols=7, rows=2, keep_main_component_only=False):
    """Extract complete poses from a supplied transparent sprite sheet.

    The PNGs are already transparent. Never key, recolour, erode, decontaminate,
    or otherwise alter their pixels. Fixed grid crops cut off fists, kicks and
    slingshots when a pose extends slightly beyond its nominal cell. Instead,
    identify each complete connected silhouette across the whole sheet, then
    crop its actual alpha bounds and order the poses by row and horizontal
    position. The original alpha values are preserved exactly.
    """
    source = Image.open(path).convert("RGBA")
    alpha = np.asarray(source.getchannel("A")) > 0
    if not np.any(alpha):
        raise RuntimeError(f"{Path(path).name}: no visible pixels in alpha channel")
    if not np.any(~alpha):
        raise RuntimeError(f"{Path(path).name}: alpha channel is fully opaque")

    labels, component_count = ndimage.label(
        alpha, structure=np.ones((3, 3), dtype=bool)
    )
    objects = ndimage.find_objects(labels)
    row_components = {row: [] for row in range(rows)}
    for label, bounds in enumerate(objects, 1):
        if bounds is None:
            continue
        ys, xs = bounds
        area = int(np.count_nonzero(labels[bounds] == label))
        if area < 1000:
            continue
        center_y = (ys.start + ys.stop) / 2.0
        row = int(np.clip(center_y / (source.height / rows), 0, rows - 1))
        row_components[row].append(
            (area, xs.start, ys.start, xs.stop, ys.stop, label)
        )

    frames = []
    for row in range(rows):
        candidates = row_components[row]
        if len(candidates) < cols:
            raise RuntimeError(
                f"{Path(path).name}: row {row + 1} contains only "
                f"{len(candidates)} complete poses; expected {cols}"
            )
        # Keep the largest complete silhouettes in this row. Small detached
        # motion marks and source-sheet specks are not separate animation cells.
        candidates = sorted(candidates, key=lambda item: item[0], reverse=True)[:cols]
        candidates.sort(key=lambda item: item[1])
        for _area, x0, y0, x1, y1, pose_label in candidates:
            pose = source.crop((x0, y0, x1, y1))
            if keep_main_component_only:
                # These supplied fall poses contain detached motion marks and
                # impact debris inside the character's bounding rectangle.
                # Keep only the inspected main silhouette for this sheet.
                pose_rgba = np.asarray(pose).copy()
                pose_labels = labels[y0:y1, x0:x1]
                pose_rgba[pose_labels != pose_label, 3] = 0
                pose = Image.fromarray(pose_rgba, "RGBA")
            if pose.getchannel("A").getbbox() is None:
                raise RuntimeError(
                    f"{Path(path).name}: empty pose in row {row + 1}"
                )
            frames.append(pose)

    if len(frames) != cols * rows:
        raise RuntimeError(
            f"{Path(path).name}: extracted {len(frames)} poses; "
            f"expected {cols * rows}"
        )
    return frames


def clean_fall_landing_artifact(frame):
    """Remove the grey impact smear beneath Johnny in fall pose four only.

    This is a tightly bounded cleanup based on the supplied 194x147 landing
    pose. It removes neutral, mid-value matte pixels beneath the torso while
    preserving the shirt, dark trousers, skin, and shoes.
    """
    if frame.size != (194, 147):
        raise RuntimeError(
            f"Johnny fall landing pose changed dimensions: expected (194, 147), got {frame.size}"
        )
    rgba = np.asarray(frame.convert("RGBA")).copy()
    rgb = rgba[:, :, :3].astype(np.int16)
    alpha = rgba[:, :, 3]
    yy, xx = np.indices(alpha.shape)
    saturation = rgb.max(axis=2) - rgb.min(axis=2)
    luminance = rgb.mean(axis=2)
    impact_smear = (
        (xx >= 45) & (xx <= 160) & (yy >= 120) & (yy < 147) &
        (saturation <= 60) & (luminance >= 90) & (luminance <= 220) &
        (alpha > 0)
    )
    removed_pixels = int(np.count_nonzero(impact_smear))
    if removed_pixels < 700:
        raise RuntimeError(
            f"Johnny landing-pose cleanup did not find the expected impact smear: {removed_pixels} pixels"
        )
    rgba[impact_smear, 3] = 0
    return Image.fromarray(rgba, "RGBA")


def grid_pose_frames(path, cols=7, rows=2, head_matte_threshold=60):
    """Extract clean, tightly cropped poses while protecting white clothing.

    Background colour is sampled from the four corners of each authored cell.
    Only pixels matching that sampled matte are flood-filled, so white shirt and
    shoe pixels elsewhere in the character are not keyed out. Then, as in the
    proven Davy Jones extraction, disconnected compression fragments are
    rejected relative to the main silhouette and the pose is cropped tightly.
    """
    source = Image.open(path).convert("RGB")
    frames = []
    for index in range(cols * rows):
        row, col = divmod(index, cols)
        x0 = round(col * source.width / cols)
        x1 = round((col + 1) * source.width / cols)
        y0 = round(row * source.height / rows)
        y1 = round((row + 1) * source.height / rows)
        if x1 - x0 < 8 or y1 - y0 < 8:
            raise RuntimeError(f"{Path(path).name}: invalid cell {index + 1} in {source.size}")

        # A small inset prevents remnants from the neighbouring authored cell
        # from being included in this pose. Keep the complete interior intact.
        inset = 2
        cell = source.crop((x0 + inset, y0 + inset, x1 - inset, y1 - inset))
        rgb = np.asarray(cell).copy()
        height, width = rgb.shape[:2]
        patch_h = max(3, min(10, height // 16))
        patch_w = max(3, min(10, width // 16))
        corner_samples = np.concatenate([
            rgb[:patch_h, :patch_w].reshape(-1, 3),
            rgb[:patch_h, -patch_w:].reshape(-1, 3),
            rgb[-patch_h:, :patch_w].reshape(-1, 3),
            rgb[-patch_h:, -patch_w:].reshape(-1, 3),
        ], axis=0).astype(np.int16)
        spread = corner_samples.max(axis=1) - corner_samples.min(axis=1)
        neutral_samples = corner_samples[spread <= 32]
        if len(neutral_samples) < max(8, len(corner_samples) // 8):
            raise RuntimeError(
                f"{Path(path).name}: cell {index + 1} has no reliable neutral corner matte"
            )
        background = np.median(neutral_samples, axis=0).astype(np.int16)
        distance = np.max(
            np.abs(rgb.astype(np.int16) - background[None, None, :]), axis=2
        )
        # The walking source has a faint brown/grey backdrop shadow around
        # Johnny's head. Widen flood-fill tolerance only in the upper head
        # region; preserve the established threshold for the body and other
        # animation sheets so white shoes and shirt details remain untouched.
        threshold_map = np.full((height, width), 60, dtype=np.int16)
        if head_matte_threshold > 60:
            threshold_map[:round(height * 0.48), :] = head_matte_threshold
        matte_candidates = distance <= threshold_map
        seeds = np.zeros((height, width), dtype=bool)
        seeds[:patch_h, :patch_w] = matte_candidates[:patch_h, :patch_w]
        seeds[:patch_h, -patch_w:] = matte_candidates[:patch_h, -patch_w:]
        seeds[-patch_h:, :patch_w] = matte_candidates[-patch_h:, :patch_w]
        seeds[-patch_h:, -patch_w:] = matte_candidates[-patch_h:, -patch_w:]
        matte = ndimage.binary_propagation(
            seeds, mask=matte_candidates, structure=np.ones((3, 3), dtype=bool)
        )
        # Start with the original character pixels fully opaque. Clear only the
        # connected sheet background, then decontaminate its immediate pale
        # fringe. Unlike a white-colour key, this cannot erase an interior
        # white shirt or shoe merely because it shares the matte colour.
        alpha = np.where(matte, 0, 255).astype(np.uint8)
        rgba = np.dstack((rgb, alpha))

        # Recover anti-aliased edge pixels that were blended with the sampled
        # background. Limit this to a one-pixel ring directly adjoining the
        # connected matte; leave all interior character pixels unchanged.
        ring = ndimage.binary_dilation(matte, structure=np.ones((3, 3), dtype=bool)) & ~matte
        edge_rgb = rgb.astype(np.float32)
        spread_edge = edge_rgb.max(axis=2) - edge_rgb.min(axis=2)
        near_bg = distance <= (threshold_map + 16)
        fringe = ring & near_bg & (spread_edge <= 72)
        if np.any(fringe):
            # Estimate foreground coverage from distance to the sampled matte.
            # Preserve the observed hue; only partially transparent the blended
            # edge so it composites cleanly over the game's dark backgrounds.
            observed_delta = np.max(
                np.abs(edge_rgb[fringe] - background[None, :].astype(np.float32)), axis=1
            )
            fringe_threshold = threshold_map[fringe].astype(np.float32) + 16.0
            alpha_est = np.clip(observed_delta / fringe_threshold, 0.22, 1.0)
            recovered = background[None, :].astype(np.float32) + (
                edge_rgb[fringe] - background[None, :].astype(np.float32)
            ) / alpha_est[:, None]
            rgba[fringe, :3] = np.clip(recovered, 0, 255).astype(np.uint8)
            rgba[fringe, 3] = np.round(alpha_est * 255).astype(np.uint8)

        # Retain the main character plus meaningful detached limbs/details
        # close to it; reject isolated compression fragments and fragments
        # imported from other cells. Real nearby white shoes remain intact.
        labels, count = ndimage.label(rgba[:, :, 3] > 8, structure=np.ones((3, 3), dtype=bool))
        if count == 0:
            raise RuntimeError(f"{Path(path).name}: empty cell {index + 1}")
        sizes = np.bincount(labels.ravel())
        sizes[0] = 0
        main_label = int(np.argmax(sizes))
        main_y, main_x = np.where(labels == main_label)
        # Keep only the main silhouette and meaningful details that are
        # physically attached or immediately adjacent. The old 22px bounding
        # box admitted large pieces of the textured grey source backdrop.
        keep = labels == main_label
        near_silhouette = ndimage.binary_dilation(keep, iterations=7)
        minimum_area = max(20, int(sizes[main_label] * 0.001))
        for component in range(1, count + 1):
            if component == main_label or sizes[component] < minimum_area:
                continue
            if np.any((labels == component) & near_silhouette):
                keep |= labels == component
        rgba[~keep, 3] = 0
        pose = Image.fromarray(rgba, "RGBA")
        bounds = pose.getchannel("A").getbbox()
        if not bounds:
            raise RuntimeError(f"{Path(path).name}: empty cleaned cell {index + 1}")
        left, top, right, bottom = bounds
        pad = 8
        frames.append(pose.crop((
            max(0, left - pad), max(0, top - pad),
            min(width, right + pad), min(height, bottom + pad)
        )))
    return frames


def main():
    required = (NEW_WALK, NEW_ATTACK, NEW_FALL, NEW_SLINGSHOT, NEW_WALK_UP, NEW_WALK_DOWN, NEW_WALK_ATTACK)
    for path in required:
        if not path.is_file():
            raise FileNotFoundError(path)
    OUT.mkdir(parents=True, exist_ok=True)
    build_enemy_compatibility_atlas()

    # Keep the established depth-walk art, and process the four new sheets.
    # The fall source is the only sheet that receives component/artifact cleanup;
    # the working walk, punch, and slingshot source sheets remain untouched.
    fall_poses = alpha_grid_pose_frames(NEW_FALL, keep_main_component_only=True)
    fall_poses[3] = clean_fall_landing_artifact(fall_poses[3])
    sequences = {
        "john_walk.png": alpha_grid_pose_frames(NEW_WALK),
        "john_punch.png": alpha_grid_pose_frames(NEW_ATTACK),
        "john_hurt_recovery.png": fall_poses,
        "john_slingshot.png": alpha_grid_pose_frames(NEW_SLINGSHOT),
    }
    # Depth movement comes directly from the supplied transparent up/down PNGs.
    # Do not extract these poses from the legacy JPEG sheet or apply colour keys.
    sequences["john_walk_away.png"] = alpha_grid_pose_frames(NEW_WALK_UP)
    sequences["john_walk_toward.png"] = alpha_grid_pose_frames(NEW_WALK_DOWN)
    # The third authored row is the walk-and-attack sequence. Keep its original
    # alpha and isolate it from the existing stationary punch/slingshot sheets.
    walk_attack_rows = alpha_grid_pose_frames(NEW_WALK_ATTACK, cols=7, rows=3)
    walk_attack_poses = walk_attack_rows[14:21]

    # Calculate one scale across every Johnny action, not separately per strip.
    # This prevents the punch sequence shrinking relative to walking,
    # recovery, or slingshot movement.
    all_poses = [_clean_pose(frame) for frames in sequences.values() for frame in frames]
    max_width = max(frame.width for frame in all_poses)
    max_height = max(frame.height for frame in all_poses)
    shared_scale = min(
        VISIBLE_HEIGHT / max_height,
        (CANVAS[0] - 16) / max_width
    )
    if not np.isfinite(shared_scale) or shared_scale <= 0:
        raise RuntimeError(f"Invalid shared Johnny animation scale: {shared_scale}")

    manifest = {
        "canvas": list(CANVAS),
        "shared_scale": round(float(shared_scale), 6),
        "max_source_pose": [max_width, max_height],
        "sequences": {}
    }
    # The front-facing depth-walk source is authored at a much smaller
    # pixel scale than the side-walk sheets. Normalize it close to the side
    # walk height, retaining only a restrained 8% depth-perspective reduction.
    # The former 0.78 target made Johnny visibly too small when changing lanes.
    side_heights = [
        _clean_pose(frame).height
        for key in ("john_walk.png", "john_punch.png")
        for frame in sequences[key]
    ]
    depth_heights = [
        _clean_pose(frame).height
        for key in ("john_walk_away.png", "john_walk_toward.png")
        for frame in sequences[key]
    ]
    target_depth_height = float(np.median(side_heights))
    depth_scale = target_depth_height / float(np.median(depth_heights))
    if not np.isfinite(depth_scale) or depth_scale <= 0:
        raise RuntimeError(f"Invalid Johnny depth-walk scale: {depth_scale}")

    # The supplied walk-attack row was authored at a different apparent scale.
    # Normalize its median full-body height to the established side-walk height,
    # while leaving every existing atlas (especially walk-slingshot) untouched.
    walk_reference_heights = [
        _clean_pose(frame).height for frame in sequences["john_walk.png"]
    ]
    walk_attack_cleaned = [_clean_pose(frame) for frame in walk_attack_poses]
    target_walk_height = float(np.median(walk_reference_heights))
    source_walk_attack_height = float(np.median(
        [frame.height for frame in walk_attack_cleaned]
    ))
    # The previous median-to-median match made attack poses fractionally larger
    # than the actual side-walk cycle in play. Bias the attack row down slightly
    # so the silhouette never pops larger when the action button is pressed.
    WALK_ATTACK_SIZE_MATCH = 0.96
    walk_attack_scale = (
        shared_scale * target_walk_height / source_walk_attack_height
        * WALK_ATTACK_SIZE_MATCH
    )
    walk_attack_fit_scale = min(
        (CANVAS[0] - 16) / max(frame.width for frame in walk_attack_cleaned),
        VISIBLE_HEIGHT / max(frame.height for frame in walk_attack_cleaned)
    )
    if (not np.isfinite(walk_attack_scale) or walk_attack_scale <= 0 or
            walk_attack_scale > walk_attack_fit_scale + 1e-6):
        raise RuntimeError(
            "Johnny walk-attack poses cannot match the side-walk height "
            "without clipping the 512x184 frame: "
            f"target_scale={walk_attack_scale:.5f}, fit_scale={walk_attack_fit_scale:.5f}"
        )

    # Preserve the established shared scale for every existing atlas.
    sequences["john_walk_attack.png"] = walk_attack_poses

    for name, poses in sequences.items():
        sequence_scale = (
            walk_attack_scale if name == "john_walk_attack.png" else
            shared_scale * (
                depth_scale if name in ("john_walk_away.png", "john_walk_toward.png") else 1.0
            )
        )
        frame_scale_multipliers = None
        if name == "john_hurt_recovery.png":
            # A single global scale is insufficient when the supplied fall
            # poses have different authored pixel bounds. Normalize each fall
            # and get-up pose by opaque silhouette area against Johnny's normal
            # side-walk median. This preserves the character's visual mass as
            # his body rotates/falls, rather than letting tight source crops
            # make him visibly shrink mid-animation. Every pose is still
            # capped to the runtime cell so no frame can be clipped.
            reference_areas = [
                int(np.count_nonzero(np.asarray(_clean_pose(frame).getchannel("A")) > 8))
                for frame in sequences["john_walk.png"]
            ]
            target_area = float(np.median(reference_areas))
            frame_scale_multipliers = []
            for pose in poses:
                art = _clean_pose(pose)
                area = max(1, int(np.count_nonzero(np.asarray(art.getchannel("A")) > 8)))
                area_match = float(np.sqrt(target_area / area))
                fit_scale = min((CANVAS[0] - 16) / art.width, VISIBLE_HEIGHT / art.height)
                frame_scale_multipliers.append(min(area_match, fit_scale / sequence_scale))
        runtime_frames = write_strip(
            poses, name, sequence_scale,
            keep_main_component_only=(name == "john_hurt_recovery.png"),
            per_frame_scale_multipliers=frame_scale_multipliers
        )
        label = name.removesuffix(".png")
        save_previews(runtime_frames, label)
        manifest["sequences"][label] = {
            "frame_count": len(runtime_frames),
            "runtime_file": name,
            "scale": round(float(sequence_scale), 6)
        }
    manifest["depth_walk_scale_multiplier"] = round(float(depth_scale), 6)
    manifest["walk_attack_scale"] = round(float(walk_attack_scale), 6)
    manifest["walk_attack_target_height"] = round(target_walk_height, 2)
    manifest["walk_attack_source_median_height"] = round(source_walk_attack_height, 2)
    import json
    (OUT / "johnny_animation_manifest.json").write_text(
        json.dumps(manifest, indent=2) + "\n"
    )
    print("Prepared Johnny animation strips with one shared scale:", manifest)

if __name__ == "__main__":
    main()
