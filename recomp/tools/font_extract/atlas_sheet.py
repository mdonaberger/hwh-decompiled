#!/usr/bin/env python3
"""Render font.bin as a labeled atlas sheet (recomp/target/atlas_sheet.png)."""
from PIL import Image
import numpy as np, struct, math, os, sys

ROOT = '/Users/mitch/Developer/forge.mitch.science/hwh-decompiled'
p = os.path.join(ROOT, 'golden/macos9/sessions/original-bioclass/font/font.bin')
d = open(p, 'rb').read()
n = struct.unpack_from('<I', d, 0)[0]
off = 4; glyphs = {}
for i in range(n):
    c, w, h, o = struct.unpack_from('<IiiI', d, off); off += 16
    glyphs[chr(c)] = (w, h, np.frombuffer(d[o:o+w*h], dtype=np.uint8))
cols = 12; cw = 28; rh = 30
rows = math.ceil(n / cols)
sheet = np.zeros((rows*rh, cols*cw), np.uint8)
for i, (ch, (w, h, b)) in enumerate(sorted(glyphs.items(), key=lambda kv: ord(kv[0]))):
    cx = (i % cols)*cw + 2; cy = (i // cols)*rh + 2
    for y in range(min(h, rh-4)):
        for x in range(min(w, cw-4)):
            if b[y*w+x] > 128: sheet[cy+y, cx+x] = 255
out = os.path.join(ROOT, 'recomp/target/atlas_sheet.png')
Image.fromarray(sheet).save(out)
print(f'atlas sheet: {n} glyphs -> {out}')
