#!/usr/bin/env python3
"""drive2.py — diff-tracking absolute cursor control (no template)."""
import sys, os, time, tempfile
sys.path.insert(0, '/tmp/mac9')
import adb
from PIL import Image
import numpy as np

q = adb.Qmp()
W, H = 1024, 768

def shot_gray():
    fd, p = tempfile.mkstemp(suffix=".ppm"); os.close(fd)
    q.screendump(p)
    img = np.array(Image.open(p).convert("L"), dtype=int)
    os.unlink(p)
    return img

def pin_origin():
    for _ in range(3):
        adb.mouse_move(q, -200, -200); time.sleep(0.08)
    time.sleep(0.3)

def find_cursor_by_diff(a, b):
    d = np.abs(a - b)
    ys, xs = np.where(d > 40)
    if len(xs) < 4: return None
    # cursor sprite ~16x16; take the topmost-left dense blob centroid
    return xs.mean(), ys.mean(), len(xs)

def measure_step(dx, dy):
    a = shot_gray()
    adb.mouse_move(q, dx, dy); time.sleep(0.25)
    b = shot_gray()
    r = find_cursor_by_diff(a, b)
    if r is None: return None
    cx, cy, n = r
    # the blob centroid sits between old+new cursor; the NEW pos is the one
    # farther from the movement origin — approximate by projecting: the diff
    # covers [old..new]; centroid ≈ midpoint. Old pos unknown here, so report
    # centroid; caller uses two-step refinement instead.
    return cx, cy, n

def moveabs_diff(tx, ty, gain=1.6, rounds=10):
    pin_origin()
    a = shot_gray()
    # first probe: move right until cursor visible in diff
    cx, cy = 0.0, 0.0
    # calibrate: single (10,0) step → measures x-gain directly
    r = measure_step(12, 0)
    if r is None: return False, "no diff on probe"
    # with old at origin: new_x ≈ 2*cx - 0 → but blob covers old+new; use edge:
    # new cursor = rightmost blob columns
    d = np.abs(a - shot_gray())  # dummy to keep state simple
    # --- robust iterative: full loop ---
    pos = np.array([0.0, 0.0])
    for it in range(rounds):
        err = np.array([tx, ty]) - pos
        dist = np.hypot(*err)
        if dist <= 6:
            return True, f"converged it={it} pos={pos}"
        step = err * min(1.0, gain)
        # clamp step to keep the diff blob local & trackable
        mag = np.hypot(*step)
        if mag > 60:
            step = step / mag * 60
        a = shot_gray()
        adb.mouse_move(q, int(round(step[0])), int(round(step[1])))
        time.sleep(0.3)
        b = shot_gray()
        r = find_cursor_by_diff(a, b)
        if r is None:
            continue
        cx, cy, n = r
        # blob centroid ≈ midpoint(old, new); recover new = 2*centroid - old
        newx, newy = 2*cx - pos[0], 2*cy - pos[1]
        # sanity: jump should be ≈ step
        jump = np.hypot(newx - pos[0], newy - pos[1])
        if jump < 1 or jump > 6 * mag + 30:
            # unreliable measurement; assume step landed with measured gain 1
            pos = pos + step
        else:
            pos = np.array([newx, newy])
        # record measured per-axis gain for next round
        if abs(step[0]) > 3:
            gx = (newx - pos[0] + step[0]) / step[0] if step[0] else 1.0
    return False, f"rounds exhausted pos={pos}"

def click(tx, ty, dbl=False):
    ok, info = moveabs_diff(tx, ty)
    time.sleep(0.25)
    adb.mouse_button(q, 1); time.sleep(0.06); adb.mouse_button(q, 0)
    if dbl:
        time.sleep(0.12)
        adb.mouse_button(q, 1); time.sleep(0.06); adb.mouse_button(q, 0)
    return ok, info

def shot(path):
    q.screendump(path)

if __name__ == "__main__":
    cmd = sys.argv[1]
    if cmd == "click":
        print(click(int(sys.argv[2]), int(sys.argv[3])))
    elif cmd == "dblclick":
        print(click(int(sys.argv[2]), int(sys.argv[3]), dbl=True))
    elif cmd == "where":
        pin_origin()
        a = shot_gray(); adb.mouse_move(q, 12, 0); time.sleep(0.25); b = shot_gray()
        print(find_cursor_by_diff(a, b))
