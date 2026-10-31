#!/usr/bin/env python3
"""w4e_cells.py — emit the wave-W4E DB-verbatim TASM cells
(O35*/O44* sets) + reconcile the per-ord censuses against
decomp/target/segments-manifest.json.

Ticket 002-w4e (org run 20261024-0900, lane W4e).  The taken set = the
W4 remainder, BOTH final ords in cost-rank order = MAIN16 ord 35 (gid
0x1110, 8,886 B, cost_rank 40) and ord 44 (gid 0x1158, 17,498 B,
cost_rank 46) — Sigma 26,384 B.  With this wave W4 stands at 10/10
ords, 110,320 of 110,320 B.  Disjoint namespaces O35_*/O44_*, w4e-*;
zero file overlap with any live lane (the wire lane owns ALL wire
files; the W4A/W4B/W4C/W4D lanes' O8_/O4_/O17_/O11_/O29_/O50_/O40_/
O42_ namespaces and lane 004's mint edits are untouched).

Tiles each ord into seam-at-fn-boundary DB-verbatim cells in the house
style (w4d_cells.py conventions: ASCII-only, ';' rows, 0-prefixed hex,
14-B DB rows, per-row parked-fixup annotations, WORD SEGDEFs at even
starts, BYTE SEGDEFs at odd starts; ALL tails BYTE — the uniform
six-wave convention).  Every fixup is PARKED RAW (the L9/G2 standing
classes); mints are driven by the live EXTRN sweep.

THE HUB VERDICTS (the landed-EMITTED law, ground truth per emission):
the live EXTRN sweep (record-type-checked, exact spelling, every
skel27 cell except the EXT27 scaffolds) decides.  ORD-44: the
003-w4c/w4d sec.5 pre-authorization verifies x1 — @Op44_2c2b$qnv x1
(TB9BCC6, the ord-28 cell; EXTRN line 16, the EMITTED `call FAR PTR`
row line 36) — so ONE offset-pinned mint at 0x2c2b (a census6 fn
start, generator-asserted; the w4c ord-29 / w4d ord-42 precedent).
The name binds today to inert retf scaffold trios in EXT27AV.ASM
(PUBLIC/label/DB lines 377-379; the LINK-A provider per S27CUT-A.RSP
line 192 — retires at wiring, name-matched, ATOMIC, duplicate-public
fatal otherwise) and EXT27A.ASM (lines 408-410; LINK-B-ONLY per
S27CUT-B.RSP line 2 — STAYS, the W3A law; link B never links the O44
cells).  EXT27AM carries NO @Op44 trio (checked).  A second landed
row into (44,0x2c2b) — ord 53, st3, soff 0x0724 — rides PARKED at
source (the O53_06FB annotation row; not a link demand) and re-binds
at the record-parity passes.  ORD-35: ZERO rows — ALL-PARKED (the
W4A/ord-12 disposition); its landed inbound demand rides parked at
source and re-binds at the record-parity passes.  The cells are
mint-ready beyond the mints: label rows are placed by the emission
break logic as soon as a PUBLIC set is named.  Armed-st5 inbound rows
are permanent on the TASM side (the session-34 honest-scope law) and
ride the compiled-TU track.

PUBLIC surface: the one ord-44 mint ONLY.  Alignment chains: every
seam sits on a fn boundary; even seams declare WORD, odd seams BYTE
(the boot-proven ord-24 pattern); ALL totals close with a BYTE last
cell (odd last seams 0x215F for ord 35, 0x39FB for ord 44 — 0x39FB is
the segment's LAST ODD fn boundary, so the 2,655-B tail swallows the
whole 1,078-B fn [0x3C10,0x4046) plus the 1,044-B uncounted run
[0x4046,0x445A)).  Ord 35's cells swallow the census6-uncounted runs
whole (the 343-B run [0x0360,0x04B7) rides inside O35_0360; the
619-B run [0x1803,0x1A6E) rides inside O35_174A; the 343-B tail run
[0x215F,0x22B6) IS O35_215F — the run-cell form, the O42_03F6
precedent).  Ord 44's carry the 1,982-B run [0x03AC,0x0B6A) IS
O44_03AC (the wave's largest forced cell) and the 72-B head run
inside O44_0000.  Chain simulation asserts zero alignment pads.
SEG35C's stub byte (SEG27B.ASM block lines 68-70, stub at line 69)
and SEG44C's stub byte (block lines 125-127, stub at line 126) retire
per the wiring manifest (empty SEGDEFs retained — the stub-byte
retirement law; the SEG41C/SEG43C blocks in the same file are the
in-file precedent).  The lane's PRE-FLIGHT (the PQ0E6E lesson) swept
the RSP/BAT/ASM surface: NO other OBJ lands content in SEG35C or
SEG44C today — zero -zCSEG35C/-zCSEG44C carriers exist, so both
retires are plain stub-byte retirements (no PQ0E6E-style token to
pull from any RSP tail).

Output: decomp/skel27/O35_XXXX.ASM / O44_XXXX.ASM.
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
TICKET = "002-w4e"
RUN = "20261024-0900"
LANE = "W4e"

# landed MAIN16 ords at session-39 open: the same 47-ord composition
# set W4A/W4B/W4C/W4D used.  The W4A/W4B/W4C/W4D ords 8/4/17/11/29/50/
# 40/42 are authored but NOT landed contributors at W4E authoring time
# (their wiring rides the composition rounds), so they stay out of the
# informational landed-inbound map; this set feeds ONLY that map —
# mints are driven by the live EXTRN sweep across every on-disk
# skel27 cell.
LANDED = {1, 2, 3, 5, 6, 7, 9, 10, 12, 13, 14, 15, 16, 18, 19, 20, 21,
          22, 23, 24, 25, 26, 27, 28, 30, 31, 32, 33, 34, 36, 37, 38,
          39, 41, 43, 45, 46, 47, 48, 49, 51, 52, 53, 54, 55, 56, 57}

# (start, end) — seams at fn boundaries (fn starts or fn-end run
# starts; census6-asserted); even seams -> WORD segdef, odd -> BYTE;
# every total closes BYTE (odd last seam).  Ord 35 first: uniform
# cost-rank order (40 < 46; the w4a law, rank order not ord order).
SEGMENTS = {
    35: {
        "segname": "SEG35C",
        "stubfile": "SEG27B.ASM",
        "mints": {},
        "cells": [
            (0x0000, 0x0360),
            (0x0360, 0x0850),
            (0x0850, 0x0BEB),
            (0x0BEB, 0x0F79),
            (0x0F79, 0x135F),
            (0x135F, 0x174A),
            (0x174A, 0x1B17),
            (0x1B17, 0x20C0),
            (0x20C0, 0x215F),
            (0x215F, 0x22B6),
        ],
    },
    44: {
        "segname": "SEG44C",
        "stubfile": "SEG27B.ASM",
        "mints": {
            "@Op44_2c2b$qnv": 0x2C2B,
        },
        "mint_note": [
            "; MINT x1 (the landed-EMITTED law; the w4c ord-29 / w4d",
            "; ord-42 precedents; the 003-w4c/w4d sec.5",
            "; pre-authorization CONFIRMED by this lane's live EXTRN",
            "; sweep):",
            ";   @Op44_2c2b$qnv  x1: TB9BCC6 (EXTRN line 16; the",
            ";       EMITTED `call FAR PTR @Op44_2c2b$qnv` row at",
            ";       line 36)",
            "; The demanding row is the EMITTED CALL FAR PTR st3 record",
            "; ((44,0x2c2b)) from wired ord 28 at source offset 0x0bdc",
            "; (the operand of the 0x9A opcode at 0x0bdb; generator",
            "; re-verified the record from the NE fixup table).  The",
            "; offset is a census6 fn start (generator-asserted).  The",
            "; name binds today to the inert retf scaffold trios:",
            "; EXT27AV.ASM (PUBLIC/label/DB lines 377-379; the LINK-A",
            "; provider per S27CUT-A.RSP line 192) retires at wiring,",
            "; name-matched, ATOMIC -- duplicate-public fatal",
            "; otherwise; EXT27A.ASM (lines 408-410) is LINK-B-ONLY",
            "; (S27CUT-B.RSP line 2) and STAYS -- the W3A law; link B",
            "; never links the O44 cells, so its trio is inert there",
            "; (its retirement joins any future link-B re-ticket",
            "; round); EXT27AM carries NO @Op44 trio (checked).  A",
            "; second landed row into (44,0x2c2b) -- ord 53, st3, soff",
            "; 0x0724 -- rides PARKED at source (the O53_06FB",
            "; annotation row; not a link demand) and re-binds at the",
            "; record-parity passes.  The demanding EMITTED row",
            "; re-resolves from the inert scaffold to REAL ord-44 code",
            "; (consuming bytes untouched; only the provider side",
            "; re-binds).",
        ],
        "cells": [
            (0x0000, 0x03AC),
            (0x03AC, 0x0B6A),
            (0x0B6A, 0x0F4A),
            (0x0F4A, 0x1417),
            (0x1417, 0x1C24),
            (0x1C24, 0x2004),
            (0x2004, 0x2401),
            (0x2401, 0x2619),
            (0x2619, 0x2A1C),
            (0x2A1C, 0x2DFF),
            (0x2DFF, 0x30EA),
            (0x30EA, 0x3444),
            (0x3444, 0x39BE),
            (0x39BE, 0x39FB),
            (0x39FB, 0x445A),
        ],
    },
}

WIRE_NOTE = [
    "; WIRING (documented, NOT applied - CEO routes; the wire lane",
    "; owns the wire files): TASM /ml /t; the SEG35C block then the",
    "; SEG44C block as the wave-W4E group, LINK A ONLY (S27CUT-A.RSP),",
    "; in the FINAL W4 rank order recomputed from",
    "; segments-manifest.json:",
    ";   29(24) < 50(38) < 17(39) < 35(40) < 11(41) < 8(42) < 40(43)",
    ";   < 4(44) < 42(45) < 44(46)   (Sigma 110,320 B; the full W4",
    ";   wave)",
    "; i.e. the O35_ block slots BETWEEN the O17 group and the O11",
    "; group (current RSP lines 163/164) and the O44_ block slots",
    "; AFTER the O42 group and BEFORE the T-cell tail (current lines",
    "; 183/184; the O42_3DF9.OBJ+ row continues into the O44 block).",
    "; GLOB-SORT HAZARD: O44_*/O35_* sort lexically BEFORE the",
    "; O4_*/O3_* files ('4'/'5' < '_' at position 3), so a naive glob",
    "; scatters the W4E band INTO the W4A/W3 blocks - the group order",
    "; is EXPLICIT.  The pre-flight found NO PQ0E6E-class partial",
    "; carrier for either segment - zero -zCSEG35C/-zCSEG44C tokens",
    "; exist; the SEG27B.ASM stub bytes retire (SEG35C block lines",
    "; 68-70, stub byte line 69; SEG44C block lines 125-127, stub",
    "; byte line 126; empty SEGDEFs retained - the stub-byte",
    "; retirement law; the SEG41C/SEG43C blocks in the same file are",
    "; the in-file precedent).  The EXT27AV.ASM @Op44_2c2b$qnv trio",
    "; (lines 377-379) retires name-matched, ATOMIC (the LINK-A",
    "; provider; duplicate-public fatal otherwise); the EXT27A.ASM",
    "; trio (lines 408-410) STAYS (LINK-B-ONLY, the W3A law).  See",
    "; decomp/target/w4e-manifest.md for the full choreography, the",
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
    out = "decomp/target/w4e-manifest.json"
    with open(out, "w") as f:
        json.dump(ledger, f, indent=1)
    print("== wrote", out)
    return rc


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
