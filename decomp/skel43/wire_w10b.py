#!/usr/bin/env python3
"""wire_w10b.py — ticket 001-exe-w10bc (W-10b) SAME-ROUND wiring:
the ord-5 cell chains slot at the S43PA2B pad's exact RSP positions
and the pad pair RETIRES (SEG05C was its only coverage since the
W-9 head shrink). Edits, in one round:
  1. S43H16.RSP / S43UNL.RSP: the S43PA2B line OUT, the H/U chains
     IN at that exact position (first-appearance-neutral: SEG05C
     keeps ordinal 5; the pad declared it, the chains declare it).
  2. S43.BAT: the W-10b rem block + TASM lines (the pad TASM lines
     OUT); the W-10b guards (the pad guards OUT); the EXT43 comment
     524 -> the live retf census; the OBJ-order narrative
     S43PA2B -> the ord-5 cells; the first-appearance map
     5=pad SEG05C -> 5=SEG05C 15,689; the UNL wired list +5; the
     W-10b history clause.
  3. STAGE43.SH: the W-10b history paragraph (before the cp list);
     the cp list: A2B pair OUT, chains IN; the prune step += A2B.
Cells self-derive from the ticket stamp (ticket 001-exe-w10bc).
Idempotent: each edit is stamped; a re-run detects and skips.
LF law inside decomp/; the CRLF conversion is STAGE43.SH's own."""
import glob
import json
import re
import sys

S = "decomp/skel43"
TICKET = "001-exe-w10bc"
RUN = "20261027-1100"
ORDN = 5
LEN_ISO = (15689, 15985)

# ---- the ord-5 cells, self-derived from the stamp -------------------
cells = {"H": [], "U": []}
for path in sorted(glob.glob(f"{S}/[HU]*.ASM")):
    txt = open(path, encoding="latin1").read()
    m = re.search(
        r"^; ([HU]\w+)\.ASM - (HH16\.EXE|UNLOCK\.EXE) ord-5 cell "
        r"\[0x([0-9a-f]{4}),0x([0-9a-f]{4})\) \((\d+) B of (\d+);",
        txt, re.M)
    if m and f"ticket {TICKET}" in txt:
        side = m.group(1)[0]
        cells[side].append((m.group(1), int(m.group(3), 16),
                            int(m.group(4), 16)))
for side in "HU":
    cells[side].sort(key=lambda t: t[1])
assert cells["H"] and cells["U"], "no stamped ord-5 cells - run x660b first"
nh, nu = len(cells["H"]), len(cells["U"])
lenH = sum(t[2] - t[1] for t in cells["H"])
lenU = sum(t[2] - t[1] for t in cells["U"])
assert (lenH, lenU) == LEN_ISO, (lenH, lenU)
mj = json.load(open("/tmp/w10b_mints.json"))

def stems(side):
    return [n for n, _a, _l in cells[side]]

def chain_rsp(side):
    return (" D:\\SKEL43\\OBJ\\"
            + "+\n D:\\SKEL43\\OBJ\\".join(f"{n}.OBJ" for n in stems(side))
            + "+\n")

# ---- 1. RSPs --------------------------------------------------------
for rsp, side in (("S43H16.RSP", "H"), ("S43UNL.RSP", "U")):
    p = f"{S}/{rsp}"
    txt = open(p).read()
    pad = f" D:\\SKEL43\\OBJ\\S43PA2B{side}.OBJ+\n"
    if f"S43PA2B{side}.OBJ" not in txt:
        assert f"{stems(side)[0]}.OBJ" in txt, f"{rsp}: neither pad nor chain"
        print(f"{rsp}: already wired")
    else:
        assert txt.count(pad) == 1, f"{rsp}: pad line x{txt.count(pad)}"
        txt = txt.replace(pad, chain_rsp(side))
        open(p, "w").write(txt)
        print(f"{rsp}: S43PA2B{side} OUT, {len(stems(side))} cells IN "
              "at the exact position")
    t = open(p).read()
    assert "S43PA2B" not in t and f"{stems(side)[0]}.OBJ" in t

# ---- 2. S43.BAT -----------------------------------------------------
p = f"{S}/S43.BAT"
txt = open(p, encoding="latin1").read()
newly = f"W-10b guards (ticket {TICKET})" not in txt
if newly:
    for side in "HU":
        line = (f"C:\\BORLAND\\BIN\\TASM.EXE /ml /t "
                f"D:\\SKEL43\\SRC\\S43PA2B{side}.ASM, "
                f"D:\\SKEL43\\OBJ\\S43PA2B{side}.OBJ >> D:\\SKEL43.LOG\n")
        assert txt.count(line) == 1, f"pad TASM line {side}"
        txt = txt.replace(line, "")
        gline = (f"if not exist D:\\SKEL43\\OBJ\\S43PA2B{side}.OBJ "
                 f"echo FAIL TASM-PA2B{side} >> D:\\SKEL43.LOG\n")
        assert txt.count(gline) == 1, f"pad guard {side}"
        txt = txt.replace(gline, "")
    block = [
        f"rem ==== W-10b EXE cells (ord 5; ticket {TICKET}, run",
        f"rem ==== {RUN}): THE ORD-5 RELAY TAKE - SEG05C",
        f"rem ==== x{nh}+{nu} ({nh + nu} cells, {lenH:,} + {lenU:,} =",
        f"rem ==== {lenH + lenU:,} B per pass) per the relay spec batch",
        "rem ==== order (readout 003-relay-scope section 4 + the resume kit",
        "rem ==== readout 001-exe-w10bc section 2): UNLOCK-LONGER by 296",
        "rem ==== (15,689/15,985), fixups 274/278 ALL st3, IMP 0, fn",
        "rem ==== counts 106/106 EQUAL, the 6-step staircase",
        "rem ==== -1,-1,-212,+14,-95,-1 -> cum -296; the bespoke U-only",
        "rem ==== ~292-B duplicated block U[0x17ad,0x18d1) (e9 4b 01",
        "rem ==== head, 4 live st3 rows (22,1547)x2/(37,2099)/(37,4156);",
        "rem ==== targets present in H's own ord-5 fixups",
        "rem ==== 0x640/0x2061/0x15e0 - a duplicated/re-encoded",
        "rem ==== instance, not new logic) rides DB-verbatim in the",
        "rem ==== U-side cells. THE RELAY LAWS unchanged from W-10a:",
        "rem ==== per-side chains at each binary's own walked fn starts,",
        "rem ==== the per-binary length-equality gate (gate660b PASS x2),",
        "rem ==== the relay mint law (43 shared + 63/63 per-side-only",
        "rem ==== names), zero fold parks (the self-9a assert is",
        "rem ==== VACUOUS this ord), the DEAD-TILE SPLIT LAW per side.",
        "rem ==== Geometry: the SEG05C chains slot exactly where the",
        "rem ==== S43PA2B pad was (between the SEG4C chain's last cell",
        "rem ==== HC511F3E and the SEG06C cell H0000F8) - DEF ordinal 5",
        "rem ==== by first appearance; S43PA2B RETIRES (SEG05C was its",
        "rem ==== only coverage since the W-9 head shrink); S43PA2BH/U",
        "rem ==== retire records; pads now THREE files per binary",
        "rem ==== (S43P{A2A,B3A,B4}{H,U}).",
    ]
    for n in stems("H") + stems("U"):
        block.append(f"C:\\BORLAND\\BIN\\TASM.EXE /ml /t "
                     f"D:\\SKEL43\\SRC\\{n}.ASM, D:\\SKEL43\\OBJ\\{n}.OBJ "
                     ">> D:\\SKEL43.LOG")
    block.append("")
    guard = [f"rem ==== W-10b guards (ticket {TICKET}): H5/U5 x{nh}/{nu}."]
    for n in stems("H"):
        guard.append(f"if not exist D:\\SKEL43\\OBJ\\{n}.OBJ "
                     "echo FAIL TASM-H5 >> D:\\SKEL43.LOG")
    for n in stems("U"):
        guard.append(f"if not exist D:\\SKEL43\\OBJ\\{n}.OBJ "
                     "echo FAIL TASM-U5 >> D:\\SKEL43.LOG")
    guard.append("")
    anchor = ("rem ==== W-10a guards (ticket 001-exe-w10a): H33/U33 x3, "
              "H23/U23 x4,")
    assert txt.count(anchor) == 1
    txt = txt.replace(anchor, "\n".join(block) + anchor)
    m2 = re.search(r"(rem ==== W-10a guards \(ticket 001-exe-w10a\).*?"
                   r"(?:if not exist [^\n]+\n)+)", txt, re.S)
    assert m2, "W-10a guards block not found"
    txt = txt[:m2.end()] + "\n".join(guard) + txt[m2.end():]
    print(f"S43.BAT: W-10b block + TASM x{nh + nu} + guards; pad lines "
          "and guards OUT")
else:
    print("S43.BAT: W-10b block present (idempotent)")

ext = open(f"{S}/EXT43.ASM", encoding="latin1").read()
n_retf = sum(1 for l in ext.split("\n") if "retf - inert" in l)
pat524 = re.compile(r"EXT43 \(ord-1 scaffold, \d+ inert retfs "
                    r"after the[^)]*reconciliation\)")
m = pat524.search(txt)
if m and "524 inert" in m.group(0):
    txt = txt[:m.start()] + ("EXT43 (ord-1 scaffold, "
                             f"{n_retf} inert retfs after the\nrem ==== W-10b "
                             "ord-5 relay reconciliation)") + txt[m.end():]
    print(f"S43.BAT: EXT43 comment 524 -> {n_retf}")
elif f"{n_retf} inert retfs" in txt:
    print("S43.BAT: EXT43 comment current")
else:
    sys.exit("S43.BAT: EXT43 comment anchor missing")

old5 = "5=pad SEG05C,"
new5 = f"5=SEG05C {lenH:,},"
if old5 in txt:
    txt = txt.replace(old5, new5)
    print("S43.BAT: first-appearance map 5=pad -> 5=SEG05C")
elif new5 in txt:
    print("S43.BAT: first-appearance map current")
else:
    sys.exit("S43.BAT: first-appearance 5 anchor missing")

old5b = ("S43PA2B (shrunk\nrem ==== SEG05C; ticket 001-exe-w9, the PA2B "
         "head shrink), the\nrem ==== ord-6 cell (SEG06C 248;")
new5b = ("the ord-5 cells (SEG05C 15,689; ticket\nrem ==== 001-exe-w10bc, "
         "the S43PA2B retirement - the relay take), the\nrem ==== ord-6 "
         "cell (SEG06C 248;")
if old5b in txt:
    txt = txt.replace(old5b, new5b)
    print("S43.BAT: OBJ-order narrative updated")
elif "the S43PA2B retirement - the relay take" in txt:
    print("S43.BAT: OBJ-order narrative current")
else:
    sys.exit("S43.BAT: OBJ-order anchor missing")

oldlist = ("rem ==== 16/23/33/35 per ticket 001-exe-w10a, THE RELAY BATCH "
           "- the")
newlist = ("rem ==== 5 per ticket 001-exe-w10bc, THE ORD-5 RELAY TAKE - the\n"
           "rem ==== S43PA2B retirement (SEG05C was its only coverage since\n"
           "rem ==== the W-9 head shrink) puts SEG05C 15,689/15,985 in as\n"
           "rem ==== real cells - the bespoke UNLOCK-longer case (the U-only\n"
           "rem ==== ~292-B duplicated block DB-verbatim in the U chain),\n"
           "rem ==== 43 shared + 63/63 mints, the 30 standing @Op5_*\n"
           f"rem ==== scaffolds retired atomically ({n_retf} inert retfs),\n"
           + oldlist)
if "5 per ticket 001-exe-w10bc" not in txt:
    assert txt.count(oldlist) == 1
    txt = txt.replace(oldlist, newlist)
    print("S43.BAT: UNL wired-list clause added")

oldw = "rem ==== 25/26/27/28/29/30/32/33/34/35/36/37/38/40/41/42\n"
neww = "rem ==== 5/25/26/27/28/29/30/32/33/34/35/36/37/38/40/41/42\n"
if oldw in txt:
    assert txt.count(oldw) == 1
    txt = txt.replace(oldw, neww)
    print("S43.BAT: UNL wired list +5")
elif neww in txt:
    print("S43.BAT: UNL wired list current")
else:
    sys.exit("S43.BAT: wired-list anchor missing")

open(p, "w", encoding="latin1").write(txt)

# ---- 3. STAGE43.SH --------------------------------------------------
p = f"{S}/STAGE43.SH"
txt = open(p, encoding="latin1").read()
if f"W-10b (ticket {TICKET}" not in txt:
    anchor = "for f in EXT43.ASM \\\n"
    assert txt.count(anchor) == 1
    para = (
        f"# --- W-10b (ticket {TICKET}, run {RUN}): THE ORD-5 RELAY\n"
        "# --- TAKE - SEG05C 15,689/15,985 (H/U; "
        f"{nh}+{nu} cells,\n"
        f"# --- {lenH + lenU:,} B per pass; the resume kit 001-exe-w10bc\n"
        "# --- section 2 pre-measures, restored-instrument re-verify this\n"
        "# --- round). The bespoke UNLOCK-longer case: the U-only ~292-B\n"
        "# --- duplicated block U[0x17ad,0x18d1) rides DB-verbatim in the\n"
        "# --- U-side cells (targets exist in H's own fixups - a re-encoded\n"
        "# --- duplicate, not new logic). Zero fold parks (self-9a 0/0);\n"
        "# --- the 6-step staircase -1,-1,-212,+14,-95,-1 -> -296.\n"
        "# --- Geometry: the chains slot exactly where S43PA2B was (between\n"
        "# --- HC511F3E and H0000F8); S43PA2B RETIRES (SEG05C was its only\n"
        "# --- coverage since the W-9 head shrink) - DEF ordinal 5 by first\n"
        "# --- appearance; S43PA2BH/U retire records (files stay in\n"
        "# --- decomp/skel43/). The pads are now THREE files per binary\n"
        "# --- (S43P{A2A,B3A,B4}{H,U}).\n")
    txt = txt.replace(anchor, para + anchor)
    print("STAGE43.SH: W-10b history paragraph added")
else:
    print("STAGE43.SH: W-10b paragraph present (idempotent)")

oldcp = ("         S43PA2AH.ASM S43PA2BH.ASM S43PB3AH.ASM S43PB4H.ASM \\\n"
         "         S43PA2AU.ASM S43PA2BU.ASM S43PB3AU.ASM S43PB4U.ASM \\\n")
newcp = ("         S43PA2AH.ASM S43PB3AH.ASM S43PB4H.ASM \\\n"
         "         S43PA2AU.ASM S43PB3AU.ASM S43PB4U.ASM \\\n"
         + "".join(f"         {n}.ASM \\\n"
                   for n in stems("H") + stems("U")))
if oldcp in txt:
    txt = txt.replace(oldcp, newcp)
    print(f"STAGE43.SH: cp list - A2B pair, +{nh + nu} cells")
elif f"{stems('H')[0]}.ASM" in txt:
    print("STAGE43.SH: cp list current")
else:
    sys.exit("STAGE43.SH: cp anchor missing")

oldprune = ('      "$W/SKEL43/SRC/S43PB3DH.ASM" "$W/SKEL43/SRC/S43PB3DU.ASM"\n')
newprune = (oldprune.rstrip("\n") + ' \\\n'
            '      "$W/SKEL43/SRC/S43PA2BH.ASM" "$W/SKEL43/SRC/S43PA2BU.ASM"\n')
if "S43PA2BH.ASM\"" not in txt:
    assert txt.count(oldprune) == 1
    txt = txt.replace(oldprune, newprune)
    print("STAGE43.SH: prune step += A2B pair")
else:
    print("STAGE43.SH: prune step current")

open(p, "w", encoding="latin1").write(txt)

# ---- post-checks ----------------------------------------------------
bat = open(f"{S}/S43.BAT", encoding="latin1").read()
for stem, guardtag in (("S43PA2BH.OBJ", "TASM-PA2BH"),
                       ("S43PA2BU.OBJ", "TASM-PA2BU")):
    assert stem not in bat, stem
    assert guardtag not in bat, guardtag
assert "S43PA2BH.ASM" not in bat and "S43PA2BU.ASM" not in bat
print(f"wire_w10b: OK ({nh}+{nu} cells wired; next: ext43_w10b, padord_w10b, "
      "gate660b, union660b, STAGE43, validate43, pad_check)")
