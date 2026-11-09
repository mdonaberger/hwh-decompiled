#!/usr/bin/env python3
"""VIS-5 candidate scan: every RF's resource map inventoried; every
resource's bytes scanned for RGB triples near the measured bioclass
caption ink (157,170,68) — u8-triple and u16be-triple (high-byte)
patterns, L1 budget 24. Also lists every clut/pltt resource id != 999.
Ground-truth probe only; writes nothing outside /tmp.
"""
import os
import struct
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ISO = os.path.join(REPO, "iso_extract")
TARGET = (157, 170, 68)
L1_BUDGET = 24


def parse_map(data):
    if len(data) < 256:
        return []
    data_offset = struct.unpack_from(">I", data, 0)[0]
    map_offset = struct.unpack_from(">I", data, 4)[0]
    if map_offset == 0 or map_offset >= len(data):
        return []
    m = data[map_offset:]
    if len(m) < 28:
        return []
    tlo, nlo = struct.unpack_from(">HH", m, 24)
    num_types = struct.unpack_from(">H", m, tlo)[0] + 1
    out = []
    for i in range(num_types):
        eo = tlo + 2 + i * 8
        if eo + 8 > len(m):
            break
        tc = m[eo:eo + 4].decode("latin1")
        num_res, rlo = struct.unpack_from(">HH", m, eo + 4)
        rs = tlo + rlo
        for r in range(num_res + 1):
            ro = rs + r * 12
            if ro + 12 > len(m):
                break
            rid = struct.unpack_from(">h", m, ro)[0]
            dhi = m[ro + 5]
            dlo = struct.unpack_from(">H", m, ro + 6)[0]
            abs_off = data_offset + ((dhi << 16) | dlo)
            d_len = 0
            if abs_off + 4 <= len(data):
                d_len = min(struct.unpack_from(">I", data, abs_off)[0],
                            len(data) - abs_off - 4)
            out.append((tc, rid, abs_off + 4, d_len))
    return out


def l1(a, b):
    return abs(a[0] - b[0]) + abs(a[1] - b[1]) + abs(a[2] - b[2])


def main():
    hits = []
    colorish = []
    for fn in sorted(os.listdir(ISO)):
        if not fn.upper().endswith(".RF"):
            continue
        path = os.path.join(ISO, fn)
        data = open(path, "rb").read()
        resources = parse_map(data)
        print("== %s: %d resources, types: %s" % (
            fn, len(resources),
            sorted({tc for tc, *_ in resources})))
        for tc, rid, off, ln in resources:
            if tc.lower() in ("clut", "pltt"):
                print("   %s %d: %d bytes" % (tc, rid, ln))
                colorish.append((fn, tc, rid, off, ln))
            blob = data[off:off + ln]
            # u8-triple scan (byte-aligned, all alignments)
            for i in range(len(blob) - 2):
                t = (blob[i], blob[i + 1], blob[i + 2])
                d = l1(t, TARGET)
                if d <= L1_BUDGET:
                    hits.append((fn, tc, rid, off + i, "u8", t, d))
            # u16be high-byte scan
            for i in range(0, len(blob) - 5, 1):
                t = (blob[i], blob[i + 2], blob[i + 4])
                lo = (blob[i + 1], blob[i + 3], blob[i + 5])
                if any(v & 0x07 for v in lo):
                    continue  # not an 11-bit-ish canonical entry
                d = l1(t, TARGET)
                if d <= L1_BUDGET:
                    hits.append((fn, tc, rid, off + i, "u16be", t, d))
    print("\n== color resources with id != 999 ==")
    for fn, tc, rid, off, ln in colorish:
        if rid != 999:
            print("  %s %s %d (%d bytes @%d)" % (fn, tc, rid, ln, off))
    print("\n== ink-triple hits (L1<=%d of (157,170,68)) ==" % L1_BUDGET)
    seen = set()
    for fn, tc, rid, off, kind, t, d in hits:
        key = (fn, tc, rid, off, kind)
        if key in seen:
            continue
        seen.add(key)
        print("  %s %s %d @0x%x %s %s L1 %d" % (fn, tc, rid, off, kind, t, d))
    print("total %d" % len(seen))


if __name__ == "__main__":
    main()
