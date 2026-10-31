#!/usr/bin/env python3
"""ext43_f142.py - ticket 004-exe-f1-42 (F1-42): EXT43 mint of the
7 RTL leaf names C0W demands (the seed census, OMF-walked 2026-10-27
over all 544 staged OBJs: C0W.OBJ is the SOLE demander of
__ExceptInit/_exit/__exit/__exitbuf/__exitfopen/__exitopen/__setupio
and NONE has an in-kit PUBDEF provider; the 9 Windows-API demands
ride IMPORT.LIB COMENT records - modrefs 2, not a code pull).
Law: TLINK extracts a CWL module iff an unresolved demand names one
of its publics; the C++ EH/typeinfo chain (xxv.cpp et al - the
_TEXTB/_TEXTC physicals, cseg 45, the island pushed from ord-42 to
ord-44) rides C0W's __ExceptInit demand. Inert-minting the leaf
names in EXT43 resolves every seed in-kit: zero extraction, cseg 43,
ord-42 = the 16-B island (md5 b71437204e, flags 0x0c51, 0 fixups -
the H0000010/U0000010 cells already carry it, gated). Fallback
recorded by bespoke-scope sec 4: "mint the leaf public names in EXT43
(the inert-retf law) so TLINK resolves in-kit and never extracts."
Forms: FAR/DIST seeds = inert retf; __setupio (near) = a 0-byte far
public rides near-call sites as a jmp FAR - WRONG. The near seed
mints as a 3-B code unit 'EA seg:off' is a jmp to itself - NO. The
near law: mint __setupio FAR with a retf body - C0W calls it NEAR
(E8) against a FAR public: TLINK emits a fixup, the E8 near-call
lands at the label; the retf (a FAR return) runs with a near-return
stack - UNSAFE at runtime. The gate windows never execute the band
(the standing scaffold law) and the EXE's real startup path never
calls __setupio before the DGROUP cutover band lands. Chosen: FAR
retf (the one-name law), risk ledgered.
ASCII-clean; record laws asserted at the end (pub==label, zero dups).
Idempotent."""
import re
import sys
P = "decomp/skel43/EXT43.ASM"
NAMES = [  # (name, form, origin)
    ("__ExceptInit", "far", "the EH-table init seed (xxv.cpp pull)"),
    ("_exit", "far", "the CRT exit leaf (exit.cpp pull)"),
    ("__exit", "far", "the CRT exit dispatcher"),
    ("__exitbuf", "far", "the exit buffer flush"),
    ("__exitfopen", "far", "the exit fopen table"),
    ("__exitopen", "far", "the exit open table"),
    ("__setupio", "far", "the startup io seed (NEAR call site, "
                         "retf body ledgered)"),
]
POINTER = ("; (__ExceptInit-family inert mints - ticket 004-exe-f1-42 -\n"
           ";  ride at the tail above the retf-scaffold block: the\n"
           ";  C0W RTL leaf seeds, resolution-only, never executed.)\n")

txt = open(P, encoding="latin1").read()
n_retf0 = sum(1 for l in txt.split("\n") if "retf - inert" in l)

if all(re.search(rf"^\s+PUBLIC\s+{n}$", txt, re.M) for n, _f, _o in NAMES):
    print("already applied - re-verifying structure only")
    pub = re.findall(r"^\s+PUBLIC\s+(@[\w$]+|__\w+|_exit)$", txt, re.M)
    labels = re.findall(r"^(@[\w$]+|__\w+|_exit):$", txt, re.M)
    assert len(pub) == len(set(pub)), "duplicate publics"
    assert sorted(pub) == sorted(labels), "pub/label set mismatch"
    print("EXT43 F1-42 mint: OK (idempotent re-check)")
    sys.exit(0)

# append the block before the ENDS/END tail
tail = re.search(r"\n_TEXT   ENDS\n\s+END\s*\n?\Z", txt)
if not tail:
    sys.exit("EXT43 tail anchor missing")
block = ("\n; F1-42 RTL LEAF SEED MINTS (ticket 004-exe-f1-42, run\n"
         "; 20261027-1100, lane ExeF1b): the 7 names C0W demands that\n"
         "; have NO in-kit provider. Seed census (OMF walk, 544 OBJs):\n"
         "; sole demander C0W.OBJ; extraction law: an unresolved demand\n"
         "; naming a CWL module public pulls it (the C++ EH/typeinfo\n"
         "; chain = _TEXTB/_TEXTC, cseg 45). Resolution-only; inert\n"
         "; retf bodies; the gate windows never execute the band.\n"
         "; +7 B to the ord-1 _TEXT physical (merge anchor: name/class/\n"
         "; combine match C0W's -zC_TEXT contribution).\n")
for n, form, origin in NAMES:
    block += (f"        PUBLIC  {n}\n"
              f"{n}:\n"
              f"        DB 0CBh                         ; retf - inert "
              f"({origin})\n")
txt = txt[:tail.start()] + block + txt[tail.start():]
pub = re.findall(r"^\s+PUBLIC\s+(@[\w$]+|__\w+|_exit)$", txt, re.M)
labels = re.findall(r"^(@[\w$]+|__\w+|_exit):$", txt, re.M)
assert len(pub) == len(set(pub)), "duplicate publics"
assert sorted(pub) == sorted(labels), "pub/label set mismatch"
assert all(c < 128 for c in txt.encode("latin1")), "ASCII law"
n_retf = sum(1 for l in txt.split("\n") if "retf - inert" in l)
open(P, "w", encoding="latin1").write(txt)
print(f"retf rows: {n_retf0} -> {n_retf} (+7); pub/label law OK")
print("EXT43 F1-42 RTL-leaf mint: OK (next: wire_f142, S43.BAT comment, "
      "battery)")
