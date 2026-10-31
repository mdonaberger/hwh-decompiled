; UED21378.ASM - UNLOCK.EXE ord-7 cell [0x0ed2,0x1378) (1190 B of 8219; seg 7 gid 0x1030, scene/scene_manager.cpp band).
; TRUE TWIN (measured this session): HH16 ord-7 == UNLOCK ord-7, md5 de90fd56d00cf839acac9c3d4dfa3c65, data AND all 130 fixups byte-identical - ONE authoring pass serves both EXEs (16,438 B per pass).
; Segment census: 26 fns (1E-class) 6,975 B + 10 runs 1,244 B = 8,219 checksum-true; 130 fixups by-tgt 1:46 14:19 15:4 40:10 7:51(self); by-stype st3 98 / st2 14 / st5 18; 79 far-call sites.
; zone md5 49418d888b3736113a9ab23d8a80b251 fixups 19 span 1190 B
; DEBT CLASSES: st3 -> (1,*) CRT (@Op1_41cb/415e/40be + @Op1_480f NEW scaffold name); (14*)(15*)(40*) neighbor providers; (7,*) SELF = PUBLIC @Op7_<off>$qnv at wiring; st2 armed heads + self base slots -> DGROUP EH rebind; st5 imm-lits vtable/self slots (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG07C group in both EXE RSPs in target-offset order (retires the SEG07C cushion row); WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op14_0bf7$qnv:FAR
        EXTRN   @Op14_138a$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op40_030b$qnv:FAR
        EXTRN   @Op7_0000$qnv:FAR
        EXTRN   @Op7_1f64$qnv:FAR
        PUBLIC  @Op7_0ed2$qnv
        PUBLIC  @Op7_0f3e$qnv
        PUBLIC  @Op7_0f1a$qnv
        PUBLIC  @Op7_0f28$qnv
        PUBLIC  @Op7_1318$qnv
        PUBLIC  @Op7_1326$qnv
        PUBLIC  @Op7_1334$qnv
        PUBLIC  @Op7_1342$qnv

SEG07C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG07C

FN0ed2:
@Op7_0ed2$qnv:                          ; = FN0ed2 (the SEG07C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0ed2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ede 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 012h, 000h, 075h, 00ah, 033h, 0d2h ; 0x0ee3
        DB 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh, 0ebh, 01eh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h ; 0x0ef0
        DB 0ffh, 077h, 012h                            ; 0x0f00
        CALL    FAR PTR @Op14_138a$qnv                 ; 0x0f03 9a +st3 -> (14,0x138a) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 003h ; 0x0f08
        DB 047h, 016h, 026h, 013h, 057h, 018h, 01fh, 05dh, 04dh, 0cbh ; 0x0f10
@Op7_0f1a$qnv LABEL BYTE                        ; = 0x0f1a (XL0715 mint)
        DD      FAR PTR @Op7_1f64$qnv                  ; 0x0f1a +st3 -> (7,0x1f64) EMITTED
        DB 08fh, 040h ; 0x0f1e
        DB 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0f20
@Op7_0f28$qnv LABEL BYTE                        ; = 0x0f28 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h ; 0x0f28
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0f30; st5@0x0f3c (7,0x0f1a) RAW/DEBT
FN0f3e:
@Op7_0f3e$qnv:                          ; = FN0f3e (the SEG07C wiring public)
        DB 08ch, 0d0h                                  ; 0x0f3e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 036h, 000h ; 0x0f40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f4b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h ; 0x0f50
        DB      0ffh, 0ffh              ; 0x0f51 +st2 -> (7,0x0000) EMITTED (BandDrift43-117: was DW OFFSET @Op7_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh, 0ffh, 0ffh ; 0x0f53
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x0f56 9a +st3 -> (40,0x0000) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h                ; 0x0f5b
        DB 083h, 07fh, 008h, 000h, 075h, 003h, 0e9h, 09eh, 003h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh ; 0x0f60
        DB 040h, 000h, 075h, 01bh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 010h, 0c4h ; 0x0f70
        DB 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 083h, 07fh, 010h, 001h, 00fh, 085h, 092h, 001h, 0c4h ; 0x0f80
        DB 05eh, 006h, 026h, 083h, 07fh, 010h, 001h, 00fh, 084h, 06ch, 003h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x0f90
        DB 05fh, 008h, 026h, 083h, 07fh, 010h, 001h, 00fh, 084h, 05ch, 003h, 0c4h, 05eh, 006h, 026h, 08bh ; 0x0fa0
        DB 047h, 01ah, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 03bh, 047h, 01ah, 00fh, 085h, 046h ; 0x0fb0
        DB 003h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 01ch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h ; 0x0fc0
        DB 03bh, 047h, 01ch, 00fh, 085h, 030h, 003h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 01eh, 0c4h, 05eh ; 0x0fd0
        DB 006h, 026h, 0c4h, 05fh, 008h, 026h, 03bh, 047h, 01eh, 00fh, 085h, 01ah, 003h, 0c4h, 05eh, 006h ; 0x0fe0
        DB 026h, 08bh, 047h, 020h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 03bh, 047h, 020h, 00fh ; 0x0ff0
        DB 085h, 004h, 003h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 022h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x1000
        DB 008h, 026h, 03bh, 047h, 022h, 00fh, 085h, 0eeh, 002h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 024h ; 0x1010
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 03bh, 047h, 024h, 00fh, 085h, 0d8h, 002h, 0c4h ; 0x1020
        DB 05eh, 006h, 026h, 08bh, 047h, 026h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 03bh, 047h ; 0x1030
        DB 026h, 00fh, 085h, 0c2h, 002h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 028h, 0c4h, 05eh, 006h, 026h ; 0x1040
        DB 0c4h, 05fh, 008h, 026h, 03bh, 047h, 028h, 00fh, 085h, 0ach, 002h, 0c4h, 05eh, 006h, 026h, 08bh ; 0x1050
        DB 047h, 02ah, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 03bh, 047h, 02ah, 00fh, 085h, 096h ; 0x1060
        DB 002h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 02ch, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h ; 0x1070
        DB 03bh, 047h, 02ch, 00fh, 085h, 080h, 002h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 02eh, 0c4h, 05eh ; 0x1080
        DB 006h, 026h, 0c4h, 05fh, 008h, 026h, 03bh, 047h, 02eh, 00fh, 085h, 06ah, 002h, 0c4h, 05eh, 006h ; 0x1090
        DB 026h, 08bh, 047h, 030h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 03bh, 047h, 030h, 00fh ; 0x10a0
        DB 085h, 054h, 002h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 036h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x10b0
        DB 008h, 026h, 03bh, 047h, 036h, 00fh, 085h, 03eh, 002h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 03ah ; 0x10c0
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 03bh, 047h, 03ah, 00fh, 085h, 028h, 002h, 0c4h ; 0x10d0
        DB 05eh, 006h, 026h, 08bh, 047h, 034h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 03bh, 047h ; 0x10e0
        DB 034h, 00fh, 085h, 012h, 002h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 038h, 0c4h, 05eh, 006h, 026h ; 0x10f0
        DB 0c4h, 05fh, 008h, 026h, 03bh, 047h, 038h, 00fh, 085h, 0fch, 001h, 0c4h, 05eh, 006h, 026h, 08bh ; 0x1100
        DB 047h, 032h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 03bh, 047h, 032h, 00fh, 085h, 0e6h ; 0x1110
        DB 001h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 08bh, 047h, 014h, 026h, 08bh, 057h, 012h ; 0x1120
        DB 089h, 046h, 0dah, 089h, 056h, 0d8h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 066h, 026h, 08bh ; 0x1130
        DB 047h, 040h, 066h, 089h, 046h, 0d4h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 012h, 066h, 03bh ; 0x1140
        DB 046h, 0d8h, 075h, 008h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 058h, 000h, 0c4h, 05eh, 006h, 066h ; 0x1150
        DB 026h, 08bh, 047h, 012h, 066h, 03bh, 046h, 0d8h, 075h, 019h, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x1160
        DB 047h, 012h, 066h, 03bh, 046h, 0d8h, 075h, 013h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 016h ; 0x1170
        DB 000h, 075h, 008h, 0c4h, 05eh, 0d8h, 026h, 0c6h, 047h, 03dh, 000h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x1180
        DB 05fh, 008h, 066h, 026h, 083h, 07fh, 016h, 000h, 074h, 02ch, 0c4h, 05eh, 0d8h, 066h, 026h, 08bh ; 0x1190
        DB 047h, 01dh, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 066h, 026h, 02bh, 047h, 016h, 066h, 029h ; 0x11a0
        DB 046h, 0d4h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h ; 0x11b0
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x11b8 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x11bd
        DB 089h, 056h, 0dah, 089h, 046h, 0d8h, 0ebh, 034h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0d0h ; 0x11c0
        DB 0c4h, 05eh, 0d8h, 066h, 08bh, 046h, 0d0h, 066h, 026h, 089h, 047h, 02dh, 0c4h, 05eh, 0d8h, 066h ; 0x11d0
        DB 026h, 08bh, 047h, 01dh, 066h, 029h, 046h, 0d4h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h ; 0x11e0
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x11ee 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0dah, 089h, 046h, 0d8h, 066h, 083h, 07eh, 0d4h ; 0x11f3
        DB 000h, 07fh, 0c5h, 0ebh, 028h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0cch, 0c4h, 05eh, 0d8h ; 0x1200
        DB 066h, 08bh, 046h, 0cch, 066h, 026h, 089h, 047h, 02dh, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h ; 0x1210
        CALL    FAR PTR @Op14_0bf7$qnv                 ; 0x121f 9a +st3 -> (14,0x0bf7) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0dah, 089h, 046h, 0d8h, 066h, 083h, 07eh ; 0x1224
        DB 0d4h, 000h, 075h, 012h, 066h, 083h, 07eh, 0d8h, 000h, 074h, 00bh, 0c4h, 05eh, 0d8h, 066h, 026h ; 0x1230
        DB 083h, 07fh, 01dh, 000h, 074h, 0bfh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 008h, 066h, 089h ; 0x1240
        DB 046h, 0c8h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 040h, 000h, 075h, 021h, 08bh, 046h, 006h ; 0x1250
        DB 005h, 01ah, 000h, 0ffh, 076h, 008h, 050h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 008h, 005h, 01ah ; 0x1260
        DB 000h, 026h, 0ffh, 077h, 00ah, 050h, 0b9h, 022h, 000h ; 0x1270
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x1279 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh                                  ; 0x127e
        DB 006h, 026h, 0c4h, 05fh, 008h, 066h, 026h, 08bh, 047h, 040h, 0c4h, 05eh, 006h, 066h, 026h, 001h ; 0x1280
        DB 047h, 040h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 00eh, 0e8h, 006h ; 0x1290; e8 -> 0x08a7 cross-cell
        DB 0f6h, 083h, 0c4h, 004h, 066h, 08bh, 046h, 0c8h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah ; 0x12a0
        DB 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x12b0
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x12bb 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e8h ; 0x12c0; e8 -> 0x12e0 intra-cell
        DB 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh ; 0x12d0
        DB 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 066h, 083h, 07eh ; 0x12e0; e8 -> 0x12f1 intra-cell
        DB 0d8h, 000h, 074h, 000h, 0b0h, 001h, 08bh, 056h, 0dch, 036h, 089h, 016h, 014h, 000h, 08dh, 066h ; 0x12f0
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0ebh, 00ah, 0b0h, 000h, 08bh, 056h, 0dch, 036h, 089h, 016h, 014h ; 0x1300
        DB 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1310
@Op7_1318$qnv LABEL BYTE                        ; = 0x1318 (XL0715 mint)
        DD      FAR PTR @Op7_1f64$qnv                  ; 0x1318 +st3 -> (7,0x1f64) EMITTED
        DB 087h, 020h, 0fah, 0ffh ; 0x131c
        DB 000h, 000h, 000h, 000h, 000h, 000h ; 0x1320
@Op7_1326$qnv LABEL BYTE                        ; = 0x1326 (XL0715 mint)
        DD      FAR PTR @Op7_1f64$qnv                  ; 0x1326 +st3 -> (7,0x1f64) EMITTED
        DB 087h, 020h, 0f6h, 0ffh, 000h, 000h ; 0x132a
        DB 000h, 000h, 000h, 000h ; 0x1330
@Op7_1334$qnv LABEL BYTE                        ; = 0x1334 (XL0715 mint)
        DD      FAR PTR @Op7_1f64$qnv                  ; 0x1334 +st3 -> (7,0x1f64) EMITTED
        DB 087h, 020h, 0f2h, 0ffh, 000h, 000h, 000h, 000h ; 0x1338
        DB 000h, 000h ; 0x1340
@Op7_1342$qnv LABEL BYTE                        ; = 0x1342 (XL0715 mint)
        DB 000h, 000h, 000h, 000h, 0d4h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x1342
        DB 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x1350; st5@0x1356 (7,0x1318) RAW/DEBT
        DB 016h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x1360; st5@0x1366 (7,0x1326) RAW/DEBT
        DB 026h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x1370; st5@0x1376 (7,0x1334) RAW/DEBT
; EXTRN demanded: @Op14_0bf7$qnv, @Op14_138a$qnv, @Op1_41cb$qnv, @Op1_480f$qnv, @Op40_0000$qnv, @Op40_030b$qnv
; DEBT rows:
;   0x0f1a st3 -> (7,0x1f64)
;   0x0f3c st5 -> (7,0x0f1a)
;   0x0f51 st2 -> (7,0x0000)
;   0x0f54 st5 -> (7,0x0f28)
;   0x1318 st3 -> (7,0x1f64)
;   0x1326 st3 -> (7,0x1f64)
;   0x1334 st3 -> (7,0x1f64)
;   0x1356 st5 -> (7,0x1318)
;   0x1366 st5 -> (7,0x1326)
;   0x1376 st5 -> (7,0x1334)

SEG07C  ENDS
        END
