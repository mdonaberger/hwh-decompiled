#!/usr/bin/env python3
"""w3b_cells.py — emit the wave-W3B DB-verbatim TASM cells
(O33*/O20*/O21* sets) + reconcile the per-ord censuses against
decomp/target/segments-manifest.json.

Ticket 003-wave-w3b (org run 20261024-0109).  Tiles MAIN16 ords
33 (gid 0x1100, 7,496 B), 20 (gid 0x1098, 7,893 B) and 21
(gid 0x10a0, 7,044 B) — cost ranks 24/25/26, Σ 22,433 B — into
seam-at-fn-boundary DB-verbatim cells in the house style (w2e_cells.py
conventions: ASCII-only, ';' rows, 0-prefixed hex, 14-B DB rows,
per-row parked-fixup annotations, WORD SEGDEFs at even starts, BYTE
SEGDEFs at odd starts).  Every fixup is PARKED RAW (the L9/G2 standing
classes).

ALL THREE SEGMENTS ARE INTERNAL-ONLY (zero imports, zero alg3:
census 356/337/422 records, imp_ord=imp_nam=0, alg3_st5=0).  Unlike
W2D/W2E, all three carry LANDED-SOURCE INBOUND demand (ord 33 <- 9/25/
45 x9; ord 20 <- 23/25/45/48 x28; ord 21 <- 9/16/22/25/26/27/28/46
x32) — but the landed-EMITTED law mints on EMITTED demand only, and
the wired tree demands NOTHING: every landed source parks its far-call
sites raw (the W1A providerless form, e.g. O9_0929.ASM 0x09df
`9a ff ff 00 00` -> (21,0x1884)).  Verified this session:
`grep -rn "Op33_|Op20_|Op21_" decomp/skel27/*.ASM *.C *.CPP` -> the only
hit is TB9BCC6.ASM (an ord-28 T-cell, header-marked PARKED UNWIRED,
not in the S27CUT link) and the inert scaffold pair @Op21_1884$qnv
(EXT27A.ASM 396-397, EXT27AV.ASM 368-369 — both providers, zero wired
demand); repo-wide decomp/app hits (LN1996/LO1ACE/LG0A16/LE0280.CPP) are
CMPWIN4/CMPWIN5 viability-rig TUs (the LW2200.CPP precedent), never in
the S27CUT MAIN16 link.  ZERO MINTS, ZERO scaffold retirements; the
scaffold pair rides until the TB9 cell wires (retire atomically with
that landing).

PUBLIC surface: EMPTY (the ord-41/W2C/W2E form).  Alignment chain:
every seam sits on a fn boundary (census6.fn_index; even seams declare
WORD, odd seams BYTE — the boot-proven ord-24 pattern).  Ord 20 totals
7,893 (odd) so its LAST cell is BYTE at the odd seam 0x1c13 — no end
pad.  Ords 33/21 total even (7,496/7,044) and close with the same
BYTE-tail convention (the W2C ord-45 form; seams 0x1b5d / 0x1a03).
Chain simulation asserts zero alignment pads.  Ord-20 note for future
minters: seven of its landed-inbound targets (0x1c6b 0x1c80 0x1c96
0x1ca8 0x1cba 0x1cd0 0x1e91) sit in the tail run [0x1c13,0x1ed5),
NOT on census6 fn starts — a future mint there labels DB rows (the
run-label form).

Cell blurbs are GENERATED from the census6 fn spans (deterministic —
cannot drift from the real layout; the w2d/w2e hand-written blurbs
said the same things).

Output: decomp/skel27/O33_XXXX.ASM / O20_XXXX.ASM / O21_XXXX.ASM.
Gate:   decomp/skel27/obj_gate.py --asm per ord (commands printed).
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
TICKET = "003-wave-w3b"
RUN = "20261024-0109"
LANE = "WaveW3b"

# landed MAIN16 ordinals at session-32 close, 00:54 boot (24 byte-equal
# + the ord-1 real spine + the ord-48 compiled cutover) — the
# live-record surface (grew 21 -> 26 since W2E: ords 2/9/23/25/45
# landed at the session-32 boot)
LANDED = {1, 2, 3, 5, 9, 10, 16, 22, 23, 24, 25, 26, 27, 28, 31, 36,
          39, 41, 43, 45, 46, 48, 54, 55, 56, 57}

# (start, end, fname) — seams at fn boundaries (fn starts or fn-end
# run starts); even seams -> WORD segdef, odd seams -> BYTE.
# No publics: the wave mints NOTHING (zero EMITTED demand — see
# module docstring).
SEGMENTS = {
    33: {
        "segname": "SEG33C",
        "stubfile": "SEG27B.ASM",
        "cells": [
            (0x0000, 0x028E, "O33_0000.ASM"),
            (0x028E, 0x049D, "O33_028E.ASM"),
            (0x049D, 0x06DA, "O33_049D.ASM"),
            (0x06DA, 0x086B, "O33_06DA.ASM"),
            (0x086B, 0x0AC5, "O33_086B.ASM"),
            (0x0AC5, 0x0C48, "O33_0AC5.ASM"),
            (0x0C48, 0x0E39, "O33_0C48.ASM"),
            (0x0E39, 0x1094, "O33_0E39.ASM"),
            (0x1094, 0x1225, "O33_1094.ASM"),
            (0x1225, 0x1424, "O33_1225.ASM"),
            (0x1424, 0x15BF, "O33_1424.ASM"),
            (0x15BF, 0x1736, "O33_15BF.ASM"),
            (0x1736, 0x1912, "O33_1736.ASM"),
            (0x1912, 0x1B5D, "O33_1912.ASM"),
            (0x1B5D, 0x1D48, "O33_1B5D.ASM"),
        ],
    },
    20: {
        "segname": "SEG20C",
        "stubfile": "SEG27A.ASM",
        "cells": [
            (0x0000, 0x025C, "O20_0000.ASM"),
            (0x025C, 0x04F4, "O20_025C.ASM"),
            (0x04F4, 0x06D4, "O20_04F4.ASM"),
            (0x06D4, 0x0830, "O20_06D4.ASM"),
            (0x0830, 0x0A2B, "O20_0830.ASM"),
            (0x0A2B, 0x0D44, "O20_0A2B.ASM"),
            (0x0D44, 0x0F2B, "O20_0D44.ASM"),
            (0x0F2B, 0x1170, "O20_0F2B.ASM"),
            (0x1170, 0x12C9, "O20_1170.ASM"),
            (0x12C9, 0x1445, "O20_12C9.ASM"),
            (0x1445, 0x158F, "O20_1445.ASM"),
            (0x158F, 0x1804, "O20_158F.ASM"),
            (0x1804, 0x1B12, "O20_1804.ASM"),
            (0x1B12, 0x1C13, "O20_1B12.ASM"),
            (0x1C13, 0x1ED5, "O20_1C13.ASM"),
        ],
    },
    21: {
        "segname": "SEG21C",
        "stubfile": "SEG27A.ASM",
        "cells": [
            (0x0000, 0x025C, "O21_0000.ASM"),
            (0x025C, 0x04F4, "O21_025C.ASM"),
            (0x04F4, 0x0748, "O21_04F4.ASM"),
            (0x0748, 0x08CA, "O21_0748.ASM"),
            (0x08CA, 0x0A64, "O21_08CA.ASM"),
            (0x0A64, 0x0C88, "O21_0A64.ASM"),
            (0x0C88, 0x0E19, "O21_0C88.ASM"),
            (0x0E19, 0x0FB2, "O21_0E19.ASM"),
            (0x0FB2, 0x1204, "O21_0FB2.ASM"),
            (0x1204, 0x1479, "O21_1204.ASM"),
            (0x1479, 0x1670, "O21_1479.ASM"),
            (0x1670, 0x1801, "O21_1670.ASM"),
            (0x1801, 0x1A03, "O21_1801.ASM"),
            (0x1A03, 0x1B84, "O21_1A03.ASM"),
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


def blurb_for(spans, lo, hi, total):
    """House-style cell blurb generated from the real fn spans."""
    events = []  # (start, end, "run"|"fn")
    pos = lo
    for a, b in spans:
        if b <= lo or a >= hi:
            continue
        if a > pos:
            events.append((pos, a, "run"))
        events.append((max(a, pos), b, "fn"))
        pos = b
    if pos < hi:
        events.append((pos, hi, "run"))
    parts = []
    i = 0
    while i < len(events):
        a, b, kind = events[i]
        if kind == "fn":
            j = i
            while j + 1 < len(events) and events[j + 1][2] == "fn" \
                    and events[j + 1][0] == events[j][1]:
                j += 1
            if j > i:
                starts = "/".join(f"{events[k][0]:04x}"
                                  for k in range(i, j + 1))
                parts.append(f"the {j - i + 1}-fn chain "
                             f"[0x{a:04x}..0x{events[j][1]:04x}) "
                             f"({starts})")
            elif b - a > 400:
                parts.append(f"the {b - a}-B fn [0x{a:04x},0x{b:04x})")
            else:
                parts.append(f"fn [0x{a:04x},0x{b:04x})")
            i = j + 1
        else:
            if lo == 0 and i == 0:
                parts.append(f"head run [0x{a:04x},0x{b:04x})")
            elif b == total:
                parts.append(f"the {b - a}-B tail run "
                             f"[0x{a:04x},0x{b:04x})")
            else:
                parts.append(f"run [0x{a:04x},0x{b:04x})")
            i += 1
    return " + ".join(parts)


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
    a("; segment carries ZERO alg3 WIN87EM sites and ZERO import "
      "records (manifest:")
    a("; internal-only census reconciled vs segments-manifest.json).")
    a("; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; "
      f"{segname} block in")
    a("; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group "
      "(uniform cost-rank")
    a("; order; both after the W2 groups - all between the wave-W1B "
      "block at O54_0EA8.OBJ+")
    a(f"; and T50TRIO.OBJ); LINK A ONLY; {stubfile}'s {segname} stub")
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


def landed_inbound(ordn):
    got = []
    for src in sorted(LANDED):
        if src == ordn:
            continue
        for r in load_ne(TARGET, src)["recs"]:
            if r["t1"] == ordn and r["alg"] == 0:
                got.append((src, r["soff"], r["stn"], r["t2"]))
    return got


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
    li = landed_inbound(ordn)
    if li:
        print(f"    inbound from LANDED ords: {len(li)} records "
              "(ALL parked-debt at source - zero EMITTED demand, "
              "zero mints)")
        for src, soff, stn, t2 in li:
            print(f"      ord{src}@0x{soff:04x} st{stn} -> "
                  f"({ordn},0x{t2:04x})  [parked-debt on the source "
                  "side; no EXTRN demand - no mint]")
    else:
        print("    inbound from LANDED ords: 0 records "
              "(zero PUBLIC demand)")
    return ok


def main(argv):
    man = json.load(open(MANIFEST))["segments"]
    rc = 0
    ledger = {"lane": LANE, "ticket": TICKET, "run": RUN,
              "taken_set": [], "ords": {}}
    for ordn in (33, 20, 21):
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
        print(f"  cells ({segname}; seams at fn boundaries; blurbs "
              "generated from census6 spans):")
        orec = {"gid": f"0x{gid:04x}", "len": total, "md5": md5,
                "cells": [], "mints": {}, "landed_inbound": []}
        for lo, hi, fname in spec["cells"]:
            assert lo in fbounds, (f"{fname}: seam 0x{lo:04x} not on a "
                                   "fn boundary")
            blurb = blurb_for(spans, lo, hi, total)
            path, span, nf = emit_cell(seg, recs, lo, hi, fname, blurb,
                                       segname, spec["stubfile"], ordn,
                                       total, gid, md5)
            tsum += span
            print(f"    {path}  {span:5d} B  parked fixups {nf}")
            orec["cells"].append({"file": fname, "lo": f"0x{lo:04x}",
                                  "hi": f"0x{hi:04x}", "span": span,
                                  "parked": nf, "blurb": blurb})
        if tsum != total:
            print(f"    TILING MISMATCH: cells sum {tsum} != {total}")
            rc = 1
        else:
            print(f"    tiling {tsum} = {total} EXACT, zero pads")
        # SEGDEF alignment chain simulation (stream order; the ord-24
        # proven form: WORD cells pad only BEFORE a WORD start)
        off = 0
        pads = 0
        for lo, hi, fname, _b in [(c[0], c[1], c[2], None)
                                  for c in spec["cells"]]:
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
              f"{TARGET} --ordinal {ordn} --segname {segname} " +
              " ".join(f"--asm {OUTDIR}/{f}={lo:#x}-{hi:#x}"
                       for lo, hi, f in
                       [(c[0], c[1], c[2]) for c in spec["cells"]]))
        # landed-source demand map for the manifest
        for src, soff, stn, t2 in landed_inbound(ordn):
            orec["landed_inbound"].append(
                {"src": src, "soff": f"0x{soff:04x}", "st": stn,
                 "t2": f"0x{t2:04x}",
                 "state": "parked-debt at source (no mint)"})
        # full cross-ordinal demand map (incl. not-yet-landed sources)
        # from the frozen manifest census — the future-waves' table
        orec["full_inbound_srcs"] = m["inbound"]["srcs"]
        orec["full_inbound_n"] = m["inbound"]["n"]
        ledger["ords"][str(ordn)] = orec
        ledger["taken_set"].append(
            {"ord": ordn, "len": total, "cost_rank": m["cost_rank"],
             "recs": len(recs)})
        print()
    out = "decomp/target/w3b-manifest.json"
    with open(out, "w") as f:
        json.dump(ledger, f, indent=1)
    print("== wrote", out)
    return rc


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
