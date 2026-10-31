#!/usr/bin/env python3
"""ow1b_cells.py — emit the wave-W1B DB-verbatim TASM cells
(O16*/O46*/O54* sets) + reconcile the per-ord censuses against
decomp/target/segments-manifest.json.

Ticket 004-wave-w1b (org run 20261023-2124).  Tiles MAIN16 ords
16 (gid 0x1078, 3,503 B), 46 (gid 0x1168, 3,371 B) and 54 (gid 0x11a8,
3,953 B) into seam-at-fn-start DB-verbatim cells in the house style
(o48_cells.py conventions: ASCII-only, ';' rows, 0-prefixed hex, 14-B
DB rows, per-row parked-fixup annotations, WORD SEGDEFs at even starts,
BYTE SEGDEFs at odd starts).  Every fixup is PARKED RAW (the L9/G2
standing classes); all three segments carry ZERO alg3 WIN87EM sites and
ZERO import records (manifest: internal-only) — the simplest H-class
parking case.

ORD-54 EXCEPTION (the G2 re-bind law): two of its functions are ALREADY
consumed by landed cells (ord-28 TB9BCC6 -> @Op54_0eeb$qnv; ord-26
TU1724 -> @Op54_0f2e$qnv) through inert EXT27A/AV/AM scaffold PUBLICs.
The landing therefore MINTS the real offset-pinned PUBLICs
@Op54_0eeb$qnv @ 0x0eeb and @Op54_0f2e$qnv @ 0x0f2e in O54_0EA8.ASM
(exact scaffold spelling; /ml case-sensitive) — the scaffold rows
retire at wiring (documented in the readout manifest, applied by the
wire lane).  Ords 16/46 have zero landed-source inbound (reconciled
below) and mint nothing.

Output: decomp/skel27/O16_XXXX.ASM / O46_XXXX.ASM / O54_XXXX.ASM.
Gate:   obj_gate.py --asm per ord (run separately; commands printed).
"""
import json
import sys
from collections import Counter

sys.path.insert(0, "/".join(__file__.split("/")[:-1]))
from fixdiff import load_ne
import census6

TARGET = "iso_extract/MAIN16.DLL"
MANIFEST = "decomp/target/segments-manifest.json"
OUTDIR = "decomp/skel27"
TICKET = "004-wave-w1b"
RUN = "20261023-2124"
LANE = "WaveW1b"

# landed MAIN16 ordinals (0-diff verified; the live-record surface)
LANDED = {1, 24, 26, 27, 28, 31, 39, 48, 55, 56}

# (start, end, fname, blurb, publics{name: None}) — seams at fn starts;
# odd starts keep the BYTE SEGDEF law.  publics maps the offset-pinned
# PUBLIC labels (values filled from the fixup walk at emit time).
SEGMENTS = {
    16: {
        "segname": "SEG16C",
        "stubfile": "SEG27A.ASM",
        "cells": [
            (0x0000, 0x012B, "O16_0000.ASM",
             "fns 0-1 + runs [0x00cd,0x012b) (94 B)", {}),
            (0x012B, 0x0339, "O16_012B.ASM",
             "fn2 + runs [0x0160,0x01a8)/[0x023e,0x027a)/[0x02fd,0x0339) "
             "+ fns 3-4", {}),
            (0x0339, 0x0552, "O16_0339.ASM",
             "fns 5-6 (fn6 = the 438-B [0x03bc,0x0552) member)", {}),
            (0x0552, 0x0698, "O16_0552.ASM",
             "fns 7-11 (0x5fd/0x63d odd starts inside)", {}),
            (0x0698, 0x081B, "O16_0698.ASM",
             "fns 12-13", {}),
            (0x081B, 0x0ACC, "O16_081B.ASM",
             "fns 14-19 + the 390-B run [0x0926,0x0acc)", {}),
            (0x0ACC, 0x0DAF, "O16_0ACC.ASM",
             "fns 20-24 + the 12-B tail run", {}),
        ],
    },
    46: {
        "segname": "SEG46C",
        "stubfile": "SEG27B.ASM",
        "cells": [
            (0x0000, 0x019D, "O46_0000.ASM",
             "head run 72 B + the shared trio-start pair "
             "[0x0048,0x00de)/[0x011a,0x019d) + run [0x00de,0x011a)", {}),
            (0x019D, 0x03B0, "O46_019D.ASM",
             "run [0x019d,0x01d9) + fns 2-4 (fn2 = the shared "
             "[0x01d9,0x025c) twin start)", {}),
            (0x03B0, 0x05D4, "O46_03B0.ASM",
             "runs [0x03b0,0x03d4)/[0x0480,0x04dc) + fns 5-6", {}),
            (0x05D4, 0x088C, "O46_05D4.ASM",
             "run [0x05d4,0x062f) + fns 7-10 (fn10 = the 309-B "
             "[0x0757,0x088c))", {}),
            (0x088C, 0x0AD9, "O46_088C.ASM",
             "run [0x088c,0x0948) 188 B + fns 11-12 + runs "
             "[0x09de,0x0a1a)/[0x0a9d,0x0ad9)", {}),
            (0x0AD9, 0x0D2B, "O46_0AD9.ASM",
             "fns 13-20 (the 8-fn tail incl. the 21-B [0x0c83,0x0c98) "
             "CHK-class) + 24-B tail run", {}),
        ],
    },
    54: {
        "segname": "SEG54C",
        "stubfile": "SEG27B.ASM",
        "cells": [
            (0x0000, 0x019D, "O54_0000.ASM",
             "head run 72 B + the shared trio-start pair "
             "[0x0048,0x00de)/[0x011a,0x019d) + run [0x00de,0x011a)", {}),
            (0x019D, 0x04E6, "O54_019D.ASM",
             "run [0x019d,0x01d9) + fns 2-3 (fn3 = the 642-B "
             "[0x025c,0x04e6) member)", {}),
            (0x04E6, 0x074D, "O54_04E6.ASM",
             "run [0x04e6,0x05c3) 221 B + fns 4-5", {}),
            (0x074D, 0x0A20, "O54_074D.ASM",
             "fns 6-13 + the 28-B run [0x0998,0x09b4)", {}),
            (0x0A20, 0x0CCF, "O54_0A20.ASM",
             "fns 14-24 (the 11-fn mid-band)", {}),
            (0x0CCF, 0x0EA8, "O54_0CCF.ASM",
             "run [0x0ccf,0x0d00) 49 B + fns 25-28", {}),
            (0x0EA8, 0x0F71, "O54_0EA8.ASM",
             "fns 30-32; carries the two INBOUND ANCHOR fns @0x0eeb/"
             "0x0f2e (11 parked records from LANDED ords 26/27/28/48) "
             "- mints @Op54_0eeb$qnv/@Op54_0f2e$qnv; EXT27A/AV/AM "
             "scaffold rows retire at wiring",
             {"@Op54_0eeb$qnv": 0x0EEB, "@Op54_0f2e$qnv": 0x0F2E}),
        ],
    },
}

ST_NAMES = {2: "OFFSET", 3: "POINTER", 5: "PTR32"}


def tag_for(r):
    if r["stn"] == 5 and r["alg"] == 3 and r["add"]:
        return f"alg3 t1={r['t1']} WIN87EM-park"
    if r["alg"]:
        return f"st{r['stn']}@ import mr{r['t1']} ord{r['t2']} park"
    return f"st{r['stn']}@ ({r['t1']},0x{r['t2']:04x}) park"


def emit_cell(seg, recs, lo, hi, fname, blurb, segname, stubfile, ordn,
              total, gid, md5, publics):
    span = hi - lo
    my = [r for r in recs if lo <= r["soff"] < hi]
    calls = sum(1 for r in my if r["stn"] == 3 and not r["alg"]
                and seg[r["soff"]] == 0x9A)
    klass = {}
    for r in my:
        k = f"st{r['stn']}{'+add' if r['add'] else ''}"
        klass[k] = klass.get(k, 0) + 1
    L = []
    a = L.append
    align = "WORD" if lo % 2 == 0 else "BYTE"
    a(f"; {fname} - MAIN16.DLL ord-{ordn} cell [0x{lo:04x},0x{hi:04x}) "
      f"({span} B of {total}; seg {ordn} gid 0x{gid:04x}, {blurb}).")
    a(f"; Segment md5 {md5}. SINGLE-BINARY (MAIN16.DLL only).")
    a(f"; zone fixups {len(my)}: " +
      ", ".join(f"{k} x{v}" for k, v in sorted(klass.items())) +
      f"; far-call sites {calls}.")
    a("; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record "
      "ledger re-binds). The")
    a(f"; segment carries ZERO alg3 WIN87EM sites and ZERO import "
      f"records (manifest:")
    a(f"; internal-only census reconciled vs segments-manifest.json).")
    if publics:
        a("; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): " +
          ", ".join(f"{n}@0x{o:04x}" for n, o in sorted(
              publics.items(), key=lambda kv: kv[1])) + ".")
        a("; The landed ord-26/28 consumers (TU1724/TB9BCC6) bind these "
          "through the")
        a("; EXT27A/AV/AM inert scaffolds today - the scaffold rows "
          "retire when this")
        a("; cell set wires (the G2 re-bind; spelling exact, /ml "
          "case-sensitive).")
    a(f"; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; "
      f"{segname} block in")
    a("; S27CUT-A/B.RSP directly after the ord-48 block (after "
      "O48_1C38.OBJ+, before")
    a(f"; T50TRIO.OBJ); {stubfile}'s {segname} stub byte retires (empty "
      f"SEGDEF retained).")
    a(f"; {align} SEGDEF (start 0x{lo:04x} "
      f"{'even' if align == 'WORD' else 'ODD - the odd-start law'}).")
    a(f"; GATED by obj_gate.py --asm (TASM-truth). Ticket {TICKET}, org "
      f"run {RUN}, lane {LANE}.")
    a("")
    a("        .286")
    a("")
    a(f"{segname}  SEGMENT {align} PUBLIC 'CODE'")
    a(f"        ASSUME  cs:{segname}")
    if publics:
        a("")
        for n in sorted(publics, key=lambda x: publics[x]):
            a(f"        PUBLIC  {n}")
    a("")
    # row breaks: 14-B rows, split at every pinned-public offset so the
    # label lands exactly on its target offset
    breaks = sorted(o for o in publics.values() if lo < o < hi)
    off = lo
    while off < hi:
        nxt = min(off + 14, hi)
        for b in breaks:
            if off < b < nxt:
                nxt = b
                break
        row = seg[off:nxt]
        notes = [r for r in recs if off <= r["soff"] < nxt]
        body = ", ".join(f"0{b:02x}h" for b in row)
        if off in publics.values():
            for n, o in publics.items():
                if o == off:
                    a(f"{n}:")
        if notes:
            ts = "; ".join(f"{tag_for(r)} @0x{r['soff']:04x}"
                           for r in notes)
            a(f"        DB {body}".ljust(58) + f" ; 0x{off:04x} | {ts}")
        else:
            a(f"        DB {body}".ljust(58) + f" ; 0x{off:04x}")
        off = nxt
    a("")
    a(f"{segname}  ENDS")
    a("        END")
    path = f"{OUTDIR}/{fname}"
    with open(path, "w") as f:
        f.write("\n".join(L) + "\n")
    return path, span, len(my)


def reconcile(ordn, seg, recs, m):
    ok = True
    names = ST_NAMES
    bst = Counter(names.get(r["stn"], f"st{r['stn']}") for r in recs)
    bt = Counter(r["t1"] for r in recs)
    alg3 = sum(1 for r in recs if r["stn"] == 5 and r["alg"] == 3)
    internal = sum(1 for r in recs if r["alg"] == 0)
    imps = len(recs) - internal
    fx = m["fix"]
    checks = [
        ("nrecs", len(recs), fx["nrecs"]),
        ("by_st", {k: v for k, v in bst.items() if v},
         {k: v for k, v in fx["by_st"].items() if v}),
        ("by_tgt", dict(bt), {int(k): v for k, v in fx["by_tgt"].items()}),
        ("internal", internal, fx["internal"]),
        ("imports", imps, fx["imp_ord"] + fx["imp_nam"]),
        ("alg3_st5", alg3, fx["alg3_st5"]),
        ("len", len(seg), m["len"]),
    ]
    for what, got, want in checks:
        flag = "OK " if got == want else "MISMATCH"
        if got != want:
            ok = False
        print(f"    {flag} {what}: census {got} vs manifest {want}")
    # inbound surface: LANDED-source records (the live-demand census)
    landed_in = []
    for src in sorted(LANDED):
        if src == ordn:
            continue
        sne = load_ne(TARGET, src)
        for r in sne["recs"]:
            if r["t1"] == ordn and r["alg"] == 0:
                landed_in.append((src, r["soff"], r["stn"], r["t2"]))
    if landed_in:
        print(f"    inbound from LANDED ords: {len( landed_in)} records")
        for src, soff, stn, t2 in landed_in:
            print(f"      ord{src}@0x{soff:04x} st{stn} -> "
                  f"({ordn},0x{t2:04x})  [parked-debt on the source "
                  "side; re-binds via the minted PUBLIC]")
    else:
        print("    inbound from LANDED ords: 0 records "
              "(zero PUBLIC demand)")
    return ok


def main(argv):
    man = json.load(open(MANIFEST))["segments"]
    rc = 0
    for ordn in (16, 46, 54):
        spec = SEGMENTS[ordn]
        segname = spec["segname"]
        ne = load_ne(TARGET, ordn)
        seg, recs = ne["seg"], ne["recs"]
        total = len(seg)
        gid = 0x1000 + 8 * (ordn - 1)
        import hashlib
        md5 = hashlib.md5(seg).hexdigest()
        m = man[str(ordn)]
        print(f"== ord {ordn} ({segname}, gid 0x{gid:04x}, {total} B, "
              f"md5 {md5}) census reconciliation vs manifest:")
        if not reconcile(ordn, seg, recs, m):
            rc = 1
        s, spans = census6.fn_index(ordn)
        fstarts = {a for a, _ in spans}
        tsum = 0
        print(f"  cells ({segname}; seams at fn starts):")
        for lo, hi, fname, blurb, publics in spec["cells"]:
            for o in publics.values():
                assert lo < o < hi, f"{fname}: public 0x{o:04x} outside"
                assert o in fstarts, (f"{fname}: public 0x{o:04x} not on "
                                      "a fn start")
            path, span, nf = emit_cell(seg, recs, lo, hi, fname, blurb,
                                       segname, spec["stubfile"], ordn,
                                       total, gid, md5, publics)
            tsum += span
            print(f"    {path}  {span:5d} B  parked fixups {nf}  "
                  f"publics {len(publics)}")
        if tsum != total:
            print(f"    TILING MISMATCH: cells sum {tsum} != {total}")
            rc = 1
        else:
            print(f"    tiling {tsum} = {total} EXACT, zero pads")
        print(f"  gate: python3 decomp/skel27/obj_gate.py --target "
              f"{TARGET} --ordinal {ordn} " +
              " ".join(f"--asm {OUTDIR}/{f}={lo:#x}-{hi:#x}"
                       for lo, hi, f, _, _ in spec["cells"]))
        print()
    return rc


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
