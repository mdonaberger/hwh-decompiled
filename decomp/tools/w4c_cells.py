#!/usr/bin/env python3
"""w4c_cells.py — emit the wave-W4C DB-verbatim TASM cells
(O29*/O50* sets) + reconcile the per-ord censuses against
decomp/target/segments-manifest.json.

Ticket 003-w4c (org run 20261024-0705, lane W4c).  The taken set = the
W4 remainder's next two ords in cost-rank order = MAIN16 ord 29 (gid
0x10e0, 6,892 B, cost_rank 24) and ord 50 (gid 0x1188, 9,128 B,
cost_rank 38) — Σ 16,020 B.  Disjoint namespaces O29_*/O50_*, w4c-*;
zero file overlap with any live lane (lane 001/WireW4 owns ALL wire
files; the W4A/W4B lanes' O8_/O4_/O17_/O11_ namespaces and lane 004's
mint edits are untouched).

Tiles each ord into seam-at-fn-boundary DB-verbatim cells in the house
style (w4b_cells.py conventions: ASCII-only, ';' rows, 0-prefixed hex,
14-B DB rows, per-row parked-fixup annotations, WORD SEGDEFs at even
starts, BYTE SEGDEFs at odd starts; ALL tails BYTE — the uniform
six-wave convention).  Every fixup is PARKED RAW (the L9/G2 standing
classes); mints are driven by the live EXTRN sweep.

THE HUB VERDICTS (the landed-EMITTED law, ground truth per emission):
the live EXTRN sweep (record-type-checked, exact spelling, every
skel27 cell except the EXT27 scaffolds) decides — and the two ords
SPLIT.  ORD-29: 27 demand rows / 2 names — @Op29_1963$qnv x9,
@Op29_1a6d$qnv x18, ALL EMITTED CALL FAR PTR st3 records from the
record-parity mint program in wired cells — so TWO offset-pinned
mints (both census6 fn starts; the w3e ord-51 nine-mint precedent);
the inert EXT27AV scaffold trios that bind the names today retire at
wiring (EXT27A's identical link-B trios stay — the W3A law).  ORD-50:
ZERO rows — ALL-PARKED (the W4A/ord-12 disposition); its landed
inbound demand rides parked at source and re-binds at the
record-parity passes.  The cells are mint-ready beyond the mints:
label rows are placed by the emission break logic as soon as a PUBLIC
set is named (the ord-51 offset-pinned @Op<seg>_<hex4>$ mechanism).
Armed-st5 inbound rows are permanent on the TASM side (the session-34
honest-scope law) and ride the compiled-TU track.

PUBLIC surface: the two ord-29 mints ONLY.  Alignment
chains: every seam sits on a fn boundary; even seams declare WORD, odd
seams BYTE (the boot-proven ord-24 pattern); ALL totals close with a
BYTE last cell (odd last seams 0x1A6D for ord 29, 0x2277 for ord 50).
Ord 29's cells swallow the census6-uncounted runs whole (693 B
[0x027E,0x0533), 342 B [0x0564,0x06BA), 605 B [0x1673,0x18D0)); ord
50's carries the 549-B run [0x0579,0x079E) inside cell (0x0334,0x079E)
and its 305-B tail run IS the last cell.  Chain simulation asserts
zero alignment pads.  SEG29C's stub byte (SEG27B.ASM) retires per the
wiring manifest (empty SEGDEF retained — the stub-byte retirement
law); SEG50C has NO stub — the pq0e6e-farm retired it 2026-10-22 and
PQ0E6E.OBJ owns a 5,011-B partial landing (-zCSEG50C idiom), so the
wire round retires that OBJ from the link-A RSP tail in the same
atomic round (the O50 cells become the segment's sole 9,128-B
contributors).

Output: decomp/skel27/O29_XXXX.ASM / O50_XXXX.ASM.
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
TICKET = "003-w4c"
RUN = "20261024-0705"
LANE = "W4c"

# landed MAIN16 ords at session-36 open: the same 47-ord composition
# set W4A/W4B used (the session-35 LANDED surface PLUS the W3D ords
# 30/14/47 and the W3E ords 51/37/12/15 — lane 001 wires those rounds
# in THIS session's composition).  The W4A/W4B ords 8/4/17/11 are
# authored but NOT landed contributors at W4C authoring time (their
# wiring rides the next composition round), so they stay out of the
# informational landed-inbound map; this set feeds ONLY that map —
# mints are driven by the live EXTRN sweep across every on-disk
# skel27 cell.
LANDED = {1, 2, 3, 5, 6, 7, 9, 10, 12, 13, 14, 15, 16, 18, 19, 20, 21,
          22, 23, 24, 25, 26, 27, 28, 30, 31, 32, 33, 34, 36, 37, 38,
          39, 41, 43, 45, 46, 47, 48, 49, 51, 52, 53, 54, 55, 56, 57}

# (start, end) — seams at fn boundaries (fn starts or fn-end run
# starts; census6-asserted); even seams -> WORD segdef, odd -> BYTE;
# every total closes BYTE (odd last seam).  Ord 29 first: uniform
# cost-rank order (24 < 38; the w4a law, rank order not ord order).
SEGMENTS = {
    29: {
        "segname": "SEG29C",
        "stubfile": "SEG27B.ASM",
        "mints": {
            "@Op29_1963$qnv": 0x1963,
            "@Op29_1a6d$qnv": 0x1A6D,
        },
        "mint_note": [
            "; MINT x2 (the landed-EMITTED law; the w3e ord-51 nine-mint",
            "; precedent): the live EXTRN sweep (record-type-checked,",
            "; exact scaffold spelling) demands:",
            ";   @Op29_1963$qnv  x9: O23_0442, O32_0D39, O34_1BEB,",
            ";                   O45_05E8, O52_1662, O6_1005, O7_0876,",
            ";                   O9_0B32, TF9613C4",
            ";   @Op29_1a6d$qnv  x18: O19_074F, O19_1603, O23_025C,",
            ";                   O23_129C, O25_09F3, O32_1A09, O34_0F3C,",
            ";                   O34_14FA, O38_1786, O38_1901, O5_0000,",
            ";                   O6_0726, O6_09CB, O6_0DCB, O6_1207,",
            ";                   T0575878, T0878D13, T0D13F6B",
            "; All demanding rows are EMITTED CALL FAR PTR st3 records",
            "; ((29,0x1963) / (29,0x1a6d)) from the record-parity mint",
            "; program in wired cells.  Both offsets are census6 fn",
            "; starts (generator-asserted).  The names bind today to",
            "; inert retf scaffold publics; the landing MINTS the real",
            "; offset-pinned PUBLICs and the EXT27AV trios retire at",
            "; wiring, name-matched, ATOMIC -- duplicate-public fatal",
            "; otherwise: EXT27AV.ASM x2 (PUBLIC/label/DB at lines",
            "; 331-333 1a6d, 368-370 1963).  EXT27A carries the",
            "; identical 2 trios but is LINK-B-ONLY -- stays untouched",
            "; (the W3A law); its retirement joins any future link-B",
            "; re-ticket round.  The demanding EMITTED rows re-resolve",
            "; from the inert scaffold to REAL ord-29 code (consuming",
            "; bytes untouched; only the provider side re-binds).",
        ],
        "cells": [
            (0x0000, 0x027E),
            (0x027E, 0x06E3),
            (0x06E3, 0x0A51),
            (0x0A51, 0x0DC5),
            (0x0DC5, 0x10EC),
            (0x10EC, 0x14F2),
            (0x14F2, 0x198E),
            (0x198E, 0x1A6D),
            (0x1A6D, 0x1AEC),
        ],
    },
    50: {
        "segname": "SEG50C",
        "stubfile": "SEG27B.ASM",
        "mints": {},
        "cells": [
            (0x0000, 0x0334),
            (0x0334, 0x079E),
            (0x079E, 0x0C38),
            (0x0C38, 0x108C),
            (0x108C, 0x14C8),
            (0x14C8, 0x1941),
            (0x1941, 0x1D87),
            (0x1D87, 0x21D4),
            (0x21D4, 0x2277),
            (0x2277, 0x23A8),
        ],
    },
}

WIRE_NOTE = [
    "; WIRING (documented, NOT applied - CEO routes; lane WireW4 owns",
    "; the wire files): TASM /ml /t; the SEG29C block then the SEG50C",
    "; block as the wave-W4C group AFTER the wave-W4B group (uniform",
    "; cost-rank order: ord 29 rank 24, then ord 50 rank 38; after the",
    "; W1/W2/W3A/W3B/W3C/W3D/W3E/W4A/W4B groups - all between the",
    "; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ in",
    "; S27CUT-A.RSP); LINK A ONLY; SEG27B.ASM's SEG29C stub byte",
    "; retires (empty SEGDEF retained - the stub-byte retirement law)",
    "; and PQ0E6E.OBJ retires from the link-A RSP TAIL (its 5,011-B",
    "; -zCSEG50C partial landing is absorbed by the O50 cells).  See",
    "; decomp/target/w4c-manifest.md for the full choreography, the",
    "; per-ord DD-flags note, census reconciliation, and the hub",
    "; verdicts.",
]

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
    if len(s) > 140:
        # the TASM 255-char line-limit law (the session-27 hazard
        # class, caught pre-boot): compact the zone enumeration
        s = (f"{len(inside)} fns [0x{lo:04x}..0x{hi:04x}] + "
             f"{len(parts) - (1 if inside else 0)} inter-fn runs")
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


def landed_inbound(ordn):
    """Inbound internal target records to ordn from every LANDED ord.

    The hub lens: [(src, soff, stn, t2)] — the live-demand census the
    record-parity passes re-bind (the demand side is parked; these are
    annotation facts, not link demands).
    """
    rows = []
    for src in sorted(LANDED):
        if src == ordn:
            continue
        for r in load_ne(TARGET, src)["recs"]:
            if r["t1"] == ordn and r["alg"] == 0:
                rows.append((src, r["soff"], r["stn"], r["t2"]))
    return rows


def hub_note(ordn, rows):
    """The landed-EMITTED verdict note for one hub ord (zero mints)."""
    bysrc = Counter(s for s, _, _, _ in rows)
    byst = Counter(st for _, _, st, _ in rows)
    toff = Counter(t2 for _, _, _, t2 in rows)
    top = ", ".join(f"0x{o:04x} x{c}" for o, c in toff.most_common(4))
    st_s = " / ".join(f"st{k} {v}" for k, v in sorted(byst.items()))
    L = [
        "; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict",
        "; ALL-PARKED): the live EXTRN sweep returns ZERO @"
        f"Op{ordn}_ rows in any",
        f"; skel27 cell; the landed inbound demand is {len(rows)}",
        f"; records from {len(bysrc)} LANDED sources (by-st {st_s};",
        f"; distinct target offsets {len(toff)}; top {top}) -- ALL",
        "; carried parked at source (the cells' park + PROV_DEBT",
        "; annotation rows).  Zero mints; the hub demand re-binds at",
        "; the record-parity passes (the G2 ledger; the mint-ready",
        f"; O{ordn}_ cells take the provider PUBLICs at that round).",
        "; Armed-st5 inbound rows are permanent on the TASM side (the",
        "; session-34 honest-scope law; the compiled-TU track).",
    ]
    return L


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
    else:
        for ln in mint_note:
            a(ln)
    for ln in WIRE_NOTE:
        a(ln)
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
    # the TASM 255-char line-limit law: hard pre-boot guard on EVERY
    # emitted line (comments included)
    bad = [(i, len(x)) for i, x in enumerate(L) if len(x) > 250]
    assert not bad, f"{fname}: TASM line-limit violation {bad}"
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
        # the hub lens BEFORE emission: the landed-inbound demand map
        # drives the verdict note that the cell headers carry
        inrows = landed_inbound(ordn)
        note = list(spec.get("mint_note", []))
        if inrows and not spec["mints"]:
            note = hub_note(ordn, inrows)
        spec["mint_note"] = note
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
        # landed-source demand map for the manifest (already computed)
        bysrc = Counter(s0 for s0, _, _, _ in inrows)
        if inrows:
            print(f"    inbound from LANDED ords: {len(inrows)} records "
                  + str(dict(sorted(bysrc.items()))))
        else:
            print("    inbound from LANDED ords: 0 records "
                  "(zero PUBLIC demand)")
        for src, soff, stn, t2 in inrows:
            orec["landed_inbound"].append(
                {"src": src, "soff": f"0x{soff:04x}",
                 "st": stn, "t2": f"0x{t2:04x}"})
        ledger["ords"][str(ordn)] = orec
        ledger["taken_set"].append(
            {"ord": ordn, "len": total, "cost_rank": m["cost_rank"],
             "recs": len(recs)})
        print()
    out = "decomp/target/w4c-manifest.json"
    with open(out, "w") as f:
        json.dump(ledger, f, indent=1)
    print("== wrote", out)
    return rc


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
