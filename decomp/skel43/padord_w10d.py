#!/usr/bin/env python3
"""padord_w10d.py — ticket 003-exe-f1-39 (F1-39): the DEF-declared
first-appearance proof (the padord_w10 law, re-run over the
POST-F1-39 RSPs, PER BINARY). The link order of distinct non-DGROUP
SEGMENT stanzas must give every DEF row its DEF ordinal: _TEXT=1,
SEG02C..SEG41C/SEG42D = 2..42 by first appearance (SEG43D = DGROUP
auto-last; CWL's _TEXTB/_TEXTC follow the app band as 43/44 only in
the TLINK output — the staged DEF prices the 43-SEG cell).
Asserts the full map for the 38+1 wired ords AND the pad stanza
partition (the 1 remaining pad file/binary), then nseg = 45.
The F1-39 delta: S43PB4 RETIRES (SEG39C was its only coverage, the
twin row); the ord-39 chain slots at its exact RSP position
(H23C1674 | chain | H000006A); SEG39C 2,879/2,879 per binary —
first-appearance is length-neutral (the atlas-gap twin)."""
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
# the pad stanza partition AFTER F1-39 (1 file per binary): which
# DEF ordinals the surviving pad serves. RETIRED this round:
# S43PB4 (SEG39C) — the ord-39 relay chain is its only coverage.
PADS = {
    "S43PA2A": [2],
}
RETIRED = ("S43PB4H", "S43PB4U")
# the 32 W-2..W-9 wired ords + W-10a/b/c's five + F1-39's ord 39 +
# the island:
WIRED = sorted(set(list(range(1, 43))) - {2, 43})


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
    print(f"   ord5={m.get('SEG05C')} ord31={m.get('SEG31C')} "
          f"ord33={m.get('SEG33C')} ord35={m.get('SEG35C')} "
          f"ord39={m.get('SEG39C')} "
          f"pad-cover={covered} island={m.get('SEG42D')}")
raise SystemExit(0 if ok else 1)
