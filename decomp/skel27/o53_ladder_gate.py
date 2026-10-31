#!/usr/bin/env python3
"""o53_ladder_gate.py - the ord-53 band-ladder TRANCHE-1+2 dry gate
(lane BccLadder, ticket 009-m16-ladder, run 20261027-1100).

HOST-SIDE.  Runs against CMPWIN7-produced OBJs BEFORE any CUT link.
Imports the pilot's laws BY VALUE (o53_band_gate census + resync
walk; obj_gate OMF parser; fixdiff NE reader) - o53_band_gate.py is
NEVER edited.

The CMPWIN8 dry window (--obj override, main(); T3 wiring 063/066):

  python3 decomp/skel27/o53_ladder_gate.py --obj .vm/work/CMPWIN8/OBJ

  (the T3 stems + seat T33CAR/T33GRG carves gate against the CMPWIN8
  boot products; the T1/T2 rows report "no OBJ" there - their green
  lives in the default CMPWIN7 run below).

Tranche-1 TUs (the 1732-cell vendor module family, shared Times seat
DGROUP 0x3cfc):

  TU   file          iso window        seg            len   rows
  Z    O53T32Z.C   57:[3cfc,3d04)   _DATA (8 B)      8     0
  A    O53T32A.C   53:[1732,17c8)   SEG53C code    150     st2a0 x2 + st5 x1
  B    O53T32B.C   53:[1804,1887)   SEG53C code    131     st2a0 x2 + st5 x1
  C    O53T32C.C   53:[18c3,19b9)   SEG53C code    246     st2a0 x3 + st5 x1
  D    O53T32D.C   53:[17c8,1804)   SEG53C data     60     st3 x3 + st5 x2
  E    O53T32E.C   53:[1887,18c3)   SEG53C data     60     st3 x3 + st5 x2

Open species rows (boot-1 measures, gate prints, NOT hard-failed):
  - the fd-0x46 pair words (A@0x13/0x16, B@0x13/0x16, C@0x13/0x16):
    authored as inline-asm `dw SYM`; the vendor species = NE OFFSET
    (load-deferred) + NE PTR32 (2-B loc5 site).
  - the data-TU self-seg slots (D@0x32/0x3a, E@0x32/0x3a): authored
    as 4-B far-ptr statics; the vendor = 2-B loc5 sites.  A +2 B
    length drift here is the documented iteration fork.
Hard layers (rc 2): per-TU segdefs/lengths, prologue species-strict
counts (grp-frame / own-_DATA target = the PERROR law), row census
counts, expected-missing Q4/P2 classes absent.

rc: 0 = GREEN (pending the seat tranche); 1 = byte/census diffs
(exact list); 2 = structural.  --pilot re-runs o53_band_gate on the
surviving CMPWIN6 OBJs first (by value, read-only).
"""
import os
import struct
import sys

REPO = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(REPO, "src2", "skel27"))
sys.path.insert(0, os.path.join(REPO, "src2", "tools"))

import obj_gate as og            # boot-validated OMF parser
import fixdiff as fd             # boot-validated NE/reloc reader
import o53_band_gate as bg       # the pilot's census + resync laws (BY VALUE)

W7 = os.path.join(REPO, ".vm", "work", "CMPWIN7", "OBJ")
ISO = os.path.join(REPO, "iso_extract", "MAIN16.DLL")

# stem -> (kind, iso-ord, lo, hi, ledata_len, prologue_offsets,
#          resync_sites(ledata), pair_sites, slot_sites, dd_count)
TUS = {
    "O53T32Z": ("data57", 57, 0x3CFC, 0x3D04, 8, [], [], [], 0),
    "O53T32A": ("code",   53, 0x1732, 0x17C8, 150, [0x01], [], [0x13, 0x16], 0),
    "O53T32B": ("code",   53, 0x1804, 0x1887, 131, [0x01], [0x43], [0x13, 0x16], 0),
    "O53T32C": ("code",   53, 0x18C3, 0x19B9, 246, [0x01, 0x84], [0x43], [0x13, 0x16], 0),
    "O53T32D": ("data",   53, 0x17C8, 0x1804, 60, [], [], [0x32, 0x3A], 3),
    "O53T32E": ("data",   53, 0x1887, 0x18C3, 60, [], [], [0x32, 0x3A], 3),
    # --- tranche 2: the 19B9 cell [0x19b9,0x1cd7) (readout 014 S4) ---
    "O53T32F": ("code",   53, 0x19B9, 0x1A12, 89,  [0x01], [], [], 0),
    "O53T32I": ("data",   53, 0x1A12, 0x1A2E, 28,  [], [], [0x1A], 1),
    "O53T32G": ("code",   53, 0x1A2E, 0x1B66, 312, [0x01, 0x124], [], [0x14, 0x17], 0),
    "O53T32J": ("data",   53, 0x1B66, 0x1B8C, 38,  [], [], [0x24], 2),
    "O53T32H": ("code",   53, 0x1B8C, 0x1CB1, 293, [0x01], [], [0x14, 0x17], 0),
    "O53T32K": ("data",   53, 0x1CB1, 0x1CD7, 38,  [], [], [], 6),
    # --- tranche 3 (035 sec.6; lanes T3a/T3b/T3c; readouts 046 S4, 047 S3,
    # 048 S4).  pairs = pair_sites U slot_sites (the 9-field gate shape).
    # T3a: cells 0000 [0x0000,0x06fb) ---
    "O53T330A": ("code",   53, 0x0048, 0x00DE, 150, [0x01], [],     [0x13, 0x16], 0),
    "O53T330B": ("code",   53, 0x011A, 0x019D, 131, [0x01], [0x43], [0x13, 0x16], 0),
    "O53T330C": ("code",   53, 0x01D9, 0x025C, 131, [0x01], [0x43], [0x13, 0x16], 0),
    "O53T330D": ("data",   53, 0x0000, 0x0048,  72, [],    [],     [0x36, 0x3E, 0x46], 3),
    "O53T330E": ("data",   53, 0x00DE, 0x011A,  60, [],    [],     [0x32, 0x3A], 3),
    "O53T330F": ("data",   53, 0x019D, 0x01D9,  60, [],    [],     [0x32, 0x3A], 3),
    "O53T332A": ("code",   53, 0x04E8, 0x0572, 138, [0x01], [0x64], [], 0),
    "O53T332B": ("code",   53, 0x0572, 0x05CB,  89, [0x01], [],     [], 0),
    "O53T332C": ("code",   53, 0x05CB, 0x05FF,  52, [0x01], [],     [], 0),
    "O53T332D": ("code",   53, 0x05FF, 0x0617,  24, [0x01], [],     [], 0),
    "O53T332E": ("code",   53, 0x0617, 0x06A2, 139, [0x01], [0x6A], [], 0),
    "O53T332F": ("code",   53, 0x06A2, 0x06FB,  89, [0x01], [],     [], 0),
    # T3b: cells 06FB [0x06fb,0x0a00) + 0A00 [0x0a00,0x0cb2) ---
    "O53T333A": ("code",   53, 0x06FB, 0x072F,  52, [0x01], [], [], 2),
    "O53T333B": ("code",   53, 0x072F, 0x074B,  28, [0x01], [], [], 1),
    # O53T333C/O53T333G RETIRED from the gate (CEO steering, 2026-10-27):
    # boot-falsified BCC species -> the TASM carves T33CAR/T33GRG own the
    # windows [0x074b,0x081b) / [0x08d7,0x0a00); the .C files stay in
    # skel27/ as inert derivation records (no TUS row, no SRC_CHECKS key).
    "O53T333D": ("code",   53, 0x081B, 0x0888, 109, [0x01], [], [], 4),
    "O53T333E": ("code",   53, 0x0888, 0x08BF,  55, [0x01], [], [], 2),
    "O53T333F": ("code",   53, 0x08BF, 0x08D7,  24, [0x01], [], [], 1),
    # --- the TASM carves (060/061/070 class).  TWO gate kinds: "tasm"
    # = the HOST-SIDE source gate (gate_one eval_asm; true pre-boot,
    # T337CT row below), "tasmobj" = the post-boot OBJ gate (the CEO's
    # staged TASM product; SEG53C segdef len + LEDATA vs iso window).
    "T33CAR":  ("tasmobj", 53, 0x074B, 0x081B, 208, [], [], [], 0),
    "T33GRG":  ("tasmobj", 53, 0x08D7, 0x0A00, 297, [], [], [], 0),
    # --- the DGROUP seat TU (035 S3 T3 form; gate_one kind "data57z") ---
    "O53T25CZ": ("data57z", 57, 0x38CC, 0x3CCD, 1025, [], [], [], 0),
    "O53T334A": ("code",   53, 0x0A00, 0x0A96, 150, [0x01], [], [0x13, 0x16], 6),
    "O53T334B": ("data",   53, 0x0A96, 0x0AD2,  60, [], [], [0x32, 0x3A], 3),
    "O53T334C": ("code",   53, 0x0AD2, 0x0B55, 131, [0x01], [], [0x13, 0x16], 4),
    "O53T334D": ("data",   53, 0x0B55, 0x0B91,  60, [], [], [0x32, 0x3A], 3),
    "O53T334E": ("code",   53, 0x0B91, 0x0C14, 131, [0x01], [], [0x13, 0x16], 4),
    "O53T334F": ("code",   53, 0x0C14, 0x0CB2, 158, [0x01], [], [], 4),
    # T3c: cells 0CB2/10A5/13C0 [0x0cb2,0x1732); 6B/7C merged code+data ---
    "O53T335A": ("code",   53, 0x0CB2, 0x0D2E, 124, [0x01], [], [], 0),
    "O53T335B": ("data",   53, 0x0D2E, 0x0D52,  36, [], [], [0x22], 1),
    "O53T335C": ("code",   53, 0x0D52, 0x0E3C, 234, [0x01], [], [0x13, 0x16], 0),
    "O53T335D": ("data",   53, 0x0E3C, 0x0EB8, 124, [], [], [0x62, 0x6A, 0x72, 0x7A], 7),
    "O53T335E": ("code",   53, 0x0EB8, 0x10A5, 493, [0x01], [], [0x14, 0x17], 0),
    "O53T336A": ("data",   53, 0x10A5, 0x110B, 102, [], [], [0x4C, 0x54, 0x5C, 0x64], 4),
    "O53T336B": ("code",   53, 0x110B, 0x129F, 404, [0x01], [], [0x13, 0x16, 0x182, 0x192], 2),
    "O53T336C": ("code",   53, 0x129F, 0x13C0, 289, [0x01], [], [0x13, 0x16], 0),
    "O53T337A": ("code",   53, 0x13C0, 0x140F,  79, [0x01, 0x38], [], [], 0),
    "O53T337B": ("data",   53, 0x140F, 0x1449,  58, [], [], [0x28, 0x38], 2),
    # 070 split: the 337C TU is FN-ONLY [0x1449,0x1654) (523 B; the tail
    # run retired to the TASM carve T337CT below - the 060 file-scope
    # asm{} block crashed BCC at compile).  pairs [0x13,0x16] keep; the
    # slot sites 0x2D7/0x2DF/0x2E7 moved to the carve (window-relative
    # 0xCC/0xD4/0xDC).  dds 13 = the 13 fn far-call st3 rows (the 14th,
    # the 1:47c9 corridor call, is the 058 pure literal - no fixup;
    # informational only for kind=code, enforced by the boot OBJ print).
    "O53T337C": ("code",   53, 0x1449, 0x1654, 523, [0x01], [], [0x13, 0x16], 13),
    # TASM carve (the T33GRG species, readout 061): kind "tasm" gates the
    # .ASM SOURCE itself via obj_gate.eval_asm - 0-drift vs the iso slice
    # (fixup operands masked), pub census >= 17, emitted 222 B, mask
    # census 28 dd x4 = 112 (the 3 slot sites 0xCC/0xD4/0xDC are iso
    # 0xffff PARK literals per the twin rows O53_13C0:201-202 - DB rows,
    # no fixups), C-spelled seat pinning.  Host-side
    # TRUE gate: no OBJ, no boot needed.
    "T337CT":   ("tasm",   53, 0x1654, 0x1732, 222, [], [], [], 28),
 }


def seg_by_class(m, name, cls):
    """First segdef index whose NAME matches and CLASS matches (the data TUs
    carry a DATA-class SEG53C alongside a 0-size CODE-class one)."""
    for idx, sd in m.segdefs.items():
        if sd["name"] == name and sd["class"] == cls:
            return idx
    return None


# --- --src: HOST-SIDE source-structural checks (boot-2 iteration, 024) ---
# The OBJ-side census below consumes the STAGED boot products; --src checks
# the authored SOURCES against the boot-2 closed laws so the boot request
# carries a measurable pre-boot row.  Existing OBJ-side paths are untouched.
SRC_CHECKS = {
    "O53T32A": [("} O53T_frm;", 1),
                ("WORD pad1[6];", 1),
                ("char pad2[16];", 1),
                ("O53T_frm.flag = 6;", 1),
                ("O53T_frm.flag = 0x0e;", 2),
                ("O53T_frm.flag = 0x16;", 1),
                ("O53T_frm.lvar += 4;", 1),
                ("O1_4106", 0),
                ("volatile char O53T_pad", 0),
                ("db 0c7h, 046h, 0dch", 0),
                ("db 083h, 046h, 0eah", 0),
                ("db 0b8h, 02eh, 000h", 0)],
    "O53T32B": [("} O53T_frm;", 1),
                ("WORD pad1[6];", 1),
                ("char pad2[16];", 1),
                ("O53T_frm.flag = 6;", 2),
                ("O53T_frm.flag = 0x0e;", 1),
                ("O53T_frm.lvar += 4;", 1),
                ("O1_4106", 0),
                ("volatile char O53T_pad", 0),
                ("db 0c7h, 046h, 0dch", 0),
                ("db 0b8h, 02eh, 000h", 0),
                ("call far ptr Op53Title1", 1)],
    "O53T32C": [("} O53T_frm;", 1),
                ("WORD pad1[6];", 1),
                ("char pad2[16];", 1),
                ("O53T_frm.flag = 6;", 2),
                ("O53T_frm.flag = 0x0e;", 1),
                ("O53T_frm.lvar += 4;", 1),
                ("O1_4106", 0),
                ("volatile char O53T_pad", 0),
                ("db 0c7h, 046h, 0dch", 0),
                ("db 033h, 0c0h", 0),
                ("call far ptr O1_402a", 1),
                ("call far ptr O53_1832", 1)],
    # T1/T2 class retune (readout 038): the data TUs carry the far-data
    # pragmas and far-qualified statics (BC++ -zESEG53C -zFCODE + -zR_DATA;
    # the WORD-cast slot spelling keeps its far storage qualifier).
    "O53T32Z": [("#pragma option -zC*", 1),
                ("char sTimes3CFC[]", 1)],
    "O53T32D": [("#pragma option -zR_DATA", 1),
                ("#pragma option -zESEG53C", 1),
                ("#pragma option -zFCODE", 1),
                ("WORD far O53T32D_s5a = (unsigned)&O53T_q1;", 1),
                ("WORD far O53T32D_s5b = (unsigned)&O53T_q3;", 1),
                ("void far * far", 0)],
    "O53T32E": [("#pragma option -zR_DATA", 1),
                ("#pragma option -zESEG53C", 1),
                ("#pragma option -zFCODE", 1),
                ("WORD far O53T2_s5a = (unsigned)&O53T2_q1;", 1),
                ("WORD far O53T2_s5b = (unsigned)&O53T2_q3;", 1),
                ("void far * far", 0)],
    # --- tranche 2 (readout 030): the 19B9 cell laws ---
    "O53T32F": [("struct", 0),                     # frame 0: NO frame struct
                ("O1_4106", 0),                    # chkstk is BCC-generated
                ("call far ptr O7_0303", 1),
                ("call far ptr O1_3f8a", 1),
                ("db 026h, 0c7h, 047h, 002h, 000h, 000h", 1),   # Q4 park literal
                ("db 083h, 0c4h, 004h, 05eh", 1)],  # the trailing pop si
    "O53T32I": [("#pragma option -zR_DATA", 1),
                ("#pragma option -zESEG53C", 1),
                ("#pragma option -zFCODE", 1),
                ("WORD far O53TI_s5 = (unsigned)&O53TI_q1;", 1),
                ("void far * far", 0)],
    "O53T32G": [("} O53T_frm;", 1),
                ("char pad0[26];", 1),             # flag@+0x1a -> bp-0x24
                ("char pad2[32];", 1),
                ("O53T_frm.flag = 6;", 1),
                ("O1_4106", 0),
                ("db 0c7h, 046h, 0dch", 0),
                ("dw O53TI_q2", 1)],
    "O53T32J": [("#pragma option -zR_DATA", 1),
                ("#pragma option -zESEG53C", 1),
                ("#pragma option -zFCODE", 1),
                ("WORD far O53TJ_s5 = (unsigned)&O53TJ_q1;", 1),
                ("void far * far", 0)],
    "O53T32H": [("} O53T_frm;", 1),
                ("WORD pad0[6];", 1),              # flag@+0x0c -> bp-0x34
                ("char pad1[48];", 1),
                ("O53T_frm.flag = 6;", 1),
                ("O1_4106", 0),
                ("db 0c7h, 046h, 0cch", 0),
                ("dw O53TJ_q3", 1)],
    "O53T32K": [("#pragma option -zR_DATA", 1),
                ("#pragma option -zESEG53C", 1),
                ("#pragma option -zFCODE", 1),
                ("(void far *)O29_16ef", 1),
                ("(void far *)0", 1),              # the literal null DD
                ("(void far *)Op53_19b9", 1),
                ("(void far *)Op53_1a2e", 1),
                ("(void far *)Op53_1b51", 1),
                ("(void far *)Op53_1b8c", 1)],
    # --- tranche 3 (046 S4 proposed needles + 047/048 survival spellings) ---
    "O53T25CZ": [("#pragma option -zC*", 1),
                 ("char O53T25CZ[1025]", 1)],
    "O53T330A": [("dw O53T33D_q1", 1), ("dw O53T33D_q4", 1),
                 ("O53T_frm.flag = 6;", 1), ("O53T_frm.flag = 0x0e;", 2),
                 ("O53T_frm.flag = 0x16;", 1), ("O53T_frm.lvar += 4;", 1)],
    "O53T330B": [("dw O53T33D_q1", 1), ("dw O53T33E_q4", 1),
                 ("O53T_frm.flag = 6;", 2), ("O53T_frm.flag = 0x0e;", 1),
                 ("O53T_frm.lvar += 4;", 1)],
    "O53T330C": [("dw O53T33D_q1", 1), ("dw O53T33F_q4", 1),
                 ("O53T_frm.flag = 6;", 2), ("O53T_frm.flag = 0x0e;", 1),
                 ("O53T_frm.lvar += 4;", 1)],
    "O53T330D": [("#pragma option -zR_DATA", 1), ("#pragma option -zESEG53C", 1),
                 ("#pragma option -zFCODE", 1),
                 ("WORD far O53T33D_s5a = (unsigned)&O53T33D_q1;", 1),
                 ("WORD far O53T33D_s5b = (unsigned)&O53T33D_q2;", 1),
                 ("WORD far O53T33D_s5c = (unsigned)&O53T33D_q3;", 1)],
    "O53T330E": [("#pragma option -zR_DATA", 1), ("#pragma option -zESEG53C", 1),
                 ("#pragma option -zFCODE", 1),
                 ("WORD far O53T33E_s5a = (unsigned)&O53T33E_q1;", 1),
                 ("WORD far O53T33E_s5b = (unsigned)&O53T33E_q3;", 1)],
    "O53T330F": [("#pragma option -zR_DATA", 1), ("#pragma option -zESEG53C", 1),
                 ("#pragma option -zFCODE", 1),
                 ("WORD far O53T33F_s5a = (unsigned)&O53T33F_q1;", 1),
                 ("WORD far O53T33F_s5b = (unsigned)&O53T33F_q3;", 1)],
    "O53T332A": [("&O53_0947", 1), ("call far ptr Op53_05ff", 1),
                 ("void far *p", 1)],
    "O53T332B": [("&O53_0947", 1)],
    "O53T332E": [("call far ptr Op53_072f", 1),
                 ("db 026h, 0c7h, 047h, 002h, 000h, 000h", 1)],
    "O53T332F": [("db 026h, 0c7h, 047h, 002h, 000h, 000h", 1)],
    "O53T333A": [("call far ptr O44_2c2b", 1)],
    "O53T333C": [("call far ptr O1_47c9", 1)],
    "O53T333G": [("#pragma option -zR_DATA", 1), ("#pragma option -zESEG53C", 1),
                 ("#pragma option -zFCODE", 1),
                 ("dw        _O53_09b8", 1)],
    "O53T334A": [("} O53T_frm;", 1), ("O53T_frm.flag = 6;", 1),
                 ("O53T_frm.flag = 0x0e;", 2), ("O53T_frm.flag = 0x16;", 1),
                 ("dw O53_09b8", 1), ("dw O53_09e2", 1)],
    "O53T334B": [("#pragma option -zR_DATA", 1), ("#pragma option -zESEG53C", 1),
                 ("#pragma option -zFCODE", 1),
                 ("WORD far O53T334B_s5a = (unsigned)&O53_0a96;", 1),
                 ("WORD far O53T334B_s5b = (unsigned)&O53_0aae;", 1)],
    "O53T334C": [("dw O53_09b8", 1), ("dw O53_0abc", 1),
                 ("O53T_frm.flag = 6;", 2), ("O53T_frm.flag = 0x0e;", 1)],
    "O53T334D": [("#pragma option -zR_DATA", 1), ("#pragma option -zESEG53C", 1),
                 ("#pragma option -zFCODE", 1),
                 ("WORD far O53T334D_s5a = (unsigned)&O53_0b55;", 1),
                 ("WORD far O53T334D_s5b = (unsigned)&O53_0b6d;", 1)],
    "O53T334E": [("dw O53_09b8", 1), ("dw O53_0b7b", 1),
                 ("O53T_frm.flag = 6;", 2), ("O53T_frm.flag = 0x0e;", 1)],
    "O53T334F": [("seg O53_1676", 2)],
    "O53T335A": [("&O53_1676[2];", 1), ("&O53_1676[25];", 1)],
    "O53T335B": [("#pragma option -zR_DATA", 1), ("#pragma option -zESEG53C", 1),
                 ("#pragma option -zFCODE", 1),
                 ("WORD far O53T35B_s50 = (unsigned)&O53T35B_a52;", 1)],
    "O53T335C": [("dw O53_09b8", 1)],
    "O53T335D": [("#pragma option -zR_DATA", 1), ("#pragma option -zESEG53C", 1),
                 ("#pragma option -zFCODE", 1),
                 ("WORD far O53T35D_s9e = (unsigned)&O53T35D_h1;", 1),
                 ("WORD far O53T35D_sb6 = (unsigned)&O53T35D_h7;", 1)],
    "O53T335E": [("dw O53_09b8", 1)],
    "O53T336A": [("#pragma option -zR_DATA", 1), ("#pragma option -zESEG53C", 1),
                 ("#pragma option -zFCODE", 1),
                 ("WORD far O53T36A_sf1 = (unsigned)&O53T36A_q2;", 1),
                 ("WORD far O53T36A_s09 = (unsigned)&O53T36A_q4;", 1)],
    "O53T336B": [("dw SEG O8_1bf3", 1), ("dw SEG O8_1bbf", 1),
                 ("dw O8_1bf3", 1)],
    "O53T336C": [("dw O53_09b8", 1)],
    "O53T337B": [("#pragma option -zR_DATA", 1), ("#pragma option -zESEG53C", 1),
                 ("#pragma option -zFCODE", 1),
                 ("WORD far O53T37B_s37 = (unsigned)&O53T37B_q1;", 1),
                 ("WORD far O53T37B_s47 = (unsigned)&O53T37B_q2;", 1)],
    # 070: fn-only TU.  The 060-rekeyed vt needle ("far ptr O8_1fdf")
    # retired WITH the tail block (it counts x0 in the stripped .C) and
    # re-keys into the T337CT carve row below.  The four survivors are
    # fn rows: the 058 corridor literal + the SEG survival spellings.
    "O53T337C": [("dw SEG O8_1a05", 1), ("dw SEG O8_19d1", 1),
                 ("dw O8_1a05", 1),
                 ("db 09ah, 0ffh, 0ffh, 000h, 000h", 1)],
    # TASM carve source laws (readout 070).  src_check's /* */ strip is
    # a no-op on .ASM, so these are case-exact row spellings counted in
    # the RAW text - the carve header comments must not repeat them.
    "T337CT":   [("FAR PTR _O8_1fdf", 1),                # wired vt entry 0
                 ("DD      FAR PTR _Op53_16de", 1),      # in-block forward dd
                 ("db 0ffh, 0ffh, 000h, 000h", 1),       # the P2 park literal
                 ("DB      0ffh, 0ffh", 3),              # the 3 slot parks (0x1720/0x1728/0x1730)
                 ("@Op53_1654$qnv", 1)],                 # twin mangled alias
}


def src_check():
    import re
    rc = 0
    srcdir = os.path.dirname(os.path.abspath(__file__))
    for stem, checks in SRC_CHECKS.items():
        path = os.path.join(srcdir, stem + ".C")
        if not os.path.exists(path):
            # TASM carves (T33GRG form) gate their .ASM source instead;
            # the /* */ strip below is a no-op on ; comments (needles
            # are case-exact row spellings, authored comment-free).
            asmp = os.path.join(srcdir, stem + ".ASM")
            if not os.path.exists(asmp):
                print(f"SRC FAIL {stem}: no .C/.ASM source")
                rc = 2
                continue
            path = asmp
        text = open(path).read()
        code = re.sub(r"/\*.*?\*/", "", text, flags=re.S)   # strip comments
        bad = []
        for needle, want in checks:
            got = code.count(needle)
            if got != want:
                bad.append(f"{needle!r} x{got} (want {want})")
        if bad:
            print(f"SRC FAIL {stem}: " + "; ".join(bad))
            rc = 2
        else:
            print(f"SRC OK {stem}")
    print(f"--src rc={rc} " + ("(all authored laws present)" if rc == 0
                              else "(fix the source rows above)"))
    return rc


def gate_one(stem, spec):
    kind, ordn, lo, hi, want_len, pros, resyncs, pairs, dds = spec
    path = os.path.join(W7, stem + ".OBJ")
    print(f"\n===== {stem} ({kind}) iso {ordn}:[{lo:04x},{hi:04x}) want {want_len} B =====")
    if kind == "tasm":
        # TASM carve gate (readout 070; the T33GRG 061 species): the
        # .ASM IS the artifact.  eval_asm re-parses the authored rows
        # (DB-verbatim + masked dd/dw fixup operands), the image
        # compares 0-drift against the iso slice, the publics must
        # number >= 17 and pin to their C-spelled iso seats.  Host-side
        # TRUE gate: no OBJ product, no boot involved.
        import re as _re
        asmpath = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                               stem + ".ASM")
        img, mask, labels, pubmap, extrns, segrefs, fprefs = \
            og.eval_asm(asmpath)
        rc = 0
        masked = sum(mask)
        print(f"carve source: {asmpath}")
        print(f"  emitted {len(img)} B, {masked} fixup-masked "
              f"(want {dds} dd x4 + {len(pairs)} dw x2 = "
              f"{dds * 4 + len(pairs) * 2})")
        if len(img) != want_len:
            print(f"CENSUS FAIL: emitted {len(img)} B != {want_len}")
            rc = 1
        if masked != dds * 4 + len(pairs) * 2:
            print("CENSUS FAIL: fixup-mask census (the dd/dw row shape)")
            rc = 1
        print(f"  extdefs {len(extrns)}, seg-refs {len(segrefs)}, "
              f"FP rows {len(fprefs)}")
        want = fd.load_ne(ISO, ordn)["seg"][lo:hi]
        runs = og.diff_runs(img, want, bytes(mask))
        n = sum(e - s for s, e, _, _ in runs)
        if runs:
            rc = 1
            print(f"DRIFT {n} B in {len(runs)} runs:")
            for s, e, a, b in runs[:40]:
                print(f"   +{s:04x} [{e - s}B] obj={a:02x} tgt={b:02x}")
            if len(runs) > 40:
                print(f"   ... {len(runs) - 40} more runs")
        else:
            print(f"  0-drift vs iso (mask-aware, {masked} masked B)")
        if len(pubmap) < 17:
            print(f"CENSUS FAIL: {len(pubmap)} publics (want >= 17)")
            rc = 2
        else:
            print(f"  publics {len(pubmap)} (want >= 17), seats:")
            for nm, off in pubmap.items():
                print(f"    {nm} @ {lo + off:#06x}")
                pm = _re.match(r"^_?Op?(\d+)_([0-9A-Fa-f]{1,4})$", nm)
                if pm:
                    pseg, pofs = int(pm.group(1)), int(pm.group(2), 16)
                    if pseg != ordn or lo + off != pofs:
                        # NOTE, not a gate: the twin's own row-granular
                        # labels may sit +-1 of the name seat (T33GRG
                        # _O53_09e2@0x09e1, 061-accepted).  The HARD
                        # seat pin rides the mangled @Op<seg>_<ofs>$
                        # aliases through obj_gate main's OPENAME
                        # check; the drift check owns the bytes.
                        print(f"    SEAT NOTE: {nm} label "
                              f"{lo + off:#06x} vs name seat "
                              f"{pseg}:{pofs:04x}")
        return rc
    if not os.path.exists(path):
        print("STRUCTURAL: no OBJ (boot CMPWIN7 first)")
        return 2
    rc = 0
    m = og.parse_obj(path)
    print("segdefs:", {k: (v["name"], v["class"], v["len"])
                      for k, v in m.segdefs.items()})
    # class-aware SEG53C resolution.  Code TUs: the first CODE-class
    # SEG53C segdef.  Data TUs: the SEG53C-named segdef that owns LEDATA
    # content - pre-retune that was the DATA-class one (the DGROUP GRPDEF
    # defect, boot-#1); post-retune (readout 038) it is the far
    # SEG53C/CODE segdef (-zESEG53C -zFCODE, no group).  Either artifact
    # generation gates byte-identically.
    if kind == "code":
        code = seg_by_class(m, "SEG53C", "CODE")
    else:
        code = None
        for idx, sd in m.segdefs.items():
            if sd["name"] == "SEG53C" and \
                    len(bytes(m.images.get(idx, b""))) > 0:
                code = idx
                break
        if code is None:
            code = seg_by_class(m, "SEG53C", "DATA")
    dat = m.seg("_DATA")
    if kind == "data57z":
        # the DGROUP seat TU (035 S3 T3 form): _DATA == iso ord-57
        # [0x38cc,0x3ccd) (1,025 zeros), PUBDEF O53T25CZ (underscore law),
        # _TEXT 0-len (the 038 first-appearance law).  The zeros side is
        # ALSO asserted by o53_band_gate's seat-OBJ mode, called by value.
        if dat is None:
            print("STRUCTURAL FAIL: _DATA missing")
            return 2
        img = bytes(m.images[dat])
        ne = fd.load_ne(ISO, 57)
        want = ne["seg"][lo:hi]
        if img != want:
            diffs = [(k, img[k], want[k]) for k in range(min(len(img), len(want)))
                     if img[k] != want[k]]
            print(f"BYTE DIFFS: {len(diffs)} {diffs[:8]} (lens {len(img)} vs {len(want)})")
            rc = 1
        else:
            print(f"_DATA: {len(img)} B seat payload byte-exact "
                  f"(the DGROUP anchor [{lo:#06x},{hi:#06x}))")
        pubs = [p[2] for p in m.pubs]
        if not any(p.lstrip("_") == "O53T25CZ" for p in pubs):
            print("CENSUS FAIL: PUBDEF O53T25CZ missing (the ZC1 bind)")
            rc = 2
        else:
            print("PUBDEF O53T25CZ present (underscore law)")
        txt = m.seg("_TEXT")
        if txt is not None and m.segdefs[txt]["len"] != 0:
            print(f"SEAT FAIL: _TEXT len {m.segdefs[txt]['len']} != 0 "
                  "(the 038 first-appearance law)")
            rc = 2
        else:
            print("_TEXT: 0-len OK (the 038 first-appearance law)")
        print("o53_band_gate seat-OBJ mode (by value):")
        bg.OBJ = path
        rc = max(rc, bg.main())
        return rc

    if kind == "tasmobj":
        # the TASM carves (T33CAR/T33GRG class, POST-BOOT): SEG53C
        # segdef len == window bytes; LEDATA image == iso seg-53 window
        # byte-exact under the fixup-span mask (the twin verbatim law);
        # pubs/extdefs printed, no census beyond length + bytes.  (The
        # pre-boot SOURCE gate is kind "tasm" above - 070 split the
        # kinds when T337CT needed a true host-side row.)
        sd = None
        for idx, s in m.segdefs.items():
            if s["name"] == "SEG53C":
                sd = idx
                break
        if sd is None:
            print("STRUCTURAL FAIL: SEG53C missing")
            return 2
        slen = m.segdefs[sd]["len"]
        print(f"SEG53C segdef len: {slen} (want {want_len})")
        if slen != want_len:
            print("CENSUS FAIL: SEG53C segdef length")
            rc = 1
        img = bytes(m.images.get(sd, b""))
        if len(img) != want_len:
            print(f"CENSUS FAIL: LEDATA length {len(img)} (want {want_len})")
            rc = 1
        ne = fd.load_ne(ISO, ordn)
        band = ne["seg"][lo:hi]
        omask = bytearray(max(len(img), 1))
        for f in [g for g in bg.census(m) if g[0] == sd]:
            if f[3] is None:
                continue
            for k in range(f[3]):
                if f[2] + k < len(omask):
                    omask[f[2] + k] = 1
        imask = bytearray(len(band))
        for r in ne["recs"]:
            if lo <= r["soff"] < hi:
                for k in range(r["span"]):
                    if r["soff"] - lo + k < len(imask):
                        imask[r["soff"] - lo + k] = 1
        diffs = [(k, img[k], band[k]) for k in range(min(len(img), len(band)))
                 if not omask[k] and not imask[k] and img[k] != band[k]]
        if len(img) != len(band):
            print(f"LENGTH: LEDATA {len(img)} vs iso-window {len(band)} "
                  f"(delta {len(img) - len(band)})")
        if diffs:
            print(f"BYTE DIFFS: {len(diffs)}")
            for k, a, bb in diffs[:40]:
                print(f"   LEDATA 0x{k:04x} obj={a:02x} iso={bb:02x} "
                      f"(iso ~0x{lo + k:04x})")
            rc = 1
        else:
            print("residual byte diffs: 0 (fixup-span mask-aware)")
        print("pubs:", [p[2] for p in m.pubs])
        print("extdefs:", m.extdefs)
        return rc

    if kind == "data57":
        if dat is None:
            print("STRUCTURAL FAIL: _DATA missing")
            return 2
        img = bytes(m.images[dat])
        # the seat payload via the NE reader (ord 57)
        ne = fd.load_ne(ISO, 57)
        want = ne["seg"][lo:hi]
        if img != want:
            diffs = [(k, img[k], want[k]) for k in range(min(len(img), len(want)))
                     if img[k] != want[k]]
            print(f"BYTE DIFFS: {len(diffs)} {diffs[:8]} (lens {len(img)} vs {len(want)})")
            rc = 1
        else:
            print(f"_DATA: {len(img)} B seat payload byte-exact (Times anchor)")
        pubs = [p[2] for p in m.pubs]
        # BCC underscore law (014 fix-pass 1): the OBJ renders the pubdef as
        # `_sTimes3CFC`; the bare `sTimes3CFC` demanded by the 25 live o54
        # EXTDEFs is the CEO's wall re-bind (mint/alias), byte-invisible here.
        if not any(p.lstrip("_") == "sTimes3CFC" for p in pubs):
            print("CENSUS FAIL: PUBDEF sTimes3CFC missing (the 25 o54 demands)")
            rc = 2
        else:
            print("PUBDEF sTimes3CFC present")
        return rc

    if code is None:
        print("STRUCTURAL FAIL: SEG53C missing")
        return 2
    img = bytes(m.images[code])
    # the OBJ LEDATA carries +1 B per same-seg call site (the pre-TLINK
    # 9a+4B form; the pilot law: 653 = 632 + 20 tbl + 1 unlinked call)
    want_obj = want_len + len(resyncs)
    print(f"SEG53C LEDATA len: {len(img)} (want {want_obj} = {want_len} "
          f"iso + {len(resyncs)} unlinked same-seg calls)")
    if len(img) != want_obj:
        print("CENSUS FAIL: LEDATA length")
        rc = 1
    if kind == "code" and dat is not None \
            and len(bytes(m.images.get(dat, b""))) != 0:
        print("CENSUS FAIL: code TU _DATA must be 0-len (the anchor law)")
        rc = 2

    fx = bg.census(m)
    mine = [f for f in fx if f[0] == code]
    # prologue anchors: loc2-span2 riding a B8 immediate, dynamically,
    # EXCLUDING the authored pair sites (a dw operand after b8 mimics
    # the same shape - the pair species is the open row, not a
    # prologue)
    pro = [f for f in mine if f[1] == 2 and f[3] == 2
           and f[2] >= 1 and img[f[2] - 1] == 0xB8
           and f[2] not in pairs]
    ok_pro = [f for f in pro if f[4] == 0 and f[5] == 1 and f[6] == 1
              and f[7] == 4 and dat is not None and f[8] == dat]
    print(f"fixups total SEG53C: {len(mine)}")
    print(f"  prologue anchors: {len(pro)} @ {[hex(f[2]) for f in pro]}; "
          f"species-strict (grp/_DATA): {len(ok_pro)} (want {len(pros)})")
    if kind == "code" and len(pro) != len(pros):
        print("CENSUS FAIL: prologue count")
        rc = 2
    if kind == "code" and len(ok_pro) != len(pros):
        print("CENSUS FAIL: prologue anchors species-strict "
              "(the PERROR law: F=0 frame=GRDEF fdat=1 targ=SEGDEF "
              "tdat=own _DATA)")
        rc = 2
    for f in pro:
        if f not in ok_pro:
            print(f"    SPECIES NOTE @ {hex(f[2])}: F={f[4]} frame={f[5]} "
                  f"fdat={f[6]} targ={f[7]} tdat={f[8]}")
    ptr = [f for f in mine if f[1] == 3 and f[3] == 4]
    print(f"  far POINTER (st3 class): {len(ptr)} (D/E want {dds})")
    if kind == "data" and len(ptr) != dds:
        print("CENSUS FAIL: run DD count")
        rc = 1
    pairf = [f for f in mine if f[1] in (2, 5)
             and f[2] in pairs]
    print(f"  pair/species rows at the dw/slot sites: {len(pairf)} "
          f"@ {[hex(f[2]) for f in pairf]} (want {len(pairs)}; "
          f"open species row)")
    if kind == "data":
        # slot mpo shape printed, not hard-failed (the species is the
        # open row); with mpo = operand START the authored slots sit
        # at the table sites
        slots = [f for f in mine if f[2] in pairs]
        print(f"  slot law: {len(slots)} fixups at the slot sites "
              f"{[hex(f[2]) for f in slots]} "
              f"(vendor = 2-B loc5 [mpo,mpo+2); 4-B pair = the A-side)")

    # byte walk, mask-aware
    ne = fd.load_ne(ISO, ordn)
    band = ne["seg"][lo:hi]
    omask = bytearray(max(len(img), 1))
    for f in mine:
        if f[3] is None:
            continue
        # plain span mask (BccPilot boot-13: loc5 mpo = operand START,
        # like every loc - the earlier end-form law was retracted)
        for k in range(f[3]):
            if f[2] + k < len(omask):
                omask[f[2] + k] = 1
    imask = bytearray(len(band))
    for r in ne["recs"]:
        if lo <= r["soff"] < hi:
            for k in range(r["span"]):
                if r["soff"] - lo + k < len(imask):
                    imask[r["soff"] - lo + k] = 1
    # prologue imms: OBJ 00 00 vs iso ff ff -> mask both halves
    for p0 in pros:
        for k in (0, 1):
            omask[p0 + k] = 1
            imask[p0 + k] = 1
    diffs = []
    rs = sorted(resyncs)
    k = 0
    ib = 0
    while k < len(img):
        if rs and k == rs[0]:
            if img[k] == 0x9A:
                # the pre-TLINK far-call form: opcode 9a + 4 masked
                # operand bytes vs the iso's rendered 0e e8 + rel16
                # (4 B) - skip the opcode comparison, resync strides.
                k += 5
                ib += 4
                rs.pop(0)
                continue
            if img[k] == 0x0E:
                k += 4
                ib += 4
                rs.pop(0)
                continue
        if ib >= len(band):
            diffs.append((k, img[k], None))
            k += 1
            continue
        if not omask[k] and not imask[ib] and img[k] != band[ib]:
            diffs.append((k, img[k], band[ib]))
        k += 1
        ib += 1
    shift = sum(1 for s in resyncs if img[s] == 0x9A)
    if shift:
        print(f"same-seg resync sites: {shift} (OBJ 9a+4B vs iso 0e e8+rel16)")
    if len(img) - shift != len(band):
        print(f"LENGTH: LEDATA {len(img)} - {shift} resync vs iso-window "
              f"{len(band)} (delta {len(img) - shift - len(band)})")
    if diffs:
        print(f"BYTE DIFFS: {len(diffs)}")
        for k, a, bb in diffs[:40]:
            print(f"   LEDATA 0x{k:04x} obj={a:02x} "
                  + (f"iso={bb:02x} (iso ~0x{lo + k:04x})" if bb is not None
                     else "iso=<past window>"))
        rc = 1
    else:
        print("residual byte diffs: 0 (mask-aware)")

    print("pubs:", [p[2] for p in m.pubs][:12])
    print("extdefs:", m.extdefs)
    return rc


def main():
    if "--obj" in sys.argv:                       # the CMPWIN8 dry window
        _i = sys.argv.index("--obj")
        globals()["W7"] = sys.argv[_i + 1]
        print(f"OBJ dir override: {W7}")
    if "--src" in sys.argv:
        return src_check()
    if "--pilot" in sys.argv:
        for nm in ("O53T25A.OBJ", "O53T25C.OBJ", "O53T25CO.OBJ"):
            p = os.path.join(REPO, ".vm", "work", "CMPWIN6", "OBJ", nm)
            if os.path.exists(p):
                print(f"===== pilot OBJ pass-through: {nm} =====")
                bg.OBJ = p
                bg.main()
    rcs = {}
    for stem, spec in TUS.items():
        rcs[stem] = gate_one(stem, spec)
    print("\n===== LADDER TRANCHE-1+2 VERDICT =====")
    for stem, r in rcs.items():
        print(f"  {stem}: rc={r}")
    worst = max(rcs.values())
    print(f"rc={worst} " + ("(GREEN pending the seat tranche)" if worst == 0
                            else "(DIFFS/STRUCTURAL - see above)"))
    return worst


if __name__ == "__main__":
    sys.exit(main())
