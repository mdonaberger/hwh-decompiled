#!/usr/bin/env python3
"""orch6.py — single-connection HMP orchestrator for the play capture.
ONE mon.sock client for the whole run: 2fps PPM frames + the play click
at t=+4s + end-state shots. Nothing else may touch mon.sock meanwhile.
"""
import os, sys, time

sys.path.insert(0, "/tmp/mac9")
import mon as monmod

CAP = "/tmp/mac9/cap"
FRAMES = os.path.join(CAP, "frames6")
STOP = os.path.join(CAP, "STOP6")
MAX_SECONDS = 200
CLICK_AT = 4.0  # seconds after loop start
PERIOD = 0.5

os.makedirs(FRAMES, exist_ok=True)
h = monmod.HMP()
log = open(os.path.join(CAP, "orch6.log"), "w")
tsv = open(os.path.join(FRAMES, "timestamps.tsv"), "w")

def wlog(msg):
    log.write("%.3f %s\n" % (time.time(), msg))
    log.flush()

seq = 0
clicked = False
click_t = None
t0 = time.time()
wlog("start")
while time.time() - t0 < MAX_SECONDS:
    if os.path.exists(STOP):
        wlog("stopfile")
        break
    now = time.time() - t0
    if not clicked and now >= CLICK_AT:
        h.s.sendall(b"mouse_button 1\n"); time.sleep(0.3); h._read_until_quiet(0.2)
        h.s.sendall(b"mouse_button 0\n"); time.sleep(0.2); h._read_until_quiet(0.2)
        click_t = time.time()
        clicked = True
        open(os.path.join(CAP, "play_click3.tsv"), "w").write("%.3f\n" % click_t)
        wlog("CLICKED PLAY")
    seq += 1
    name = "f%05d" % seq
    try:
        h.cmd("screendump %s" % os.path.join(FRAMES, name + ".ppm"))
        tsv.write("%d\t%.3f%s\n" % (seq, time.time(), "\tCLICK" if clicked and seq <= 40 else ""))
        tsv.flush()
    except Exception as e:
        tsv.write("%d\tERROR %s\n" % (seq, e))
        tsv.flush()
        wlog("screendump error: %r" % e)
        time.sleep(0.5)
    elapsed = time.time() - t0 - (seq - 1) * PERIOD
    if elapsed < PERIOD:
        time.sleep(PERIOD - elapsed)

# end-state proof shots
for nm in ("end_a", "end_b"):
    try:
        h.cmd("screendump %s" % os.path.join(CAP, nm + ".ppm"))
        time.sleep(2)
    except Exception as e:
        wlog("end shot error %r" % e)
wlog("done seq=%d clicked=%s click_t=%s" % (seq, clicked, click_t))
tsv.close()
log.close()
try:
    h.close()
except Exception:
    pass
open(os.path.join(CAP, "orch6_done"), "w").write("seq=%d clicked=%s" % (seq, clicked))
