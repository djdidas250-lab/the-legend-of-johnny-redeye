#!/usr/bin/env python3
"""Build GIFs/contact sheets from every Matt-ijuana animation strip used by the game."""
from pathlib import Path
from PIL import Image, ImageDraw
import json

ROOT = Path(__file__).resolve().parents[1]
SPRITES = ROOT / "images" / "sprites"
OUT = ROOT / "build" / "mattijuana_previews"
FRAME = 256
SEQUENCES = {
    "entrance_walk": ("mattijuana_front_walk.png", 12, 150),
    "human_walk": ("mattijuana_human_walk.png", 6, 160),
    "human_attack": ("mattijuana_human_attack.png", 12, 140),
    "human_fall": ("mattijuana_human_fall.png", 3, 180),
    "human_recover": ("mattijuana_human_recover.png", 3, 160),
    "human_to_joint": ("mattijuana_human_to_joint.png", 3, 420),
    "joint_idle": ("mattijuana_joint_idle.png", 3, 220),
    "joint_attack": ("mattijuana_joint_attack.png", 9, 140),
    "joint_recovery": ("mattijuana_joint_recovery.png", 3, 220),
    "joint_to_monster": ("mattijuana_joint_to_monster.png", 4, 420, 320),
    "monster_idle": ("mattijuana_monster_idle.png", 2, 220, 320),
    "monster_walk": ("mattijuana_monster_walk.png", 6, 145, 320),
    "monster_attack": ("mattijuana_monster_attack.png", 6, 145, 320),
    "monster_fire_breath": ("mattijuana_monster_fire_breath.png", 3, 180, 320),
    "monster_recovery": ("mattijuana_monster_recovery.png", 3, 180, 320),
}

def frame_images(path: Path, count: int, frame_size: int):
    sheet = Image.open(path).convert("RGBA")
    expected = (frame_size * count, frame_size)
    if sheet.size != expected:
        raise SystemExit(f"{path.name}: got {sheet.size}, expected {expected}")
    return [sheet.crop((i * frame_size, 0, (i + 1) * frame_size, frame_size)) for i in range(count)]

def main():
    OUT.mkdir(parents=True, exist_ok=True)
    report = {}
    all_contacts = []
    for name, sequence in SEQUENCES.items():
        filename, count, duration = sequence[:3]
        frame_size = sequence[3] if len(sequence) > 3 else FRAME
        path = SPRITES / filename
        if not path.is_file():
            raise SystemExit(f"Missing prepared strip: {path}")
        frames = frame_images(path, count, frame_size)
        thumbs = [f.resize((160, 160), Image.Resampling.LANCZOS) for f in frames]
        gif_frames = []
        for frame in thumbs:
            bg = Image.new("RGBA", frame.size, (40, 43, 49, 255))
            bg.alpha_composite(frame)
            gif_frames.append(bg.convert("P", palette=Image.Palette.ADAPTIVE, colors=128))
        gif_path = OUT / f"mattijuana_{name}.gif"
        gif_frames[0].save(gif_path, save_all=True, append_images=gif_frames[1:],
                           duration=duration, loop=0, optimize=True, disposal=2)

        cols = 3
        rows = (len(thumbs) + cols - 1) // cols
        contact = Image.new("RGB", (cols * 180, rows * 190), (40, 43, 49))
        draw = ImageDraw.Draw(contact)
        for i, frame in enumerate(thumbs):
            x, y = (i % cols) * 180 + 10, (i // cols) * 190 + 24
            contact.paste(frame, (x, y), frame)
            draw.text((x + 4, y - 17), f"{name}  frame {i + 1:02d}", fill=(255, 255, 255))
        contact_path = OUT / f"mattijuana_{name}_contact.png"
        contact.save(contact_path, optimize=True)

        bounds = []
        for i, frame in enumerate(frames):
            bbox = frame.getchannel("A").getbbox()
            if bbox is None:
                raise SystemExit(f"{name}: generated animation frame {i + 1} is empty")
            if frame_size == 320 and (bbox[0] <= 0 or bbox[1] <= 0 or bbox[2] >= frame_size or bbox[3] >= frame_size):
                raise SystemExit(f"{name}: generated 320px frame {i + 1} touches its canvas edge: {bbox}")
            if name == "monster_attack" and i == 2 and bbox[2] - bbox[0] < 240:
                raise SystemExit("monster_attack frame 3 is clipped at the source-cell boundary")
            if name == "monster_attack" and i == 3 and bbox[0] < 60:
                raise SystemExit("monster_attack frame 4 contains spillover from frame 3")
            bounds.append({"frame": i + 1, "bbox": list(bbox)})
        report[name] = {"source_strip": filename, "frames": bounds,
                        "gif": gif_path.name, "contact": contact_path.name}
        all_contacts.append((name, contact))

    source_path = ROOT / "images" / "Matty Demon.png"
    source = Image.open(source_path).convert("RGB")
    if source.size != (1344, 756):
        raise SystemExit(f"Unexpected monster source dimensions: {source.size}")
    cell_w, cell_h = source.width // 6, source.height // 4
    source_grid = Image.new("RGB", (6 * 270, 4 * 250), (40, 43, 49))
    source_draw = ImageDraw.Draw(source_grid)
    for row in range(4):
        for col in range(6):
            cell = source.crop((col * cell_w, row * cell_h, (col + 1) * cell_w, (row + 1) * cell_h))
            cell.thumbnail((260, 220), Image.Resampling.LANCZOS)
            x, y = col * 270 + (270 - cell.width) // 2, row * 250 + 24
            source_grid.paste(cell, (x, y))
            source_draw.text((col * 270 + 8, row * 250 + 6), f"row {row + 1}, col {col + 1}", fill=(255, 255, 255))
    source_grid.save(OUT / "mattijuana_monster_source_grid.png", optimize=True)

    joint_source_path = ROOT / "images" / "Matty Joint.png"
    joint_source = Image.open(joint_source_path).convert("RGB")
    joint_cell_w, joint_cell_h = joint_source.width // 6, joint_source.height // 4
    joint_grid = Image.new("RGB", (6 * 300, 4 * 280), (40, 43, 49))
    joint_draw = ImageDraw.Draw(joint_grid)
    for row in range(4):
        for col in range(6):
            cell = joint_source.crop((col * joint_cell_w, row * joint_cell_h,
                                      (col + 1) * joint_cell_w, (row + 1) * joint_cell_h))
            cell.thumbnail((290, 250), Image.Resampling.LANCZOS)
            x, y = col * 300 + (300 - cell.width) // 2, row * 280 + 24
            joint_grid.paste(cell, (x, y))
            joint_draw.text((col * 300 + 8, row * 280 + 6), f"row {row + 1}, col {col + 1}", fill=(255, 255, 255))
    joint_grid.save(OUT / "mattijuana_joint_source_grid.png", optimize=True)

    overview = Image.new("RGB", (1080, len(all_contacts) * 250), (30, 33, 39))
    draw = ImageDraw.Draw(overview)
    for row, (name, contact) in enumerate(all_contacts):
        y = row * 250
        draw.text((12, y + 8), name.replace("_", " ").upper(), fill=(245, 205, 130))
        thumb = contact.copy()
        thumb.thumbnail((1040, 220), Image.Resampling.LANCZOS)
        overview.paste(thumb, (20, y + 28))
    overview.save(OUT / "mattijuana_all_sequences_overview.png", optimize=True)
    (OUT / "mattijuana_frame_report.json").write_text(json.dumps(report, indent=2) + "\n")
    print("Prepared Matt-ijuana GIF previews and frame report:")
    print(json.dumps(report, indent=2))

if __name__ == "__main__":
    main()
