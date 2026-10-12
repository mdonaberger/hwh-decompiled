#!/usr/bin/env python3
"""orch_demo2.py — 2fps continuation after the fast walk window.
Fresh mon.sock connection; audio capture id 0 still live (QEMU-internal).
Fixed pacing: absolute next-due schedule, no (seq-1)*PERIOD math.
"""
import os, re, sys, time

sys.path.insert(0, "/tmp/mac9")
import mon as monmod

CAP = "/tmp/mac9/demo-cap"
FRAMES = os.path.join(CAP, "frames")
STOP = os.path.join(CAP, "STOP")
WAV = "/tmp/mac9/demo-cap/demo.wav"
MAX_SECONDS = 420
PERIOD = 0.5
START_SEQ = 3226

h = monmod.HMP()
log = open(os.path.join(CAP, "orchdemo2.log"), "w")
tsv = open(os.path.join(FRAMES, "timestamps.tsv"), "a")

def wlog(msg):
    log.write("%.3f %s\n" % (time.time(), msg))
    log.flush()

# confirm audio capture still live
info = h.cmd("info capture")
wlog("info capture on connect: %r" % info)

seq = START_SEQ - 1
t0 = time.time()
next_due = time.time()
wlog("start 2fps continuation")

while time.time() - t0 < MAX_SECONDS:
    if os.path.exists(STOP):
        wlog("stopfile")
        break
    seq += 1
    name = "f%05d" % seq
    try:
        h.cmd("screendump %s" % os.path.join(FRAMES, name + ".ppm"))
        tsv.write("%d\t%.3f\t2FPS\n" % (seq, time.time()))
        tsv.flush()
    except Exception as e:
        tsv.write("%d\tERROR %s\n" % (seq, e))
        tsv.flush()
        wlog("screendump error: %r" % e)
        time.sleep(0.5)
    next_due += PERIOD
    delay = next_due - time.time()
    if delay > 0:
        time.sleep(delay)

# stop audio capture
try:
    out = h.cmd("stopcapture 0")
    wlog("stopcapture(0): %r" % out)
    time.sleep(0.5)
    info3 = h.cmd("info capture")
    wlog("info capture post-stop: %r" % info3)
except Exception as e:
    wlog("stopcapture error: %r" % e)

wav_final = os.path.getsize(WAV) if os.path.exists(WAV) else -1
wlog("wav final size: %d" % wav_final)

for nm in ("end_a", "end_b"):
    try:
        h.cmd("screendump %s" % os.path.join(CAP, nm + ".ppm"))
        time.sleep(2)
    except Exception as e:
        wlog("end shot error %r" % e)

wlog("done seq=%d" % seq)
tsv.close()
log.close()
try:
    h.close()
except Exception:
    pass
open(os.path.join(CAP, "orchdemo2_done"), "w").write("seq=%d wav=%d" % (seq, wav_final))
