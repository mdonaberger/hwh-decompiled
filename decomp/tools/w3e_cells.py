#!/usr/bin/env python3
"""w3e_cells.py — emit the wave-W3E DB-verbatim TASM cells
(O51*/O37*/O12*/O15* sets) + reconcile the per-ord censuses against
decomp/target/segments-manifest.json.

Ticket 002-wave-w3e (org run 20261024-0252, lane WaveW3e).  The taken
set = wave-lane ranks 33-36 = MAIN16 ords 51 (gid 0x1190, 8,014 B,
cost_rank 26), 37 (gid 0x1120, 8,463 B, cost_rank 31), 12 (gid 0x1058,
8,139 B, cost_rank 33 — THE HUB), 15 (gid 0x1070, 8,028 B, cost_rank
35) — Σ 32,644 B — the W3B tail gap named by the session-34 readout
(w3d-manifest §0): the last four cell-less ords of wave W3.  Manifest
namespace w3e-* per the alphabetical==composition-order law (w3a=ranks
21-23 {38,34}, w3b=24-26 {33,20,21}, w3c=27-29 {13,53,18}, w3d=30-32
{30,14,47}, w3e=33-36 — mine).  Disjoint namespaces O51_*/O37_*/O12_*/
O15_*, w3e-*; zero file overlap with any live lane.

Tiles each ord into seam-at-fn-boundary DB-verbatim cells in the house
style (w3d_cells.py conventions: ASCII-only, ';' rows, 0-prefixed hex,
14-B DB rows, per-row parked-fixup annotations, WORD SEGDEFs at even
starts, BYTE SEGDEFs at odd starts; ALL tails BYTE — the uniform
six-wave convention).  Every fixup is PARKED RAW (the L9/G2 standing
classes) EXCEPT the nine ord-51 offset-pinned mints.

ORD-51: NINE mints under the landed-EMITTED law (the @Op34_*/O10_14DF/
O5_0000/@Op14_02d3 precedents) — the live EXTRN sweep (record-type-
checked, exact scaffold spelling) demands @Op51_00be$qnv (@T0878D13),
@Op51_0122$qnv (@T0878D13), @Op51_04ae$qnv (@TF9613C4), @Op51_06a4$qnv
(@T349A64 + @T011A3B7), @Op51_0f4b$qnv (@T0995EB3), @Op51_14de$qnv
(@TF9613C4), @Op51_15da$qnv (@TF9613C4), @Op51_167e$qnv (@TF9613C4),
@Op51_1be4$qulnv (@O43_0000 + @T349A64) — all nine offsets census6 fn
starts, all demanded by booted-landed target fixup tables.  The inert
EXT27AV scaffold trios (7: lines 333-335/336-338/342-344/370-372/
373-375/376-378/379-381) + the EXT27AM trios (2: @Op51_06a4 lines
373-375, @Op51_1be4 lines 376-378) retire name-matched ATOMIC at
wiring — duplicate-public fatal otherwise; EXT27A (LINK-B-ONLY) keeps
its identical trios untouched (the W3A law).  Ord 51 also carries the
wave's only import records: 5 st3 alg1 parks (mr1 ords 128/129, mr2
ord 420) — DB-verbatim, zero EMITTED import fixups, modref census
untouched by construction.

ORD-37 / ORD-12 (THE HUB) / ORD-15: zero mints — the EXTRN sweep
asserts ZERO @Op37_ / @Op12_ / @Op15_ demand rows in ANY skel27 cell
(the T-cell/O-cell mentions of (37,*)/(12,*)/(15,*) targets are
parked-debt and PROV_DEBT annotation rows, not EXTRNs).  The hub's
103 booted-landed inbound records (15 landed sources) ride parked at
source; the landed-EMITTED law is APPLIED and its verdict is
ALL-PARKED.

PUBLIC surface: the nine ord-51 mints ONLY.  Alignment chains: every
seam sits on a fn boundary; even seams declare WORD, odd seams BYTE
(the boot-proven ord-24 pattern); ALL totals close with a BYTE last
cell (ords 51/15 even totals per the W2C ord-45 convention, ords
37/12 odd totals; last seams 0x1de1/0x1e0f/0x1ef3/0x1e33 all ODD).
Chain simulation asserts zero alignment pads.

Output: decomp/skel27/O51_XXXX.ASM / O37_XXXX.ASM / O12_XXXX.ASM /
O15_XXXX.ASM.
Gate:   obj_gate.py --asm per ord (commands printed).
"""
import hashlib
import json
import os
import re
import sys
from collections import Counter

sys.path.insert(0, "/".join(__file__.split("/")[:-1]))
from fixdiff import load_ne
import census6

TARGET = "iso_extract/MAIN16.DLL"
MANIFEST = "decomp/target/segments-manifest.json"
OUTDIR = "decomp/skel27"
TICKET = "002-wave-w3e"
RUN = "20261024-0252"
LANE = "WaveW3e"

# landed MAIN16 ords at session-35 open: the boot-proven surface
# through session 34 (the 02:05 boot state W3D used) PLUS ords
# 13/53/18 — the W3C cells wire earlier in the SAME session-35
# composition (the CEO's choreography: mints + W3C wiring + ord-53
# vacate + the TW9 re-compile), so at the moment the W3E cells merge,
# those three are contributors too.  This set feeds ONLY the
# informational landed-inbound demand map + the mint-provider
# assertion; mints are driven by the live EXTRN sweep, not by this
# set.
LANDED = {1, 2, 3, 5, 6, 7, 9, 10, 13, 16, 18, 19, 20, 21, 22, 23, 24,
          25, 26, 27, 28, 31, 32, 33, 34, 36, 38, 39, 41, 43, 45, 46,
          48, 49, 52, 53, 54, 55, 56, 57}

# (start, end) — seams at fn boundaries (fn starts or fn-end run
# starts; census6-asserted); even seams -> WORD segdef, odd -> BYTE;
# every total closes BYTE (odd last seam).
SEGMENTS = {
    51: {
        "segname": "SEG51C",
        "stubfile": "SEG27B.ASM",
        "mints": {
            "@Op51_00be$qnv": 0x00BE,
            "@Op51_0122$qnv": 0x0122,
            "@Op51_04ae$qnv": 0x04AE,
            "@Op51_06a4$qnv": 0x06A4,
            "@Op51_0f4b$qnv": 0x0F4B,
            "@Op51_14de$qnv": 0x14DE,
            "@Op51_15da$qnv": 0x15DA,
            "@Op51_167e$qnv": 0x167E,
            "@Op51_1be4$qulnv": 0x1BE4,
        },
        "mint_note": [
            "; MINT x9 (the landed-EMITTED law; the @Op34_*/O10_14DF/",
            "; O5_0000/@Op14_02d3 precedents): the live EXTRN sweep",
            "; (record-type-checked, exact scaffold spelling) demands:",
            ";   @Op51_00be$qnv  T0878D13.ASM (S27CUT-A.RSP line 25)",
            ";   @Op51_0122$qnv  T0878D13.ASM (line 25)",
            ";   @Op51_04ae$qnv  TF9613C4.ASM (line 41)",
            ";   @Op51_06a4$qnv  T349A64.ASM (line 27) + T011A3B7.ASM",
            ";                   (line 46)",
            ";   @Op51_0f4b$qnv  T0995EB3.ASM (line 47)",
            ";   @Op51_14de$qnv  TF9613C4.ASM (line 41)",
            ";   @Op51_15da$qnv  TF9613C4.ASM (line 41)",
            ";   @Op51_167e$qnv  TF9613C4.ASM (line 41)",
            ";   @Op51_1be4$qulnv  O43_0000.ASM (line 45) + T349A64.ASM",
            ";                   (line 27)",
            "; All nine offsets are census6 fn starts (generator-",
            "; asserted) and all ride booted-landed target fixup",
            "; tables (st3 internal).  The names bind today to inert",
            "; retf scaffold publics; the landing MINTS the real",
            "; offset-pinned PUBLICs and the scaffold trios retire at",
            "; wiring, name-matched, ATOMIC -- duplicate-public fatal",
            "; otherwise: EXT27AV.ASM x7 (PUBLIC/label/DB at lines",
            "; 333-335 00be, 336-338 0122, 342-344 0f4b, 370-372 04ae,",
            "; 373-375 14de, 376-378 15da, 379-381 167e) + EXT27AM.ASM",
            "; x2 (373-375 06a4, 376-378 1be4).  EXT27A carries the",
            "; identical 7 trios but is LINK-B-ONLY -- stays untouched",
            "; (the W3A law); its retirement joins any future link-B",
            "; re-ticket round.  The EMITTED CALL FAR PTR rows in the",
            "; demanding cells re-resolve from the inert scaffold to",
            "; REAL ord-51 code (consuming bytes untouched; only the",
            "; link resolution changes).",
        ],
        "cells": [
            (0x0000, 0x0266),
            (0x0266, 0x04CA),
            (0x04CA, 0x0746),
            (0x0746, 0x096C),
            (0x096C, 0x0C03),
            (0x0C03, 0x0E70),
            (0x0E70, 0x10C2),
            (0x10C2, 0x1360),
            (0x1360, 0x15DA),
            (0x15DA, 0x1821),
            (0x1821, 0x1A8A),
            (0x1A8A, 0x1C14),
            (0x1C14, 0x1DE1),
            (0x1DE1, 0x1F4E),
        ],
    },
    37: {
        "segname": "SEG37C",
        "stubfile": "SEG27B.ASM",
        "mints": {},
        "mint_note": [],
        "cells": [
            (0x0000, 0x025C),
            (0x025C, 0x0425),
            (0x0425, 0x06C5),
            (0x06C5, 0x098C),
            (0x098C, 0x0BEC),
            (0x0BEC, 0x0E42),
            (0x0E42, 0x10BD),
            (0x10BD, 0x131D),
            (0x131D, 0x152A),
            (0x152A, 0x1780),
            (0x1780, 0x19C6),
            (0x19C6, 0x1C56),
            (0x1C56, 0x1CCC),
            (0x1CCC, 0x1E0F),
            (0x1E0F, 0x210F),
        ],
    },
    12: {
        "segname": "SEG12C",
        "stubfile": "SEG27A.ASM",
        "mints": {},
        "mint_note": [
            "; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict",
            "; ALL-PARKED): 103 booted-landed inbound records from 15",
            "; sources (54:32, 9:12, 52:9, 48:7, 45:10, 43:5, 27:3,",
            "; 25:1, 22:6, 21:6, 19:1, 16:6, 10:1, 6:3, and the W3C",
            "; co-riders 13:9 + 18:1) -- and ZERO live EXTRN rows in",
            "; any skel27 cell (the O54/O9/O45/O16/O43 mentions are",
            "; park + PROV_DEBT annotation rows, not EXTRNs).  Zero",
            "; mints; the hub demand re-binds at the record-parity",
            "; passes (the G2 ledger).",
        ],
        "cells": [
            (0x0000, 0x025C),
            (0x025C, 0x054D),
            (0x054D, 0x07A4),
            (0x07A4, 0x0A2E),
            (0x0A2E, 0x0CBF),
            (0x0CBF, 0x0F45),
            (0x0F45, 0x1199),
            (0x1199, 0x13B0),
            (0x13B0, 0x1616),
            (0x1616, 0x1834),
            (0x1834, 0x1A8E),
            (0x1A8E, 0x1D01),
            (0x1D01, 0x1DAB),
            (0x1DAB, 0x1EF3),
            (0x1EF3, 0x1FCB),
        ],
    },
    15: {
        "segname": "SEG15C",
        "stubfile": "SEG27A.ASM",
        "mints": {},
        "mint_note": [],
        "cells": [
            (0x0000, 0x0235),
            (0x0235, 0x0499),
            (0x0499, 0x06FD),
            (0x06FD, 0x0959),
            (0x0959, 0x0C1E),
            (0x0C1E, 0x0E25),
            (0x0E25, 0x1073),
            (0x1073, 0x11C2),
            (0x11C2, 0x14FE),
            (0x14FE, 0x1760),
            (0x1760, 0x19E9),
            (0x19E9, 0x1C1E),
            (0x1C1E, 0x1C90),
            (0x1C90, 0x1E33),
            (0x1E33, 0x1F5C),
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


def blurb_for(lo, hi, spans, last, total):
    """Compose the house-style zone description for one cell."""
    inside = [(a, b) for a, b in spans if a >= lo and b <= hi]
    parts = []
    if inside:
        head_run = lo < inside[0][0]
        tail_run = inside[-1][1] < hi
        gaps = [(inside[i][1], inside[i + 1][0])
                for i in range(len(inside) - 1)
                if inside[i][1] < inside[i + 1][0]]
        body = " + ".join(f"fn [0x{a:04x},0x{b:04x})" for a, b in inside)
        parts.append(body)
        if head_run:
            parts.append(f"head run [0x{lo:04x},0x{inside[0][0]:04x})")
        for a, b in gaps:
            parts.append(f"run [0x{a:04x},0x{b:04x})")
        if tail_run:
            parts.append(f"tail run [0x{inside[-1][1]:04x},0x{hi:04x})")
    else:
        parts.append(f"run [0x{lo:04x},0x{hi:04x})")
    s = " + ".join(parts)
    if lo % 2:
        s += " - BYTE at the odd seam"
    if last:
        s += f", segment total {total} {'odd' if total % 2 else 'even'}"
    return s


def extrn_demand(name_class):
    """Sweep every skel27 cell for live `EXTRN <name>:FAR|NEAR` rows.

    Ground truth for the landed-EMITTED law: an EXTRN row is a real
    link demand; debt/park annotations are not.  Returns
    {name: [files...]}.
    """
    pat = re.compile(r"^\s*EXTRN\s+(" + re.escape(name_class) +
                     r"[A-Za-z0-9_$@]*)\s*:\s*(FAR|NEAR|ABS)\s*$")
    out = {}
    for fn in sorted(os.listdir(OUTDIR)):
        if not fn.upper().endswith(".ASM") or fn.startswith("EXT27"):
            continue
        for line in open(f"{OUTDIR}/{fn}", encoding="ascii",
                         errors="replace"):
            m = pat.match(line)
            if m:
                out.setdefault(m.group(1), []).append(fn)
    return out


def emit_cell(seg, recs, lo, hi, fname, blurb, segname, stubfile, ordn,
              total, gid, md5, publics, mint_note, imps_total):
    span = hi - lo
    my = [r for r in recs if lo <= r["soff"] < hi]
    calls = sum(1 for r in my if r["stn"] == 3 and not r["alg"]
                and seg[r["soff"]] == 0x9A)
    imps = sum(1 for r in my if r["alg"])
    klass = {}
    for r in my:
        k = f"st{r['stn']}{'+' if r['add'] else ''}add" if r["add"] \
            else f"st{r['stn']}"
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
    if imps_total:
        a(f"; segment carries ZERO alg3 WIN87EM sites and {imps_total} "
          "import records, ALL PARKED RAW")
        a("; (G2 debt ledger; zero EMITTED import fixups -- the "
          "[KERNEL, USER, WIN87EM]")
        a("; modref census is untouched by construction; census "
          "reconciled vs")
        a("; segments-manifest.json).")
    else:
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
    a("; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group "
      "(uniform cost-rank")
    a("; order; after the W3A/W3B/W2/W3C/W3D groups - all between the "
      "wave-W1B block at")
    a("; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; " + stubfile +
      "'s")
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
    assert not os.path.exists(path), f"{path} already exists - refuse"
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
        bysrc = Counter(s for s, _, _, _ in landed_in)
        print(f"    inbound from LANDED ords: {len(landed_in)} records "
              + str(dict(sorted(bysrc.items()))))
        t2s = sorted({t for _, _, _, t in landed_in})
        print(f"      target offsets: " +
              ", ".join(f"0x{t:04x}" for t in t2s))
    else:
        print("    inbound from LANDED ords: 0 records "
              "(zero PUBLIC demand)")
    return ok


def main(argv):
    man = json.load(open(MANIFEST))["segments"]
    rc = 0
    ledger = {"lane": LANE, "ticket": TICKET, "run": RUN,
              "taken_set": [], "ords": {}}
    # the landed-EMITTED law, ground truth sweep: live EXTRN demand
    # per taken ord across EVERY skel27 cell (wired or not)
    demand = {}
    for ordn in SEGMENTS:
        d = extrn_demand(f"@Op{ordn}_")
        demand[ordn] = d
        print(f"== live EXTRN demand sweep (@Op{ordn}_*): " +
              (", ".join(f"{n} x{len(v)} {sorted(set(v))}"
                         for n, v in sorted(d.items()))
               if d else "ZERO rows (ALL-PARKED, zero mints)"))
        for n in SEGMENTS[ordn]["mints"]:
            assert n in d, \
                f"mint {n} has no live EXTRN demand - landed-EMITTED violation"
        for n in d:
            assert n in SEGMENTS[ordn]["mints"], \
                f"live demand {n} is NOT minted - would be an " \
                f"undefined EXTRN at wiring"
        # target-record truth: each mint offset must be demanded by at
        # least one LANDED ord's target fixup table (st3, internal)
        for n, o in SEGMENTS[ordn]["mints"].items():
            prov = [s for s in sorted(LANDED)
                    if any(r["t1"] == ordn and r["t2"] == o
                           and r["alg"] == 0 and r["stn"] == 3
                           for r in load_ne(TARGET, s)["recs"])]
            assert prov, f"mint {n}: no landed target record -> " \
                         f"({ordn},0x{o:04x})"
            print(f"    mint {n}@0x{o:04x} target records from landed "
                  f"ords {prov}")
    for ordn in SEGMENTS:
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
                "cells": [], "mints": {}, "landed_inbound": [],
                "extrn_demand": {n: sorted(set(v)) for n, v
                                 in demand.get(ordn, {}).items()}}
        for n, o in spec["mints"].items():
            orec["mints"][n] = f"0x{o:04x}"
        ncells = len(spec["cells"])
        for i, (lo, hi) in enumerate(spec["cells"]):
            fname = f"O{ordn}_{lo:04X}.ASM"
            blurb = blurb_for(lo, hi, spans, i == ncells - 1, total)
            assert lo in fbounds, (f"{fname}: seam 0x{lo:04x} not on a "
                                   "fn boundary")
            publics = {n: o for n, o in spec["mints"].items()
                       if lo <= o < hi}
            imps_total = sum(1 for r in recs if r["alg"])
            path, span, nf = emit_cell(seg, recs, lo, hi, fname, blurb,
                                       segname, spec["stubfile"], ordn,
                                       total, gid, md5, publics,
                                       spec["mint_note"], imps_total)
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
        for lo, hi in spec["cells"]:
            align = "WORD" if lo % 2 == 0 else "BYTE"
            pad = off % 2 if align == "WORD" else 0
            pads += pad
            assert off == lo, \
                f"O{ordn}_{lo:04X}: chain offset 0x{off:04x} != seam"
            off += pad + (hi - lo)
        assert off == total, "chain end mismatch"
        last_align = "BYTE" if spec["cells"][-1][0] % 2 else "WORD"
        print(f"    SEGDEF chain: end 0x{off:04x} = {total} EXACT, "
              f"alignment pads {pads}, last cell {last_align}")
        if last_align != "BYTE":
            print("    LAW FAIL: the all-tails-BYTE convention "
                  "(odd last seam) is violated")
            rc = 1
        # gate command (host-side ASM truth)
        print(f"  gate: python3 decomp/skel27/obj_gate.py --target "
              f"{TARGET} --ordinal {ordn} " +
              " ".join(f"--asm {OUTDIR}/O{ordn}_{lo:04X}.ASM={lo:#x}-{hi:#x}"
                       for lo, hi in spec["cells"]))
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
    out = "decomp/target/w3e-manifest.json"
    with open(out, "w") as f:
        json.dump(ledger, f, indent=1)
    print("== wrote", out)
    return rc


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
