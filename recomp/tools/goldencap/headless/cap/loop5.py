#!/usr/bin/env python3
"""loop5.py — frame capture over HMP mon.sock (qmp.sock dies under load).
PPM screendumps at ~2fps into frames5/ + timestamps.tsv. Daemonized.
"""
import os, sys, time

sys.path.insert(0, "/tmp/mac9")
import mon as monmod

CAP = "/tmp/mac9/cap"
FRAMES = os.path.join(CAP, "frames5")
STOP = os.path.join(CAP, "STOP5")
MAX_SECONDS = 250
PERIOD = 0.5

os.makedirs(FRAMES, exist_ok=True)
h = monmod.HMP()
tsv = open(os.path.join(FRAMES, "timestamps.tsv"), "w")
seq = 0
t0 = time.time()
while time.time() - t0 < MAX_SECONDS:
    if os.path.exists(STOP):
        break
    seq += 1
    name = "f%05d" % seq
    try:
        h.cmd("screendump %s" % os.path.join(FRAMES, name + ".ppm"))
        tsv.write("%d\t%.3f\n" % (seq, time.time()))
        tsv.flush()
    except Exception as e:
        tsv.write("%d\tERROR %s\n" % (seq, e))
        tsv.flush()
        time.sleep(0.5)
    elapsed = time.time() - t0 - (seq - 1) * PERIOD
    if elapsed < PERIOD:
        time.sleep(PERIOD - elapsed)
tsv.close()
try:
    h.close()
except Exception:
    pass
open(os.path.join(CAP, "loop5_done"), "w").write(str(seq))
