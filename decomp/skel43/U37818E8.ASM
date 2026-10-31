; U37818E8.ASM - UNLOCK.EXE ord-7 cell [0x1378,0x18e8) (1392 B of 8219; seg 7 gid 0x1030, scene/scene_manager.cpp band).
; TRUE TWIN (measured this session): HH16 ord-7 == UNLOCK ord-7, md5 de90fd56d00cf839acac9c3d4dfa3c65, data AND all 130 fixups byte-identical - ONE authoring pass serves both EXEs (16,438 B per pass).
; Segment census: 26 fns (1E-class) 6,975 B + 10 runs 1,244 B = 8,219 checksum-true; 130 fixups by-tgt 1:46 14:19 15:4 40:10 7:51(self); by-stype st3 98 / st2 14 / st5 18; 79 far-call sites.
; zone md5 e61e82e1b8c2469b4a7d6425a460d4da fixups 17 span 1392 B
; DEBT CLASSES: st3 -> (1,*) CRT (@Op1_41cb/415e/40be + @Op1_480f NEW scaffold name); (14*)(15*)(40*) neighbor providers; (7,*) SELF = PUBLIC @Op7_<off>$qnv at wiring; st2 armed heads + self base slots -> DGROUP EH rebind; st5 imm-lits vtable/self slots (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG07C group in both EXE RSPs in target-offset order (retires the SEG07C cushion row); WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op14_0bf7$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op7_0000$qnv:FAR
        EXTRN   @Op7_1f64$qnv:FAR
        PUBLIC  @Op7_1378$qnv
        PUBLIC  @Op7_18c4$qnv
        PUBLIC  @Op7_18d2$qnv

SEG07C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG07C

FN1378:
@Op7_1378$qnv:                          ; = FN1378 (the SEG07C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1378
        DB 08eh, 0d8h, 0b8h, 05ah, 000h                ; 0x1380
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1385 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x138a
        DB      0ffh, 0ffh              ; 0x138b +st2 -> (7,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op7_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x138d
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x1390 9a +st3 -> (40,0x0000) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0c8h, 0ebh, 018h, 0c4h ; 0x1395
        DB 05eh, 0c8h, 066h, 026h, 08bh, 047h, 040h, 066h, 029h, 046h, 00ah, 0c4h, 05eh, 0c8h, 066h, 026h ; 0x13a0
        DB 08bh, 047h, 008h, 066h, 089h, 046h, 0c8h, 0c4h, 05eh, 0c8h, 066h, 026h, 08bh, 047h, 040h, 066h ; 0x13b0
        DB 03bh, 046h, 00ah, 07ch, 0dah, 066h, 083h, 07eh, 00ah, 000h, 075h, 022h, 0c4h, 05eh, 0c8h, 066h ; 0x13c0
        DB 026h, 083h, 07fh, 00ch, 000h, 074h, 017h, 066h, 08bh, 046h, 0c8h, 066h, 089h, 046h, 0c4h, 0c4h ; 0x13d0
        DB 05eh, 0c8h, 066h, 026h, 08bh, 047h, 00ch, 066h, 089h, 046h, 0c8h, 0e9h, 0d4h, 000h, 0c4h, 05eh ; 0x13e0
        DB 0c8h, 066h, 026h, 08bh, 047h, 040h, 066h, 03bh, 046h, 00ah, 00fh, 08eh, 0b8h, 000h, 06ah, 059h ; 0x13f0
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x1400 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h ; 0x1405
        DB 074h, 026h, 0c7h, 046h, 0e0h, 00eh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 0fch ; 0x1410
        DB 0ffh, 076h, 0fah, 00eh, 0e8h, 030h, 0f1h, 083h, 0c4h, 008h, 066h, 036h, 083h, 02eh, 010h, 000h ; 0x1420; e8 -> 0x0557 cross-cell
        DB 002h, 0c7h, 046h, 0e0h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h ; 0x1430
        DB 0c6h, 089h, 046h, 0c4h, 0c4h, 05eh, 0c8h, 066h, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 0c4h, 066h ; 0x1440
        DB 026h, 089h, 047h, 008h, 0c4h, 05eh, 0c8h, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 015h, 0c4h ; 0x1450
        DB 05eh, 0c8h, 026h, 0c4h, 05fh, 008h, 08bh, 046h, 0c6h, 08bh, 056h, 0c4h, 026h, 089h, 047h, 00eh ; 0x1460
        DB 026h, 089h, 057h, 00ch, 0c4h, 05eh, 0c8h, 066h, 08bh, 046h, 0c4h, 066h, 026h, 089h, 047h, 008h ; 0x1470
        DB 0c4h, 05eh, 0c4h, 066h, 08bh, 046h, 0c8h, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 0c8h, 066h ; 0x1480
        DB 026h, 08bh, 047h, 040h, 066h, 02bh, 046h, 00ah, 0c4h, 05eh, 0c4h, 066h, 026h, 089h, 047h, 040h ; 0x1490
        DB 0c4h, 05eh, 0c8h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 040h, 0c4h, 05eh, 0c8h, 026h ; 0x14a0
        DB 0c6h, 047h, 058h, 000h, 0ebh, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h ; 0x14b0
        DB 046h, 0c4h, 0c4h, 05eh, 0c8h, 066h, 026h, 08bh, 047h, 012h, 066h, 089h, 046h, 0d0h, 0c4h, 05eh ; 0x14c0
        DB 0c8h, 066h, 026h, 08bh, 047h, 016h, 066h, 089h, 046h, 0cch, 0c4h, 05eh, 0c8h, 066h, 026h, 08bh ; 0x14d0
        DB 047h, 040h, 066h, 003h, 046h, 012h, 066h, 089h, 046h, 0b8h, 066h, 08bh, 046h, 0c8h, 066h, 089h ; 0x14e0
        DB 046h, 0c0h, 0c4h, 05eh, 0c0h, 066h, 026h, 08bh, 047h, 040h, 066h, 001h, 046h, 0cch, 0ebh, 020h ; 0x14f0
        DB 0c4h, 05eh, 0d0h, 066h, 026h, 08bh, 047h, 01dh, 066h, 029h, 046h, 0cch, 0ffh, 076h, 0d2h, 0ffh ; 0x1500
        DB 076h, 0d0h                                  ; 0x1510
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x1512 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0d2h, 089h, 046h, 0d0h ; 0x1517
        DB 0c4h, 05eh, 0d0h, 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh, 046h, 0cch, 07ch, 0d2h, 0ffh, 076h ; 0x1520
        DB 0d2h, 0ffh, 076h, 0d0h                      ; 0x1530
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x1534 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h, 004h, 00bh, 0c2h, 074h, 00eh    ; 0x1539
        DB 0c4h, 05eh, 0d0h, 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh, 046h, 0cch, 074h, 0b2h, 0e9h, 0ebh ; 0x1540
        DB 001h, 0c4h, 05eh, 00eh, 066h, 026h, 083h, 07fh, 040h, 0ffh, 075h, 055h, 06ah, 059h ; 0x1550
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x155e 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h, 074h, 026h ; 0x1563
        DB 0c7h, 046h, 0e0h, 01eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 0f8h, 0ffh, 076h ; 0x1570
        DB 0f6h, 00eh, 0e8h, 0d2h, 0efh, 083h, 0c4h, 008h, 066h, 036h, 083h, 02eh, 010h, 000h, 002h, 0c7h ; 0x1580; e8 -> 0x0557 cross-cell
        DB 046h, 0e0h, 016h, 000h, 0ebh, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 089h, 056h, 0beh, 089h ; 0x1590
        DB 046h, 0bch, 0c4h, 05eh, 0bch, 066h, 08bh, 046h, 012h, 066h, 026h, 089h, 047h, 040h, 0e9h, 0a1h ; 0x15a0
        DB 000h, 0c4h, 05eh, 00eh, 066h, 026h, 08bh, 047h, 040h, 066h, 03bh, 046h, 012h, 07fh, 035h, 066h ; 0x15b0
        DB 08bh, 046h, 00eh, 066h, 089h, 046h, 0bch, 0c4h, 05eh, 00eh, 066h, 026h, 08bh, 047h, 008h, 066h ; 0x15c0
        DB 089h, 046h, 00eh, 066h, 083h, 07eh, 00eh, 000h, 075h, 00ch, 0c4h, 05eh, 0bch, 066h, 08bh, 046h ; 0x15d0
        DB 012h, 066h, 026h, 089h, 047h, 040h, 0c4h, 05eh, 0bch, 066h, 026h, 08bh, 047h, 040h, 066h, 029h ; 0x15e0
        DB 046h, 012h, 0ebh, 066h, 06ah, 059h          ; 0x15f0
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x15f6 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h                ; 0x15fb
        DB 0f4h, 089h, 046h, 0f2h, 00bh, 0c2h, 074h, 026h, 0c7h, 046h, 0e0h, 02eh, 000h, 0ffh, 076h, 010h ; 0x1600
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 00eh, 0e8h, 03ah, 0efh, 083h, 0c4h, 008h ; 0x1610; e8 -> 0x0557 cross-cell
        DB 066h, 036h, 083h, 02eh, 010h, 000h, 002h, 0c7h, 046h, 0e0h, 026h, 000h, 0ebh, 000h, 08bh, 056h ; 0x1620
        DB 0f4h, 08bh, 046h, 0f2h, 089h, 056h, 0beh, 089h, 046h, 0bch, 0c4h, 05eh, 0bch, 066h, 08bh, 046h ; 0x1630
        DB 012h, 066h, 026h, 089h, 047h, 040h, 0c4h, 05eh, 00eh, 066h, 08bh, 046h, 012h, 066h, 026h, 029h ; 0x1640
        DB 047h, 040h, 066h, 0c7h, 046h, 012h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 0bch, 066h, 08bh, 046h ; 0x1650
        DB 0d0h, 066h, 026h, 089h, 047h, 012h, 0c4h, 05eh, 0bch, 066h, 08bh, 046h, 0cch, 066h, 026h, 089h ; 0x1660
        DB 047h, 016h, 066h, 083h, 07eh, 0cch, 000h, 075h, 026h, 066h, 083h, 07eh, 0c0h, 000h, 074h, 00bh ; 0x1670
        DB 0c4h, 05eh, 0c0h, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 014h, 066h, 08bh, 046h, 0bch, 066h ; 0x1680
        DB 089h, 046h, 0b4h, 0c4h, 05eh, 0d0h, 066h, 08bh, 046h, 0b4h, 066h, 026h, 089h, 047h, 02dh, 0c4h ; 0x1690
        DB 05eh, 0bch, 066h, 026h, 08bh, 047h, 040h, 066h, 001h, 046h, 0cch, 0ebh, 034h, 0c4h, 05eh, 0d0h ; 0x16a0
        DB 066h, 026h, 08bh, 047h, 01dh, 066h, 029h, 046h, 0cch, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h ; 0x16b0
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x16bf 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0d2h, 089h, 046h, 0d0h, 066h, 08bh, 046h ; 0x16c4
        DB 0bch, 066h, 089h, 046h, 0b0h, 0c4h, 05eh, 0d0h, 066h, 08bh, 046h, 0b0h, 066h, 026h, 089h, 047h ; 0x16d0
        DB 02dh, 066h, 083h, 07eh, 0d0h, 000h, 074h, 00eh, 0c4h, 05eh, 0d0h, 066h, 026h, 08bh, 047h, 01dh ; 0x16e0
        DB 066h, 03bh, 046h, 0cch, 07ch, 0b7h, 0c4h, 05eh, 0bch, 066h, 08bh, 046h, 0c4h, 066h, 026h, 089h ; 0x16f0
        DB 047h, 008h, 0c4h, 05eh, 0bch, 066h, 08bh, 046h, 0c0h, 066h, 026h, 089h, 047h, 00ch, 066h, 083h ; 0x1700
        DB 07eh, 0c0h, 000h, 074h, 00ch, 0c4h, 05eh, 0c0h, 066h, 08bh, 046h, 0bch, 066h, 026h, 089h, 047h ; 0x1710
        DB 008h, 066h, 08bh, 046h, 0bch, 066h, 089h, 046h, 0c0h, 066h, 083h, 07eh, 0c4h, 000h, 074h, 00ch ; 0x1720
        DB 0c4h, 05eh, 0c4h, 066h, 08bh, 046h, 0bch, 066h, 026h, 089h, 047h, 00ch, 066h, 083h, 07eh, 012h ; 0x1730
        DB 000h, 00fh, 08fh, 00ch, 0feh, 066h, 083h, 07eh, 0c4h, 000h, 00fh, 084h, 0b4h, 000h, 0c4h, 05eh ; 0x1740
        DB 0d0h, 066h, 026h, 08bh, 047h, 01dh, 066h, 03bh, 046h, 0cch, 075h, 032h, 0ffh, 076h, 0d2h, 0ffh ; 0x1750
        DB 076h, 0d0h                                  ; 0x1760
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x1762 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0aah, 089h, 046h, 0a8h ; 0x1767
        DB 00bh, 0c2h, 074h, 01ah, 0c4h, 05eh, 0c4h, 066h, 08bh, 046h, 0a8h, 066h, 026h, 089h, 047h, 012h ; 0x1770
        DB 0c4h, 05eh, 0c4h, 066h, 026h, 0c7h, 047h, 016h, 000h, 000h, 000h, 000h, 0ebh, 018h, 0c4h, 05eh ; 0x1780
        DB 0c4h, 066h, 08bh, 046h, 0d0h, 066h, 026h, 089h, 047h, 012h, 0c4h, 05eh, 0c4h, 066h, 08bh, 046h ; 0x1790
        DB 0cch, 066h, 026h, 089h, 047h, 016h, 066h, 083h, 07eh, 0cch, 000h, 07eh, 014h, 0ffh, 076h, 0d2h ; 0x17a0
        DB 0ffh, 076h, 0d0h                            ; 0x17b0
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x17b3 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0d2h, 089h, 046h ; 0x17b8
        DB 0d0h, 0ebh, 028h, 066h, 08bh, 046h, 0c4h, 066h, 089h, 046h, 0a4h, 0c4h, 05eh, 0d0h, 066h, 08bh ; 0x17c0
        DB 046h, 0a4h, 066h, 026h, 089h, 047h, 02dh, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h ; 0x17d0
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x17dd 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0d2h, 089h, 046h, 0d0h, 066h, 083h, 07eh, 0d0h, 000h ; 0x17e2
        DB 074h, 00eh, 0c4h, 05eh, 0d0h, 066h, 026h, 08bh, 047h, 02dh, 066h, 03bh, 046h, 006h, 074h, 0c3h ; 0x17f0
        DB 0ebh, 05ah, 066h, 083h, 07eh, 0cch, 000h, 07eh, 014h, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h ; 0x1800
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x180f 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0d2h, 089h, 046h, 0d0h, 0ebh, 028h, 066h ; 0x1814
        DB 08bh, 046h, 0bch, 066h, 089h, 046h, 0ach, 0c4h, 05eh, 0d0h, 066h, 08bh, 046h, 0ach, 066h, 026h ; 0x1820
        DB 089h, 047h, 02dh, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h ; 0x1830
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x1839 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h                                  ; 0x183e
        DB 004h, 089h, 056h, 0d2h, 089h, 046h, 0d0h, 066h, 083h, 07eh, 0d0h, 000h, 074h, 00eh, 0c4h, 05eh ; 0x1840
        DB 0d0h, 066h, 026h, 08bh, 047h, 02dh, 066h, 03bh, 046h, 006h, 074h, 0c3h, 066h, 083h, 07eh, 00eh ; 0x1850
        DB 000h, 074h, 00ch, 0c4h, 05eh, 00eh, 066h, 026h, 0c7h, 047h, 00ch, 000h, 000h, 000h, 000h, 0ebh ; 0x1860
        DB 029h, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h, 00eh, 0e8h, 0c3h, 0f6h, 083h, 0c4h, 004h, 00ah, 0c0h ; 0x1870; e8 -> 0x0f3e cross-cell
        DB 075h, 018h, 0c4h, 05eh, 0c8h, 066h, 026h, 08bh, 047h, 040h, 066h, 029h, 046h, 0b8h, 0c4h, 05eh ; 0x1880
        DB 0c8h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0c8h, 066h, 083h, 07eh, 0c8h, 000h, 074h ; 0x1890
        DB 00eh, 0c4h, 05eh, 0c8h, 066h, 026h, 08bh, 047h, 040h, 066h, 03bh, 046h, 0b8h, 07ch, 0c2h, 08bh ; 0x18a0
        DB 056h, 010h, 08bh, 046h, 00eh, 08bh, 05eh, 0d4h, 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh ; 0x18b0
        DB 01fh, 05dh, 04dh, 0cbh ; 0x18c0
@Op7_18c4$qnv LABEL BYTE                        ; = 0x18c4 (XL0715 mint)
        DD      FAR PTR @Op7_1f64$qnv                  ; 0x18c4 +st3 -> (7,0x1f64) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h ; 0x18c8
        DB 000h, 000h ; 0x18d0
@Op7_18d2$qnv LABEL BYTE                        ; = 0x18d2 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x18d2
        DB 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x18e0; st5@0x18e6 (7,0x18c4) RAW/DEBT
; EXTRN demanded: @Op14_0bf7$qnv, @Op1_415e$qnv, @Op1_41cb$qnv, @Op40_0000$qnv
; DEBT rows:
;   0x138b st2 -> (7,0x0000)
;   0x138e st5 -> (7,0x1342)
;   0x18c4 st3 -> (7,0x1f64)
;   0x18e6 st5 -> (7,0x18c4)

SEG07C  ENDS
        END
