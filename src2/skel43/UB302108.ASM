; UB302108.ASM - UNLOCK.EXE ord-29 cell [0x1b30,0x2108) (1496 B of 11756; seg 29 gid 0x10e0, census).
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
; zone md5 c23294fe53ce22130c0359e2837cb300 fixups 23 span 1496 B
; DEBT CLASSES: st3 -> (1,*) CRT x83, (11,*) x6, (21,*) x6, (22,*) x7, (25,*) x8, (26,*) x2, (37,*) x12, (39,*) x1, (4,*) x1, (8,*) x1, (IMP,*) x39 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op29_* set); IMP:x55 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x16 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG29C group in both EXE RSPs target-offset order (this chain slots after the SEG28C cells and before the S43PB3A pad (SEG31C only; ticket 001-exe-w7, the S43PB3 split); DEF ordinal 29 by first appearance); WORD SEGDEF at the 0x1b30 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   HMEMCPY:FAR
        EXTRN   __AHSHIFT:FAR

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op1_1410$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_1c3d$qnv:FAR
        EXTRN   @Op22_054e$qnv:FAR
        EXTRN   @Op26_0000$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR

SEG29C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG29C

FN1b30:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1b30
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000d 9a +st3 -> (1,0x41cb) X2942
        DB 0a1h, 06ch, 06ch, 00bh, 006h, 06eh, 06ch, 075h, 008h, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x1b41
        DB 0ebh, 05eh, 0ffh, 006h, 022h, 019h, 0a1h, 022h, 019h, 03dh, 006h, 000h, 07ch, 006h, 0c7h, 006h ; 0x1b50
        DB 022h, 019h, 000h, 000h, 066h, 0ffh, 036h, 070h, 06ch, 01eh, 068h, 050h, 01eh, 00eh, 0e8h, 08fh ; 0x1b60; e8 -> 0x0000 cross-cell
        DB 0e4h, 083h, 0c4h, 008h, 08bh, 01eh, 074h, 06ch, 08ah, 087h, 00ch, 06eh, 098h, 03dh, 044h, 000h ; 0x1b70
        DB 074h, 01bh, 0ebh, 019h, 0ffh, 036h, 074h, 06ch, 01eh, 068h, 00ch, 06eh, 01eh, 068h, 067h, 01eh ; 0x1b80
        DB 066h, 068h, 080h, 004h, 000h, 000h, 00eh, 0e8h, 07bh, 0e4h, 083h, 0c4h, 00eh, 08bh, 01eh, 074h ; 0x1b90; e8 -> 0x0015 cross-cell
        DB 06ch, 0c6h, 087h, 00ch, 06eh, 070h, 066h, 08bh, 046h, 006h, 066h, 0a3h, 070h, 06ch, 0b0h, 001h ; 0x1ba0
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1bb0
FN1bb4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1bb4
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0091 9a +st3 -> (1,0x41cb) X2942
        DB 00eh, 0e8h, 0e6h, 0feh, 068h, 000h, 008h, 06ah, 000h, 0ffh, 036h ; 0x1bc5; e8 -> 0x1aaf cross-cell
        DB 020h, 019h, 0ffh, 036h, 01eh, 019h          ; 0x1bd0
        CALL    FAR PTR @Op1_1410$qnv             ; 0x00a7 9a +st3 -> (1,0x1410) X2942
        DB 083h, 0c4h, 008h, 066h, 0a1h                ; 0x1bdb
        DB 01eh, 019h, 066h, 0a3h, 06ch, 06ch, 0ebh, 000h, 066h, 068h, 000h, 008h, 000h, 000h, 00eh, 0e8h ; 0x1be0; e8 -> 0x1b30 intra-cell
        DB 03eh, 0ffh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x1bf0
FN1bf9:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1bf9
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; 0x1c00
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00d7 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 026h, 0f6h                ; 0x1c0b
        DB 047h, 038h, 020h, 00fh, 095h, 0c0h, 00fh, 084h, 099h, 000h, 066h, 083h, 03eh, 028h, 019h, 000h ; 0x1c10
        DB 075h, 02fh, 066h, 068h, 000h, 040h, 000h, 000h ; 0x1c20
        CALL    FAR PTR @Op22_054e$qnv                 ; 0x1c28 9a +st3 -> (22,0x054e) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x1c2d
        DB 089h, 016h, 02ah, 019h, 0a3h, 028h, 019h, 066h, 083h, 03eh, 028h, 019h, 000h, 075h, 012h, 06ah ; 0x1c30
        DB 000h, 01eh, 068h, 0b2h, 01eh, 01eh, 068h, 0a2h, 01eh ; 0x1c40
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x1c49 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h                                  ; 0x1c4e
        DB 00ah, 066h, 0a1h, 028h, 019h, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 0fch ; 0x1c50
        DB 0ffh, 076h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 014h, 0c4h, 05eh, 006h, 066h, 026h ; 0x1c60
        DB 003h, 047h, 018h, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00eh, 026h, 0ffh, 077h, 00ch ; 0x1c70
        CALL    FAR PTR @Op21_1c3d$qnv                 ; 0x1c80 9a +st3 -> (21,0x1c3d) EMITTED
        DB 083h, 0c4h, 010h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 030h, 008h ; 0x1c85
        DB 07eh, 01fh, 066h, 08bh, 046h, 00ah, 066h, 0bbh, 002h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h ; 0x1c90
        DB 0fbh, 066h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x1ca0
        CALL    FAR PTR @Op26_0000$qnv                 ; 0x1ca9 9a +st3 -> (26,0x0000) EMITTED
        DB 083h, 0c4h                                  ; 0x1cae
        DB 008h, 0ebh, 028h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 010h, 066h, 089h, 046h, 0fah, 0c4h ; 0x1cb0
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 014h, 066h, 00fh, 0a4h, 0c2h, 010h, 033h, 0dbh, 001h, 046h ; 0x1cc0
        DB 0fah, 013h, 0dah, 0b9h                 ; 0x1cd0
        DB      0ffh, 0ffh                     ; 0x01a4 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e3h, 001h, 05eh, 0fch, 08bh, 056h, 0fch, 08bh, 046h  ; 0x1cd6
        DB 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1ce0
FN1ce8:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1ce8
        DB 08eh, 0d8h, 0b8h, 02eh, 000h                ; 0x1cf0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01c6 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 066h, 083h, 07eh, 010h          ; 0x1cfa
        DB 000h, 074h, 00bh, 0c4h, 05eh, 010h, 066h, 026h, 0c7h, 007h, 000h, 000h, 000h, 000h, 08bh, 05eh ; 0x1d00
        DB 006h, 0c1h, 0e3h, 002h, 08bh, 087h, 07ch, 06ch, 08bh, 097h, 07ah, 06ch, 089h, 046h, 0fch, 089h ; 0x1d10
        DB 056h, 0fah, 0ebh, 013h, 0c4h, 05eh, 0fah, 026h, 080h, 04fh, 038h, 010h, 0c4h, 05eh, 0fah, 066h ; 0x1d20
        DB 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 01dh, 0c4h, 05eh ; 0x1d30
        DB 0fah, 066h, 026h, 08bh, 047h, 014h, 0c4h, 05eh, 0fah, 066h, 026h, 03bh, 047h, 020h, 07ch, 00bh ; 0x1d40
        DB 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 008h, 000h, 075h, 0c9h, 066h, 083h, 07eh, 0fah, 000h ; 0x1d50
        DB 074h, 018h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 008h, 000h, 075h, 00dh, 0ffh, 076h, 0fch ; 0x1d60
        DB 0ffh, 076h, 0fah, 00eh, 0e8h, 04dh, 0f9h, 083h, 0c4h, 004h, 066h, 083h, 07eh, 0fah, 000h, 00fh ; 0x1d70; e8 -> 0x16c4 cross-cell
        DB 084h, 06eh, 003h, 0c4h, 05eh, 0fah, 026h, 081h, 07fh, 02eh, 0e0h, 02eh, 07fh, 005h, 0b8h, 001h ; 0x1d80
        DB 000h, 0ebh, 003h, 0b8h, 002h, 000h, 066h, 098h, 066h, 089h, 046h, 0e2h, 066h, 0c7h, 046h, 0deh ; 0x1d90
        DB 002h, 000h, 000h, 000h, 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 030h, 0bbh, 008h, 000h, 099h, 0f7h ; 0x1da0
        DB 0fbh, 066h, 098h, 066h, 089h, 046h, 0dah, 066h, 0c7h, 046h, 0d6h, 002h, 000h, 000h, 000h, 066h ; 0x1db0
        DB 08bh, 046h, 00ch, 066h, 00fh, 0afh, 046h, 0dah, 066h, 00fh, 0afh, 046h, 0e2h, 066h, 08bh, 05eh ; 0x1dc0
        DB 0d6h, 066h, 00fh, 0afh, 05eh, 0deh, 066h, 099h, 066h, 0f7h, 0fbh, 066h, 089h, 046h, 0d2h, 0c4h ; 0x1dd0
        DB 05eh, 0fah, 066h, 026h, 08bh, 047h, 020h, 0c4h, 05eh, 0fah, 066h, 026h, 02bh, 047h, 014h, 066h ; 0x1de0
        DB 089h, 046h, 0eeh, 066h, 08bh, 046h, 0eeh, 066h, 03bh, 046h, 0d2h, 07eh, 008h, 066h, 08bh, 046h ; 0x1df0
        DB 0d2h, 066h, 089h, 046h, 0eeh, 066h, 0ffh, 076h, 0eeh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh ; 0x1e00
        DB 0e8h, 0e6h, 0fdh, 083h, 0c4h, 008h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 066h, 08bh, 046h, 0eeh ; 0x1e10; e8 -> 0x1bf9 intra-cell
        DB 066h, 099h, 066h, 0f7h, 07eh, 0dah, 066h, 089h, 046h, 0eah, 066h, 08bh, 046h, 0eah, 066h, 00fh ; 0x1e20
        DB 0afh, 046h, 0deh, 066h, 099h, 066h, 0f7h, 07eh, 0e2h, 066h, 089h, 046h, 0e6h, 066h, 08bh, 046h ; 0x1e30
        DB 0e6h, 066h, 00fh, 0afh, 046h, 0d6h, 066h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0e2h, 001h, 00fh ; 0x1e40
        DB 085h, 088h, 001h, 066h, 083h, 07eh, 0dah, 001h, 075h, 059h, 033h, 0ffh, 0c7h, 046h, 0d0h, 000h ; 0x1e50
        DB 000h, 0ebh, 044h, 08bh, 0c7h, 099h, 003h, 046h, 0f2h, 083h, 0d2h, 000h, 0b9h  ; 0x1e60
        DB      0ffh, 0ffh                     ; 0x033d +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h                                   ; 0x1e6f
        DB 0e2h, 003h, 056h, 0f4h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h, 0b4h, 000h, 005h, 080h, 0ffh ; 0x1e70
        DB 0c1h, 0e0h, 007h, 050h, 08bh, 046h, 0d0h, 099h, 003h, 0c0h, 0d1h, 0d2h, 003h, 046h, 008h, 083h ; 0x1e80
        DB 0d2h, 000h, 0b9h                       ; 0x1e90
        DB      0ffh, 0ffh                     ; 0x0363 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e2h, 003h, 056h, 00ah, 08bh, 0d8h, 08eh, 0c2h, 058h, 026h  ; 0x1e95
        DB 089h, 007h, 047h, 083h, 046h, 0d0h, 002h, 066h, 00fh, 0bfh, 0c7h, 066h, 03bh, 046h, 0eah, 07ch ; 0x1ea0
        DB 0b2h, 0ebh, 053h, 033h, 0ffh, 0c7h, 046h, 0d0h, 000h, 000h, 0ebh, 040h, 08bh, 0c7h, 099h, 003h ; 0x1eb0
        DB 0c0h, 0d1h, 0d2h, 003h, 046h, 0f2h, 083h, 0d2h, 000h, 0b9h  ; 0x1ec0
        DB      0ffh, 0ffh                     ; 0x039a +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e2h, 003h, 056h                 ; 0x1ecc
        DB 0f4h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08bh, 007h, 050h, 08bh, 046h, 0d0h, 099h, 003h, 0c0h, 0d1h ; 0x1ed0
        DB 0d2h, 003h, 046h, 008h, 083h, 0d2h, 000h, 0b9h  ; 0x1ee0
        DB      0ffh, 0ffh                     ; 0x03b8 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e2h, 003h, 056h, 00ah, 08bh     ; 0x1eea
        DB 0d8h, 08eh, 0c2h, 058h, 026h, 089h, 007h, 047h, 083h, 046h, 0d0h, 002h, 066h, 00fh, 0bfh, 0c7h ; 0x1ef0
        DB 066h, 03bh, 046h, 0eah, 07ch, 0b6h, 0c7h, 046h, 0d0h, 001h, 000h, 0ebh, 07ah, 08bh, 046h, 0d0h ; 0x1f00
        DB 048h, 099h, 003h, 0c0h, 0d1h, 0d2h, 003h, 046h, 008h, 083h, 0d2h, 000h, 0b9h  ; 0x1f10
        DB      0ffh, 0ffh                     ; 0x03ed +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h                                   ; 0x1f1f
        DB 0e2h, 003h, 056h, 00ah, 08bh, 0d8h, 08eh, 0c2h, 066h, 026h, 00fh, 0bfh, 007h, 066h, 050h, 08bh ; 0x1f20
        DB 046h, 0d0h, 040h, 099h, 003h, 0c0h, 0d1h, 0d2h, 003h, 046h, 008h, 083h, 0d2h, 000h, 0b9h  ; 0x1f30
        DB      0ffh, 0ffh                     ; 0x040f +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e2h, 003h, 056h, 00ah, 08bh, 0d8h, 08eh, 0c2h, 066h, 026h, 00fh, 0bfh, 007h, 066h  ; 0x1f41
        DB 08bh, 0d0h, 066h, 058h, 066h, 003h, 0c2h, 066h, 0bbh, 002h, 000h, 000h, 000h, 066h, 099h, 066h ; 0x1f50
        DB 0f7h, 0fbh, 066h, 050h, 08bh, 046h, 0d0h, 099h, 003h, 0c0h, 0d1h, 0d2h, 003h, 046h, 008h, 083h ; 0x1f60
        DB 0d2h, 000h, 0b9h                       ; 0x1f70
        DB      0ffh, 0ffh                     ; 0x0443 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e2h, 003h, 056h, 00ah, 08bh, 0d8h, 08eh, 0c2h, 066h, 058h  ; 0x1f75
        DB 026h, 089h, 007h, 083h, 046h, 0d0h, 002h, 066h, 00fh, 0bfh, 046h, 0d0h, 066h, 08bh, 056h, 0e6h ; 0x1f80
        DB 066h, 083h, 0c2h, 0feh, 066h, 03bh, 0c2h, 00fh, 08ch, 072h, 0ffh, 08bh, 046h, 0d0h, 048h, 099h ; 0x1f90
        DB 003h, 0c0h, 0d1h, 0d2h, 003h, 046h, 008h, 083h, 0d2h, 000h, 0b9h  ; 0x1fa0
        DB      0ffh, 0ffh                     ; 0x047b +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e2h, 003h                       ; 0x1fad
        DB 056h, 00ah, 08bh, 0d8h, 08eh, 0c2h, 026h, 08bh, 007h, 050h, 08bh, 046h, 0d0h, 099h, 003h, 0c0h ; 0x1fb0
        DB 0d1h, 0d2h, 003h, 046h, 008h, 083h, 0d2h, 000h, 0b9h  ; 0x1fc0
        DB      0ffh, 0ffh                     ; 0x0499 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e2h, 003h, 056h, 00ah           ; 0x1fcb
        DB 08bh, 0d8h, 08eh, 0c2h, 058h, 026h, 089h, 007h, 0e9h, 07fh, 000h, 066h, 083h, 07eh, 0dah, 001h ; 0x1fd0
        DB 075h, 04fh, 033h, 0ffh, 0ebh, 03fh, 08bh, 0c7h, 099h, 003h, 046h, 0f2h, 083h, 0d2h, 000h, 0b9h ; 0x1fe0
        DB      0ffh, 0ffh                     ; 0x04c0 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e2h, 003h, 056h, 0f4h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h, 0b4h, 000h  ; 0x1ff2
        DB 005h, 080h, 0ffh, 0c1h, 0e0h, 007h, 050h, 08bh, 0c7h, 099h, 003h, 0c0h, 0d1h, 0d2h, 003h, 046h ; 0x2000
        DB 008h, 083h, 0d2h, 000h, 0b9h           ; 0x2010
        DB      0ffh, 0ffh                     ; 0x04e5 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e2h, 003h, 056h, 00ah, 08bh, 0d8h, 08eh, 0c2h  ; 0x2017
        DB 058h, 026h, 089h, 007h, 047h, 066h, 00fh, 0bfh, 0c7h, 066h, 03bh, 046h, 0eah, 07ch, 0b7h, 0ebh ; 0x2020
        DB 029h, 066h, 083h, 07eh, 010h, 000h, 074h, 00dh, 0c4h, 05eh, 010h, 066h, 08bh, 046h, 0f2h, 066h ; 0x2030
        DB 026h, 089h, 007h, 0ebh, 015h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 0f4h, 0ffh, 076h ; 0x2040
        DB 0f2h, 066h, 0ffh, 076h, 0eeh                ; 0x2050
        CALL    FAR PTR HMEMCPY                   ; 0x0526 9a +st3 -> KERNEL.348 HMEMCPY
        DB 0ebh, 015h, 0ffh, 076h, 0f6h, 06ah          ; 0x205a
        DB 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h    ; 0x2060
        CALL    FAR PTR @Op1_1410$qnv             ; 0x0538 9a +st3 -> (1,0x1410) X2942
        DB 083h, 0c4h, 008h, 0ebh                      ; 0x206c
        DB 000h, 0c4h, 05eh, 0fah, 066h, 08bh, 046h, 0eeh, 066h, 026h, 001h, 047h, 014h, 0c4h, 05eh, 0fah ; 0x2070
        DB 066h, 026h, 08bh, 047h, 014h, 0c4h, 05eh, 0fah, 066h, 026h, 03bh, 047h, 020h, 07ch, 03bh, 08bh ; 0x2080
        DB 01eh, 074h, 06ch, 06bh, 0dbh, 00ah, 08bh, 046h, 006h, 003h, 0c0h, 003h, 0d8h, 0c4h, 076h, 0fah ; 0x2090
        DB 026h, 08bh, 044h, 036h, 089h, 087h, 098h, 06ch, 08bh, 01eh, 074h, 06ch, 06bh, 0dbh, 014h, 08bh ; 0x20a0
        DB 046h, 006h, 0c1h, 0e0h, 002h, 003h, 0d8h, 0c4h, 076h, 0fah, 026h, 08bh, 044h, 006h, 026h, 08bh ; 0x20b0
        DB 054h, 004h, 089h, 087h, 0d6h, 06ch, 089h, 097h, 0d4h, 06ch, 0ebh, 023h, 01eh, 068h, 00ch, 06eh ; 0x20c0
        DB 0ffh, 076h, 006h, 0ffh, 036h, 074h, 06ch, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 036h, 01eh, 068h ; 0x20d0
        DB 0fch, 01eh, 066h, 068h, 000h, 004h, 000h, 000h, 00eh, 0e8h, 029h, 0dfh, 083h, 0c4h, 012h, 0ebh ; 0x20e0; e8 -> 0x0015 cross-cell
        DB 008h, 066h, 0c7h, 046h, 0f6h, 000h, 000h, 000h, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 05fh ; 0x20f0
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2100

; DEBT rows:
;   0x1cd4 st5 -> IMPORT#2:113
;   0x1e6d st5 -> IMPORT#2:113
;   0x1e93 st5 -> IMPORT#2:113
;   0x1eca st5 -> IMPORT#2:113
;   0x1ee8 st5 -> IMPORT#2:113
;   0x1f1d st5 -> IMPORT#2:113
;   0x1f3f st5 -> IMPORT#2:113
;   0x1f73 st5 -> IMPORT#2:113
;   0x1fab st5 -> IMPORT#2:113
;   0x1fc9 st5 -> IMPORT#2:113
;   0x1ff0 st5 -> IMPORT#2:113
;   0x2015 st5 -> IMPORT#2:113

SEG29C  ENDS
        END
