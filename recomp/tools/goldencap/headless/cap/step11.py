#!/usr/bin/env python3
"""step11.py — select DEMO.HHI in the dialog, click Open, screenshot result."""
import sys, time, shutil
sys.path.insert(0, "/tmp/mac9")
sys.path.insert(0, "/tmp/mac9/cap")
import drive3

q = drive3.connect()
ok1, p1 = drive3.click(q, 550, 195)
print("demo.hhi click:", ok1, p1)
time.sleep(0.6)
ok2, p2 = drive3.click(q, 760, 283)
print("open click:", ok2, p2)
time.sleep(2.0)
drive3._shot(q)
src = "/tmp/mac9/cap/dl_%d.png" % drive3._tmp[0]
shutil.copy(src, "/tmp/mac9/demo-cap/s11_opened.png")
q.close()
print("done")
