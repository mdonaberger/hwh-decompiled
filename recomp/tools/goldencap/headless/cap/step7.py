#!/usr/bin/env python3
"""step7.py — click Hollywood High in the Application menu, verify game menu bar."""
import sys, time, shutil
sys.path.insert(0, "/tmp/mac9")
sys.path.insert(0, "/tmp/mac9/cap")
import drive3

q = drive3.connect()
ok, pos = drive3.click(q, 1090, 100)
print("hwood click:", ok, pos)
time.sleep(1.2)
drive3._shot(q)
src = "/tmp/mac9/cap/dl_%d.png" % drive3._tmp[0]
shutil.copy(src, "/tmp/mac9/demo-cap/s7_gamefront.png")
q.close()
print("done")
