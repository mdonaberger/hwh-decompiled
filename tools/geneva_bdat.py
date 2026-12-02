#!/usr/bin/env python3
"""geneva_bdat.py — the bitmap strikes of Apple's legacy Geneva (/System/Library/Fonts/Geneva.ttf).

  tools/geneva_bdat.py [--ppem 12] [--glyph "mis"] [--dump DIR]

The font carries its hand-tuned screen bitmaps in 'bloc'/'bdat' (Apple's
bitmap location/data tables: the faces Mac OS 9 drew at 9, 10, 12, 14, 18, 20
and 24 px); fontTools' EBLC reader does not take them, so they are read here.
The layout, measured on the table: per strike a u16 offset per glyph in the
font's glyph order, relative to the strike's own data (whose place in bdat
the second entry carries); the record of glyph g sits at entry g + 2 and is
[h, w, bearingX, bearingY, advance] (5 bytes), then three 0xff bytes, then
h rows of ceil(w / 8) bytes, the top row first, the ink in the high bits.

Each strike prints its line metrics and, with --glyph, the glyphs' bitmaps
as text art beside their metrics. --dump DIR writes DIR/geneva<N>.json (the
strike read back: per printable ASCII character the bitmap rows (1 = ink),
the bearings and the advance) and DIR/geneva<N>.bin, the same in the GVB1
layout the port's text layer loads (recomp/hal/font_mac.c) to draw the
editor's text in the original's own bitmaps.
"""
import sys
import struct
import json
import os
from fontTools.ttLib import TTFont

FONT = '/System/Library/Fonts/Geneva.ttf'


def strikes(font_path=FONT):
    f = TTFont(font_path)
    bloc = f.reader['bloc']
    bdat = f.reader['bdat']
    cmap = f.getBestCmap()
    gid_of = {name: i for i, name in enumerate(f.getGlyphOrder())}
    version, num = struct.unpack_from('>II', bloc, 0)
    out = []
    for i in range(num):
        base = 8 + i * 48
        arr_off = struct.unpack_from('>I', bloc, base)[0]
        asc, desc, width_max = struct.unpack_from('>bbB', bloc, base + 16)
        first, last = struct.unpack_from('>HH', bloc, base + 40)
        ppem, depth, flags = struct.unpack_from('>BBB', bloc, base + 44)[0], bloc[base + 46], bloc[base + 47]
        first_idx, last_idx, add = struct.unpack_from('>HHI', bloc, arr_off)
        sub = arr_off + add
        fmt, imgfmt = struct.unpack_from('>HH', bloc, sub)
        n = last_idx - first_idx + 1
        vals = struct.unpack_from('>%dH' % (n + 1), bloc, sub + 4)
        out.append(dict(ppem=ppem, asc=asc, desc=desc, width_max=width_max, fmt=fmt, imgfmt=imgfmt,
                        data_base=vals[1], offsets=vals, bdat=bdat, cmap=cmap, gid_of=gid_of))
    return out


def glyph(strike, ch):
    """the bitmap of a character in a strike: dict(rows, h, w, bx, by, adv) or None"""
    name = strike['cmap'].get(ord(ch))
    gid = strike['gid_of'].get(name) if name else None
    if gid is None or gid + 3 > len(strike['offsets']):
        return None
    bdat = strike['bdat']
    a = strike['offsets'][gid + 2]
    if a >= len(bdat):
        return None
    pos = strike['data_base'] + a
    h, w, bx, by, adv = struct.unpack_from('>BBbbB', bdat, pos)
    pos += 5 + 3                      # the metrics, then the three 0xff bytes
    rb = (w + 7) // 8
    rows = []
    for r in range(h):
        row = bdat[pos + r * rb:pos + (r + 1) * rb]
        rows.append([[(row[c >> 3] >> (7 - (c & 7))) & 1 for c in range(w)]])
    return dict(rows=rows, h=h, w=w, bx=bx, by=by, adv=adv)


def write_gvb1(path, ppem, ascent, descent, glyphs):
    """the GVB1 file recomp/hal/font_mac.c loads: magic, ascent, descent, count,
    then per glyph u8 char, u8 advance, i8 bearingX, u8 bearingY, u8 height,
    u8 width and the packed rows (top first, ink in the high bits)"""
    import struct
    recs = sorted((ord(ch), g) for ch, g in glyphs.items())
    with open(path, 'wb') as fh:
        fh.write(struct.pack('>4sIII', b'GVB1', ascent, descent, len(recs)))
        for code, g in recs:
            rows = [[int(v) for v in r] for r in g['rows']]
            h, w = len(rows), (len(rows[0]) if rows else 0)
            fh.write(struct.pack('>BBbBBB', code, g['adv'], g['bx'], g['by'], h, w))
            rb = (w + 7) // 8
            for r in rows:
                packed = bytearray(rb)
                for c, v in enumerate(r):
                    if v:
                        packed[c >> 3] |= 0x80 >> (c & 7)
                fh.write(bytes(packed))


def dump(strike, path):
    glyphs = {}
    for code in range(0x20, 0x7F):
        g = glyph(strike, chr(code))
        if g is None:
            continue
        glyphs[chr(code)] = dict(rows=[''.join('#' if v else '.' for v in r[0]) for r in g['rows']], h=g['h'], w=g['w'],
                                 bx=g['bx'], by=g['by'], adv=g['adv'])
    with open(path, 'w') as fh:
        json.dump(dict(ppem=strike['ppem'], asc=strike['asc'], desc=strike['desc'], glyphs=glyphs), fh, sort_keys=True, indent=0)
    return len(glyphs)


def main():
    args = sys.argv[1:]
    ppem = 12
    glyphs = None
    out = None
    for i, a in enumerate(args):
        if a == '--ppem':
            ppem = int(args[i + 1])
        if a == '--glyph':
            glyphs = args[i + 1]
        if a == '--dump':
            out = args[i + 1]
    for s in strikes():
        print('strike ppem %2d  ascent %d descent %d  widthMax %d  index format %d image format %d  data at 0x%x' %
              (s['ppem'], s['asc'], s['desc'], s['width_max'], s['fmt'], s['imgfmt'], s['data_base']))
        if s['ppem'] != ppem:
            continue
        if out:
            os.makedirs(out, exist_ok=True)
            print('  wrote %s/geneva%d.json: %d glyphs' % (out, ppem, dump(s, os.path.join(out, 'geneva%d.json' % ppem))))
            glyphs = {}
            for code in range(0x20, 0x7F):
                g = glyph(s, chr(code))
                if g is not None:
                    glyphs[chr(code)] = dict(adv=g['adv'], bx=g['bx'], by=g['by'], rows=[r[0] for r in g['rows']])
            write_gvb1(os.path.join(out, 'geneva%d.bin' % ppem), ppem, s['asc'], -s['desc'], glyphs)
            print('  wrote %s/geneva%d.bin' % (out, ppem))
        if glyphs:
            for ch in glyphs:
                g = glyph(s, ch)
                if not g:
                    print(repr(ch), 'none')
                    continue
                print(repr(ch), 'h', g['h'], 'w', g['w'], 'bx', g['bx'], 'by', g['by'], 'adv', g['adv'])
                for r in g['rows']:
                    print('    ' + ''.join('#' if v else '.' for v in r[0]))


if __name__ == '__main__':
    main()
