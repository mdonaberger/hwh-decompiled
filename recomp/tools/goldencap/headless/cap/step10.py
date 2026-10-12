#!/usr/bin/env python3
"""step10.py — File menu -> Open... via hand-rolled in-panel move, then screenshot."""
import sys, time, shutil
sys.path.insert(0, "/tmp/mac9")
sys.path.insert(0, "/tmp/mac9/cap")
import drive3, adb

GAIN = 0.55

def panel_move_click(q, sx, sy, tx, ty):
    dx, dy = tx - sx, ty - sy
    raw_x = int(dx / GAIN); raw_y = int(dy / GAIN)
    n = max(abs(raw_x), abs(raw_y)) // 10 + 1
    sxr = raw_x / n; syr = raw_y / n
    for i in range(n):
        ax = int(round(sxr * (i + 1))) - int(round(sxr * i))
        ay = int(round(syr * (i + 1))) - int(round(syr * i))
        adb.mouse_move(q, max(-10, min(10, ax)), max(-10, min(10, ay)))
        time.sleep(0.015)
    time.sleep(0.35)
    adb.mouse_button(q, 1); time.sleep(0.07); adb.mouse_button(q, 0)
    time.sleep(0.5)

q = drive3.connect()
# File menu title
ok, pos = drive3.click(q, 45, 7)
print("file click:", ok, pos)
time.sleep(0.7)
# Open... item (from title at (45,9) to (78,42)) — inside the menu panel
panel_move_click(q, 45, 9, 78, 42)
time.sleep(1.2)
drive3._shot(q)
src = "/tmp/mac9/cap/dl_%d.png" % drive3._tmp[0]
shutil.copy(src, "/tmp/mac9/demo-cap/s10_dialog.png")
q.close()
print("done")
