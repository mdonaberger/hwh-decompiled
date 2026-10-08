#!/usr/bin/env python3
"""capture_session.py — goldencap v0: record a VM session (frames + audio).

Runs against the live QMP socket: starts a WAV capture (HMP wavcapture),
screendumps at ~N fps for a duration, stops the capture, and writes a
session directory per tickets/002-golden-capture-harness.md:

  golden/macos9/sessions/<name>/
    meta.toml
    frames/000001.png ...
    audio.wav
    events.jsonl   (frame timestamps; input events appended by the driver)

Usage:
  capture_session.py <name> <duration_seconds> [fps]
"""

import json
import os
import re
import subprocess
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from adb import Qmp  # noqa: E402

G = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/golden/macos9"
SESSIONS = f"{G}/sessions"


def main():
    name = sys.argv[1]
    if not re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9._-]*", name):
        raise SystemExit(f"unsafe session name: {name!r}")
    duration = float(sys.argv[2])
    fps = float(sys.argv[3]) if len(sys.argv) > 3 else 10.0

    outdir = f"{SESSIONS}/{name}"
    frames_dir = f"{outdir}/frames"
    os.makedirs(frames_dir, exist_ok=True)

    q = Qmp()
    wav_path = f"{outdir}/audio.wav"
    # HMP wavcapture: wavcapture <file> [freq [channels [format]]]
    # format: 0=U8 1=S16 2=S8 3=U16 ... (s16le = 1); 22050 Hz mono to match the game.
    r = q.hmp(f"wavcapture {wav_path} 22050 1 1")
    print("wavcapture:", r.strip())
    r = q.hmp("info capture")
    print("info capture:", r.strip())

    interval = 1.0 / fps
    meta = {
        "name": name,
        "started": time.strftime("%Y-%m-%dT%H:%M:%S"),
        "fps_target": fps,
        "guest_res": "1280x768",
        "vm": "macos9-qemu mac99",
    }
    events = []
    n = 0
    t0 = time.time()
    next_t = t0
    while time.time() - t0 < duration:
        now = time.time()
        if now < next_t:
            time.sleep(next_t - now)
        next_t += interval
        n += 1
        ppm = f"{frames_dir}/{n:06d}.ppm"
        q.screendump(ppm)
        events.append({"i": n, "t": round(time.time() - t0, 3)})

    r = q.hmp("info capture")
    print("capture after:", r.strip())
    # stop all captures: stopcapture <index>; index 0 = first
    r = q.hmp("stopcapture 0")
    print("stopcapture:", r.strip())
    q.close()

    with open(f"{outdir}/meta.toml", "w") as f:
        for k, v in meta.items():
            f.write(f'{k} = "{v}"\n')
    with open(f"{outdir}/events.jsonl", "w") as f:
        for e in events:
            f.write(json.dumps(e) + "\n")

    # Convert PPMs to PNG (drop raw ppm after)
    conv_t0 = time.time()
    subprocess.run(
        [
            "python3",
            "-c",
            f"""
import glob, os
from PIL import Image
for p in sorted(glob.glob("{frames_dir}/*.ppm")):
    Image.open(p).save(p[:-4] + ".png")
    os.unlink(p)
""",
        ],
        check=True,
    )
    print(
        f"session {name}: {n} frames in {time.time()-t0:.1f}s, "
        f"converted in {time.time()-conv_t0:.1f}s -> {outdir}"
    )


if __name__ == "__main__":
    main()
