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
FALLBACK = OUTPUT
FRAME_W, FRAME_H = 256, 192
FRAME_COUNT, ROWS, COLS = 14, 2, 7
GROUND_ROW = 190
MAX_CONTENT_WIDTH, MAX_CONTENT_HEIGHT = FRAME_W - 16, 184
CLOSE_KERNEL = cv2.getStructuringElement(cv2.MORPH_ELLIPSE, (13, 13))
GROUP_KERNEL = np.ones((9, 9), np.uint8)


def load_source() -> Image.Image | None:
    """Load the authored atlas, fetching main on shallow checkouts.

    Return None only when the upstream atlas is unreachable and the already
    generated fallback strip is present and valid.
    """
    if SOURCE.exists():
        return Image.open(SOURCE).convert("RGBA")

    fetch_error = None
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
        fetch_error = exc

    # Only use the existing normalized asset when the authored source cannot
    # be reached. It is already the final 14-frame strip, so main() validates
    # it and leaves it untouched rather than trying to re-slice it as an atlas.
    if FALLBACK.exists():
        fallback = Image.open(FALLBACK).convert("RGBA")
        if fallback.size == (FRAME_W * FRAME_COUNT, FRAME_H):
            print(f"WARNING: main atlas unreachable; retaining validated fallback {FALLBACK}: {fetch_error}")
            return None
    raise FileNotFoundError(
        "Could not load images/Clown_walk_new.png from the checkout or origin/main, "
        f"and no valid normalized fallback exists: {fetch_error}"
    )

