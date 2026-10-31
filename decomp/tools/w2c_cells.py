#!/usr/bin/env python3
"""w2c_cells.py — emit the wave-W2C DB-verbatim TASM cells
(O9*/O45* sets) + reconcile the per-ord censuses against
decomp/target/segments-manifest.json.

Ticket 004-wave-w2c (org run 20261023-2328).  Tiles MAIN16 ords
9 (gid 0x1040, 6,003 B) and 45 (gid 0x1160, 6,788 B) into
seam-at-fn-boundary DB-verbatim cells in the house style (w2a_cells.py
conventions: ASCII-only, ';' rows, 0-prefixed hex, 14-B DB rows,
per-row parked-fixup annotations, WORD SEGDEFs at even starts,
BYTE SEGDEFs at odd starts).  Every fixup is PARKED RAW (the L9/G2
standing classes).

ORD-9: internal-only census (332 records, zero imports, zero alg3)
— the simplest parking case, identical to the W1B/W2A waves.

ORD-45: carries 25 IMPORT-BY-ORDINAL records (KERNEL 11 / USER 14,
modrefs already present build-wide) — parked raw like every other
class; the verbatim DB bytes ARE the target image bytes at the import
sites, so image parity holds by construction and the modref census
([KERNEL, USER, WIN87EM]) is untouched.  ZERO alg3 WIN87EM sites in
both segments (segments-manifest: alg3+st5 = 0 across all 46).

PUBLIC surface: EMPTY (the ord-41 form).  The landed-source inbound
census is 10 records into ord 9 (ords 26/27/28/46 — every site already
parked RAW/DEBT in its landed source cell: DG1F8BT.ASM 0x1fdf,
O46_088C.ASM 0x08e0, TCC6D82.ASM 0x0d1a, the O27* chain) and 2 records
into ord 45 (ord 27 @0x0c0d/0x0c44 -> (45,0x09a8)) — all parked-debt on
the source side, zero EXTRN demand anywhere in the wired tree (grepped
this session), so nothing mints and no EXT27AM scaffold retires.

Alignment chain: every seam sits on a fn boundary; even seams declare
WORD, odd seams BYTE (the boot-proven ord-24 pattern: T025C575 W ends
odd at 0x575, T0575878 B continues — byte-equal).  Each segment's LAST
cell is BYTE (odd seam) so the segment's odd total end is never padded:
ord 9 totals 6,003 (odd) and must wire at exactly 6,003; ord 45 totals
6,788 (even).  Chain simulation asserts zero alignment pads.

Output: decomp/skel27/O9_XXXX.ASM / O45_XXXX.ASM.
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
TICKET = "004-wave-w2c"
RUN = "20261023-2328"
LANE = "WaveW2c"

# landed MAIN16 ordinals at session-30 close (13 byte-equal + the ord-1
# real spine + the ord-48 compiled cutover) — the live-record surface
LANDED = {1, 16, 24, 26, 27, 28, 31, 36, 39, 46, 48, 54, 55, 56, 57}

# (start, end, fname, blurb) — seams at fn boundaries (fn starts or
# fn-end run starts); even seams -> WORD segdef, odd seams -> BYTE.
# No publics: the wave mints NOTHING (empty landed EMITTED demand).
SEGMENTS = {
    9: {
        "segname": "SEG09C",
        "stubfile": "SEG27A.ASM",
        "cells": [
            (0x0000, 0x0235, "O9_0000.ASM",
             "fns [0x0000,0x0015)/[0x0039,0x015d chain x3)/"
             "[0x015d,0x0235) + run [0x0015,0x0039)"),
            (0x0235, 0x03FC, "O9_0235.ASM",
             "the 7-fn chain [0x0235..0x03fc) (035..03a0 x6 + tail)"),
            (0x03FC, 0x05BA, "O9_03FC.ASM",
             "the 10-fn chain [0x03fc..0x0595) + run [0x0595,0x05ba)"),
            (0x05BA, 0x0798, "O9_05BA.ASM",
             "fn [0x05ba,0x05cf) + the 21-B stub-fn band (05f4..072b, "
             "7 fns with inter-run pads) + run [0x072b,0x0798)"),
            (0x0798, 0x0929, "O9_0798.ASM",
             "fn [0x0798,0x082e) + run [0x082e,0x086a) + fn "
             "[0x086a,0x08ed) + run [0x08ed,0x0929)"),
            (0x0929, 0x0B32, "O9_0929.ASM",
             "the 4-fn chain [0x0929..0x0ab8) (0929/09ac/0a26/0a50)"),
            (0x0B32, 0x0C86, "O9_0B32.ASM",
             "fns [0x0b32,0x0b92)/[0x0b92,0x0bb2) + run "
             "[0x0bb2,0x0c1a) + fn [0x0c1a,0x0c31) + run "
             "[0x0c31,0x0c86)"),
            (0x0C86, 0x0E17, "O9_0C86.ASM",
             "fn [0x0c86,0x0d1c) + run [0x0d1c,0x0d58) + fn "
             "[0x0d58,0x0ddb) + run [0x0ddb,0x0e17)"),
            (0x0E17, 0x0F8F, "O9_0E17.ASM",
             "the 3-fn chain [0x0e17..0x0f8f) (0e17/0e9a/0f22)"),
            (0x0F8F, 0x1218, "O9_0F8F.ASM",
             "fn [0x0f8f,0x10fc) + the 284-B run [0x10fc,0x1218)"),
            (0x1218, 0x160B, "O9_1218.ASM",
             "the 897-B fn [0x1218,0x1599) + run [0x1599,0x15b5) + fn "
             "[0x15b5,0x160b)"),
            (0x160B, 0x1773, "O9_160B.ASM",
             "the 360-B tail run [0x160b,0x1773) - BYTE, no end pad "
             "(segment total 6003 odd)"),
        ],
    },
    45: {
        "segname": "SEG45C",
        "stubfile": "SEG27B.ASM",
        "cells": [
            (0x0000, 0x025C, "O45_0000.ASM",
             "head run [0x0000,0x0048) + fns [0x0048,0x00de)/"
             "[0x011a,0x019d)/[0x01d9,0x025c) + runs"),
            (0x025C, 0x047C, "O45_025C.ASM",
             "the 5-fn chain [0x025c..0x047c) (025c/02ca/0324/0389/03d1)"),
            (0x047C, 0x05E8, "O45_047C.ASM",
             "fn [0x047c,0x04d9) + run [0x04d9,0x0536) + fns "
             "[0x0536,0x05a9)/[0x05a9,0x05e8)"),
            (0x05E8, 0x080F, "O45_05E8.ASM",
             "the 551-B run [0x05e8,0x080f)"),
            (0x080F, 0x0961, "O45_080F.ASM",
             "the 338-B fn [0x080f,0x0961)"),
            (0x0961, 0x09A8, "O45_0961.ASM",
             "fns [0x0961,0x0982)/[0x0982,0x09a8)"),
            (0x09A8, 0x0AAC, "O45_09A8.ASM",
             "the 5-fn chain [0x09a8..0x0a63) (09a8/09ce/09f7/0a1d/0a40)"
             " + run [0x0a63,0x0aac)"),
            (0x0AAC, 0x0D24, "O45_0AAC.ASM",
             "fns [0x0aac,0x0b42)/[0x0b7e,0x0c01)/[0x0c3d,0x0cc0) + "
             "runs [0x0b42,0x0b7e)/[0x0c01,0x0c3d)/[0x0cc0,0x0d24)"),
            (0x0D24, 0x112E, "O45_0D24.ASM",
             "the 1034-B fn [0x0d24,0x112e)"),
            (0x112E, 0x133D, "O45_112E.ASM",
             "the 527-B run [0x112e,0x133d)"),
            (0x133D, 0x190B, "O45_133D.ASM",
             "the 1486-B fn [0x133d,0x190b)"),
            (0x190B, 0x1A84, "O45_190B.ASM",
             "run [0x190b,0x1927) + the 5-fn chain "
             "[0x1927..0x1a84) - BYTE tail, segment total 6788 even"),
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
              total, gid, md5):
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
    a("; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 "
      "across all 46;")
    a("; census reconciled vs segments-manifest.json).")
    a("; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; "
      f"{segname} block in")
    a("; S27CUT-A.RSP as the wave-W2C group AFTER the W2A/W2B groups "
      "(all between the")
    a("; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); "
      f"{stubfile}'s {segname} stub")
    a("; byte retires (empty SEGDEF retained).")
    a(f"; {align} SEGDEF (start 0x{lo:04x} "
      f"{'even' if align == 'WORD' else 'ODD - the odd-start law'}).")
    a("; GATED by obj_gate.py --asm (TASM-truth). Ticket " + TICKET +
      ", org run " + RUN + ", lane " + LANE + ".")
    a("")
    a("        .286")
    a("")
    a(f"{segname}  SEGMENT {align} PUBLIC 'CODE'")
    a(f"        ASSUME  cs:{segname}")
    a("")
    off = lo
    while off < hi:
        nxt = min(off + 14, hi)
        row = seg[off:nxt]
        notes = [r for r in recs if off <= r["soff"] < nxt]
        body = ", ".join(f"0{b:02x}h" for b in row)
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
                  f"({ordn},0x{t2:04x})  [parked-debt on the source "
                  "side; zero EXTRN demand - no mint]")
    else:
        print("    inbound from LANDED ords: 0 records "
              "(zero PUBLIC demand)")
    return ok


def main(argv):
    man = json.load(open(MANIFEST))["segments"]
    rc = 0
    ledger = {"lane": LANE, "ticket": TICKET, "run": RUN,
              "taken_set": [], "ords": {}}
    for ordn in (9, 45):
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
        tsum = 0
        print(f"  cells ({segname}; seams at fn boundaries):")
        orec = {"gid": f"0x{gid:04x}", "len": total, "md5": md5,
                "cells": [], "mints": {}, "landed_inbound": []}
        for lo, hi, fname, blurb in spec["cells"]:
            assert lo in fbounds, (f"{fname}: seam 0x{lo:04x} not on a "
                                   "fn boundary")
            path, span, nf = emit_cell(seg, recs, lo, hi, fname, blurb,
                                       segname, spec["stubfile"], ordn,
                                       total, gid, md5)
            tsum += span
            print(f"    {path}  {span:5d} B  parked fixups {nf}")
            orec["cells"].append({"file": fname, "lo": f"0x{lo:04x}",
                                  "hi": f"0x{hi:04x}", "span": span,
                                  "parked": nf})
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
    out = "decomp/target/w2c-manifest.json"
    with open(out, "w") as f:
        json.dump(ledger, f, indent=1)
    print("== wrote", out)
    return rc


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
