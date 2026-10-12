#!/usr/bin/env python3
"""step6.py — click the bold app name in the Application menu, screenshot contents."""
import sys, time, shutil
sys.path.insert(0, "/tmp/mac9")
sys.path.insert(0, "/tmp/mac9/cap")
import drive3

q = drive3.connect()
ok, pos = drive3.click(q, 1230, 9)
print("app menu click:", ok, pos)
time.sleep(0.8)
drive3._shot(q)
src = "/tmp/mac9/cap/dl_%d.png" % drive3._tmp[0]
shutil.copy(src, "/tmp/mac9/demo-cap/s6_appmenu.png")
q.close()
print("done")
