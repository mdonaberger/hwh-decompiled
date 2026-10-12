#!/usr/bin/env python3
"""drive3.py — closed-loop mouse positioning for the mac9 VM via screendump
diffs. The cursor sprite shows up in screendump diffs when it moves, so we
can localize it without reliable visual cursor rendering.

Usage (as a library):
  import drive3
  q = drive3.connect()
  drive3.locate(q)          # -> (x, y) or None
  drive3.goto(q, tx, ty)    # closed-loop absolute move
  drive3.click(q, tx, ty)
"""
import sys, time
sys.path.insert(0, "/tmp/mac9")
import adb
import numpy as np
from PIL import Image

GAIN = 0.55          # screen px per raw unit (chunked <=10)
SHOT = "/tmp/mac9/cap/dl_%d.png"
_tmp = [0]

def connect():
    return adb.Qmp()

def _shot(q):
    _tmp[0] += 1
    p = SHOT % _tmp[0]
    q.screendump(p)
    return np.asarray(Image.open(p).convert("RGB"), dtype=np.int16)

def _blobs(a, b, thresh=25):
    d = np.abs(a - b).sum(axis=2)
    ys, xs = np.nonzero(d > thresh)
    if len(xs) == 0:
        return []
    # greedy cluster by proximity (cursor sprite ~ <=24px wide)
    pts = sorted(zip(xs.tolist(), ys.tolist()))
    clusters = []
    for x, y in pts:
        placed = False
        for c in clusters:
            if any(abs(x - px) <= 28 and abs(y - py) <= 28 for px, py in c):
                c.append((x, y)); placed = True; break
        if not placed:
            clusters.append([(x, y)])
    out = []
    for c in clusters:
        cx = sum(p[0] for p in c) / len(c)
        cy = sum(p[1] for p in c) / len(c)
        out.append((cx, cy, len(c)))
    return out

def locate(q, step=(6, 4)):
    """Move a small probe step and return the cursor's new position."""
    a = _shot(q)
    adb.mouse_move(q, step[0], step[1])
    time.sleep(0.25)
    b = _shot(q)
    bl = _blobs(a, b)
    if not bl and step != (14, 10):
        return locate(q, step=(14, 10))
    if not bl:
        return None
    # new position = blob advanced in step direction
    best, bestv = None, -1
    for cx, cy, n in bl:
        v = (cx * step[0] + cy * step[1]) / max(1.0, (step[0]**2 + step[1]**2) ** 0.5)
        v += n * 0.01
        if v > bestv:
            best, bestv = (cx, cy), v
    return (int(round(best[0])), int(round(best[1])))

def unstick(q):
    for _ in range(4):
        adb.mouse_move(q, -120, -120)
        time.sleep(0.06)
    time.sleep(0.2)

def goto(q, tx, ty, tol=5, max_s=90.0):
    t0 = time.time()
    pos = locate(q)
    if pos is None:
        unstick(q)
        pos = locate(q)
        if pos is None:
            return False, None
    x, y = pos
    stall = 0
    while time.time() - t0 < max_s:
        if abs(tx - x) <= tol and abs(ty - y) <= tol:
            return True, (x, y)
        dx, dy = tx - x, ty - y
        if max(abs(dx), abs(dy)) > 40:
            # burst phase: open-loop chunks, then one locate
            n = 25
            rx = max(-10, min(10, int(dx / GAIN / n)))
            ry = max(-10, min(10, int(dy / GAIN / n)))
            if rx == 0 and ry == 0:
                rx = 1 if dx > 0 else (-1 if dx < 0 else 0)
                ry = 1 if dy > 0 else (-1 if dy < 0 else 0)
            for _ in range(n):
                adb.mouse_move(q, rx, ry)
                time.sleep(0.012)
            time.sleep(0.25)
            p2 = locate(q)
            if p2 is not None:
                x, y = p2
            continue
        raw_x = max(-10, min(10, int(dx / GAIN)))
        raw_y = max(-10, min(10, int(dy / GAIN)))
        if raw_x == 0 and raw_y == 0:
            raw_x = 1 if dx > 0 else (-1 if dx < 0 else 0)
            raw_y = 1 if dy > 0 else (-1 if dy < 0 else 0)
        adb.mouse_move(q, raw_x, raw_y)
        time.sleep(0.14)
        p2 = locate(q)
        if p2 is None:
            stall += 1
            if stall >= 2:
                unstick(q); stall = 0
            continue
        nx, ny = p2
        if abs(nx - x) + abs(ny - y) < 1:
            stall += 1
            if stall >= 3:
                unstick(q); stall = 0
        else:
            stall = 0
        x, y = nx, ny
    return False, (x, y)

def click(q, tx, ty, dbl=False, tol=5):
    ok, pos = goto(q, tx, ty, tol=tol)
    if not ok:
        return False, pos
    adb.mouse_button(q, 1); time.sleep(0.07); adb.mouse_button(q, 0)
    if dbl:
        time.sleep(0.12)
        adb.mouse_button(q, 1); time.sleep(0.07); adb.mouse_button(q, 0)
    time.sleep(0.3)
    return True, pos

if __name__ == "__main__":
    q = connect()
    print("locate:", locate(q))
    q.close()
