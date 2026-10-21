#!/usr/bin/env python3
"""viab_zone.py — host-side OBJ-vs-NE-segment zone measurement for the
phase-3 viability probe (src2/viab/).

zone_probe.py is hardwired to HH16.EXE segment 1 (the CRT band). This
driver reuses omf_match.py unchanged and parameterizes BOTH the target
segment and the zone, so the probe function (MenuEntryCtor, MAIN16 seg
27 at 0x06d8..0x075a) can be measured against its own span the same way
the RTL zones were proven: fixup-masked hard-byte count over the union
of 8-gram-seeded placements, plus an on-target anchor verdict and an
optional byte-level diff listing for the iteration loop.

Usage:
  python3 src2/viab/viab_zone.py \
      --obj <host-path-to>/VIABV1.OBJ --obj <...>/VIABV2.OBJ ...
  python3 src2/viab/viab_zone.py --obj X.OBJ --dump

Defaults: --target iso_extract/MAIN16.DLL:27  --zone 0x06d8:0x075a
Read-only; prints to stdout.
"""
import argparse
import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                os.pardir, "tools"))
import omf_match as OM


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--target", default="iso_extract/MAIN16.DLL:27",
                    help="PATH:ORDINAL of the NE target (default MAIN16 seg 27)")
    ap.add_argument("--zone", default="0x06d8:0x075a",
                    help="LO:HI hex span of the probe function (end exclusive)")
    ap.add_argument("--obj", action="append", default=[],
                    help="compiled .OBJ to place (repeatable)")
    ap.add_argument("--dump", action="store_true",
                    help="byte-level listing of the placement inside the zone")
    a = ap.parse_args()

    tpath, tord = a.target.rsplit(":", 1)
    zlo, zhi = (int(x, 16) for x in a.zone.split(":"))
    data, fixups, _ = OM.ne_seg_with_fixups(tpath, int(tord))
    n = len(data)
    tmask = bytearray(n)
    for off, span in fixups:
        for k in range(off, min(off + span, n)):
            tmask[k] = 1
    index = OM.build_index(data, tmask)
    print(f"== viab_zone: {tpath} seg {tord}  zone [0x{zlo:04x},0x{zhi:04x}) "
          f"{zhi - zlo}B  target fixups-masked bytes in zone: "
          f"{sum(tmask[zlo:zhi])}")

    for p in a.obj:
        ms, _, _, _, _ = OM.parse_lib(p)
        for m in ms:
            for si in sorted(m["segs"]):
                img = m["segs"][si]
                if len(img) < OM.NG:
                    continue
                mmask = bytearray(len(img))
                for pos in m["wild"].get(si, set()):
                    if pos < len(img):
                        mmask[pos] = 1
                for pos in m["holes"].get(si, set()):
                    if pos < len(img):
                        mmask[pos] = 1
                tag = (f"{os.path.basename(p)}:{m['name'] or m['idx']}"
                       f":seg{si} ({len(img)}B)")
                pls = OM.match_module_seg(data, tmask, index, img, mmask)
                if not pls:
                    print(f"\n-- {tag}: NO PLACEMENT in target segment")
                    continue
                merged = OM.merge_placements([pl + (1,) for pl in pls])
                print(f"\n-- {tag}: {len(pls)} placement(s), "
                      f"{len(merged)} merged range(s)")
                for tl, tr, ql, qr, hard, seg in merged:
                    il, ir = max(tl, zlo), min(tr, zhi)
                    if ir <= il:
                        continue
                    cov = h = 0
                    for i in range(il, ir):
                        qi = ql + i - tl
                        if qi >= len(img):
                            break
                        cov += 1
                        if not tmask[i] and not mmask[qi] \
                                and data[i] == img[qi]:
                            h += 1
                    anchor = "ON-TARGET" if tl == zlo else f"tl=0x{tl:04x}"
                    pct = 100.0 * h / cov if cov else 0.0
                    print(f"   [{anchor}] zone cover {h}/{cov} = {pct:.2f}% "
                          f"hard  (range 0x{il:04x}..0x{ir:04x}, "
                          f"module 0x{ql + il - tl:04x}..)"
                          + ("  <== PROBE SPAN" if tl <= zlo and tr >= zhi
                             else ""))
                    if a.dump and tl <= zlo and tr >= zhi:
                        qi0 = ql + il - tl
                        rows = []
                        for i in range(il, ir):
                            qi = qi0 + i - il
                            if qi >= len(img):
                                rows.append((i, None, "Z", ""))
                                continue
                            tm, mm = tmask[i], mmask[qi]
                            if tm or mm:
                                mark = "T" if tm and not mm else \
                                       ("M" if mm and not tm else "B")
                            elif data[i] == img[qi]:
                                mark = "="
                            else:
                                mark = "X"
                            note = " target-fixup" if tm else ""
                            note += " module-fixup/hole" if mm else ""
                            rows.append((i, qi, mark, note))
                        for i, qi, mark, note in rows:
                            tb = f"{data[i]:02x}"
                            mb = f"{img[qi]:02x}" if qi is not None else "--"
                            print(f"     0x{i:04x}  T:{tb} M:{mb}  {mark}"
                                  f"{note}")
    print("\n== notes ==")
    print("   '=' byte-equal hard; 'T' target NE-fixup operand (masked);")
    print("   'M' module FIXUPP/hole (masked); 'B' both; 'X' real mismatch;"
          " 'Z' placement ends before zone does.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
