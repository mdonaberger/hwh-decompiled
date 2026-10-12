#!/usr/bin/env python3
"""step9.py — one-shot Application-menu select of Hollywood High.
Open menu by clicking title, then hand-roll small chunked moves INSIDE the
panel (no locate probes, no unstick — those close the menu), then click.
"""
import sys, time, shutil
sys.path.insert(0, "/tmp/mac9")
sys.path.insert(0, "/tmp/mac9/cap")
import drive3, adb

GAIN = 0.55

q = drive3.connect()
# 1) open the Application menu
ok, pos = drive3.click(q, 1230, 9)
print("title click:", ok, pos)
time.sleep(0.7)

# 2) move from (1230,11) to panel target (1160,100) in small chunks (no probes)
dx, dy = 1160 - 1230, 100 - 11
raw_x = int(dx / GAIN); raw_y = int(dy / GAIN)
n = max(abs(raw_x), abs(raw_y)) // 10 + 1
sx = raw_x / n; sy = raw_y / n
for i in range(n):
    ax = int(round(sx * (i + 1))) - int(round(sx * i))
    ay = int(round(sy * (i + 1))) - int(round(sy * i))
    adb.mouse_move(q, max(-10, min(10, ax)), max(-10, min(10, ay)))
    time.sleep(0.015)
time.sleep(0.4)

# 3) click on the Hollywood High entry
adb.mouse_button(q, 1); time.sleep(0.07); adb.mouse_button(q, 0)
time.sleep(1.5)

drive3._shot(q)
src = "/tmp/mac9/cap/dl_%d.png" % drive3._tmp[0]
shutil.copy(src, "/tmp/mac9/demo-cap/s9_result.png")

# 4) verify via menu-bar pixel clusters
from PIL import Image
import numpy as np
im = np.asarray(Image.open(src).convert("L"), dtype=np.uint8)
strip = im[2:18, 0:400]
dark = (strip < 128).sum(axis=0)
cols = []; run = None
for i, c in enumerate(dark):
    if c > 0 and run is None: run = i
    elif c == 0 and run is not None:
        cols.append((run, i)); run = None
if run is not None: cols.append((run, 400))
merged = []
for a, b in cols:
    if merged and a - merged[-1][1] <= 10: merged[-1] = (merged[-1][0], b)
    else: merged.append((a, b))
print("menu title clusters (x):", merged)
q.close()
print("done")
