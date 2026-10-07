#!/usr/bin/env python3
"""Harvest the caption font from the user's pixel-perfect ASCII specimen.

Screenshot: ~/Desktop/Screenshot 2026-10-07 at 12.32.11 PM.png (2x Retina).
The user typed the full printable ASCII into the Theater caption band; it
wrapped to two centered lines:
  line 1 = chars 33..99  ('!' .. 'c')   rows ~925-965 (2x)
  line 2 = chars 100..108 ('d' .. 'l')  rows ~970-1010 (2x)

Segmentation is done at 1x (2x2 block-max downsample of the yellow mask).
Column-projection boxes are mapped to characters by an explicit table
(derived by reading the line's ASCII art); merged boxes are split at their
deepest internal column minimum. Every extracted glyph is printed as ASCII
art for verification before font_specimen.bin is written.
"""
from PIL import Image
import numpy as np, glob, os, struct, sys

ROOT = os.path.join(os.path.dirname(__file__), "..", "..", "..")
OUT = os.path.join(ROOT, "golden", "macos9", "sessions", "original-bioclass", "font")
SHOT = glob.glob("/Users/mitch/Desktop/Screenshot 2026-10-07 at 12.32.11*.png")[0]

# line 1: 54 boxes -> 67 chars. Each entry: (box_indices, chars).
L1_MAP = [
    ([0], '!'), ([1,2], '"'), ([3], '#'), ([4], '$'), ([5], '%'), ([6], '&'),
    ([7], "'"), ([8], '('), ([9], ')'), ([10], '*'), ([11,12,13], '+'),
    ([14], ',-'),      # ',' and '-' merged
    ([15], '.'), ([16], '/'), ([17], '0'), ([18], '12'), ([19], '3'),
    ([20], '4'), ([21], '5'), ([22], '6'), ([23,24], '7'), ([25], '89'),
    ([26], ':;'), ([27], '<'), ([28], '='), ([29], '>'), ([30], '?'),
    ([31], '@'), ([32], 'A'), ([33], 'B'), ([34], 'C'), ([35], 'D'),
    ([36], 'E'), ([37,38], 'F'), ([39], 'GH'), ([40], 'IJ'), ([41], 'K'),
    ([42], 'L'), ([43,44], 'MN'), ([45], 'O'), ([46], 'P'), ([47], 'QR'),
    ([48], 'STUVWXYZ'), ([49], '['), ([50], '\\'), ([51], ']'),
    ([52], '^_'), ([53], '`a'),
]
# line 2: 4 boxes -> 9 chars
L2_MAP = [([0], 'de'), ([1], 'fg'), ([2], 'hij'), ([3], 'kl')]

def line1_boxes(small):
    return [(447,448),(450,451),(452,453),(455,462),(463,468),(470,480),
            (482,492),(493,494),(496,502),(504,509),(510,517),(519,520),
            (521,524),(526,527),(528,537),(540,543),(545,551),(552,558),
            (559,572),(573,579),(580,586),(587,593),(594,600),(602,603),
            (605,606),(607,622),(623,631),(632,637),(638,649),(650,659),
            (660,668),(669,677),(678,687),(688,696),(697,704),(705,714),
            (715,724),(725,728),(729,733),(734,752),(753,764),(765,774),
            (775,784),(785,792),(793,802),(803,812),(813,819),(820,837),
            (838,886),(888,891),(892,899),(902,907),(909,918),(920,932)]

def line2_boxes(small):
    return [(668,680),(681,691),(692,704),(705,715)]

def split_box(band, x0, x1, n):
    cols = band[:, x0:x1].sum(axis=0)
    if n == 1:
        return [(x0, x1)]
    inner = list(range(1, x1-x0-1))
    inner.sort(key=lambda i: cols[i])
    cuts = sorted(inner[:n-1])
    edges = [x0] + [x0+c for c in cuts] + [x1]
    return [(edges[i], edges[i+1]) for i in range(n)]

def extract(band, x0, x1):
    sub = band[:, x0:x1]
    ys = np.where(sub.sum(axis=1) > 0)[0]
    if len(ys) == 0:
        return None
    g = sub[ys.min():ys.max()+1, :]
    xs = np.where(g.sum(axis=0) > 0)[0]
    return g[:, xs.min():xs.max()+1]

def main():
    im = np.asarray(Image.open(SHOT).convert('RGB'), dtype=int)
    r, g, b = im[:,:,0], im[:,:,1], im[:,:,2]
    yellow = (r>100)&(g>90)&(b<170)&(np.abs(r-g)<90)

    def band1x(y0, y1):
        band = yellow[y0:y1]
        rows = np.where(band.sum(axis=1) > 0)[0]
        runs = []; cur = [rows[0]]
        for y in rows[1:]:
            if y-cur[-1] <= 2: cur.append(y)
            else: runs.append(cur); cur = [y]
        runs.append(cur)
        run = max(runs, key=len)
        band = band[run[0]:run[-1]+1]
        h, w = band.shape
        small = np.zeros(((h+1)//2, (w+1)//2), np.uint8)
        for y in range(0, h, 2):
            for x in range(0, w, 2):
                small[y//2, x//2] = band[y:y+2, x:x+2].max()
        return small

    s1 = band1x(925, 965)
    s2 = band1x(970, 1010)
    b1 = line1_boxes(s1)
    b2 = line2_boxes(s2)

    glyphs = {}
    for (small, boxes, mapping) in ((s1, b1, L1_MAP), (s2, b2, L2_MAP)):
        for (bidx, chars) in mapping:
            x0 = boxes[bidx[0]][0]
            x1 = boxes[bidx[-1]][1]
            spans = split_box(small, x0, x1, len(chars))
            for ch, (sx0, sx1) in zip(chars, spans):
                g = extract(small, sx0, sx1)
                if g is None:
                    print(f'  !! {ch!r} empty', file=sys.stderr)
                    continue
                glyphs[ch] = g

    for ch in sorted(glyphs, key=ord):
        g = glyphs[ch]
        print(f'=== {ch!r} {g.shape[1]}x{g.shape[0]}')
        for row in g:
            print(''.join('#' if v else '.' for v in row))

    os.makedirs(OUT, exist_ok=True)
    items = sorted(glyphs.items(), key=lambda kv: ord(kv[0]))
    blob = b''; entries = []
    for ch, g in items:
        entries.append((ord(ch), int(g.shape[1]), int(g.shape[0]), len(blob)))
        blob += (g*255).astype(np.uint8).tobytes()
    with open(os.path.join(OUT, 'font_specimen.bin'), 'wb') as f:
        f.write(struct.pack('<I', len(items)))
        for (c, w, h, o) in entries:
            f.write(struct.pack('<IiiI', c, w, h, o))
        f.write(blob)
    print(f'\nwrote {len(items)} glyphs -> font_specimen.bin')

if __name__ == '__main__':
    main()
