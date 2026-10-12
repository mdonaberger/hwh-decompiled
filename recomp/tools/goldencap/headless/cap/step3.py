#!/usr/bin/env python3
"""step3.py — screenshot the menu-bar right side (Application menu) to locate the switcher."""
import sys, time, shutil
sys.path.insert(0, "/tmp/mac9")
sys.path.insert(0, "/tmp/mac9/cap")
import drive3

q = drive3.connect()
drive3._shot(q)
src = "/tmp/mac9/cap/dl_%d.png" % drive3._tmp[0]
shutil.copy(src, "/tmp/mac9/demo-cap/s3_state.png")
q.close()
print("done")
