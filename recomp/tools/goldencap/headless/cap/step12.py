#!/usr/bin/env python3
"""step12.py — click the Theater pill button to switch to playback view, screenshot."""
import sys, time, shutil
sys.path.insert(0, "/tmp/mac9")
sys.path.insert(0, "/tmp/mac9/cap")
import drive3

q = drive3.connect()
ok, pos = drive3.click(q, 897, 204)
print("theater click:", ok, pos)
time.sleep(1.5)
drive3._shot(q)
src = "/tmp/mac9/cap/dl_%d.png" % drive3._tmp[0]
shutil.copy(src, "/tmp/mac9/demo-cap/s12_theater.png")
q.close()
print("done")
