#!/usr/bin/env python3
"""zone_probe.py — per-zone candidate arbitration for the seg-1 residual.

Phase-3 residual bake:
  1. per-module generation bake: match ONE OMF object against ONE target
     zone (HH16 seg-1), report exact hard bytes in-zone (generation pick).
  2. no-source blocks: match a whole LIB (or a directory of sweep OBJs)
     against the four unidentified function-sized blocks.

Usage:
  zone_probe.py --obj D:/.../OPEN8.OBJ            # all default zones
  zone_probe.py --objdir ~/.cache/.../OBJX --zone open=0x35d6:0x3796
  zone_probe.py --lib "....../CWL.LIB" --zone Z5=0x4db3:0x4eab
"""
import argparse
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import omf_match as OM

TARGET = "iso_extract/HH16.EXE"

# HH16 seg-1 zones (seg1-order.txt): eight drifting modules + the
# four no-source blocks (248B@0x4db3, 231B@0x1d95, 217B@0x16a6,
# 211B@0x18f6 — the first lies inside PADZ5, the others inside PADZ1/PADZ2).
ZONES = {
    "open":     (0x35d6, 0x3796),
    "exit":     (0x4996, 0x4a5d),
    "fheap":    (0x4614, 0x4804),
    "signal":   (0x4b48, 0x4daa),
    "vprinter": (0x2452, 0x292b),
    "fseek":    (0x2b38, 0x2d20),
    "perror":   (0x2d24, 0x2db4),
    "setvbuf":  (0x318c, 0x32ae),
    "Z5@4db3":  (0x4db3, 0x4eab),
    "Z2@1d95":  (0x1d95, 0x1e7c),
    "Z1a@16a6": (0x16a6, 0x177f),
    "Z1b@18f6": (0x18f6, 0x19c9),
}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--obj", action="append", default=[])
    ap.add_argument("--objdir", action="append", default=[])
    ap.add_argument("--lib", action="append", default=[])
    ap.add_argument("--zone", action="append", default=None,
                    help="NAME=lo:hi hex (repeatable; default: known set)")
    ap.add_argument("--tag", default=None, help="label for the run")
    a = ap.parse_args()
    zones = {}
    if a.zone:
        for z in a.zone:
            k, rng = z.split("=")
            lo, hi = rng.split(":")
            zones[k] = (int(lo, 16), int(hi, 16))
    else:
        zones = dict(ZONES)

    paths = list(a.obj)
    for d in a.objdir:
        paths += [os.path.join(d, f) for f in sorted(os.listdir(d))
                  if f.upper().endswith(".OBJ")]
    paths += a.lib
    if not paths:
        sys.exit("nothing to match")

    data, fixups, rawcnt = OM.ne_seg_with_fixups(TARGET, 1)
    n = len(data)
    tmask = bytearray(n)
    for off, span in fixups:
        for k in range(off, min(off + span, n)):
            tmask[k] = 1
    index = OM.build_index(data, tmask)

    # exact in-zone hard: per placement, walk the zone intersection and
    # count data[i]==img[qi] where neither side is a wildcard/hole.
    zh = {k: {} for k in zones}   # zone -> source -> hard bytes
    zo = {k: {} for k in zones}   # zone -> source -> covered bytes
    rows = []
    for p in paths:
        ms, _, _, _, _ = OM.parse_lib(p)
        for m in ms:
            img = m["segs"].get(1, bytearray())
            if len(img) < OM.NG:
                continue
            mmask = bytearray(len(img))
            for pos in m["wild"].get(1, set()):
                if pos < len(img):
                    mmask[pos] = 1
            for pos in m["holes"].get(1, set()):
                if pos < len(img):
                    mmask[pos] = 1
            pls = OM.match_module_seg(data, tmask, index, img, mmask)
            if not pls:
                continue
            merged = OM.merge_placements([pl + (1,) for pl in pls])
            tag = f"{os.path.basename(p)}:{m['name'] or m['idx']}"
            inzone = False
            for tl, tr, ql, qr, hard, seg in merged:
                for k, (zlo, zhi) in zones.items():
                    il, ir = max(tl, zlo), min(tr, zhi)
                    if ir <= il:
                        continue
                    h = c = 0
                    for i in range(il, ir):
                        qi = ql + i - tl
                        if qi >= len(img):
                            break
                        c += 1
                        if not tmask[i] and not mmask[qi] and \
                                data[i] == img[qi]:
                            h += 1
                    if c:
                        zo[k][tag] = zo[k].get(tag, 0) + c
                        zh[k][tag] = zh[k].get(tag, 0) + h
                    if c >= 24:
                        inzone = True
            if inzone:
                rows.append((tag, {k: (zo[k].get(tag, 0), zh[k].get(tag, 0))
                                   for k in zones
                                   if zo[k].get(tag, 0) >= 24}))
    print(f"== zone_probe{' ' + a.tag if a.tag else ''}: {len(paths)} inputs, "
          f"{len(rows)} with >=24B in-zone ==")
    for tag, zs in rows:
        parts = "  ".join(f"{k}:{h}/{c}" for k, (c, h) in sorted(zs.items(),
                                                                key=lambda kv: -kv[1][1]))
        print(f"  {tag:40s} {parts}")
    print("\n== best hard per zone ==")
    for k, (lo, hi) in zones.items():
        if not zh[k]:
            print(f"  {k:10s} [0x{lo:04x},0x{hi:04x}) {hi-lo:4d}B  NOTHING")
            continue
        top = sorted(zh[k].items(), key=lambda kv: -kv[1])[:4]
        tot = f"{sum(zh[k].values())}B hard / {sum(zo[k].values())}B cov (sum over sources)"
        print(f"  {k:10s} [0x{lo:04x},0x{hi:04x}) {hi-lo:4d}B  best: " +
              ", ".join(f"{t.split(':')[0]}={h}" for t, h in top) + f"  ({tot})")


if __name__ == "__main__":
    main()
