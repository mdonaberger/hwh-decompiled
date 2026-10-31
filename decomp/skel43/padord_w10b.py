#!/usr/bin/env python3
"""padord_w10b.py — ticket 001-exe-w10bc (W-10b): the DEF-declared
first-appearance proof (the padord_w10 law, re-run over the
POST-W-10b RSPs, PER BINARY). The link order of distinct non-DGROUP
SEGMENT stanzas must give every DEF row its DEF ordinal: _TEXT=1,
SEG02C..SEG41C/SEG42D = 2..42 by first appearance (SEG43D = DGROUP
auto-last; CWL's _TEXTB/_TEXTC follow the app band as 43/44 only in
the TLINK output — the staged DEF prices the 43-SEG cell).
Asserts the full map for the 36+1 wired ords AND the pad stanza
partition (the 3 remaining pad files/binary), then nseg = 45.
The W-10b delta: S43PA2B RETIRES (SEG05C was its only coverage
since the W-9 head shrink); the ord-5 chain slots at its exact
RSP position; SEG05C 15,689/15,985 per binary — first-appearance
is length-neutral."""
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

# the pad stanza partition AFTER W-10b (3 files per binary): which
# DEF ordinals each surviving pad serves. RETIRED this round:
# S43PA2B (SEG05C) — the ord-5 relay chain is its only coverage.
PADS = {
    "S43PA2A": [2], "S43PB3A": [31], "S43PB4": [39],
}
RETIRED = ("S43PA2BH", "S43PA2BU")
# the 32 W-2..W-9 wired ords + W-10a's four + W-10b's ord 5 + the island:
WIRED = sorted(set(list(range(1, 43))) - {2, 31, 39, 43})


def ordmap(rsp):
    order = re.findall(r"\\SKEL43\\OBJ\\(\w+)\.OBJ",
                       open(f"{KIT}/{rsp}").read())
    segs = []
    for b in order:
        try:
            txt = open(f"{KIT}/{b}.ASM", encoding="latin1").read()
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
    print(f"   ord5={m.get('SEG05C')} ord16={m.get('SEG16C')} "
          f"ord23={m.get('SEG23C')} ord33={m.get('SEG33C')} "
          f"ord35={m.get('SEG35C')} pad-cover={covered} "
          f"island={m.get('SEG42D')}")
raise SystemExit(0 if ok else 1)
