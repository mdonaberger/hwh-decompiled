; H33519CF.ASM - HH16.EXE ord-11 cell [0x1335,0x19cf) (1690 B of 7680; seg 11 gid 0x1050, census (prefs band)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 7,680; fixup TABLES DIFFER (221/221 records, identical soffset sets; 27 far-call targets shifted per binary: H -> 0x2a0f, 0x2a0f, 0x2a0f, 0x2a0f, 0x20ba, 0x20ba, 0x20ba, 0x20ba, 0x1784, 0x17cb, 0x1784, 0x17cb, 0x3e52, 0x1784, 0x3e52, 0x17cb, 0x1784, 0x3e52, 0x17cb, 0x1784, 0x3e52, 0x17cb, 0x1784, 0x3e52, 0x17cb, 0x32e6, 0x3404, U -> 0x2994, 0x2994, 0x2994, 0x2994, 0x21e2, 0x21e2, 0x21e2, 0x21e2, 0x173c, 0x1783, 0x173c, 0x1783, 0x3d62, 0x173c, 0x3d62, 0x1783, 0x173c, 0x3d62, 0x1783, 0x173c, 0x3d62, 0x1783, 0x173c, 0x3d62, 0x1783, 0x3253, 0x3371); data differs at 66 B in 21 clusters of the per-binary DGROUP-immediate class (
;         [0x138d,0x138f) [0x1399,0x139b) [0x13b3,0x13b5) [0x13fe,0x1400)
;         [0x140b,0x140d) [0x1440,0x1442) [0x144e,0x1450) [0x1479,0x147f)
;         [0x148d,0x148f) [0x1618,0x161a) [0x1631,0x1633) [0x16da,0x16dc)
;         [0x19f0,0x1a05) [0x1a25,0x1a32) [0x1a3d,0x1a3f) [0x1b03,0x1b05)
;         [0x1c6a,0x1c70) [0x1ca8,0x1cae) [0x1ce6,0x1cec) [0x1d1b,0x1d21)
;         [0x1d82,0x1d88)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 55 fns (1E-class) 5,710 B + 10 runs 1,970 B = 7,680 checksum-true (both binaries, identical span tables); 221 fixups by-tgt 1:66 11:50 12:3 22:6 28:35 31:11 35:12 36:2 37:5 5:29 IMP:2; by-stype st2 4 / st3 217; 149 far-call sites.; 2 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 481a3d7077519542199b7b0d9ffbae10 fixups 34 span 1690 B
; DEBT CLASSES: st3 -> (1,*) CRT x66, (12,*) x3, (22,*) x6, (28,*) x2, (31,*) x11, (35,*) x12, (36,*) x2, (37,*) x5, (5,*) x29, (IMP,*) x2 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op11_* set); IMP:x2 -> @OpIMP umbrellas (IMPORT#2 band, 1 modref, landed, no IMPORT.LIB rows); ; 11 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG11C group in both EXE RSPs target-offset order (this chain slots after the SEG10C cells and before the shrunk S43PA4A pad (now SEG12C only; ticket 001-exe-w7, the PA4A head+tail shrinks); DEF ordinal 11 by first appearance); BYTE SEGDEF at the 0x1335 start; mints 1 (the EXT43 @Op11_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_32f7$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_054e$qnv:FAR
        EXTRN   @Op36_009e$qnv:FAR
        EXTRN   @Op36_01ad$qnv:FAR
        EXTRN   @Op37_029c$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR

        PUBLIC  @Op11_19ba$qnv
        PUBLIC  @Op11_1335$qnv
        PUBLIC  @Op11_134c$qnv
        PUBLIC  @Op11_136f$qnv
        PUBLIC  @Op11_1696$qnv
        PUBLIC  @Op11_1726$qnv
        PUBLIC  @Op11_13d9$qnv
        PUBLIC  @Op11_179c$qnv
        PUBLIC  @Op11_17d7$qnv
        PUBLIC  @Op11_1878$qnv
        PUBLIC  @Op11_18b5$qnv
        PUBLIC  @Op11_18ec$qnv
        PUBLIC  @Op11_1929$qnv
        PUBLIC  @Op11_195c$qnv
        PUBLIC  @Op11_198a$qnv

SEG11C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG11C

FN1335:
@Op11_1335$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; ; 0x1335
        DB 0c0h                                        ; ; 0x1340
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1341 9a +st3 -> (1,0x41cb) EMITTED
        DB 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh          ; ; 0x1346
FN134c:
@Op11_134c$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; ; 0x134c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x1350
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1358 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h                            ; ; 0x135d
        DB 0ffh, 076h, 006h                            ; ; 0x1360
        CALL    FAR PTR @Op36_01ad$qnv                 ; ; 0x1363 9a +st3 -> (36,0x01ad) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; ; 0x1368
FN136f:
@Op11_136f$qnv:
        DB 08ch                                        ; ; 0x136f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x1370
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x137b 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 0ebh, 03fh, 08bh, 0deh, 069h, 0dbh, 001h, 001h, 080h, 0bfh, 030h, 058h, 000h ; ; 0x1380
        DB 075h, 031h, 08bh, 0c6h, 069h, 0c0h, 001h, 001h, 005h, 030h, 057h, 01eh, 050h, 0ffh, 076h, 008h ; ; 0x1390
        DB 0ffh, 076h, 006h                            ; ; 0x13a0
        CALL    FAR PTR @Op36_009e$qnv                 ; ; 0x13a3 9a +st3 -> (36,0x009e) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0deh, 069h, 0dbh, 001h ; ; 0x13a8
        DB 001h, 0c6h, 087h, 030h, 058h, 001h, 0c4h, 05eh, 00ah, 026h, 089h, 037h, 033h, 0c0h, 05eh, 01fh ; ; 0x13b0
        DB 05dh, 04dh, 0cbh, 046h, 083h, 0feh, 00ah, 07ch, 0bch, 0c4h, 05eh, 00ah, 026h, 0c7h, 007h, 0ffh ; ; 0x13c0
        DB 0ffh, 0b8h, 0d6h, 0ffh, 05eh, 01fh, 05dh, 04dh, 0cbh ; ; 0x13d0
FN13d9:
@Op11_13d9$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; ; 0x13d9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; ; 0x13e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x13e5 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 056h, 006h, 00bh, 0d2h, 07ch          ; ; 0x13ea
        DB 023h, 083h, 0fah, 00ah, 07dh, 01eh, 08bh, 0dah, 069h, 0dbh, 001h, 001h, 080h, 0bfh, 030h, 058h ; ; 0x13f0
        DB 000h, 074h, 011h, 08bh, 0dah, 069h, 0dbh, 001h, 001h, 0c6h, 087h, 030h, 058h, 000h, 033h, 0c0h ; ; 0x1400
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0dah, 0ffh, 01fh, 05dh, 04dh, 0cbh ; ; 0x1410
FN141b:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; ; 0x141b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; ; 0x1420
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1427 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 04eh, 006h, 00bh                      ; ; 0x142c
        DB 0c9h, 07ch, 021h, 083h, 0f9h, 00ah, 07dh, 01ch, 08bh, 0d9h, 069h, 0dbh, 001h, 001h, 080h, 0bfh ; ; 0x1430
        DB 030h, 058h, 000h, 074h, 00fh, 08bh, 0c1h, 069h, 0c0h, 001h, 001h, 08ch, 0dah, 005h, 030h, 057h ; ; 0x1440
        DB 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; ; 0x1450
FN145c:
        DB 08ch, 0d0h, 090h, 045h                      ; ; 0x145c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x1460
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1468 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh                            ; ; 0x146d
        DB 008h, 000h, 075h, 01bh, 0ffh, 076h, 006h, 01eh, 068h, 060h, 012h, 01eh, 068h, 03ah, 061h ; ; 0x1470
        CALL    FAR PTR @Op1_32f7$qnv                  ; ; 0x147f 9a +st3 -> (1,0x32f7) EMITTED
        DB 083h, 0c4h, 00ah, 08ch, 05eh, 00ah, 0c7h, 046h, 008h, 03ah, 061h, 08bh ; ; 0x1484
        DB 056h, 00ah, 08bh, 046h, 008h, 01fh, 05dh, 04dh, 0cbh ; ; 0x1490
FN1499:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; ; 0x1499
        DB 01eh, 08eh, 0d8h, 0b8h, 012h, 000h          ; ; 0x14a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x14a6 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 01ah, 066h                ; ; 0x14ab
        DB 026h, 0c7h, 007h, 000h, 000h, 000h, 000h, 066h, 08bh, 046h, 016h, 066h, 0d1h, 0e0h, 066h, 040h ; ; 0x14b0
        DB 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah ; ; 0x14c0
        CALL    FAR PTR @Op22_054e$qnv                 ; ; 0x14c8 9a +st3 -> (22,0x054e) EMITTED
        DB 083h, 0c4h, 004h                            ; ; 0x14cd
        DB 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 00fh, 084h, 0d2h, 000h, 016h ; ; 0x14d0
        DB 08dh, 046h, 0f2h, 050h, 066h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0ffh, 076h ; ; 0x14e0
        DB 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; ; 0x14f0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; ; 0x1500 9a ff ff 00 00 - st3 -> (11,0x1696) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 018h, 08bh, 0f0h, 00bh, 0f6h, 00fh, 085h, 08fh, 000h ; ; 0x1505
        DB 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0ech, 0ebh, 07ch, 0c4h, 05eh, 0ech, 026h, 08ah, 007h ; ; 0x1510
        DB 098h, 089h, 046h, 0f0h, 0ffh, 046h, 0ech, 083h, 07eh, 0f0h, 061h, 07ch, 006h, 083h, 046h, 0f0h ; ; 0x1520
        DB 0a9h, 0ebh, 010h, 083h, 07eh, 0f0h, 041h, 07ch, 006h, 083h, 046h, 0f0h, 0c9h, 0ebh, 004h, 083h ; ; 0x1530
        DB 06eh, 0f0h, 030h, 08ah, 046h, 0f0h, 0c0h, 0e0h, 004h, 0c4h, 05eh, 012h, 026h, 088h, 007h, 0c4h ; ; 0x1540
        DB 05eh, 0ech, 026h, 08ah, 007h, 098h, 089h, 046h, 0f0h, 0ffh, 046h, 0ech, 083h, 07eh, 0f0h, 061h ; ; 0x1550
        DB 07ch, 006h, 083h, 046h, 0f0h, 0a9h, 0ebh, 010h, 083h, 07eh, 0f0h, 041h, 07ch, 006h, 083h, 046h ; ; 0x1560
        DB 0f0h, 0c9h, 0ebh, 004h, 083h, 06eh, 0f0h, 030h, 0c4h, 05eh, 012h, 026h, 08ah, 007h, 002h, 046h ; ; 0x1570
        DB 0f0h, 0c4h, 05eh, 012h, 026h, 088h, 007h, 0ffh, 046h, 012h, 0c4h, 05eh, 01ah, 066h, 026h, 0ffh ; ; 0x1580
        DB 007h, 066h, 083h, 06eh, 0f2h, 002h, 066h, 083h, 07eh, 0f2h, 002h, 00fh, 08dh, 07bh, 0ffh, 0ffh ; ; 0x1590
        DB 076h, 0f8h, 0ffh, 076h, 0f6h                ; ; 0x15a0
        CALL    FAR PTR @Op37_0833$qnv                 ; ; 0x15a5 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 009h, 0ebh          ; ; 0x15aa
        DB 007h                                        ; ; 0x15b0
        CALL    FAR PTR @Op37_029c$qnv                 ; ; 0x15b1 9a +st3 -> (37,0x029c) EMITTED
        DB 08bh, 0f0h, 08bh, 0c6h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; ; 0x15b6
        DB 04dh, 0cbh                                  ; ; 0x15c0
FN15c2:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; ; 0x15c2
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x15cf 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 066h, 08bh, 046h, 016h, 066h, 0d1h, 0e0h, 066h, 089h, 046h, 0fah ; ; 0x15d4
        DB 066h, 08bh, 046h, 0fah, 066h, 040h, 066h, 050h ; ; 0x15e0
        CALL    FAR PTR @Op22_054e$qnv                 ; ; 0x15e8 9a +st3 -> (22,0x054e) EMITTED
        DB 083h, 0c4h, 004h                            ; ; 0x15ed
        DB 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 00fh, 084h, 086h, 000h, 066h ; ; 0x15f0
        DB 08bh, 046h, 0f6h, 066h, 089h, 046h, 0f2h, 0ebh, 03ah, 0c4h, 05eh, 012h, 026h, 08ah, 007h, 0b4h ; ; 0x1600
        DB 000h, 0c1h, 0f8h, 004h, 08bh, 0d8h, 08ah, 087h, 050h, 012h, 0c4h, 05eh, 0f2h, 026h, 088h, 007h ; ; 0x1610
        DB 0ffh, 046h, 0f2h, 0c4h, 05eh, 012h, 026h, 08ah, 007h, 098h, 025h, 00fh, 000h, 08bh, 0d8h, 08ah ; ; 0x1620
        DB 087h, 050h, 012h, 0c4h, 05eh, 0f2h, 026h, 088h, 007h, 0ffh, 046h, 0f2h, 0ffh, 046h, 012h, 066h ; ; 0x1630
        DB 0ffh, 04eh, 016h, 066h, 083h, 07eh, 016h, 000h, 07fh, 0bfh, 0c4h, 05eh, 0f2h, 026h, 0c6h, 007h ; ; 0x1640
        DB 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; ; 0x1650
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; ; 0x1660
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; ; 0x1669 9a ff ff 00 00 - st3 -> (11,0x1726) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h                                  ; ; 0x166e
        DB 010h, 08bh, 0f0h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; ; 0x1670
        CALL    FAR PTR @Op37_0833$qnv                 ; ; 0x1679 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h                                  ; ; 0x167e
        DB 004h, 0ebh, 009h, 0ebh, 007h                ; ; 0x1680
        CALL    FAR PTR @Op37_029c$qnv                 ; ; 0x1685 9a +st3 -> (37,0x029c) EMITTED
        DB 08bh, 0f0h, 08bh, 0c6h, 05eh, 08dh          ; ; 0x168a
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; ; 0x1690
FN1696:
@Op11_1696$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; ; 0x1696
        DB 0b8h, 004h, 000h                            ; ; 0x16a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x16a3 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0ffh, 076h, 006h, 00eh, 0e8h, 06bh, 0fdh ; ; 0x16a8; e8 -> 0x141b intra-cell
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 04eh ; ; 0x16b0
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 00eh ; ; 0x16c0
        DB 0e8h, 089h, 0fdh, 083h, 0c4h, 006h, 052h, 050h, 01eh, 068h, 066h, 012h, 0ffh, 076h, 014h, 0ffh ; ; 0x16d0; e8 -> 0x145c intra-cell
        DB 076h, 012h, 0ffh, 076h, 016h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; ; 0x16e0
        CALL    FAR PTR @OpIMP_0002$qnv                ; ; 0x16eb 9a +st3 -> IMPORT#2:128 EMITTED
        DB 066h, 098h, 0c4h, 05eh, 01ah, 066h, 026h, 089h, 007h, 0c4h, 05eh, 01ah, 066h, 026h, 083h, 03fh ; ; 0x16f0
        DB 000h, 07eh, 004h, 033h, 0c0h, 0ebh, 003h, 0b8h, 040h, 0ffh, 08bh, 0f0h, 0ebh, 00eh, 0c4h, 05eh ; ; 0x1700
        DB 01ah, 066h, 026h, 0c7h, 007h, 000h, 000h, 000h, 000h, 0beh, 03fh, 0ffh, 08bh, 0c6h, 05eh, 08dh ; ; 0x1710
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; ; 0x1720
FN1726:
@Op11_1726$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; ; 0x1726
        DB 0b8h, 006h, 000h                            ; ; 0x1730
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1733 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0ffh, 076h, 006h, 00eh, 0e8h, 0dbh, 0fch ; ; 0x1738; e8 -> 0x141b intra-cell
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03fh ; ; 0x1740
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 00eh ; ; 0x1750
        DB 0e8h, 0f9h, 0fch, 083h, 0c4h, 006h, 052h, 050h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h ; ; 0x1760; e8 -> 0x145c intra-cell
        DB 0fch, 0ffh, 076h, 0fah                      ; ; 0x1770
        CALL    FAR PTR @OpIMP_0002$qnv                ; ; 0x1774 9a +st3 -> IMPORT#2:129 EMITTED
        DB 089h, 046h, 0f8h, 083h, 07eh, 0f8h, 000h    ; ; 0x1779
        DB 074h, 004h, 033h, 0c0h, 0ebh, 003h, 0b8h, 03fh, 0ffh, 08bh, 0f0h, 0ebh, 005h, 0ebh, 003h, 0beh ; ; 0x1780
        DB 03fh, 0ffh, 08bh, 0c6h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; ; 0x1790
FN179c:
@Op11_179c$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; ; 0x179c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x17a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x17a8 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 018h                            ; ; 0x17ad
        DB 0ffh, 076h, 016h, 066h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 06ah, 000h ; ; 0x17b0
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c9h, 0fch ; ; 0x17c0; e8 -> 0x1499 intra-cell
        DB 083h, 0c4h, 018h, 01fh, 05dh, 04dh, 0cbh    ; ; 0x17d0
FN17d7:
@Op11_17d7$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; ; 0x17d7
        DB 0d8h, 033h, 0c0h                            ; ; 0x17e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x17e3 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh ; ; 0x17e8
        DB 076h, 00eh, 066h, 06ah, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; ; 0x17f0
        DB 006h, 00eh, 0e8h, 0bdh, 0fdh, 083h, 0c4h, 014h, 01fh, 05dh, 04dh, 0cbh ; ; 0x1800; e8 -> 0x15c2 intra-cell
FN180c:
@Op11_180c$qnv LABEL BYTE
        PUBLIC @Op11_180c$qnv
        DB 08ch    ; 0x180c (mint @Op11_180c$qnv)
        DB 0d0h, 090h, 045h    ; 0x180d
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x1810
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1818 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 018h                            ; ; 0x181d
        DB 0ffh, 076h, 016h, 066h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 06ah, 000h ; ; 0x1820
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 056h, 0feh ; ; 0x1830; e8 -> 0x1696 intra-cell
        DB 083h, 0c4h, 018h, 01fh, 05dh, 04dh, 0cbh    ; ; 0x1840
FN1847:
@Op11_1847$qnv LABEL BYTE
        PUBLIC @Op11_1847$qnv
        DB 08ch    ; 0x1847 (mint @Op11_1847$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh    ; 0x1848
        DB 0d8h, 033h, 0c0h                            ; ; 0x1850
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1853 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 06ah ; ; 0x1858
        DB 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0b5h ; ; 0x1860; e8 -> 0x1726 intra-cell
        DB 0feh, 083h, 0c4h, 010h, 01fh, 05dh, 04dh, 0cbh ; ; 0x1870
FN1878:
@Op11_1878$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; ; 0x1878
        DB 08eh, 0d8h, 033h, 0c0h                      ; ; 0x1880
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1884 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 01ah, 0ffh, 076h, 018h, 066h    ; ; 0x1889
        DB 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 06ah ; ; 0x1890
        DB 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0ebh, 0fbh, 083h, 0c4h ; ; 0x18a0; e8 -> 0x1499 intra-cell
        DB 018h, 01fh, 05dh, 04dh, 0cbh                ; ; 0x18b0
FN18b5:
@Op11_18b5$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; ; 0x18b5
        DB 0c0h                                        ; ; 0x18c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x18c1 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h ; ; 0x18c6
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 06ah, 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; ; 0x18d0
        DB 006h, 00eh, 0e8h, 0ddh, 0fch, 083h, 0c4h, 014h, 01fh, 05dh, 04dh, 0cbh ; ; 0x18e0; e8 -> 0x15c2 intra-cell
FN18ec:
@Op11_18ec$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; ; 0x18ec
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x18f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x18f8 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 01ah                            ; ; 0x18fd
        DB 0ffh, 076h, 018h, 066h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; ; 0x1900
        DB 0ffh, 076h, 00ch, 06ah, 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; ; 0x1910; e8 -> 0x1696 intra-cell
        DB 074h, 0fdh, 083h, 0c4h, 018h, 01fh, 05dh, 04dh, 0cbh ; ; 0x1920
FN1929:
@Op11_1929$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; ; 0x1929
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; ; 0x1930
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1935 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 012h, 0ffh, 076h, 010h          ; ; 0x193a
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 06ah, 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; ; 0x1940
        DB 006h, 00eh, 0e8h, 0d1h, 0fdh, 083h, 0c4h, 010h, 01fh, 05dh, 04dh, 0cbh ; ; 0x1950; e8 -> 0x1726 intra-cell
FN195c:
@Op11_195c$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; ; 0x195c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; ; 0x1960
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1968 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h                            ; ; 0x196d
        DB 066h, 06ah, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; ; 0x1970
        DB 0e8h, 0a3h, 0fdh, 083h, 0c4h, 010h, 01fh, 05dh, 04dh, 0cbh ; ; 0x1980; e8 -> 0x1726 intra-cell
FN198a:
@Op11_198a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; ; 0x198a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; ; 0x1990
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1996 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 0ffh, 076h                ; ; 0x199b
        DB 00eh, 0ffh, 076h, 00ch, 06ah, 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; ; 0x19a0
        DB 0e8h, 073h, 0fdh, 083h, 0c4h, 010h, 01fh, 05dh, 04dh, 0cbh ; ; 0x19b0; e8 -> 0x1726 intra-cell
FN19ba:
@Op11_19ba$qnv:                          ; = FN19BA (the SEG11C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; ; 0x19ba
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; ; 0x19c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x19c6 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; ; 0x19cb

SEG11C  ENDS
        END
