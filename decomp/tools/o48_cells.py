#!/usr/bin/env python3
"""o48_cells.py — emit the ord-48 DB-verbatim TASM cells (O48* set).

Ticket 004-ord48 (org run 20261023-1902).  Tiles MAIN16 ord-48
(gid 0x1178, 7,666 B) into 11 all-even-seam DB-verbatim cells in the
house style (T000048/T025C575 conventions: ASCII-only, ';' comments,
0-prefixed hex literals, WORD SEGDEFs at the even starts, 14-B DB rows,
per-row parked-fixup annotations).  Every fixup is PARKED RAW (the
L9/G2 standing classes; the 20 alg3 WIN87EM sites ride shape-true
9b / 90 9b bytes pending the BCC -f cutover kit).

Output: decomp/skel27/O48_XXXX.ASM  (8.3-safe names).
Gate:   obj_gate.py --asm per cell (run by --gate).
"""
import json
import struct
import sys

sys.path.insert(0, "/".join(__file__.split("/")[:-1]))
from fixdiff import load_ne

TARGET = "iso_extract/MAIN16.DLL"
ORD = 48
SEGNAME = "SEG48C"
OUTDIR = "decomp/skel27"

# (start, end, label, blurb) — all seams EVEN (WORD SEGDEF everywhere;
# the odd-start BYTE-SEGDEF law never engages this segment)
CELLS = [
    (0x0000, 0x025C, "O48_0000.ASM", "the Z-trio twin zone (GA48T twin: "
     "MODULE-BLK + BLK60 runs + trio fns 0-2, reg args ax=ord48:0x0000, "
     "bx=0x002a/0x0104/0x01c3)"),
    (0x025C, 0x0308, "O48_025C.ASM", "fn3 ctor TRUE 172 B (new(0x2f) + "
     "Ord12Pair + vt set + FP field-clear continuation; 3 alg3 sites; "
     "BCC cutover target O48F3N)"),
    (0x0308, 0x0624, "O48_0308.ASM", "fns 4-8: dtor + setter + the 412-B "
     "cs-jump player (cs-jump table [0x0564,0x056e)) + setplay8 "
     "[RE-TIRED 20261024, ticket 001-converge32: the TRUE span "
     "t[0x308,0x624) is restored (the compose31 mis-fit re-cut "
     "t[0x30a,0x626) reverted). LINK LAW: valid only when the linked "
     "O48F3N' renders 172 B even (no pad); with the staged 173+pad TU "
     "this tile does NOT close (sums -18, _O48Vt shifts 0x9c2->0x9b0) - "
     "land the BCC convergence before booting]"),
    (0x0624, 0x080E, "O48_0624.ASM", "fn9 THE TWEEN fpu14 490 B (17 alg3 "
     "sites; sqrt/F_FTOL@/seg12-ptr/self-fixups; BCC cutover target "
     "O48TW9N)"),
    (0x080E, 0x09C2, "O48_080E.ASM", "fns 10-11: draw + hide pair "
     "(fn10 = the 0x710 self-call target) "
     "[RE-TIRED 20261024, ticket 001-converge32: the TRUE span "
     "t[0x80e,0x9c2) is restored (the compose31 mis-fit re-cut "
     "t[0x7fc,0x9c2) reverted). LINK LAW: valid only when the linked "
     "O48TW9N' renders 490 B; with the staged 470-B TU the tail shifts "
     "-18 - land the BCC convergence before booting]"),
    (0x09C2, 0x0D7C, "O48_09C2.ASM", "vt [0x09c2,0x09d2) + fns 12-17 "
     "(0xc-class pair + the 0x2cfa trio-2) + vt [0x0b13,0x0b68)"),
    (0x0D7C, 0x10FF, "O48_0D7C.ASM", "fns 18-24: the 0x46-class sprite + "
     "the 446-B loader + count/insert pair"),
    (0x10FF, 0x156C, "O48_10FF.ASM", "vt [0x10ff,0x1160) + trio-3 (fns "
     "25-27+29) + fn28 dtor (0x77-class) + fn30 CHK stub + run "
     "[0x1512,0x156c)"),
    (0x156C, 0x1A2E, "O48_156C.ASM", "fn31 scene-script loader TRUE "
     "1218 B (walk + run [0x179f,0x1a2e))"),
    (0x1A2E, 0x1C38, "O48_1A2E.ASM", "fns 32-35 + vt [0x1ba4,0x1c38) "
     "(28 fx)"),
    (0x1C38, 0x1DF2, "O48_1C38.ASM", "fns 36-42 (0x18-class tail) + vt "
     "[0x1dc2,0x1df2) (11 fx)"),
]


def tag_for(r):
    if r["stn"] == 5 and r["alg"] == 3 and r["add"]:
        return f"alg3 t1={r['t1']} WIN87EM-park"
    if r["alg"]:
        return f"st{r['stn']}@ import mr{r['t1']} ord{r['t2']} park"
    if r["stn"] == 3:
        return f"st3@ ({r['t1']},0x{r['t2']:04x}) park"
    return f"st{r['stn']}@ ({r['t1']},0x{r['t2']:04x}) park"


def emit_cell(seg, recs, lo, hi, fname, blurb, out):
    span = hi - lo
    my = [r for r in recs if lo <= r["soff"] < hi]
    calls = sum(1 for r in my if r["stn"] == 3 and not r["alg"]
                and seg[r["soff"]] == 0x9A)
    klass = {}
    for r in my:
        if r["stn"] == 5 and r["alg"] == 3 and r["add"]:
            klass["alg3 WIN87EM park"] = klass.get("alg3 WIN87EM park", 0) + 1
        elif r["alg"]:
            klass["import park"] = klass.get("import park", 0) + 1
        else:
            k = f"st{r['stn']}{'+add' if r['add'] else ''}"
            klass[k] = klass.get(k, 0) + 1
    L = []
    a = L.append
    align = "WORD" if lo % 2 == 0 else "BYTE"
    a(f"; {fname} - MAIN16.DLL ord-48 cell [0x{lo:04x},0x{hi:04x}) ({span} B "
      f"of 7666; seg 48 gid 0x1178, {blurb}).")
    a("; SINGLE-BINARY (MAIN16.DLL only).")
    a(f"; zone fixups {len(my)}: " +
      ", ".join(f"{k} x{v}" for k, v in sorted(klass.items())) +
      f"; far-call sites {calls}.")
    a("; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger "
      "re-binds). The")
    a("; alg3 WIN87EM sites ride shape-true 9b / 90 9b bytes; they become "
      "REAL records only")
    a("; via the BCC -f cutover kit (O48F3N.C / O48TW9N.C, hints only from "
      "BCC - the")
    a("; emission law; probe 20261023-1136 + the live 123-record chain).")
    a(f"; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; "
      f"{SEGNAME} group slot in")
    a("; S27CUT-A/B.RSP between the ord-39 block (T7907AC) and T50TRIO; "
      "SEG27B.ASM's")
    a(f"; {SEGNAME} stub byte retires (empty SEGDEF retained). {align} "
      f"SEGDEF (start 0x{lo:04x} "
      f"{'even' if align == 'WORD' else 'ODD - the odd-start law'}).")
    a("; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-ord48, org "
      "run 20261023-1902, lane Ord48.")
    a("")
    a("        .286")
    a("")
    a(f"{SEGNAME}  SEGMENT {align} PUBLIC 'CODE'")
    a(f"        ASSUME  cs:{SEGNAME}")
    a("")
    off = lo
    while off < hi:
        n = min(14, hi - off)
        row = seg[off:off + n]
        notes = [r for r in recs if off <= r["soff"] < off + n]
        body = ", ".join(f"0{b:02x}h" for b in row)
        if notes:
            ts = "; ".join(f"{tag_for(r)} @0x{r['soff']:04x}"
                           for r in notes)
            a(f"        DB {body}".ljust(58) + f" ; 0x{off:04x} | {ts}")
        else:
            a(f"        DB {body}".ljust(58) + f" ; 0x{off:04x}")
        off += n
    a("")
    a(f"{SEGNAME}  ENDS")
    a("        END")
    path = f"{OUTDIR}/{fname}"
    with open(path, "w") as f:
        f.write("\n".join(L) + "\n")
    return path, span, len(my)


def main(argv):
    # 001-compose31 (2026-10-24): run PARTIALLY.  O48_09C2.ASM carries the
    # hand-minted `PUBLIC _O48Vt` (o48-iterate, org 20261023-2235) which
    # this generator does NOT emit - a wholesale run would WIPE it.  Emit
    # single cells via emit_cell(seg, recs, lo, hi, fname, blurb, None).
    ne = load_ne(TARGET, ORD)
    seg, recs = ne["seg"], ne["recs"]
    total = 0
    for lo, hi, fname, blurb in CELLS:
        path, span, nf = emit_cell(seg, recs, lo, hi, fname, blurb, None)
        print(f"{path}  {span:5d} B  parked fixups {nf}")
        total += span
    print(f"tiling sum {total} (target {len(seg)}) -> "
          f"{'EXACT' if total == len(seg) else 'MISMATCH'}")
    return 0 if total == len(seg) else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
