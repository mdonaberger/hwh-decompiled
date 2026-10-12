#!/usr/bin/env python3
"""Caption atlas: Times New Roman 14 glyphs (s090 measurement rules) +
golden-carved advances (run 20261011-1825 decode lane, readout 001).

Rules (identical to gen_helv13_s090.py): PIL truetype render, threshold 128,
full-advance-box glyphs, trailing i16 adv_q4 table. Advances are CARVED from
the golden capture's 16 caption pages (LSQ under the renderer centering law)
for the trained alphabet; all other chars use natural TNR-14 advances.
Vertical: uniform shift so 'T' caps top sits at band row 1 (golden caps top
= metric row 311.4-312, y0=311 blit law).
"""
from PIL import Image, ImageFont, ImageDraw
import numpy as np, struct, os

F = '/System/Library/Fonts/Supplemental/Times New Roman.ttf'
SIZE = 14
BAND = 15
SHIFT = -2            # T bbox top 3 -> row 1
THRESH = 128
ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..', '..'))
OUTDIR = os.path.join(ROOT, 'golden', 'macos9', 'sessions', 'original-bioclass', 'font')

# Golden-carved advances in 1/16 px (trained alphabet; see readout 001)
CARVED_Q4 = {" ": 75, "!": 196, "%": 179, "'": 59, ",": 58, "-": 37, ".": 88,
 "0": 93, "2": 124, "?": 94, "C": 88, "F": 44, "G": 171, "H": 177, "I": 32,
 "M": 153, "N": 179, "S": 109, "T": 158, "U": 224, "V": 95, "a": 85, "b": 105,
 "c": 114, "d": 109, "e": 95, "f": 62, "g": 102, "h": 117, "i": 48, "j": 96,
 "k": 131, "l": 34, "m": 169, "n": 120, "o": 96, "p": 147, "r": 87, "s": 69,
 "t": 61, "u": 104, "v": 127, "w": 151, "y": 106, "z": 32}

def main():
    f = ImageFont.truetype(F, SIZE)
    asc, desc = f.getmetrics()
    band_full = asc + desc
    tb = f.getbbox('T')
    shift = 1 - tb[1]
    assert shift == SHIFT, f'TNR-14 vertical changed: shift {shift}'
    glyphs = {}
    for code in range(32, 127):
        ch = chr(code)
        adv1 = f.getlength(ch)
        w1 = max(1, int(np.ceil(adv1)) + 2)
        canvas = Image.new('L', (w1, band_full), 0)
        ImageDraw.Draw(canvas).text((0, 0), ch, font=f, fill=255)
        arr = (np.asarray(canvas) >= THRESH)
        out = np.zeros_like(arr)
        dst0 = max(0, shift); src0 = max(0, -shift)
        n_ = min(arr.shape[0] - dst0, arr.shape[0] - src0)
        out[dst0:dst0+n_] = arr[src0:src0+n_]
        if ch == ' ' and out.any():
            raise SystemExit('space glyph unexpectedly has ink')
        glyphs[ch] = out[:BAND].astype(np.uint8) * 255   # coverage must be 0/255
    keys = sorted(glyphs.keys())
    blob = bytearray(); table = []
    for ch in keys:
        g = glyphs[ch]
        table.append((ord(ch), g.shape[1], g.shape[0], len(blob)))
        blob += g.tobytes()
    b = bytearray()
    b += struct.pack('<I', len(keys))
    for (ch, w, h, o) in table:
        b += struct.pack('<IiiI', ch, w, h, o)
    b += blob
    for ch in keys:
        q4 = CARVED_Q4.get(ch, int(round(f.getlength(ch) * 16)))
        b += struct.pack('<h', q4)
    name = os.path.join(OUTDIR, 'font-times14-carvedadv.bin')
    open(name, 'wb').write(bytes(b))
    open(os.path.join(OUTDIR, 'font.bin'), 'wb').write(bytes(b))
    print('wrote', name, len(b), 'bytes,', len(keys), 'glyphs')

if __name__ == '__main__':
    main()
