#!/usr/bin/env python3
"""w3c_cells.py — emit the wave-W3C DB-verbatim TASM cells
(O13*/O53*/O18* sets) + reconcile the per-ord censuses against
decomp/target/segments-manifest.json.

Ticket 002-ord48-w3a (org run 20261024-0207).  Tiles MAIN16 ords
13 (gid 0x1060, 7,355 B), 53 (gid 0x11a0, 7,383 B) and 18
(gid 0x1088, 7,962 B) — wave-lane ranks 27/28/29 (frozen-table
cost_rank 29/30/32), Σ 22,700 B — into seam-at-fn-boundary
DB-verbatim cells in the house style (w3b_cells.py conventions:
ASCII-only, ';' rows, 0-prefixed hex, 14-B DB rows, per-row parked-
fixup annotations, WORD SEGDEFs at even starts, BYTE SEGDEFs at odd
starts).  Every fixup is PARKED RAW (the L9/G2 standing classes).

ALL THREE SEGMENTS ARE INTERNAL-ONLY (zero imports, zero alg3:
census 392/402/387 records, imp_ord=imp_nam=0, alg3_st5=0).

ORD-53 SPECIAL: THE SEG53C PARKING LOT VACATE.  Unlike W3B's clean
stub-only segments, SEG53C currently renders 1,916 B from TEN
contributors (the 20261023-1902 ord-1 vacate's parking lot):
SEG27B's stub byte + SKELD53C.OBJ (14 B; ___LockDLL) + EXT27AV.OBJ
(97 B; the link-A-only carrier twin, 57 inert thunks + the front-end
publics) + EXT27AM.OBJ (174 B; the ord-1-band mint carrier) +
EXIT.OBJ 211 + IOERROR.OBJ 90 + PERROR.OBJ 151 + PUTC.OBJ 1042 +
SETARGV0.OBJ 110 + SUBALLOC.OBJ 21.  The landing vacates ALL TEN
(see w3c-manifest.md §1).  Surviving-demand census (omfrec walk of
all 439 staged OBJs, 1-based extidx fixup match): exactly FIVE
publics defined ONLY by the vacating set are fixup-referenced by
surviving modules — @Op1_0f26$qnv (S2RELAY ×2), @Op1_47c9$qnv
(S2RELAY ×3), @Op1_47eb$qnv (S2APDSP ×2, S2OPMVE ×1), _Ord12Pair
(O48F3N ×1 — the H2 far-call operand), __errorExitBox (H_CHKSTK ×1).
ALL FIVE render as load-time relocations (the boot images already
carry the ff ff 00 00 placeholder form for every one of them), so
their definitions are NOT needed for image parity — only for the
link.  TLINK 7.1 tolerance proof: __CG_QUIET is defined NOWHERE yet
fixup-referenced by EXIT.OBJ (1 pointer32) and every boot links
(32/57).  After the vacate the expected unresolved set grows
{__CG_QUIET} -> {__CG_QUIET, @Op1_0f26$qnv, @Op1_47c9$qnv,
@Op1_47eb$qnv, _Ord12Pair, __errorExitBox} (6 names, all the
__CG_QUIET class; the NE-reloc target deltas are G2 record debt per
L9).  The endgame re-binds: the three @Op1_* names onto O1-cell
publics at 0x0f26/0x47c9/0x47eb (ord-1 lane), _Ord12Pair onto O12
cells at (12,0x1c58) when ord-12 authors (its provider seg12:0x1c58
is currently an empty stub segment), __errorExitBox onto its seg-1
provider — none blocks this wave.

PUBLIC surface: EMPTY for all three segments (zero fixup-referenced
inbound demand from surviving modules — the census above; the W3B
landed-EMITTED law covers the parked-raw inbound).  Alignment chain:
every seam sits on a census6 fn boundary; even seams declare WORD,
odd seams BYTE.  Ords 13/53 total odd (7,355/7,383) and close BYTE
at the odd seams 0x1cbb / 0x19b9; ord 18 totals even (7,962) and
closes WORD at the even seam 0x1e06 (the odd-total law only forces
BYTE on odd totals).  Chain simulation asserts zero alignment pads.

Cell blurbs are GENERATED from the census6 fn spans (deterministic).

Output: decomp/skel27/O13_XXXX.ASM / O53_XXXX.ASM / O18_XXXX.ASM.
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
TICKET = "002-ord48-w3a"
RUN = "20261024-0207"
LANE = "Ord48W3a"

# landed MAIN16 ordinals at the 02:05 boot (session-33 close):
# 32 byte-equal, tool-derived (fixup-masked 0-diff walk of ALL 57
# segments, iso_extract vs .vm/work/SKEL27 products)
LANDED = {2, 3, 5, 6, 7, 9, 10, 16, 19, 22, 23, 24, 25, 26, 27, 28,
          31, 32, 34, 36, 38, 39, 41, 43, 45, 46, 49, 52, 54, 55, 56,
          57}

# (start, end, fname) — seams at fn boundaries (census6 spans +
# the head-run start 0); even seams -> WORD segdef, odd seams -> BYTE.
SEGMENTS = {
    13: {
        "segname": "SEG13C",
        "stubfile": "SEG27A.ASM",
        "cells": [
            (0x0000, 0x023E, "O13_0000.ASM"),
            (0x023E, 0x046C, "O13_023E.ASM"),
            (0x046C, 0x06AA, "O13_046C.ASM"),
            (0x06AA, 0x0940, "O13_06AA.ASM"),
            (0x0940, 0x0B87, "O13_0940.ASM"),
            (0x0B87, 0x0DD0, "O13_0B87.ASM"),
            (0x0DD0, 0x1015, "O13_0DD0.ASM"),
            (0x1015, 0x1259, "O13_1015.ASM"),
            (0x1259, 0x1483, "O13_1259.ASM"),
            (0x1483, 0x16BE, "O13_1483.ASM"),
            (0x16BE, 0x18F8, "O13_16BE.ASM"),
            (0x18F8, 0x1B3B, "O13_18F8.ASM"),
            (0x1B3B, 0x1CBB, "O13_1B3B.ASM"),
        ],
    },
    53: {
        "segname": "SEG53C",
        "stubfile": "SEG27B.ASM",
        "cells": [
            (0x0000, 0x025C, "O53_0000.ASM"),
            (0x025C, 0x04D4, "O53_025C.ASM"),
            (0x04D4, 0x06FB, "O53_04D4.ASM"),
            (0x06FB, 0x0A00, "O53_06FB.ASM"),
            (0x0A00, 0x0CB2, "O53_0A00.ASM"),
            (0x0CB2, 0x10A5, "O53_0CB2.ASM"),
            (0x10A5, 0x13C0, "O53_10A5.ASM"),
            (0x13C0, 0x1732, "O53_13C0.ASM"),
            (0x1732, 0x19B9, "O53_1732.ASM"),
            (0x19B9, 0x1CD7, "O53_19B9.ASM"),
        ],
    },
    18: {
        "segname": "SEG18C",
        "stubfile": "SEG27A.ASM",
        "cells": [
            (0x0000, 0x028E, "O18_0000.ASM"),
            (0x028E, 0x04C2, "O18_028E.ASM"),
            (0x04C2, 0x070C, "O18_04C2.ASM"),
            (0x070C, 0x0957, "O18_070C.ASM"),
            (0x0957, 0x0CC5, "O18_0957.ASM"),
            (0x0CC5, 0x0F01, "O18_0CC5.ASM"),
            (0x0F01, 0x1162, "O18_0F01.ASM"),
            (0x1162, 0x138F, "O18_1162.ASM"),
            (0x138F, 0x1721, "O18_138F.ASM"),
            (0x1721, 0x1948, "O18_1721.ASM"),
            (0x1948, 0x1BDE, "O18_1948.ASM"),
            (0x1BDE, 0x1E06, "O18_1BDE.ASM"),
            (0x1E06, 0x1F1A, "O18_1E06.ASM"),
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
    if ordn == 53:
        a("; WIRING (documented, NOT applied - CEO routes): TASM /ml "
          "/t; SEG53C block in")
        a("; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B "
          "group (uniform")
        a("; cost-rank order; both after the W3A/W2 groups - all "
          "between the wave-W1B")
        a(f"; block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; "
          f"{stubfile}'s SEG53C")
        a("; stub byte retires AND THE SEG53C PARKING LOT VACATES "
          "(see w3c-manifest.md")
        a("; SS1: SKELD53C/EXT27AV/EXT27AM/EXIT/IOERROR/PERROR/PUTC/"
          "SETARGV0/SUBALLOC")
        a("; rows drop from the link; the five carrier publics join "
          "the documented")
        a("; unresolved set - see w3c-manifest.md SS1/SS3).")
    else:
        a("; WIRING (documented, NOT applied - CEO routes): TASM /ml "
          f"/t; {segname} block in")
        a("; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B "
          "group (uniform cost-rank")
        a("; order; both after the W3A/W2 groups - all between the "
          "wave-W1B block at")
        a(f"; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; "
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
    for ordn in (13, 53, 18):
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
        for lo, hi, fname in spec["cells"]:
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
    out = "decomp/target/w3c-manifest.json"
    with open(out, "w") as f:
        json.dump(ledger, f, indent=1)
    print("== wrote", out)
    return rc


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
