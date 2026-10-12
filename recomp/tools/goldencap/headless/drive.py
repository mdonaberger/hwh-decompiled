#!/usr/bin/env python3
"""drive.py — robust absolute cursor control over the ADB relative mouse."""
import sys, os, time, tempfile
sys.path.insert(0, '/tmp/mac9')
import adb
from PIL import Image
import numpy as np

q = adb.Qmp()

def cursor_pos(img=None):
    if img is None:
        fd, p = tempfile.mkstemp(suffix=".ppm"); os.close(fd)
        q.screendump(p)
        img = np.array(Image.open(p).convert("L"), dtype=float)
        os.unlink(p)
    tpl = adb._load_tpl()
    err, cx, cy = adb.find_cursor(img, tpl, (0, 0, img.shape[1], img.shape[0]))
    return (cx, cy, err)

def robust_move(tx, ty, rounds=8):
    last = None
    for i in range(rounds):
        if adb.moveabs(q, tx, ty, max_rounds=3):
            return True
        time.sleep(0.3)
        cx, cy, err = cursor_pos()
        last = (cx, cy, err)
        if abs(cx - tx) <= 6 and abs(cy - ty) <= 6:
            return True
        # feed the real position back: nudge from where we actually are
        dx, dy = tx - cx, ty - cy
        for _ in range(2):
            adb.mouse_move(q, round(dx * 0.7), round(dy * 0.7))
            time.sleep(0.15)
        cx2, cy2, err2 = cursor_pos()
        if abs(cx2 - tx) <= 8 and abs(cy2 - ty) <= 8:
            return True
        # open loop from measured position
        adb.moveabs(q, tx, ty, max_rounds=2)
    cx, cy, err = cursor_pos()
    return abs(cx - tx) <= 8 and abs(cy - ty) <= 8

def click(tx, ty, dbl=False):
    ok = robust_move(tx, ty)
    time.sleep(0.2)
    adb.mouse_button(q, 1); time.sleep(0.06); adb.mouse_button(q, 0)
    if dbl:
        time.sleep(0.12)
        adb.mouse_button(q, 1); time.sleep(0.06); adb.mouse_button(q, 0)
    return ok

def shot(path):
    q.screendump(path)

if __name__ == "__main__":
    cmd = sys.argv[1]
    if cmd == "click":
        print("converged:", click(int(sys.argv[2]), int(sys.argv[3])))
    elif cmd == "dblclick":
        print("converged:", click(int(sys.argv[2]), int(sys.argv[3]), dbl=True))
    elif cmd == "where":
        print(cursor_pos())
