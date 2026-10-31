#!/usr/bin/env python3
"""wire_f42.py - ticket 006-exe-f4-2 wiring round (CEO, run
20261027-1100). Applies the ExeF4 readout sec 4 handoff:
 1. RSPs: the S43PA2A pads RETIRE (files stay as records); the F4
    chains graft at the pad slots - first OBJs after EXT43:
    H00004CC, H04CCADB, HADB1108, H10817C5 (H) / U0000B3 (U).
 2. Canonical publics (readout sec 3, the demand JSON): FN0717 ->
    @Op4_0717$qnv PUBLIC in H0613979/U0613979 (span [0x613,0x979)
    covers 0x0717 both sides); FN0c76 -> @Op22_0c76$qnv PUBLIC in
    H0944F13 (H-only demand). EQU aliases keep internal call rows
    intact; ZERO body bytes (labels emit nothing; obj_gate stays
    0-drift - the real code rides at the true offsets).
 3. S43.BAT: TASM lines for the 5 new cells (before the EXT43 line);
    the 2 PA2A guards -> 5 new guards; the F4 narrative block.
 4. STAGE43.SH: cp-list swap (pads out, 5 cells in); prune list +=
    PA2A pair; F4 history paragraph.
 5. padord_w10e.py: the post-F4 pad stanza (PADS={} - the last pad
    retires; RETIRED += PA2A; WIRED = 1..42 all wired; nseg 43).
The DEF EXPORTS/entry-table pass is a SEPARATE round (FileTail's
5-row law, ticket 008-task-filetail). Idempotent; ASCII; LF."""
import re
import sys

S = "decomp/skel43"
TICKET = "006-exe-f4-2"
CELLS_H = ["H00004CC", "H04CCADB", "HADB1108", "H10817C5"]
CELLS_U = ["U0000B3"]
fails = []


def sub(path, old, new, name, count=1):
    txt = open(path, encoding="latin1").read()
    n = txt.count(old)
    if n != count:
        if new in txt:
            print(f"{name}: already applied")
            return
        fails.append(f"{name}: anchor count {n} != {count}")
        return
    open(path, "w", encoding="latin1").write(txt.replace(old, new))
    print(f"{name}: applied")


# ---- 1. RSP grafts ----------------------------------------------------
sub(f"{S}/S43H16.RSP",
    " D:\\SKEL43\\OBJ\\EXT43.OBJ D:\\SKEL43\\OBJ\\S43PA2AH.OBJ+\n",
    " D:\\SKEL43\\OBJ\\EXT43.OBJ D:\\SKEL43\\OBJ\\H00004CC.OBJ+\n"
    " D:\\SKEL43\\OBJ\\H04CCADB.OBJ D:\\SKEL43\\OBJ\\HADB1108.OBJ+\n"
    " D:\\SKEL43\\OBJ\\H10817C5.OBJ+\n",
    "RSP H16: PA2AH retires, 4-cell chain grafts")
sub(f"{S}/S43UNL.RSP",
    " D:\\SKEL43\\OBJ\\EXT43.OBJ D:\\SKEL43\\OBJ\\S43PA2AU.OBJ+\n",
    " D:\\SKEL43\\OBJ\\EXT43.OBJ D:\\SKEL43\\OBJ\\U0000B3.OBJ+\n",
    "RSP UNL: PA2AU retires, U trio grafts")

# ---- 2. canonical publics --------------------------------------------
def canon(path, fn, name, origin):
    txt = open(path, encoding="latin1").read()
    if f"PUBLIC  {name}" in txt:
        print(f"{path.split('/')[-1]}: {name} present")
        return
    old = f"FN{fn}:"
    if txt.count(old) != 1:
        fails.append(f"{path}: FN{fn} anchor count")
        return
    new = (f"        PUBLIC  {name}\n"
           f"        FN{fn} EQU {name}\n"
           f"{name}:\n")
    txt = txt.replace(old, new)
    assert all(c < 128 for c in txt.encode("latin1")), "ASCII law"
    open(path, "w", encoding="latin1").write(txt)
    print(f"{path.split('/')[-1]}: {fn} -> {name} canonical ({origin})")


canon(f"{S}/H0613979.ASM", "0717", "@Op4_0717$qnv", "F4 H+U demand")
canon(f"{S}/U0613979.ASM", "0717", "@Op4_0717$qnv", "F4 H+U demand")
canon(f"{S}/H0944F13.ASM", "0c76", "@Op22_0c76$qnv", "F4 H-only demand")

# ---- 3. S43.BAT -------------------------------------------------------
tasm5 = "".join(
    f"C:\\BORLAND\\BIN\\TASM.EXE /ml /t D:\\SKEL43\\SRC\\{c}.ASM, "
    f"D:\\SKEL43\\OBJ\\{c}.OBJ >> D:\\SKEL43.LOG\n"
    for c in CELLS_H + CELLS_U)
sub(f"{S}/S43.BAT",
    "C:\\BORLAND\\BIN\\TASM.EXE /ml /t D:\\SKEL43\\SRC\\EXT43.ASM, "
    "D:\\SKEL43\\OBJ\\EXT43.OBJ >> D:\\SKEL43.LOG\n",
    tasm5 + "C:\\BORLAND\\BIN\\TASM.EXE /ml /t D:\\SKEL43\\SRC\\EXT43.ASM, "
    "D:\\SKEL43\\OBJ\\EXT43.OBJ >> D:\\SKEL43.LOG\n",
    "BAT: TASM lines for the 5 F4 cells")
guards5 = "".join(
    f"if not exist D:\\SKEL43\\OBJ\\{c}.OBJ echo FAIL TASM-{c} >> "
    f"D:\\SKEL43.LOG\n" for c in CELLS_H + CELLS_U)
sub(f"{S}/S43.BAT",
    "if not exist D:\\SKEL43\\OBJ\\S43PA2AH.OBJ echo FAIL TASM-PA2AH >> "
    "D:\\SKEL43.LOG\n"
    "if not exist D:\\SKEL43\\OBJ\\S43PA2AU.OBJ echo FAIL TASM-PA2AU >> "
    "D:\\SKEL43.LOG\n",
    guards5,
    "BAT: PA2A guards -> 5 F4-cell guards")

block = (
    "rem ==== F4 (ticket 006-exe-f4-2, run 20261027-1100, lane ExeF4 +\n"
    "rem ==== CEO wiring): the ord-2 SEG02C chains LAND - HH16 the 6,085-B\n"
    "rem ==== live chain (4 cells, 182 fixups: 147 EMITTED + 31 self-9a\n"
    "rem ==== PARKED RAW fold law + 4 raw st2/st5 parks) / UNLOCK the\n"
    "rem ==== 179-B stub trio (1 cell, 4 fixdelta rows: 3 x (1,0x41cb) +\n"
    "rem ==== 1 x (4,0x0717)). The S43PA2A pads RETIRE (the LAST pads:\n"
    "rem ==== pad-cover=[]; every app ordinal 1..42 is now wired). The\n"
    "rem ==== export public @Op2_0289$qnv (T ENTRY 1 WINNETSETUPDIALOGPROC\n"
    "rem ==== = (2,0x0289)) rides H00004CC; the DEF EXPORTS/entry-table\n"
    "rem ==== pass rides ticket 008-task-filetail (FileTail's 5-row law).\n"
    "rem ==== Canonical mints land at TRUE offsets (zero body bytes): the\n"
    "rem ==== @Op4_0717$qnv FN0717 renames (H+U), @Op22_0c76$qnv FN0c76\n"
    "rem ==== (H-only). Predicted next boot: ord-2 6,085/179 zone-equal\n"
    "rem ==== both sides (target ties: divergent {1, 43} -> 41/43).\n")
sub(f"{S}/S43.BAT", "rem ==== 14=SEG14C 26,256, 15=SEG15C 3,341,\n",
    block + "rem ==== 14=SEG14C 26,256, 15=SEG15C 3,341,\n",
    "BAT: F4 narrative block")

# ---- 4. STAGE43.SH ----------------------------------------------------
sub(f"{S}/STAGE43.SH",
    "         S43PA2AH.ASM \\\n         S43PA2AU.ASM \\\n",
    "".join(f"         {c}.ASM \\\n" for c in CELLS_H + CELLS_U),
    "STAGE: cp list pads -> 5 F4 cells")
sub(f"{S}/STAGE43.SH",
    'rm -f "$W/SKEL43/SRC/S43PB2EH.ASM"',
    'rm -f "$W/SKEL43/SRC/S43PA2AH.ASM" "$W/SKEL43/SRC/S43PA2AU.ASM" \\\n'
    '      "$W/SKEL43/SRC/S43PB2EH.ASM"',
    "STAGE: prune += PA2A pair")
para = (
    "# --- F4 (ticket 006-exe-f4-2, 20261027-1100, lane ExeF4 + CEO\n"
    "# --- wiring): the ord-2 SEG02C chains: HH16 6,085-B live chain\n"
    "# --- (4 cells) / UNLOCK 179-B stub trio (1 cell); the S43PA2A pads\n"
    "# --- RETIRE (the last pads; all ordinals 1..42 wired). The export\n"
    "# --- public @Op2_0289$qnv rides H00004CC (DEF EXPORTS pass =\n"
    "# --- ticket 008-task-filetail). Canonical FN0717 -> @Op4_0717$qnv\n"
    "# --- (H+U cells), FN0c76 -> @Op22_0c76$qnv (H): zero body bytes.\n"
    "\n")
sub(f"{S}/STAGE43.SH", "for f in EXT43.ASM \\\n",
    para + "for f in EXT43.ASM \\\n", "STAGE: F4 history paragraph")

# ---- 5. padord_w10e.py ------------------------------------------------
src = open(f"{S}/padord_w10d.py", encoding="latin1").read()
if src.count('    "S43PA2A": [2],') == 1:
    new = (src
           .replace('# the pad stanza partition AFTER F1-39 (1 file per binary): which\n'
                    '# DEF ordinals the surviving pad serves. RETIRED this round:\n'
                    '# S43PB4 (SEG39C) - the ord-39 relay chain is its only coverage.\n'
                    'PADS = {\n    "S43PA2A": [2],\n}\n'
                    'RETIRED = ("S43PB4H", "S43PB4U")',
                    '# the pad stanza partition AFTER F4: ZERO pads - the last pad\n'
                    '# S43PA2A (SEG02C) retires; every app ordinal 1..42 is wired\n'
                    '# by real cells (ticket 006-exe-f4-2, run 20261027-1100).\n'
                    'PADS = {}\n'
                    'RETIRED = ("S43PB4H", "S43PB4U", "S43PA2AH", "S43PA2AU")'))
    new = new.replace('# the 32 W-2..W-9 wired ords + W-10a/b/c\'s five + F1-39\'s ord 39 +\n'
                      '# the island:\n'
                      'WIRED = sorted(set(list(range(1, 43))) - {2, 43})',
                      '# every app ordinal 1..42 wired by real cells; 43 = DGROUP\n'
                      '# (auto-last, F2 lane):\n'
                      'WIRED = sorted(set(list(range(1, 43))) - {43})')
    new = new.replace("padord_w10d", "padord_w10e")
    open(f"{S}/padord_w10e.py", "w", encoding="latin1").write(new)
    print("padord_w10e.py: authored (PADS={} - zero-pad law)")
elif "padord_w10e" in src:
    print("padord_w10e: present")
else:
    fails.append("padord_w10e: anchors")

if fails:
    print("WIRE FAILED:", *fails, sep="\n  ")
    sys.exit(1)
print("wire_f42: OK (next: obj_gate the 2 renamed cells + padord_w10e + "
      "battery + CEO boot)")
