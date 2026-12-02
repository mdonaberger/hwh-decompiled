#!/usr/bin/env python3
"""modal_measure.py — the Mac goldens' dialogs, measured against the port.

  tools/modal_measure.py GOLDEN.png DX DY TEXT[@X,Y] [...] [--runs MINLEN] [--font FILE]

The golden as a 1x plane (tools/golden1x.py), then every TEXT is looked for
with the engine's own bitmap face (fonts/geneva12-bold.bin, a GVB1 file:
u32 magic, ascent, descent, count, then per glyph u8 char, u8 advance, i8
bearingX, u8 bearingY, u8 height, u8 width and its rows) and its best cell
top-left in the plane is printed with the share of its ink the golden has
there (1.00 is the same glyphs). @X,Y names a search centre in the plane
(default: the whole dialog, which is slow); the search is +/-40 px around it.
--runs prints the plane's black lines of at least MINLEN px in the dialog
region (rows 0..300 by default) — the boxes the dialogs are made of.
"""
import sys
import os
import struct
import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import golden1x

HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


class Face:
    def __init__(self, path):
        d = open(path, 'rb').read()
        assert d[:4] == b'GVB1'
        self.ascent, self.descent, count = struct.unpack('>III', d[4:16])
        self.g = {}
        p = 16
        for _ in range(count):
            code, adv, bx, by, h, w = d[p], d[p + 1], struct.unpack('b', d[p + 2:p + 3])[0], d[p + 3], d[p + 4], d[p + 5]
            p += 6
            rows = d[p:p + h * ((w + 7) // 8)]
            p += h * ((w + 7) // 8)
            self.g[code] = (adv, bx, by, h, w, rows)

    def glyph(self, b):
        return self.g.get(b) or self.g[ord('?')]
    def mask(self, s, pad=2):
        """the string as a boolean mask: mask[y, x] is ink at (origin_x + x - pad,
        origin_y + y - pad); returns (mask, pad, advance)."""
        cum = 0
        cells = []
        for ch in s.encode('cp1252', 'replace'):
            adv, bx, by, h, w, rows = self.glyph(ch)
            x = ((cum + 8) >> 4) + bx
            y = self.ascent - by
            cells.append((x, y, h, w, rows))
            cum += adv * 16
        total = (cum + 8) >> 4
        H = self.ascent + self.descent
        m = np.zeros((H + 2 * pad, total + 2 * pad), bool)
        for x, y, h, w, rows in cells:
            for r in range(h):
                for c in range(w):
                    if (rows[r * ((w + 7) // 8) + (c >> 3)] >> (7 - (c & 7))) & 1:
                        m[y + r + pad, x + c + pad] = True
        return m, pad, total

def find_text(L, face, s, cx, cy, radius=40):
    m, pad, adv = face.mask(s)
    H, W = m.shape
    dark = 255.0 - L
    best = None
    for y in range(max(0, cy - radius), min(L.shape[0] - H, cy + radius)):
        for x in range(max(0, cx - radius), min(L.shape[1] - W, cx + radius)):
            v = dark[y:y + H, x:x + W][m].sum()
            if best is None or v > best[0]:
                best = (v, x, y)
    v, x, y = best
    return x + pad, y + pad, v / (255.0 * m.sum()), adv   # the cell's origin: the mask's index 0 is pad above it


def find_text2(L, face, s, cx, cy, radius=40):
    """find_text with the cell's box scored against its ink: the mean darkness
    under the mask less the mean darkness of the box outside it, so a match
    over other text scores low. Returns (x, y, score, adv)."""
    m, pad, adv = face.mask(s)
    H, W = m.shape
    dark = 255.0 - L
    inside = m
    outside = ~m
    best = None
    for y in range(max(0, cy - radius), min(L.shape[0] - H, cy + radius)):
        for x in range(max(0, cx - radius), min(L.shape[1] - W, cx + radius)):
            w = dark[y:y + H, x:x + W]
            v = w[inside].mean() - w[outside].mean()
            if best is None or v > best[0]:
                best = (v, x, y)
    v, x, y = best
    return x + pad, y + pad, v / 255.0, adv


def runs(arr):
    out, start = [], None
    for i, x in enumerate(arr):
        if x and start is None:
            start = i
        if not x and start is not None:
            out.append((start, i - 1))
            start = None
    if start is not None:
        out.append((start, len(arr) - 1))
    return out


def main():
    args = sys.argv[1:]
    golden, dx, dy = args[0], int(args[1]), int(args[2])
    texts = [a for a in args[3:] if not a.startswith('--') and not a[0].isdigit()]
    minlen = 8
    font = os.path.join(HERE, 'fonts', 'geneva12-bold.bin')
    rows_to = 300
    for i, a in enumerate(args):
        if a == '--runs':
            minlen = int(args[i + 1])
        if a == '--font':
            font = args[i + 1]
        if a == '--rows':
            rows_to = int(args[i + 1])
    v = golden1x.plane(golden, dx, dy)
    L = v.mean(axis=2)
    if minlen > 0:
        B = L < 80
        print('horizontal black runs >= %d (rows < %d):' % (minlen, rows_to))
        for y in range(min(rows_to, B.shape[0])):
            for a, b in runs(B[y]):
                if b - a + 1 >= minlen:
                    print('  row %3d: cols %3d..%3d (%d)' % (y, a, b, b - a + 1))
        print('vertical black runs >= %d (rows < %d):' % (minlen, rows_to))
        for x in range(B.shape[1]):
            for a, b in runs(B[:rows_to, x]):
                if b - a + 1 >= minlen:
                    print('  col %3d: rows %3d..%3d (%d)' % (x, a, b, b - a + 1))
    if texts:
        face = Face(font)
        print('text (cell top-left in the plane, the share of its ink there, advance):')
        for t in texts:
            if '@' in t:
                s, at = t.rsplit('@', 1)
                cx, cy = (int(q) for q in at.split(','))
            else:
                s, cx, cy = t, 320, 120
            x, y, share, adv = find_text2(L, face, s, cx, cy)
            print('  %-28s at (%3d,%3d) ink %.2f adv %d' % (repr(s), x, y, share, adv))


if __name__ == '__main__':
    main()
