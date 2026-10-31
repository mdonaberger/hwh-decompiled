; TF9613C4.ASM - MAIN16.DLL ord-28 cell [0x0f96,0x13c4) (1070 B of 5,060; seg 28 gid 0x10d8, the sprite/wave-list segment). Segment census: 40 fns (armed-entry b8 ffff 1E class) 3,630 B + 15 runs 1,430 B = 5,060 checksum-true;
; 309 fixups by-tgt 1:56 2:18 4:31 5:15 8:9 10:2 21:5 24:1 27:3 28:70(self) 29:1 34:26 44:1 45:2 51:14 54:2 55:14 57:40; by-stype st3 205 / st2 68 / st5 36. Sibling kit zone [0x07ba,0x0b9b) = the FD07BA render (993 B slice; standing 39.98% - its re-author is the g2-queue S1 disposition, NOT this cell).
; THIS CELL: fns 34-39 (incl. fn38 CHK 23 B @0x1304) + blk60 b77a8c0c [0x10c4,0x1100) + vt 459 B 5e8de071 [0x1139,0x1304) + tail 148 B 50b7645b [0x1330,0x13c4) (the 'SpriteObj *' TD island, 28 records RAW/DEBT); p1-roll4 draft FF0F96.
; zone md5 f4820421212488a97bf562bd96f27144 fixups 63 span 1070 B
; 36-LAW NOTE: target DGROUP data words carry 36 ss: overrides INSIDE these ds-loaded fns (the TUEB26 law; DB-verbatim reproduces them as data).
; DEBT CLASSES: st2 armed heads -> (57,0x1fb4-class) the per-TU DGROUP EH cells (G2 rebind); st3 -> (1,*) CRT scaffold names (@Op1_*; EXT27A holds the real publics), (4,*) the seg-4 TD pool (TDPSTUB debt at G2), (5,*)(8,*) (10,*)(21,*)(24,*)(27,*)(29,*)(34,*)(44,*)(45,*)(51,*) (54,*)(55,*) the neighbor-band providers (EXTRN debt names mint at their cells' wiring), (28,*) SELF far entries (PUBLIC @Op28_<off>$qnv at wiring - offset-pinned by the gate's pinning law); st5 imm-lits -> vtable/self slots (values target-true; re-bind at G2 cutover).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; slots in the SEG28C group in target-offset order, between the ord-28 head cells and the FD07BA re-author; WORD SEGDEF (even start; no pad).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.
; MINTS 004-st3-mint (fn=6, data=0, record-demand asserted):
;   @Op28_0f96$qnv@0x0f96, @Op28_100c$qnv@0x100c, @Op28_1074$qnv@0x1074
;   @Op28_1100$qnv@0x1100, @Op28_1304$qnv@0x1304, @Op28_131b$qnv@0x131b


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op29_1963$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op51_04ae$qnv:FAR
        EXTRN   @Op51_14de$qnv:FAR
        EXTRN   @Op51_15da$qnv:FAR
        EXTRN   @Op51_167e$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG28C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG28C

        PUBLIC  @Op28_0f96$qnv, @Op28_100c$qnv, @Op28_1074$qnv, @Op28_1100$qnv
        PUBLIC  @Op28_1304$qnv, @Op28_131b$qnv

FN0f96:
@Op28_0f96$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                                    ; 0x0f96
        DB 033h, 0c0h                                  ; 0x0fa0
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x0fa2 9a +st3 -> (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 044h ; 0x0fa7
        CALL    FAR PTR @Op1_402a$qnv                  ; 0x0fb0 9a +st3 -> (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h ; 0x0fb5
        DB 074h, 03ah, 066h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0fc0
        CALL    FAR PTR @Op51_14de$qnv                 ; 0x0fcf 9a +st3 -> (51,0x14de) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h ; 0x0fd4; st2@0x0fde (28,0x134c) RAW/DEBT
        DB 026h, 0c7h, 007h, 054h, 013h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h ; 0x0fe0; st2@0x0fec (28,0x134c) RAW/DEBT
        DB 047h, 018h, 0b4h, 013h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 03ch, 000h, 066h, 036h, 0ffh, 006h ; 0x0ff0
        DB 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x1000
FN100c:
@Op28_100c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h                                                                        ; 0x100c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1010
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x1018 9a +st3 -> (1,0x4106) EMITTED
        DB 056h, 08bh, 076h                            ; 0x101d
        DB 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 074h, 041h, 0c4h, 05eh ; 0x1020
        DB 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 054h, 013h, 0c4h, 05eh, 006h, 026h ; 0x1030; st2@0x1035 (28,0x134c) RAW/DEBT
        DB 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h, 047h, 018h, 0b4h, 013h, 06ah, 000h, 0ffh, 076h, 008h ; 0x1040; st2@0x1043 (28,0x134c) RAW/DEBT
        DB 0ffh, 076h, 006h                            ; 0x1050
        CALL    FAR PTR @Op51_15da$qnv                 ; 0x1053 9a +st3 -> (51,0x15da) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h ; 0x1058
        DB 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h    ; 0x1060
        CALL    FAR PTR @Op1_3f8a$qnv                  ; 0x1067 9a +st3 -> (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh                      ; 0x106c
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1070
FN1074:
@Op28_1074$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h                        ; 0x1074
        DB 000h                                        ; 0x1080
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x1081 9a +st3 -> (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 00ah, 000h, 075h, 00eh, 01eh, 068h, 000h ; 0x1086
        DB 020h                                        ; 0x1090
        CALL    FAR PTR @Op29_1963$qnv                 ; 0x1091 9a +st3 -> (29,0x1963) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 008h, 066h, 08bh, 046h, 00ah, 066h ; 0x1096
        DB 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x10a0
        CALL    FAR PTR @Op51_167e$qnv                 ; 0x10af 9a +st3 -> (51,0x167e) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh ; 0x10b4
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x10c0; st3@0x10c4 (4,0x2908) RAW/DEBT; st3@0x10ce (4,0x2908) RAW/DEBT
        DB 000h, 000h, 004h, 000h, 0deh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x10d0; st3@0x10dc (4,0x2908) RAW/DEBT
        DB 004h, 000h, 0ceh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0b0h, 0ffh ; 0x10e0
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 008h, 000h, 0ffh, 0ffh ; 0x10f0; st5@0x10f6 (28,0x10c4) RAW/DEBT; st5@0x10fe (28,0x10dc) RAW/DEBT
FN1100:
@Op28_1100$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 0c8h, 000h                  ; 0x1100
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x110d 9a +st3 -> (1,0x4106) EMITTED
        DB 056h, 057h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh ; 0x1112; st2@0x1115 (28,0x0d3a) RAW/DEBT; st5@0x1118 (28,0x10ea) RAW/DEBT
        CALL    FAR PTR @Op55_0000$qnv                 ; 0x111a 9a +st3 -> (55,0x0000) EMITTED
        DB 0c4h                                        ; 0x111f
        DB 05eh, 006h, 026h, 080h, 07fh, 03ch, 000h, 074h, 010h, 08bh, 046h, 0b0h, 036h, 0a3h, 014h, 000h ; 0x1120
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 03ch ; 0x1130
        DB 001h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 043h, 001h, 0c7h, 046h, 0bch, 006h, 000h, 01eh, 068h ; 0x1140
        DB 03bh, 020h, 016h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 046h, 0eeh, 050h, 0c4h, 05eh ; 0x1150
        DB 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 054h, 083h, 0c4h, 008h, 08dh, 046h, 0eeh, 050h, 016h ; 0x1160
        DB 08dh, 046h, 0deh, 050h, 00eh, 0e8h, 09bh, 0fdh, 083h, 0c4h, 00ch, 06ah, 002h, 016h, 08dh, 046h ; 0x1170; e8 -> 0x0f13 cross-cell
        DB 0eeh, 050h                                  ; 0x1180
        CALL    FAR PTR @Op34_0f3c$qnv                 ; 0x1182 9a +st3 -> (34,0x0f3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 086h, 042h, 0ffh, 000h, 000h ; 0x1187
        DB 0c7h, 086h, 044h, 0ffh, 000h, 000h, 0c7h, 086h, 046h, 0ffh, 000h, 000h, 0c7h, 086h, 048h, 0ffh ; 0x1190
        DB 0ffh, 0ffh, 0c7h, 086h, 04ah, 0ffh, 0ffh, 0ffh, 0c7h, 086h, 04ch, 0ffh, 0ffh, 0ffh, 0c7h, 086h ; 0x11a0
        DB 04eh, 0ffh, 000h, 000h, 0c7h, 086h, 050h, 0ffh, 009h, 000h, 0c7h, 086h, 052h, 0ffh, 000h, 000h ; 0x11b0
        DB 0c7h, 086h, 054h, 0ffh, 000h, 000h, 0c7h, 086h, 056h, 0ffh, 000h, 000h, 0c7h, 086h, 058h, 0ffh ; 0x11c0
        DB 000h, 000h, 0c7h, 086h, 05eh, 0ffh, 0ffh, 0ffh, 0c7h, 086h, 062h, 0ffh, 001h, 000h, 0c7h, 086h ; 0x11d0
        DB 05ch, 0ffh, 0ffh, 0ffh, 0c7h, 086h, 060h, 0ffh, 001h, 000h, 0c7h, 086h, 05ah, 0ffh, 000h, 000h ; 0x11e0
        DB 01eh, 068h, 03fh, 020h, 016h, 08dh, 086h, 042h, 0ffh, 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x11f0
        DB 09fh, 038h, 001h, 083h, 0c4h, 008h, 0c7h, 086h, 05ah, 0ffh, 001h, 000h, 0c7h, 086h, 050h, 0ffh ; 0x1200
        DB 00eh, 000h, 066h, 0c7h, 086h, 036h, 0ffh, 001h, 000h, 000h, 000h, 08dh, 0b6h, 042h, 0ffh, 08ch ; 0x1210
        DB 0d0h, 08dh, 0beh, 064h, 0ffh, 016h, 007h, 01eh, 08eh, 0d8h, 0fch, 0b9h, 011h, 000h, 0f3h, 0a5h ; 0x1220
        DB 01fh, 0c7h, 086h, 072h, 0ffh, 00bh, 000h, 066h, 08bh, 046h, 0e2h, 066h, 02bh, 086h, 036h, 0ffh ; 0x1230
        DB 066h, 089h, 086h, 03ah, 0ffh, 0c7h, 046h, 0bch, 00eh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1240
        DB 016h, 08dh, 046h, 0ceh, 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 058h, 083h ; 0x1250
        DB 0c4h, 008h, 08dh, 046h, 0ceh, 08ch, 056h, 0aeh, 089h, 046h, 0ach, 0ffh, 076h, 0aeh, 0ffh, 076h ; 0x1260
        DB 0ach, 016h, 08dh, 046h, 0deh, 050h          ; 0x1270
        CALL    FAR PTR @Op34_1486$qnv                 ; 0x1276 9a +st3 -> (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 06ah, 002h                ; 0x127b
        DB 016h, 08dh, 046h, 0ceh, 050h                ; 0x1280
        CALL    FAR PTR @Op34_0f3c$qnv                 ; 0x1285 9a +st3 -> (34,0x0f3c) EMITTED
        DB 083h, 0c4h, 006h, 016h, 08dh, 046h          ; 0x128a
        DB 086h, 050h                                  ; 0x1290
        CALL    FAR PTR @Op51_04ae$qnv                 ; 0x1292 9a +st3 -> (51,0x04ae) EMITTED
        DB 083h, 0c4h, 004h, 066h, 08bh, 046h, 0e2h, 066h, 02bh ; 0x1297
        DB 086h, 03ah, 0ffh, 066h, 02bh, 086h, 036h, 0ffh, 066h, 089h, 086h, 03eh, 0ffh, 066h, 08bh, 046h ; 0x12a0
        DB 0e6h, 066h, 089h, 046h, 0a8h, 066h, 06ah, 003h, 016h, 08dh, 086h, 036h, 0ffh, 050h, 016h, 08dh ; 0x12b0
        DB 086h, 042h, 0ffh, 050h, 0ffh, 076h, 0aah, 0ffh, 076h, 0a8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x12c0
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 014h, 0c4h, 05eh, 006h ; 0x12d0
        DB 026h, 0c6h, 047h, 03ch, 000h, 06ah, 002h, 016h, 08dh, 046h, 0deh, 050h ; 0x12e0
        CALL    FAR PTR @Op34_0f3c$qnv                 ; 0x12ec 9a +st3 -> (34,0x0f3c) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 046h, 0b0h, 036h, 0a3h, 014h, 000h, 05fh, 05eh, 08dh, 066h, 0feh ; 0x12f1
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1300
FN1304:
@Op28_1304$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                        ; 0x1304
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x1310 9a +st3 -> (1,0x4106) EMITTED
        DB 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh          ; 0x1315
FN131b:
@Op28_131b$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h                                                                  ; 0x131b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1320
        CALL    FAR PTR @Op1_4106$qnv                  ; 0x1327 9a +st3 -> (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x132c
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1330; st3@0x1330 (4,0x294a) RAW/DEBT
; MINTS TQ1 (readout 026): @Op28_134c$qnv (additive home at the standing row start; zero image bytes)
; FMWave boot-33: home CORRECTED to the iso additive target 0x134c (the
; row-start placement rendered 0x1340, twelve low); label rides after
; the 12-byte row. Zero image bytes.
        PUBLIC  @Op28_134c$qnv
        DB 000h, 000h, 0e0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x1340; st5@0x134a (28,0x1330) RAW/DEBT; st3@0x134c (8,0x2153) RAW/DEBT
@Op28_134c$qnv:
        DB 0ffh, 0ffh, 000h, 000h ; 0x1340; st5@0x134a (28,0x1330) RAW/DEBT; st3@0x134c (8,0x2153) RAW/DEBT
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1350; st3@0x1354 (28,0x100c) RAW/DEBT; st3@0x1358 (2,0x1d86) RAW/DEBT; st3@0x135c (51,0x1e72) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1360; st3@0x1360 (2,0x17d2) RAW/DEBT; st3@0x1364 (2,0x1793) RAW/DEBT; st3@0x1368 (2,0x17f2) RAW/DEBT; st3@0x136c (28,0x131b) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1370; st3@0x1370 (2,0x18ed) RAW/DEBT; st3@0x1374 (2,0x1902) RAW/DEBT; st3@0x1378 (28,0x1304) RAW/DEBT; st3@0x137c (2,0x1954) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1380; st3@0x1380 (28,0x1074) RAW/DEBT; st3@0x1384 (2,0x1b92) RAW/DEBT; st3@0x1388 (28,0x1100) RAW/DEBT; st3@0x138c (51,0x1784) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1390; st3@0x1390 (1,0x4862) RAW/DEBT; st3@0x1394 (51,0x1821) RAW/DEBT; st3@0x1398 (51,0x1849) RAW/DEBT; st3@0x139c (51,0x1871) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x13a0; st3@0x13a0 (10,0x0adf) RAW/DEBT; st3@0x13a4 (1,0x4862) RAW/DEBT; st3@0x13a8 (1,0x4862) RAW/DEBT; st3@0x13ac (10,0x0af6) RAW/DEBT
        DB 018h, 000h, 060h, 000h, 0ffh, 0ffh, 000h, 000h, 08bh, 0dch, 036h, 083h, 047h, 004h, 0e8h, 0eah ; 0x13b0; st3@0x13b4 (28,0x13b8) RAW/DEBT; e8 -> 0x13ab intra-cell
        DB 0ffh, 0ffh, 000h, 000h                      ; 0x13c0; st3@0x13c0 (28,0x100c) RAW/DEBT
; EXTRN demanded: @Op1_3f8a$qnv, @Op1_402a$qnv, @Op1_4106$qnv, @Op29_1963$qnv, @Op34_0f3c$qnv, @Op34_1486$qnv, @Op51_04ae$qnv, @Op51_14de$qnv, @Op51_15da$qnv, @Op51_167e$qnv, @Op55_0000$qnv
; DEBT rows:
;   0x0f97 st2 -> (57,0x2000)
;   0x0fde st2 -> (28,0x134c)
;   0x0fec st2 -> (28,0x134c)
;   0x100d st2 -> (57,0x2000)
;   0x1035 st2 -> (28,0x134c)
;   0x1043 st2 -> (28,0x134c)
;   0x1075 st2 -> (57,0x2000)
;   0x10c4 st3 -> (4,0x2908)
;   0x10ce st3 -> (4,0x2908)
;   0x10dc st3 -> (4,0x2908)
;   0x10f6 st5 -> (28,0x10c4)
;   0x10fe st5 -> (28,0x10dc)
;   0x1101 st2 -> (57,0x2000)
;   0x1115 st2 -> (28,0x0d3a)
;   0x1118 st5 -> (28,0x10ea)
;   0x1305 st2 -> (57,0x2000)
;   0x131c st2 -> (57,0x2000)
;   0x1330 st3 -> (4,0x294a)
;   0x134a st5 -> (28,0x1330)
;   0x134c st3 -> (8,0x2153)
;   0x1354 st3 -> (28,0x100c)
;   0x1358 st3 -> (2,0x1d86)
;   0x135c st3 -> (51,0x1e72)
;   0x1360 st3 -> (2,0x17d2)
;   0x1364 st3 -> (2,0x1793)
;   0x1368 st3 -> (2,0x17f2)
;   0x136c st3 -> (28,0x131b)
;   0x1370 st3 -> (2,0x18ed)
;   0x1374 st3 -> (2,0x1902)
;   0x1378 st3 -> (28,0x1304)
;   0x137c st3 -> (2,0x1954)
;   0x1380 st3 -> (28,0x1074)
;   0x1384 st3 -> (2,0x1b92)
;   0x1388 st3 -> (28,0x1100)
;   0x138c st3 -> (51,0x1784)
;   0x1390 st3 -> (1,0x4862)
;   0x1394 st3 -> (51,0x1821)
;   0x1398 st3 -> (51,0x1849)
;   0x139c st3 -> (51,0x1871)
;   0x13a0 st3 -> (10,0x0adf)
;   0x13a4 st3 -> (1,0x4862)
;   0x13a8 st3 -> (1,0x4862)
;   0x13ac st3 -> (10,0x0af6)
;   0x13b4 st3 -> (28,0x13b8)
;   0x13c0 st3 -> (28,0x100c)

SEG28C  ENDS
        END
