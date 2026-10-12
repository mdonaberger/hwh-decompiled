#!/usr/bin/env python3
"""orch_demo3.py — attempt 2: clean replay of DEMO.HHI, 2fps flat throughout.
The attempt-1 70fps storm froze the guest and the play hung; this run keeps
the verified 2fps rate end-to-end (BIOCLASS-verified). Audio re-armed for the
audio-retry question. Cursor is pre-parked on the gold play button.
"""
import os, re, sys, time

sys.path.insert(0, "/tmp/mac9")
import mon as monmod

CAP = "/tmp/mac9/demo-cap"
FRAMES = os.path.join(CAP, "frames2")
STOP = os.path.join(CAP, "STOP3")
WAV = "/tmp/mac9/demo-cap/demo2.wav"
MAX_SECONDS = 320
CLICK_AT = 4.0
PERIOD = 0.5

os.makedirs(FRAMES, exist_ok=True)
h = monmod.HMP()
log = open(os.path.join(CAP, "orchdemo3.log"), "w")
tsv = open(os.path.join(FRAMES, "timestamps.tsv"), "w")

def wlog(msg):
    log.write("%.3f %s\n" % (time.time(), msg))
    log.flush()

out = h.cmd("wavcapture %s audio1" % WAV)
wlog("wavcapture: %r" % out)
time.sleep(0.5)
info1 = h.cmd("info capture")
wlog("info capture #1: %r" % info1)

seq = 0
clicked = False
click_t = None
t0 = time.time()
next_due = time.time()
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
        open(os.path.join(CAP, "play_click2.tsv"), "w").write("%.3f\n" % click_t)
        wlog("CLICKED PLAY")
    seq += 1
    name = "f%05d" % seq
    try:
        h.cmd("screendump %s" % os.path.join(FRAMES, name + ".ppm"))
        tsv.write("%d\t%.3f%s\n" % (seq, time.time(),
                  "\tCLICK" if clicked and seq <= 8 else ""))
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

for nm in ("end2_a", "end2_b"):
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
open(os.path.join(CAP, "orchdemo3_done"), "w").write(
    "seq=%d clicked=%s wav=%d" % (seq, clicked, wav_final))
