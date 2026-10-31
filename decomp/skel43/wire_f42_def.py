#!/usr/bin/env python3
"""wire_f42_def.py - ticket 006-exe-f4-2 DEF/export pass (CEO, run
20261027-1100). The entry-table + resident-name plane (FileTail's
row law, broadcast 2026-10-27):
 1. Canonical publics at the 4 export offsets: (34,0x020c) FN020c
    -> @Op34_020c$qnv PUBLIC in H0000618 + U0000618; (35,0x0bd1)
    mint in U0A43FDD (label ABSENT - the 0x0a43 walk: author the
    0x0bd1 label at the fn start, DB rows ride - the cell is
    zone-gated: adding a label emits ZERO bytes).
 2. DEF EXPORTS (CRLF law - printf-style bytes, never the write
    tool): HH16.DEF rows WINNETSETUPDIALOGPROC @1 / SDLOGWINPROC
    @2 / @WNDPROC$QPX6HWND__UIUIL @3 / @DDECALLBACK$QUIUINX7HCONV__
    NX5HSZ__T4NX10HDDEDATA__ULUL @4; UNLOCK.DEF: SDLOGWINPROC @1 /
    @WNDPROC... @2 / @DDECALLBACK... @3. The MAIN16 graveyard
    (session 29/30) is DLL-side only (the DEF one-statement law
    closes EXPORTS for the DLL); the EXE route is untested -
    falsifier = the boot (entry table 4/3 rows, name table ties).
3. S43.BAT narrative: the DEF pass block.
Idempotent; ASCII; the DEF byte law asserted (CRLF, cp437)."""
import re
import sys

S = "decomp/skel43"
fails = []

# ---- 1. canonical publics --------------------------------------------
def canon(path, fn, name, origin):
    txt = open(path, encoding="latin1").read()
    if f"PUBLIC  {name}" in txt:
        print(f"{path.split('/')[-1]}: {name} present")
        return
    old = f"FN{fn}:"
    if txt.count(old) == 1:
        txt = txt.replace(old, f"        PUBLIC  {name}\n{name}:\n")
    else:
        # label-absent mint: insert at the fn-start byte row
        pat = re.compile(rf"^(\s+DB[^\n]*; 0x{fn}\n)", re.M)
        if not pat.search(txt):
            fails.append(f"{path}: no FN{fn} label and no ; 0x{fn} row")
            return
        txt = pat.sub(f"        PUBLIC  {name}\n{name}:\n" + r"\g<1>", txt,
                      count=1)
    assert all(c < 128 for c in txt.encode("latin1")), "ASCII law"
    open(path, "w", encoding="latin1").write(txt)
    print(f"{path.split('/')[-1]}: {fn} -> {name} canonical ({origin})")


canon(f"{S}/H0000618.ASM", "020c", "@Op34_020c$qnv", "HH16 ENTRY 2 / UNL ENTRY 1")
canon(f"{S}/U0000618.ASM", "020c", "@Op34_020c$qnv", "HH16 ENTRY 2 / UNL ENTRY 1")
canon(f"{S}/U0BD1F92.ASM", "0bd1", "@Op35_0bd1$qnv", "UNL ENTRY 2")
# ---- 2. DEF rows (CRLF byte law) --------------------------------------
def defrows(p, rows):
    d = open(p, "rb").read()
    for r in rows:
        if r.encode("cp437") in d:
            print(f"{p}: row present {r.split()[0]}")
            continue
        d += r.encode("cp437") + b"\r\n"
    open(p, "wb").write(d)
    print(f"{p}: EXPORTS rows asserted")

defrows(f"{S}/HH16.DEF", [
    "EXPORTS",
    " WINNETSETUPDIALOGPROC @1",
    " SDLOGWINPROC @2",
    " @WNDPROC$QPX6HWND__UIUIL @3",
    " @DDECALLBACK$QUIUINX7HCONV__NX5HSZ__T4NX10HDDEDATA__ULUL @4",
])
defrows(f"{S}/UNLOCK.DEF", [
    "EXPORTS",
    " SDLOGWINPROC @1",
    " @WNDPROC$QPX6HWND__UIUIL @2",
    " @DDECALLBACK$QUIUINX7HCONV__NX5HSZ__T4NX10HDDEDATA__ULUL @3",
])

# ---- 3. S43.BAT narrative ---------------------------------------------
block = (
    "rem ==== F4-DEF (ticket 006-exe-f4-2 DEF pass, CEO round): the\n"
    "rem ==== entry-table + resident-name plane. DEF EXPORTS rows land\n"
    "rem ==== (HH16 4: WINNETSETUPDIALOGPROC @1 (2,0x0289), SDLOGWINPROC\n"
    "rem ==== @2 (34,0x020c), @WNDPROC$QPX6HWND__UIUIL @3 (35,0x0c19),\n"
    "rem ==== @DDECALLBACK$... @4 (35,0x013f); UNLOCK 3: SDLOGWINPROC @1,\n"
    "rem ==== @WNDPROC... @2 (35,0x0bd1), @DDECALLBACK... @3 (35,0x013f)).\n"
    "rem ==== Providers: @Op2_0289/@Op35_013f/@Op35_0c19 landed (the W-10/\n"
    "rem ==== F4 rounds); @Op34_020c canonical rename (H0000618/U0000618);\n"
    "rem ==== @Op35_0bd1 mint (U0A43FDD). The MAIN16 EXPORTS graveyard is\n"
    "rem ==== DLL-side only; the EXE route's falsifier = this boot.\n")
txt = open(f"{S}/S43.BAT", encoding="latin1").read()
if "F4-DEF (ticket 006-exe-f4-2 DEF pass" not in txt:
    anchor = "rem ==== 14=SEG14C 26,256, 15=SEG15C 3,341,\n"
    if txt.count(anchor) != 1:
        fails.append("BAT narrative anchor")
    else:
        open(f"{S}/S43.BAT", "w", encoding="latin1").write(
            txt.replace(anchor, block + anchor))
        print("BAT: F4-DEF narrative block")
else:
    print("BAT: F4-DEF block present")

if fails:
    print("WIRE FAILED:", *fails, sep="\n  ")
    sys.exit(1)
print("wire_f42_def: OK (battery + CEO boot: entry table 4/3 + names tie)")
