#!/usr/bin/env python3
"""Frame capture loop #2: covers the BIOCLASS playback window.
Frames to /tmp/mac9/cap/frames2, timestamps to frames2/timestamps.tsv.
Stops on /tmp/mac9/cap/STOP2 or after MAX_SECONDS.
"""
import json, os, socket, time

SOCK = "/tmp/mac9/qmp.sock"
FRAMEDIR = "/tmp/mac9/cap/frames2"
STOP = "/tmp/mac9/cap/STOP2"
MAX_SECONDS = 330

os.makedirs(FRAMEDIR, exist_ok=True)

s = socket.socket(socket.AF_UNIX)
s.connect(SOCK)
f = s.makefile("rw")
greeting = json.loads(f.readline())

def cmd(name, args=None):
    msg = {"execute": name}
    if args:
        msg["arguments"] = args
    f.write(json.dumps(msg) + "\n")
    f.flush()
    while True:
        line = f.readline()
        if not line:
            raise RuntimeError("eof")
        r = json.loads(line)
        if "return" in r or "error" in r:
            return r

cmd("qmp_capabilities")

tsv = open(os.path.join(FRAMEDIR, "timestamps.tsv"), "w")
seq = 0
t0 = time.time()
while time.time() - t0 < MAX_SECONDS:
    if os.path.exists(STOP):
        break
    path = os.path.join(FRAMEDIR, "f%05d.png" % seq)
    t = time.time()
    r = cmd("screendump", {"filename": path, "format": "png"})
    if "error" in r:
        print("ERR", seq, r, flush=True)
        time.sleep(0.2)
        continue
    tsv.write("%d\t%.3f\n" % (seq, t))
    tsv.flush()
    seq += 1

tsv.close()
s.close()
print("captured", seq, "frames in %.1fs" % (time.time() - t0), flush=True)
