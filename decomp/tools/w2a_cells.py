#!/usr/bin/env python3
"""w2a_cells.py — emit the wave-W2A DB-verbatim TASM cells
(O10*/O41* sets) + reconcile the per-ord censuses against
decomp/target/segments-manifest.json.

Ticket 004-wave-w2a (org run 20261023-2235).  Tiles MAIN16 ords
10 (gid 0x1048, 5,666 B) and 41 (gid 0x1140, 5,595 B) into
seam-at-fn-start DB-verbatim cells in the house style (ow1b_cells.py
conventions: ASCII-only, ';' rows, 0-prefixed hex, 14-B DB rows,
per-row parked-fixup annotations, WORD SEGDEFs at even starts,
BYTE SEGDEFs at odd starts).  Every fixup is PARKED RAW (the L9/G2
standing classes); both segments carry ZERO alg3 WIN87EM sites and
ZERO import records (manifest: internal-only census) — the simplest
parking case, identical to the W1B wave.

ORD-10 EXCEPTION (the G2 re-bind law; the ord-54 O54_0EA8 precedent):
two of its functions are ALREADY consumed by a landed cell — ord-26
T349A64.ASM emits real far-call fixups at its 0x08c2/0x08f7 to
@Op10_1599$quc (10,0x1599) and @Op10_14df$qnvt1 (10,0x14df), which
bind today to the inert EXT27AM.ASM scaffold PUBLICs (lines ~357-363).
The landing therefore MINTS the real offset-pinned PUBLICs
@Op10_14df$qnvt1 @ 0x14df and @Op10_1599$quc @ 0x1599 in O10_14DF.ASM
(exact scaffold spelling; /ml case-sensitive) — the EXT27AM scaffold
rows retire at wiring (documented in the readout manifest, applied by
the wire lane in the same round: duplicate-public fatal otherwise).
Ord 41 has zero EMITTED landed-source consumers (its 5 landed inbound
records ride parked-debt in the O48 source cells) and mints nothing.

Output: decomp/skel27/O10_XXXX.ASM / O41_XXXX.ASM.
Gate:   obj_gate.py --asm per ord (run separately; commands printed).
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
TICKET = "004-wave-w2a"
RUN = "20261023-2235"
LANE = "WaveW2a"

# landed MAIN16 ordinals (0-diff verified; the live-record surface)
LANDED = {1, 24, 26, 27, 28, 31, 39, 48, 55, 56}

# (start, end, fname, blurb, publics{name: offset}) — seams at fn starts;
# odd starts keep the BYTE SEGDEF law.  publics = the offset-pinned
# PUBLIC mints (offset MUST be a fn start; asserted below).
SEGMENTS = {
    10: {
        "segname": "SEG10C",
        "stubfile": "SEG27A.ASM",
        "cells": [
            (0x0000, 0x011A, "O10_0000.ASM",
             "head run 72 B + fn [0x0048,0x00de) + run "
             "[0x00de,0x011a)", {}),
            (0x011A, 0x025C, "O10_011A.ASM",
             "fns [0x011a,0x019d)/[0x01d9,0x025c) + run "
             "[0x019d,0x01d9)", {}),
            (0x025C, 0x0486, "O10_025C.ASM",
             "fns [0x025c,0x02ec)/[0x02ec,0x0354)/[0x0378,0x0440)/"
             "[0x0440,0x0460) + runs [0x0354,0x0378)/[0x0460,0x0486)",
             {}),
            (0x0486, 0x078B, "O10_0486.ASM",
             "fn [0x0486,0x04bf) + the 456-B run [0x04bf,0x06a7) + fn "
             "[0x06a7,0x0743) + run [0x0743,0x078b)", {}),
            (0x078B, 0x0967, "O10_078B.ASM",
             "fns [0x078b,0x086b)/[0x086b,0x0895)/[0x0895,0x08ad)/"
             "[0x08ad,0x08dd)/[0x08dd,0x091d)/[0x091d,0x0967)", {}),
            (0x0967, 0x0B9C, "O10_0967.ASM",
             "fn [0x0967,0x0a57) + run [0x0a57,0x0adf) + fns "
             "[0x0adf,0x0af6)/[0x0af6,0x0b47) + run [0x0b47,0x0b9c)",
             {}),
            (0x0B9C, 0x0E4F, "O10_0B9C.ASM",
             "fns [0x0b9c,0x0c32)/[0x0c6e,0x0cf1)/[0x0d2d,0x0db0)/"
             "[0x0db0,0x0e37) + runs [0x0c32,0x0c6e)/[0x0cf1,0x0d2d)/"
             "[0x0e37,0x0e4f)", {}),
            (0x0E4F, 0x115F, "O10_0E4F.ASM",
             "the 7-fn chain [0x0e4f..0x115f) (784 B, zero runs)", {}),
            (0x115F, 0x1294, "O10_115F.ASM",
             "fns [0x115f,0x11a9)/[0x11a9,0x11e8)/[0x11e8,0x121c) + "
             "run [0x121c,0x1230) + fns [0x1230,0x125a)/[0x1262,0x128c)"
             " + run [0x128c,0x1294)", {}),
            (0x1294, 0x14DF, "O10_1294.ASM",
             "fns [0x1294,0x12cd)/[0x12cd,0x1336)/[0x1350,0x13f7)/"
             "[0x13f7,0x1458)/[0x1458,0x14df) + run [0x1336,0x1350)",
             {}),
            (0x14DF, 0x1622, "O10_14DF.ASM",
             "mint fns [0x14df,0x1583)/[0x1599,0x15e2) + run + fn; "
             "mints the ord-26 T349A64 inbound anchors (EMITTED) - "
             "EXT27AM scaffolds retire at wiring",
             {"@Op10_14df$qnvt1": 0x14DF, "@Op10_1599$quc": 0x1599}),
        ],
        "mint_note": [
            "; The landed ord-26 consumer (T349A64.ASM, EMITTED far-call",
            "; fixups at its 0x08c2/0x08f7) binds these through the",
            "; EXT27AM inert scaffolds today - the two EXT27AM scaffold",
            "; rows retire when this cell set wires (the G2 re-bind;",
            "; spelling exact, /ml case-sensitive).",
        ],
    },
    41: {
        "segname": "SEG41C",
        "stubfile": "SEG27B.ASM",
        "cells": [
            (0x0000, 0x0106, "O41_0000.ASM",
             "fn [0x0000,0x0015) + run [0x0015,0x0039) + fns "
             "[0x0039,0x0092)/[0x0092,0x00dd) + run [0x00dd,0x0106)",
             {}),
            (0x0106, 0x02E8, "O41_0106.ASM",
             "fns [0x0106,0x01b6)/[0x01b6,0x028e)/[0x028e,0x02b5)/"
             "[0x02b5,0x02e8) - replica band 1 core", {}),
            (0x02E8, 0x0522, "O41_02E8.ASM",
             "fns [0x02e8..0x0522) - replica band 1 tail (10 fns)", {}),
            (0x0522, 0x070E, "O41_0522.ASM",
             "fns [0x0522,0x0557)/[0x0558,0x056d) + run [0x056d,0x0591)"
             " + fns [0x0591,0x0635)/[0x0635,0x065e)/[0x065e,0x070e) - "
             "replica band 2 head", {}),
            (0x070E, 0x0921, "O41_070E.ASM",
             "fns [0x070e..0x0921) - replica band 2 core (9 fns)", {}),
            (0x0921, 0x0AB5, "O41_0921.ASM",
             "fns [0x0921..0x0a91) + run [0x0a91,0x0ab5) - replica "
             "band 2 tail", {}),
            (0x0AB5, 0x0D0A, "O41_0AB5.ASM",
             "fns [0x0ab5,0x0b0e)/[0x0b0e,0x0b59)/[0x0b59,0x0b82)/"
             "[0x0b82,0x0c32)/[0x0c32,0x0d0a) - replica band 3 head",
             {}),
            (0x0D0A, 0x0FFC, "O41_0D0A.ASM",
             "fns [0x0d0a..0x0ffc) - replica band 3 tail (15 fns)", {}),
            (0x0FFC, 0x124F, "O41_0FFC.ASM",
             "run [0x0ffc,0x1036) + fns [0x1036,0x104b)/[0x104b,0x10a4)/"
             "[0x10a4,0x10ef)/[0x10ef,0x1118)/[0x1118,0x1177)/"
             "[0x1177,0x124f) - replica band 4", {}),
            (0x124F, 0x140F, "O41_124F.ASM",
             "fns [0x124f..0x140f) - replica band 4 tail (8 fns)", {}),
            (0x140F, 0x15DB, "O41_140F.ASM",
             "fns [0x140f..0x15db) - the 21-B fn tail runs", {}),
        ],
        "mint_note": [],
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
              total, gid, md5, publics, mint_note):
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
    a("; zone fixups " + str(len(my)) + ": " +
      ", ".join(f"{k} x{v}" for k, v in sorted(klass.items())) +
      f"; far-call sites {calls}.")
    a("; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record "
      "ledger re-binds). The")
    a("; segment carries ZERO alg3 WIN87EM sites and ZERO import "
      "records (manifest:")
    a("; internal-only census reconciled vs segments-manifest.json).")
    if publics:
        a("; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): " +
          ", ".join(f"{n}@0x{o:04x}" for n, o in sorted(
              publics.items(), key=lambda kv: kv[1])) + ".")
        for ln in mint_note:
            a(ln)
    a("; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; "
      f"{segname} block in")
    a("; S27CUT-A/B.RSP directly after the wave-W1B block (after "
      "O54_0EA8.OBJ+, before")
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
    ledger = {"lane": LANE, "ticket": TICKET, "run": RUN,
              "taken_set": [], "ords": {}}
    for ordn in (10, 41):
        spec = SEGMENTS[ordn]
        segname = spec["segname"]
        ne = load_ne(TARGET, ordn)
        seg, recs = ne["seg"], ne["recs"]
        total = len(seg)
        gid = 0x1000 + 8 * (ordn - 1)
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
        orec = {"gid": f"0x{gid:04x}", "len": total, "md5": md5,
                "cells": [], "mints": {}, "landed_inbound": []}
        for lo, hi, fname, blurb, publics in spec["cells"]:
            for n, o in publics.items():
                assert lo <= o < hi, (f"{fname}: public 0x{o:04x} "
                                      "outside cell")
                assert o in fstarts, (f"{fname}: public 0x{o:04x} not on "
                                      "a fn start")
                orec["mints"][n] = f"0x{o:04x}"
            path, span, nf = emit_cell(seg, recs, lo, hi, fname, blurb,
                                       segname, spec["stubfile"], ordn,
                                       total, gid, md5, publics,
                                       spec["mint_note"])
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
        for lo, hi, fname, _blurb, _p in spec["cells"]:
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
                       for lo, hi, f, _, _ in spec["cells"]))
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
    out = "decomp/target/w2a-manifest.json"
    with open(out, "w") as f:
        json.dump(ledger, f, indent=1)
    print("== wrote", out)
    return rc


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
