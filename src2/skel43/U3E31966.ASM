; U3E31966.ASM - UNLOCK.EXE ord-25 cell [0x13e3,0x1966) (1411 B of 7999; seg 25 gid 0x10c0, census).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 7,999; fixup TABLES DIFFER (228/228 records, identical soffset sets; 7 far-call targets shifted per binary: H -> 0x0bc6, 0x0974, 0x07ed, 0x3837, 0x18e5, 0x18e5, 0x18e5, U -> 0x0bbd, 0x092c, 0x07a5, 0x376f, 0x189d, 0x189d, 0x189d); data differs at 304 B in 101 clusters of the per-binary DGROUP-immediate class (
;         [0x01c5,0x01cb) [0x0218,0x021a) [0x0316,0x0318) [0x0349,0x034b)
;         [0x0363,0x0365) [0x03d9,0x03db) [0x043c,0x043e) [0x08c6,0x08c8)
;         [0x0910,0x0916) [0x0995,0x0997) [0x09ae,0x09b7) [0x09ef,0x09f1)
;         [0x0a2c,0x0a2e) [0x0a60,0x0a62) [0x0a97,0x0a99) [0x0ac1,0x0ac3)
;         [0x0aee,0x0af0) [0x0b25,0x0b2b) [0x0b59,0x0b5f) [0x0b84,0x0b8a)
;         [0x0bd2,0x0bd4) [0x0f46,0x0f58) [0x0f79,0x0f7b) [0x1037,0x1039)
;         [0x105a,0x1067) [0x108d,0x109c) [0x10a6,0x10ac) [0x10ca,0x10d0)
;         [0x10ee,0x10f4) [0x10fe,0x1104) [0x110e,0x1114) [0x111e,0x1124)
;         [0x1167,0x1174) [0x117f,0x1195) [0x11a0,0x11a2) [0x1212,0x1218)
;         [0x1277,0x1279) [0x128e,0x1290) [0x12b9,0x12bb) [0x1315,0x1317)
;         [0x135f,0x1361) [0x13a9,0x13ab) [0x13f6,0x13f8) [0x1488,0x148a)
;         [0x150a,0x150c) [0x151e,0x1520) [0x1533,0x153f) [0x156c,0x156e)
;         [0x159e,0x15b9) [0x15cb,0x15d0) [0x15eb,0x15f0) [0x1603,0x1608)
;         [0x1635,0x163a) [0x1648,0x1655) [0x1660,0x1676) [0x1681,0x168c)
;         [0x169d,0x16a3) [0x16ad,0x16b3) [0x16dc,0x16de) [0x16f0,0x16f2)
;         [0x170f,0x1711) [0x1733,0x1735) [0x1747,0x1749) [0x1768,0x176a)
;         [0x1784,0x1786) [0x1809,0x180b) [0x181e,0x1820) [0x1836,0x1838)
;         [0x184f,0x1851) [0x1879,0x187b) [0x1893,0x1895) [0x18ac,0x18ae)
;         [0x18c1,0x18c3) [0x18d9,0x18db) [0x18f2,0x18f4) [0x190c,0x190e)
;         [0x193f,0x1941) [0x195b,0x195d) [0x197c,0x1982) [0x19c7,0x19c9)
;         [0x1a01,0x1a03) [0x1bc7,0x1bc9) [0x1be4,0x1be6) [0x1bfd,0x1bff)
;         [0x1c25,0x1c27) [0x1c79,0x1c7b) [0x1caa,0x1cac) [0x1cc7,0x1cc9)
;         [0x1cee,0x1cf0) [0x1d3c,0x1d3e) [0x1d60,0x1d62) [0x1d93,0x1d95)
;         [0x1da9,0x1dab) [0x1dcc,0x1dce) [0x1ddf,0x1de1) [0x1df6,0x1df8)
;         [0x1e1a,0x1e1c) [0x1ee6,0x1ef3) [0x1efd,0x1f03) [0x1f0e,0x1f1b)
;         [0x1f26,0x1f33)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 74 fns (1E-class) 6,562 B + 20 runs 1,437 B = 7,999 checksum-true (both binaries, identical span tables); 228 fixups by-tgt 1:96 11:13 19:4 20:17 21:22 22:5 23:1 25:10 31:1 35:5 36:3 37:29 4:1 IMP:21; by-stype st2 1 / st3 223 / st5 4; 223 far-call sites.; 21 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 e25cbee9119039ff7cd59a966d2ff47d fixups 31 span 1411 B
; DEBT CLASSES: st3 -> (1,*) CRT x96, (11,*) x13, (19,*) x4, (20,*) x17, (21,*) x22, (22,*) x5, (23,*) x1, (31,*) x1, (35,*) x5, (36,*) x3, (37,*) x29, (4,*) x1, (IMP,*) x18 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op25_* set); IMP:x21 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; 8 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x4 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG25C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PB2F pad (now SEG23C..SEG24C; ticket 001-exe-w8, the PB2F tail shrink) and before the SEG26C cells; DEF ordinal 25 by first appearance); BYTE SEGDEF at the 0x13e3 start; mints 4 (the EXT43 @Op25_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_1a82$qnv:FAR
        EXTRN   @Op21_1b9b$qnv:FAR
        EXTRN   @Op21_1c7d$qnv:FAR
        EXTRN   @Op21_1caf$qnv:FAR
        EXTRN   @Op21_1d2d$qnv:FAR
        EXTRN   @Op22_03dd$qnv:FAR
        EXTRN   @Op37_029c$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR
        EXTRN   @Op37_0fbc$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR

        PUBLIC  @Op25_142d$qnv
        PUBLIC  @Op25_1450$qnv
        PUBLIC  @Op25_1473$qnv
        PUBLIC  @Op25_17af$qnv
        PUBLIC  @Op25_13e3$qnv
        PUBLIC  @Op25_148e$qnv
        PUBLIC  @Op25_14f4$qnv
        PUBLIC  @Op25_158a$qnv

SEG25C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG25C

FN13e3:
@Op25_13e3$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x13e3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x13f0 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a0h, 0a0h, 017h, 050h                      ; 0x13f5
        CALL    FAR PTR @Op21_1d2d$qnv                 ; 0x13f9 9a +st3 -> (21,0x1d2d) EMITTED
        DB 083h, 0c4h                                  ; 0x13fe
        DB 002h, 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 006h ; 0x1400
        CALL    FAR PTR @Op21_1b9b$qnv                 ; 0x1408 9a +st3 -> (21,0x1b9b) EMITTED
        DB 083h, 0c4h, 006h                            ; 0x140d
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 06ah, 001h ; 0x1410
        CALL    FAR PTR @Op21_1d2d$qnv                 ; 0x1418 9a +st3 -> (21,0x1d2d) EMITTED
        DB 083h, 0c4h, 002h                            ; 0x141d
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1420
FN142d:
@Op25_142d$qnv:                          ; = FN142D (the SEG25C wiring public)
        DB 08ch, 0d0h, 090h                            ; 0x142d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1430
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1439 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h                                  ; 0x143e
        DB 008h, 0ffh, 076h, 006h                      ; 0x1440
        CALL    FAR PTR @Op21_1c7d$qnv                 ; 0x1444 9a +st3 -> (21,0x1c7d) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x1449
FN1450:
@Op25_1450$qnv:                          ; = FN1450 (the SEG25C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1450
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x145c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x1461
        CALL    FAR PTR @Op21_1caf$qnv                 ; 0x1467 9a +st3 -> (21,0x1caf) EMITTED
        DB 083h, 0c4h, 004h, 01fh                      ; 0x146c
        DB 05dh, 04dh, 0cbh                            ; 0x1470
FN1473:
@Op25_1473$qnv:                          ; = FN1473 (the SEG25C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1473
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x147f 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah, 046h, 006h, 0a2h, 0a0h, 017h, 01fh, 05dh, 04dh, 0cbh ; 0x1484
FN148e:
@Op25_148e$qnv:
        DB 08ch, 0d0h                                  ; 0x148e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1490
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x149b 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h                                  ; 0x14a0
        CALL    FAR PTR @Op21_1d2d$qnv                 ; 0x14a2 9a +st3 -> (21,0x1d2d) EMITTED
        DB 083h, 0c4h, 002h, 0ffh, 076h, 006h, 066h, 068h, 046h ; 0x14a7
        DB 06ch, 061h, 067h                            ; 0x14b0
        CALL    FAR PTR @Op21_1a82$qnv                 ; 0x14b3 9a +st3 -> (21,0x1a82) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h ; 0x14b8
        DB 0fah, 06ah, 001h                            ; 0x14c0
        CALL    FAR PTR @Op21_1d2d$qnv                 ; 0x14c3 9a +st3 -> (21,0x1d2d) EMITTED
        DB 083h, 0c4h, 002h, 066h, 083h, 07eh, 0fah, 000h ; 0x14c8
        DB 074h, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 074h, 0ffh, 083h, 0c4h, 004h, 066h ; 0x14d0; e8 -> 0x1450 intra-cell
        DB 083h, 07eh, 0fah, 000h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh ; 0x14e0
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x14f0
FN14f4:
@Op25_14f4$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x14f4
        DB 000h                                        ; 0x1500
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1501 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 083h, 03eh, 04ch, 06ch, 000h, 075h, 009h, 05fh ; 0x1506
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0f6h, 0ebh, 015h, 0c4h, 01eh, 052h, 06ch ; 0x1510
        DB 026h, 0c4h, 01fh, 08bh, 0c6h, 06bh, 0c0h, 012h, 003h, 0d8h, 026h, 0c7h, 047h, 004h, 0ffh, 0ffh ; 0x1520
        DB 046h, 03bh, 036h, 04ch, 06ch, 07ch, 0e5h, 0ffh, 036h, 050h, 06ch, 0ffh, 036h, 04eh, 06ch ; 0x1530
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x153f 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h ; 0x1544
        DB 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 0fah, 066h, 0bbh, 000h, 008h, 000h, 000h, 066h, 099h ; 0x1550
        DB 066h, 0f7h, 0fbh, 040h, 08bh, 0f8h, 033h, 0f6h, 0ebh, 013h, 0c4h, 01eh, 056h, 06ch, 026h, 0c4h ; 0x1560
        DB 01fh, 08bh, 0c6h, 003h, 0c0h, 003h, 0d8h, 026h, 0c7h, 007h, 0ffh, 0ffh, 046h, 03bh, 0f7h, 07ch ; 0x1570
        DB 0e9h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1580
FN158a:
@Op25_158a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x158a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1590
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1596 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c7h, 006h, 04ch, 06ch                ; 0x159b
        DB 000h, 000h, 066h, 0c7h, 006h, 04eh, 06ch, 000h, 000h, 000h, 000h, 066h, 0c7h, 006h, 052h, 06ch ; 0x15a0
        DB 000h, 000h, 000h, 000h, 066h, 0c7h, 006h, 056h, 06ch, 000h, 000h, 000h, 000h, 066h, 0ffh, 076h ; 0x15b0
        DB 006h                                        ; 0x15c0
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x15c1 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 089h, 016h, 050h, 06ch, 0a3h, 04eh, 06ch ; 0x15c6
        CALL    FAR PTR @Op37_029c$qnv                 ; 0x15d0 9a +st3 -> (37,0x029c) EMITTED
        DB 08bh, 0f0h, 00bh, 0f6h, 075h, 034h, 066h, 08bh, 046h, 006h, 066h ; 0x15d5
        DB 0bbh, 000h, 008h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 0a3h, 04ch, 06ch, 0a1h, 04ch, 06ch ; 0x15e0
        DB 06bh, 0c0h, 012h, 066h, 00fh, 0b7h, 0c0h, 066h, 050h ; 0x15f0
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x15f9 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h                                  ; 0x15fe
        DB 004h, 089h, 016h, 054h, 06ch, 0a3h, 052h, 06ch ; 0x1600
        CALL    FAR PTR @Op37_029c$qnv                 ; 0x1608 9a +st3 -> (37,0x029c) EMITTED
        DB 08bh, 0f0h, 00bh                            ; 0x160d
        DB 0f6h, 075h, 02eh, 066h, 08bh, 046h, 006h, 066h, 0bbh, 000h, 008h, 000h, 000h, 066h, 099h, 066h ; 0x1610
        DB 0f7h, 0fbh, 066h, 0d1h, 0e0h, 066h, 083h, 0c0h, 002h, 066h, 050h ; 0x1620
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x162b 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 089h, 016h, 058h, 06ch, 0a3h, 056h, 06ch ; 0x1630
        CALL    FAR PTR @Op37_029c$qnv                 ; 0x163a 9a +st3 -> (37,0x029c) EMITTED
        DB 08bh                                        ; 0x163f
        DB 0f0h, 00bh, 0f6h, 074h, 052h, 066h, 083h, 03eh, 04eh, 06ch, 000h, 074h, 010h, 0ffh, 036h, 050h ; 0x1640
        DB 06ch, 0ffh, 036h, 04eh, 06ch                ; 0x1650
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x1655 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0c7h, 006h          ; 0x165a
        DB 04eh, 06ch, 000h, 000h, 000h, 000h, 066h, 083h, 03eh, 052h, 06ch, 000h, 074h, 010h, 0ffh, 036h ; 0x1660
        DB 054h, 06ch, 0ffh, 036h, 052h, 06ch          ; 0x1670
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x1676 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0c7h                ; 0x167b
        DB 006h, 052h, 06ch, 000h, 000h, 000h, 000h, 066h, 0c7h, 006h, 056h, 06ch, 000h, 000h, 000h, 000h ; 0x1680
        DB 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh, 00eh, 0e8h, 059h, 0feh, 0ffh, 036h, 050h, 06ch, 0ffh ; 0x1690; e8 -> 0x14f4 intra-cell
        DB 036h, 04eh, 06ch                            ; 0x16a0
        CALL    FAR PTR @Op37_0fbc$qnv                 ; 0x16a3 9a +st3 -> (37,0x0fbc) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 036h, 050h, 06ch, 0ffh ; 0x16a8
        DB 036h, 04eh, 06ch                            ; 0x16b0
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x16b3 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 033h, 0c0h, 05eh, 01fh, 05dh ; 0x16b8
        DB 04dh, 0cbh                                  ; 0x16c0
FN16c2:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x16c2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x16ce 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 04eh, 00ah, 033h, 0d2h, 0ebh, 033h, 0c4h, 01eh, 052h, 06ch, 026h, 0c4h ; 0x16d3
        DB 01fh, 08bh, 0c2h, 06bh, 0c0h, 012h, 003h, 0d8h, 026h, 039h, 04fh, 004h, 075h, 01eh, 0c4h, 01eh ; 0x16e0
        DB 052h, 06ch, 026h, 0c4h, 01fh, 08bh, 0c2h, 06bh, 0c0h, 012h, 003h, 0d8h, 066h, 026h, 08bh, 007h ; 0x16f0
        DB 066h, 03bh, 046h, 006h, 075h, 006h, 08bh, 0c2h, 01fh, 05dh, 04dh, 0cbh, 042h, 03bh, 016h, 04ch ; 0x1700
        DB 06ch, 07ch, 0c7h, 0b8h, 0ffh, 0ffh, 01fh, 05dh, 04dh, 0cbh ; 0x1710
FN171a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x171a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h    ; 0x1720
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1727 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h                      ; 0x172c
        DB 006h, 0c4h, 01eh, 052h, 06ch, 026h, 0c4h, 01fh, 08bh, 0c6h, 06bh, 0c0h, 012h, 003h, 0d8h, 026h ; 0x1730
        DB 0c7h, 047h, 004h, 0ffh, 0ffh, 0c4h, 01eh, 052h, 06ch, 026h, 0c4h, 01fh, 08bh, 0c6h, 06bh, 0c0h ; 0x1740
        DB 012h, 003h, 0d8h, 066h, 026h, 08bh, 047h, 00eh, 066h, 0bbh, 000h, 008h, 000h, 000h, 066h, 099h ; 0x1750
        DB 066h, 0f7h, 0fbh, 040h, 08bh, 0f8h, 0c4h, 01eh, 052h, 06ch, 026h, 0c4h, 01fh, 08bh, 0c6h, 06bh ; 0x1760
        DB 0c0h, 012h, 003h, 0d8h, 066h, 026h, 08bh, 047h, 00ah, 066h, 089h, 046h, 0fah, 08bh, 04eh, 0fah ; 0x1770
        DB 0ebh, 013h, 0c4h, 01eh, 056h, 06ch, 026h, 0c4h, 01fh, 08bh, 0c1h, 003h, 0c0h, 003h, 0d8h, 026h ; 0x1780
        DB 0c7h, 007h, 0ffh, 0ffh, 041h, 066h, 00fh, 0bfh, 0c1h, 066h, 00fh, 0bfh, 0d7h, 066h, 003h, 056h ; 0x1790
        DB 0fah, 066h, 03bh, 0c2h, 07ch, 0dch, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x17a0
FN17af:
@Op25_17af$qnv:                          ; = FN17AF (the SEG25C wiring public)
        DB 08ch                                        ; 0x17af
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x17b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x17bb 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 006h, 00eh, 0e8h, 0f6h, 0feh, 083h, 0c4h, 006h, 08bh ; 0x17c0; e8 -> 0x16c2 intra-cell
        DB 0f0h, 083h, 0feh, 0ffh, 074h, 008h, 056h, 00eh, 0e8h, 03fh, 0ffh, 083h, 0c4h, 002h, 05eh, 01fh ; 0x17d0; e8 -> 0x171a intra-cell
        DB 05dh, 04dh, 0cbh                            ; 0x17e0
FN17e3:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x17e3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x17f0 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 066h, 0c7h, 046h, 0fah, 0ffh, 0ffh, 0ffh, 0ffh, 0bfh ; 0x17f5
        DB 0ffh, 0ffh, 033h, 0f6h, 0e9h, 08ah, 000h, 0c4h, 01eh, 052h, 06ch, 026h, 0c4h, 01fh, 08bh, 0c6h ; 0x1800
        DB 06bh, 0c0h, 012h, 003h, 0d8h, 026h, 083h, 07fh, 004h, 0ffh, 074h, 074h, 0c4h, 01eh, 052h, 06ch ; 0x1810
        DB 026h, 0c4h, 01fh, 08bh, 0c6h, 06bh, 0c0h, 012h, 003h, 0d8h, 066h, 026h, 081h, 03fh, 057h, 041h ; 0x1820
        DB 056h, 045h, 074h, 05ch, 0c4h, 01eh, 052h, 06ch, 026h, 0c4h, 01fh, 08bh, 0c6h, 06bh, 0c0h, 012h ; 0x1830
        DB 003h, 0d8h, 066h, 026h, 08bh, 047h, 006h, 066h, 03bh, 046h, 0fah, 073h, 043h, 0c4h, 01eh, 052h ; 0x1840
        DB 06ch, 026h, 0c4h, 01fh, 08bh, 0c6h, 06bh, 0c0h, 012h, 003h, 0d8h, 066h, 026h, 08bh, 047h, 00eh ; 0x1850
        DB 066h, 0bbh, 000h, 008h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 040h, 089h, 046h, 0f8h, 08bh ; 0x1860
        DB 046h, 0f8h, 03bh, 046h, 006h, 07ch, 019h, 0c4h, 01eh, 052h, 06ch, 026h, 0c4h, 01fh, 08bh, 0c6h ; 0x1870
        DB 06bh, 0c0h, 012h, 003h, 0d8h, 066h, 026h, 08bh, 047h, 006h, 066h, 089h, 046h, 0fah, 08bh, 0feh ; 0x1880
        DB 046h, 03bh, 036h, 04ch, 06ch, 00fh, 08ch, 06eh, 0ffh, 083h, 0ffh, 0ffh, 075h, 072h, 066h, 0c7h ; 0x1890
        DB 046h, 0fah, 0ffh, 0ffh, 0ffh, 0ffh, 033h, 0f6h, 0ebh, 060h, 0c4h, 01eh, 052h, 06ch, 026h, 0c4h ; 0x18a0
        DB 01fh, 08bh, 0c6h, 06bh, 0c0h, 012h, 003h, 0d8h, 026h, 083h, 07fh, 004h, 0ffh, 074h, 04ah, 0c4h ; 0x18b0
        DB 01eh, 052h, 06ch, 026h, 0c4h, 01fh, 08bh, 0c6h, 06bh, 0c0h, 012h, 003h, 0d8h, 066h, 026h, 081h ; 0x18c0
        DB 03fh, 057h, 041h, 056h, 045h, 074h, 032h, 0c4h, 01eh, 052h, 06ch, 026h, 0c4h, 01fh, 08bh, 0c6h ; 0x18d0
        DB 06bh, 0c0h, 012h, 003h, 0d8h, 066h, 026h, 08bh, 047h, 006h, 066h, 03bh, 046h, 0fah, 073h, 019h ; 0x18e0
        DB 0c4h, 01eh, 052h, 06ch, 026h, 0c4h, 01fh, 08bh, 0c6h, 06bh, 0c0h, 012h, 003h, 0d8h, 066h, 026h ; 0x18f0
        DB 08bh, 047h, 006h, 066h, 089h, 046h, 0fah, 08bh, 0feh, 046h, 03bh, 036h, 04ch, 06ch, 07ch, 09ah ; 0x1900
        DB 083h, 0ffh, 0ffh, 074h, 008h, 057h, 00eh, 0e8h, 000h, 0feh, 083h, 0c4h, 002h, 08bh, 0c7h, 05fh ; 0x1910; e8 -> 0x171a intra-cell
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1920
FN1928:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1928
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x1930
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1934 9a +st3 -> (1,0x41cb) EMITTED
        DB 033h, 0d2h, 0ebh, 01ch, 0c4h, 01eh, 052h    ; 0x1939
        DB 06ch, 026h, 0c4h, 01fh, 08bh, 0c2h, 06bh, 0c0h, 012h, 003h, 0d8h, 026h, 083h, 07fh, 004h, 0ffh ; 0x1940
        DB 075h, 006h, 08bh, 0c2h, 01fh, 05dh, 04dh, 0cbh, 042h, 03bh, 016h, 04ch, 06ch, 07ch, 0deh, 0b8h ; 0x1950
        DB 0ffh, 0ffh, 01fh, 05dh, 04dh, 0cbh          ; 0x1960

SEG25C  ENDS
        END
