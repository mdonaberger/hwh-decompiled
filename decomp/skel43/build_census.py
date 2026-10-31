#!/usr/bin/env python3
"""build_census.py - Fixtab31221 census builder (host-side, rig-only helper).

Walks fixdiff target-only + form-mismatch rows for ords 3/12/21 on BOTH
binaries (iso vs the boot-40 rebind products), asserts the shared-cell law
(identical soff sets + identical classes H vs U), and emits the lane
manifest `ext31221_sites.json`:

    {"_generator": ..., "ords": {"3": {...}, "12": {...}, "21": {...}}}
    per ord: {"seg": N, "seglen": hex, "sites": [row...]}

Each row: {seg, soff (segment-absolute), side ('H'/'U' or 'S' shared),
stem (owning cell ASM, sans side), rel (cell-relative), cls (st name),
f1, f2, tgt (seg:off or modref:ord), img (hex), kind}.

kind classification:
  imp_call   - POINTER import-ordinal (parked call seat -> retarget)
  imp_imm16  - PTR32 import-ordinal at a mov-imm16 site (inject)
  dd_ptr     - POINTER internal self/cross-seg (SOURCE route: DD FAR PTR)
  st5_int    - PTR32 internal (inject; segidx+disp / EXTDEF+1)
  st2_a0     - OFFSET internal add=0 img ff ff (inject)
  st2_a1     - OFFSET internal add=1 img 00 00 (inject)
  fp_hint    - PTR32 alg3 add=1 (fp_sidecar pathway, FI*QQ class = tgtA)

Publics for dd_ptr targets must exist (checked against the cand MAP);
st5_int targets ride segidx+disp (no public needed).

Usage: python3 build_census.py --iso iso_extract --cand decomp/rc/out \
        [--map .vm/work/SKEL43/HH16.MAP] [--out ext31221_sites.json]
"""
import argparse
import json
import os
import re
import struct
import subprocess
import sys

REPO = os.path.dirname(os.path.abspath(os.path.join(__file__)))
ORIG = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
if REPO.endswith("decomp/skel43"):
    REPO = os.path.dirname(os.path.dirname(REPO))

ORDS = (3, 12, 21)
STN = {0: "LOBYTE", 2: "OFFSET", 3: "POINTER", 4: "SELECTOR", 5: "PTR32",
       6: "OFF32"}
SPAN = {0: 1, 2: 2, 3: 4, 4: 2, 5: 4, 6: 4}

# owning-cell spans per ord per side, from the cell headers (H-side;
# U-side twins share the spans).  [lo, hi) segment-absolute.
CELLS = {
    3: [("H0000627", 0x0000, 0x0627), ("H0627D23", 0x0627, 0x0d23),
        ("HD23125F", 0x0d23, 0x125f), ("H25F1895", 0x125f, 0x1895),
        ("H895201F", 0x1895, 0x201f), ("H01F26C9", 0x201f, 0x26c9),
        ("H6C92BF7", 0x26c9, 0x2bf7)],
    12: [("H0000447", 0x0000, 0x0447), ("H044786E", 0x0447, 0x086e),
         ("H086EDCB", 0x086e, 0x0dcb), ("HDCB1362", 0x0dcb, 0x1362),
         ("H3621A25", 0x1362, 0x1a25)],
    21: [("H00003EB", 0x0000, 0x03eb), ("H03EB821", 0x03eb, 0x0821),
         ("H0821F5A", 0x0821, 0x0f5a), ("HF5A1241", 0x0f5a, 0x1241),
         ("H241163E", 0x1241, 0x163e), ("H63E1B64", 0x163e, 0x1b64),
         ("HB641D71", 0x1b64, 0x1d71)],
}


def ne_hdr(d):
    ne = struct.unpack_from("<I", d, 0x3C)[0]
    g = lambda o: struct.unpack_from("<H", d, ne + o)[0]
    return ne, g(0x22), g(0x32), g(0x18)


def load_side(path, ordinal):
    d = open(path, "rb").read()
    ne, segtab, shift, nseg = ne_hdr(d)
    soff, slen, flags, mna = struct.unpack_from("<4H", d, ne + segtab + (ordinal - 1) * 8)
    base = soff << shift
    cnt = struct.unpack_from("<H", d, base + slen)[0]
    recs = {}
    for i in range(cnt):
        f1, f2, s, t1, t2 = struct.unpack_from("<BBHHH", d, base + slen + 2 + i * 8)
        span = SPAN.get(f1 & 7, 4)
        recs[s] = (f1, f2, t1, t2, d[base + s:base + s + span])
    return d[base:base + slen], recs


def map_publics(mapfile):
    pub = set()
    txt = open(mapfile, errors="replace").read()
    for m in re.finditer(r"^ ([0-9A-F]{4}):([0-9A-F]{4})\s+(\S+)", txt, re.M):
        pub.add((int(m.group(1), 16), int(m.group(2), 16)))
    return pub


def classify(stn, alg, add):
    if stn == "POINTER" and alg == 1:
        return "imp_call"
    if stn == "PTR32" and alg == 1:
        return "imp_imm16"
    if stn == "PTR32" and alg == 3 and add:
        return "fp_hint"
    if stn == "POINTER" and alg == 0:
        return "dd_ptr"
    if stn == "PTR32" and alg == 0:
        return "st5_int"
    if stn == "OFFSET" and alg == 0:
        return "st2_a1" if add else "st2_a0"
    return "unk"


def owner(ordn, soff, side="H"):
    for nm, lo, hi in CELLS[ordn]:
        if lo <= soff < hi:
            base = nm[1:] if nm[0] in "HU" else nm
            return (side + base), lo
    raise SystemExit("no owning cell for ord %d soff 0x%x" % (ordn, soff))


def fixdiff(target, cand, ordn):
    out = subprocess.run(
        [sys.executable, os.path.join(REPO, "src2", "tools", "fixdiff.py"),
         target, cand, "--ord", str(ordn)],
        capture_output=True, text=True, check=True).stdout
    rows = []
    in_to = in_mm = False
    for ln in out.splitlines():
        if ln.startswith("== target-only"):
            in_to, in_mm = True, False
            continue
        if ln.startswith("== form mismatches"):
            in_to, in_mm = False, True
            continue
        if ln.startswith("== missing-record law"):
            in_to = in_mm = False
            continue
        m = re.match(r"\s*[+] soff=0x([0-9a-f]+) (\w+)\s+alg=(\d) add=(\d) "
                     r"tgt=(\d+):([0-9a-f]+) img=((?:[0-9a-f]{2} ?)+)", ln)
        if m and in_to:
            rows.append(dict(soff=int(m.group(1), 16), stn=m.group(2),
                             alg=int(m.group(3)), add=int(m.group(4)),
                             t1=int(m.group(5)), t2=int(m.group(6), 16),
                             img=m.group(7).strip()))
            continue
        m = re.match(r"\s*([TC]) soff=0x([0-9a-f]+) (\w+)\s+alg=(\d) add=(\d) "
                     r"tgt=(\d+):([0-9a-f]+) img=((?:[0-9a-f]{2} ?)+)", ln)
        if m and in_mm:
            d = dict(soff=int(m.group(2), 16), stn=m.group(3),
                     alg=int(m.group(4)), add=int(m.group(5)),
                     t1=int(m.group(6)), t2=int(m.group(7), 16),
                     img=m.group(8).strip())
            if m.group(1) == "T":
                rows.append(d)
    return rows


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--iso", default="iso_extract")
    ap.add_argument("--cand", default="decomp/rc/out")
    ap.add_argument("--map", default=".vm/work/SKEL43/HH16.MAP")
    ap.add_argument("--out", default=os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                                  "ext31221_sites.json"))
    a = ap.parse_args()
    pub = map_publics(a.map)
    sides = {"H": ("HH16.EXE", "HH16"), "U": ("DGUNL.EXE", "UNLOCK")}
    man = {"_generator": "Fixtab31221 build_census (boot-40 baseline)",
           "ords": {}}
    for ordn in ORDS:
        per = {}
        for side, (fn, iso_fn) in sides.items():
            isopath = os.path.join(REPO, a.iso, iso_fn + ".EXE")
            candpath = os.path.join(REPO, a.cand, fn)
            seg, recs = load_side(isopath, ordn)
            rows = fixdiff(isopath, candpath, ordn)
            sites = []
            for r in rows:
                stem, lo = owner(ordn, r["soff"], side)
                sites.append(dict(
                    soff=r["soff"], rel=r["soff"] - lo, stem=stem,
                    kind=classify(r["stn"], r["alg"], r["add"]),
                    stn=r["stn"], alg=r["alg"], add=r["add"],
                    tgt=[r["t1"], r["t2"]], img=r["img"]))
            per[side] = dict(seg=ordn, seglen=len(seg), nsites=len(sites),
                             sites=sites)
        # shared-cell law: identical record identity H vs U (020 sec 2:
        # identical soff sets, same classes/targets; img may differ at
        # the per-binary twin-delta clusters - informational only)
        key = lambda s: (s["soff"], s["stn"], s["alg"], s["add"], tuple(s["tgt"]))
        hk = sorted(map(key, per["H"]["sites"]))
        uk = sorted(map(key, per["U"]["sites"]))
        assert hk == uk, f"ord {ordn}: shared-cell law VIOLATED ({len(hk)} vs {len(uk)})"
        # dd_ptr public check (H-side MAP is the shared plane)
        for s in per["H"]["sites"]:
            if s["kind"] == "dd_ptr":
                assert (ordn, s["tgt"][1]) in pub, \
                    f"no public at {ordn}:{s['tgt'][1]:04x} for dd_ptr site"
        sites = per["H"]["sites"] + per["U"]["sites"]
        man["ords"][str(ordn)] = dict(seg=ordn, seglen=per["H"]["seglen"],
                                      nsites=len(sites), sites=sites)
        print(f"ord {ordn}: {per['H']['nsites']} sites (shared OK), "
              f"kinds={ {k: sum(1 for x in per['H']['sites'] if x['kind'] == k) for k in {x['kind'] for x in per['H']['sites']}} }")
    json.dump(man, open(a.out, "w"), indent=1)
    print("manifest ->", a.out)


_F1 = {"LOBYTE": 0, "OFFSET": 2, "POINTER": 3, "SELECTOR": 4, "PTR32": 5,
       "OFF32": 6}


def _f2of(r):
    return (int(r["alg"]) & 3) | (0x4 if r["add"] else 0)


if __name__ == "__main__":
    main()
