; U4FF1B30.ASM - UNLOCK.EXE ord-29 cell [0x14ff,0x1b30) (1585 B of 11756; seg 29 gid 0x10e0, census).
; NEAR TWIN (re-measured this round, the exe_twin.py law): equal len 11,756; fixup tables IDENTICAL (182/182); data differs at 838 B in 239 clusters of the per-binary DGROUP-immediate class (
;         [0x0045,0x0047) [0x00c7,0x00c9) [0x00d5,0x00d7) [0x00e7,0x00e9)
;         [0x0129,0x012b) [0x0172,0x0174) [0x019f,0x01a1) [0x01b4,0x01bd)
;         [0x01c5,0x01c7) [0x01cf,0x01d1) [0x0265,0x0267) [0x027b,0x0284)
;         [0x028c,0x028e) [0x0299,0x02a4) [0x02e5,0x02e7) [0x02f8,0x02fa)
;         [0x0328,0x032a) [0x033d,0x0343) [0x036d,0x036f) [0x0377,0x037d)
;         [0x038b,0x0392) [0x0608,0x060e) [0x061f,0x0621) [0x062f,0x0639)
;         [0x0650,0x0652) [0x0662,0x066a) [0x0690,0x0696) [0x06a8,0x06aa)
;         [0x06b9,0x06c3) [0x06db,0x06dd) [0x06ee,0x06f6) [0x070f,0x0711)
;         [0x071d,0x0723) [0x072e,0x0741) [0x0752,0x075a) [0x0763,0x0765)
;         [0x076e,0x0770) [0x07a6,0x07ac) [0x07b7,0x07b9) [0x07d0,0x07d6)
;         [0x07e0,0x07eb) [0x0800,0x0806) [0x082b,0x0831) [0x083d,0x0846)
;         [0x0851,0x0853) [0x085f,0x0861) [0x0869,0x086b) [0x087c,0x087e)
;         [0x0887,0x08a4) [0x08c6,0x08d0) [0x08db,0x08e3) [0x08eb,0x08ed)
;         [0x08fb,0x08fd) [0x0906,0x0908) [0x0931,0x0933) [0x0955,0x0957)
;         [0x0962,0x096f) [0x097a,0x0987) [0x0994,0x099a) [0x09a9,0x09b1)
;         [0x09d1,0x09d7) [0x09e0,0x09e2) [0x0a23,0x0a47) [0x0a70,0x0a72)
;         [0x0a8a,0x0a8c) [0x0abe,0x0ac0) [0x0ac9,0x0acf) [0x0b06,0x0b08)
;         [0x0b14,0x0b1a) [0x0b3a,0x0b3c) [0x0b56,0x0b61) [0x0b6f,0x0b71)
;         [0x0b8a,0x0b8c) [0x0b9a,0x0b9c) [0x0bac,0x0bae) [0x0be8,0x0bf3)
;         [0x0c0e,0x0c10) [0x0c1c,0x0c1e) [0x0c28,0x0c32) [0x0c40,0x0c46)
;         [0x0c5a,0x0c6b) [0x0c74,0x0c7c) [0x0c93,0x0c95) [0x0ca3,0x0ca9)
;         [0x0cb5,0x0cb7) [0x0cd5,0x0cde) [0x0cf8,0x0cfa) [0x0d12,0x0d14)
;         [0x0d21,0x0d27) [0x0d42,0x0d44) [0x0d55,0x0d5b) [0x0d82,0x0d88)
;         [0x0dca,0x0dd0) [0x0e30,0x0e32) [0x0e42,0x0e44) [0x0e53,0x0e59)
;         [0x0e6b,0x0e71) [0x0ea1,0x0ea7) [0x0eb3,0x0eb5) [0x0ee0,0x0ee2)
;         [0x0efd,0x0f03) [0x0f1d,0x0f1f) [0x0f3b,0x0f44) [0x0f55,0x0f57)
;         [0x0f62,0x0f68) [0x0f77,0x0f89) [0x0fb1,0x0fb3) [0x0fc5,0x0fd3)
;         [0x0fde,0x0fe0) [0x1003,0x1005) [0x1030,0x1036) [0x1065,0x1067)
;         [0x1080,0x1082) [0x10c6,0x10c8) [0x10d9,0x10df) [0x10fe,0x1100)
;         [0x1111,0x1113) [0x111e,0x1124) [0x1133,0x1145) [0x116c,0x1172)
;         [0x117e,0x1184) [0x11b2,0x11b4) [0x11ca,0x11cc) [0x11f8,0x11fe)
;         [0x1228,0x122a) [0x14eb,0x14ed) [0x151d,0x151f) [0x1540,0x1542)
;         [0x158d,0x158f) [0x163f,0x1641) [0x1680,0x1682) [0x1705,0x1707)
;         [0x174a,0x1750) [0x17ae,0x17b4) [0x1816,0x181c) [0x1880,0x1882)
;         [0x18e4,0x18e6) [0x1971,0x1973) [0x19ca,0x19d0) [0x19ef,0x19f5)
;         [0x1a09,0x1a0f) [0x1a40,0x1a42) [0x1a59,0x1a5b) [0x1a7d,0x1a83)
;         [0x1a9e,0x1aa4) [0x1ac6,0x1aef) [0x1afa,0x1afc) [0x1b07,0x1b0f)
;         [0x1b1b,0x1b23) [0x1b42,0x1b48) [0x1b54,0x1b6d) [0x1b76,0x1b7c)
;         [0x1b86,0x1b90) [0x1b9f,0x1bae) [0x1bd0,0x1bd6) [0x1be0,0x1be6)
;         [0x1c1d,0x1c1f) [0x1c32,0x1c49) [0x1c53,0x1c55) [0x1d16,0x1d1c)
;         [0x2091,0x2093) [0x20a6,0x20ac) [0x20c4,0x20d7) [0x20e0,0x20e2)
;         [0x217b,0x217d) [0x219a,0x21a5) [0x21ad,0x21bb) [0x21d7,0x21dd)
;         [0x2215,0x221b) [0x2245,0x2247) [0x2251,0x2253) [0x2263,0x226a)
;         [0x2290,0x2296) [0x22a1,0x22a3) [0x230a,0x2323) [0x232c,0x233d)
;         [0x2348,0x234d) [0x2358,0x2370) [0x23ae,0x23b0) [0x240b,0x240d)
;         [0x2437,0x2439) [0x2465,0x2467) [0x24a0,0x24a2) [0x24be,0x24c6)
;         [0x24e8,0x24f3) [0x2508,0x2510) [0x2523,0x2525) [0x2535,0x2537)
;         [0x2540,0x2542) [0x2563,0x2565) [0x256f,0x2577) [0x2588,0x258a)
;         [0x25a4,0x25b3) [0x25bb,0x25bd) [0x25de,0x25e0) [0x25ed,0x25f7)
;         [0x2601,0x260b) [0x261a,0x2620) [0x2666,0x2668) [0x2671,0x2673)
;         [0x268b,0x268d) [0x26ac,0x26b2) [0x2734,0x2736) [0x27de,0x27e0)
;         [0x2810,0x2812) [0x282d,0x282f) [0x2838,0x283a) [0x2851,0x285b)
;         [0x286b,0x2875) [0x287d,0x2883) [0x28a5,0x28ab) [0x28be,0x28ed)
;         [0x290a,0x2910) [0x2921,0x2923) [0x292f,0x2938) [0x2943,0x295a)
;         [0x2962,0x296a) [0x298a,0x2990) [0x299f,0x29a1) [0x29ad,0x29af)
;         [0x2a02,0x2a04) [0x2a51,0x2a59) [0x2a62,0x2a77) [0x2a88,0x2a8e)
;         [0x2ab7,0x2abf) [0x2ad1,0x2ad3) [0x2b00,0x2b02) [0x2b21,0x2b23)
;         [0x2b9c,0x2b9e) [0x2bff,0x2c01) [0x2c9e,0x2ca0) [0x2ca9,0x2cb1)
;         [0x2d23,0x2d29) [0x2d33,0x2d39) [0x2d71,0x2d77) [0x2d7f,0x2d81)
;         [0x2d95,0x2d97) [0x2da7,0x2da9) [0x2dce,0x2dd0)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 73 fns (1E-class) 8,671 B + 30 runs 3,085 B = 11,756 checksum-true (both binaries, identical span tables); 182 fixups by-tgt 1:83 11:6 21:6 22:7 25:8 26:2 37:12 39:1 4:1 8:1 IMP:55; by-stype st3 166 / st5 16; 166 far-call sites.; 55 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 fb8d47a55e8ce27dadcbdf944a5fbcd2 fixups 22 span 1585 B
; DEBT CLASSES: st3 -> (1,*) CRT x83, (11,*) x6, (21,*) x6, (22,*) x7, (25,*) x8, (26,*) x2, (37,*) x12, (39,*) x1, (4,*) x1, (8,*) x1, (IMP,*) x39 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op29_* set); IMP:x55 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x16 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG29C group in both EXE RSPs target-offset order (this chain slots after the SEG28C cells and before the S43PB3A pad (SEG31C only; ticket 001-exe-w7, the S43PB3 split); DEF ordinal 29 by first appearance); BYTE SEGDEF at the 0x14ff start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_1a1e$qnv:FAR
        EXTRN   @Op22_060b$qnv:FAR
        EXTRN   @Op22_0689$qnv:FAR
        EXTRN   @Op25_1450$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR

SEG29C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG29C

FN14ff:
        DB 08ch                                        ; 0x14ff
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x1500
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x150c 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 006h, 08bh, 076h, 008h, 056h, 057h, 01eh, 068h, 0eeh, 01dh, 00eh ; 0x1511
        DB 0e8h, 0ddh, 0eah, 083h, 0c4h, 008h, 066h, 06ah, 039h ; 0x1520; e8 -> 0x0000 cross-cell
        CALL    FAR PTR @Op22_060b$qnv                 ; 0x1529 9a +st3 -> (22,0x060b) EMITTED
        DB 083h, 0c4h                                  ; 0x152e
        DB 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 013h, 0c7h, 006h ; 0x1530
        DB 012h, 019h, 04ch, 004h, 033h, 0d2h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1540
        DB 0cbh, 0c4h, 05eh, 0fah, 026h, 089h, 077h, 032h, 0c4h, 05eh, 0fah, 026h, 089h, 07fh, 034h, 056h ; 0x1550
        DB 00eh, 0e8h, 06fh, 0eeh, 083h, 0c4h, 002h, 0c4h, 05eh, 0fah, 026h, 089h, 057h, 00eh, 026h, 089h ; 0x1560; e8 -> 0x03d3 cross-cell
        DB 047h, 00ch, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 00ch, 000h, 075h, 021h, 0ffh, 076h, 0fch ; 0x1570
        DB 0ffh, 076h, 0fah                            ; 0x1580
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x1583 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 0c7h, 006h, 012h, 019h, 04dh ; 0x1588
        DB 004h, 033h, 0d2h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh ; 0x1590
        DB 0fah, 026h, 0ffh, 077h, 00eh, 026h, 0ffh, 077h, 00ch ; 0x15a0
        CALL    FAR PTR @Op21_1a1e$qnv                 ; 0x15a9 9a +st3 -> (21,0x1a1e) EMITTED
        DB 083h, 0c4h                                  ; 0x15ae
        DB 004h, 0c4h, 05eh, 0fah, 026h, 089h, 057h, 026h, 026h, 089h, 047h, 024h, 0c4h, 05eh, 0fah, 066h ; 0x15b0
        DB 026h, 081h, 07fh, 024h, 000h, 000h, 002h, 000h, 07eh, 026h, 0c4h, 05eh, 0fah, 026h, 080h, 04fh ; 0x15c0
        DB 038h, 020h, 0c4h, 05eh, 0fah, 066h, 026h, 0c7h, 047h, 008h, 000h, 000h, 000h, 000h, 08bh, 056h ; 0x15d0
        DB 0fch, 08bh, 046h, 0fah, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0e9h, 0a1h, 000h ; 0x15e0
        DB 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 024h, 000h, 07eh, 057h, 056h, 057h, 00eh, 0e8h, 067h ; 0x15f0; e8 -> 0x0468 cross-cell
        DB 0eeh, 083h, 0c4h, 004h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 075h ; 0x1600
        DB 03fh, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 00ch, 000h, 074h, 013h, 0c4h, 05eh, 0fah, 026h ; 0x1610
        DB 0ffh, 077h, 00eh, 026h, 0ffh, 077h, 00ch    ; 0x1620
        CALL    FAR PTR @Op25_1450$qnv                 ; 0x1627 9a +st3 -> (25,0x1450) EMITTED
        DB 083h, 0c4h, 004h, 0ffh                      ; 0x162c
        DB 076h, 0fch, 0ffh, 076h, 0fah                ; 0x1630
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x1635 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 0c7h, 006h, 012h          ; 0x163a
        DB 019h, 04dh, 004h, 033h, 0d2h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1640
        DB 0ebh, 03fh, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 00ch, 000h, 074h, 013h, 0c4h, 05eh, 0fah ; 0x1650
        DB 026h, 0ffh, 077h, 00eh, 026h, 0ffh, 077h, 00ch ; 0x1660
        CALL    FAR PTR @Op25_1450$qnv                 ; 0x1668 9a +st3 -> (25,0x1450) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x166d
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah          ; 0x1670
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x1676 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 0c7h, 006h                ; 0x167b
        DB 012h, 019h, 04dh, 004h, 033h, 0d2h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1680
        DB 0cbh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 00eh, 0e8h, 051h ; 0x1690; e8 -> 0x12f2 cross-cell
        DB 0fch, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 00dh, 033h, 0d2h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h ; 0x16a0
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05fh, 05eh, 08dh, 066h, 0feh ; 0x16b0
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x16c0
FN16c4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x16c4
        DB 000h                                        ; 0x16d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x16d1 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00eh, 026h, 0ffh, 077h ; 0x16d6
        DB 00ch, 00eh, 0e8h, 0e1h, 0edh, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h ; 0x16e0; e8 -> 0x04c6 cross-cell
        DB 07eh, 0fah, 000h, 075h, 01dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x16f0
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x16fb 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 0c7h, 006h, 012h, 019h, 04dh, 004h, 0b0h, 000h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x1700
        DB 04dh, 0cbh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h ; 0x1710; e8 -> 0x12f2 cross-cell
        DB 0d0h, 0fbh, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1720
FN172c:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x172c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1730
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1739 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b9h, 001h                                  ; 0x173e
        DB 000h, 0ebh, 03fh, 08bh, 0d9h, 0c1h, 0e3h, 002h, 08bh, 087h, 07ch, 06ch, 08bh, 097h, 07ah, 06ch ; 0x1740
        DB 089h, 046h, 0fch, 089h, 056h, 0fah, 0ebh, 022h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 008h ; 0x1750
        DB 066h, 03bh, 046h, 006h, 075h, 009h, 0b0h, 001h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h ; 0x1760
        DB 05eh, 0fah, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h ; 0x1770
        DB 0d7h, 041h, 083h, 0f9h, 004h, 07eh, 0bch, 0b0h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1780
FN1790:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1790
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x179d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b9h, 001h, 000h, 0ebh, 03fh, 08bh, 0d9h, 0c1h, 0e3h, 002h, 08bh, 087h, 07ch, 06ch ; 0x17a2
        DB 08bh, 097h, 07ah, 06ch, 089h, 046h, 0fch, 089h, 056h, 0fah, 0ebh, 022h, 0c4h, 05eh, 0fah, 066h ; 0x17b0
        DB 026h, 08bh, 047h, 00ch, 066h, 03bh, 046h, 006h, 075h, 009h, 0b0h, 001h, 08dh, 066h, 0feh, 01fh ; 0x17c0
        DB 05dh, 04dh, 0cbh, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 066h, 083h ; 0x17d0
        DB 07eh, 0fah, 000h, 075h, 0d7h, 041h, 083h, 0f9h, 004h, 07eh, 0bch, 0b0h, 000h, 08dh, 066h, 0feh ; 0x17e0
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x17f0
FN17f4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x17f4
        DB 000h                                        ; 0x1800
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1801 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 0b9h, 001h, 000h, 0ebh, 03bh, 08bh ; 0x1806
        DB 0d9h, 0c1h, 0e3h, 002h, 08bh, 087h, 07ch, 06ch, 08bh, 097h, 07ah, 06ch, 089h, 046h, 0fch, 089h ; 0x1810
        DB 056h, 0fah, 0ebh, 01eh, 0c4h, 05eh, 0fah, 026h, 039h, 077h, 032h, 075h, 00ah, 0b0h, 001h, 05eh ; 0x1820
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 007h, 066h, 089h ; 0x1830
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 0dbh, 041h, 083h, 0f9h, 004h, 07eh, 0c0h, 0b0h ; 0x1840
        DB 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1850
FN1859:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1859
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; 0x1860
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1866 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 066h, 083h, 07eh, 006h                ; 0x186b
        DB 000h, 00fh, 084h, 02dh, 001h, 0ebh, 018h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 032h, 01eh, 068h ; 0x1870
        DB 0ffh, 01dh, 066h, 068h, 000h, 040h, 000h, 000h, 00eh, 0e8h, 089h, 0e7h, 083h, 0c4h, 00ah, 0c4h ; 0x1880; e8 -> 0x0015 cross-cell
        DB 05eh, 006h, 026h, 0f6h, 047h, 038h, 020h, 00fh, 095h, 0c0h, 00fh, 084h, 089h, 000h, 0c4h, 05eh ; 0x1890
        DB 006h, 066h, 026h, 08bh, 047h, 00ch, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 0c7h ; 0x18a0
        DB 047h, 00ch, 000h, 000h, 000h, 000h, 066h, 083h, 07eh, 0fah, 000h, 074h, 04ah, 0c4h, 05eh, 006h ; 0x18b0
        DB 026h, 083h, 07fh, 032h, 000h, 07ch, 021h, 0c4h, 05eh, 006h, 026h, 08bh, 05fh, 032h, 0c1h, 0fbh ; 0x18c0
        DB 004h, 003h, 0dbh, 0c4h, 076h, 006h, 026h, 08ah, 04ch, 032h, 080h, 0e1h, 00fh, 0b8h, 001h, 000h ; 0x18d0
        DB 0d3h, 0e0h, 085h, 087h, 01ch, 06fh, 075h, 01fh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h ; 0x18e0; e8 -> 0x1790 intra-cell
        DB 09eh, 0feh, 083h, 0c4h, 004h, 00ah, 0c0h, 075h, 00eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x18f0
        CALL    FAR PTR @Op25_1450$qnv                 ; 0x18ff 9a +st3 -> (25,0x1450) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 008h, 000h ; 0x1904
        DB 074h, 013h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h ; 0x1910
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x191d 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 06dh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 008h, 000h ; 0x1922
        DB 074h, 062h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0fah, 0c4h, 05eh ; 0x1930
        DB 006h, 066h, 026h, 0c7h, 047h, 008h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 083h, 07fh ; 0x1940
        DB 032h, 000h, 07ch, 021h, 0c4h, 05eh, 006h, 026h, 08bh, 05fh, 032h, 0c1h, 0fbh, 004h, 003h, 0dbh ; 0x1950
        DB 0c4h, 076h, 006h, 026h, 08ah, 04ch, 032h, 080h, 0e1h, 00fh, 0b8h, 001h, 000h, 0d3h, 0e0h, 085h ; 0x1960
        DB 087h, 01ch, 06fh, 075h, 01fh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0adh, 0fdh, 083h ; 0x1970; e8 -> 0x172c intra-cell
        DB 0c4h, 004h, 00ah, 0c0h, 075h, 00eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x1980
        CALL    FAR PTR @Op25_1450$qnv                 ; 0x198c 9a +st3 -> (25,0x1450) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1991
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x199a 9a +st3 -> (37,0x0833) EMITTED
        DB 083h                                        ; 0x199f
        DB 0c4h, 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x19a0
FN19aa:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x19aa
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h    ; 0x19b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x19b7 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0beh, 001h, 000h                      ; 0x19bc
        DB 0e9h, 08dh, 000h, 08bh, 0deh, 0c1h, 0e3h, 002h, 08bh, 087h, 07ch, 06ch, 08bh, 097h, 07ah, 06ch ; 0x19c0
        DB 089h, 046h, 0fch, 089h, 056h, 0fah, 089h, 046h, 0f8h, 089h, 056h, 0f6h, 0ebh, 037h, 0c4h, 05eh ; 0x19d0
        DB 0fah, 026h, 08bh, 047h, 002h, 026h, 08bh, 017h, 08bh, 0deh, 0c1h, 0e3h, 002h, 089h, 087h, 07ch ; 0x19e0
        DB 06ch, 089h, 097h, 07ah, 06ch, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 05ah, 0feh, 083h ; 0x19f0; e8 -> 0x1859 intra-cell
        DB 0c4h, 004h, 08bh, 0deh, 0c1h, 0e3h, 002h, 08bh, 087h, 07ch, 06ch, 08bh, 097h, 07ah, 06ch, 089h ; 0x1a00
        DB 046h, 0fch, 089h, 056h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 00dh, 0c4h, 05eh, 0fah, 026h ; 0x1a10
        DB 0f6h, 047h, 038h, 010h, 00fh, 095h, 0c0h, 075h, 0b5h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 01fh ; 0x1a20
        DB 0ebh, 01dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 01eh, 068h ; 0x1a30
        DB 014h, 01eh, 066h, 068h, 000h, 040h, 000h, 000h, 00eh, 0e8h, 0c9h, 0e5h, 083h, 0c4h, 010h, 046h ; 0x1a40; e8 -> 0x0015 cross-cell
        DB 083h, 0feh, 004h, 00fh, 08eh, 06ch, 0ffh, 01eh, 068h, 03fh, 01eh, 00eh, 0e8h, 0a1h, 0e5h, 083h ; 0x1a50; e8 -> 0x0000 cross-cell
        DB 0c4h, 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1a60
FN1a6a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x1a6a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1a70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1a76 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0a1h, 01eh, 019h, 00bh                ; 0x1a7b
        DB 006h, 020h, 019h, 075h, 025h, 033h, 0f6h, 0ebh, 01ch, 066h, 068h, 000h, 040h, 000h, 000h ; 0x1a80
        CALL    FAR PTR @Op22_0689$qnv                 ; 0x1a8f 9a +st3 -> (22,0x0689) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 0deh, 0c1h, 0e3h, 002h, 089h, 097h, 016h, 06eh ; 0x1a94
        DB 089h, 087h, 014h, 06eh, 046h, 083h, 0feh, 006h, 07ch, 0dfh, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x1aa0
FN1aaf:
        DB 08ch                                        ; 0x1aaf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1ab0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1abb 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 00eh, 0e8h, 0a5h, 0ffh, 0a1h, 022h, 019h, 0a3h, 074h, 06ch, 08bh, 01eh, 074h, 06ch, 0c1h ; 0x1ac0; e8 -> 0x1a6a intra-cell
        DB 0e3h, 002h, 08bh, 087h, 016h, 06eh, 08bh, 097h, 014h, 06eh, 0a3h, 020h, 019h, 089h, 016h, 01eh ; 0x1ad0
        DB 019h, 066h, 0c7h, 006h, 06ch, 06ch, 000h, 000h, 000h, 000h, 066h, 0c7h, 006h, 070h, 06ch, 000h ; 0x1ae0
        DB 000h, 000h, 000h, 0beh, 001h, 000h, 0ebh, 02eh, 08bh, 01eh, 074h, 06ch, 06bh, 0dbh, 00ah, 08bh ; 0x1af0
        DB 0c6h, 003h, 0c0h, 003h, 0d8h, 0c7h, 087h, 098h, 06ch, 000h, 000h, 08bh, 01eh, 074h, 06ch, 06bh ; 0x1b00
        DB 0dbh, 014h, 08bh, 0c6h, 0c1h, 0e0h, 002h, 003h, 0d8h, 0c7h, 087h, 0d6h, 06ch, 000h, 000h, 0c7h ; 0x1b10
        DB 087h, 0d4h, 06ch, 000h, 000h, 046h, 083h, 0feh, 004h, 07eh, 0cdh, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x1b20

SEG29C  ENDS
        END
