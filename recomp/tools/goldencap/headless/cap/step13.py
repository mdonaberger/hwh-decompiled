#!/usr/bin/env python3
"""step13.py — park cursor on gold play button (450,526), verify position."""
import sys, time, shutil
sys.path.insert(0, "/tmp/mac9")
sys.path.insert(0, "/tmp/mac9/cap")
import drive3

q = drive3.connect()
ok, pos = drive3.goto(q, 450, 526)
print("goto:", ok, pos)
time.sleep(0.5)
drive3._shot(q)
src = "/tmp/mac9/cap/dl_%d.png" % drive3._tmp[0]
shutil.copy(src, "/tmp/mac9/demo-cap/s13_parked.png")
q.close()
print("done")
