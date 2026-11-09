#!/usr/bin/env python3
"""VIS-5 decisive probe: find the DEMO caption ink (203,217,163) — whose
palette value is byte-law-proven (VIS-3) — encoded in the engine
binaries, to locate the ink's data source and its per-play neighbors.

Encodings scanned (every alignment):
  u8 triple RGB       CB D9 A3
  u8 triple BGR       A3 D9 CB
  PALETTEENTRY+flags  CB D9 A3 00 (unique alignment of the u8 scan)
  RGBQUAD             A3 D9 CB 00
  Mac RGBColor 16-bit (v*257) big-endian per channel: CB CB D9 D9 A3 A3
  Mac RGBColor 16-bit low-byte  (0,v): 00 CB 00 D9 00 A3
  u16le 565 packed / u16be 565 packed / 555 variants of the value
Targets: demo caption (203,217,163), demo title (217,231,65) [slot 53],
the realized-law swaps' partners — plus the raw scan for olive triples
near (170,181,74) (the bioclass measured band) in the same encodings.
"""
import os
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
FILES = [
    os.path.join(REPO, "iso_extract/MAIN16.DLL"),
    os.path.join(REPO, "iso_extract/HH16.EXE"),
    os.path.join(REPO, "iso_extract/UNMAIN16.DLL"),
    os.path.join(REPO, "iso_extract/UNLOCK.EXE"),
]


def pat_u8(rgb):
    return [bytes(rgb), bytes(rgb[::-1])]


def pat_mac16(rgb):
    hi = bytes(b for c in rgb for b in (c, c))          # CB CB D9 D9 A3 A3
    lo = bytes(b for c in rgb for b in (0, c))          # 00 CB 00 D9 00 A3
    return [hi, lo]


def pat_packed(rgb):
    r, g, b = rgb
    w565 = ((r >> 3) << 11) | ((g >> 2) << 5) | (b >> 3)
    w555 = ((r >> 3) << 10) | ((g >> 3) << 5) | (b >> 3)
    out = []
    for w in (w565, w555):
        out += [w.to_bytes(2, "little"), w.to_bytes(2, "big")]
    return out


def find_all(blob, pat):
    out, i = [], blob.find(pat)
    while i != -1:
        out.append(i)
        i = blob.find(pat, i + 1)
    return out


def main():
    targets = {
        "demo-caption-61 (203,217,163)": (203, 217, 163),
        "demo-title-53 (217,231,65)": (217, 231, 65),
        "bioclass-ink-band-mean (170,181,74)": (170, 181, 74),
    }
    for path in FILES:
        if not os.path.exists(path):
            continue
        blob = open(path, "rb").read()
        print("== %s (%d bytes)" % (os.path.basename(path), len(blob)))
        for nm, rgb in targets.items():
            pats = [(kind, p)
                    for kind, plist in (("u8rgb/bgr", pat_u8(rgb)),
                                        ("mac16", pat_mac16(rgb)),
                                        ("packed", pat_packed(rgb)))
                    for p in plist]
            for kind, p in pats:
                hits = find_all(blob, p)
                for h in hits:
                    ctx = blob[max(0, h - 8):h + 14].hex()
                    print("   %-28s %-10s @0x%06x  ctx %s" % (nm, kind, h, ctx))


if __name__ == "__main__":
    main()
