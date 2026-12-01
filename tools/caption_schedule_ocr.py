#!/usr/bin/env python3
"""caption_schedule_ocr.py — a play's caption schedule, paired by text.

  tools/caption_schedule_ocr.py SESSION OCR.tsv RUN.log OUT.tsv

The same file as tools/caption_schedule.py, with the pairing made by text
rather than by order. That tool finds the recording's captions by the ink of
their extent; it misses a caption the recording caught for one frame ("yes",
"yes sir"), and from the first miss on every caption it lists belongs to the
wrong line of the run — the lifted app's pacing then holds the wrong
narrations (005: 37 found against 39 lines, nine narrations "overrunning"
slots that were not theirs).

OCR.tsv is tools/caption_ocr.py's reading of SESSION: `tick<TAB>text` per
frame. RUN.log is an as-is run of the lifted app (RECOMP_LOG_TTS=1) whose
text log carries the caption band's TextOut with the sync note that revealed
it. The recording's lines are consecutive frames of one text; the run's
captions are its TextOuts in play order; the two sequences are aligned by
fuzzy text (difflib over canonical lines, then best pairs inside the blocks
that differ). Each line of OUT.tsv is one caption of the recording:

  index  start_tick  end_tick  0  0  frames  job  note

start_tick is the first frame's tick the text is whole on, end_tick the last
(the recording is sampled at 2 fps: every tick carries ±15). A line with no
captions of the run to pair (job 0, note -1) is dropped: the pacing wants
every caption of a job named. The lifted app's measurement pacing
(HWH_PACING_LUT) consumes the file one job at a time: recomp/hal/svtts_mac.c.
"""
import difflib
import os
import re
import sys

NARRATE = re.compile(r'\[svtts\] narrate @\d+ ms .*?\| ".*" \| \d+ ms, \d+ posts')
TEXT = re.compile(r'\[gdi16\] TextOut\(0003, (-?\d+),(-?\d+), "([^"]*)"\) @\d+ ms note=(\d+)')


def norm(s):
    return re.sub(r'[^a-z0-9]', '', s.lower())


def ratio(a, b):
    return difflib.SequenceMatcher(None, a, b).ratio()


def recording_lines(ocr):
    """the recording's captions: consecutive frames of one text."""
    rows = []
    for line in open(ocr):
        p = line.rstrip('\n').split('\t', 1)
        if p and p[0].isdigit():
            rows.append((int(p[0]), norm(p[1]) if len(p) > 1 else ''))
    rows.sort()
    out, cur = [], None
    for tick, t in rows:
        if cur and t and cur['t'] and ratio(cur['t'], t) >= 0.7:
            cur['end'], cur['frames'] = tick, cur['frames'] + 1
        else:
            if cur:
                out.append(cur)
            cur = {'t': t, 'start': tick, 'end': tick, 'frames': 1}
    if cur:
        out.append(cur)
    return [l for l in out if l['t']]


def run_captions(path):
    """(text, job, note) per caption of the run, in play order: the theater's
    caption band is drawn once per new line, right after the note that
    revealed it."""
    job, last, out = 0, None, []
    for line in open(path, errors='replace'):
        if NARRATE.search(line):
            job, last = job + 1, None
            continue
        m = TEXT.search(line)
        if not m or not job or not 305 <= int(m.group(2)) <= 325:
            continue
        key = norm(m.group(3))
        if key and key != last:
            last = key
            out.append((key, job, int(m.group(4))))
    return out


def align(mac, port):
    """per recording line: the index of the run's caption it pairs with, or
    None. difflib over canonical lines first, then the best pairs (ratio
    0.5 or better, in order) inside the blocks that differ."""
    canon = []

    def cid(t):
        for i, c in enumerate(canon):
            if ratio(c, t) >= 0.6:
                return i
        canon.append(t)
        return len(canon) - 1

    pair = [None] * len(mac)
    sm = difflib.SequenceMatcher(None, [cid(l['t']) for l in mac], [cid(c[0]) for c in port], autojunk=False)
    for tag, i1, i2, j1, j2 in sm.get_opcodes():
        if tag == 'equal':
            for k in range(i2 - i1):
                pair[i1 + k] = j1 + k
            continue
        used = set()
        for i in range(i1, i2):                      # nearest good pair, never one already taken
            best, bj = 0.5, None
            for j in range(j1, j2):
                if j in used:
                    continue
                r = ratio(mac[i]['t'], port[j][0])
                if r >= best and (bj is None or abs(j - j1 - (i - i1)) < abs(bj - j1 - (i - i1))):
                    best, bj = r, j
            if bj is not None:
                pair[i] = bj
                used.add(bj)
    return pair


def main():
    session, ocr, run, out = sys.argv[1:5]
    mac = recording_lines(ocr)
    port = run_captions(run)
    pair = align(mac, port)
    kept = 0
    with open(out, 'w') as fo:
        fo.write('# index\tstart_tick\tend_tick\tink_start\tink_end\tframes\tjob\tnote\n')
        for i, l in enumerate(mac):
            j = pair[i]
            if j is None:
                continue
            kept += 1
            fo.write('%d\t%d\t%d\t0\t0\t%d\t%d\t%d\n' % (kept, l['start'], l['end'], l['frames'], port[j][1], port[j][2]))
    missed = [l['t'][:40] for i, l in enumerate(mac) if pair[i] is None]
    print('%s: %d captions, first at tick %d, last whole at tick %d; %d of the recording\'s %d lines paired, '
          '%d of the run\'s %d captions taken%s'
          % (out, kept, mac[0]['start'], max(l['end'] for i, l in enumerate(mac) if pair[i] is not None),
             kept, len(mac), len({p for p in pair if p is not None}), len(port),
             '; unpaired: ' + ' | '.join(missed) if missed else ''))


if __name__ == '__main__':
    main()
