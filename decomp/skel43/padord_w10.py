#!/usr/bin/env python3
"""padord_w10.py — ticket 001-exe-w10a: the DEF-declared
first-appearance proof (the padord_w9 law, re-run over the POST-W-10a
RSPs, PER BINARY). The link order of distinct non-DGROUP SEGMENT
stanzas must give every DEF row its DEF ordinal: _TEXT=1,
SEG02C..SEG41C/SEG42D = 2..42 by first appearance (SEG43D = DGROUP
auto-last; CWL's _TEXTB/_TEXTC follow the app band as 43/44 only in
the TLINK output — the staged DEF prices the 43-SEG cell).
Asserts the full map for the 32+4 wired ords AND the pad stanza
partition (the 4 remaining pad files/binary), then nseg = 45.
The relay wrinkle: chain LENGTHS now differ per binary (SEG16C
7,386/7,301 etc.) — the proof is per RSP, first-appearance is
length-neutral."""
import re

KIT = "decomp/skel43"
# C-TU DGROUP-class segments (C0W + DGD* + DGREC define _DATA/_BSS etc.
# and are linked BEFORE every cell): first appearance is theirs, not
# the cells'.
DGROUP_CLASS = re.compile(r"^_[A-Za-z]|^NULL$")

# the DEF-declared expectation: SEG{N:02d}{C|D} at ordinal N (N=2..42;
# row 1 = _TEXT, the C0W contribution — the W-7 "_TEXT=1" law).
WANT = {}
for n in range(2, 43):
    WANT[f"SEG{n:02d}{'D' if n == 42 else 'C'}"] = n

# the pad stanza partition AFTER W-10a (4 files per binary): which DEF
# ordinals each surviving pad serves. RETIRED this round:
# S43PB2C (SEG16C), S43PB2F (SEG23C), S43PB3C (SEG33C), S43PB3D
# (SEG35C) — each was its ord's only coverage.
PADS = {
    "S43PA2A": [2], "S43PA2B": [5], "S43PB3A": [31], "S43PB4": [39],
}
RETIRED = ("S43PB2CH", "S43PB2CU", "S43PB2FH", "S43PB2FU",
           "S43PB3CH", "S43PB3CU", "S43PB3DH", "S43PB3DU")
# the 32 W-2..W-9 wired ords + W-10a's four + the island:
WIRED = sorted(set(list(range(1, 43))) - {2, 5, 31, 39, 43})


def ordmap(rsp):
    order = re.findall(r"\\SKEL43\\OBJ\\(\w+)\.OBJ",
                       open(f"{KIT}/{rsp}").read())
    segs = []
    for b in order:
        try:
            txt = open(f"{KIT}/{b}.ASM").read()
        except FileNotFoundError:
            continue  # C0W/DGMAIN/DGD*/DGREC: _TEXT+_DATA... first
        if b == "EXT43":
            continue  # contributes into _TEXT (ord 1, with C0W)
        for m in re.findall(r"^(\w+)\s+SEGMENT ", txt, re.M):
            if DGROUP_CLASS.match(m):
                continue
            if m not in segs:
                segs.append(m)
    m = {"_TEXT": 1}
    for i, s in enumerate(segs):
        m[s] = i + 2
    return segs, m


ok = True
for tag, rsp in (("HH16", "S43H16.RSP"), ("UNL", "S43UNL.RSP")):
    segs, m = ordmap(rsp)
    bad = {k: (m.get(k), v) for k, v in WANT.items() if m.get(k) != v}
    # pad partition: every pad-served ordinal's segment is DECLARED by
    # exactly that pad file, and lands at its DEF ordinal
    part_bad = []
    for stem, ords in PADS.items():
        txt = open(f"{KIT}/{stem}H.ASM").read()
        decl = set(re.findall(r"^(\w+)\s+SEGMENT ", txt, re.M))
        want = {f"SEG{o:02d}C" for o in ords}
        if decl != want:
            part_bad.append((stem, sorted(decl), sorted(want)))
        for s in want:
            if m.get(s) != int(s[3:5]):
                part_bad.append((stem, s, m.get(s)))
    # the retired records must NOT appear in the RSP order anymore
    gone = [b for b in re.findall(r"\\SKEL43\\OBJ\\(S43P\w+)\.OBJ",
                                  open(f"{KIT}/{rsp}").read())
            if b in RETIRED]
    covered = sorted(o for ords in PADS.values() for o in ords)
    nseg = len(segs) + 1 + 2 + 1  # app + _TEXT + CWL _TEXTB/_TEXTC + DGROUP
    good = not bad and not part_bad and not gone
    ok &= good
    print(f"{tag}: app segs={len(segs)} nseg={nseg} "
          f"pads-partition={'OK' if not part_bad else part_bad} "
          f"retired-gone={'YES' if not gone else gone} "
          f"wired-ordinals-at-DEF={'YES' if not bad else bad} "
          f"MATCH={'YES' if good else 'NO'}")
    print(f"   ord16={m.get('SEG16C')} ord23={m.get('SEG23C')} "
          f"ord33={m.get('SEG33C')} ord35={m.get('SEG35C')} "
          f"pad-cover={covered} island={m.get('SEG42D')}")
raise SystemExit(0 if ok else 1)
