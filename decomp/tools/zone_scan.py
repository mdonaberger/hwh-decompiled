#!/usr/bin/env python3
"""zone_scan.py — fast, memory-bounded search for a target byte range inside
every module of every supplied Borland .LIB / .OBJ.

WHY A NEW TOOL: decomp/tools/zone_probe.py uses the general placement
matcher (index over the whole segment + up to 400 candidates per module
position). On a 248-library sweep that is O(modules x 21k) with a large
constant and gets OOM-killed. This tool asks a much narrower question:

    "Does ANY module in these libraries contain these target bytes?"

and answers it with a fast anchor search (bytes.find on a distinctive
fixed run) followed by a fixup-masked verification. Memory is O(one
library at a time).

Fixup semantics match the campaign's law: NE load-time fixup operand bytes
are loader-supplied, so they are WILDCARDED on the target side; OMF
wildcards/holes are wildcarded on the module side. A placement is
"hard" when every non-wildcard byte on both sides agrees.

Usage:
  zone_scan.py --lib A.LIB --lib B.LIB --zone NAME=LO:HI [--zone ...]
                [--min-run 16] [--min-pct 50] [--json OUT.json]
"""
import argparse
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import omf_match as OM

TARGET_DEFAULT = "iso_extract/HH16.EXE"


def masked_eq(a, amask, b, bmask, lo, hi):
    """Compare a[lo:hi] vs b[0:hi-lo] with both masks applied.
    Returns (hard, compared)."""
    hard = 0
    compared = 0
    for i in range(lo, hi):
        j = i - lo
        if j >= len(b):
            break
        if amask[i] or bmask[j]:
            continue
        compared += 1
        if a[i] == b[j]:
            hard += 1
    return hard, compared


def find_anchor(tdata, tmask, lo, hi, min_run):
    """Pick ONE distinctive fixed window inside [lo,hi) to search for.

    Returns (offset, length) of a window of `min_run` consecutive
    NON-wildcard bytes, preferring the longest fixed run in the zone.
    """
    best = None
    run_start = None
    for i in range(lo, hi):
        if tmask[i]:
            run_start = None
            continue
        if run_start is None:
            run_start = i
        runlen = i - run_start + 1
        if best is None or runlen > best[1]:
            best = (run_start, runlen)
    if best and best[1] >= min_run:
        return (best[0], min(best[1], 32))
    return None


def anchor_candidates(tdata, tmask, lo, hi, min_run, max_anchors=24):
    """Several fixed windows spread across [lo,hi).

    A module need not START at the zone start (the known errexit block
    starts at 0x4dc6, inside Z5 which begins at 0x4db3). A single anchor
    taken at the zone's first fixed run would then never be found in the
    module. Spreading multiple windows across the zone guarantees at least
    one falls inside the module's own coverage.
    """
    out = []
    n = hi - lo
    if n < min_run:
        return out
    step = max(1, (n - min_run) // max_anchors) if max_anchors else 1
    for off in range(lo, hi - min_run + 1, step):
        if all(not tmask[off + k] for k in range(min_run)):
            out.append((off, min_run))
    if not out:
        a = find_anchor(tdata, tmask, lo, hi, min_run)
        if a:
            out.append(a)
    return out


def scan_module(img, mmask, tdata, tmask, zone, min_run, min_pct):
    """Search one module image for the target zone.

    Alignment model: a module need NOT start at the zone start. We locate
    a distinctive fixed run (the anchor) inside the zone, find that run in
    the module, and derive the module's own base offset in target space:
    t0 = anchor_target_offset - anchor_module_offset. The comparison then
    covers the intersection of the module image and the zone.

    (This matters: the known errexit block walks 0x4dc6..0x4fa8, i.e. the
    module STARTS inside the Z5 zone and runs past it. A zone-anchored
    model would never place it.)
    """
    lo, hi = zone
    zlen = hi - lo
    if zlen < 8 or len(img) < 8:
        return None
    anchors = anchor_candidates(tdata, tmask, lo, hi, min_run)
    if not anchors:
        return None
    results = []
    seen_t0 = set()
    for aoff, alen in anchors:
        needle = bytes(tdata[aoff:aoff + alen])
        start = 0
        while True:
            p = img.find(needle, start)
            if p < 0:
                break
            start = p + 1
            t0 = aoff - p      # module offset 0 maps to target offset t0
            if t0 in seen_t0:
                continue
            seen_t0.add(t0)
            # compare over the intersection of [t0, t0+len(img)) and [lo, hi)
            clo = max(t0, lo)
            chi = min(t0 + len(img), hi)
            if chi - clo < 16:
                continue
            hard = 0
            compared = 0
            for i in range(clo, chi):
                j = i - t0
                if j < 0 or j >= len(img):
                    break
                if tmask[i] or mmask[j]:
                    continue
                compared += 1
                if tdata[i] == img[j]:
                    hard += 1
            if compared == 0:
                continue
            pct = 100.0 * hard / compared
            if pct >= min_pct:
                results.append({"t0": t0, "hard": hard, "compared": compared,
                                "pct": round(pct, 2),
                                "zone_cov": chi - clo})
    if not results:
        return None
    results.sort(key=lambda r: (-r["hard"], -r["pct"]))
    return results[0]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--lib", action="append", default=[])
    ap.add_argument("--obj", action="append", default=[])
    ap.add_argument("--objdir", action="append", default=[])
    ap.add_argument("--target", default=TARGET_DEFAULT)
    ap.add_argument("--seg", type=int, default=1)
    ap.add_argument("--zone", action="append", default=[],
                    help="NAME=LO:HI hex (repeatable)")
    ap.add_argument("--min-run", type=int, default=16)
    ap.add_argument("--min-pct", type=float, default=50.0)
    ap.add_argument("--json", default=None)
    a = ap.parse_args()

    paths = list(a.lib) + list(a.obj)
    for d in a.objdir:
        if os.path.isdir(d):
            paths += [os.path.join(d, f) for f in sorted(os.listdir(d))
                      if f.upper().endswith(".OBJ")]
    if not paths:
        sys.exit("nothing to scan")

    zones = {}
    for z in a.zone:
        k, rng = z.split("=")
        lo, hi = rng.split(":")
        zones[k] = (int(lo, 16), int(hi, 16))
    if not zones:
        sys.exit("need at least one --zone")

    tdata, fixups, cnt = OM.ne_seg_with_fixups(a.target, a.seg)
    tmask = bytearray(len(tdata))
    for off, span in fixups:
        for k in range(off, min(off + span, len(tmask))):
            tmask[k] = 1

    print(f"target {a.target} seg{a.seg}: {len(tdata)}B, {cnt} fixups; "
          f"{len(paths)} inputs; {len(zones)} zone(s)")
    for k, (lo, hi) in zones.items():
        print(f"  zone {k}: 0x{lo:04x}..0x{hi:04x} ({hi-lo}B)")

    best = {k: [] for k in zones}
    for p in paths:
        try:
            ms, _, _, _, _ = OM.parse_lib(p)
        except Exception as e:
            print(f"  !! {os.path.basename(p)}: {e}")
            continue
        for m in ms:
            img = m["segs"].get(1, bytearray())
            if len(img) < 16:
                continue
            mmask = bytearray(len(img))
            for pos in m["wild"].get(1, set()):
                if pos < len(img):
                    mmask[pos] = 1
            for pos in m["holes"].get(1, set()):
                if pos < len(img):
                    mmask[pos] = 1
            for k, z in zones.items():
                r = scan_module(img, mmask, tdata, tmask, z,
                                a.min_run, a.min_pct)
                if r:
                    tag = f"{os.path.basename(p)}:{m['name'] or m['idx']}"
                    best[k].append((r["pct"], r["hard"], r["compared"],
                                    r["t0"], tag))

    print()
    for k, z in zones.items():
        rows = sorted(best[k], reverse=True)
        print(f"== zone {k} (0x{z[0]:04x}..0x{z[1]:04x}) : "
              f"{len(rows)} candidate module(s) ==")
        for pct, hard, comp, t0, tag in rows[:12]:
            print(f"   {pct:6.2f}%  hard {hard}/{comp}  base@T:0x{t0:04x}  {tag}")
        if not rows:
            print("   (nothing)")

    if a.json:
        with open(a.json, "w") as f:
            json.dump({k: [{"pct": p, "hard": h, "compared": c, "t0": q, "tag": t}
                           for p, h, c, q, t in sorted(v, reverse=True)]
                       for k, v in best.items()}, f, indent=2)
        print(f"json -> {a.json}")


if __name__ == "__main__":
    main()
