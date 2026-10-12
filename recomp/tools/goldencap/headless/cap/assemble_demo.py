#!/usr/bin/env python3
"""assemble_demo.py — build golden/macos9/sessions/demo-vm-capture/ from a
capture frames dir. PPM->JPG q85; consecutive byte-identical frames collapse
to one JPG (storm duplicates) with a frames_map.tsv (session_seq, orig_seq,
epoch, note). Writes meta.txt. Audio copied if it has samples (>44 bytes).
"""
import hashlib, os, shutil, sys
from PIL import Image

SRC = sys.argv[1] if len(sys.argv) > 1 else "/tmp/mac9/demo-cap/frames2"
WAVSRC = sys.argv[2] if len(sys.argv) > 2 else "/tmp/mac9/demo-cap/demo2.wav"
NOTE = sys.argv[3] if len(sys.argv) > 3 else ""
HOME = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled"
SESS = os.path.join(HOME, "golden/macos9/sessions/demo-vm-capture")
FRAMES_OUT = os.path.join(SESS, "frames")

os.makedirs(FRAMES_OUT, exist_ok=True)

# timestamps from capture
ts = {}
order = []
with open(os.path.join(SRC, "timestamps.tsv")) as f:
    for line in f:
        parts = line.strip().split("\t")
        if len(parts) >= 2 and parts[1].replace(".", "").isdigit():
            seq = int(parts[0])
            ts[seq] = float(parts[1])
            order.append(seq)

# click time
click_t = None
for p in ("/tmp/mac9/demo-cap/play_click2.tsv", "/tmp/mac9/demo-cap/play_click.tsv"):
    if os.path.exists(p):
        click_t = float(open(p).read().strip())
        break

# convert + collapse duplicates
out_seq = 0
kept = []      # (out_seq, orig_seq, epoch)
maplines = ["session_seq\torig_seq\tepoch\tnote"]
prev_hash = None
for s in order:
    src = os.path.join(SRC, "f%05d.ppm" % s)
    if not os.path.exists(src):
        continue
    h = hashlib.md5(open(src, "rb").read()).hexdigest()
    is_dup = (h == prev_hash)
    prev_hash = h
    if is_dup:
        maplines.append("%d\t%d\t%.3f\tduplicate-of-%d" % (out_seq, s, ts[s], out_seq))
        continue
    out_seq += 1
    dst = os.path.join(FRAMES_OUT, "f%05d.jpg" % out_seq)
    Image.open(src).convert("RGB").save(dst, "JPEG", quality=85)
    kept.append((out_seq, s, ts[s]))
    maplines.append("%d\t%d\t%.3f\t%s" % (out_seq, s, ts[s],
                    "CLICK" if click_t and abs(ts[s] - click_t) < 1.0 else "unique"))
with open(os.path.join(SESS, "frames_map.tsv"), "w") as f:
    f.write("\n".join(maplines) + "\n")

# audio
audio_note = "NO AUDIO: guest produced zero audio samples this boot; wav capture stayed header-only (44 bytes)"
if os.path.exists(WAVSRC) and os.path.getsize(WAVSRC) > 44:
    shutil.copy(WAVSRC, os.path.join(SESS, "audio.wav"))
    audio_note = "audio.wav copied (%d bytes)" % os.path.getsize(WAVSRC)
elif os.path.exists(os.path.join(SESS, "audio.wav")):
    os.remove(os.path.join(SESS, "audio.wav"))

print("frames kept:", out_seq, "of", len(order))
print("click_t:", click_t)
print("audio:", audio_note)
