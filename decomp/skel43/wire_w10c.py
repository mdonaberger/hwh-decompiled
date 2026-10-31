#!/usr/bin/env python3
"""wire_w10c.py — ticket 001-exe-w10bc (W-10c) SAME-ROUND wiring:
the ord-31 cell chains slot at the S43PB3A pad's exact RSP
positions and the pad pair RETIRES (SEG31C was its only coverage
since the W-7 PB3 split). Edits, in one round:
  1. S43H16.RSP / S43UNL.RSP: the S43PB3A line OUT, the H/U chains
     IN at that exact position (between H061E993/U061E993 and
     H00006BE/U00006BE; first-appearance-neutral: SEG31C keeps
     ordinal 31).
  2. S43.BAT: W-10c rem block; TASM lines for the new cells + the
     two S43PB3A TASM lines OUT; guards + new / − PB3AH + PB3AU;
     the EXT43 comment -> the live retf census (assert); the
     OBJ-order narrative (S43PB3A -> the ord-31 cells + the W-10c
     clause); the first-appearance map 31=pad -> 31=SEG31C 27,522;
     the UNL wired list +31 + the W-10c history clause; pads THREE
     -> TWO.
  3. STAGE43.SH: the W-10c history paragraph; the cp list + the
     new cells − the S43PB3A pair; the prune step += the B3A pair;
     the pads THREE -> TWO line.
Cells self-derive from the ticket stamp (ticket 001-exe-w10bc).
Idempotent: every edit is stamped and re-run detects the stamp.
LF law inside decomp/; the CRLF conversion is STAGE43.SH's own."""
import glob
import re
import sys

S = "decomp/skel43"
TICKET = "001-exe-w10bc"
RUN = "20261027-1100"

# ---- the ord-31 cells, self-derived from the stamp -------------------
cells = {"H": [], "U": []}
for path in sorted(glob.glob(f"{S}/[HU]*.ASM")):
    txt = open(path, encoding="latin1").read()
    m = re.search(
        r"^; ([HU]\w+)\.ASM - (HH16\.EXE|UNLOCK\.EXE) ord-31 cell "
        r"\[0x([0-9a-f]{4}),0x([0-9a-f]{4})\) \((\d+) B of (\d+);",
        txt, re.M)
    if m and f"ticket {TICKET}" in txt:
        cells[m.group(1)[0]].append((m.group(1), int(m.group(3), 16)))
for side in "HU":
    cells[side].sort(key=lambda t: t[1])
assert cells["H"] and cells["U"], "no stamped ord-31 cells - run x660c first"
nh, nu = len(cells["H"]), len(cells["U"])
lenH = lenU = 0
for path in sorted(glob.glob(f"{S}/[HU]*.ASM")):
    txt = open(path, encoding="latin1").read()
    m = re.search(
        r"^; ([HU]\w+)\.ASM - (HH16\.EXE|UNLOCK\.EXE) ord-31 cell "
        r"\[0x([0-9a-f]{4}),0x([0-9a-f]{4})\) \((\d+) B of (\d+);",
        txt, re.M)
    if m and f"ticket {TICKET}" in txt:
        if m.group(1)[0] == "H":
            lenH += int(m.group(5))
        else:
            lenU += int(m.group(5))
assert lenH == 27522 and lenU == 27282, (lenH, lenU)

import json
mj = json.load(open("/tmp/w10c_mints.json"))

def stems(side):
    return [n for n, _ in cells[side]]

# ---- 1. RSPs --------------------------------------------------------
for rsp, side in (("S43H16.RSP", "H"), ("S43UNL.RSP", "U")):
    p = f"{S}/{rsp}"
    txt = open(p).read()
    pad = f" D:\\SKEL43\\OBJ\\S43PB3A{side}.OBJ+\n"
    chain = (" D:\\SKEL43\\OBJ\\"
             + "+\n D:\\SKEL43\\OBJ\\".join(f"{n}.OBJ" for n in stems(side))
             + "+\n")
    if f"S43PB3A{side}.OBJ" not in txt:
        assert f"{stems(side)[0]}.OBJ" in txt, f"{rsp}: neither pad nor chain"
        print(f"{rsp}: already wired")
    else:
        assert txt.count(pad) == 1, f"{rsp}: pad line x{txt.count(pad)}"
        txt = txt.replace(pad, chain)
        open(p, "w").write(txt)
        print(f"{rsp}: S43PB3A{side} OUT, {len(stems(side))} cells IN "
              "at the exact position")
    assert "S43PB3A" not in txt and f"{stems(side)[0]}.OBJ" in txt

# ---- 2. S43.BAT -----------------------------------------------------
p = f"{S}/S43.BAT"
txt = open(p, encoding="latin1").read()
if f"W-10c guards (ticket {TICKET})" not in txt:
    # 2a. pad TASM lines OUT
    for side in "HU":
        line = (f"C:\\BORLAND\\BIN\\TASM.EXE /ml /t "
                f"D:\\SKEL43\\SRC\\S43PB3A{side}.ASM, "
                f"D:\\SKEL43\\OBJ\\S43PB3A{side}.OBJ >> D:\\SKEL43.LOG\n")
        assert txt.count(line) == 1
        txt = txt.replace(line, "")
        gline = (f"if not exist D:\\SKEL43\\OBJ\\S43PB3A{side}.OBJ "
                 f"echo FAIL TASM-PB3A{side} >> D:\\SKEL43.LOG\n")
        assert txt.count(gline) == 1
        txt = txt.replace(gline, "")
    # 2b. the W-10c block + guards
    block = [
        f"rem ==== W-10c EXE cells (ord 31; ticket {TICKET}, run",
        f"rem ==== {RUN}): THE ORD-31 RELAY TAKE - SEG31C",
        f"rem ==== x{nh}+{nu} ({nh + nu} cells, {lenH:,} + {lenU:,} =",
        f"rem ==== {lenH + lenU:,} B per pass) per the relay spec batch",
        "rem ==== order (readout 003-relay-scope section 4 + the resume kit",
        "rem ==== readout 001-exe-w10bc section 2): the 17-STEP",
        "rem ==== STAIRCASE (+1,+11,+27,+29 -> +68; +20,+1,+11,+2,+21 ->",
        "rem ==== +123; +11,+13 -> +147; +1,+12,+27,+13,+11,+29 -> +240);",
        "rem ==== fixups 611/595 (st2 4/4, st3 506/503, st5 101/88; IMP",
        "rem ==== 93 H / 80 U into the landed @OpIMP umbrellas); fn counts",
        "rem ==== 211/211 EQUAL; only 5 fn starts shared (206+206",
        "rem ==== per-side) - the heaviest mint load of the relay band;",
        "rem ==== run1's +29 is an optimizer-isolate compiler fragment",
        "rem ==== (the REBUILD.md:182 precedent), not padding. THE RELAY",
        "rem ==== LAWS unchanged: per-side chains, the length-equality",
        "rem ==== gate (gate660c PASS x2), the relay mint law, zero fold",
        "rem ==== parks, the DEAD-TILE SPLIT LAW per side.",
        "rem ==== Geometry: the SEG31C chains slot exactly where the",
        "rem ==== S43PB3A pad was (between the SEG30C chain's last cell",
        "rem ==== H000061E/H061E993 and the SEG32C chain's first cell",
        "rem ==== H00006BE) - DEF ordinal 31 by first appearance;",
        "rem ==== S43PB3A RETIRES (SEG31C was its only coverage since the",
        "rem ==== W-7 PB3 split); S43PB3AH/U retire records; pads now",
        "rem ==== TWO files per binary (S43P{A2A,B4}{H,U}).",
    ]
    for n in stems("H") + stems("U"):
        block.append(
            f"C:\\BORLAND\\BIN\\TASM.EXE /ml /t "
            f"D:\\SKEL43\\SRC\\{n}.ASM, D:\\SKEL43\\OBJ\\{n}.OBJ "
            ">> D:\\SKEL43.LOG")
    anchor = "rem ==== W-10b guards (ticket 001-exe-w10bc): H5/U5"
    m = re.search(r"rem ==== W-10b guards \(ticket 001-exe-w10bc\).*?\n", txt)
    assert m, "W-10b block anchor not found (run wire_w10b first)"
    txt = txt[:m.start()] + "\n".join(block) + "\n" + txt[m.start():]
    guard = [f"rem ==== W-10c guards (ticket {TICKET}): H31/U31 x{nh}/{nu}."]
    for n in stems("H"):
        guard.append(f"if not exist D:\\SKEL43\\OBJ\\{n}.OBJ "
                     "echo FAIL TASM-H31 >> D:\\SKEL43.LOG")
    for n in stems("U"):
        guard.append(f"if not exist D:\\SKEL43\\OBJ\\{n}.OBJ "
                     "echo FAIL TASM-U31 >> D:\\SKEL43.LOG")
    m2 = re.search(r"(rem ==== W-10b guards \(ticket 001-exe-w10bc\).*?"
                   r"(?:if not exist [^\n]+\n)+)", txt, re.S)
    assert m2, "W-10b guards block not found"
    txt = txt[:m2.end()] + "\n".join(guard) + "\n" + txt[m2.end():]
    print(f"S43.BAT: W-10c block + TASM x{nh + nu} + guards (pad lines "
          "and guards OUT)")
else:
    print("S43.BAT: W-10c block present (idempotent)")

# 2c. narrative/comment updates
ext = open(f"{S}/EXT43.ASM", encoding="latin1").read()
n_retf = sum(1 for l in ext.split("\n") if "retf - inert" in l)
pat = re.compile(r"EXT43 \(ord-1 scaffold, \d+ inert retfs "
                 r"after the[^)]*reconciliation\)")
m = pat.search(txt)
if m and "W-10c ord-31" not in m.group(0):
    txt = txt[:m.start()] + ("EXT43 (ord-1 scaffold, "
                             f"{n_retf} inert retfs after the\nrem ==== W-10c "
                             "ord-31 relay reconciliation)") + txt[m.end():]
    print(f"S43.BAT: EXT43 comment -> {n_retf} (W-10c)")
elif m:
    print("S43.BAT: EXT43 comment current")
else:
    sys.exit("S43.BAT: EXT43 comment anchor missing")

old31 = "31=pad SEG31C,"
new31 = f"31=SEG31C {lenH:,},"
if old31 in txt:
    txt = txt.replace(old31, new31)
    print("S43.BAT: first-appearance map 31=pad -> 31=SEG31C")
elif new31 in txt:
    print("S43.BAT: first-appearance map current")
else:
    sys.exit("S43.BAT: first-appearance 31 anchor missing")

old31b = ("S43PB3A (SEG31C; ticket 001-exe-w7, the PB3 split), the ord-32")
new31b = ("the ord-31 cells (SEG31C 27,522; ticket 001-exe-w10bc, the\nrem "
          "==== S43PB3A retirement - the relay take), the ord-32")
if old31b in txt:
    txt = txt.replace(old31b, new31b)
    print("S43.BAT: OBJ-order narrative updated")
elif "ticket 001-exe-w10bc, the\nrem ==== S43PB3A retirement" in txt:
    print("S43.BAT: OBJ-order narrative current")
else:
    sys.exit("S43.BAT: OBJ-order 31 anchor missing")

oldlist = ("rem ==== 5 per ticket 001-exe-w10bc, THE ORD-5 RELAY TAKE - the")
newlist = ("rem ==== 31 per ticket 001-exe-w10bc, THE ORD-31 RELAY TAKE - "
           "the\n"
           "rem ==== S43PB3A retirement (SEG31C was its only coverage since\n"
           "rem ==== the W-7 PB3 split) puts SEG31C 27,522/27,282 in as\n"
           "rem ==== real cells - the 17-step staircase +240, the heaviest\n"
           "rem ==== mint load (5 shared + 206/206), the 78 standing @Op31_*\n"
           f"rem ==== scaffolds retired atomically ({n_retf} inert retfs),\n"
           "rem ==== IMP 93/80 into the landed @OpIMP umbrellas,\n"
           + oldlist)
if "31 per ticket 001-exe-w10bc" not in txt:
    assert txt.count(oldlist) == 1
    txt = txt.replace(oldlist, newlist)
    print("S43.BAT: UNL wired-list clause added")

oldw = ("rem ==== 5/25/26/27/28/29/30/32/33/34/35/36/37/38/40/41/42\n")
neww = ("rem ==== 5/25/26/27/28/29/30/31/32/33/34/35/36/37/38/40/41/42\n")
if oldw in txt:
    txt = txt.replace(oldw, neww)
    print("S43.BAT: UNL wired list +31")
elif neww in txt:
    print("S43.BAT: UNL wired list current")
else:
    sys.exit("S43.BAT: wired-list anchor missing")

open(p, "w", encoding="latin1").write(txt)

# ---- 3. STAGE43.SH --------------------------------------------------
p = f"{S}/STAGE43.SH"
txt = open(p, encoding="latin1").read()
if f"W-10c (ticket {TICKET}" not in txt:
    anchor = ("# --- decomp/skel43/). The pads are now THREE files per binary\n"
              "# --- (S43P{A2A,B3A,B4}{H,U}).\n")
    assert txt.count(anchor) == 1
    para = (
        "# --- W-10c (ticket 001-exe-w10bc, run 20261027-1100): THE ORD-31\n"
        "# --- RELAY TAKE - SEG31C 27,522/27,282 (H/U; "
        f"{nh}+{nu} cells,\n"
        f"# --- {lenH + lenU:,} B per pass; the resume kit 001-exe-w10bc\n"
        "# --- section 2 pre-measures, restored-instrument re-verify this\n"
        "# --- round). The 17-step staircase (+240 cum; head +68 at\n"
        "# --- 0x048a); run1's +29 an optimizer-isolate fragment (the\n"
        "# --- REBUILD.md:182 precedent); IMP 93 H / 80 U into the landed\n"
        "# --- @OpIMP umbrellas; 5 shared + 206/206 mints (the heaviest\n"
        "# --- load); zero fold parks (self-9a 0/0).\n"
        "# --- Geometry: the chains slot exactly where S43PB3A was (after\n"
        "# --- H000061E/H061E993, before H00006BE); S43PB3A RETIRES (SEG31C\n"
        "# --- was its only coverage since the W-7 PB3 split) - DEF\n"
        "# --- ordinal 31 by first appearance; S43PB3AH/U retire records\n"
        "# --- (files stay in decomp/skel43/). The pads are now TWO files\n"
        "# --- per binary (S43P{A2A,B4}{H,U}).\n")
    txt = txt.replace(anchor, anchor + para)
    print("STAGE43.SH: W-10c history paragraph added")
else:
    print("STAGE43.SH: W-10c paragraph present (idempotent)")

oldcp = ("         S43PA2AH.ASM S43PB3AH.ASM S43PB4H.ASM \\\n"
         "         S43PA2AU.ASM S43PB3AU.ASM S43PB4U.ASM \\\n")
newcp = ("         S43PA2AH.ASM S43PB4H.ASM \\\n"
         "         S43PA2AU.ASM S43PB4U.ASM \\\n"
         + "".join(f"         {n}.ASM \\\n"
                   for n in stems("H") + stems("U")))
if oldcp in txt:
    txt = txt.replace(oldcp, newcp)
    print(f"STAGE43.SH: cp list - B3A pair, +{nh + nu} cells")
elif f"{stems('H')[0]}.ASM" in txt:
    print("STAGE43.SH: cp list current")
else:
    sys.exit("STAGE43.SH: cp anchor missing")

oldprune = ('      "$W/SKEL43/SRC/S43PA2BH.ASM" "$W/SKEL43/SRC/S43PA2BU.ASM"\n')
newprune = (oldprune.rstrip("\n") + ' \\\n'
            '      "$W/SKEL43/SRC/S43PB3AH.ASM" "$W/SKEL43/SRC/S43PB3AU.ASM"\n')
if "S43PB3AH.ASM\"" not in txt:
    assert txt.count(oldprune) == 1
    txt = txt.replace(oldprune, newprune)
    print("STAGE43.SH: prune step += B3A pair")
else:
    print("STAGE43.SH: prune step current")

open(p, "w", encoding="latin1").write(txt)

# The retired pads stay in the BAT/STAGE43 narrative as records (the
# S43PA2B precedent); the law is that the OBJ STEMS are gone from
# every build surface.
for rsp in ("S43H16.RSP", "S43UNL.RSP"):
    t = open(f"{S}/{rsp}").read()
    assert "S43PB3AH" not in t and "S43PB3AU" not in t
bat = open(f"{S}/S43.BAT", encoding="latin1").read()
assert "S43PB3AH.OBJ" not in bat and "S43PB3AU.OBJ" not in bat
assert "S43PB3AH.ASM" not in bat and "S43PB3AU.ASM" not in bat
print("wire_w10c: OK (next: padord_w10c, gate660c, union660c, STAGE43, "
      "validate43, pad_check)")
