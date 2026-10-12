#!/usr/bin/env python3
"""step1.py — neutral-click to dismiss lingering menus, then open File menu, screenshot."""
import sys, time
sys.path.insert(0, "/tmp/mac9")
sys.path.insert(0, "/tmp/mac9/cap")
import drive3

q = drive3.connect()
print("connected")
drive3.unstick(q)
# neutral click on window title area (no control there) to close any menu
ok, pos = drive3.click(q, 640, 20)
print("neutral click:", ok, pos)
time.sleep(0.5)
drive3._shot(q)
import shutil
# save a copy with a stable name
src = "/tmp/mac9/cap/dl_%d.png" % drive3._tmp[0]
shutil.copy(src, "/tmp/mac9/demo-cap/s1_neutral.png")
# open the File menu (top-left of menu bar)
ok, pos = drive3.click(q, 45, 7)
print("file menu click:", ok, pos)
time.sleep(0.8)
drive3._shot(q)
src = "/tmp/mac9/cap/dl_%d.png" % drive3._tmp[0]
shutil.copy(src, "/tmp/mac9/demo-cap/s1_filemenu.png")
q.close()
print("done")
