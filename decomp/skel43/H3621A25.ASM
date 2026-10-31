; H3621A25.ASM - HH16.EXE ord-12 cell [0x1362,0x1a25) (1731 B of 6693; seg 12 gid 0x1058, census).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 6,693; fixup TABLES DIFFER (194/194 records, identical soffset sets; 37 far-call targets shifted per binary: H -> 0x6056, 0x2bb0, 0x2c0c, 0x5f6a, 0x61bd, 0x5f6a, 0x6306, 0x2d55, 0x2bb0, 0x2c0c, 0x47e9, 0x47e9, 0x5f6a, 0x2d55, 0x2bb0, 0x2c0c, 0x2d55, 0x5f6a, 0x2a0f, 0x1784, 0x17cb, 0x2bb0, 0x2bb0, 0x2be1, 0x2be1, 0x3e52, 0x3e52, 0x1491, 0x1784, 0x17cb, 0x1491, 0x14ca, 0x1491, 0x14ca, 0x17cb, 0x2d55, 0x2d55, U -> 0x5f66, 0x2b35, 0x2b91, 0x5e7a, 0x60cd, 0x5e7a, 0x6216, 0x2cda, 0x2b35, 0x2b91, 0x46f9, 0x46f9, 0x5e7a, 0x2cda, 0x2b35, 0x2b91, 0x2cda, 0x5e7a, 0x2994, 0x173c, 0x1783, 0x2b35, 0x2b35, 0x2b66, 0x2b66, 0x3d62, 0x3d62, 0x144d, 0x173c, 0x1783, 0x144d, 0x1486, 0x144d, 0x1486, 0x1783, 0x2cda, 0x2cda); data differs at 200 B in 49 clusters of the per-binary DGROUP-immediate class (
;         [0x0013,0x001c) [0x0024,0x0026) [0x003e,0x0040) [0x004a,0x0051)
;         [0x0092,0x009c) [0x00bd,0x00c6) [0x00cf,0x00d9) [0x00fb,0x0104)
;         [0x0117,0x0121) [0x0151,0x015b) [0x0187,0x0191) [0x01b7,0x01c1)
;         [0x01e3,0x01ed) [0x0218,0x022b) [0x0235,0x023f) [0x026e,0x027e)
;         [0x0296,0x0298) [0x02b0,0x02ba) [0x02e2,0x02ec) [0x0314,0x031e)
;         [0x0349,0x0353) [0x0386,0x0390) [0x03b3,0x03be) [0x0463,0x0465)
;         [0x049b,0x049d) [0x050c,0x0512) [0x0569,0x056f) [0x05ea,0x05ec)
;         [0x06fc,0x06fe) [0x0769,0x076f) [0x08aa,0x08ac) [0x0960,0x0966)
;         [0x0aa1,0x0aa3) [0x0b58,0x0b5a) [0x0b7e,0x0b84) [0x0ce4,0x0cf2)
;         [0x0d03,0x0d09) [0x0e07,0x0e0d) [0x0f0b,0x0f0d) [0x0f20,0x0f22)
;         [0x0f5f,0x0f61) [0x1069,0x106f) [0x10e3,0x10e9) [0x10f5,0x10fb)
;         [0x1304,0x130a) [0x14f7,0x14fd) [0x151c,0x1522) [0x1678,0x167a)
;         [0x1691,0x1693)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 37 fns (1E-class) 4,945 B + 3 runs 1,748 B = 6,693 checksum-true (both binaries, identical span tables); 194 fixups by-tgt 1:50 10:2 12:17 17:2 18:1 19:2 20:10 21:5 29:1 30:14 31:32 33:1 35:5 36:20 38:12 5:8 8:12; by-stype st3 194; 194 far-call sites.
; zone md5 47f2931602a893ba95ca4a9b2064365c fixups 43 span 1731 B
; DEBT CLASSES: st3 -> (1,*) CRT x50, (10,*) x2, (17,*) x2, (18,*) x1, (19,*) x2, (20,*) x10, (21,*) x5, (29,*) x1, (30,*) x14, (31,*) x32, (33,*) x1, (35,*) x5, (36,*) x20, (38,*) x12, (5,*) x8, (8,*) x12 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op12_* set); IMP: none; ; 17 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG12C group in both EXE RSPs target-offset order (this chain slots between the SEG11C cells and the SEG13C cells; DEF ordinal 12 by first appearance; the S43PA4A pad retires - SEG12C was its only coverage); WORD SEGDEF at the 0x1362 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).
; DEAD-TILE SPLIT: this cell STARTS at a split-law point (the oversized fn continues from 0x1362; DB-verbatim).

        .286

        EXTRN   @Op10_1e29$qnv:FAR
        EXTRN   @Op19_003a$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op20_0be7$qnv:FAR
        EXTRN   @Op20_1744$qnv:FAR
        EXTRN   @Op20_1eca$qnv:FAR
        EXTRN   @Op21_003a$qnv:FAR
        EXTRN   @Op21_00e9$qnv:FAR
        EXTRN   @Op21_01c9$qnv:FAR
        EXTRN   @Op31_1491$qnv:FAR
        EXTRN   @Op31_14ca$qnv:FAR
        EXTRN   @Op31_2d55$qnv:FAR
        EXTRN   @Op35_17cb$qnv:FAR
        EXTRN   @Op36_0cfe$qnv:FAR
        EXTRN   @Op36_0d34$qnv:FAR
        EXTRN   @Op36_0de0$qnv:FAR
        EXTRN   @Op38_0000$qnv:FAR
        EXTRN   @Op38_0060$qnv:FAR
        EXTRN   @Op38_0432$qnv:FAR
        EXTRN   @Op38_0504$qnv:FAR
        EXTRN   @Op5_013b$qnv:FAR
        EXTRN   @Op8_0105$qnv:FAR

        PUBLIC  @Op12_1781$qnv
        PUBLIC  @Op12_1869$qnv
        PUBLIC  @Op12_1911$qnv
SEG12C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG12C

        DB 037h, 0ffh, 076h, 018h, 0ffh, 076h, 016h    ; ; 0x1362
        CALL    FAR PTR @Op5_013b$qnv                  ; ; 0x1369 9a +st3 -> (5,0x013b) EMITTED
        DB 083h, 0c4h                                  ; ; 0x136e
        DB 008h, 00ah, 0c0h, 074h, 006h, 0c6h, 046h, 08ah, 001h, 0ebh, 004h, 0c6h, 046h, 08ah, 000h, 08ah ; ; 0x1370
        DB 046h, 08ah, 088h, 046h, 088h, 0ebh, 004h, 0c6h, 046h, 08ah, 000h, 066h, 08bh, 046h, 0bah, 066h ; ; 0x1380
        DB 03bh, 046h, 0b6h, 075h, 00ah, 08ah, 046h, 08ah, 03ah, 046h, 089h, 00fh, 084h, 0fah, 002h, 08bh ; ; 0x1390
        DB 046h, 0deh, 089h, 046h, 0eeh, 08bh, 046h, 0e0h, 089h, 046h, 0f0h, 08bh, 046h, 0e2h, 089h, 046h ; ; 0x13a0
        DB 0f2h, 08bh, 046h, 0e4h, 089h, 046h, 0f4h, 066h, 08bh, 046h, 0bah, 066h, 0c1h, 0f8h, 010h, 066h ; ; 0x13b0
        DB 08bh, 056h, 0b2h, 066h, 0c1h, 0fah, 010h, 02bh, 0c2h, 050h, 08bh, 046h, 0bah, 08bh, 056h, 0b2h ; ; 0x13c0
        DB 02bh, 0c2h, 050h, 016h, 08dh, 046h, 0eeh, 050h ; ; 0x13d0
        CALL    FAR PTR @Op36_0cfe$qnv                 ; ; 0x13d8 9a +st3 -> (36,0x0cfe) EMITTED
        DB 083h, 0c4h, 008h                            ; ; 0x13dd
        DB 066h, 083h, 07eh, 012h, 000h, 074h, 020h, 080h, 07eh, 089h, 000h, 074h, 01ah, 016h, 08dh, 086h ; ; 0x13e0
        DB 050h, 0ffh, 050h, 016h, 08dh, 046h, 0ceh, 050h, 016h, 08dh, 046h, 0e6h, 050h ; ; 0x13f0
        CALL    FAR PTR @Op36_0d34$qnv                 ; ; 0x13fd 9a +st3 -> (36,0x0d34) EMITTED
        DB 083h, 0c4h, 00ch, 0ebh, 01ch, 08bh, 046h, 0e6h, 089h, 086h, 050h, 0ffh, 08bh, 046h ; ; 0x1402
        DB 0e8h, 089h, 086h, 052h, 0ffh, 08bh, 046h, 0eah, 089h, 086h, 054h, 0ffh, 08bh, 046h, 0ech, 089h ; ; 0x1410; e8 -> 0x-6564 cross-cell
        DB 086h, 056h, 0ffh, 016h, 08dh, 086h, 068h, 0ffh, 050h, 016h, 08dh, 046h, 0eeh, 050h, 016h, 08dh ; ; 0x1420
        DB 086h, 050h, 0ffh, 050h                      ; ; 0x1430
        CALL    FAR PTR @Op36_0d34$qnv                 ; ; 0x1434 9a +st3 -> (36,0x0d34) EMITTED
        DB 083h, 0c4h, 00ch, 066h, 083h, 07eh, 012h    ; ; 0x1439
        DB 000h, 074h, 01fh, 080h, 07eh, 08ah, 000h, 074h, 019h, 016h, 08dh, 086h, 068h, 0ffh, 050h, 016h ; ; 0x1440
        DB 08dh, 046h, 0ceh, 050h, 016h, 08dh, 086h, 068h, 0ffh, 050h ; ; 0x1450
        CALL    FAR PTR @Op36_0d34$qnv                 ; ; 0x145a 9a +st3 -> (36,0x0d34) EMITTED
        DB 083h                                        ; ; 0x145f
        DB 0c4h, 00ch, 08bh, 086h, 068h, 0ffh, 089h, 086h, 060h, 0ffh, 08bh, 086h, 06ah, 0ffh, 089h, 086h ; ; 0x1460
        DB 062h, 0ffh, 08bh, 086h, 06ch, 0ffh, 089h, 086h, 064h, 0ffh, 08bh, 086h, 06eh, 0ffh, 089h, 086h ; ; 0x1470
        DB 066h, 0ffh, 08bh, 086h, 06ah, 0ffh, 0f7h, 0d8h, 089h, 086h, 07ah, 0ffh, 08bh, 086h, 068h, 0ffh ; ; 0x1480
        DB 0f7h, 0d8h, 089h, 086h, 078h, 0ffh, 0ffh, 0b6h, 078h, 0ffh, 0ffh, 0b6h, 07ah, 0ffh, 016h, 08dh ; ; 0x1490
        DB 086h, 060h, 0ffh, 050h                      ; ; 0x14a0
        CALL    FAR PTR @Op36_0cfe$qnv                 ; ; 0x14a4 9a +st3 -> (36,0x0cfe) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 086h, 048h    ; ; 0x14a9
        DB 0ffh, 050h, 016h, 08dh, 046h, 0eeh, 050h, 016h, 08dh, 086h, 050h, 0ffh, 050h ; ; 0x14b0
        CALL    FAR PTR @Op36_0de0$qnv                 ; ; 0x14bd 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h, 00ch, 00ah, 0c0h, 075h, 03fh, 080h, 07eh, 08ah, 000h, 074h, 007h, 0c6h ; ; 0x14c2
        DB 046h, 08ah, 000h, 0e9h, 04dh, 0ffh, 016h, 08dh, 086h, 050h, 0ffh, 050h ; ; 0x14d0
        CALL    FAR PTR @Op21_01c9$qnv                 ; ; 0x14dc 9a +st3 -> (21,0x01c9) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h, 0ffh ; ; 0x14e1
        DB 076h, 020h, 0ffh, 076h, 01eh, 0ffh, 036h, 0d4h, 062h, 0ffh, 036h, 0d2h, 062h ; ; 0x14f0
        CALL    FAR PTR @Op31_1491$qnv                 ; ; 0x14fd 9a +st3 -> (31,0x1491) EMITTED
        DB 083h, 0c4h, 010h, 0e9h, 02fh, 001h, 016h, 08dh, 086h, 060h, 0ffh, 050h, 016h, 08dh ; ; 0x1502
        DB 086h, 068h, 0ffh, 050h, 0ffh, 076h, 08eh, 0ffh, 076h, 08ch, 0ffh, 036h, 018h, 063h, 0ffh, 036h ; ; 0x1510
        DB 016h, 063h                                  ; ; 0x1520
        CALL    FAR PTR @Op20_1eca$qnv                 ; ; 0x1522 9a +st3 -> (20,0x1eca) EMITTED
        DB 083h, 0c4h, 010h, 080h, 07eh, 08ah, 000h, 074h, 04ch ; ; 0x1527
        DB 08bh, 046h, 0ceh, 089h, 086h, 058h, 0ffh, 08bh, 046h, 0d0h, 089h, 086h, 05ah, 0ffh, 08bh, 046h ; ; 0x1530
        DB 0d2h, 089h, 086h, 05ch, 0ffh, 08bh, 046h, 0d4h, 089h, 086h, 05eh, 0ffh, 0ffh, 0b6h, 078h, 0ffh ; ; 0x1540
        DB 0ffh, 0b6h, 07ah, 0ffh, 016h, 08dh, 086h, 058h, 0ffh, 050h ; ; 0x1550
        CALL    FAR PTR @Op36_0cfe$qnv                 ; ; 0x155a 9a +st3 -> (36,0x0cfe) EMITTED
        DB 083h                                        ; ; 0x155f
        DB 0c4h, 008h, 016h, 08dh, 086h, 058h, 0ffh, 050h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h ; ; 0x1560
        DB 08eh, 0ffh, 076h, 08ch                      ; ; 0x1570
        CALL    FAR PTR @Op31_14ca$qnv                 ; ; 0x1574 9a +st3 -> (31,0x14ca) EMITTED
        DB 083h, 0c4h, 00ch, 08bh, 046h, 0eeh, 089h    ; ; 0x1579
        DB 086h, 070h, 0ffh, 08bh, 046h, 0f0h, 089h, 086h, 072h, 0ffh, 08bh, 046h, 0f2h, 089h, 086h, 074h ; ; 0x1580
        DB 0ffh, 08bh, 046h, 0f4h, 089h, 086h, 076h, 0ffh, 0ffh, 0b6h, 078h, 0ffh, 0ffh, 0b6h, 07ah, 0ffh ; ; 0x1590
        DB 016h, 08dh, 086h, 070h, 0ffh, 050h          ; ; 0x15a0
        CALL    FAR PTR @Op36_0cfe$qnv                 ; ; 0x15a6 9a +st3 -> (36,0x0cfe) EMITTED
        DB 083h, 0c4h, 008h, 066h, 083h                ; ; 0x15ab
        DB 07eh, 00ah, 000h, 074h, 04eh, 08dh, 086h, 03ch, 0ffh, 016h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h ; ; 0x15b0
        DB 00ah, 0b9h, 008h, 000h                      ; ; 0x15c0
        CALL    FAR PTR @Op1_480f$qnv                  ; ; 0x15c4 9a +st3 -> (1,0x480f) EMITTED
        DB 0ffh, 0b6h, 078h, 0ffh, 0ffh, 0b6h, 07ah    ; ; 0x15c9
        DB 0ffh, 016h, 08dh, 086h, 03ch, 0ffh, 050h    ; ; 0x15d0
        CALL    FAR PTR @Op36_0cfe$qnv                 ; ; 0x15d7 9a +st3 -> (36,0x0cfe) EMITTED
        DB 083h, 0c4h, 008h, 016h                      ; ; 0x15dc
        DB 08dh, 086h, 03ch, 0ffh, 050h, 016h, 08dh, 086h, 070h, 0ffh, 050h, 0ffh, 076h, 020h, 0ffh, 076h ; ; 0x15e0
        DB 01eh, 0ffh, 076h, 08eh, 0ffh, 076h, 08ch    ; ; 0x15f0
        CALL    FAR PTR @Op31_1491$qnv                 ; ; 0x15f7 9a +st3 -> (31,0x1491) EMITTED
        DB 083h, 0c4h, 010h, 0ebh                      ; ; 0x15fc
        DB 01ch, 0ebh, 01ah, 016h, 08dh, 086h, 070h, 0ffh, 050h, 0ffh, 076h, 020h, 0ffh, 076h, 01eh, 0ffh ; ; 0x1600
        DB 076h, 08eh, 0ffh, 076h, 08ch                ; ; 0x1610
        CALL    FAR PTR @Op31_14ca$qnv                 ; ; 0x1615 9a +st3 -> (31,0x14ca) EMITTED
        DB 083h, 0c4h, 00ch, 016h, 08dh, 086h          ; ; 0x161a
        DB 068h, 0ffh, 050h, 016h, 08dh, 086h, 060h, 0ffh, 050h, 0ffh, 076h, 08eh, 0ffh, 076h, 08ch ; ; 0x1620
        CALL    FAR PTR @Op21_00e9$qnv                 ; ; 0x162f 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch, 066h, 08bh, 046h, 0bah, 066h, 089h, 046h, 0b6h, 08bh ; ; 0x1634
        DB 046h, 0eeh, 089h, 046h, 0e6h, 08bh, 046h, 0f0h, 089h, 046h, 0e8h, 08bh, 046h, 0f2h, 089h, 046h ; ; 0x1640; e8 -> 0x5cd8 cross-cell
        DB 0eah, 08bh, 046h, 0f4h, 089h, 046h, 0ech, 08ah, 046h, 08ah, 088h, 046h, 089h, 080h, 07eh, 08bh ; ; 0x1650
        DB 000h, 075h, 036h, 08bh, 046h, 0ach, 02bh, 046h, 0f0h, 089h, 086h, 046h, 0ffh, 08bh, 086h, 046h ; ; 0x1660
        DB 0ffh, 099h, 033h, 0c2h, 02bh, 0c2h, 03bh, 006h, 016h, 013h, 07dh, 019h, 08bh, 046h, 0aah, 02bh ; ; 0x1670
        DB 046h, 0eeh, 089h, 086h, 044h, 0ffh, 08bh, 086h, 044h, 0ffh, 099h, 033h, 0c2h, 02bh, 0c2h, 03bh ; ; 0x1680
        DB 006h, 016h, 013h, 07ch, 004h, 0c6h, 046h, 08bh, 001h ; ; 0x1690
        CALL    FAR PTR @Op35_17cb$qnv                 ; ; 0x1699 9a +st3 -> (35,0x17cb) EMITTED
        DB 00ah, 0c0h                                  ; ; 0x169e
        DB 00fh, 085h, 07bh, 0fch, 080h, 07eh, 08ah, 000h, 00fh, 085h, 073h, 0fch, 06ah, 002h ; ; 0x16a0
        CALL    FAR PTR @Op10_1e29$qnv                 ; ; 0x16ae 9a +st3 -> (10,0x1e29) EMITTED
        DB 083h, 0c4h, 002h, 080h, 07eh, 026h, 000h, 074h, 00dh, 016h, 08dh, 046h, 0eeh ; ; 0x16b3
        DB 050h                                        ; ; 0x16c0
        CALL    FAR PTR @Op21_01c9$qnv                 ; ; 0x16c1 9a +st3 -> (21,0x01c9) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 086h, 018h, 0ffh, 050h ; ; 0x16c6
        CALL    FAR PTR @Op8_0105$qnv                  ; ; 0x16cf 9a +st3 -> (8,0x0105) EMITTED
        DB 083h, 0c4h, 004h, 066h, 083h, 07eh, 08ch, 000h, 074h, 00eh, 0ffh, 076h ; ; 0x16d4
        DB 08eh, 0ffh, 076h, 08ch                      ; ; 0x16e0
        CALL    FAR PTR @Op20_0be7$qnv                 ; ; 0x16e4 9a +st3 -> (20,0x0be7) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 09eh    ; ; 0x16e9
        DB 050h                                        ; ; 0x16f0
        CALL    FAR PTR @Op31_2d55$qnv                 ; ; 0x16f1 9a +st3 -> (31,0x2d55) EMITTED
        DB 083h, 0c4h, 004h, 066h, 083h, 07eh, 012h, 000h, 074h, 00dh ; ; 0x16f6
        DB 016h, 08dh, 046h, 096h, 050h                ; ; 0x1700
        CALL    FAR PTR @Op31_2d55$qnv                 ; ; 0x1705 9a +st3 -> (31,0x2d55) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 086h          ; ; 0x170a
        DB 0fch, 0feh, 050h                            ; ; 0x1710
        CALL    FAR PTR @Op21_003a$qnv                 ; ; 0x1713 9a +st3 -> (21,0x003a) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 086h, 00ah, 0ffh ; ; 0x1718
        DB 050h                                        ; ; 0x1720
        CALL    FAR PTR @Op20_1744$qnv                 ; ; 0x1721 9a +st3 -> (20,0x1744) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 090h, 050h ; ; 0x1726
        CALL    FAR PTR @Op19_003a$qnv                 ; ; 0x172e 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h, 080h, 07eh, 08bh, 000h, 074h, 01ah, 0c4h, 05eh, 028h, 066h ; ; 0x1733
        DB 08bh, 046h, 0eeh, 066h, 026h, 089h, 007h, 066h, 083h, 07eh, 012h, 000h, 074h, 006h, 08ah, 046h ; ; 0x1740
        DB 088h, 088h, 046h, 08bh, 0ebh, 01fh, 0c4h, 05eh, 01eh, 026h, 08bh, 047h, 016h, 001h, 046h, 0ach ; ; 0x1750
        DB 0c4h, 05eh, 01eh, 026h, 08bh, 047h, 014h, 001h, 046h, 0aah, 0c4h, 05eh, 028h, 066h, 08bh, 046h ; ; 0x1760
        DB 0aah, 066h, 026h, 089h, 007h, 08ah, 046h, 08bh, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; ; 0x1770
        DB 0cbh                                        ; ; 0x1780
FN1781:
@Op12_1781$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h ; ; 0x1781
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x178e 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op38_0000$qnv                 ; ; 0x1793 9a +st3 -> (38,0x0000) EMITTED
        DB 089h, 056h, 0f4h, 089h, 046h, 0f2h          ; ; 0x1798
        CALL    FAR PTR @Op38_0000$qnv                 ; ; 0x179e 9a +st3 -> (38,0x0000) EMITTED
        DB 089h, 056h, 0f0h, 089h, 046h, 0eeh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh ; ; 0x17a3
        DB 076h, 0f0h, 0ffh, 076h, 0eeh                ; ; 0x17b0
        CALL    FAR PTR @Op38_0432$qnv                 ; ; 0x17b5 9a +st3 -> (38,0x0432) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 00ch          ; ; 0x17ba
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; ; 0x17c0
        CALL    FAR PTR @Op38_0432$qnv                 ; ; 0x17c9 9a +st3 -> (38,0x0432) EMITTED
        DB 083h, 0c4h                                  ; ; 0x17ce
        DB 008h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 0ffh, 076h, 0f4h ; ; 0x17d0
        DB 0ffh, 076h, 0f2h                            ; ; 0x17e0
        CALL    FAR PTR @Op38_0504$qnv                 ; ; 0x17e3 9a +st3 -> (38,0x0504) EMITTED
        DB 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0f6h, 050h ; ; 0x17e8
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; ; 0x17f0
        CALL    FAR PTR @Op36_0de0$qnv                 ; ; 0x17fc 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h, 00ch, 00ah, 0c0h, 075h, 046h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 00ch ; ; 0x1801
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; ; 0x1810
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; ; 0x1819 9a ff ff 00 00 - st3 -> (12,0x1869) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h                                  ; ; 0x181e
        DB 00ch, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; ; 0x1820
        CALL    FAR PTR @Op38_0432$qnv                 ; ; 0x182c 9a +st3 -> (38,0x0432) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh ; ; 0x1831
        DB 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h          ; ; 0x1840
        CALL    FAR PTR @Op38_0504$qnv                 ; ; 0x1846 9a +st3 -> (38,0x0504) EMITTED
        DB 083h, 0c4h, 00ch, 0ffh, 076h                ; ; 0x184b
        DB 0f4h, 0ffh, 076h, 0f2h                      ; ; 0x1850
        CALL    FAR PTR @Op38_0060$qnv                 ; ; 0x1854 9a +st3 -> (38,0x0060) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 056h, 0f0h, 08bh    ; ; 0x1859
        DB 046h, 0eeh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; ; 0x1860
FN1869:
@Op12_1869$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; ; 0x1869
        DB 01eh, 08eh, 0d8h, 0b8h, 008h, 000h          ; ; 0x1870
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1876 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh                ; ; 0x187b
        DB 007h, 089h, 046h, 0f6h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h, 089h, 046h, 0f8h, 0c4h, 05eh ; ; 0x1880
        DB 00ah, 026h, 08bh, 007h, 089h, 046h, 0fah, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 004h, 089h, 046h ; ; 0x1890
        DB 0fch, 016h, 08dh, 046h, 0f6h, 050h          ; ; 0x18a0
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; ; 0x18a6 9a ff ff 00 00 - st3 -> (12,0x1911) (BandRec43-002 PARK-ALL per CEO final law: iso bytes 9a ff ff 00 00 kept, zero records; NOSMART fold falsified the CALL rows in-boot; st3_sites.json cls-f = unwired derivation)
        DB 083h, 0c4h, 004h, 0c4h, 05eh                ; ; 0x18ab
        DB 00eh, 08bh, 046h, 0f8h, 026h, 089h, 007h, 0c4h, 05eh, 00eh, 08bh, 046h, 0fah, 026h, 089h, 047h ; ; 0x18b0
        DB 004h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 002h, 089h, 046h, 0f6h, 0c4h, 05eh, 006h, 026h, 08bh ; ; 0x18c0
        DB 047h, 006h, 089h, 046h, 0f8h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 002h, 089h, 046h, 0fah, 0c4h ; ; 0x18d0
        DB 05eh, 00ah, 026h, 08bh, 047h, 006h, 089h, 046h, 0fch, 016h, 08dh, 046h, 0f6h, 050h ; ; 0x18e0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; ; 0x18ee 9a ff ff 00 00 - st3 -> (12,0x1911) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 00eh, 08bh, 046h, 0f8h, 026h, 089h, 047h, 002h ; ; 0x18f3
        DB 0c4h, 05eh, 00eh, 08bh, 046h, 0fah, 026h, 089h, 047h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; ; 0x1900
        DB 0cbh                                        ; ; 0x1910
FN1911:
@Op12_1911$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x1911
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x191d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 002h, 0c4h, 05eh, 006h, 026h, 03bh, 007h, 07dh ; ; 0x1922
        DB 01ah, 0c4h, 05eh, 006h, 026h, 08bh, 017h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 002h, 0c4h, 05eh ; ; 0x1930
        DB 006h, 026h, 089h, 007h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 002h, 0c4h, 05eh, 006h, 026h, 08bh ; ; 0x1940
        DB 047h, 002h, 0c4h, 05eh, 006h, 026h, 03bh, 047h, 004h, 07eh, 01ch, 0c4h, 05eh, 006h, 026h, 08bh ; ; 0x1950
        DB 057h, 002h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 002h ; ; 0x1960
        DB 0c4h, 05eh, 006h, 026h, 089h, 057h, 004h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h, 0c4h, 05eh ; ; 0x1970
        DB 006h, 026h, 03bh, 047h, 006h, 07eh, 01ch, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 004h, 0c4h, 05eh ; ; 0x1980
        DB 006h, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h, 026h ; ; 0x1990
        DB 089h, 057h, 006h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 002h, 0c4h, 05eh, 006h, 026h, 03bh, 007h ; ; 0x19a0
        DB 07dh, 01ah, 0c4h, 05eh, 006h, 026h, 08bh, 017h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 002h, 0c4h ; ; 0x19b0
        DB 05eh, 006h, 026h, 089h, 007h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 002h, 0c4h, 05eh, 006h, 026h ; ; 0x19c0
        DB 08bh, 047h, 002h, 0c4h, 05eh, 006h, 026h, 03bh, 047h, 004h, 07eh, 01ch, 0c4h, 05eh, 006h, 026h ; ; 0x19d0
        DB 08bh, 057h, 002h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h ; ; 0x19e0
        DB 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 004h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 002h, 0c4h ; ; 0x19f0
        DB 05eh, 006h, 026h, 03bh, 007h, 07dh, 01ah, 0c4h, 05eh, 006h, 026h, 08bh, 017h, 0c4h, 05eh, 006h ; ; 0x1a00
        DB 026h, 08bh, 047h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 007h, 0c4h, 05eh, 006h, 026h, 089h, 057h ; ; 0x1a10
        DB 002h, 01fh, 05dh, 04dh, 0cbh                ; ; 0x1a20

SEG12C  ENDS
        END
