#!/usr/bin/env python3
"""Extract the caption font from the 4.17.51 PM screenshot — definitive run.

The Script Editor shows the full printable ASCII run ('!'..'~', 94 chars)
typed across two lines (rows ~772-793 and ~816-840). Segmentation is exact:
column-projection boxes at gap>=6 give 50+44 = 94 boxes, one per char, in
order (char gaps are 8-14px; intra-glyph gaps are 0-3px — the threshold
sweep is flat from 4 to 7, so the split is unambiguous).

Font identity: stems are 2px at 19px cap height, '1' has no base serif,
'0' is a full oval — a grotesque sans at ~19-20px. The user-provided
Helvetica-Bold renders near-identical shapes at 19px (see match_font.py),
so this is the Helvetica family — consistent with the decomp's font
loader (FUN_1018_1429, "Monaco" first, "Helvetica" fallback) with Monaco
absent (the VM lacks bitmap Monaco at this size, or the caption path
requests Helvetica directly).

Writes: golden/macos9/sessions/original-bioclass/font/font.bin (94 glyphs,
the committed atlas format text.rs loads), replacing the corrupt harvest.
"""
from PIL import Image
import numpy as np, glob, os, struct, sys

ROOT = '/Users/mitch/Developer/forge.mitch.science/hwh-decompiled'
SHOT = glob.glob('/Users/mitch/Desktop/Screenshot 2026-10-07 at 4.17.51*.png')[0]
OUTDIR = os.path.join(ROOT, 'golden/macos9/sessions/original-bioclass/font')

LINES = [(772, 793), (816, 840)]
TEXT = ''.join(chr(i) for i in range(33, 127))  # 94 printable chars
assert len(TEXT) == 94

def col_boxes(band, x_lo, x_hi, gap_thresh):
    """Column-projection runs, merging runs separated by < gap_thresh."""
    c = band[:, x_lo:x_hi].sum(axis=0)
    xr = np.where(c > 0)[0]
    if len(xr) == 0: return []
    runs = []
    x = xr[0]
    while x <= xr[-1]:
        if c[x] > 0:
            x2 = x
            while x2 <= xr[-1] and c[x2] > 0:
                x2 += 1
            runs.append([int(x)+x_lo, int(x2)+x_lo])
            x = x2
        else:
            x += 1
    merged = []
    for r in runs:
        if merged and r[0] - merged[-1][1] < gap_thresh:
            merged[-1][1] = r[1]
        else:
            merged.append(r)
    return merged

def tight(a):
    ys = np.where(a.any(axis=1))[0]; xs = np.where(a.any(axis=0))[0]
    if len(ys) == 0: return a
    return a[ys.min():ys.max()+1, xs.min():xs.max()+1]

def main():
    im = np.asarray(Image.open(SHOT).convert('RGB'), dtype=int)
    lum = im.sum(axis=2)
    dark = (lum < 300).astype(np.uint8)

    boxes1 = col_boxes(dark[LINES[0][0]:LINES[0][1], :], 40, 1200, 6)
    boxes2 = col_boxes(dark[LINES[1][0]:LINES[1][1], :], 40, 1200, 6)
    print(f'L772: {len(boxes1)} boxes, L816: {len(boxes2)} boxes, total {len(boxes1)+len(boxes2)} (need 94)')
    if len(boxes1) + len(boxes2) != 94:
        print('!! box count != 94 — NOT writing font.bin', file=sys.stderr)
        sys.exit(1)

    glyphs = {}
    idx = 0
    for boxes, (y0, y1) in [(boxes1, LINES[0]), (boxes2, LINES[1])]:
        band = dark[y0:y1, :]
        for (x0, x1) in boxes:
            ch = TEXT[idx]; idx += 1
            g = tight(band[:, x0:x1])
            if g.size == 0:
                print(f'  !! {ch!r} empty box x={x0}-{x1}', file=sys.stderr)
                continue
            glyphs[ch] = g
    print(f'extracted {len(glyphs)} glyphs; missing: {[c for c in TEXT if c not in glyphs]!r}')

    if '--dump' in sys.argv:
        for ch in sorted(glyphs, key=ord):
            g = glyphs[ch]
            print(f'=== {ch!r} {g.shape[1]}x{g.shape[0]}')
            for row in g:
                print(''.join('#' if v else '.' for v in row))

    os.makedirs(OUTDIR, exist_ok=True)
    items = sorted(glyphs.items(), key=lambda kv: ord(kv[0]))
    blob = b''; entries = []
    for ch, g in items:
        entries.append((ord(ch), int(g.shape[1]), int(g.shape[0]), len(blob)))
        blob += (g * 255).astype(np.uint8).tobytes()
    out = os.path.join(OUTDIR, 'font.bin')
    with open(out, 'wb') as f:
        f.write(struct.pack('<I', len(items)))
        for (c, w, h, o) in entries:
            f.write(struct.pack('<IiiI', c, w, h, o))
        f.write(blob)
    print(f'wrote {len(items)} glyphs -> {out}')

if __name__ == '__main__':
    main()
