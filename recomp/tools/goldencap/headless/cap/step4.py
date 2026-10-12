#!/usr/bin/env python3
"""step4.py — open the Application menu, screenshot its contents."""
import sys, time, shutil
sys.path.insert(0, "/tmp/mac9")
sys.path.insert(0, "/tmp/mac9/cap")
import drive3

q = drive3.connect()
ok, pos = drive3.click(q, 1181, 8)
print("app menu click:", ok, pos)
time.sleep(0.8)
drive3._shot(q)
src = "/tmp/mac9/cap/dl_%d.png" % drive3._tmp[0]
shutil.copy(src, "/tmp/mac9/demo-cap/s4_appmenu.png")
q.close()
print("done")
