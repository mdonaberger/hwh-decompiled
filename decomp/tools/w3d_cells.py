#!/usr/bin/env python3
"""w3d_cells.py — emit the wave-W3D DB-verbatim TASM cells
(O30*/O14*/O47* sets) + reconcile the per-ord censuses against
decomp/target/segments-manifest.json.

Ticket 003-wave-w3c (org run 20261024-0207, lane WaveW3c).  The taken
set = wave-lane ranks 30-32 = MAIN16 ords 30 (gid 0x10e8, 7,351 B,
frozen cost_rank 34), 14 (gid 0x1068, 7,953 B, cost_rank 37), 47 (gid
0x1170, 8,698 B, cost_rank 36) — Σ 24,002 B — the next three after
002-ord48-w3a's ranks 27-29 {13, 53, 18} (wave-W3C) and WaveW3a/
WaveW3b's {38,34} (W3A) / {33,20,21} (W3B).  Manifest namespace is
w3d-* per the alphabetical==composition-order law agreed with the
wave-W3C lane this session (w3a=ranks 21-23, w3b=24-26, w3c=27-29,
w3d=30-32).  Disjoint namespaces O30_*/O14_*/O47_*, w3d-*.

Tiles each ord into seam-at-fn-boundary DB-verbatim cells in the house
style (w3a_cells.py conventions: ASCII-only, ';' rows, 0-prefixed hex,
14-B DB rows, per-row parked-fixup annotations, WORD SEGDEFs at even
starts, BYTE SEGDEFs at odd starts; ALL tails BYTE — the uniform
five-wave convention).  Every fixup is PARKED RAW (the L9/G2 standing
classes).

ORD-14: internal-only census (430 records, zero imports, zero alg3)
— and ONE mint under the landed-EMITTED law: @Op14_02d3$qnv @0x02d3.
The wired ord-31 cell T0995EB3.ASM (S27CUT-A.RSP line 47) carries the
live `EXTRN @Op14_02d3$qnv:FAR` + 5 EMITTED `CALL FAR PTR` rows
(0x09d1/0x0a13/0x0a55/0x0a97/0x0ad9); the name binds today to the
inert EXT27AV (link-A) / EXT27A (link-B) scaffold publics; the landing
MINTS the real offset-pinned PUBLIC at 0x02d3 (a census6 fn start,
[0x02d3,0x032b)) and the EXT27AV trio retires at wiring (name-matched;
EXT27A stays link-B-only).  Landed st3 provider: ord 31 (by-tgt 14:7
in its census).

ORD-30 / ORD-47: zero mints — the EXTRN sweep asserts ZERO @Op30_ /
@Op47_ demand rows in any non-EXT27 cell (the T-cell mentions of
@Op47_* are parked-debt annotations, not EXTRNs).

PUBLIC surface: the ord-14 mint ONLY.  Alignment chains: every seam
sits on a fn boundary; even seams declare WORD, odd seams BYTE (the
boot-proven ord-24 pattern); ALL totals close with a BYTE last cell
(ord 30/14 odd totals, ord 47 even total — the W2C ord-45 convention).
Chain simulation asserts zero alignment pads.

Output: decomp/skel27/O30_XXXX.ASM / O14_XXXX.ASM / O47_XXXX.ASM.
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
TICKET = "003-wave-w3c"
RUN = "20261024-0207"
LANE = "WaveW3c"

# landed MAIN16 ords at session-34 open (the 02:05 boot: ords
# 6/7/19/20/21/32/33/34/38/49/52 went LIVE + BYTE-EQUAL = 32/57; plus
# the ord-1 real spine + the wired ord-48 compiled band) — the
# live-record surface for the demand census.
LANDED = {1, 2, 3, 5, 6, 7, 9, 10, 16, 19, 20, 21, 22, 23, 24, 25, 26,
          27, 28, 31, 32, 33, 34, 36, 38, 39, 41, 43, 45, 46, 48, 49,
          52, 54, 55, 56, 57}

# (start, end) — seams at fn boundaries (fn starts or fn-end run
# starts; census6-asserted); even seams -> WORD segdef, odd -> BYTE;
# every total closes BYTE (odd last seam).
SEGMENTS = {
    30: {
        "segname": "SEG30C",
        "stubfile": "SEG27B.ASM",
        "mints": {},
        "mint_note": [],
        "cells": [
            (0x0000, 0x025C),
            (0x025C, 0x0527),
            (0x0527, 0x0739),
            (0x0739, 0x09C2),
            (0x09C2, 0x0C3A),
            (0x0C3A, 0x0EDA),
            (0x0EDA, 0x10EB),
            (0x10EB, 0x136F),
            (0x136F, 0x1629),
            (0x1629, 0x18BA),
            (0x18BA, 0x1A4B),
            (0x1A4B, 0x1CB7),
        ],
    },
    14: {
        "segname": "SEG14C",
        "stubfile": "SEG27A.ASM",
        "mints": {
            "@Op14_02d3$qnv": 0x02D3,
        },
        "mint_note": [
            "; MINT (the landed-EMITTED law; the @Op34_*/O10_14DF/",
            "; O5_0000 precedents): the wired ord-31 cell T0995EB3.ASM",
            "; (S27CUT-A.RSP) carries the live `EXTRN @Op14_02d3$qnv:",
            "; FAR` + 5 EMITTED CALL FAR PTR rows (0x09d1 0x0a13 0x0a55",
            "; 0x0a97 0x0ad9).  The name binds today to the inert",
            "; EXT27AV/EXT27A scaffold public; the landing MINTS the",
            "; real offset-pinned PUBLIC at 0x02d3 (exact scaffold",
            "; spelling; a census6 fn start [0x02d3,0x032b), generator-",
            "; asserted; landed st3 provider = ord 31).  The EXT27AV",
            "; trio (PUBLIC/label/DB, lines ~293-295 as of this",
            "; writing) retires at wiring, name-matched, atomic --",
            "; duplicate-public fatal otherwise.  EXT27A carries the",
            "; identical trio but is LINK-B-ONLY -- stays untouched",
            "; (the W3A law); its retirement joins any future link-B",
            "; re-ticket round.",
        ],
        "cells": [
            (0x0000, 0x0219),
            (0x0219, 0x0402),
            (0x0402, 0x05E7),
            (0x05E7, 0x07D7),
            (0x07D7, 0x09C2),
            (0x09C2, 0x0BC7),
            (0x0BC7, 0x0DFC),
            (0x0DFC, 0x10B1),
            (0x10B1, 0x1462),
            (0x1462, 0x1697),
            (0x1697, 0x1887),
            (0x1887, 0x1A67),
            (0x1A67, 0x1C48),
            (0x1C48, 0x1E5D),
            (0x1E5D, 0x1F11),
        ],
    },
    47: {
        "segname": "SEG47C",
        "stubfile": "SEG27B.ASM",
        "mints": {},
        "mint_note": [],
        "cells": [
            (0x0000, 0x025C),
            (0x025C, 0x04F9),
            (0x04F9, 0x082C),
            (0x082C, 0x0A60),
            (0x0A60, 0x0D16),
            (0x0D16, 0x0F0B),
            (0x0F0B, 0x10EE),
            (0x10EE, 0x12E0),
            (0x12E0, 0x14CA),
            (0x14CA, 0x1838),
            (0x1838, 0x1AA7),
            (0x1AA7, 0x1C97),
            (0x1C97, 0x1E55),
            (0x1E55, 0x21FA),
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
    a("; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group "
      "(uniform cost-rank")
    a("; order; both after the W3A/W3B/W2 groups - all between the "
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
    out = "decomp/target/w3d-manifest.json"
    with open(out, "w") as f:
        json.dump(ledger, f, indent=1)
    print("== wrote", out)
    return rc


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
