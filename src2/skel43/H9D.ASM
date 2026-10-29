; H9D.ASM (was H12D21711.ASM - 8.3 rename at wiring, ticket 003-task-wire9-exe) - HH16.EXE ord-9 cell [0x12d2,0x1711) (1087 B of 11903; seg 9 gid 0x1040, actor_manager band (atlas 3 files)).
; NEAR TWIN (measured this session): fixup tables identical (228/228); data differs at ONE cluster [0x0634,0x0639) (6 B, inside the 28-B fn @0x0622) - H bodies from HH16 bytes, U bodies from UNLOCK bytes.
; Segment census: 51 fns (1E-class) 11,077 B + 13 runs 826 B = 11,903 checksum-true; 228 fixups by-tgt 1:59 10:2 22:10 25:2 37:49 8:41 9:50(self) IMP:15 (DDEML modref-2 ord 113 x15); 125 far-call sites (masked 500).
; zone md5 42dff3ed564b4979a2fda4e121aa3b36 fixups 13 span 1087 B
; DEBT CLASSES: st3 -> (1,*)x59 CRT scaffold; (37,*)x49 (8,*)x41 (22,*)x10 (25,*)(10,*) neighbor providers; IMP -> @OpIMP_0002$qnv umbrella (DDEML ord 113 x15; per-ord public mints from IMPORT.LIB at wiring); (9,*)x50 SELF = PUBLIC @Op9_<off>$qnv; st2/st5 -> DGROUP rebinds.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG09C group in both EXE RSPs target-offset order (retires the SEG09C cushion row); BYTE SEGDEF, odd-start law.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_395c$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op25_0d6a$qnv:FAR

        PUBLIC  @Op9_12d2$qnv
        PUBLIC  @Op9_1336$qnv
        PUBLIC  @Op9_1414$qnv
        PUBLIC  @Op9_153c$qnv
        PUBLIC  @Op9_161f$qnv

SEG09C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG09C

FN12d2:
@Op9_12d2$qnv:                          ; = FN12d2 (far entry: seg 8)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; ; 0x12d2
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x12df 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh ; ; 0x12e4
        DB 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 06ch, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h ; ; 0x12f0
        DB 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 025h, 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 004h, 025h ; ; 0x1300
        DB 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 004h, 0c1h, 0eah, 008h, 081h ; ; 0x1310
        DB 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 08dh ; ; 0x1320
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; ; 0x1330
FN1336:
@Op9_1336$qnv:                          ; = FN1336 (far entry: seg 8)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; ; 0x1336
        DB 0b8h, 00ch, 000h                            ; ; 0x1340
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1343 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 00eh, 0c4h, 05eh, 006h ; ; 0x1348
        DB 066h, 026h, 083h, 0bfh, 00ch, 001h, 000h, 00fh, 084h, 0ach, 000h, 0c4h, 05eh, 006h, 026h, 0c4h ; ; 0x1350
        DB 09fh, 00ch, 001h, 026h, 08bh, 047h, 01eh, 026h, 08bh, 057h, 01ch, 089h, 046h, 0fch, 089h, 056h ; ; 0x1360
        DB 0fah, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h ; ; 0x1370
        DB 01fh, 026h, 0ffh, 05fh, 06ch, 083h, 0c4h, 008h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h ; ; 0x1380
        DB 07eh, 0f6h, 000h, 074h, 072h, 033h, 0f6h, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 00ah, 066h ; ; 0x1390
        DB 089h, 046h, 0f2h, 0ebh, 040h, 0c4h, 05eh, 0f2h, 026h, 08bh, 007h, 025h, 0ffh, 000h, 0c1h, 0e0h ; ; 0x13a0
        DB 008h, 0c4h, 05eh, 0f2h, 026h, 08bh, 017h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h ; ; 0x13b0
        DB 03bh, 0c7h, 075h, 00fh, 08bh, 056h, 0f4h, 08bh, 046h, 0f2h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; ; 0x13c0
        DB 05dh, 04dh, 0cbh, 046h, 033h, 0c0h, 0b9h, 0ffh, 0ffh, 083h, 046h, 0f2h, 00ch, 015h, 000h, 000h ; ; 0x13d0; st5@0x13d7 IMPORT#2:113 RAW/DEBT
        DB 0d3h, 0e0h, 001h, 046h, 0f4h, 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 004h, 025h, 0ffh, 000h, 0c1h ; ; 0x13e0
        DB 0e0h, 008h, 0c4h, 05eh, 0f6h, 026h, 08bh, 057h, 004h, 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h ; ; 0x13f0
        DB 00bh, 0c2h, 040h, 03bh, 0c6h, 077h, 09eh, 033h, 0d2h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh ; ; 0x1400
        DB 01fh, 05dh, 04dh, 0cbh                      ; ; 0x1410
FN1414:
@Op9_1414$qnv:                          ; = FN1414 (far entry: seg 8)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 014h ; ; 0x1414
        DB 000h                                        ; ; 0x1420
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1421 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 00ch, 001h ; ; 0x1426
        DB 000h, 00fh, 084h, 0fbh, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 08bh, 047h ; ; 0x1430
        DB 01eh, 026h, 08bh, 057h, 01ch, 089h, 046h, 0fch, 089h, 056h, 0fah, 0c4h, 05eh, 006h, 026h, 0c4h ; ; 0x1440
        DB 09fh, 00ch, 001h, 026h, 08bh, 047h, 026h, 026h, 08bh, 057h, 024h, 089h, 046h, 0f8h, 089h, 056h ; ; 0x1450
        DB 0f6h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h ; ; 0x1460
        DB 01fh, 026h, 0ffh, 05fh, 06ch, 083h, 0c4h, 008h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 066h, 083h ; ; 0x1470
        DB 07eh, 0f2h, 000h, 00fh, 084h, 0a9h, 000h, 033h, 0f6h, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 047h ; ; 0x1480
        DB 00ah, 066h, 089h, 046h, 0eeh, 0ebh, 075h, 0c4h, 05eh, 0eeh, 026h, 083h, 07fh, 002h, 0ffh, 074h ; ; 0x1490
        DB 059h, 0c4h, 05eh, 0eeh, 026h, 08bh, 047h, 002h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh ; ; 0x14a0
        DB 0eeh, 026h, 08bh, 057h, 002h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 033h, 0d2h ; ; 0x14b0
        DB 003h, 046h, 0f6h, 083h, 0d2h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e2h, 003h, 056h, 0f8h, 089h, 056h ; ; 0x14c0; st5@0x14c7 IMPORT#2:113 RAW/DEBT
        DB 0ech, 089h, 046h, 0eah, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah ; ; 0x14d0
        CALL    FAR PTR @Op25_0d6a$qnv                 ; ; 0x14e0 9a +st3 -> (25,0x0d6a) EMITTED
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 00eh, 08bh, 056h, 0f0h, 08bh ; ; 0x14e5
        DB 046h, 0eeh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 046h, 033h, 0c0h, 0b9h, 0ffh, 0ffh ; ; 0x14f0; st5@0x14fe IMPORT#2:113 RAW/DEBT
        DB 083h, 046h, 0eeh, 00ch, 015h, 000h, 000h, 0d3h, 0e0h, 001h, 046h, 0f0h, 0c4h, 05eh, 0f2h, 026h ; ; 0x1500
        DB 08bh, 047h, 004h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f2h, 026h, 08bh, 057h, 004h ; ; 0x1510
        DB 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 03bh, 0c6h, 00fh, 087h, 067h, 0ffh ; ; 0x1520
        DB 033h, 0d2h, 033h, 0c0h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; ; 0x1530
FN153c:
@Op9_153c$qnv:                          ; = FN153c (far entry: seg 8)
        DB 08ch, 0d0h, 090h, 045h                      ; ; 0x153c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; ; 0x1540
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1549 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh                                  ; ; 0x154e
        DB 076h, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 00ch, 001h, 000h, 00fh, 084h, 0b3h, 000h ; ; 0x1550
        DB 083h, 0feh, 001h, 00fh, 08ch, 0ach, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h ; ; 0x1560
        DB 08bh, 047h, 01eh, 026h, 08bh, 057h, 01ch, 089h, 046h, 0fch, 089h, 056h, 0fah, 066h, 0ffh, 076h ; ; 0x1570
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; ; 0x1580
        DB 06ch, 083h, 0c4h, 008h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h ; ; 0x1590
        DB 072h, 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 004h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh ; ; 0x15a0
        DB 0f6h, 026h, 08bh, 057h, 004h, 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 005h, 002h ; ; 0x15b0
        DB 000h, 03bh, 0c6h, 076h, 04eh, 08bh, 0c6h, 099h, 050h, 052h, 033h, 0d2h, 0b8h, 00ch, 000h, 059h ; ; 0x15c0
        DB 05bh                                        ; ; 0x15d0
        CALL    FAR PTR @Op1_395c$qnv                  ; ; 0x15d1 9a +st3 -> (1,0x395c) EMITTED
        DB 0c4h, 05eh, 0f6h, 026h, 003h, 047h, 00ah, 083h, 0d2h, 000h ; ; 0x15d6
        DB 0b9h, 0ffh, 0ffh, 0d3h, 0e2h, 026h, 003h, 057h, 00ch, 0bbh, 0ffh, 0ffh, 0b9h, 0f4h, 0ffh, 003h ; ; 0x15e0; st5@0x15e1 IMPORT#2:113 RAW/DEBT
        DB 0c8h, 083h, 0d3h, 000h, 052h, 051h, 0b9h, 0ffh, 0ffh, 0d3h, 0e3h, 058h, 05ah, 003h, 0dah, 089h ; ; 0x15f0; st5@0x15f7 IMPORT#2:113 RAW/DEBT
        DB 05eh, 0f4h, 089h, 046h, 0f2h, 08bh, 056h, 0f4h, 08bh, 046h, 0f2h, 05eh, 08dh, 066h, 0feh, 01fh ; ; 0x1600
        DB 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; ; 0x1610
FN161f:
@Op9_161f$qnv:                          ; = FN161f (far entry: seg 8)
        DB 08ch                                        ; ; 0x161f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; ; 0x1620
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x162c 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 00ch, 001h, 000h, 00fh, 084h, 0c3h ; ; 0x1631
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 08bh, 047h, 01eh, 026h, 08bh, 057h ; ; 0x1640
        DB 01ch, 089h, 046h, 0fch, 089h, 056h, 0fah, 033h, 0ffh, 08bh, 046h, 0fch, 08bh, 056h, 0fah, 083h ; ; 0x1650
        DB 0c2h, 002h, 089h, 046h, 0f8h, 089h, 056h, 0f6h, 0ebh, 078h, 033h, 0f6h, 0c4h, 05eh, 0f6h, 066h ; ; 0x1660
        DB 026h, 08bh, 047h, 00ah, 066h, 089h, 046h, 0f2h, 0ebh, 041h, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh ; ; 0x1670
        DB 047h, 008h, 066h, 03bh, 046h, 00ah, 075h, 021h, 066h, 083h, 07eh, 00eh, 000h, 074h, 00bh, 0c4h ; ; 0x1680
        DB 05eh, 00eh, 066h, 08bh, 046h, 0f6h, 066h, 026h, 089h, 007h, 08bh, 056h, 0f4h, 08bh, 046h, 0f2h ; ; 0x1690
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 046h, 033h, 0c0h, 0b9h, 0ffh, 0ffh, 083h ; ; 0x16a0; st5@0x16ad IMPORT#2:113 RAW/DEBT
        DB 046h, 0f2h, 00ch, 015h, 000h, 000h, 0d3h, 0e0h, 001h, 046h, 0f4h, 0c4h, 05eh, 0f6h, 026h, 08bh ; ; 0x16b0
        DB 047h, 004h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f6h, 026h, 08bh, 057h, 004h, 0c1h ; ; 0x16c0
        DB 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 03bh, 0c6h, 077h, 09dh, 047h, 083h, 046h ; ; 0x16d0
        DB 0f6h, 00eh, 0c4h, 05eh, 0fah, 026h, 08bh, 007h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh ; ; 0x16e0
        DB 0fah, 026h, 08bh, 017h, 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 03bh, 0c7h ; ; 0x16f0
        DB 00fh, 087h, 066h, 0ffh, 033h, 0d2h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; ; 0x1700
        DB 0cbh                                        ; ; 0x1710
; EXTRN demanded: @Op1_395c$qnv, @Op1_41cb$qnv, @Op25_0d6a$qnv
; DEBT rows:
;   0x13d7 st5 -> IMPORT#2:113
;   0x14c7 st5 -> IMPORT#2:113
;   0x14fe st5 -> IMPORT#2:113
;   0x15e1 st5 -> IMPORT#2:113
;   0x15f7 st5 -> IMPORT#2:113
;   0x16ad st5 -> IMPORT#2:113

SEG09C  ENDS
        END
