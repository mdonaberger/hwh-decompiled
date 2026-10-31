; O23_129C.ASM - MAIN16.DLL ord-23 cell [0x129c,0x15e7) (843 B of 6552; seg 23 gid 0x10b0, fns [0x129c,0x15e7)).
; Segment md5 d7e65a301d5ccd202b8fe651ca18ad00. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 33: st2 x2, st3 x30, st5 x1.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds).
; The segment carries ZERO alg3 WIN87EM sites (manifest census 0) and 4
; import record(s), ALL PARKED (USER names resolved from IMPORT.LIB IMPDEF):
;   0x03a9 USER.160 (mr2) park
;   0x039e USER.60 (mr2) park
;   0x14fa USER.171 (mr2) park
;   0x14eb USER.60 (mr2) park
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG23C block in
; S27CUT-A.RSP directly after the wave-W2A block (after O41_140F.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG23C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x129c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2b, org run 20261023-2328, lane WaveW2b.
; MINTS 004-st3-mint (fn=0, data=7, record-demand asserted):
;   @Op23_155b$qnv@0x155b, @Op23_156a$qnv@0x156a, @Op23_1579$qnv@0x1579
;   @Op23_1588$qnv@0x1588, @Op23_1597$qnv@0x1597, @Op23_15b2$qnv@0x15b2
;   @Op23_15c1$qnv@0x15c1


        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op29_1a6d$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op5_025c$qnv:FAR
        EXTRN   GETACTIVEWINDOW:FAR
        EXTRN   WINHELP:FAR
        EXTRN   @Op45_0d24$qnv:FAR
        EXTRN   @Op45_133d$qnv:FAR
        EXTRN   @Op45_1927$qnv:FAR
        EXTRN   @Op45_19de$qnv:FAR
        EXTRN   @Op55_20b2$qnv:FAR
        EXTRN   @Op7_035c$qnv:FAR

SEG23C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG23C

        PUBLIC  @Op23_155b$qnv, @Op23_156a$qnv, @Op23_1579$qnv, @Op23_1588$qnv
        PUBLIC  @Op23_1597$qnv, @Op23_15b2$qnv, @Op23_15c1$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 03eh, 000h      ; 0x129c | st2@ (57,0x1bae) park @0x129d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x12a9 st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                    ; 0x12ae | st5@ (23,0x1262) park @0x12b4; st2@ (23,0x0000) park @0x12b1
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x12b6 st3@ (55,0x0) EMITTED
        DB 066h, 083h, 03eh, 050h, 04fh, 000h, 00fh, 084h, 012h, 003h, 0ffh, 036h, 052h, 04fh; 0x12bb
        DB 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h; 0x12c9 | st3@ (44,0x2a1c) park @0x12ce
        DB 00fh, 085h, 0fch, 002h, 0c7h, 046h, 0d0h, 006h, 000h, 066h, 08bh, 046h, 006h, 066h; 0x12d7
        DB 089h, 046h, 0c0h, 0b9h, 00eh, 000h, 0bbh, 0e7h, 015h, 066h, 02eh, 08bh, 007h, 066h; 0x12e5
        DB 03bh, 046h, 0c0h, 074h, 008h, 083h, 0c3h, 004h, 0e2h, 0f1h, 0e9h, 0d7h, 001h, 003h; 0x12f3
        DB 0c9h, 003h, 0d9h, 02eh, 0ffh, 067h, 01ch, 080h, 03eh, 05ch, 04fh, 000h, 074h, 026h; 0x1301
        DB 0c4h, 01eh, 04ch, 04fh, 026h, 083h, 07fh, 014h, 002h, 074h, 00bh, 0c4h, 01eh, 04ch; 0x130f
        DB 04fh, 026h, 083h, 07fh, 014h, 003h, 075h, 010h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h; 0x131d
        DB 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0e9h, 01ch, 002h, 06ah; 0x132b | st3@ (44,0x0d01) park @0x132e
        DB 01eh                                                                              ; 0x1339
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x133a st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h, 074h, 024h, 0c7h; 0x133f
        DB 046h, 0d0h, 01ah, 000h, 068h, 0c8h, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h      ; 0x134d
        CALL   FAR PTR @Op5_025c$qnv                                                         ; 0x135a st3@ (5,0x25c) EMITTED
        DB 083h, 0c4h, 006h, 066h, 036h, 083h, 02eh, 010h, 000h, 003h, 0c7h, 046h, 0d0h, 012h; 0x135f
        DB 000h, 0ebh, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 089h, 016h, 05ah, 04fh, 0a3h; 0x136d
        DB 058h, 04fh, 0ffh, 036h, 05ah, 04fh, 0ffh, 036h, 058h, 04fh                       ; 0x137b
        CALL   FAR PTR @Op7_035c$qnv                                                        ; 0x1385 st3@ (7,0x35c) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0a1h, 058h, 04fh, 066h, 089h, 046h, 0f2h, 066h, 083h, 07eh; 0x138a
        DB 0f2h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h           ; 0x1398
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x13a4 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x13a9
        DB 046h, 0d0h, 02ah, 000h, 06ah, 003h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0c4h, 05eh; 0x13b7
        DB 0f2h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d0h, 022h; 0x13c5
        DB 000h, 0ebh, 000h, 066h, 0c7h, 006h, 058h, 04fh, 000h, 000h, 000h, 000h, 0e9h, 072h; 0x13d3
        DB 001h, 09ah, 0ffh, 0ffh, 000h, 000h, 0e9h, 06ah, 001h, 09ah, 0ffh, 0ffh, 000h, 000h; 0x13e1 | st3@ (20,0x0a2b) park @0x13eb; st3@ (20,0x0830) park @0x13e3
        DB 0e9h, 062h, 001h, 09ah, 0ffh, 0ffh, 000h, 000h, 0e9h, 05ah, 001h, 09ah, 0ffh, 0ffh; 0x13ef | st3@ (20,0x0830) park @0x13f3; st3@ (20,0x10ad) park @0x13fb
        DB 000h, 000h, 0e9h, 052h, 001h, 09ah, 0ffh, 0ffh, 000h, 000h, 0e9h, 04ah, 001h, 0ffh; 0x13fd | st3@ (20,0x1170) park @0x1403
        DB 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x140b | st3@ (40,0x2200) park @0x1413
        DB 004h, 0e9h, 037h, 001h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh           ; 0x1419
        CALL   FAR PTR @Op45_19de$qnv                                                       ; 0x1425 st3@ (45,0x19de) EMITTED
        DB 083h, 0c4h, 004h, 0e9h, 024h, 001h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 094h; 0x142a
        DB 002h, 06ah, 001h, 0ebh, 00bh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 094h, 002h; 0x1438
        DB 06ah, 000h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh                       ; 0x1446
        CALL   FAR PTR @Op45_0d24$qnv                                                       ; 0x1450 st3@ (45,0xd24) EMITTED
        DB 083h, 0c4h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 090h, 002h, 0e9h, 0f0h; 0x1455
        DB 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 094h, 002h, 0ffh, 036h, 052h, 04fh; 0x1463
        DB 0ffh, 036h, 050h, 04fh                                                           ; 0x1471
        CALL   FAR PTR @Op45_133d$qnv                                                       ; 0x1475 st3@ (45,0x133d) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 0d9h, 06ah, 000h, 06ah, 000h, 0c7h, 046h, 0d0h, 032h, 000h; 0x147a
        DB 066h, 06ah, 000h, 016h, 08dh, 046h, 0e2h, 050h                                   ; 0x1488
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x1490 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah; 0x1495
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 06ah, 002h, 016h, 08dh, 046h, 0e2h, 050h; 0x14a3 | st3@ (42,0x169b) park @0x14a3
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x14b1 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0e9h, 098h, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 094h; 0x14b6
        DB 002h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh                             ; 0x14c4
        CALL   FAR PTR @Op45_1927$qnv                                                       ; 0x14cd st3@ (45,0x1927) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 081h, 066h, 083h, 03eh, 0bch, 01bh, 000h, 074h, 021h, 066h; 0x14d2
        DB 08bh, 046h, 006h, 066h, 03bh, 006h, 0bch, 01bh, 075h, 016h                       ; 0x14e0
        CALL   FAR PTR GETACTIVEWINDOW                                                       ; 0x14ea st3@ import mr2 ord60 EMITTED (USER!60=GETACTIVEWINDOW via IMPORT.LIB)
        DB 050h, 01eh, 068h, 045h, 01ch, 06ah, 003h, 066h, 06ah, 000h                        ; 0x14ef
        CALL   FAR PTR WINHELP                                                               ; 0x14f9 st3@ import mr2 ord171 EMITTED (USER!171=WINHELP via IMPORT.LIB)
        DB 0ebh, 052h, 066h, 083h, 03eh, 0aeh, 01bh, 000h, 074h, 01ch, 066h, 08bh, 046h, 006h; 0x14fe
        DB 066h, 03bh, 006h, 0aeh, 01bh, 075h, 011h, 068h, 080h, 000h, 0c4h, 01eh, 00ch, 04fh; 0x150c
        DB 026h, 0ffh, 09fh, 03ch, 003h, 083h, 0c4h, 002h, 0ebh, 02eh, 066h, 083h, 03eh, 0b2h; 0x151a
        DB 01bh, 000h, 074h, 016h, 066h, 08bh, 046h, 006h, 066h, 03bh, 006h, 0b2h, 01bh, 075h; 0x1528
        DB 00bh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 044h, 003h, 0ebh, 010h, 066h, 0ffh; 0x1536
        DB 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 064h, 002h, 083h, 0c4h, 004h; 0x1544
        DB 0ebh, 000h, 0c7h, 046h, 0d0h, 000h, 000h, 0ebh, 07ch                             ; 0x1552
@Op23_155b$qnv:
        DB 0ffh, 076h, 0fch, 0ffh, 076h                                                     ; 0x155b
        DB 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 0ebh, 062h, 0ebh, 063h                       ; 0x1560 | st3@ (20,0x1445) park @0x1562
@Op23_156a$qnv:
        DB 0ffh, 076h, 0fch, 0ffh                                                           ; 0x156a
        DB 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 0ebh, 053h, 0ebh, 054h                 ; 0x156e | st3@ (20,0x158f) park @0x1571
@Op23_1579$qnv:
        DB 0ffh, 076h, 0fch                                                                 ; 0x1579
        DB 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 0ebh, 044h, 0ebh, 045h           ; 0x157c | st3@ (20,0x166c) park @0x1580
@Op23_1588$qnv:
        DB 0ffh, 076h                                                                       ; 0x1588
        DB 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 0ebh, 035h, 0ebh, 036h     ; 0x158a | st3@ (20,0x1804) park @0x158f
@Op23_1597$qnv:
        DB 0c4h                                                                             ; 0x1597
        DB 05eh, 0fah, 026h, 0ffh, 077h, 001h, 01eh, 068h, 051h, 01ch, 0c4h, 01eh, 00ch, 04fh; 0x1598
        DB 026h, 0ffh, 09fh, 04ch, 005h, 083h, 0c4h, 006h, 0ebh, 01dh, 0ebh, 01bh           ; 0x15a6
@Op23_15b2$qnv:
        DB 0ffh, 076h                                                                       ; 0x15b2
        DB 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 0ebh, 00bh, 0ebh, 00ch     ; 0x15b4 | st3@ (20,0x1b12) park @0x15b9
@Op23_15c1$qnv:
        DB 01eh                                                                             ; 0x15c1
        DB 068h, 083h, 01ch                                                                  ; 0x15c2
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x15c5 st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 0c7h, 046h, 0d0h, 00eh, 000h                                   ; 0x15ca
        CALL   FAR PTR @Op55_20b2$qnv                                                       ; 0x15d2 st3@ (55,0x20b2) EMITTED
        DB 08bh, 046h, 0c4h, 036h, 0a3h, 014h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh; 0x15d7
        DB 04dh, 0cbh                                                                       ; 0x15e5

SEG23C  ENDS
        END
