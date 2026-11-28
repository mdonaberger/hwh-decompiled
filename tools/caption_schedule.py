#!/usr/bin/env python3
"""caption_schedule.py — a play's caption schedule, measured from a golden session.

  tools/caption_schedule.py SESSION OUT.tsv [RUN.log]

Each caption of the recording is one line of OUT.tsv:

  index  start_tick  end_tick  ink_start  ink_end  frames  job  note

start_tick is the tick it is whole on, end_tick the last tick it is still
whole, the two ink columns its extent in the cropped frame. Ticks are the
session's own (vm_manifest.tsv: frame -> tick) relative to the cut, which is
tick 0. A run is consecutive frames with an identical caption extent; the
typewriter reveal shows as changing extents between runs and is not listed.
The recording is sampled at 2 fps, so every tick carries ±15.

With RUN.log — an as-is run of the lifted app whose text log carries the
note stamp (recomp/hal/gdi16_mac.c GDI_TEXTOUT) — each caption also gets the
narration job it belongs to and the sync note whose posting revealed it:
the lifted app's engine advances the caption typewriter on those posts.
Captions are paired in play order; a run that draws more captions than the
recording caught has no golden ticks for the rest, and they are dropped.

The lifted app's measurement pacing (HWH_PACING_LUT) consumes this file one
job at a time: recomp/hal/svtts_mac.c.
"""
import os, re, sys
import numpy as np
from PIL import Image

# the golden's active content in its 1280x768 frame, and the caption band
CROP = (316, 84, 956, 539)
BAND = (306, 334, 60, 600)

def extent(rgb):
    a = rgb[BAND[0]:BAND[1], BAND[2]:BAND[3]].astype(int)
    m = (a[..., 0] > 150) & (a[..., 1] > 150) & (a[..., 2] < 190) & (a[..., 0] - a[..., 2] > 30)
    cols = np.where(m.sum(0) > 0)[0]
    if not len(cols) or int(m.sum()) < 60:
        return None
    return (int(cols.min()) + BAND[2], int(cols.max()) + BAND[2])

def golden_runs(session):
    man = {}
    for row in open(os.path.join(session, 'vm_manifest.tsv')).read().split('\n'):
        if row.strip():
            f, t = row.split('\t')[:2]
            if not t.strip().isdigit():
                continue                    # a header row (demo-vm-capture carries one)
            man[int(t)] = f
    runs, cur = [], None
    for tick in sorted(man):
        rgb = np.asarray(Image.open(os.path.join(session, man[tick])).convert('RGB').crop(CROP))
        e = extent(rgb)
        if cur and e == cur[3]:
            cur[1], cur[4] = tick, cur[4] + 1
        else:
            if cur:
                runs.append(cur)
            cur = [tick, tick, None, e, 1]
    if cur:
        runs.append(cur)
    # a caption the recording caught for one frame is a caption
    return [r for r in runs if r[3] is not None]

NARRATE = re.compile(r'\[svtts\] narrate @\d+ ms .*?\| ".*" \| \d+ ms, \d+ posts')
TEXT = re.compile(r'\[gdi16\] TextOut\(0003, (-?\d+),(-?\d+), "([^"]*)"\) @\d+ ms note=(\d+)')

def log_captions(path):
    """(job, note) per caption, in play order: the theater's caption band is
    drawn once per new line, right after the note that revealed it."""
    job, seen, out = 0, set(), []
    for line in open(path, errors='replace'):
        if NARRATE.search(line):
            job, seen = job + 1, set()
            continue
        m = TEXT.search(line)
        if not m or not job or not 305 <= int(m.group(2)) <= 325:
            continue
        key = m.group(3).strip()
        if key and key not in seen:
            seen.add(key)
            out.append((job, int(m.group(4))))
    return out

def main():
    session, out = sys.argv[1], sys.argv[2]
    runs = golden_runs(session)
    notes = log_captions(sys.argv[3]) if len(sys.argv) > 3 else []
    if notes and len(notes) != len(runs):
        print('the run drew %d captions, the recording caught %d: pairing the first %d in play order'
              % (len(notes), len(runs), min(len(notes), len(runs))), file=sys.stderr)
    with open(out, 'w') as fo:
        fo.write('# index\tstart_tick\tend_tick\tink_start\tink_end\tframes\tjob\tnote\n')
        for i, (a, b, _, e, n) in enumerate(runs, 1):
            job, note = notes[i - 1] if i <= len(notes) else (0, -1)
            fo.write('%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\n' % (i, a, b, e[0], e[1], n, job, note))
    print('%s: %d captions, first at tick %d, last whole at tick %d; %d carry a job and a note'
          % (out, len(runs), runs[0][0], runs[-1][1], min(len(notes), len(runs))))

if __name__ == '__main__':
    main()
