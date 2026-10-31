#!/usr/bin/env python3
"""wire_f142.py - ticket 004-exe-f1-42 (F1-42) wiring: the mint is
EXT43-only (ext43_f142.py); the RSPs/BAT build surface is UNCHANGED
(C0W is already built from decomp/twin/C0WG.ASM via the STAGE43 line-22
staging - the seed census proved C0W's 16 demands: 9 ride IMPORT
COMENT, 7 are the minted leaves, WINMAIN is DGMAIN-provided,
__terminate is C0W's own). Edits, same round:
 1. S43.BAT: the F1-42 narrative block (the seed census + the
    extraction law + the predicted next-boot shape); the physical-
    layout map line "43/44=CWL _TEXTB/_TEXTC, 45=DGROUP auto-last"
    -> the post-mint shape; the EXT43 comment retf census -> live.
 2. STAGE43.SH: the F1-42 history paragraph (before the cp list, the
    W-10b/c precedent).
Idempotent, ASCII, LF."""
import re
import sys

S = "decomp/skel43"
TICKET = "004-exe-f1-42"
RUN = "20261027-1100"

# ---- S43.BAT ---------------------------------------------------------
p = f"{S}/S43.BAT"
txt = open(p, encoding="latin1").read()

block = (
    "rem ==== F1-42 (ticket 004-exe-f1-42, run 20261027-1100, lane ExeF1b):\n"
    "rem ==== the C0W RTL LEAF SEED MINT. Seed census (OMF walk over\n"
    "rem ==== all 544 staged OBJs, record-type-checked): C0W.OBJ demands\n"
    "rem ==== 16 names - 9 Windows-API (IMPORT.LIB COMENT rides, modrefs\n"
    "rem ==== stay 2), WINMAIN (DGMAIN public), __terminate (C0W's own\n"
    "rem ==== public), and the 7 RTL LEAVES __ExceptInit, _exit, __exit,\n"
    "rem ==== __exitbuf, __exitfopen, __exitopen, __setupio - NONE with an\n"
    "rem ==== in-kit provider. The extraction law: an unresolved demand\n"
    "rem ==== naming a CWL module public pulls it; the __ExceptInit seed\n"
    "rem ==== pulls the C++ EH/typeinfo chain (xxv.cpp et al) = the\n"
    "rem ==== _TEXTB 14,032 B + _TEXTC 3,128 B physicals (cseg 45) that\n"
    "rem ==== push the 16-B island from ord-42 to ord-44. The mint: the 7\n"
    "rem ==== leaves inert in EXT43 (resolution-only; the retf law; the\n"
    "rem ==== gate windows never execute the band). Predicted next-boot\n"
    "rem ==== shape: cseg 43, ord-42 = the island (md5 b71437204e, flags\n"
    "rem ==== 0x0c51, 0 fixups), ord-43 = DGROUP 4,750/2,644 B. Cheapest\n"
    "rem ==== falsification: this boot itself (bespoke-scope sec 4).\n")
if "F1-42 (ticket 004-exe-f1-42" not in txt:
    anchor = "rem ==== 14=SEG14C 26,256, 15=SEG15C 3,341,\n"
    assert txt.count(anchor) == 1, "narrative anchor"
    txt = txt.replace(anchor, block + anchor)
    print("S43.BAT: F1-42 narrative block added")
else:
    print("S43.BAT: F1-42 block present (idempotent)")

oldmap = ("rem ==== 43/44=CWL _TEXTB/_TEXTC, 45=DGROUP auto-last.\n")
newmap = ("rem ==== 42=SEG42D 16 (island), 43=DGROUP auto-last - the CWL\n"
          "rem ==== _TEXTB/_TEXTC pull KILLED by the F1-42 leaf mint\n"
          "rem ==== (pre-42-shape: 43/44=_TEXTB/_TEXTC, 45=DGROUP).\n")
if oldmap in txt:
    txt = txt.replace(oldmap, newmap)
    print("S43.BAT: physical-layout map -> post-mint shape")
elif "43=DGROUP auto-last - the CWL" in txt:
    print("S43.BAT: map current")
else:
    sys.exit("S43.BAT: map anchor missing")

ext = open(f"{S}/EXT43.ASM", encoding="latin1").read()
n_retf = sum(1 for l in ext.split("\n") if "retf - inert" in l)
pat = re.compile(r"EXT43 \(ord-1 scaffold, \d+ inert retfs "
                 r"after the[^)]*reconciliation\)")
m = pat.search(txt)
if m and f"{n_retf} inert" not in m.group(0):
    txt = txt[:m.start()] + ("EXT43 (ord-1 scaffold, "
                             f"{n_retf} inert retfs after the\nrem ==== F1-42 "
                             "RTL-leaf mint)") + txt[m.end():]
    print(f"S43.BAT: EXT43 comment -> {n_retf} (F1-42)")
elif m:
    print("S43.BAT: EXT43 comment current")
else:
    sys.exit("S43.BAT: EXT43 comment anchor missing")
open(p, "w", encoding="latin1").write(txt)

# ---- STAGE43.SH ------------------------------------------------------
p = f"{S}/STAGE43.SH"
txt = open(p, encoding="latin1").read()
para = (
    "# --- F1-42 (ticket 004-exe-f1-42, 20261027-1100, lane ExeF1b): the\n"
    "# --- C0W RTL leaf seed mint. The 7 unresolved C0W leaves\n"
    "# --- (__ExceptInit, _exit, __exit, __exitbuf, __exitfopen,\n"
    "# --- __exitopen, __setupio) mint inert in EXT43 (+7 B to ord-1);\n"
    "# --- the __ExceptInit seed's CWL C++-EH/typeinfo extraction dies:\n"
    "# --- _TEXTB/_TEXTC vanish, cseg 43, the 16-B island lands at\n"
    "# --- ord-42 (target slot; the F1-42 falsifier = the boot).\n"
    "# --- The C0W build is UNCHANGED (decomp/twin/C0WG.ASM, the line-22\n"
    "# --- staging; the seed census, not the C0W, was the pull's root).\n"
    "\n")
anchor = "for f in EXT43.ASM \\\n"
if "F1-42 (ticket 004-exe-f1-42" not in txt:
    assert txt.count(anchor) == 1, "cp-list anchor"
    txt = txt.replace(anchor, para + anchor)
    print("STAGE43.SH: F1-42 history paragraph added")
else:
    print("STAGE43.SH: F1-42 paragraph present (idempotent)")
open(p, "w", encoding="latin1").write(txt)

print("wire_f142: OK (next: gate660* battery + CEO boot)")
