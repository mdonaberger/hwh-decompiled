#!/usr/bin/env python3
"""orch_demo.py — single-connection HMP orchestrator for the DEMO.HHI capture.
ONE mon.sock client for the whole run:
  1. arm wav capture FIRST (correct QEMU 10.2 syntax: wavcapture <file> <audiodev>)
  2. verify with info capture
  3. 2 verification frames, then CLICK play at t=+4s (cursor pre-parked)
  4. WALK WINDOW: back-to-back max-sustainable screendumps for 45s after click
  5. then 2 fps (0.5s period) for the rest of the play
  6. on STOP file / completion / max: stopcapture, verify, end shots
"""
import os, re, sys, time

sys.path.insert(0, "/tmp/mac9")
import mon as monmod

CAP = "/tmp/mac9/demo-cap"
FRAMES = os.path.join(CAP, "frames")
STOP = os.path.join(CAP, "STOP")
WAV = "/tmp/mac9/demo-cap/demo.wav"
MAX_SECONDS = 600
CLICK_AT = 4.0
FAST_UNTIL = 45.0   # seconds after click at max fps
PERIOD = 0.5

os.makedirs(FRAMES, exist_ok=True)
h = monmod.HMP()
log = open(os.path.join(CAP, "orchdemo.log"), "w")
tsv = open(os.path.join(FRAMES, "timestamps.tsv"), "w")

def wlog(msg):
    log.write("%.3f %s\n" % (time.time(), msg))
    log.flush()

# ── 1. arm audio capture FIRST ──────────────────────────────────────────
out = h.cmd("wavcapture %s audio1" % WAV)
wlog("wavcapture: %r" % out)
time.sleep(0.5)
info1 = h.cmd("info capture")
wlog("info capture #1: %r" % info1)
time.sleep(2.0)
info2 = h.cmd("info capture")
wlog("info capture #2: %r" % info2)
wav_size = os.path.getsize(WAV) if os.path.exists(WAV) else -1
wlog("wav size after arm+2s: %d" % wav_size)

# capture id for stopcapture: first integer token in info capture
cap_id = None
m = re.search(r"(\d+)", info1)
if m:
    cap_id = m.group(1)
wlog("parsed cap_id: %r" % cap_id)

# ── 2. frame loop ───────────────────────────────────────────────────────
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
        open(os.path.join(CAP, "play_click.tsv"), "w").write("%.3f\n" % click_t)
        wlog("CLICKED PLAY")
    seq += 1
    name = "f%05d" % seq
    try:
        h.cmd("screendump %s" % os.path.join(FRAMES, name + ".ppm"))
        phase = "FAST" if (clicked and time.time() - click_t <= FAST_UNTIL) else "2FPS"
        tsv.write("%d\t%.3f\t%s%s\n" % (seq, time.time(), phase,
                  "\tCLICK" if clicked and seq <= 8 else ""))
        tsv.flush()
    except Exception as e:
        tsv.write("%d\tERROR %s\n" % (seq, e))
        tsv.flush()
        wlog("screendump error: %r" % e)
        time.sleep(0.5)
    # pacing: max fps during walk window, 2 fps otherwise
    if clicked and time.time() - click_t <= FAST_UNTIL:
        continue  # back-to-back, no sleep
    elapsed = time.time() - t0 - (seq - 1) * PERIOD
    if elapsed < PERIOD:
        time.sleep(PERIOD - elapsed)

# ── 3. stop audio capture ───────────────────────────────────────────────
try:
    out = h.cmd("stopcapture %s" % (cap_id if cap_id else "0"))
    wlog("stopcapture(%s): %r" % (cap_id, out))
    time.sleep(0.5)
    info3 = h.cmd("info capture")
    wlog("info capture #3 (post-stop): %r" % info3)
except Exception as e:
    wlog("stopcapture error: %r" % e)

wav_final = os.path.getsize(WAV) if os.path.exists(WAV) else -1
wlog("wav final size: %d" % wav_final)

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
open(os.path.join(CAP, "orchdemo_done"), "w").write(
    "seq=%d clicked=%s wav=%d" % (seq, clicked, wav_final))
