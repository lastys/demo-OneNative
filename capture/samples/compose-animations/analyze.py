#!/usr/bin/env python3
"""ri-53 (OneNative remaining-issues 53): measures each frame of a recording of the animation sample.

  analyze.py <frames-dir> <pixels-per-point> <out.csv>

<frames-dir> holds frame-00001.png ... extracted at 30 fps, or <milliseconds>.png screenshots named by the time they were taken. Each animated thing is drawn in a colour of its own:
  red     A: a Transition handed to a child (GrowingBar), its height 20 -> 140 over 1 s, linear
  green   B: an Animatable (ScalingBox), a 40 box scaled 1 -> 3 over 1 s, linear: its side 40 -> 120
  blue    C: keyframes in an infinite transition (SpinningBar), a 120 x 20 bar at 0 -> 90 (0.5 s) -> 135 (1.5 s) -> 180 (2 s), repeated
  magenta D: an infinite value per item of a loop (Bubbles), three 30 boxes going down 0 -> 130 and back over 1, 1.5 and 2 s
Time 0 is the first frame where the red bar is taller than at rest (everything starts then). Writes one row per frame (in points)
and prints, for each measure, the largest difference from what the Kotlin specifies.
"""
import csv, glob, math, os, sys
from PIL import Image
import numpy as np

frames_dir, scale, out_csv = sys.argv[1], float(sys.argv[2]), sys.argv[3]
FPS = 30.0

def mask(a, r, g, b):
    R, G, B = a[..., 0].astype(int), a[..., 1].astype(int), a[..., 2].astype(int)
    def band(ch, spec):
        lo, hi = spec
        return (ch >= lo) & (ch <= hi)
    return band(R, r) & band(G, g) & band(B, b)

def bbox(m):
    ys, xs = np.nonzero(m)
    if len(xs) < 20: return None
    return xs.min(), ys.min(), xs.max() + 1, ys.max() + 1

def columns(m):
    """Connected runs of columns holding the colour: (x0, x1, top y)."""
    cols = np.nonzero(m.any(axis=0))[0]
    runs = []
    for x in cols:
        if runs and x == runs[-1][1]: runs[-1][1] = x + 1
        else: runs.append([x, x + 1])
    out = []
    for x0, x1 in runs:
        if x1 - x0 < 10: continue
        ys = np.nonzero(m[:, x0:x1].any(axis=1))[0]
        out.append((x0, x1, ys.min()))
    return out

rows = []
paths = sorted(glob.glob(os.path.join(frames_dir, "frame-*.png")))
timed = not paths
if timed:
    paths = sorted(glob.glob(os.path.join(frames_dir, "*.png")), key=lambda p: int(os.path.basename(p)[:-4]))
    first = int(os.path.basename(paths[0])[:-4]) if paths else 0
for i, path in enumerate(paths):
    a = np.asarray(Image.open(path).convert("RGB"))
    t = (int(os.path.basename(path)[:-4]) - first) / 1000.0 if timed else i / FPS
    red = bbox(mask(a, (200, 255), (0, 70), (0, 70)))
    green = bbox(mask(a, (0, 70), (140, 225), (0, 70)))
    blue = bbox(mask(a, (0, 70), (0, 70), (200, 255)))
    bubbles = columns(mask(a, (200, 255), (0, 70), (200, 255)))
    row = {"t": t,
           "red_h": (red[3] - red[1]) / scale if red else None,
           "green_w": (green[2] - green[0]) / scale if green else None,
           "blue_angle": None}
    if blue:
        w, h = (blue[2] - blue[0]) / scale, (blue[3] - blue[1]) / scale
        c = (120 * w - 20 * h) / (120 ** 2 - 20 ** 2)
        s = (120 * h - 20 * w) / (120 ** 2 - 20 ** 2)
        row["blue_angle"] = math.degrees(math.atan2(max(s, 0), max(c, 0)))   # folded into 0...90: a box cannot tell 30 from 150
    for k in range(3):
        row[f"bubble{k}_y"] = bubbles[k][2] / scale if len(bubbles) == 3 else None
    rows.append(row)

# the app's screen at rest: the green box at its 40 and the red bar at its 20 (a launcher's red and green icons are not it)
at_rest = [i for i, r in enumerate(rows) if r["green_w"] and abs(r["green_w"] - 40) < 3 and r["red_h"] and abs(r["red_h"] - 20) < 3]
t0 = None
if at_rest:
    rest = rows[at_rest[0]]["red_h"]
    t0 = next((r["t"] for r in rows[at_rest[0]:] if r["red_h"] and r["red_h"] > rest + 1.5), None)
if t0 is None:
    print("no start found (the red bar never grew); red heights:", [(round(r["t"], 2), r["red_h"]) for r in rows][:60])
    sys.exit(1)
if timed:
    first_grown = next(r for r in rows if r["t"] == t0)
    if first_grown["red_h"] < 139: t0 = first_grown["t"] - (first_grown["red_h"] - 20) / 120.0   # the bar grows 120 in 1 s, linearly
# the bubbles' top at rest is where their box starts: their y is measured from it
tops = [min(r[f"bubble{k}_y"] for r in rows if r[f"bubble{k}_y"] is not None and r["t"] >= t0) if any(r[f"bubble{k}_y"] is not None for r in rows) else 0 for k in range(3)]

def tri(x):
    f = x - math.floor(x)
    return f if int(math.floor(x)) % 2 == 0 else 1 - f

def keyframe(t):
    t = (t % 2.0) * 1000
    pts = [(0, 0), (500, 90), (1500, 135), (2000, 180)]
    for (ta, va), (tb, vb) in zip(pts, pts[1:]):
        if t <= tb: return va + (vb - va) * (t - ta) / (tb - ta)
    return 180

def fold(a):
    a = a % 180
    return a if a <= 90 else 180 - a

def expected(t):
    p = min(max(t, 0), 1)
    e = {"red_h": 20 + 120 * p, "green_w": 40 * (1 + 2 * p), "blue_angle": fold(keyframe(max(t, 0)))}
    for k in range(3): e[f"bubble{k}_y"] = 130 * tri(max(t, 0) / (1 + 0.5 * k))
    return e

keys = ["red_h", "green_w", "blue_angle", "bubble0_y", "bubble1_y", "bubble2_y"]
worst = {k: (0.0, None) for k in keys}
with open(out_csv, "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["t"] + keys + ["exp_" + k for k in keys])
    for r in rows:
        t = r["t"] - t0
        if t < -0.3 or t > 6: continue
        e = expected(t)
        vals = []
        for k in keys:
            v = r[k]
            if v is not None and k.startswith("bubble"): v = v - tops[int(k[6])]
            vals.append(None if v is None else round(v, 1))
            if v is not None and t > 0.05:
                d = abs(v - e[k])
                if d > worst[k][0]: worst[k] = (d, round(t, 2))
        w.writerow([round(t, 3)] + vals + [round(e[k], 1) for k in keys])
print(f"start at {t0:.2f} s of the recording; {sum(1 for r in rows if r['t'] - t0 >= 0)} frames after it")
for k in keys:
    print(f"{k:12s} largest difference from the Kotlin's values: {worst[k][0]:6.1f} (at {worst[k][1]} s)")
