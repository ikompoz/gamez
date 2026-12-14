#!/usr/bin/env python3
"""Cut the 100 game icons out of the four 5x5 Comic Chaos sheets as square,
fully opaque artwork, with no drawn border, so the app frames them itself.

Each icon on a sheet is a rounded comic panel: a thick black ink outline, a
hard black shadow down and to the right, cream paper all round. This script:
  1. finds every panel as one connected blob on the cream paper (outline,
     shadow and art together), so a neighbour's edge can never get in;
  2. measures the inner edge of the black outline on each side (median over
     the middle 60% of the side) and crops EDGE_CROP_PX inside it, which
     drops the outline, the shadow and the anti-aliasing;
  3. fits the inner corner radius (second largest of the four diagonal runs
     of outline ink, so one odd corner does not skew it) and fills only those
     rounded corners, the way the Quizl category tiles were flattened: a
     smooth background fill plus thin detail (rays, halftone) carried in a
     couple of pixels and faded, so nothing is invented in the middle;
  4. centre-crops to a square and writes assets/icons/game_XX.webp.

Sheets are named sheet1.png .. sheet4.png (games 1-25, 26-50, 51-75, 76-100),
icons in reading order. The prompts that made them: docs/art_prompts/comic_chaos_icons.md.

Needs: pillow, numpy, scipy.
Usage:
  python3 tool/icons/cut_icons.py SHEETS_DIR [--out assets/icons] [--size 256]
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

import numpy as np
from PIL import Image
from scipy import ndimage

ROOT = Path(__file__).resolve().parents[2]

INK = 200  # R+G+B below this is outline ink (#16161D is 67)
PAPER_DIFF = 60  # summed RGB distance from the cream paper that counts as panel
EDGE_CROP_PX = 3  # beyond the outline's inner edge, at sheet resolution
CORNER_BAND_PX = 4  # extra fill inside the fitted inner corner
MIN_RADIUS_PX, MAX_RADIUS_PX = 6, 60
DIAGONAL_PER_RADIUS = 1 - 2**-0.5

# Corner fill, from games/quizl scripts/flatten_category_tiles.py.
RANK_PX = 9
RANK = 0.2
DETAIL_FADE = 0.25
AREA_MARGIN_PX = 4
SMOOTH_STEPS = 4000
SMOOTH_DONE = 0.02


def grow(mask: np.ndarray, px: int) -> np.ndarray:
    return ndimage.binary_dilation(mask, iterations=px) if px else mask.copy()


def ring_fill(rgb: np.ndarray, unknown: np.ndarray) -> np.ndarray:
    """Rough start: fill ring by ring from the mean of known 8-neighbours."""
    rgb = rgb.copy()
    known = ~unknown
    h, w = known.shape
    offsets = [(dy, dx) for dy in (-1, 0, 1) for dx in (-1, 0, 1) if dy or dx]
    while not known.all():
        acc = np.zeros_like(rgb)
        cnt = np.zeros((h, w))
        pk = np.pad(known, 1)
        pr = np.pad(rgb, ((1, 1), (1, 1), (0, 0)))
        for dy, dx in offsets:
            k = pk[1 + dy : 1 + dy + h, 1 + dx : 1 + dx + w]
            acc += pr[1 + dy : 1 + dy + h, 1 + dx : 1 + dx + w] * k[..., None]
            cnt += k
        ring = ~known & (cnt > 0)
        rgb[ring] = acc[ring] / cnt[ring][:, None]
        known = known | ring
    return rgb


def smooth(sub: np.ndarray, mask: np.ndarray) -> None:
    """Harmonic fill in place; unmasked pixels stay fixed."""
    for _ in range(SMOOTH_STEPS):
        p = np.pad(sub, ((1, 1), (1, 1), (0, 0)), mode="edge")
        mean = (p[:-2, 1:-1] + p[2:, 1:-1] + p[1:-1, :-2] + p[1:-1, 2:]) / 4
        step = mean[mask] - sub[mask]
        sub[mask] = mean[mask]
        if np.abs(step).max() < SMOOTH_DONE:
            return


def rank_background(rgb: np.ndarray, unknown: np.ndarray) -> np.ndarray:
    """Low-rank colour of the known pixels round each hole: drops thin bright
    detail (rays, sparks) so the background shows."""
    from numpy.lib.stride_tricks import sliding_window_view

    r = RANK_PX // 2
    vals = np.where(unknown[..., None], np.nan, rgb)
    padded = np.pad(vals, ((r, r), (r, r), (0, 0)), constant_values=np.nan)
    win = sliding_window_view(padded, (RANK_PX, RANK_PX), axis=(0, 1))
    ys, xs = np.nonzero(grow(unknown, AREA_MARGIN_PX + 1) & ~unknown)
    near = win[ys, xs].reshape(len(ys), 3, -1)
    out = rgb.copy()
    out[ys, xs] = np.nanquantile(near, RANK, axis=-1)
    return out


def fade(detail: np.ndarray, mask: np.ndarray) -> None:
    """Carry detail into mask from its edge, fading with distance."""
    detail[mask] = 0
    for _ in range(SMOOTH_STEPS):
        p = np.pad(detail, ((1, 1), (1, 1), (0, 0)), mode="edge")
        nxt = (p[:-2, 1:-1] + p[2:, 1:-1] + p[1:-1, :-2] + p[1:-1, 2:]) / (4 + DETAIL_FADE)
        step = nxt[mask] - detail[mask]
        detail[mask] = nxt[mask]
        if np.abs(step).max() < SMOOTH_DONE:
            return


def fill(rgb: np.ndarray, unknown: np.ndarray) -> np.ndarray:
    """Fill every unknown area: smooth background plus faded edge detail."""
    out = rgb.astype(np.float64)
    if not unknown.any():
        return out.astype(np.uint8)
    background = rank_background(out, unknown)
    labels, count = ndimage.label(unknown, structure=np.ones((3, 3)))
    h, w = unknown.shape
    for lab in range(1, count + 1):
        area = labels == lab
        ys, xs = np.nonzero(area)
        m = AREA_MARGIN_PX
        y0, y1 = max(ys.min() - m, 0), min(ys.max() + m + 1, h)
        x0, x1 = max(xs.min() - m, 0), min(xs.max() + m + 1, w)
        hole = area[y0:y1, x0:x1]
        win = out[y0:y1, x0:x1]
        base = background[y0:y1, x0:x1].copy()
        detail = win - base
        base = ring_fill(base, hole)
        smooth(base, hole)
        fade(detail, hole)
        win[hole] = base[hole] + detail[hole]
    return np.clip(np.rint(out), 0, 255).astype(np.uint8)


def panels(sheet: np.ndarray) -> list[tuple[int, int, int, int]]:
    """Bounding boxes of the 25 panels, in reading order."""
    edge = np.concatenate([sheet[:3].reshape(-1, 3), sheet[-3:].reshape(-1, 3),
                           sheet[:, :3].reshape(-1, 3), sheet[:, -3:].reshape(-1, 3)])
    paper = np.median(edge, axis=0)
    solid = np.abs(sheet - paper).sum(axis=2) > PAPER_DIFF
    solid = ndimage.binary_closing(solid, iterations=2)
    labels, count = ndimage.label(solid)
    sizes = ndimage.sum(np.ones_like(labels), labels, range(1, count + 1))
    order = np.argsort(sizes)[::-1]
    if count < 25 or sizes[order[24]] < 10 * (sizes[order[25]] if count > 25 else 0):
        raise SystemExit("could not find 25 separate panels on a sheet")
    boxes = []
    for sl in ndimage.find_objects(labels):
        boxes.append(sl)
    found = [boxes[i] for i in order[:25]]
    found.sort(key=lambda s: (s[0].start + s[0].stop) / 2)
    rows = [sorted(found[r * 5 : r * 5 + 5], key=lambda s: s[1].start) for r in range(5)]
    return [(s[0].start, s[0].stop, s[1].start, s[1].stop) for row in rows for s in row]


def inner_edges(ink: np.ndarray) -> dict[str, int]:
    """Distance from each side of the box to the first art pixel inside the
    black outline (and, right and bottom, its shadow)."""
    h, w = ink.shape

    def depth(line: np.ndarray) -> int:
        dark = np.nonzero(line)[0]
        if not dark.size:
            return 0
        start = dark[0]
        after = np.nonzero(~line[start:])[0]
        return int(start + after[0]) if after.size else line.size

    mid_x, mid_y = range(int(w * 0.2), int(w * 0.8)), range(int(h * 0.2), int(h * 0.8))
    return {
        "top": int(np.median([depth(ink[:, x]) for x in mid_x])),
        "bottom": int(np.median([depth(ink[::-1, x]) for x in mid_x])),
        "left": int(np.median([depth(ink[y, :]) for y in mid_y])),
        "right": int(np.median([depth(ink[y, ::-1]) for y in mid_y])),
    }


def corner_radius(ink: np.ndarray) -> int:
    """Radius of the rounded inner corners. Along each corner's diagonal the
    pixels run: paper or shadow outside the arc, then outline ink, then art.
    The run up to the art is radius * (1 - 1/sqrt 2); second largest of four."""
    h, w = ink.shape
    runs = []
    for y, x, dy, dx in ((0, 0, 1, 1), (0, w - 1, 1, -1), (h - 1, 0, -1, 1), (h - 1, w - 1, -1, -1)):
        n, seen = 0, False
        while n < MAX_RADIUS_PX:
            if ink[y + dy * n, x + dx * n]:
                seen = True
            elif seen:
                break
            n += 1
        runs.append(n)
    radius = int(round(sorted(runs)[-2] / DIAGONAL_PER_RADIUS))
    return min(max(radius, MIN_RADIUS_PX), MAX_RADIUS_PX)


def corners(h: int, w: int, radius: int) -> np.ndarray:
    yy, xx = np.mgrid[0:h, 0:w]
    band = np.zeros((h, w), bool)
    for cy, cx in ((radius, radius), (radius, w - 1 - radius),
                   (h - 1 - radius, radius), (h - 1 - radius, w - 1 - radius)):
        beyond_y = (yy < cy) if cy < h / 2 else (yy > cy)
        beyond_x = (xx < cx) if cx < w / 2 else (xx > cx)
        band |= beyond_y & beyond_x & (np.hypot(yy - cy, xx - cx) > radius - CORNER_BAND_PX)
    return band


def cut(panel: np.ndarray) -> tuple[np.ndarray, dict]:
    ink = panel.sum(axis=2) < INK
    edge = inner_edges(ink)
    h, w = ink.shape
    c = EDGE_CROP_PX
    t, b = edge["top"] - 1, h - edge["bottom"] + 1
    l, r = edge["left"] - 1, w - edge["right"] + 1
    radius = corner_radius(panel[t:b, l:r].sum(axis=2) < INK)
    rgb = panel[t + c : b - c, l + c : r - c]
    unknown = corners(*rgb.shape[:2], max(radius - c, MIN_RADIUS_PX))
    out = fill(rgb, unknown)
    hh, ww = out.shape[:2]
    s = min(hh, ww)
    y0, x0 = (hh - s) // 2, (ww - s) // 2
    return out[y0 : y0 + s, x0 : x0 + s], {"edge": edge, "radius": radius, "filled": int(unknown.sum())}


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("sheets", type=Path)
    ap.add_argument("--out", type=Path, default=ROOT / "assets" / "icons")
    ap.add_argument("--size", type=int, default=256)
    ap.add_argument("--png", action="store_true", help="also write PNG previews")
    args = ap.parse_args()
    args.out.mkdir(parents=True, exist_ok=True)
    for sheet_no in range(1, 5):
        sheet = np.asarray(Image.open(args.sheets / f"sheet{sheet_no}.png").convert("RGB")).astype(np.int32)
        for k, (y0, y1, x0, x1) in enumerate(panels(sheet)):
            n = (sheet_no - 1) * 25 + k + 1
            tile, info = cut(sheet[y0:y1, x0:x1].astype(np.uint8).astype(np.int32))
            img = Image.fromarray(tile.astype(np.uint8), "RGB").resize((args.size, args.size), Image.LANCZOS)
            img.save(args.out / f"game_{n:02d}.webp", "WEBP", quality=85, method=6)
            if args.png:
                img.save(args.out / f"game_{n:02d}.png")
            print(f"game_{n:02d}: edges {info['edge']}, radius {info['radius']}, filled {info['filled']} px")
    return 0


if __name__ == "__main__":
    sys.exit(main())
