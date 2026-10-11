#!/usr/bin/env python3
"""Slice 33f: regenerate the caption font atlas at 13px x0.90.

Oracle (study /tmp/s38_font_squeeze.json, slice 33c-3): the original's
caption face = Helvetica-Bold at the 13px class (ink caps 10.0, x-height
7.0, descender 3.0) compressed horizontally to ratio 0.899 (sd 0.02) —
INCLUDING advances. The committed 10px atlas is ~1.3x too narrow on
15/16 oracle cards (MAE 77.7 stage px); this generator's model lands
MAE 4.4 (max 25, one outlier card).

Atlas format (hwh-host/src/text.rs): u32 count; count x {u32 char,
i32 w, i32 h, u32 offset}; blob of w*h coverage bytes. Advance rule in
the renderer = glyph bitmap width, so every glyph is stored in its FULL
ADVANCE BOX: w = round(advance13 * 0.90) (x-scaled), ink at ~lsb*0.90 —
the renderer needs no bearing logic. Vertical: uniform band =
PIL ascent+descent at size 13, ink at its PIL vertical position
(baseline-consistent top-left blits).

"""
from PIL import Image, ImageFont, ImageDraw
import numpy as np
import struct, os, sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..', '..'))
OTF = os.path.join(ROOT, 'recomp', 'fonts', 'helvetica-12-bold.otf')
FDIR = os.path.join(ROOT, 'golden', 'macos9', 'sessions', 'original-bioclass', 'font')
SIZE = 13
INK_SQUEEZE = 0.90   # ink+bearings+box compression (oracle ratio 0.899 sd 0.02)
ADV_MODEL = 0.899    # per-glyph fractional advance (1/16 px table in text.rs);
                     # reproduces the study's line-level width model (MAE ~5
                     # stage px; per-glyph INTEGER advances cannot — rounding
                     # accumulates +8..+12 on long cards at any global factor)
THRESH = 128


def main():
    ft = ImageFont.truetype(OTF, SIZE)
    asc, desc = ft.getmetrics()
    band = asc + desc
    glyphs = []
    for code in range(32, 127):
        ch = chr(code)
        adv = ft.getlength(ch)  # float advance at size 13
        # render unsqueezed, squeeze the whole canvas (ink+bearings) to
        # INK_SQUEEZE — the bitmap IS the full advance box, ink at lsb*0.90.
        # Advance comes from the trailing fractional table, not the box.
        w1 = max(1, int(np.ceil(adv)) + 2)
        canvas = Image.new('L', (w1, band), 0)
        ImageDraw.Draw(canvas).text((0, 0), ch, font=ft, fill=255)
        w = max(1, round(w1 * INK_SQUEEZE))
        squeezed = canvas.resize((w, band), Image.BILINEAR)
        arr = (np.asarray(squeezed) >= THRESH).astype(np.uint8) * 255
        adv_q4 = round(adv * ADV_MODEL * 16)
        glyphs.append((code, arr, adv_q4))
        if ch == ' ' and arr.any():
            sys.exit('space glyph unexpectedly has ink')
    # pack
    out = bytearray()
    out += struct.pack('<I', len(glyphs))
    off = 0
    table = []
    blob = bytearray()
    for code, arr, adv_q4 in glyphs:
        h, w = arr.shape
        table.append((code, w, h, off))
        blob += arr.tobytes()
        off += w * h
    for code, w, h, o in table:
        out += struct.pack('<IiiI', code, w, h, o)
    out += blob
    # trailing advance table: count × i16 LE (1/16 px), header order
    for code, _arr, adv_q4 in glyphs:
        out += struct.pack('<h', adv_q4)
    dst = os.path.join(FDIR, 'font-helv13-s090.bin')
    open(dst, 'wb').write(bytes(out))
    # font.bin = the pinned atlas path (baseline.sh reads this)
    open(os.path.join(FDIR, 'font.bin'), 'wb').write(bytes(out))
    caps = glyphs[ord('T') - 32][1]
    xs = glyphs[ord('x') - 32][1]
    ys = glyphs[ord('y') - 32][1]
    ink_h = lambda a: int((a.max(axis=1) > 0).sum())
    print(f'wrote {dst} ({len(out)} bytes, {len(glyphs)} glyphs, band={band})')
    print(f'ink heights: caps={ink_h(caps)} x={ink_h(xs)} desc-y={ink_h(ys)} '
          f'(oracle: 10/7/3)')
    print(f"space w={table[0][1]} adv_q4={glyphs[0][2]}")


if __name__ == '__main__':
    main()
