#!/usr/bin/env python3
"""wire_w10d.py — ticket 003-exe-f1-39 (F1-39) SAME-ROUND wiring:
the ord-39 cell chains slot at the S43PB4 pad's exact RSP
positions and the pad pair RETIRES (SEG39C was its only
coverage, the twin row). Edits, in one round:
  1. S43H16.RSP / S43UNL.RSP: the S43PB4 line OUT, the H/U chains
     IN at that exact position (between H23C1674/U23C1674 and
     H000006A/U000006A; first-appearance-neutral: SEG39C keeps
     ordinal 39).
  2. S43.BAT: W-10d rem block; TASM lines for the new cells + the
     two S43PB4 TASM lines OUT; guards + new / − PB4H + PB4U;
     the EXT43 comment -> the live retf census (assert); the
     OBJ-order narrative (S43PB4 -> the ord-39 cells + the W-10d
     clause); the first-appearance map 39=pad -> 39=SEG39C 2,879;
     the UNL wired list +39 + the W-10d history clause.
  3. STAGE43.SH: the W-10d history paragraph; the cp list + the
     new cells − the S43PB4 pair; the prune step += the PB4 pair.
Cells self-derive from the ticket stamp (ticket 003-exe-f1-39).
Idempotent: every edit is stamped and re-run detects the stamp.
LF law inside decomp/; the CRLF conversion is STAGE43.SH's own."""
import glob
import re
import sys

S = "decomp/skel43"
TICKET = "003-exe-f1-39"
RUN = "20261027-1100"

# ---- the ord-39 cells, self-derived from the stamp -------------------
cells = {"H": [], "U": []}
for path in sorted(glob.glob(f"{S}/[HU]*.ASM")):
    txt = open(path, encoding="latin1").read()
    m = re.search(
        r"^; ([HU]\w+)\.ASM - (HH16\.EXE|UNLOCK\.EXE) ord-39 cell "
        r"\[0x([0-9a-f]{4}),0x([0-9a-f]{4})\) \((\d+) B of (\d+);",
        txt, re.M)
    if m and f"ticket {TICKET}" in txt:
        cells[m.group(1)[0]].append((m.group(1), int(m.group(3), 16)))
for side in "HU":
    cells[side].sort(key=lambda t: t[1])
assert cells["H"] and cells["U"], "no stamped ord-39 cells - run x660d first"
nh, nu = len(cells["H"]), len(cells["U"])
lenH = lenU = 0
for path in sorted(glob.glob(f"{S}/[HU]*.ASM")):
    txt = open(path, encoding="latin1").read()
    m = re.search(
        r"^; ([HU]\w+)\.ASM - (HH16\.EXE|UNLOCK\.EXE) ord-39 cell "
        r"\[0x([0-9a-f]{4}),0x([0-9a-f]{4})\) \((\d+) B of (\d+);",
        txt, re.M)
    if m and f"ticket {TICKET}" in txt:
        if m.group(1)[0] == "H":
            lenH += int(m.group(5))
        else:
            lenU += int(m.group(5))
assert lenH == 2879 and lenU == 2879, (lenH, lenU)

import json
mj = json.load(open("/tmp/w10d_mints.json"))

def stems(side):
    return [n for n, _ in cells[side]]

# ---- 1. RSPs --------------------------------------------------------
for rsp, side in (("S43H16.RSP", "H"), ("S43UNL.RSP", "U")):
    p = f"{S}/{rsp}"
    txt = open(p).read()
    pad = f" D:\\SKEL43\\OBJ\\S43PB4{side}.OBJ+\n"
    chain = (" D:\\SKEL43\\OBJ\\"
             + "+\n D:\\SKEL43\\OBJ\\".join(f"{n}.OBJ" for n in stems(side))
             + "+\n")
    if f"S43PB4{side}.OBJ" not in txt:
        assert f"{stems(side)[0]}.OBJ" in txt, f"{rsp}: neither pad nor chain"
        print(f"{rsp}: already wired")
    else:
        assert txt.count(pad) == 1, f"{rsp}: pad line x{txt.count(pad)}"
        txt = txt.replace(pad, chain)
        open(p, "w").write(txt)
        print(f"{rsp}: S43PB4{side} OUT, {len(stems(side))} cells IN "
              "at the exact position")
    assert "S43PB4" not in txt and f"{stems(side)[0]}.OBJ" in txt

# ---- 2. S43.BAT -----------------------------------------------------
p = f"{S}/S43.BAT"
txt = open(p, encoding="latin1").read()
if f"W-10d guards (ticket {TICKET})" not in txt:
    # 2a. pad TASM lines OUT
    for side in "HU":
        line = (f"C:\\BORLAND\\BIN\\TASM.EXE /ml /t "
                f"D:\\SKEL43\\SRC\\S43PB4{side}.ASM, "
                f"D:\\SKEL43\\OBJ\\S43PB4{side}.OBJ >> D:\\SKEL43.LOG\n")
        assert txt.count(line) == 1
        txt = txt.replace(line, "")
        gline = (f"if not exist D:\\SKEL43\\OBJ\\S43PB4{side}.OBJ "
                 f"echo FAIL TASM-PB4{side} >> D:\\SKEL43.LOG\n")
        assert txt.count(gline) == 1
        txt = txt.replace(gline, "")
    # 2b. the W-10d block + guards
    block = [
        f"rem ==== W-10d EXE cells (ord 39; ticket {TICKET}, run",
        f"rem ==== {RUN}): THE ORD-39 RELAY TAKE - SEG39C",
        f"rem ==== x{nh}+{nu} ({nh + nu} cells, {lenH:,} + {lenU:,} =",
        f"rem ==== {lenH + lenU:,} B per pass) per the bespoke-scope",
        "rem ==== batch order (the resume kit + the fresh ground truth",
        "rem ==== of gt_f1_39.py): THE ATLAS-GAP TWIN - len delta +0,",
        "rem ==== the shift staircase ONE local canceling pair",
        "rem ==== (-54@0x04aa +54@0x0559, sum +0, assert-locked) - a",
        "rem ==== LOCAL reorder; elsewhere the twins are byte-aligned",
        "rem ==== in place and differ in content only (masked clusters);",
        "rem ==== fixups 52/52, all st3, all 52 sites cross-seg;",
        "rem ==== fixup tables BYTE-IDENTICAL (record-run md5",
        "rem ==== edb3051742 both sides); fn starts 21/21 EQUAL (all",
        "rem ==== class 1E) - 21 shared + 0/0 per-side mints, the",
        "rem ==== lightest mint load of the relay band; self-9a 0/0;",
        "rem ==== own-ord demand 11 distinct names (7 covered:",
        "rem ==== @Op1_{14f8,156c,41cb}, @Op22_04ae, @Op29_0e17,",
        "rem ==== @OpIMP_0002/@OpIMP_0003, @Op37_0ddd by the wired",
        "rem ==== SEG37C cells H/U-BE8103C; 3 minted: @Op17_0487,",
        "rem ==== @Op17_04e9, @Op17_0545). THE RELAY",
        "rem ==== LAWS unchanged: per-side chains, the length-equality",
        "rem ==== gate (gate660d PASS x2), the relay mint law, zero fold",
        "rem ==== parks, the DEAD-TILE SPLIT LAW per side.",
        "rem ==== Geometry: the SEG39C chains slot exactly where the",
        "rem ==== S43PB4 pad was (between the SEG38C chain's last cell",
        "rem ==== H23C1674 and the SEG40C chain's first cell H000006A)",
        "rem ==== - DEF ordinal 39 by first appearance; S43PB4 RETIRES",
        "rem ==== (SEG39C was its only coverage, the twin row);",
        "rem ==== S43PB4H/U retire records; pads now ONE file per",
        "rem ==== binary (S43PA2A{H,U}).",
    ]
    for n in stems("H") + stems("U"):
        block.append(
            f"C:\\BORLAND\\BIN\\TASM.EXE /ml /t "
            f"D:\\SKEL43\\SRC\\{n}.ASM, D:\\SKEL43\\OBJ\\{n}.OBJ "
            ">> D:\\SKEL43.LOG")
    m = re.search(r"rem ==== W-10c guards \(ticket 001-exe-w10bc\).*?\n", txt)
    assert m, "W-10c block anchor not found (run wire_w10c first)"
    txt = txt[:m.start()] + "\n".join(block) + "\n" + txt[m.start():]
    guard = [f"rem ==== W-10d guards (ticket {TICKET}): H39/U39 x{nh}/{nu}."]
    for n in stems("H"):
        guard.append(f"if not exist D:\\SKEL43\\OBJ\\{n}.OBJ "
                     "echo FAIL TASM-H39 >> D:\\SKEL43.LOG")
    for n in stems("U"):
        guard.append(f"if not exist D:\\SKEL43\\OBJ\\{n}.OBJ "
                     "echo FAIL TASM-U39 >> D:\\SKEL43.LOG")
    m2 = re.search(r"(rem ==== W-10c guards \(ticket 001-exe-w10bc\).*?"
                   r"(?:if not exist [^\n]+\n)+)", txt, re.S)
    assert m2, "W-10c guards block not found"
    txt = txt[:m2.end()] + "\n".join(guard) + "\n" + txt[m2.end():]
    print(f"S43.BAT: W-10d block + TASM x{nh + nu} + guards (pad lines "
          "and guards OUT)")
else:
    print("S43.BAT: W-10d block present (idempotent)")

# 2c. narrative/comment updates
ext = open(f"{S}/EXT43.ASM", encoding="latin1").read()
n_retf = sum(1 for l in ext.split("\n") if "retf - inert" in l)
pat = re.compile(r"EXT43 \(ord-1 scaffold, \d+ inert retfs "
                 r"after the[^)]*reconciliation\)")
m = pat.search(txt)
if m and "W-10d ord-39" not in m.group(0):
    txt = txt[:m.start()] + ("EXT43 (ord-1 scaffold, "
                             f"{n_retf} inert retfs after the\nrem ==== W-10d "
                             "ord-39 relay reconciliation)") + txt[m.end():]
    print(f"S43.BAT: EXT43 comment -> {n_retf} (W-10d)")
elif m:
    print("S43.BAT: EXT43 comment current")
else:
    sys.exit("S43.BAT: EXT43 comment anchor missing")

old39 = "39=pad,"
new39 = f"39=SEG39C {lenH:,},"
if old39 in txt:
    txt = txt.replace(old39, new39)
    print("S43.BAT: first-appearance map 39=pad -> 39=SEG39C")
elif new39 in txt:
    print("S43.BAT: first-appearance map current")
else:
    sys.exit("S43.BAT: first-appearance 39 anchor missing")

old39b = ", S43PB4H, the ord-40 cells (SEG40C 15,716),"
new39b = (", the ord-39 cells (SEG39C 2,879; ticket 003-exe-f1-39, the\n"
          "rem ==== S43PB4 retirement - the atlas-gap twin take), the "
          "ord-40\nrem ==== cells (SEG40C 15,716),")
if old39b in txt:
    txt = txt.replace(old39b, new39b)
    print("S43.BAT: OBJ-order narrative updated")
elif "ticket 003-exe-f1-39, the\nrem ==== S43PB4 retirement" in txt:
    print("S43.BAT: OBJ-order narrative current")
else:
    sys.exit("S43.BAT: OBJ-order 39 anchor missing")

oldlist = ("rem ==== 31 per ticket 001-exe-w10bc, THE ORD-31 RELAY TAKE - the")
newlist = ("rem ==== 39 per ticket 003-exe-f1-39, THE ORD-39 RELAY TAKE - "
           "the\n"
           "rem ==== S43PB4 retirement (SEG39C was its only coverage, the\n"
           "rem ==== twin row) puts SEG39C 2,879/2,879 in as real cells\n"
           "rem ==== - len delta +0, the staircase one local canceling\n"
           "rem ==== pair (-54@0x04aa +54@0x0559, sum +0), the atlas-gap\n"
           "rem ==== twin (21 fn starts EQUAL, all 1E), all 52 st3 sites\n"
           "rem ==== cross-seg, the 2 standing @Op39_* scaffolds retired\n"
           f"rem ==== atomically ({n_retf} inert retfs), IMP rows into\n"
           "rem ==== the landed @OpIMP umbrellas,\n"
           + oldlist)
if "39 per ticket 003-exe-f1-39" not in txt:
    assert txt.count(oldlist) == 1
    txt = txt.replace(oldlist, newlist)
    print("S43.BAT: UNL wired-list clause added")

oldw = ("rem ==== 5/25/26/27/28/29/30/31/32/33/34/35/36/37/38/40/41/42\n")
neww = ("rem ==== 5/25/26/27/28/29/30/31/32/33/34/35/36/37/38/39/40/41/42\n")
if oldw in txt:
    txt = txt.replace(oldw, neww)
    print("S43.BAT: UNL wired list +39")
elif neww in txt:
    print("S43.BAT: UNL wired list current")
else:
    sys.exit("S43.BAT: wired-list anchor missing")

open(p, "w", encoding="latin1").write(txt)

# ---- 3. STAGE43.SH --------------------------------------------------
p = f"{S}/STAGE43.SH"
txt = open(p, encoding="latin1").read()
if f"W-10d (ticket {TICKET}" not in txt:
    anchor = ("# --- per binary (S43P{A2A,B4}{H,U}).\n")
    assert txt.count(anchor) == 1
    para = (
        "# --- W-10d (ticket 003-exe-f1-39, run 20261027-1100): THE ORD-39\n"
        "# --- RELAY TAKE - SEG39C 2,879/2,879 (H/U; "
        f"{nh}+{nu} cells,\n"
        f"# --- {lenH + lenU:,} B per pass; fresh ground truth\n"
        "# --- gt_f1_39.py re-measures, ALL GREEN). THE ATLAS-GAP TWIN:\n"
        "# --- len delta +0, the shift staircase ONE local canceling\n"
        "# --- pair (-54@0x04aa +54@0x0559, sum +0, assert-locked);\n"
        "# --- elsewhere byte-aligned in place, differing in masked\n"
        "# --- non-fixup clusters only; fixup tables BYTE-IDENTICAL\n"
        "# --- (record-run\n"
        "# --- md5 edb3051742 both sides); fn starts 21/21 EQUAL (all\n"
        "# --- class 1E) - 21 shared + 0/0 mints, the lightest load;\n"
        "# --- all 52 st3 sites cross-seg; zero fold parks (self-9a\n"
        "# --- 0/0).\n"
        "# --- Geometry: the chains slot exactly where S43PB4 was (after\n"
        "# --- H23C1674/U23C1674, before H000006A/U000006A); S43PB4\n"
        "# --- RETIRES (SEG39C was its only coverage, the twin row) -\n"
        "# --- DEF ordinal 39 by first appearance; S43PB4H/U retire\n"
        "# --- records (files stay in decomp/skel43/). The pads are now\n"
        "# --- ONE file per binary (S43PA2A{H,U}).\n")
    txt = txt.replace(anchor, anchor + para)
    print("STAGE43.SH: W-10d history paragraph added")
else:
    print("STAGE43.SH: W-10d paragraph present (idempotent)")

oldcp = ("         S43PA2AH.ASM S43PB4H.ASM \\\n"
         "         S43PA2AU.ASM S43PB4U.ASM \\\n")
newcp = ("         S43PA2AH.ASM \\\n"
         "         S43PA2AU.ASM \\\n"
         + "".join(f"         {n}.ASM \\\n"
                   for n in stems("H") + stems("U")))
if oldcp in txt:
    txt = txt.replace(oldcp, newcp)
    print(f"STAGE43.SH: cp list - B4 pair, +{nh + nu} cells")
elif f"{stems('H')[0]}.ASM" in txt:
    print("STAGE43.SH: cp list current")
else:
    sys.exit("STAGE43.SH: cp anchor missing")

oldprune = ('      "$W/SKEL43/SRC/S43PB3AH.ASM" "$W/SKEL43/SRC/S43PB3AU.ASM"\n')
newprune = (oldprune.rstrip("\n") + ' \\\n'
            '      "$W/SKEL43/SRC/S43PB4H.ASM" "$W/SKEL43/SRC/S43PB4U.ASM"\n')
if "S43PB4H.ASM\"" not in txt:
    assert txt.count(oldprune) == 1
    txt = txt.replace(oldprune, newprune)
    print("STAGE43.SH: prune step += B4 pair")
else:
    print("STAGE43.SH: prune step current")

open(p, "w", encoding="latin1").write(txt)

# The retired pads stay in the BAT/STAGE43 narrative as records (the
# S43PA2B precedent); the law is that the OBJ STEMS are gone from
# every build surface.
for rsp in ("S43H16.RSP", "S43UNL.RSP"):
    t = open(f"{S}/{rsp}").read()
    assert "S43PB4H" not in t and "S43PB4U" not in t
bat = open(f"{S}/S43.BAT", encoding="latin1").read()
assert "S43PB4H.OBJ" not in bat and "S43PB4U.OBJ" not in bat
assert "S43PB4H.ASM" not in bat and "S43PB4U.ASM" not in bat
print("wire_w10d: OK (next: padord_w10d, gate660d, union660d, STAGE43, "
      "validate43, pad_check)")
