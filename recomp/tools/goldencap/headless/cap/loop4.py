#!/usr/bin/env python3
"""loop4.py — frame capture for the bioclass replay.
QMP screendumps at ~2fps into frames4/ with timestamps.tsv.
Stops on STOP4 file or MAX_SECONDS. Runs daemonized (double-fork).
"""
import os, sys, time

sys.path.insert(0, "/tmp/mac9")
import adb

CAP = "/tmp/mac9/cap"
FRAMES = os.path.join(CAP, "frames4")
STOP = os.path.join(CAP, "STOP4")
MAX_SECONDS = 260
PERIOD = 0.5  # 2 fps

os.makedirs(FRAMES, exist_ok=True)
q = adb.Qmp()
tsv = open(os.path.join(FRAMES, "timestamps.tsv"), "w")
seq = 0
t0 = time.time()
while time.time() - t0 < MAX_SECONDS:
    if os.path.exists(STOP):
        break
    seq += 1
    name = "f%05d" % seq
    try:
        q.screendump(os.path.join(FRAMES, name + ".png"))
        tsv.write("%d\t%.3f\n" % (seq, time.time()))
        tsv.flush()
    except Exception as e:
        tsv.write("%d\tERROR %s\n" % (seq, e))
        tsv.flush()
    # sleep remainder of the period
    elapsed = time.time() - t0 - (seq - 1) * PERIOD
    if elapsed < PERIOD:
        time.sleep(PERIOD - elapsed)
tsv.close()
q.close()
open(os.path.join(CAP, "loop4_done"), "w").write(str(seq))
