#!/usr/bin/env python3
"""w2e_cells.py — emit the wave-W2E DB-verbatim TASM cells
(O19*/O49*/O6* sets) + reconcile the per-ord censuses against
decomp/target/segments-manifest.json.

Ticket 003-wave-w2e (org run 20261024-0025).  Tiles MAIN16 ords
19 (gid 0x1090, 6,169 B), 49 (gid 0x1180, 6,810 B) and 6 (gid 0x1028,
7,219 B) — cost ranks 18/19/20, Σ 20,198 B — into seam-at-fn-boundary
DB-verbatim cells in the house style (w2c_cells.py conventions:
ASCII-only, ';' rows, 0-prefixed hex, 14-B DB rows, per-row
parked-fixup annotations, WORD SEGDEFs at even starts, BYTE SEGDEFs at
odd starts).  Every fixup is PARKED RAW (the L9/G2 standing classes).

ALL THREE SEGMENTS ARE INTERNAL-ONLY (zero imports, zero alg3:
census 386/344/316 records, imp_ord=imp_nam=0, alg3_st5=0) — the
simplest parking case, identical to the W2C ord-9 form.

PUBLIC surface: EMPTY (the ord-41/W2C form).  The landed-source
inbound census at session-32 close (LANDED = ord 1 spine + the 19
byte-equal ords + the ord-48 cutover) is ZERO records into ord 19 and
ord 49, and 5 records into ord 6 (O16_0000.ASM @0x0117 -> (6,0x1beb);
O36_0000.ASM @0x049d/0x04d7/0x0511 -> (6,0x1749), raw ff ff 00 00
placeholder pairs — the W1A providerless-DEBT form; O41_0522.ASM
@0x056d -> (6,0x175f)) — every site parked-debt on the source side,
zero EXTRN demand anywhere in the wired tree (grepped decomp/skel27
*.ASM + every wired .CPP; the only Op6_/Op19_/Op49_ reference in src2
is LW2200.CPP, a CMPWIN4 viability-rig TU that is NOT in the S27CUT
link), so nothing mints and no EXT27 scaffold row retires.  The full
cross-ordinal demand map (incl. not-yet-landed sources: ord 19 <- 6/8/
12/25/32/42/44; ord 49 <- 8/9/12/25/30/40/42/44/50; ord 6 <- 7/8/12/
13/14/18/19/20/23/25/32/40/51) lives in segments-manifest.json
(`inbound.srcs`) — future waves mint/rebind under the landed-EMITTED
law as their source cells land.

Alignment chain: every seam sits on a fn boundary (census6.fn_index);
even seams declare WORD, odd seams BYTE (the boot-proven ord-24/ord-41
pattern).  Each segment's LAST cell is BYTE (odd seam 0x189f/0x17f5/
0x1947) so a segment's odd total end is never padded: ord 6 totals
7,219 (odd) and ord 19 totals 6,169 (odd) must wire at exactly those
lengths; ord 49 totals 6,810 (even) with the same BYTE-tail convention
(the W2C ord-45 form).  Chain simulation asserts zero alignment pads.
Stub risk note for the composer: ords 24/41 are the boot-proven
odd-total WORD-stub precedents; if the composition boot shows +1 on
SEG06C/SEG19C the named residual lever is the SEG27A.ASM stub SEGDEF
WORD->BYTE flip (the ord-2 precedent), one line each.

Output: decomp/skel27/O19_XXXX.ASM / O49_XXXX.ASM / O6_XXXX.ASM.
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
TICKET = "003-wave-w2e"
RUN = "20261024-0025"
LANE = "WaveW2e"

# landed MAIN16 ordinals at session-31 close, 00:24 boot (19 byte-equal
# + the ord-1 real spine + the ord-48 compiled cutover) — the
# live-record surface
LANDED = {1, 3, 5, 10, 16, 22, 24, 26, 27, 28, 31, 36, 39, 41, 43,
          46, 48, 54, 55, 56, 57}

# (start, end, fname, blurb) — seams at fn boundaries (fn starts or
# fn-end run starts); even seams -> WORD segdef, odd seams -> BYTE.
# No publics: the wave mints NOTHING (empty landed EMITTED demand).
SEGMENTS = {
    19: {
        "segname": "SEG19C",
        "stubfile": "SEG27A.ASM",
        "cells": [
            (0x0000, 0x025C, "O19_0000.ASM",
             "head run [0x0000,0x0048) + fns [0x0048,0x00de)/"
             "[0x011a,0x019d)/[0x01d9,0x025c) + runs"),
            (0x025C, 0x04FF, "O19_025C.ASM",
             "the 4-fn chain [0x025c..0x04ff) (025c/0322/038f/04d1)"),
            (0x04FF, 0x074F, "O19_04FF.ASM",
             "fn [0x04ff,0x05a7) + run [0x05a7,0x05c3) + fn "
             "[0x05c3,0x0657) + run [0x0657,0x074f)"),
            (0x074F, 0x0928, "O19_074F.ASM",
             "the 7-fn chain [0x074f..0x0928) (074f/0780/07da/07ef/"
             "085b/089c + runs)"),
            (0x0928, 0x0B01, "O19_0928.ASM",
             "run [0x0928,0x0970) + fns [0x0970,0x0a06)/"
             "[0x0a42,0x0ac5) + runs [0x0a06,0x0a42)/[0x0ac5,0x0b01)"),
            (0x0B01, 0x0C6E, "O19_0B01.ASM",
             "the 3-fn chain [0x0b01..0x0c6e) (0b01/0b84/0c06)"),
            (0x0C6E, 0x0E56, "O19_0C6E.ASM",
             "run [0x0c6e,0x0ce2) + fn [0x0ce2,0x0e1f) + run "
             "[0x0e1f,0x0e56)"),
            (0x0E56, 0x103C, "O19_0E56.ASM",
             "fn [0x0e56,0x0f0d) + run [0x0f0d,0x0f55) + fn "
             "[0x0f55,0x103c)"),
            (0x103C, 0x1219, "O19_103C.ASM",
             "the 5-fn chain [0x103c..0x1219) (103c/1073/10cc/1102/"
             "111a)"),
            (0x1219, 0x139A, "O19_1219.ASM",
             "fn [0x1219,0x1247) + run [0x1247,0x1304) + fn "
             "[0x1304,0x139a)"),
            (0x139A, 0x1603, "O19_139A.ASM",
             "run [0x139a,0x13d6) + fns [0x13d6,0x1459)/"
             "[0x1495,0x1518)/[0x1518,0x1596)/[0x1596,0x1603) + run"),
            (0x1603, 0x17F5, "O19_1603.ASM",
             "the 9-fn band [0x1603..0x17f5) (1603/162a/167c/16d7/"
             "1739/1777/1795/17b3/17d4)"),
            (0x17F5, 0x1819, "O19_17F5.ASM",
             "the 36-B tail run [0x17f5,0x1819) - BYTE, no end pad "
             "(segment total 6169 odd)"),
        ],
    },
    49: {
        "segname": "SEG49C",
        "stubfile": "SEG27B.ASM",
        "cells": [
            (0x0000, 0x025C, "O49_0000.ASM",
             "head run [0x0000,0x0048) + fns [0x0048,0x00de)/"
             "[0x011a,0x019d)/[0x01d9,0x025c) + runs"),
            (0x025C, 0x047B, "O49_025C.ASM",
             "run [0x025c,0x0280) + the 335-B fn [0x0280,0x03cf) + "
             "run [0x03cf,0x041c) + fns [0x041c,0x0446)/[0x0446,0x047b)"),
            (0x047B, 0x0608, "O49_047B.ASM",
             "fns [0x047b,0x04e6) (047b/04e6)/[0x04e6,0x052a) + "
             "run [0x052a,0x0572) + fn [0x0572,0x0608)"),
            (0x0608, 0x0786, "O49_0608.ASM",
             "fn [0x0608,0x0644) + run [0x0644,0x06c7) + fns "
             "[0x0703,0x0786) + run"),
            (0x0786, 0x0957, "O49_0786.ASM",
             "the 465-B fn [0x0786,0x0957)"),
            (0x0957, 0x0A4D, "O49_0957.ASM",
             "the 246-B fn [0x0957,0x0a4d)"),
            (0x0A4D, 0x0F6C, "O49_0A4D.ASM",
             "the 1311-B fn [0x0a4d,0x0f6c) - the segment's biggest "
             "body"),
            (0x0F6C, 0x1094, "O49_0F6C.ASM",
             "the 6-fn stub band [0x0f6c..0x1034) (0f6c/0f81/0f9c/"
             "0fc8/0ffc/101c) + run [0x1034,0x1094)"),
            (0x1094, 0x11E9, "O49_1094.ASM",
             "fn [0x1094,0x112a) + run [0x112a,0x1166) + fn "
             "[0x1166,0x11e9)"),
            (0x11E9, 0x132A, "O49_11E9.ASM",
             "run [0x11e9,0x1225) + fns [0x1225,0x12a8)/"
             "[0x12a8,0x132a)"),
            (0x132A, 0x150A, "O49_132A.ASM",
             "fn [0x132a,0x1392) + run [0x1392,0x13b6) + fn "
             "[0x13b6,0x146e) + run [0x146e,0x150a)"),
            (0x150A, 0x1919, "O49_150A.ASM",
             "the 487-B fn [0x150a,0x16f1) + fn [0x16f1,0x1709) + run "
             "[0x1709,0x1751) + fns [0x1751,0x183b)/[0x183b,0x188f)/"
             "[0x188f,0x1919)"),
            (0x1919, 0x1A9A, "O49_1919.ASM",
             "fn [0x1919,0x1947) + the 339-B tail run [0x1947,0x1a9a) "
             "- BYTE tail, segment total 6810 even"),
        ],
    },
    6: {
        "segname": "SEG06C",
        "stubfile": "SEG27A.ASM",
        "cells": [
            (0x0000, 0x025C, "O6_0000.ASM",
             "head run [0x0000,0x0048) + fns [0x0048,0x00de)/"
             "[0x011a,0x019d)/[0x01d9,0x025c) + runs"),
            (0x025C, 0x0498, "O6_025C.ASM",
             "fn [0x025c,0x02d5) + run [0x02d5,0x0317) + fn "
             "[0x0317,0x0438) + run [0x0438,0x0498)"),
            (0x0498, 0x0726, "O6_0498.ASM",
             "the 6-fn chain [0x0498..0x070a) (0498/05a0/0602/063c/"
             "06c4) + run [0x070a,0x0726)"),
            (0x0726, 0x09CB, "O6_0726.ASM",
             "fn [0x0726,0x0748) + run [0x0748,0x07cd) + fn "
             "[0x07cd,0x0806) + run [0x0806,0x090a) + fns "
             "[0x090a,0x09cb)"),
            (0x09CB, 0x0B7C, "O6_09CB.ASM",
             "fns [0x09cb,0x0a4f)/[0x0a4f,0x0b04)/[0x0b04,0x0b3a) + "
             "run [0x0b3a,0x0b7c)"),
            (0x0B7C, 0x0DCB, "O6_0B7C.ASM",
             "fn [0x0b7c,0x0c7a) + run [0x0c7a,0x0cbc) + fn "
             "[0x0cbc,0x0dcb)"),
            (0x0DCB, 0x1005, "O6_0DCB.ASM",
             "fns [0x0dcb,0x0e3e)/[0x0e3e,0x0e97)/[0x0e97,0x0fdd)/"
             "[0x0fdd,0x1005)"),
            (0x1005, 0x1207, "O6_1005.ASM",
             "the 486-B fn [0x1005,0x11eb) + run [0x11eb,0x1207)"),
            (0x1207, 0x1477, "O6_1207.ASM",
             "fn [0x1207,0x1229) + run [0x1229,0x1280) + fns "
             "[0x1280,0x132c)/[0x132c,0x1477)"),
            (0x1477, 0x16A8, "O6_1477.ASM",
             "the 5-fn chain [0x1477..0x16a8) (1477/14fa/155f/15fe/"
             "1626)"),
            (0x16A8, 0x189F, "O6_16A8.ASM",
             "fn [0x16a8,0x1726) + run [0x1726,0x17e5) + fn "
             "[0x17e5,0x182a) + run [0x182a,0x185a) + fn "
             "[0x185a,0x189f)"),
            (0x189F, 0x1C33, "O6_189F.ASM",
             "the 916-B tail run [0x189f,0x1c33) - BYTE, no end pad "
             "(segment total 7219 odd)"),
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
    a("; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D "
      "groups (all between")
    a("; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); "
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
    for ordn in (19, 49, 6):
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
              f"{TARGET} --ordinal {ordn} --segname {segname} " +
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
                         "st": r["stn"], "t2": f"0x{r['t2']:04x}",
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
    out = "decomp/target/w2e-manifest.json"
    with open(out, "w") as f:
        json.dump(ledger, f, indent=1)
    print("== wrote", out)
    return rc


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
