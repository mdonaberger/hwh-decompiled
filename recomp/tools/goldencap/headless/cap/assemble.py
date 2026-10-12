#!/usr/bin/env python3
"""assemble.py — build golden/macos9/sessions/bioclass-vm-capture/ from the
orch6 capture: PPM frames -> JPG, trim audio around the play click, write
meta.txt. Skips audio gracefully if the wav is empty (guest audio dead).
"""
import os, shutil, sys, wave
from PIL import Image

CAP = "/tmp/mac9/cap"
SESS = ("/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/"
        "golden/macos9/sessions/bioclass-vm-capture")
FR6 = os.path.join(CAP, "frames6")
FRAMES_OUT = os.path.join(SESS, "frames")

os.makedirs(FRAMES_OUT, exist_ok=True)
CAP_EPOCH = 1791778172.494  # orch6 launch; wav armed ~2s earlier
wav_t0 = 1791778170.5       # mon.py wavcapture registration time (bash echo order)

# timestamps
ts = {}
with open(os.path.join(FR6, "timestamps.tsv")) as f:
    for line in f:
        parts = line.strip().split("\t")
        ts[int(parts[0])] = float(parts[1])

click_t = None
pc = os.path.join(CAP, "play_click3.tsv")
if os.path.exists(pc):
    click_t = float(open(pc).read().strip())
print("click_t:", click_t, "frames:", len(ts))

# convert frames
seqs = sorted(ts)
n = 0
for s in seqs:
    src = os.path.join(FR6, "f%05d.ppm" % s)
    if not os.path.exists(src):
        continue
    im = Image.open(src).convert("RGB")
    im.save(os.path.join(FRAMES_OUT, "f%05d.jpg" % s), quality=85)
    n += 1
print("converted:", n)

# audio trim: click-1s .. click+137s (play is ~123s; margin)
audio_note = ""
src_wav = os.path.join(CAP, "play_audio3.wav")
dst_wav = os.path.join(SESS, "audio.wav")
if click_t and os.path.exists(src_wav) and os.path.getsize(src_wav) > 1000:
    import contextlib
    with contextlib.closing(wave.open(src_wav, "rb")) as w:
        rate, ch, sw = w.getframerate(), w.getnchannels(), w.getsampwidth()
        nframes = w.getnframes()
        start = max(0, int((click_t - wav_t0 - 1.0) * rate))
        end = min(nframes, int((click_t - wav_t0 + 137.0) * rate))
        w.setpos(start)
        data = w.readframes(end - start)
    with contextlib.closing(wave.open(dst_wav, "wb")) as out:
        out.setnchannels(ch); out.setsampwidth(sw); out.setframerate(rate)
        out.writeframes(data)
    dur = (end - start) / float(rate)
    audio_note = "trimmed %d frames (%.2fs) from play_audio3.wav" % (end - start, dur)
else:
    if os.path.exists(dst_wav):
        os.remove(dst_wav)
    audio_note = ("NO AUDIO: guest produced zero audio samples this boot; "
                  "wavcapture stayed 0 bytes during playback (see meta)")

# wav capture start time (for meta): from play_audio3.wav ctime-ish; use orch log
log = os.path.join(CAP, "orch6.log")
click_line = None
if os.path.exists(log):
    for line in open(log):
        if "CLICKED" in line:
            click_line = line.strip()
print("orch log click:", click_line)

meta = f"""goldencap session: bioclass-vm-capture
game: Hollywood High (1996) Mac player, play file BIOCLASS.HHI (mounted HWOODHIGH CD volume)
vm: qemu-system-ppc -M mac99 (QEMU 10.2.0), headless, 1280x768, snapshot mode
capture date: 2026-10-11/12 (overnight run)

frames: {n} files frames/f*.jpg (2 fps HMP screendumps, PPM->JPG q85)
frame timestamps: frames6/timestamps.tsv seq\\tepoch (see /tmp/mac9/cap preserved copies)
play click wall-clock: {click_t} (click at t+4s of capture start)
play expected duration: ~123s (original-bioclass/audio.wav = 122.98s)

audio: {audio_note}

known issues / dialogs this run:
- QEMU monitor unix sockets serve ONE client at a time; a persistent capture
  connection makes all other monitor connections get ECONNREFUSED (this
  reproduced the "dead qmp.sock listener" seen on the first VM boot).
- HMP screendump only writes PPM (png format arg rejected: parsed as device).
- 256-colors OK dialog dismissed with Return at game launch.
- guest.wav (-audiodev wav backend) never created its file on either boot.
"""
with open(os.path.join(SESS, "meta.txt"), "w") as f:
    f.write(meta)
print("meta written")
print("audio:", audio_note)
