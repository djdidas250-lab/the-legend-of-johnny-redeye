#!/usr/bin/env python3
"""Normalize extracted clown animation frames to their authored 192x192 cells."""

from collections import deque
from pathlib import Path
from PIL import Image

ROOT = Path("images/sprites/clown_enemy/clown_enemy_animation_assets")
GROUPS = {
    "idle": 12,
    "walk": 12,
    "attacks": 15,
    "hit": 11,
    "death": 11,
    "truck_impact": 14,
}


def remove_small_edge_components(image: Image.Image, limit: int = 256) -> int:
    """Remove tiny detached matte fragments touching the frame boundary."""
    width, height = image.size
    alpha = image.getchannel("A")
    pixels = image.load()
    visited = set()
    removed = 0

    for y in range(height):
        for x in range(width):
            if alpha.getpixel((x, y)) <= 8 or (x, y) in visited:
                continue
            queue = deque([(x, y)])
            visited.add((x, y))
            component = []
            touches_edge = False

            while queue:
                px, py = queue.popleft()
                component.append((px, py))
                touches_edge = touches_edge or px == 0 or py == 0 or px == width - 1 or py == height - 1
                for nx, ny in ((px + 1, py), (px - 1, py), (px, py + 1), (px, py - 1)):
                    if 0 <= nx < width and 0 <= ny < height and (nx, ny) not in visited and alpha.getpixel((nx, ny)) > 8:
                        visited.add((nx, ny))
                        queue.append((nx, ny))

            if touches_edge and len(component) <= limit:
                for px, py in component:
                    pixels[px, py] = (0, 0, 0, 0)
                removed += len(component)

    return removed


def remove_near_white_edge_halo(image: Image.Image) -> int:
    """Clear translucent near-white matte pixels without touching opaque white art."""
    pixels = image.load()
    removed = 0
    for y in range(image.height):
        for x in range(image.width):
            red, green, blue, alpha = pixels[x, y]
            if 0 < alpha < 250 and red >= 220 and green >= 220 and blue >= 220:
                pixels[x, y] = (0, 0, 0, 0)
                removed += 1
    return removed


def main() -> None:
    for group, count in GROUPS.items():
        for index in range(1, count + 1):
            path = ROOT / ("clown_%s_%02d.png" % (group, index))
            frame = Image.open(path).convert("RGBA")
            removed_halo = remove_near_white_edge_halo(frame)
            if removed_halo:
                print("CLOWN_REMOVED_WHITE_HALO_PIXELS %s %d" % (path.name, removed_halo))
            if group == "walk" and index == 2:
                removed = remove_small_edge_components(frame)
                print("CLOWN_REMOVED_EDGE_MATTE_PIXELS=%d" % removed)

            if frame.width > 192 or frame.height > 186:
                raise SystemExit("Clown frame exceeds 192x186 source cell: %s %s" % (path, frame.size))

            # The source sheets use 192x192 cells and a shared baseline at y=186.
            normalized = Image.new("RGBA", (192, 192), (0, 0, 0, 0))
            normalized.alpha_composite(frame, ((192 - frame.width) // 2, 186 - frame.height))
            normalized.save(path)
            print("CLOWN_NORMALIZED_FRAME %s 192x192" % path.name)


if __name__ == "__main__":
    main()
