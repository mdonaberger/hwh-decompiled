#!/usr/bin/env python3
"""w2b_cells.py — emit the wave-W2B DB-verbatim TASM cells
(O23*/O25* sets) + reconcile the per-ord censuses against
decomp/target/segments-manifest.json.

Ticket 003-wave-w2b (org run 20261023-2328).  Tiles MAIN16 ords
23 (gid 0x10b0, 6,552 B) and 25 (gid 0x10c0, 6,788 B) into
boundary-exact DB-verbatim cells in the house style (w2a_cells.py
conventions: ASCII-only, ';' rows, 0-prefixed hex, 14-B DB rows,
per-row parked-fixup annotations, WORD SEGDEFs at even starts,
BYTE SEGDEFs at odd starts).  Every fixup is PARKED RAW (the L9/G2
standing classes); zero alg3 WIN87EM sites in both segments (the
manifest census reconciles 0/0).  Ord 23 carries the wave's only
import records: 4 USER import-by-ordinal sites (USER.60
GETACTIVEWINDOW x2, USER.160 DRAWMENUBAR, USER.171 WINHELP — names
resolved from Borland's shipped IMPORT.LIB IMPDEF census) — they
ride parked-debt like every other record.

MINTS (the G2 re-bind law; the O10_14DF/T349A64 precedent): the
landed EMITTED-consumer demand only.
- ord 23: seg-2's live S2TAIL.ASM emits a far-call fixup at its
  0x1e39 to @Op23_16d5$qnv (23,0x16d5) — bound today to the inert
  EXT27AM.ASM scaffold (lines 628-630).  O23_15E7.ASM mints the real
  offset-pinned PUBLIC; the scaffold row retires at wiring.
- ord 25: landed ord-24 T0575878.ASM emits far-call fixups at its
  0x0666/0x07da to @Op25_0331$qnv (25,0x0331) and @Op25_0667$qnv
  (25,0x0667) — bound today to the inert EXT27A.ASM (344-349) /
  EXT27AV.ASM (326-331) scaffold pairs.  O25_025C.ASM mints
  @Op25_0331$qnv and O25_0667.ASM mints @Op25_0667$qnv; the scaffold
  rows retire at wiring.
All other landed-source inbound records (ord 24 x3 -> 23, ord 46 x1
-> 25, ord 48 x1 -> 25, ord 26/T0878D13 x3 -> 23, ord 46/O46_0AD9
x1 -> 25, ord 48/O48_10FF x1 -> 25) are PARKED-DEBT on their source
cells — listed for the G2 ledger, no mints.

Output: decomp/skel27/O23_XXXX.ASM / O25_XXXX.ASM.
Gate:   obj_gate.py --asm per ord (commands printed).
"""
import hashlib
import json
import sys
from collections import Counter

sys.path.insert(0, "/".join(__file__.split("/")[:-1]))
from fixdiff import load_ne
import census6

TARGET = "iso_extract/MAIN16.DLL"
MANIFEST = "decomp/target/segments-manifest.json"
OUTDIR = "decomp/skel27"
TICKET = "003-wave-w2b"
RUN = "20261023-2328"
LANE = "WaveW2b"

# landed MAIN16 ordinals (0-diff/live verified; the live-record surface;
# session-30 close: 13 byte-equal = {16,24,26,27,28,31,36,39,46,54,55,
# 56,57} + ord 1 structural + ord 2 seg2-live + ord 48 cutover-live)
LANDED = {1, 2, 16, 24, 26, 27, 28, 31, 36, 39, 46, 48, 54, 55, 56, 57}

# (start, end, fname) — seams at fn/run boundaries (code-boundary law);
# odd starts keep the BYTE SEGDEF law.  publics = the offset-pinned
# PUBLIC mints (offset MUST be a fn start; asserted below).
SEGMENTS = {
    23: {
        "segname": "SEG23C",
        "stubfile": "SEG27A.ASM",
        "cells": [
            (0x0000, 0x025C, "O23_0000.ASM"),
            (0x025C, 0x0442, "O23_025C.ASM"),
            (0x0442, 0x0711, "O23_0442.ASM"),
            (0x0711, 0x0903, "O23_0711.ASM"),
            (0x0903, 0x0B6C, "O23_0903.ASM"),
            (0x0B6C, 0x0EB0, "O23_0B6C.ASM"),
            (0x0EB0, 0x129C, "O23_0EB0.ASM"),
            (0x129C, 0x15E7, "O23_129C.ASM"),
            (0x15E7, 0x1825, "O23_15E7.ASM"),
            (0x1825, 0x1998, "O23_1825.ASM"),
        ],
        "publics": {
            "O23_15E7.ASM": {"@Op23_16d5$qnv": 0x16D5},
        },
        "mint_note": [
            "; The live seg-2 consumer (S2TAIL.ASM, EMITTED far-call fixup",
            "; at its 0x1e39) binds this through the EXT27AM inert scaffold",
            "; (lines 628-630) today - that scaffold row retires when this",
            "; cell set wires (the G2 re-bind; spelling exact, /ml",
            "; case-sensitive).",
        ],
    },
    25: {
        "segname": "SEG25C",
        "stubfile": "SEG27A.ASM",
        "cells": [
            (0x0000, 0x025C, "O25_0000.ASM"),
            (0x025C, 0x03CB, "O25_025C.ASM"),
            (0x03CB, 0x04B7, "O25_03CB.ASM"),
            (0x04B7, 0x0667, "O25_04B7.ASM"),
            (0x0667, 0x09F3, "O25_0667.ASM"),
            (0x09F3, 0x0BC8, "O25_09F3.ASM"),
            (0x0BC8, 0x0D11, "O25_0BC8.ASM"),
            (0x0D11, 0x0ED7, "O25_0D11.ASM"),
            (0x0ED7, 0x0FF3, "O25_0ED7.ASM"),
            (0x0FF3, 0x1365, "O25_0FF3.ASM"),
            (0x1365, 0x1582, "O25_1365.ASM"),
            (0x1582, 0x1730, "O25_1582.ASM"),
            (0x1730, 0x1A84, "O25_1730.ASM"),
        ],
        "publics": {
            "O25_025C.ASM": {"@Op25_0331$qnv": 0x0331},
            "O25_0667.ASM": {"@Op25_0667$qnv": 0x0667},
        },
        "mint_note": [
            "; The landed ord-24 consumer (T0575878.ASM, EMITTED far-call",
            "; fixups at its 0x0666/0x07da) binds these through the EXT27A/",
            "; EXT27AV inert scaffolds (EXT27A.ASM 344-349, EXT27AV.ASM",
            "; 326-331) today - those scaffold rows retire when this cell",
            "; set wires (the G2 re-bind; spelling exact, /ml",
            "; case-sensitive).",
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


def blurb_for(lo, hi, spans):
    """fn/run composition text from the census6 span list."""
    parts = []
    off = lo
    spans_in = [(a, b) for a, b in spans if lo <= a and b <= hi]
    for a, b in spans_in:
        if a > off:
            parts.append(("run", off, a))
        parts.append(("fn", a, b))
        off = b
    if off < hi:
        parts.append(("run", off, hi))
    fns = [(a, b) for k, a, b in parts if k == "fn"]
    runs = [(a, b) for k, a, b in parts if k == "run"]
    toks = []
    if fns:
        toks.append("fns " + "/".join(f"[0x{a:04x},0x{b:04x})"
                                       for a, b in fns))
    if runs:
        toks.append("run" + ("s " if len(runs) > 1 else " ") +
                    " + ".join(f"[0x{a:04x},0x{b:04x})" for a, b in runs))
    return " + ".join(toks) if toks else "empty"


def emit_cell(seg, recs, lo, hi, fname, blurb, segname, stubfile, ordn,
              total, gid, md5, publics, mint_note, imp_n, alg3_n):
    span = hi - lo
    my = [r for r in recs if lo <= r["soff"] < hi]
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
    a("; zone fixups " + str(len(my)) + ": " +
      ", ".join(f"{k} x{v}" for k, v in sorted(klass.items())) + ".")
    a("; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record "
      "ledger re-binds).")
    a(f"; The segment carries ZERO alg3 WIN87EM sites (manifest census "
      f"0) and {imp_n}")
    a("; import record(s), ALL PARKED (USER names resolved from "
      "IMPORT.LIB IMPDEF):")
    for r in recs:
        if r["alg"]:
            a(f";   0x{r['soff']:04x} USER.{r['t2']} (mr{r['t1']}) park")
    if publics:
        a("; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): " +
          ", ".join(f"{n}@0x{o:04x}" for n, o in sorted(
              publics.items(), key=lambda kv: kv[1])) + ".")
        for ln in mint_note:
            a(ln)
    a("; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; "
      f"{segname} block in")
    a("; S27CUT-A.RSP directly after the wave-W2A block (after "
      "O41_140F.OBJ+, before")
    a(f"; T50TRIO.OBJ); {stubfile}'s {segname} stub byte retires (empty "
      "SEGDEF retained).")
    a(f"; {align} SEGDEF (start 0x{lo:04x} "
      f"{'even' if align == 'WORD' else 'ODD - the odd-start law'}).")
    a("; GATED by obj_gate.py --asm (TASM-truth). Ticket " + TICKET +
      ", org run " + RUN + ", lane " + LANE + ".")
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
    bst = Counter(ST_NAMES.get(r["stn"], f"st{r['stn']}") for r in recs)
    bt = Counter(r["t1"] for r in recs if r["alg"] == 0)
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
                  f"({ordn},0x{t2:04x})")
    else:
        print("    inbound from LANDED ords: 0 records "
              "(zero PUBLIC demand)")
    return ok


def main(argv):
    man = json.load(open(MANIFEST))["segments"]
    rc = 0
    ledger = {"lane": LANE, "ticket": TICKET, "run": RUN,
              "taken_set": [], "ords": {}}
    for ordn in (23, 25):
        spec = SEGMENTS[ordn]
        segname = spec["segname"]
        ne = load_ne(TARGET, ordn)
        seg, recs = ne["seg"], ne["recs"]
        total = len(seg)
        gid = 0x1000 + 8 * (ordn - 1)
        md5 = hashlib.md5(seg).hexdigest()
        m = man[str(ordn)]
        imp_n = m["fix"]["imp_ord"] + m["fix"]["imp_nam"]
        alg3_n = m["fix"]["alg3_st5"]
        print(f"== ord {ordn} ({segname}, gid 0x{gid:04x}, {total} B, "
              f"md5 {md5}) census reconciliation vs manifest:")
        if not reconcile(ordn, seg, recs, m):
            rc = 1
        s, spans = census6.fn_index(ordn)
        fstarts = {a for a, _ in spans}
        tsum = 0
        print(f"  cells ({segname}; seams at fn/run boundaries):")
        orec = {"gid": f"0x{gid:04x}", "len": total, "md5": md5,
                "cells": [], "mints": {}, "landed_inbound": []}
        pub_by_cell = spec["publics"]
        for lo, hi, fname in spec["cells"]:
            publics = pub_by_cell.get(fname, {})
            for n, o in publics.items():
                assert lo <= o < hi, (f"{fname}: public 0x{o:04x} "
                                      "outside cell")
                assert o in fstarts, (f"{fname}: public 0x{o:04x} not on "
                                      "a fn start")
                orec["mints"][n] = f"0x{o:04x}"
            path, span, nf = emit_cell(seg, recs, lo, hi, fname,
                                       blurb_for(lo, hi, spans), segname,
                                       spec["stubfile"], ordn, total,
                                       gid, md5, publics,
                                       spec["mint_note"], imp_n, alg3_n)
            tsum += span
            print(f"    {path}  {span:5d} B  parked fixups {nf}  "
                  f"publics {len(publics)}")
            orec["cells"].append({"file": fname, "lo": f"0x{lo:04x}",
                                  "hi": f"0x{hi:04x}", "span": span,
                                  "parked": nf})
        if tsum != total:
            print(f"    TILING MISMATCH: cells sum {tsum} != {total}")
            rc = 1
        else:
            print(f"    tiling {tsum} = {total} EXACT, zero pads")
        # SEGDEF alignment chain simulation (stream order, the W1B form)
        off = 0
        pads = 0
        for lo, hi, fname in spec["cells"]:
            align = "WORD" if lo % 2 == 0 else "BYTE"
            pad = off % 2 if align == "WORD" else 0
            pads += pad
            assert off == lo, f"{fname}: chain offset 0x{off:04x} != seam"
            off += pad + (hi - lo)
        assert off == total, "chain end mismatch"
        print(f"    SEGDEF chain: end 0x{off:04x} = {total} EXACT, "
              f"alignment pads {pads}")
        # gate command (host-side ASM truth)
        print(f"  gate: python3 decomp/skel27/obj_gate.py --target "
              f"{TARGET} --ordinal {ordn} " +
              " ".join(f"--asm {OUTDIR}/{f}={lo:#x}-{hi:#x}"
                       for lo, hi, f in spec["cells"]))
        # landed-source demand map for the manifest
        for src in sorted(LANDED):
            if src == ordn:
                continue
            sne = load_ne(TARGET, src)
            for r in sne["recs"]:
                if r["t1"] == ordn and r["alg"] == 0:
                    orec["landed_inbound"].append(
                        {"src": src, "soff": f"0x{r['soff']:04x}",
                         "st": r["stn"], "t2": f"0x{r['t2']:04x}"})
        ledger["ords"][str(ordn)] = orec
        ledger["taken_set"].append(
            {"ord": ordn, "len": total, "cost_rank": m["cost_rank"],
             "recs": len(recs)})
        print()
    out = "decomp/target/w2b-manifest.json"
    with open(out, "w") as f:
        json.dump(ledger, f, indent=1)
    print("== wrote", out)
    return rc


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
