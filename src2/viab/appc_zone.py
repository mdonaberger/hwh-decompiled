#!/usr/bin/env python3
"""appc_zone.py — Phase-D APPC measurement driver (host-side).

Aligned-union measurement of one .OBJ against a zone of MAIN16.DLL seg 27,
using the SAME convention as the recorded probe numbers (102/108 = 94.44%):
  - anchor = the placement whose target start == zone start;
  - walk-forward resyncing byte compare over [zlo, zhi);
  - comparable = bytes masked on NEITHER side (both target NE fixups and
    module FIXUPP/holes are excluded from the denominator);
  - hard = comparable bytes that are equal;
  - divergences = comparable bytes that differ, with resync skips recorded.

Usage: python3 appc_zone.py  (table in-file, prints one line per function)
"""
import os
import sys

sys.path.insert(0, "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/src2/tools")
import omf_match as OM

WORK = os.path.expanduser("~/Developer/forge.mitch.science/hwh-decompiled/.vm/work/APPC")
TPATH, TORD = "iso_extract/MAIN16.DLL", 27

# file, zone-lo, zone-hi  (spans from src2/app/DRAFT-10d0.md)
FUNCS = [
    ("MNE075A", 0x075a, 0x07e5),
    ("MTC0C6A", 0x0c6a, 0x0cc2),
    ("MCI0CC2", 0x0cc2, 0x0cda),
    ("MID12DA", 0x12da, 0x131f),
    ("PSC1594", 0x1594, 0x160c),
    ("PSR1698", 0x1698, 0x1706),
    ("PSD1706", 0x1706, 0x17a3),
    ("MA18B2",  0x18b2, 0x1944),
    ("MCD1968", 0x1968, 0x1a18),
    ("MTL1A18", 0x1a18, 0x1a68),
    ("MM1A68",  0x1a68, 0x1ae2),
    ("POP1AE2", 0x1ae2, 0x1c36),
    ("MO1C36",  0x1c36, 0x1c99),
    ("FS1C99",  0x1c99, 0x1ce0),
    ("MF1CE0",  0x1ce0, 0x1d7b),
    ("SC1D7B",  0x1d7b, 0x1e2f),
]

# app-window2 2026-10-20: MA on the EXTENDED extent (its EH block head
# chains from 0x188e); rows are EH2 cell names (work/EH2 OBJs).
MAIN16X_FUNCS = [
    ("MA_BASE",   0x188e, 0x1944),
    ("MA_NPV",    0x188e, 0x1944),
    ("MA_OPDEL",  0x188e, 0x1944),
    ("MA_DPV",    0x188e, 0x1944),
    ("MA_GUARD",  0x188e, 0x1944),
    ("MA_WE",     0x188e, 0x1944),
    ("MA_WDE",    0x188e, 0x1944),
    ("MCD_BASE",  0x1968, 0x1a18),
    ("MCD_BDEL",  0x1968, 0x1a18),
    ("MCD_VB",    0x1968, 0x1a18),
    ("MA_O1",     0x188e, 0x1944),
    ("MCD_O1",    0x1968, 0x1a18),
    ("MA18B2",    0x188e, 0x1944),
    ("MCD1968",   0x1968, 0x1a18),
]

# HH16 (EXE) P3-promoted drafts (p3-drafts-2026-10-20.md). Rows carry
# their OWN NE ordinal: 1010 -> ord 3, 10d8 -> ord 28, 1140 -> ord 41.
# The two contiguous two-function files measure as one walk:
# GSP4DEE = the six 1140 stubs [0xa2d,0xae4), PDP09C1 = hub + callee
# [0x09c1,0x0a9a).
HH16_FUNCS = [
    ("PDP09C1", 3, 0x09c1, 0x0a9a),
    ("LSD10D8", 28, 0x0000, 0x0090),
    ("LSD0090", 28, 0x0090, 0x00d9),
    ("LSD00D9", 28, 0x00d9, 0x00fa),
    ("LSD00FA", 28, 0x00fa, 0x011a),
    ("LSD011A", 28, 0x011a, 0x015a),
    ("GSP4DEE", 41, 0x0a2d, 0x0ae4),
]

# app-compile3 2026-10-20: the seg-27 completion drafts. MEI1380.OBJ is
# ONE module (MenuId + shared EH block + Z1 + Z2 + Z3); its _TEXT run
# [0x1380,0x1594) = Z1 + Z2-table + Z2 + Z3-table + Z3 is contiguous in
# the target, so the Z-run measures as one walk; MenuId's own zone row
# reads the same OBJ through the in/pre anchor. MAA17C7 gets two rows:
# the full extent (EH table [0x17a3,0x17c7) + function) and a
# function-only fallback in case BCC emits function-first.
SEG27Z_FUNCS = [
    ("MEI1380", 0x1380, 0x1594),
    ("MEI1380", 0x12da, 0x131f),
    ("MAA17C7", 0x17a3, 0x188e),
    ("MAA17C7", 0x17c7, 0x188e),
]

# app-window4 2026-10-20: HH16.EXE seg 12 (gid 0x1058, 6693 B), the
# token family (p1-draft-1058-2026-10-20.md wiring notes). Two OBJs for
# the same ordinal: M0.CPP = the 18 HH16-owned Module* fns
# [0x0000,0x03a0) and MC3A0.CPP = the 20 crosswalk token fns
# [0x03a0,0x1a25); the 1-byte 0x00 gap at 0x039f is the TU boundary.
# Row spans are the PROLOGUE-STUB offsets (the span table's
# segment-relative starts; the decomp FUN_ offsets are +4 post-stub).
SEG12_FUNCS = [
    ("M0", 12, 0x0000, 0x002b),
    ("M0", 12, 0x002b, 0x0056),
    ("M0", 12, 0x0056, 0x007f),
    ("M0", 12, 0x007f, 0x00aa),
    ("M0", 12, 0x00aa, 0x00e8),
    ("M0", 12, 0x00e8, 0x0134),
    ("M0", 12, 0x0134, 0x016e),
    ("M0", 12, 0x016e, 0x01a0),
    ("M0", 12, 0x01a0, 0x01d0),
    ("M0", 12, 0x01d0, 0x01fc),
    ("M0", 12, 0x01fc, 0x025b),
    ("M0", 12, 0x025b, 0x0283),
    ("M0", 12, 0x0283, 0x029d),
    ("M0", 12, 0x029d, 0x02c9),
    ("M0", 12, 0x02c9, 0x02fb),
    ("M0", 12, 0x02fb, 0x0331),
    ("M0", 12, 0x0331, 0x036f),
    ("M0", 12, 0x036f, 0x039f),
    ("MC3A0", 12, 0x03a0, 0x03c8),
    ("MC3A0", 12, 0x03c8, 0x041d),
    ("MC3A0", 12, 0x041d, 0x0447),
    ("MC3A0", 12, 0x0447, 0x068c),
    ("MC3A0", 12, 0x068c, 0x06bc),
    ("MC3A0", 12, 0x06bc, 0x086e),
    ("MC3A0", 12, 0x086e, 0x0a8d),
    ("MC3A0", 12, 0x0a8d, 0x0ad2),
    ("MC3A0", 12, 0x0ad2, 0x0afd),
    ("MC3A0", 12, 0x0afd, 0x0c7c),
    ("MC3A0", 12, 0x0c7c, 0x0ccc),
    ("MC3A0", 12, 0x0ccc, 0x0dcb),
    ("MC3A0", 12, 0x0dcb, 0x0e8a),
    ("MC3A0", 12, 0x0e8a, 0x0ed7),
    ("MC3A0", 12, 0x0ed7, 0x0f2f),
    ("MC3A0", 12, 0x0f2f, 0x0f43),
    ("MC3A0", 12, 0x0f43, 0x1781),
    ("MC3A0", 12, 0x1781, 0x1869),
    ("MC3A0", 12, 0x1869, 0x1911),
    ("MC3A0", 12, 0x1911, 0x1a25),
]

PRESETS = {
    "main16":  (TPATH, TORD, FUNCS),
    "main16x": (TPATH, TORD, MAIN16X_FUNCS),
    "hh16":    ("iso_extract/HH16.EXE", None, HH16_FUNCS),
    "main16z": (TPATH, TORD, SEG27Z_FUNCS),
    "hh16s12": ("iso_extract/HH16.EXE", None, SEG12_FUNCS),
}

# app-window4 follow-up 2026-10-20: the BC 3.1 A/B probes. ACTR10D0 =
# the seg-27 family viability cell (MenuEntryCtor [0x06d8,0x075a));
# MTC0C6A rides its main16 row. The M0 probe decodes against hh16s12.
BC31AB_FUNCS = [
    ("ACTR10D0", 0x06d8, 0x075a),
    ("MTC0C6A",  0x0c6a, 0x0cc2),
]

PRESETS["bc31ab"] = (TPATH, TORD, BC31AB_FUNCS)

# closer-compile 2026-10-21: MAIN16 ord 24 (gid 0x10b8, the RefArray
# family; DRAFT-10b8.md census + the 12 P1 drafts). -WD band (the
# b8-DGROUP MAIN16 head class). Spans = the census prologue-walk
# bounds; RF0575/RD06BB/RR0727 abut (FindItem's users follow it).
ORD24_FUNCS = [
    ("RF0575", 0x0575, 0x06bb),
    ("RD06BB", 0x06bb, 0x0727),
    ("RR0727", 0x0727, 0x0781),
    ("RR07A5", 0x07a5, 0x07e9),
    ("RF0AD0", 0x0ad0, 0x0b12),
    ("RF0C20", 0x0c20, 0x0c62),
    ("SC0C62", 0x0c62, 0x0cba),
    ("SD0CBA", 0x0cba, 0x0d20),
    ("LC0D20", 0x0d20, 0x0d78),
    ("LD0D78", 0x0d78, 0x0de4),
    ("RG0EC1", 0x0ec1, 0x0f0e),
    ("RG0F0E", 0x0f0e, 0x0f6b),
]

PRESETS["ord24"] = (TPATH, 24, ORD24_FUNCS)

# probe-compile 2026-10-21: the ord-24 EXTENSION (p1-roll2 §4.1, the 16
# corrected-bounds rows for the 14 new drafts; the ZA0048 trio is one
# module = three rows). The original 12 rows above stay; stems not in
# the workdir print NO OBJ (use work/O24/OBJ for the full 28-row table).
ORD24X_FUNCS = ORD24_FUNCS + [
    ("ZA0048", 0x0048, 0x00de),
    ("ZA0048", 0x011a, 0x019d),
    ("ZA0048", 0x01d9, 0x025c),
    ("TT025C", 0x025c, 0x048d),
    ("TD048D", 0x048d, 0x0551),
    ("SA0781", 0x0781, 0x07a5),
    ("SF07E9", 0x07e9, 0x080c),
    ("DR080C", 0x080c, 0x0878),
    ("EN08EA", 0x08ea, 0x08ff),
    ("DD0947", 0x0947, 0x09e9),
    ("DC09E9", 0x09e9, 0x0ad0),
    ("EN0B12", 0x0b12, 0x0b27),
    ("PD0B27", 0x0b27, 0x0b93),
    ("PC0B93", 0x0b93, 0x0c20),
    ("CA0DE4", 0x0de4, 0x0e62),
    ("CD0E62", 0x0e62, 0x0ec1),
]

PRESETS["ord24x"] = (TPATH, 24, ORD24X_FUNCS)

# probe-compile 2026-10-21: MAIN16 ord 25 (gid 0x10c0; p1-roll2 §2.1/§4.1
# — the 19 function-span rows; inter-function data runs emit from the EH
# modules and are not measured rows).
ORD25_FUNCS = [
    ("ZB0048", 0x0048, 0x00de),
    ("ZB0048", 0x011a, 0x019d),
    ("ZB0048", 0x01d9, 0x025c),
    ("MI025C", 0x025c, 0x02d8),
    ("MI02D8", 0x02d8, 0x0331),
    ("MI0331", 0x0331, 0x03cb),
    ("MD03EF", 0x03ef, 0x04b7),
    ("RP0667", 0x0667, 0x0b5c),
    ("RB0BC8", 0x0bc8, 0x0c55),
    ("BU0C55", 0x0c55, 0x0ced),
    ("BF0D11", 0x0d11, 0x0dd0),
    ("OB0DD0", 0x0dd0, 0x0e7f),
    ("BS0E7F", 0x0e7f, 0x0ed7),
    ("PL0FF3", 0x0ff3, 0x1365),
    ("RS136D", 0x136d, 0x13fe),
    ("BU1422", 0x1422, 0x14c8),
    ("SF1510", 0x1510, 0x1616),
    ("SC163A", 0x163a, 0x1730),
    ("AD1730", 0x1730, 0x177a),
]

PRESETS["ord25"] = (TPATH, 25, ORD25_FUNCS)

# gate-window 2026-10-21: the 31 seg-27 gap functions (gap-tickets §2.2
# coverage map) + the two staged-TU-merge include bodies measured through
# their hosts (GA04C4 includes MNE075A; GC0CDA includes MCI0CC2 — the
# merged module carries both, so the payload spans read from the host
# OBJ). Row names = the compile-window OBJ stems in work/GAP/OBJ.
GAP27_FUNCS = [
    ("GA0048", 0x0048, 0x00de),   # MenuEntryInit1 (unit 1)
    ("GA0048", 0x011a, 0x019d),   # MenuEntryInitList1
    ("GA0048", 0x01d9, 0x025c),   # MenuEntryInitKey1
    ("GA025C", 0x025c, 0x036c),   # PoseCreate
    ("GA025C", 0x036c, 0x03d9),   # PoseDestroy
    ("GA025C", 0x03d9, 0x042f),   # PoseReset1
    ("GA025C", 0x042f, 0x044a),   # PoseQuery99
    ("GA025C", 0x044a, 0x045f),   # PoseNoop
    ("GA04C4", 0x04c4, 0x055a),   # MenuEntryInit2 (unit 2)
    ("GA04C4", 0x0596, 0x0619),   # MenuEntryInitList2
    ("GA04C4", 0x0655, 0x06d8),   # MenuEntryInitKey2
    ("GA04C4", 0x075a, 0x07e5),   # MNE075A body via the GA04C4 merge
    ("GA04C4", 0x0871, 0x091c),   # MenuEntryDup
    ("GA04C4", 0x0982, 0x0ab2),   # MenuEntryBuild
    ("GA04C4", 0x0afa, 0x0be1),   # MenuEntryFormat
    ("GB07E5", 0x07e5, 0x084d),   # MenuEntryDtor
    ("GB0BE1", 0x0be1, 0x0c18),   # MenuEntryUnlink
    ("GB0C18", 0x0c18, 0x0c6a),   # MenuEntryUnlinkHide
    ("GC0CDA", 0x0cc2, 0x0cda),   # MCI0CC2 body via the GC0CDA merge
    ("GC0CDA", 0x0cda, 0x0dd4),   # MenuEntryCreate
    ("GD0E90", 0x0e90, 0x0f26),   # MenuEntryInit3 (unit 3)
    ("GD0E90", 0x0f62, 0x0fe5),   # MenuEntryInitList3
    ("GD0E90", 0x1021, 0x10a4),   # MenuEntryInitKey3
    ("GD10A4", 0x10a4, 0x1105),   # PoseRecCreate
    ("GD10A4", 0x1105, 0x115e),   # PoseRecDestroy
    ("GD10A4", 0x115e, 0x120c),   # PoseRecSetup
    ("GD10A4", 0x120c, 0x1221),   # PoseRecNoop
    ("GD10A4", 0x1221, 0x123c),   # PoseRecGetMinus1
    ("GD10A4", 0x123c, 0x12ae),   # PoseRecCount
    ("GD10A4", 0x12ae, 0x12da),   # PoseRecDrop8
    ("GE160C", 0x160c, 0x1698),   # PoseCreateE
    ("GF1DA8", 0x1da8, 0x1dcb),   # CommitForward
    ("GF1DCB", 0x1dcb, 0x1e1f),   # CommitDispatch
]

PRESETS["gap27"] = (TPATH, TORD, GAP27_FUNCS)

# probe-compile 2026-10-21: MC3A0 R4 measure (owner-shapes §4/§8) — the
# SEG12 rows with the Span merge applied (TokenSpanTail retired; the
# target [0x0ed7,0x0f43) is ONE 108-B function). TokenQuery rides its
# own row [0x1781,0x1869) — the fresh measure after the broken-OBJ
# falsification.
S12R4_FUNCS = [r for r in SEG12_FUNCS if not (r[0] == "MC3A0" and r[2] in (0x0ed7, 0x0f2f))]
S12R4_FUNCS.append(("MC3A0", 12, 0x0ed7, 0x0f43))

PRESETS["s12r4"] = ("iso_extract/HH16.EXE", None, S12R4_FUNCS)

# p1-roll7 2026-10-21: MAIN16 ords 46-56 (p1-roll7 §4.1; the TPATH
# run is now 24..56 COMPLETE). Row spans = the census6 fn walks; the
# owning draft per span = the roll-7 coverage manifest. ord55/56 are
# the RTL8 cutover (roll-7 §4.5): PS0000/PT0000 are anchor maps, the
# OBJs come from the BCRTL8 lane, so those rows print NO OBJ until
# then. CHK-stub rows need -w-par compiled TUs (roll-7 §4.1 note).
ORD46_FUNCS = [
    ("OQ025C", 0x0048, 0x00de),
    ("OQ025C", 0x011a, 0x019d),
    ("OQ025C", 0x01d9, 0x025c),
    ("OQ025C", 0x025c, 0x0334),
    ("OQ025C", 0x0334, 0x03b0),
    ("OQ025C", 0x03d4, 0x0480),
    ("OR04DC", 0x04dc, 0x05d4),
    ("OR04DC", 0x062f, 0x070b),
    ("OS070B", 0x070b, 0x0723),
    ("OS070B", 0x0723, 0x0757),
    ("OS070B", 0x0757, 0x088c),
    ("OT0948", 0x0948, 0x09de),
    ("OT0948", 0x0a1a, 0x0a9d),
    ("OT0948", 0x0ad9, 0x0b5c),
    ("OU0B5C", 0x0b5c, 0x0bb4),
    ("OU0B5C", 0x0bb4, 0x0c0d),
    ("OU0B5C", 0x0c0d, 0x0c83),
    ("OU0B5C", 0x0c83, 0x0c98),
    ("OU0B5C", 0x0c98, 0x0cb3),
    ("OU0B5C", 0x0cb3, 0x0cdf),
    ("OU0B5C", 0x0cdf, 0x0d13)
]

PRESETS["ord46"] = (TPATH, 46, ORD46_FUNCS)

ORD47_FUNCS = [
    ("OV025C", 0x0048, 0x00de),
    ("OV025C", 0x011a, 0x019d),
    ("OV025C", 0x01d9, 0x025c),
    ("OV025C", 0x025c, 0x04f9),
    ("OW061A", 0x061a, 0x082c),
    ("OW061A", 0x082c, 0x0941),
    ("OW061A", 0x0941, 0x0a60),
    ("OX0A60", 0x0a60, 0x0a91),
    ("OX0A60", 0x0a91, 0x0b6c),
    ("OX0A60", 0x0b88, 0x0d16),
    ("OY0D16", 0x0d16, 0x0e01),
    ("OY0D16", 0x0e01, 0x0f0b),
    ("OY0D16", 0x0f0b, 0x0f34),
    ("OY0D16", 0x0f34, 0x0f4b),
    ("OY0D16", 0x0f4b, 0x0f78),
    ("OY0D16", 0x0f78, 0x0f8f),
    ("OY0D16", 0x0f8f, 0x0fea),
    ("OZ0FF6", 0x0ff6, 0x1021),
    ("OZ0FF6", 0x1021, 0x105f),
    ("OZ0FF6", 0x105f, 0x1087),
    ("OZ0FF6", 0x1087, 0x10ee),
    ("OZ0FF6", 0x10ee, 0x1113),
    ("OZ0FF6", 0x1113, 0x114c),
    ("PB114C", 0x114c, 0x1175),
    ("PB114C", 0x1175, 0x119e),
    ("PB114C", 0x119e, 0x11c7),
    ("PB114C", 0x11c7, 0x11f0),
    ("PB114C", 0x11f0, 0x1219),
    ("PB114C", 0x1219, 0x1242),
    ("PB114C", 0x1242, 0x126b),
    ("PB114C", 0x126b, 0x1292),
    ("PB114C", 0x1292, 0x12b9),
    ("PB114C", 0x12b9, 0x12e0),
    ("PB114C", 0x12e0, 0x1307),
    ("PB114C", 0x1307, 0x132e),
    ("PB114C", 0x132e, 0x1355),
    ("PB114C", 0x1355, 0x13b5),
    ("PC13B5", 0x13b5, 0x1469),
    ("PC13B5", 0x1469, 0x148e),
    ("PC13B5", 0x148e, 0x14ca),
    ("PC13B5", 0x14ca, 0x14ef),
    ("PC13B5", 0x14ef, 0x152b),
    ("PC13B5", 0x154f, 0x1626),
    ("PC13B5", 0x164a, 0x1838),
    ("PD1838", 0x1838, 0x1876),
    ("PD1838", 0x1876, 0x1897),
    ("PD1838", 0x1897, 0x18b3),
    ("PD1838", 0x18b3, 0x18f3),
    ("PD1838", 0x18f9, 0x19cb),
    ("PD1838", 0x1aa7, 0x1b03),
    ("PD1838", 0x1b03, 0x1bd5),
    ("PE1BD5", 0x1bd5, 0x1bfa),
    ("PE1BD5", 0x1bfa, 0x1c36),
    ("PE1BD5", 0x1c36, 0x1c5b),
    ("PE1BD5", 0x1c5b, 0x1c97),
    ("PE1BD5", 0x1c97, 0x1d36),
    ("PE1BD5", 0x1d5a, 0x1e31),
    ("PE1BD5", 0x1e55, 0x2010),
    ("PE1BD5", 0x2010, 0x203d),
    ("PE1BD5", 0x203d, 0x20f2),
    ("PE1BD5", 0x2101, 0x2122),
    ("PE1BD5", 0x2122, 0x213e)
]

PRESETS["ord47"] = (TPATH, 47, ORD47_FUNCS)

ORD48_FUNCS = [
    ("PF025C", 0x0048, 0x00de),
    ("PF025C", 0x011a, 0x019d),
    ("PF025C", 0x01d9, 0x025c),
    ("PF025C", 0x025c, 0x02b5),
    ("PF025C", 0x0308, 0x0339),
    ("PF025C", 0x0361, 0x03c8),
    ("PF025C", 0x03c8, 0x0564),
    ("PF025C", 0x056e, 0x05bf),
    ("PG05BF", 0x05bf, 0x0624),
    ("PG05BF", 0x0624, 0x080e),
    ("PG05BF", 0x080e, 0x090f),
    ("PG05BF", 0x090f, 0x09c2),
    ("PH09D2", 0x09d2, 0x0a42),
    ("PH09D2", 0x0a42, 0x0a9b),
    ("PH09D2", 0x0a9b, 0x0b13),
    ("PH09D2", 0x0b68, 0x0bfe),
    ("PH09D2", 0x0c3a, 0x0cbd),
    ("PH09D2", 0x0cf9, 0x0d7c),
    ("PI0D7C", 0x0d7c, 0x0e04),
    ("PI0D7C", 0x0e04, 0x0e71),
    ("PI0D7C", 0x0e71, 0x102f),
    ("PI0D7C", 0x102f, 0x1044),
    ("PI0D7C", 0x1044, 0x105f),
    ("PI0D7C", 0x105f, 0x108d),
    ("PI0D7C", 0x108d, 0x10ff),
    ("PJ1160", 0x1160, 0x11f6),
    ("PJ1160", 0x1232, 0x12b5),
    ("PJ1160", 0x12f1, 0x1374),
    ("PJ1160", 0x1374, 0x1432),
    ("PJ1160", 0x147a, 0x14fd),
    ("PJ1160", 0x14fd, 0x1512),
    ("PJ1160", 0x156c, 0x179f),
    ("PJ1160", 0x1a2e, 0x1a73),
    ("PJ1160", 0x1a73, 0x1a88),
    ("PJ1160", 0x1ad0, 0x1b53),
    ("PJ1160", 0x1b53, 0x1ba4),
    ("PL1C38", 0x1c38, 0x1c87),
    ("PL1C38", 0x1cd0, 0x1d01),
    ("PL1C38", 0x1d29, 0x1d4a),
    ("PL1C38", 0x1d4a, 0x1d6b),
    ("PL1C38", 0x1d6b, 0x1d80),
    ("PL1C38", 0x1d80, 0x1dad),
    ("PL1C38", 0x1dad, 0x1dc2)
]

PRESETS["ord48"] = (TPATH, 48, ORD48_FUNCS)

ORD49_FUNCS = [
    ("PM0280", 0x0048, 0x00de),
    ("PM0280", 0x011a, 0x019d),
    ("PM0280", 0x01d9, 0x025c),
    ("PM0280", 0x0280, 0x03cf),
    ("PM0280", 0x041c, 0x0446),
    ("PM0280", 0x0446, 0x047b),
    ("PM0280", 0x047b, 0x04e6),
    ("PM0280", 0x04e6, 0x052a),
    ("PM0280", 0x0572, 0x0608),
    ("PM0280", 0x0644, 0x06c7),
    ("PM0280", 0x0703, 0x0786),
    ("PM0280", 0x0786, 0x0957),
    ("PM0280", 0x0957, 0x0a4d),
    ("PM0280", 0x0a4d, 0x0f6c),
    ("PM0280", 0x0f6c, 0x0f81),
    ("PM0280", 0x0f81, 0x0f9c),
    ("PM0280", 0x0f9c, 0x0fc8),
    ("PM0280", 0x0fc8, 0x0ffc),
    ("PM0280", 0x0ffc, 0x101c),
    ("PM0280", 0x101c, 0x1034),
    ("PN1094", 0x1094, 0x112a),
    ("PN1094", 0x1166, 0x11e9),
    ("PN1094", 0x1225, 0x12a8),
    ("PN1094", 0x12a8, 0x132a),
    ("PN1094", 0x132a, 0x1392),
    ("PN1094", 0x13b6, 0x146e),
    ("PN1094", 0x150a, 0x16f1),
    ("PN1094", 0x16f1, 0x1709),
    ("PN1094", 0x1751, 0x183b),
    ("PN1094", 0x183b, 0x188f),
    ("PN1094", 0x188f, 0x1919),
    ("PN1094", 0x1919, 0x1947)
]

PRESETS["ord49"] = (TPATH, 49, ORD49_FUNCS)

ORD50_FUNCS = [
    ("PP0334", 0x0048, 0x00de),
    ("PP0334", 0x011a, 0x019d),
    ("PP0334", 0x01d9, 0x025c),
    ("PP0334", 0x0334, 0x0579),
    ("PP0334", 0x079e, 0x0a2a),
    ("PP0334", 0x0a2a, 0x0b51),
    ("PP0334", 0x0b51, 0x0c38),
    ("PP0334", 0x0c38, 0x0d9c),
    ("PQ0E6E", 0x0d9c, 0x0e6e),
    ("PQ0E6E", 0x0e6e, 0x1001),
    ("PQ0E6E", 0x1001, 0x108c),
    ("PQ0E6E", 0x108c, 0x1113),
    ("PQ0E6E", 0x1113, 0x11e5),
    ("PQ0E6E", 0x11e5, 0x1220),
    ("PQ0E6E", 0x1220, 0x125b),
    ("PQ0E6E", 0x125b, 0x12a0),
    ("PQ0E6E", 0x12a0, 0x12e5),
    ("PQ0E6E", 0x12e5, 0x1388),
    ("PQ0E6E", 0x1388, 0x1419),
    ("PQ0E6E", 0x1419, 0x14c8),
    ("PQ0E6E", 0x14c8, 0x1550),
    ("PQ0E6E", 0x1550, 0x1657),
    ("PQ0E6E", 0x1657, 0x1727),
    ("PQ0E6E", 0x1727, 0x17ac),
    ("PQ0E6E", 0x17ac, 0x1831),
    ("PQ0E6E", 0x1831, 0x18b9),
    ("PQ0E6E", 0x18b9, 0x1941),
    ("PQ0E6E", 0x1941, 0x19c9),
    ("PQ0E6E", 0x19c9, 0x1a5d),
    ("PQ0E6E", 0x1a5d, 0x1a8e),
    ("PQ0E6E", 0x1a8e, 0x1b5b),
    ("PQ0E6E", 0x1b5b, 0x1be9),
    ("PQ0E6E", 0x1be9, 0x1c71),
    ("PQ0E6E", 0x1c71, 0x1cf9),
    ("PQ0E6E", 0x1cf9, 0x1d87),
    ("PO1D87", 0x1d87, 0x1e3a),
    ("PO1D87", 0x1e3a, 0x1e68),
    ("PO1D87", 0x1e68, 0x1e96),
    ("PO1D87", 0x1e96, 0x1ec4),
    ("PO1D87", 0x1ec4, 0x1f0b),
    ("PQ0E6E", 0x1f0b, 0x1fb0),
    ("PQ0E6E", 0x1fb0, 0x2055),
    ("PQ0E6E", 0x2055, 0x2125),
    ("PQ0E6E", 0x2125, 0x21d4),
    ("PO1D87", 0x21d4, 0x2277)
]

PRESETS["ord50"] = (TPATH, 50, ORD50_FUNCS)

ORD51_FUNCS = [
    ("PR025C", 0x0000, 0x0058),
    ("PR025C", 0x0058, 0x00b1),
    ("PR025C", 0x00be, 0x0122),
    ("PR025C", 0x0122, 0x017b),
    ("PR025C", 0x01d0, 0x0266),
    ("PR025C", 0x02a2, 0x0325),
    ("PR025C", 0x0361, 0x03e4),
    ("PR025C", 0x03e4, 0x03fc),
    ("PR025C", 0x03fc, 0x041f),
    ("PR025C", 0x041f, 0x0442),
    ("PR025C", 0x0442, 0x04ae),
    ("PR025C", 0x04ae, 0x04ca),
    ("PR025C", 0x05a0, 0x06a0),
    ("PR025C", 0x06a4, 0x06b9),
    ("PR025C", 0x06ba, 0x0746),
    ("PR025C", 0x0746, 0x07d9),
    ("PR025C", 0x07d9, 0x0854),
    ("PR025C", 0x0854, 0x0877),
    ("PR025C", 0x0877, 0x096c),
    ("PR025C", 0x096c, 0x0a88),
    ("PR025C", 0x0a88, 0x0acb),
    ("PR025C", 0x0acb, 0x0af2),
    ("PR025C", 0x0af2, 0x0b4d),
    ("PR025C", 0x0b4d, 0x0b70),
    ("PR025C", 0x0c03, 0x0c51),
    ("PR025C", 0x0c51, 0x0cbb),
    ("PR025C", 0x0cbb, 0x0d38),
    ("PR025C", 0x0d38, 0x0e2d),
    ("PR025C", 0x0e2d, 0x0e42),
    ("PR025C", 0x0e42, 0x0e70),
    ("PR025C", 0x0e70, 0x0e88),
    ("PR025C", 0x0e88, 0x0f36),
    ("PR025C", 0x0f36, 0x0f4b),
    ("PR025C", 0x0f4b, 0x1062),
    ("PR025C", 0x1062, 0x10b9),
    ("PR025C", 0x10c2, 0x10e7),
    ("PR025C", 0x1126, 0x114d),
    ("PR025C", 0x114d, 0x11c2),
    ("PR025C", 0x11c2, 0x1215),
    ("PR025C", 0x1215, 0x1281),
    ("PR025C", 0x12ca, 0x1360),
    ("PR025C", 0x139c, 0x141f),
    ("PR025C", 0x145b, 0x14de),
    ("PR025C", 0x14de, 0x15da),
    ("PR025C", 0x15da, 0x167e),
    ("PR025C", 0x167e, 0x1760),
    ("PR025C", 0x1784, 0x1821),
    ("PR025C", 0x1821, 0x1849),
    ("PR025C", 0x1849, 0x1871),
    ("PR025C", 0x1871, 0x1888),
    ("PR025C", 0x1888, 0x191c),
    ("PR025C", 0x194e, 0x1a5a),
    ("PR025C", 0x1a5a, 0x1a8a),
    ("PR025C", 0x1be4, 0x1c14),
    ("PR025C", 0x1de1, 0x1dfe),
    ("PR025C", 0x1dfe, 0x1e1e),
    ("PR025C", 0x1e1e, 0x1e3a),
    ("PR025C", 0x1e3a, 0x1e56),
    ("PR025C", 0x1e56, 0x1e72),
    ("PR025C", 0x1e72, 0x1ede)
]

PRESETS["ord51"] = (TPATH, 51, ORD51_FUNCS)

ORD52_FUNCS = [
    ("PU025C", 0x0048, 0x00de),
    ("PU025C", 0x011a, 0x019d),
    ("PU025C", 0x01d9, 0x025c),
    ("PU025C", 0x025c, 0x0325),
    ("PU025C", 0x0325, 0x037e),
    ("PU025C", 0x037e, 0x039f),
    ("PU025C", 0x039f, 0x03bf),
    ("PU025C", 0x03bf, 0x03db),
    ("PU025C", 0x03db, 0x040e),
    ("PU025C", 0x0466, 0x04fc),
    ("PU025C", 0x0538, 0x05bb),
    ("PU025C", 0x05f7, 0x067a),
    ("PU025C", 0x067a, 0x0701),
    ("PU025C", 0x0701, 0x075a),
    ("PU025C", 0x075a, 0x0772),
    ("PU025C", 0x0772, 0x07db),
    ("PU025C", 0x07db, 0x0833),
    ("PU025C", 0x0833, 0x0857),
    ("PU025C", 0x0a41, 0x0b5a),
    ("PU025C", 0x0b5a, 0x0bc6),
    ("PU025C", 0x0bc6, 0x0c62),
    ("PU025C", 0x0cec, 0x0d82),
    ("PU025C", 0x0dbe, 0x0e41),
    ("PU025C", 0x0e7d, 0x0f00),
    ("PU025C", 0x0f1c, 0x105e),
    ("PU025C", 0x105e, 0x10cb),
    ("PU025C", 0x10cb, 0x10e0),
    ("PU025C", 0x10e0, 0x1147),
    ("PU025C", 0x1147, 0x117f),
    ("PU025C", 0x11d8, 0x126e),
    ("PU025C", 0x12aa, 0x132d),
    ("PU025C", 0x1369, 0x13ec),
    ("PU025C", 0x13ec, 0x145d),
    ("PU025C", 0x145d, 0x14b6),
    ("PU025C", 0x14b6, 0x14e7),
    ("PU025C", 0x14e7, 0x1550),
    ("PU025C", 0x1550, 0x15a9),
    ("PU025C", 0x15a9, 0x15da),
    ("PU025C", 0x15da, 0x1662),
    ("PU025C", 0x1662, 0x16bb),
    ("PU025C", 0x16bb, 0x1701),
    ("PU025C", 0x18f2, 0x195b),
    ("PU025C", 0x195b, 0x19b4),
    ("PU025C", 0x19b4, 0x19e5)
]

PRESETS["ord52"] = (TPATH, 52, ORD52_FUNCS)

ORD53_FUNCS = [
    ("PV025C", 0x0048, 0x00de),
    ("PV025C", 0x011a, 0x019d),
    ("PV025C", 0x01d9, 0x025c),
    ("PV025C", 0x025c, 0x02f0),
    ("PV025C", 0x02f0, 0x0349),
    ("PV025C", 0x0349, 0x0469),
    ("PV025C", 0x047d, 0x04d4),
    ("PV025C", 0x04e8, 0x0572),
    ("PV025C", 0x0572, 0x05cb),
    ("PV025C", 0x05cb, 0x05ff),
    ("PV025C", 0x05ff, 0x0617),
    ("PV025C", 0x0617, 0x06a2),
    ("PV025C", 0x06a2, 0x06fb),
    ("PV025C", 0x06fb, 0x072f),
    ("PV025C", 0x072f, 0x074b),
    ("PV025C", 0x074b, 0x081b),
    ("PV025C", 0x081b, 0x0888),
    ("PV025C", 0x0888, 0x08bf),
    ("PV025C", 0x08bf, 0x08d7),
    ("PV025C", 0x0a00, 0x0a96),
    ("PV025C", 0x0ad2, 0x0b55),
    ("PV025C", 0x0b91, 0x0c14),
    ("PV025C", 0x0c14, 0x0cb2),
    ("PV025C", 0x0cb2, 0x0d2e),
    ("PV025C", 0x0d52, 0x0e3c),
    ("PV025C", 0x0eb8, 0x10a5),
    ("PV025C", 0x110b, 0x1175),
    ("PV025C", 0x129f, 0x13c0),
    ("PV025C", 0x13c0, 0x13f7),
    ("PV025C", 0x13f7, 0x140f),
    ("PV025C", 0x1449, 0x151c),
    ("PV025C", 0x1732, 0x17c8),
    ("PV025C", 0x1804, 0x1887),
    ("PV025C", 0x18c3, 0x1946),
    ("PV025C", 0x1946, 0x19b9),
    ("PV025C", 0x19b9, 0x1a12),
    ("PV025C", 0x1a2e, 0x1b08),
    ("PV025C", 0x1b51, 0x1b66),
    ("PV025C", 0x1b8c, 0x1cb1)
]

PRESETS["ord53"] = (TPATH, 53, ORD53_FUNCS)

ORD54_FUNCS = [
    ("PW025C", 0x0048, 0x00de),
    ("PW025C", 0x011a, 0x019d),
    ("PW025C", 0x01d9, 0x025c),
    ("PW025C", 0x025c, 0x04e6),
    ("PW025C", 0x05c3, 0x06d2),
    ("PW025C", 0x06d2, 0x074d),
    ("PW025C", 0x074d, 0x07b8),
    ("PW025C", 0x07b8, 0x085d),
    ("PW025C", 0x085d, 0x0930),
    ("PW025C", 0x0930, 0x0947),
    ("PW025C", 0x0947, 0x096d),
    ("PW025C", 0x096d, 0x0998),
    ("PW025C", 0x09b4, 0x0a20),
    ("PW025C", 0x0a20, 0x0a66),
    ("PW025C", 0x0a66, 0x0aa4),
    ("PW025C", 0x0aa4, 0x0ab9),
    ("PW025C", 0x0ab9, 0x0b11),
    ("PW025C", 0x0b11, 0x0b36),
    ("PW025C", 0x0b36, 0x0ba0),
    ("PW025C", 0x0ba0, 0x0bc5),
    ("PW025C", 0x0bc5, 0x0c0d),
    ("PW025C", 0x0c0d, 0x0c38),
    ("PW025C", 0x0c38, 0x0c60),
    ("PW025C", 0x0c60, 0x0c9d),
    ("PW025C", 0x0c9d, 0x0ccf),
    ("PW025C", 0x0d00, 0x0d36),
    ("PW025C", 0x0d36, 0x0d9c),
    ("PW025C", 0x0d9c, 0x0e02),
    ("PW025C", 0x0e02, 0x0e5b),
    ("PW025C", 0x0e5b, 0x0ea8),
    ("PW025C", 0x0ea8, 0x0eeb),
    ("PW025C", 0x0eeb, 0x0f2e),
    ("PW025C", 0x0f2e, 0x0f71)
]

PRESETS["ord54"] = (TPATH, 54, ORD54_FUNCS)

ORD55_FUNCS = [
    ("PS0000", 0x0000, 0x005f),
    ("PS0000", 0x006a, 0x00dc),
    ("PS0000", 0x0106, 0x01b9),
    ("PS0000", 0x01c2, 0x0234),
    ("PS0000", 0x0234, 0x02b7),
    ("PS0000", 0x02b7, 0x030b),
    ("PS0000", 0x030b, 0x0363),
    ("PS0000", 0x03de, 0x0439),
    ("PS0000", 0x045d, 0x04d7),
    ("PS0000", 0x04d7, 0x051c),
    ("PS0000", 0x055e, 0x05ad),
    ("PS0000", 0x060a, 0x06ad),
    ("PS0000", 0x06d1, 0x0778),
    ("PS0000", 0x0778, 0x07d7),
    ("PS0000", 0x07e5, 0x0835),
    ("PS0000", 0x0859, 0x090e),
    ("PS0000", 0x09a0, 0x09c7),
    ("PS0000", 0x09c7, 0x0a64),
    ("PS0000", 0x0a64, 0x0bb5),
    ("PS0000", 0x0bb5, 0x0d25),
    ("PS0000", 0x0d25, 0x0da8),
    ("PS0000", 0x0da8, 0x0dfe),
    ("PS0000", 0x0dfe, 0x0efd),
    ("PS0000", 0x0efd, 0x11ec),
    ("PS0000", 0x124c, 0x13c9),
    ("PS0000", 0x13f9, 0x14b4),
    ("PS0000", 0x1518, 0x18c9),
    ("PS0000", 0x18c9, 0x1921),
    ("PS0000", 0x1921, 0x19d6),
    ("PS0000", 0x19d6, 0x19db),
    ("PS0000", 0x19db, 0x1a93),
    ("PS0000", 0x1a93, 0x1ada),
    ("PS0000", 0x1ada, 0x1adf),
    ("PS0000", 0x1adf, 0x1ebe),
    ("PS0000", 0x1f7e, 0x1fd0),
    ("PS0000", 0x1fd0, 0x20b2),
    ("PS0000", 0x20b2, 0x214d),
    ("PS0000", 0x214d, 0x2216),
    ("PS0000", 0x2216, 0x2296),
    ("PS0000", 0x2296, 0x2540),
    ("PS0000", 0x2540, 0x272f),
    ("PS0000", 0x273b, 0x276a),
    ("PS0000", 0x276a, 0x27b0),
    ("PS0000", 0x27b0, 0x2831),
    ("PS0000", 0x2839, 0x2bf7),
    ("PS0000", 0x2c51, 0x2cc3),
    ("PS0000", 0x2cc3, 0x2d42),
    ("PS0000", 0x2d42, 0x3000),
    ("PS0000", 0x3000, 0x3106),
    ("PS0000", 0x3106, 0x31b7),
    ("PS0000", 0x31b7, 0x35cc),
    ("PS0000", 0x35cc, 0x361e),
    ("PS0000", 0x3677, 0x36df),
    ("PS0000", 0x36df, 0x36f0),
    ("PS0000", 0x36f0, 0x3727),
    ("PS0000", 0x3727, 0x375a),
    ("PS0000", 0x375a, 0x377e),
    ("PS0000", 0x377e, 0x37f5),
    ("PS0000", 0x37f5, 0x3812),
    ("PS0000", 0x3812, 0x3890),
    ("PS0000", 0x3890, 0x3ad3),
    ("PS0000", 0x3ad3, 0x3c2f),
    ("PS0000", 0x3cb6, 0x3cc9),
    ("PS0000", 0x3cc9, 0x3cdd),
    ("PS0000", 0x3cdd, 0x3d4e),
    ("PS0000", 0x3d4e, 0x3d64)
]

PRESETS["ord55"] = (TPATH, 55, ORD55_FUNCS)

ORD56_FUNCS = [
    ("PT0000", 0x0000, 0x006d),
    ("PT0000", 0x00e8, 0x01b0),
    ("PT0000", 0x0304, 0x0389),
    ("PT0000", 0x0389, 0x0441),
    ("PT0000", 0x0441, 0x04f9),
    ("PT0000", 0x04f9, 0x05ae),
    ("PT0000", 0x05ae, 0x0697),
    ("PT0000", 0x0697, 0x06f9),
    ("PT0000", 0x06f9, 0x0767),
    ("PT0000", 0x0767, 0x07cf),
    ("PT0000", 0x07cf, 0x0831),
    ("PT0000", 0x0831, 0x0870),
    ("PT0000", 0x0870, 0x0a2d),
    ("PT0000", 0x0a2d, 0x0a4a),
    ("PT0000", 0x0a4a, 0x0a67),
    ("PT0000", 0x0a67, 0x0a84),
    ("PT0000", 0x0a84, 0x0aa1),
    ("PT0000", 0x0aa1, 0x0acb),
    ("PT0000", 0x0acb, 0x0ae8)
]

PRESETS["ord56"] = (TPATH, 56, ORD56_FUNCS)

RESYNC = 8   # clean-run length that certifies a resync
MAXSKIP = 40


def resync(data, tmask, img, mmask, t, m, zhi):
    """Try to recover alignment after a divergence. Returns (dt, dm) skips,
    or (1, 1) if nothing certifies (treat as 1:1 garbage)."""
    for k in range(1, MAXSKIP + 1):          # module-only bytes (skip in m)
        if m + k >= len(img):
            break
        if all(t + j < zhi and m + k + j < len(img)
               and not tmask[t + j] and not mmask[m + k + j]
               and data[t + j] == img[m + k + j] for j in range(RESYNC)):
            return 0, k
    for k in range(1, MAXSKIP + 1):          # target-only bytes (skip in t)
        if t + k >= zhi:
            break
        if all(t + k + j < zhi and m + j < len(img)
               and not tmask[t + k + j] and not mmask[m + j]
               and data[t + k + j] == img[m + j] for j in range(RESYNC)):
            return k, 0
    return 1, 1


def measure(data, tmask, img, mmask, zlo, zhi, m0, lead=0):
    # lead = target bytes at zone start with NO module counterpart:
    # comparable, hard-missed, walked past (app-window2 extension).
    t, m = zlo + lead, m0
    hard = comp = lead
    tmaskd = mmaskd = 0
    divs = []          # (toff, tbyte, mbyte)
    skips = []         # (toff, 'module+2B' | 'target+3B') resync events
    while t < zhi and m < len(img):
        if tmask[t] or mmask[m]:
            if tmask[t]:
                tmaskd += 1
            if mmask[m]:
                mmaskd += 1
            t += 1
            m += 1
            continue
        comp += 1
        if data[t] == img[m]:
            hard += 1
            t += 1
            m += 1
        else:
            divs.append((t, data[t], img[m]))
            dt, dm = resync(data, tmask, img, mmask, t, m, zhi)
            if (dt, dm) != (1, 1):
                skips.append((t, f"m+{dm}" if dm else f"t+{dt}"))
            t += dt
            m += dm
    return hard, comp, tmaskd, mmaskd, divs, skips


def main():
    # app-window2 2026-10-20: preset + optional work dir override.
    #   python3 appc_zone.py [main16|main16x|hh16] [workdir]
    preset = sys.argv[1] if len(sys.argv) > 1 else "main16"
    workdir = sys.argv[2] if len(sys.argv) > 2 else WORK
    tpath, tdef_ord, funcs = PRESETS[preset]
    segs = {}   # tord -> (data, tmask, index)

    print(f"== appc_zone preset={preset} target={tpath} work={workdir}")
    print(f"{'func':9s} {'span':8s} {'msz':>4s} {'plc':>3s} {'anch':>4s} "
          f"{'hard':>5s} {'comp':>5s} {'pct':>7s} {'Tmsk':>4s} {'Mmsk':>4s} "
          f"{'div':>3s} {'skips'}")
    for row in funcs:
        if len(row) == 4:
            name, tord, zlo, zhi = row
        else:
            name, zlo, zhi = row
            tord = tdef_ord
        if tord not in segs:
            data, fixups, _ = OM.ne_seg_with_fixups(tpath, tord)
            n = len(data)
            tmask = bytearray(n)
            for off, span in fixups:
                for k in range(off, min(off + span, n)):
                    tmask[k] = 1
            segs[tord] = (data, tmask, OM.build_index(data, tmask))
        data, tmask, index = segs[tord]
        path = os.path.join(workdir, name + ".OBJ")
        if not os.path.exists(path):
            print(f"{name:9s} 0x{zlo:04x}:0x{zhi:04x} ---- NO OBJ IN WORK DIR")
            continue
        ms, _, _, _, _ = OM.parse_lib(path)
        rows = []
        for mod in ms:
            for si in sorted(mod["segs"]):
                img = mod["segs"][si]
                if len(img) < OM.NG:
                    continue
                mmask = bytearray(len(img))
                for pos in mod["wild"].get(si, set()):
                    if pos < len(img):
                        mmask[pos] = 1
                for pos in mod["holes"].get(si, set()):
                    if pos < len(img):
                        mmask[pos] = 1
                pls = OM.match_module_seg(data, tmask, index, img, mmask)
                if not pls:
                    continue
                merged = OM.merge_placements([pl + (1,) for pl in pls])
                rows.append((len(img), len(pls), merged, img, mmask, si, mod))
        if not rows:
            print(f"{name:9s} 0x{zlo:04x}:0x{zhi:04x} ---- NO PLACEMENT ANYWHERE")
            continue
        # prefer a placement anchored at zlo; else a merged range that
        # CONTAINS zlo (module offset mapped through the range); else a
        # range that starts RIGHT of zlo — the zone head then has no
        # module counterpart and counts as comparable-but-missed (lead).
        pick = None
        for mlen, npls, merged, img, mmask, si, mod in rows:
            for tl, tr, ql, qr, hard_, seg in merged:
                if tl == zlo:
                    pick = (mlen, npls, img, mmask, si, ql, tl, "on")
                    break
            if pick:
                break
        if pick is None:
            for mlen, npls, merged, img, mmask, si, mod in rows:
                for tl, tr, ql, qr, hard_, seg in merged:
                    if tl < zlo < tr:
                        pick = (mlen, npls, img, mmask, si,
                                ql + (zlo - tl), tl, "in")
                        break
                if pick:
                    break
        if pick is None:
            for mlen, npls, merged, img, mmask, si, mod in rows:
                for tl, tr, ql, qr, hard_, seg in merged:
                    if zlo < tl:
                        pick = (mlen, npls, img, mmask, si, ql, tl, "pre")
                        break
                if pick:
                    break
        if pick is None:
            mlen, npls, merged, img, mmask, si, mod = rows[0]
            tl0 = merged[0][0] if merged else -1
            print(f"{name:9s} 0x{zlo:04x}:0x{zhi:04x} {mlen:4d} {npls:3d} "
                  f"0x{tl0:04x} ---- NO ON-TARGET ANCHOR (placements elsewhere)")
            continue
        mlen, npls, img, mmask, si, ql, tl, tag = pick
        m0 = ql - (tl - zlo) if tag == "pre" else ql
        lead = 0
        if m0 < 0:
            lead, m0 = -m0, 0
        hard, comp, tmaskd, mmaskd, divs, skips = measure(
            data, tmask, img, mmask, zlo, zhi, m0, lead)
        pct = 100.0 * hard / comp if comp else 0.0
        sk = ",".join(f"0x{t:04x}:{s}" for t, s in skips) or "-"
        print(f"{name:9s} 0x{zlo:04x}:0x{zhi:04x} {mlen:4d} {npls:3d}  {tag:4s} "
              f"{hard:5d} {comp:5d} {pct:6.2f}% {tmaskd:4d} {mmaskd:4d} "
              f"{len(divs):3d} {sk}")
        for t, tb, mb in divs:
            print(f"          div 0x{t:04x}  T:{tb:02x} M:{mb:02x}")


if __name__ == "__main__":
    main()
