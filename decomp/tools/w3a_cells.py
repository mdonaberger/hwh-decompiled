#!/usr/bin/env python3
"""w3a_cells.py — emit the wave-W3A DB-verbatim TASM cells
(O34*/O38* sets) + reconcile the per-ord censuses against
decomp/target/segments-manifest.json.

Ticket 002-wave-w3a (org run 20261024-0109).  Tiles MAIN16 ords
34 (gid 0x1108, 7,659 B) and 38 (gid 0x1128, 6,947 B) into seam-at-
fn-boundary DB-verbatim cells in the house style (w2a_cells.py/
w2d_cells.py conventions: ASCII-only, ';' rows, 0-prefixed hex, 14-B
DB rows, per-row parked-fixup annotations, WORD SEGDEFs at even
starts, BYTE SEGDEFs at odd starts).  Every fixup is PARKED RAW (the
L9/G2 standing classes).

ORD-34: internal-only census (287 records, zero imports, zero alg3)
— but the segment is the in=1,444 INBOUND HUB (the loop's largest).
Per the landed-EMITTED law (W2a §3, the O10_14DF/O5_0000/O7_12DC
precedents) PUBLICs are minted for the LIVE EMITTED demand only:
five names are EXTRN-demanded by landed cells today —
@Op34_0e42$qnv, @Op34_0f3c$qnv, @Op34_0fa8$qnv, @Op34_1486$qnv
(called from the landed ord-22/ord-5/ord-43 O-cells and the landed
ord-24 T-cells) and @Op34_1a28$qnvt1 (called from the landed seg-1
spine cell TU1724 @0x183b/0x1853).  All five bind today to the inert
EXT27A/EXT27AV scaffold publics; the landing MINTS the real
offset-pinned PUBLICs at those exact offsets (all five asserted on
fn starts); the five scaffold trios retire at wiring (EXT27AV link-A
round; EXT27A is link-B-only and stays).  The other ~1,439 inbound
records are parked-debt / not-yet-landed sources — G2 ledger, zero
demand today.

ORD-38: internal-only census (347 records, zero imports, zero alg3),
ALL-PARKED, zero mints — the EXTRN sweep asserts ZERO @Op38_* demand
rows exist in any landed cell (the T-cell mentions of @Op38_* are
parked-debt annotations, not EXTRNs).

PUBLIC surface: the ord-34 mints ONLY.  Alignment chain: every seam
sits on a fn boundary; even seams declare WORD, odd seams BYTE (the
boot-proven ord-24 pattern).  Both totals are ODD (7,659 / 6,947) so
both LAST cells are BYTE at odd seams — no end pad.  Chain
simulation asserts zero alignment pads.

Output: decomp/skel27/O34_XXXX.ASM / O38_XXXX.ASM.
Gate:   obj_gate.py --asm per ord (run separately; commands printed).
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
TICKET = "002-wave-w3a"
RUN = "20261024-0109"
LANE = "WaveW3a"

# landed MAIN16 ordinals at session-32 close (the 24 byte-equal + the
# ord-1 real spine + the wired ord-48 compiled band) — the
# live-record surface for the demand census.  The W2D/W2E six
# (32/7/52/19/49/6) wire this same session but their cells are
# ALL-PARKED — zero emitted cross-seg demand either way; the EXTRN
# sweep below covers every skel27 cell regardless of wired state.
LANDED = {1, 2, 3, 5, 9, 10, 16, 22, 23, 24, 25, 26, 27, 28, 31, 36,
          39, 41, 43, 45, 46, 48, 54, 55, 56, 57}

# (start, end, fname, blurb) — seams at fn boundaries (fn starts or
# fn-end run starts); even seams -> WORD segdef, odd seams -> BYTE.
SEGMENTS = {
    34: {
        "segname": "SEG34C",
        "stubfile": "SEG27B.ASM",
        "mints": {
            "@Op34_0e42$qnv": 0x0E42,
            "@Op34_0f3c$qnv": 0x0F3C,
            "@Op34_0fa8$qnv": 0x0FA8,
            "@Op34_1486$qnv": 0x1486,
            "@Op34_1a28$qnvt1": 0x1A28,
        },
        "mint_note": [
            "; MINTS (the landed-EMITTED law; the O10_14DF/O5_0000/",
            "; O7_12DC precedents): landed cells carry 69 real CALL FAR",
            "; PTR rows into this segment -- @Op34_0e42$qnv EXTRN'd x7",
            "; (O5_0000, O22_0000, O43_0000 + the ord-24 T-cells),",
            "; @Op34_0f3c$qnv x9, @Op34_0fa8$qnv x7, @Op34_1486$qnv x8,",
            "; and @Op34_1a28$qnvt1 x1 (seg-1 spine TU1724 @0x183b/",
            "; 0x1853).  All five bind today to the inert EXT27A/",
            "; EXT27AV scaffold publics; the landing MINTS the real",
            "; offset-pinned PUBLICs at those exact offsets (exact",
            "; scaffold spellings; all five fn starts, generator-",
            "; asserted); the five scaffold trios retire at wiring",
            "; (EXT27AV.ASM link-A round, name-matched; EXT27A stays",
            "; link-B-only) -- duplicate-public fatal otherwise.  The",
            "; other 1,288 cross-segment inbound records (of 1,357;",
            "; 69 live-emitted, 365 parked at source) are parked-debt",
            "; / not-yet-landed (G2 ledger, zero demand today).",
        ],
        "cells": [
            (0x0000, 0x025C),
            (0x025C, 0x0491),
            (0x0491, 0x0667),
            (0x0667, 0x08A3),
            (0x08A3, 0x0ACD),
            (0x0ACD, 0x0D00),
            (0x0D00, 0x0F3C),
            (0x0F3C, 0x10E3),
            (0x10E3, 0x12CC),
            (0x12CC, 0x14FA),
            (0x14FA, 0x1725),
            (0x1725, 0x1907),
            (0x1907, 0x1BEB),
            (0x1BEB, 0x1DEB),
        ],
    },
    38: {
        "segname": "SEG38C",
        "stubfile": "SEG27B.ASM",
        "mints": {},
        "mint_note": [],
        "cells": [
            (0x0000, 0x0235),
            (0x0235, 0x0466),
            (0x0466, 0x068F),
            (0x068F, 0x088F),
            (0x088F, 0x0AC5),
            (0x0AC5, 0x0CC1),
            (0x0CC1, 0x0EFC),
            (0x0EFC, 0x114D),
            (0x114D, 0x1345),
            (0x1345, 0x1552),
            (0x1552, 0x1786),
            (0x1786, 0x1901),
            (0x1901, 0x1B23),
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
        body = " + ".join(
            (f"fn [0x{a:04x},0x{b:04x})" if b - a >= 0x30
             else f"fn [0x{a:04x},0x{b:04x})")
            for a, b in inside)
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
        # errors=replace: a few long-booted seg-1/ord-26/ord-50 cells
        # carry UTF-8 section-sign bytes inside comment text (pre-
        # existing, accepted state); the ASCII law governs NEW lane
        # output, verified separately by the LC_ALL=C sweep.
        for line in open(f"{OUTDIR}/{fn}", encoding="ascii",
                         errors="replace"):
            m = pat.match(line)
            if m:
                out.setdefault(m.group(1), []).append(fn)
    return out


def emit_cell(seg, recs, lo, hi, fname, blurb, segname, stubfile, ordn,
              total, gid, md5, publics, mint_note):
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
    a("; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/"
      "W2E groups (all")
    a("; between the last wave group and T50TRIO.OBJ); LINK A ONLY; "
      f"{stubfile}'s")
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
    for ordn in (34, 38):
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
        if last_align != "BYTE" and total % 2:
            print("    LAW FAIL: odd total needs a BYTE last cell")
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
    out = "decomp/target/w3a-manifest.json"
    with open(out, "w") as f:
        json.dump(ledger, f, indent=1)
    print("== wrote", out)
    return rc


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
