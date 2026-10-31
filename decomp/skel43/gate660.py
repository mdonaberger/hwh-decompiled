#!/usr/bin/env python3
"""gate660.py — ticket 001-exe-w10a gate battery (port of gate649.py
with THE RELAY DELTAS):
  1. THE PER-BINARY LENGTH-EQUALITY GATE (new this wave, relay spec
     section 3 gate 1): per ord, the sum of the H chain's cell lens
     must equal the HH16 iso segment len AND the U chain's lens the
     UNLOCK iso len — the segment-level contract the pad retirements
     depend on. Printed per ord per binary, hard-asserted BEFORE the
     obj_gate sweep.
  2. obj_gate --asm per cell (the 0-drift law): every new cell vs its
     OWN binary's iso window (H cells vs HH16.EXE, U cells vs
     UNLOCK.EXE — the chains no longer coincide; the gate is per
     side).
Cells self-derive from the ticket stamp in their headers."""
import re
import subprocess
import sys

sys.path.insert(0, "/tmp")
import p2m

G = ["python3", "decomp/skel27/obj_gate.py"]
S = "decomp/skel43"
TGT = {"H": "iso_extract/HH16.EXE", "U": "iso_extract/UNLOCK.EXE"}
ORDS = (33, 23, 16, 35)

cells = []  # (side, ordn, name, lo, hi)
for path in sorted(__import__("glob").glob(f"{S}/[HU]*.ASM")):
    txt = open(path, encoding="latin1").read()
    m = re.search(
        r"^; ([HU]\w+)\.ASM - (HH16\.EXE|UNLOCK\.EXE) ord-(\d+) cell "
        r"\[0x([0-9a-f]{4}),0x([0-9a-f]{4})\)",
        txt, re.M)
    if m and "ticket 001-exe-w10a" in txt:
        cells.append((m.group(1)[0], int(m.group(3)), m.group(1),
                      int(m.group(4), 16), int(m.group(5), 16)))
assert cells, "no W-10a cells found"
by = {}
for side, ordn, name, lo, hi in cells:
    by.setdefault((side, ordn), []).append((name, lo, hi))
print("W-10a cells: " + ", ".join(
    f"{s}{o} x{len(v)}" for (s, o), v in sorted(by.items())))

# ---- THE PER-BINARY LENGTH-EQUALITY GATE (the relay gate) -----------
print("-- per-binary length-equality gate (sum of chain cells == "
      "own iso segment len) --")
len_ok = True
for side, tgt in TGT.items():
    segs = p2m.ne(tgt)
    for ordn in ORDS:
        grp = by.get((side, ordn), [])
        assert grp, f"no {side}-side cells for ord {ordn}"
        grp.sort(key=lambda t: t[1])
        total = sum(hi - lo for _n, lo, hi in grp)
        iso = segs[ordn - 1]["len"]
        ok = total == iso
        len_ok &= ok
        chain = "+".join(str(hi - lo) for _n, lo, hi in grp)
        print(f"{'PASS' if ok else 'FAIL'} ord {ordn} {side}: "
              f"{len(grp)} cells ({chain}) = {total} vs iso {iso} "
              f"({tgt})")
        # contiguity: the chain must tile [0, iso) with no gaps
        pos = 0
        for _n, lo, hi in grp:
            assert lo == pos, \
                f"ord {ordn} {side}: chain gap at 0x{lo:04x} (want " \
                f"0x{pos:04x})"
            pos = hi
        assert pos == iso, \
            f"ord {ordn} {side}: chain ends 0x{pos:04x} != iso"
assert len_ok, "length-equality gate FAILED"
print("length-equality gate: PASS x8 (4 ords x 2 binaries)")

pass_n = fail_n = 0
for side, tgt in TGT.items():
    for (s, ordn), grp in sorted(by.items()):
        if s != side:
            continue
        seg = f"SEG{ordn:02d}C"
        for name, lo, hi in grp:
            spec = f"{S}/{name}.ASM=0x{lo:x}-0x{hi:x}"
            r = subprocess.run(G + ["--target", tgt,
                                    "--ordinal", str(ordn),
                                    "--segname", seg, "--asm", spec],
                               capture_output=True, text=True)
            ok = r.returncode == 0 and "GATED 0" in r.stdout
            tail = " ".join(r.stdout.split())[-72:]
            print(f"{'PASS' if ok else 'FAIL'} {name} {seg} "
                  f"0x{lo:x}-0x{hi:x} {tgt}  {tail}")
            if ok and "0 drift bytes" in r.stdout:
                pass_n += 1
            else:
                fail_n += 1
                print(r.stdout[-400:], r.stderr[-200:])
print(f"GATE BATTERY: {pass_n} pass / {fail_n} fail")
sys.exit(1 if fail_n else 0)
