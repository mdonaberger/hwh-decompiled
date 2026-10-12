#!/usr/bin/env python3
"""step2.py — click Open... in the File menu, screenshot the resulting dialog."""
import sys, time, shutil
sys.path.insert(0, "/tmp/mac9")
sys.path.insert(0, "/tmp/mac9/cap")
import drive3

q = drive3.connect()
ok, pos = drive3.click(q, 75, 43)
print("open click:", ok, pos)
time.sleep(1.5)
drive3._shot(q)
src = "/tmp/mac9/cap/dl_%d.png" % drive3._tmp[0]
shutil.copy(src, "/tmp/mac9/demo-cap/s2_dialog.png")
q.close()
print("done")
