#!/usr/bin/env python3
"""w2d_cells.py — emit the wave-W2D DB-verbatim TASM cells
(O32*/O7*/O52* sets) + reconcile the per-ord censuses against
decomp/target/segments-manifest.json.

Ticket 002-wave-w2d (org run 20261024-0025).  Tiles MAIN16 ords
32 (gid 0x10f8, 7,124 B), 7 (gid 0x1030, 6,316 B) and 52
(gid 0x1198, 6,693 B) into seam-at-fn-boundary DB-verbatim cells in
the house style (w2a_cells.py/w2c_cells.py conventions: ASCII-only,
';' rows, 0-prefixed hex, 14-B DB rows, per-row parked-fixup
annotations, WORD SEGDEFs at even starts, BYTE SEGDEFs at odd
starts).  Every fixup is PARKED RAW (the L9/G2 standing classes).

ORD-32: internal-only census (270 records, zero imports, zero alg3)
— the plain ALL-PARKED case.

ORD-7: internal-only census (355 records, zero imports, zero alg3),
but the segment is the in=410 INBOUND HUB.  Per the landed-EMITTED
law (W2a §3, the O10_14DF/O5_0000 precedents) PUBLICs are minted for
the LIVE EMITTED demand only: the landed ord-24 T-cells (T025C575 /
T0575878 / T0878D13) carry five real `CALL FAR PTR @Op7_*` rows —
0x12dc, 0x1334, 0x138d, 0x13ae, 0x1406 (all five asserted fn starts
below).  The landing MINTS the real offset-pinned PUBLICs at those
exact offsets (exact EXT27A/EXT27AV scaffold spellings; /ml
case-sensitive); the five scaffold trios in EXT27A.ASM (302-316) and
EXT27AV.ASM (284-298) retire at wiring (duplicate-public fatal
otherwise).  The other 405 inbound records are parked-debt /
not-yet-landed sources — G2 ledger, zero demand today.

ORD-52: internal-only census (333 records, zero imports, zero alg3),
ALL-PARKED, zero mints (its landed sources would be 44/53/35/40/11/
51 — none landed).

PUBLIC surface: the ord-7 mints ONLY.  Alignment chain: every seam
sits on a fn boundary; even seams declare WORD, odd seams BYTE (the
boot-proven ord-24 pattern).  Ord 52 totals 6,693 (odd) so its LAST
cell is BYTE at the odd seam 0x195b — no end pad.  Ords 32/52 tails:
the 32 last cell is BYTE at odd seam 0x1a09; ord 7 ends even at
0x18ac on a WORD cell.  Chain simulation asserts zero alignment pads.

Output: decomp/skel27/O32_XXXX.ASM / O7_XXXX.ASM / O52_XXXX.ASM.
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
TICKET = "002-wave-w2d"
RUN = "20261024-0025"
LANE = "WaveW2d"

# landed MAIN16 ordinals at session-31 close (the 19 byte-equal + the
# ord-1 real spine + the wired ord-2 and ord-48 bands) — the
# live-record surface for the demand census
LANDED = {1, 2, 3, 5, 10, 16, 22, 24, 26, 27, 28, 31, 36, 39, 41, 43,
          46, 48, 54, 55, 56, 57}

# (start, end, fname, blurb) — seams at fn boundaries (fn starts or
# fn-end run starts); even seams -> WORD segdef, odd seams -> BYTE.
SEGMENTS = {
    32: {
        "segname": "SEG32C",
        "stubfile": "SEG27B.ASM",
        "mints": {},
        "mint_note": [],
        "cells": [
            (0x0000, 0x025C, "O32_0000.ASM",
             "head run [0x0000,0x0048) + fns [0x0048,0x00de)/"
             "[0x011a,0x019d)/[0x01d9,0x025c) + runs"),
            (0x025C, 0x044D, "O32_025C.ASM",
             "the 4-fn chain [0x025c..0x0427) (025c/02f0/03cc/03fd)"
             " + run [0x0427,0x044d)"),
            (0x044D, 0x064A, "O32_044D.ASM",
             "the 509-B fn [0x044d,0x064a)"),
            (0x064A, 0x07D1, "O32_064A.ASM",
             "the 4-fn chain [0x064a..0x07d1) (064a/06e2/078e/07bc)"),
            (0x07D1, 0x0978, "O32_07D1.ASM",
             "fns [0x07d1,0x08b6)/[0x08b6,0x0978)"),
            (0x0978, 0x0B56, "O32_0978.ASM",
             "fn [0x0978,0x0a29) + run [0x0a29,0x0a4d) + fns "
             "[0x0a4d,0x0b16)/[0x0b16,0x0b56)"),
            (0x0B56, 0x0D39, "O32_0B56.ASM",
             "fn [0x0b56,0x0b9f) + run [0x0b9f,0x0be7) + fn "
             "[0x0be7,0x0d39) - BYTE at the odd seam"),
            (0x0D39, 0x1249, "O32_0D39.ASM",
             "run [0x0d39,0x0d7b) + the 1230-B fn [0x0d7b,0x1249)"
             " - BYTE at the odd seam"),
            (0x1249, 0x1497, "O32_1249.ASM",
             "run [0x1249,0x126d) + the 554-B fn [0x126d,0x1497)"),
            (0x1497, 0x1736, "O32_1497.ASM",
             "run [0x1497,0x14bb) + fn [0x14bb,0x151a) + the 540-B "
             "run [0x151a,0x1736)"),
            (0x1736, 0x18C0, "O32_1736.ASM",
             "the 4-fn chain [0x1736..0x18c0) (1736/17ce/183e/1897)"),
            (0x18C0, 0x1A09, "O32_18C0.ASM",
             "run [0x18c0,0x19ac) + fn [0x19ac,0x19c1) + run "
             "[0x19c1,0x1a09)"),
            (0x1A09, 0x1BD4, "O32_1A09.ASM",
             "the 3-fn tail chain [0x1a09..0x1bd4) (1a09/1aab/1aed)"
             " - BYTE at the odd seam, segment total 7124 even"),
        ],
    },
    7: {
        "segname": "SEG07C",
        "stubfile": "SEG27A.ASM",
        "mints": {
            "@Op7_12dc$qnv": 0x12DC,
            "@Op7_1334$qnv": 0x1334,
            "@Op7_138d$qnv": 0x138D,
            "@Op7_13ae$qnv": 0x13AE,
            "@Op7_1406$qnv": 0x1406,
        },
        "mint_note": [
            "; MINTS (the landed-EMITTED law; the O10_14DF/O5_0000 "
            "precedents): the landed",
            "; ord-24 T-cells carry five real CALL FAR PTR rows into "
            "this segment --",
            "; T025C575 @0x0290 -> (7,0x12dc), T025C575 @0x052c -> "
            "(7,0x1334),",
            "; T0575878 @0x0800 -> (7,0x138d), T0878D13 @0x0c94 -> "
            "(7,0x13ae),",
            "; T0878D13 @0x0cf2 -> (7,0x1406) -- which bind today to "
            "the inert EXT27A/EXT27AV",
            "; scaffold PUBLICs.  The landing MINTS the real "
            "offset-pinned PUBLICs at those",
            "; exact offsets (exact scaffold spellings); the five "
            "scaffold trios retire at",
            "; wiring (EXT27A.ASM 302-316, EXT27AV.ASM 284-298) -- "
            "duplicate-public fatal",
            "; otherwise.  The other 405 inbound records are "
            "parked-debt / not-yet-landed",
            "; sources (G2 ledger, zero demand today).",
        ],
        "cells": [
            (0x0000, 0x025C, "O7_0000.ASM",
             "head run [0x0000,0x0048) + fns [0x0048,0x00de)/"
             "[0x011a,0x019d)/[0x01d9,0x025c) + runs"),
            (0x025C, 0x03AE, "O7_025C.ASM",
             "the 4-fn chain [0x025c..0x03ae) (025c/0303/035c/0399)"),
            (0x03AE, 0x0584, "O7_03AE.ASM",
             "the 7-fn chain [0x03ae..0x0584) (03ae/044c/0461/04a9/"
             "04db/0520/0552)"),
            (0x0584, 0x070C, "O7_0584.ASM",
             "the 6-fn chain [0x0584..0x070c) (0584/05b7/05e6/0635/"
             "06ab/06dd)"),
            (0x070C, 0x0876, "O7_070C.ASM",
             "run [0x070c,0x0728) + the 5-fn chain [0x0728..0x085a) "
             "(0728/07a1/07d0/07ff/082b) + run [0x085a,0x0876)"),
            (0x0876, 0x0A23, "O7_0876.ASM",
             "the 9-fn chain [0x0876..0x0a23) (0876/08cf/08f2/0913/"
             "0977/099a/09bb/09dc/09ff)"),
            (0x0A23, 0x0BE9, "O7_0A23.ASM",
             "run [0x0a23,0x0a94) + fn [0x0a94,0x0b2a) + run "
             "[0x0b2a,0x0b66) + fn [0x0b66,0x0be9)"),
            (0x0BE9, 0x0DA3, "O7_0BE9.ASM",
             "run [0x0be9,0x0c25) + fns [0x0c25,0x0ca8)/[0x0ca8,"
             "0x0d36)/[0x0d36,0x0da3)"),
            (0x0DA3, 0x0F37, "O7_0DA3.ASM",
             "the 4-fn chain [0x0da3..0x0f37) (0da3/0dcf/0e5e/0ea1)"),
            (0x0F37, 0x115E, "O7_0F37.ASM",
             "fns [0x0f37,0x0fb1)/[0x0fe5,0x101e)/[0x10c8,0x115e) + "
             "runs [0x0fb1,0x0fe5)/[0x101e,0x10c8)"),
            (0x115E, 0x12DC, "O7_115E.ASM",
             "run [0x115e,0x119a) + fn [0x119a,0x121d) + run "
             "[0x121d,0x1259) + fn [0x1259,0x12dc)"),
            (0x12DC, 0x1406, "O7_12DC.ASM",
             "THE MINT CELL - fns [0x12dc,0x1334) @Op7_12dc/"
             "[0x1334,0x138d) @Op7_1334/[0x138d,0x13a2) @Op7_138d + "
             "run [0x13a2,0x13ae) + fn [0x13ae,0x1406) @Op7_13ae"),
            (0x1406, 0x18AC, "O7_1406.ASM",
             "fn [0x1406,0x145f) @Op7_1406 + the 8-fn chain "
             "[0x14b4..0x1842) (14b4/1586/1645/16c8/1779/17e6/1818/"
             "182d) + tail run [0x1842,0x18ac)"),
        ],
    },
    52: {
        "segname": "SEG52C",
        "stubfile": "SEG27B.ASM",
        "mints": {},
        "mint_note": [],
        "cells": [
            (0x0000, 0x025C, "O52_0000.ASM",
             "head run [0x0000,0x0048) + fns [0x0048,0x00de)/"
             "[0x011a,0x019d)/[0x01d9,0x025c) + runs"),
            (0x025C, 0x0466, "O52_025C.ASM",
             "the 6-fn chain [0x025c..0x040e) (025c/0325/037e/039f/"
             "03bf/03db) + run [0x040e,0x0466)"),
            (0x0466, 0x05F7, "O52_0466.ASM",
             "fn [0x0466,0x04fc) + run [0x04fc,0x0538) + fn "
             "[0x0538,0x05bb) + run [0x05bb,0x05f7) - BYTE at the "
             "odd seam"),
            (0x05F7, 0x07DB, "O52_05F7.ASM",
             "the 5-fn chain [0x05f7..0x07db) (05f7/067a/0701/075a/"
             "0772) - BYTE at the odd seam"),
            (0x07DB, 0x0857, "O52_07DB.ASM",
             "fns [0x07db,0x0833)/[0x0833,0x0857)"),
            (0x0857, 0x0B5A, "O52_0857.ASM",
             "the 747-B run [0x0857,0x0a41) + fn [0x0a41,0x0b5a)"),
            (0x0B5A, 0x0D82, "O52_0B5A.ASM",
             "fns [0x0b5a,0x0bc6)/[0x0bc6,0x0c62) + run "
             "[0x0c62,0x0cec) + fn [0x0cec,0x0d82)"),
            (0x0D82, 0x105E, "O52_0D82.ASM",
             "run [0x0d82,0x0dbe) + fns [0x0dbe,0x0e41)/[0x0e7d,"
             "0x0f00) + run [0x0f00,0x0f1c) + fn [0x0f1c,0x105e)"),
            (0x105E, 0x126E, "O52_105E.ASM",
             "fns [0x105e,0x10cb)/[0x10cb,0x10e0)/[0x10e0,0x1147)/"
             "[0x1147,0x117f) + run [0x117f,0x11d8) + fn "
             "[0x11d8,0x126e)"),
            (0x126E, 0x14B6, "O52_126E.ASM",
             "run [0x126e,0x12aa) + fn [0x12aa,0x132d) + run "
             "[0x132d,0x1369) + fns [0x1369,0x13ec)/[0x13ec,0x145d)/"
             "[0x145d,0x14b6)"),
            (0x14B6, 0x1662, "O52_14B6.ASM",
             "the 5-fn chain [0x14b6..0x1662) (14b6/14e7/1550/15a9/"
             "15da)"),
            (0x1662, 0x195B, "O52_1662.ASM",
             "fns [0x1662,0x16bb)/[0x16bb,0x1701) + the 497-B run "
             "[0x1701,0x18f2) + fn [0x18f2,0x195b)"),
            (0x195B, 0x1A25, "O52_195B.ASM",
             "fns [0x195b,0x19b4)/[0x19b4,0x19e5) + tail run "
             "[0x19e5,0x1a25) - BYTE at the odd seam, segment total "
             "6693 odd"),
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
              total, gid, md5, publics, mint_note):
    span = hi - lo
    my = [r for r in recs if lo <= r["soff"] < hi]
    calls = sum(1 for r in my if r["stn"] == 3 and not r["alg"]
                and seg[r["soff"]] == 0x9A)
    imps = sum(1 for r in my if r["alg"])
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
      f"; far-call sites {calls}"
      + (f"; import sites {imps}" if imps else "") + ".")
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
    a("; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C "
      "groups (all between the")
    a("; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A "
      f"ONLY; {stubfile}'s")
    a(f"; {segname} stub byte retires (empty SEGDEF retained).")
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
    # the manifest's by_tgt counts INTERNAL records only (t1 = target
    # seg); import records classify under imports/mr, not by_tgt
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
        print(f"    inbound from LANDED ords: {len(landed_in)} records")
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
    for ordn in (32, 7, 52):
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
        fbounds = set()
        for a0, b0 in spans:
            fbounds.add(a0)
            fbounds.add(b0)
        fbounds.add(0)  # the head-run start is a legal seam
        # the landed-EMITTED law: mints MUST sit on fn starts
        for n, o in spec["mints"].items():
            assert o in fstarts, f"{n}: mint 0x{o:04x} not on a fn start"
        if spec["mints"]:
            print(f"    mints (all on fn starts): " +
                  ", ".join(f"{n}@0x{o:04x}" for n, o in sorted(
                      spec["mints"].items(), key=lambda kv: kv[1])))
        tsum = 0
        print(f"  cells ({segname}; seams at fn boundaries):")
        orec = {"gid": f"0x{gid:04x}", "len": total, "md5": md5,
                "cells": [], "mints": {}, "landed_inbound": []}
        for n, o in spec["mints"].items():
            orec["mints"][n] = f"0x{o:04x}"
        for lo, hi, fname, blurb in spec["cells"]:
            assert lo in fbounds, (f"{fname}: seam 0x{lo:04x} not on a "
                                   "fn boundary")
            publics = {n: o for n, o in spec["mints"].items()
                       if lo <= o < hi}
            path, span, nf = emit_cell(seg, recs, lo, hi, fname, blurb,
                                       segname, spec["stubfile"], ordn,
                                       total, gid, md5, publics,
                                       spec["mint_note"])
            tsum += span
            print(f"    {path}  {span:5d} B  parked fixups {nf}"
                  + (f"  publics {sorted(publics)}" if publics else ""))
            orec["cells"].append({"file": fname, "lo": f"0x{lo:04x}",
                                  "hi": f"0x{hi:04x}", "span": span,
                                  "parked": nf,
                                  "publics": sorted(publics)})
        if tsum != total:
            print(f"    TILING MISMATCH: cells sum {tsum} != {total}")
            rc = 1
        else:
            print(f"    tiling {tsum} = {total} EXACT, zero pads")
        # SEGDEF alignment chain simulation (stream order; the ord-24
        # proven form: WORD cells pad only BEFORE a WORD start)
        off = 0
        pads = 0
        for lo, hi, fname, _b in spec["cells"]:
            align = "WORD" if lo % 2 == 0 else "BYTE"
            pad = off % 2 if align == "WORD" else 0
            pads += pad
            assert off == lo, f"{fname}: chain offset 0x{off:04x} != seam"
            off += pad + (hi - lo)
        assert off == total, "chain end mismatch"
        last_align = "BYTE" if spec["cells"][-1][0] % 2 else "WORD"
        print(f"    SEGDEF chain: end 0x{off:04x} = {total} EXACT, "
              f"alignment pads {pads}, last cell {last_align}")
        if last_align != "BYTE" and total % 2:
            print("    LAW FAIL: odd total needs a BYTE last cell")
            rc = 1
        # gate command (host-side ASM truth)
        print(f"  gate: python3 decomp/skel27/obj_gate.py --target "
              f"{TARGET} --ordinal {ordn} " +
              " ".join(f"--asm {OUTDIR}/{f}={lo:#x}-{hi:#x}"
                       for lo, hi, f, _ in spec["cells"]))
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
    out = "decomp/target/w2d-manifest.json"
    with open(out, "w") as f:
        json.dump(ledger, f, indent=1)
    print("== wrote", out)
    return rc


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
