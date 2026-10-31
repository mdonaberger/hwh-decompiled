; O9_1218.ASM - MAIN16.DLL ord-9 cell [0x1218,0x160b) (1011 B of 6003; seg 9 gid 0x1040, the 897-B fn [0x1218,0x1599) + run [0x1599,0x15b5) + fn [0x15b5,0x160b)).
; Segment md5 87a46704aaf2d4d7178cd59102bf533e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 45: st2 x4, st3 x38, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG09C block in
; S27CUT-A.RSP as the wave-W2C group AFTER the W2A/W2B groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG09C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1218 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2c, org run 20261023-2328, lane WaveW2c.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op9_1218$qnv@0x1218, @Op9_15b5$qnv@0x15b5


        .286

        EXTRN   @Op1_0f52$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op34_10a6$qnv:FAR
        EXTRN   @Op7_04db$qnv:FAR
        EXTRN   @Op7_0520$qnv:FAR
        EXTRN   @Op7_0635$qnv:FAR
        EXTRN   @Op7_06ab$qnv:FAR

SEG09C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG09C

        PUBLIC  @Op9_1218$qnv, @Op9_15b5$qnv

@Op9_1218$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 04ah, 002h     ; 0x1218 | st2@ (57,0x054c) park @0x1219
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1225 st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 08bh, 076h, 00eh, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                  ; 0x122a | st5@ (9,0x11fa) park @0x1233; st2@ (9,0x0c3e) park @0x1230
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1235 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0bch, 006h, 000h, 066h, 06ah, 000h, 016h, 08dh, 046h, 0eeh, 050h      ; 0x123a
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x1247 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 083h, 0feh, 063h, 00fh, 084h, 024h, 003h, 0ffh, 036h, 052h, 04fh; 0x124c
        DB 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ffh, 036h; 0x125a | st3@ (40,0x2111) park @0x125f
        DB 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h; 0x1268 | st3@ (40,0x0cad) park @0x126f
        DB 089h, 056h, 0aeh, 089h, 046h, 0ach, 083h, 0feh, 006h, 00fh, 085h, 08bh, 000h, 06ah; 0x1276
        DB 001h, 06ah, 006h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                             ; 0x1284
        CALL   FAR PTR @Op7_06ab$qnv                                                        ; 0x128d st3@ (7,0x6ab) EMITTED
        DB 083h, 0c4h, 008h, 048h, 08bh, 0f8h, 00bh, 0ffh, 07ch, 06fh, 057h, 0ffh, 076h, 0aeh; 0x1292
        DB 0ffh, 076h, 0ach, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h; 0x12a0 | st3@ (12,0x08e6) park @0x12a4
        DB 026h, 083h, 07fh, 01ah, 000h, 075h, 006h, 01eh, 068h, 050h, 005h, 0ebh, 014h, 0c4h; 0x12ae
        DB 05eh, 006h, 026h, 083h, 07fh, 01ah, 001h, 075h, 006h, 01eh, 068h, 05bh, 005h, 0ebh; 0x12bc
        DB 004h, 01eh, 068h, 065h, 005h, 016h, 08dh, 046h, 0eeh, 050h                       ; 0x12ca
        CALL   FAR PTR @Op34_10a6$qnv                                                       ; 0x12d4 st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h; 0x12d9
        DB 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h; 0x12e7 | st3@ (40,0x204a) park @0x12ea
        DB 0ffh, 047h, 01ah, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 01ah, 003h, 07ch, 009h, 0c4h; 0x12f5
        DB 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 0e9h, 06ch, 002h, 083h, 0feh, 004h; 0x1303
        DB 075h, 003h, 0e9h, 064h, 002h, 083h, 0feh, 005h, 075h, 003h, 0e9h, 05ch, 002h, 083h; 0x1311
        DB 0feh, 008h, 00fh, 085h, 082h, 001h, 06ah, 001h, 06ah, 006h, 0ffh, 076h, 008h, 0ffh; 0x131f
        DB 076h, 006h                                                                       ; 0x132d
        CALL   FAR PTR @Op7_06ab$qnv                                                        ; 0x132f st3@ (7,0x6ab) EMITTED
        DB 083h, 0c4h, 008h, 048h, 050h, 0ffh, 076h, 0aeh, 0ffh, 076h, 0ach, 09ah, 0ffh, 0ffh; 0x1334 | st3@ (12,0x08e6) park @0x1340
        DB 000h, 000h, 083h, 0c4h, 006h, 06ah, 001h, 06ah, 004h, 0ffh, 076h, 008h, 0ffh, 076h; 0x1342
        DB 006h                                                                             ; 0x1350
        CALL   FAR PTR @Op7_06ab$qnv                                                        ; 0x1351 st3@ (7,0x6ab) EMITTED
        DB 083h, 0c4h, 008h, 050h, 0ffh, 076h, 0aeh, 0ffh, 076h, 0ach, 09ah, 0ffh, 0ffh, 000h; 0x1356 | st3@ (12,0x0874) park @0x1361
        DB 000h, 083h, 0c4h, 006h, 06ah, 001h, 06ah, 005h, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x1364
        CALL   FAR PTR @Op7_06ab$qnv                                                        ; 0x1372 st3@ (7,0x6ab) EMITTED
        DB 083h, 0c4h, 008h, 050h, 0ffh, 076h, 0aeh, 0ffh, 076h, 0ach, 09ah, 0ffh, 0ffh, 000h; 0x1377 | st3@ (12,0x08ad) park @0x1382
        DB 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0bch, 00eh, 000h, 06ah, 007h, 0ffh, 076h, 008h; 0x1385
        DB 0ffh, 076h, 006h, 016h, 08dh, 046h, 0deh, 050h                                   ; 0x1393
        CALL   FAR PTR @Op7_0635$qnv                                                        ; 0x139b st3@ (7,0x635) EMITTED
        DB 083h, 0c4h, 00ah, 08dh, 046h, 0deh, 08ch, 056h, 0aah, 089h, 046h, 0a8h, 0c4h, 05eh; 0x13a0
        DB 0a8h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 016h, 08dh, 046h, 0eeh, 050h; 0x13ae
        CALL   FAR PTR @Op34_10a6$qnv                                                       ; 0x13bc st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h, 0deh, 050h                       ; 0x13c1
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x13cb st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 068h, 0ffh, 000h, 016h, 08dh, 086h, 0b4h, 0fdh, 050h, 06ah, 007h; 0x13d0
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0f8h; 0x13de
        DB 003h, 083h, 0c4h, 00ch, 016h, 08dh, 086h, 0b4h, 0fdh, 050h                        ; 0x13ec
        CALL   FAR PTR @Op1_0f52$qnv                                                         ; 0x13f6 st3@ (1,0xf52) EMITTED
        DB 083h, 0c4h, 004h, 00bh, 0c0h, 075h, 038h, 08bh, 046h, 006h, 005h, 01ch, 000h, 0ffh; 0x13fb
        DB 076h, 008h, 050h, 06ah, 007h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                 ; 0x1409
        CALL   FAR PTR @Op7_04db$qnv                                                        ; 0x1414 st3@ (7,0x4db) EMITTED
        DB 083h, 0c4h, 00ah, 06ah, 0ffh, 06ah, 007h, 0ffh, 076h, 008h, 0ffh, 076h, 006h     ; 0x1419
        CALL   FAR PTR @Op7_0520$qnv                                                        ; 0x1426 st3@ (7,0x520) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 046h, 006h, 005h, 01ch, 000h, 0ffh, 076h, 008h, 050h, 0ebh; 0x142b
        DB 005h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 076h, 0aeh, 0ffh, 076h, 0ach, 09ah, 0ffh; 0x1439 | st3@ (12,0x07e7) park @0x1446
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01eh, 068h, 072h, 005h, 016h, 08dh, 086h, 0b4h; 0x1447
        DB 0fdh, 050h, 0c4h, 01eh, 04ch, 04fh, 026h, 0ffh, 077h, 026h, 026h, 0ffh, 077h, 024h; 0x1455
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 0c7h, 046h, 0bch, 016h, 000h, 016h; 0x1463 | st3@ (17,0x0c51) park @0x1464
        DB 08dh, 086h, 0b4h, 0fdh, 050h, 016h, 08dh, 046h, 0ceh, 050h                       ; 0x1471
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x147b st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah; 0x1480
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h, 0ceh, 050h; 0x148e | st3@ (40,0x204a) park @0x148e
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x149c st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0e9h, 0d3h, 000h, 083h, 0feh, 002h, 075h, 059h, 0c4h, 05eh, 006h; 0x14a1
        DB 026h, 0ffh, 077h, 030h, 0ffh, 076h, 0aeh, 0ffh, 076h, 0ach, 09ah, 0ffh, 0ffh, 000h; 0x14af | st3@ (12,0x08e6) park @0x14ba
        DB 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ch, 0ffh, 076h, 0aeh; 0x14bd
        DB 0ffh, 076h, 0ach, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h; 0x14cb | st3@ (12,0x0874) park @0x14cf
        DB 026h, 0ffh, 077h, 02eh, 0ffh, 076h, 0aeh, 0ffh, 076h, 0ach, 09ah, 0ffh, 0ffh, 000h; 0x14d9 | st3@ (12,0x08ad) park @0x14e4
        DB 000h, 083h, 0c4h, 006h, 08bh, 046h, 006h, 005h, 01ch, 000h, 0ffh, 076h, 008h, 050h; 0x14e7
        DB 0ffh, 076h, 0aeh, 0ffh, 076h, 0ach, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h; 0x14f5 | st3@ (12,0x07e7) park @0x14fc
        DB 0ebh, 075h, 083h, 0feh, 007h, 075h, 070h, 068h, 0ffh, 000h, 016h, 08dh, 086h, 0b4h; 0x1503
        DB 0fdh, 050h, 06ah, 007h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 01eh, 00ch, 04fh; 0x1511
        DB 026h, 0ffh, 09fh, 0f8h, 003h, 083h, 0c4h, 00ch, 016h, 08dh, 086h, 0b4h, 0fdh, 050h; 0x151f
        CALL   FAR PTR @Op1_0f52$qnv                                                         ; 0x152d st3@ (1,0xf52) EMITTED
        DB 083h, 0c4h, 004h, 03dh, 014h, 000h, 076h, 040h, 06ah, 002h, 0c4h, 01eh, 00ch, 04fh; 0x1532
        DB 026h, 0ffh, 09fh, 090h, 005h, 083h, 0c4h, 002h, 0c6h, 086h, 0c8h, 0fdh, 000h, 016h; 0x1540
        DB 08dh, 086h, 0b4h, 0fdh, 050h, 06ah, 007h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h; 0x154e
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 000h, 004h, 083h, 0c4h, 00ah, 068h, 000h, 07dh; 0x155c
        DB 06ah, 007h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                                   ; 0x156a
        CALL   FAR PTR @Op7_0520$qnv                                                        ; 0x1572 st3@ (7,0x520) EMITTED
        DB 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                       ; 0x1577
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1581 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 046h, 0b0h, 036h, 0a3h, 014h, 000h, 05fh, 05eh, 08dh, 066h; 0x1586
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h; 0x1594 | st3@ (4,0x2908) park @0x1599
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h; 0x15a2
        DB 000h, 000h, 000h, 0ffh, 0ffh                                                     ; 0x15b0 | st5@ (9,0x1599) park @0x15b3; st2@ (57,0x054c) park @0x15b6
@Op9_15b5$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh                             ; 0x15b5
        DB 0d8h, 0b8h, 03ah, 000h                                                            ; 0x15be | st2@ (9,0x0c3e) park @0x15c9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x15c2 st3@ (1,0x4106) EMITTED
        DB 056h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                          ; 0x15c7 | st5@ (9,0x15a7) park @0x15cc; st2@ (9,0x0c3e) park @0x15c9
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x15ce st3@ (55,0x0) EMITTED
        DB 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x15d3 | st3@ (40,0x0cad) park @0x15dc
        DB 0c4h, 004h, 089h, 056h, 0ceh, 089h, 046h, 0cch, 0c7h, 046h, 0dch, 006h, 000h, 06ah; 0x15e1
        DB 007h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 046h, 0eeh, 050h           ; 0x15ef
        CALL   FAR PTR @Op7_0635$qnv                                                        ; 0x15fb st3@ (7,0x635) EMITTED
        DB 083h, 0c4h, 00ah, 08dh, 046h, 0eeh, 08ch, 056h, 0cah, 089h, 046h                 ; 0x1600

SEG09C  ENDS
        END
