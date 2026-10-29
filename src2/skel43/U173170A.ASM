; U173170A.ASM - UNLOCK.EXE ord-8 cell [0x1173,0x170a) (1431 B of 8151; seg 8 gid 0x1038, census band).
; NEAR TWIN (measured this session): fixup tables identical (235/235); data differs at 44 B in 16 clusters of the per-binary DGROUP-immediate class ([0x0048,0x004a) H=ea 11 U=d8 0a; [0x0079,0x0083); [0x009c,0x009e); [0x00bd,0x00c5); [0x00e9,0x00eb) H=f6 11 U=ea 0a; [0x00fd,0x00ff); [0x0118,0x011a); [0x0122,0x012d); [0x017c,0x0196); [0x01bd,0x01c3) H=1d 12 U=11 0b; [0x1497,0x1499) H=2e 57 U=16 4e; [0x14fb,0x14fd) H=26 12 U=1a 0b; [0x1506,0x1508); [0x1511,0x1513); [0x16b6,0x16b8); [0x1e0f,0x1e11)) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 69 fns (1E-class) 7,010 B + 14 runs 1,141 B = 8,151 checksum-true (both binaries, identical span tables); 235 fixups by-tgt 1:82 11:2 13:6 14:1 15:2 16:4 19:4 24:10 25:11 8:38 9:49 IMP:19 a:6 b:1; by-stype st2 1 / st3 234; 165 far-call sites.; 19 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 9d84ac9cb51f3a2087f8dec7f4b43aa3 fixups 51 span 1431 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41cb class, landed); (9,*)(10,*)(19,*) real providers (landed); (11,*)(17,*)(20,*)(21,*)(22,*)(25,*)(36,*)(37,*) neighbor providers (NEW EXT43 scaffold mints this round); IMP:19 -> @OpIMP umbrellas (landed, no IMPORT.LIB rows); THREE self far-calls ([0x015b]->(8,0x1d7), [0x041c]->(8,0x11d7), [0x0deb]->(8,0x11a4)) PARKED RAW - the TLINK same-seg far-call fold defeats EMITTED (renders 90 0e e8 rel16 + drops the record); st2 (8,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG08C group in both EXE RSPs target-offset order (S43PA3H/U RETIRED - the real cells take DEF ordinal 8 by first appearance); BYTE SEGDEF at the 0x1173 start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w3, org run 20261024-0401, lane ExeW3. WIRED-READY (parked pending the CEO's boot).

        .286

        EXTRN   @Op10_15b9$qnv:FAR
        EXTRN   @Op10_1652$qnv:FAR
        EXTRN   @Op19_0000$qnv:FAR
        EXTRN   @Op19_003a$qnv:FAR
        EXTRN   @Op19_0c7d$qnv:FAR
        EXTRN   @Op1_156c$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op22_03dd$qnv:FAR
        EXTRN   @Op22_054e$qnv:FAR
        EXTRN   @Op22_060b$qnv:FAR
        EXTRN   @Op25_0d2e$qnv:FAR
        EXTRN   @Op36_0457$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

        PUBLIC  @Op8_1173$qnv
        PUBLIC  @Op8_11a4$qnv
        PUBLIC  @Op8_11d7$qnv
        PUBLIC  @Op8_120d$qnv
        PUBLIC  @Op8_1224$qnv
        PUBLIC  @Op8_123c$qnv
        PUBLIC  @Op8_1251$qnv
        PUBLIC  @Op8_1295$qnv
        PUBLIC  @Op8_12d4$qnv
        PUBLIC  @Op8_1317$qnv
        PUBLIC  @Op8_1343$qnv
        PUBLIC  @Op8_135f$qnv
        PUBLIC  @Op8_13ee$qnv
        PUBLIC  @Op8_1484$qnv

SEG08C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG08C

FN1173:
@Op8_1173$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1173
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x117f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 00eh, 050h, 0c4h ; 0x1184
        DB 05eh, 006h, 026h, 0ffh, 0b7h, 00ah, 001h    ; 0x1190
        CALL    FAR PTR @Op36_0457$qnv                 ; 0x1197 9a +st3 -> (36,0x0457) EMITTED
        DB 083h, 0c4h, 00ah, 01fh                      ; 0x119c
        DB 05dh, 04dh, 0cbh, 000h                      ; 0x11a0
FN11a4:
@Op8_11a4$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x11a4
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x11b0 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 006h, 000h, 0c4h, 05eh, 006h ; 0x11b5
        DB 026h, 0c7h, 047h, 004h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 006h, 001h, 000h ; 0x11c0
        DB 000h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh    ; 0x11d0
FN11d7:
@Op8_11d7$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x11d7
        DB 0d8h, 033h, 0c0h                            ; 0x11e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x11e3 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh ; 0x11e8
        DB 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 010h, 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x11f0
        DB 006h                                        ; 0x1200
        CALL    FAR PTR @Op10_15b9$qnv                 ; 0x1201 9a +st3 -> (10,0x15b9) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x1206
FN120d:
@Op8_120d$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x120d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1210
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1219 9a +st3 -> (1,0x41cb) EMITTED
        DB 033h, 0c0h                                  ; 0x121e
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1220
FN1224:
@Op8_1224$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1224
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1230 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h, 0d5h, 0ffh, 01fh, 05dh, 04dh, 0cbh    ; 0x1235
FN123c:
@Op8_123c$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x123c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1240
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1248 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh                            ; 0x124d
        DB 0cbh                                        ; 0x1250
FN1251:
@Op8_1251$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1251
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x125d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 08bh, 046h, 00eh, 026h, 089h, 047h, 004h, 0ffh, 076h, 00ch, 0ffh ; 0x1262
        DB 076h, 00ah, 08bh, 046h, 006h, 005h, 006h, 000h, 0ffh, 076h, 008h, 050h ; 0x1270
        CALL    FAR PTR @Op25_0d2e$qnv                 ; 0x127c 9a +st3 -> (25,0x0d2e) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 010h, 066h, 026h, 089h, 087h, 006h ; 0x1281
        DB 001h, 01fh, 05dh, 04dh, 0cbh                ; 0x1290
FN1295:
@Op8_1295$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x1295
        DB 0c0h                                        ; 0x12a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x12a1 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 001h, 0c4h, 05eh, 006h ; 0x12a6
        DB 026h, 089h, 047h, 004h, 08bh, 046h, 00ah, 005h, 003h, 000h, 0ffh, 076h, 00ch, 050h, 08bh, 046h ; 0x12b0
        DB 006h, 005h, 006h, 000h, 0ffh, 076h, 008h, 050h ; 0x12c0
        CALL    FAR PTR @Op25_0d2e$qnv                 ; 0x12c8 9a +st3 -> (25,0x0d2e) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x12cd
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x12d0
FN12d4:
@Op8_12d4$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x12d4
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x12e0 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h, 006h, 005h, 006h, 000h, 0ffh, 076h, 008h, 050h, 0ffh ; 0x12e5
        DB 076h, 00ch, 0ffh, 076h, 00ah                ; 0x12f0
        CALL    FAR PTR @Op25_0d2e$qnv                 ; 0x12f5 9a +st3 -> (25,0x0d2e) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh          ; 0x12fa
        DB 0cbh, 000h                                  ; 0x1300
FN1302:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1302
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x130e 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1313
FN1317:
@Op8_1317$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1317
        DB 0d8h, 033h, 0c0h                            ; 0x1320
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1323 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1328 9a +st3 -> IMPORT#3:60 EMITTED
        DB 050h                                        ; 0x132d
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x132e 9a +st3 -> IMPORT#3:140 EMITTED
        DB 05ah, 03bh, 0d0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh ; 0x1333
        DB 05dh, 04dh, 0cbh                            ; 0x1340
FN1343:
@Op8_1343$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1343
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x134f 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h                                  ; 0x1354
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1356 9a +st3 -> IMPORT#3:193 EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x135b
FN135f:
@Op8_135f$qnv:
        DB 08ch                                        ; 0x135f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x1360
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x136c 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x1371
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1372 9a +st3 -> IMPORT#3:60 EMITTED
        DB 050h                                        ; 0x1377
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1378 9a +st3 -> IMPORT#3:137 EMITTED
        DB 06ah, 001h                                  ; 0x137d
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x137f 9a +st3 -> IMPORT#3:142 EMITTED
        DB 08bh, 0f0h, 00bh, 0f6h, 075h, 011h          ; 0x1384
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x138a 9a +st3 -> IMPORT#3:138 EMITTED
        DB 033h                                        ; 0x138f
        DB 0d2h, 033h, 0c0h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 056h ; 0x1390
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x139c 9a +st3 -> IMPORT#2:20 EMITTED
        DB 052h, 050h                                  ; 0x13a1
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x13a3 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h ; 0x13a8
        DB 0fah, 056h                                  ; 0x13b0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x13b2 9a +st3 -> IMPORT#2:18 EMITTED
        DB 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0ffh, 076h, 0f8h ; 0x13b7
        DB 0ffh, 076h, 0f6h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h ; 0x13c0
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x13cd 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h, 056h                      ; 0x13d2
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x13d6 9a +st3 -> IMPORT#2:19 EMITTED
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x13db 9a +st3 -> IMPORT#3:138 EMITTED
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x13e0
FN13ee:
@Op8_13ee$qnv:
        DB 08ch, 0d0h                                  ; 0x13ee
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x13f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x13fb 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah    ; 0x1400
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x1407 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h, 010h                      ; 0x140c
        DB 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 089h, 046h, 0fah, 06ah, 042h, 066h, 0ffh ; 0x1410
        DB 076h, 0fah                                  ; 0x1420
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1422 9a +st3 -> IMPORT#2:15 EMITTED
        DB 08bh, 0f0h, 00bh, 0f6h, 075h, 008h, 05eh, 08dh, 066h ; 0x1427
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 056h          ; 0x1430
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1436 9a +st3 -> IMPORT#2:18 EMITTED
        DB 089h, 056h, 0f8h, 089h, 046h                ; 0x143b
        DB 0f6h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 0ffh, 076h, 0f8h, 0ffh, 076h ; 0x1440
        DB 0f6h                                        ; 0x1450
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x1451 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h, 056h                      ; 0x1456
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x145a 9a +st3 -> IMPORT#2:19 EMITTED
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x145f 9a +st3 -> IMPORT#3:60 EMITTED
        DB 050h                                        ; 0x1464
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1465 9a +st3 -> IMPORT#3:137 EMITTED
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x146a 9a +st3 -> IMPORT#3:139 EMITTED
        DB 06ah                                        ; 0x146f
        DB 001h, 056h                                  ; 0x1470
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1472 9a +st3 -> IMPORT#3:141 EMITTED
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1477 9a +st3 -> IMPORT#3:138 EMITTED
        DB 05eh, 08dh, 066h, 0feh                      ; 0x147c
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1480
FN1484:
@Op8_1484$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1484
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1490 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 006h, 016h, 04eh, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x1495
FN149e:
        DB 08ch, 0d0h                                  ; 0x149e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00eh, 000h ; 0x14a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x14ab 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x14b0
        CALL    FAR PTR @Op10_1652$qnv                 ; 0x14bd 9a +st3 -> (10,0x1652) EMITTED
        DB 083h, 0c4h, 008h, 066h, 068h, 000h, 07dh, 000h, 000h ; 0x14c2
        CALL    FAR PTR @Op22_054e$qnv                 ; 0x14cb 9a +st3 -> (22,0x054e) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 02eh, 026h, 089h, 047h, 02ch, 066h, 068h ; 0x14d0
        DB 010h, 027h, 000h, 000h                      ; 0x14e0
        CALL    FAR PTR @Op22_060b$qnv                 ; 0x14e4 9a +st3 -> (22,0x060b) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h    ; 0x14e9
        DB 089h, 057h, 032h, 026h, 089h, 047h, 030h, 0c4h, 05eh, 006h, 0a1h, 01ah, 00bh, 026h, 089h, 087h ; 0x14f0
        DB 09dh, 000h, 0c4h, 05eh, 006h, 0a1h, 01ch, 00bh, 026h, 089h, 087h, 09fh, 000h, 0c4h, 05eh, 006h ; 0x1500
        DB 0a1h, 01eh, 00bh, 026h, 089h, 087h, 0a1h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 02ch ; 0x1510
        DB 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 038h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 034h ; 0x1520
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 02eh, 026h, 08bh, 057h, 02ch, 081h, 0c2h, 000h, 07dh, 0c4h ; 0x1530
        DB 05eh, 006h, 026h, 089h, 047h, 03eh, 026h, 089h, 057h, 03ch, 0c4h, 05eh, 006h, 033h, 0c0h, 026h ; 0x1540
        DB 089h, 047h, 042h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 040h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x1550
        DB 030h, 006h, 0c4h, 076h, 006h, 026h, 08bh, 044h, 042h, 06bh, 0c0h, 00ah, 003h, 0d8h, 007h, 026h ; 0x1560
        DB 0c7h, 007h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 030h, 006h, 0c4h, 076h, 006h, 026h ; 0x1570
        DB 08bh, 044h, 042h, 06bh, 0c0h, 00ah, 003h, 0d8h, 007h, 026h, 0c7h, 047h, 002h, 000h, 000h, 0c4h ; 0x1580
        DB 05eh, 006h, 026h, 08bh, 047h, 030h, 053h, 006h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 042h, 06bh ; 0x1590
        DB 0d2h, 00ah, 003h, 0c2h, 005h, 004h, 000h, 007h, 05bh, 026h, 0ffh, 077h, 032h, 050h, 08bh, 046h ; 0x15a0
        DB 006h, 005h, 09dh, 000h, 0ffh, 076h, 008h, 050h, 0b9h, 006h, 000h ; 0x15b0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x15bb 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 006h, 0b8h, 001h, 000h, 026h, 089h, 047h, 020h, 066h, 098h, 0c4h, 05eh, 006h, 066h ; 0x15c0
        DB 026h, 089h, 047h, 018h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h, 016h ; 0x15d0
        DB 08dh, 046h, 0f0h, 050h                      ; 0x15e0
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x15e4 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h    ; 0x15e9
        DB 0c7h, 047h, 05eh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 060h, 000h, 000h, 0c4h, 05eh ; 0x15f0
        DB 006h, 026h, 0c7h, 047h, 062h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 064h, 0ffh, 0ffh ; 0x1600
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 066h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 068h ; 0x1610
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 06ah, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x1620
        DB 047h, 06ch, 009h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 06eh, 000h, 000h, 0c4h, 05eh, 006h ; 0x1630
        DB 026h, 0c7h, 047h, 070h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 072h, 000h, 000h, 0c4h ; 0x1640
        DB 05eh, 006h, 026h, 0c7h, 047h, 074h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 07ah, 0ffh ; 0x1650
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 07eh, 001h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x1660
        DB 078h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 07ch, 001h, 000h, 0c4h, 05eh, 006h, 026h ; 0x1670
        DB 0c7h, 047h, 076h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 083h, 067h, 076h, 0efh, 0c4h, 05eh, 006h ; 0x1680
        DB 026h, 0c7h, 047h, 06ah, 004h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 06ch, 00ch, 000h, 0c4h ; 0x1690
        DB 05eh, 006h, 066h, 026h, 0c7h, 087h, 084h, 000h, 0ffh, 0ffh, 0ffh, 0ffh, 016h, 08dh, 046h, 0f6h ; 0x16a0
        DB 050h, 066h, 06ah, 001h, 01eh, 068h, 020h, 00bh, 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh, 076h ; 0x16b0
        DB 008h, 050h                                  ; 0x16c0
        CALL    FAR PTR @Op19_0c7d$qnv                 ; 0x16c2 9a +st3 -> (19,0x0c7d) EMITTED
        DB 083h, 0c4h, 010h, 0c4h, 05eh, 006h, 08bh, 046h, 0fah ; 0x16c7
        DB 003h, 046h, 0fch, 026h, 089h, 047h, 024h, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0a5h, 000h, 001h ; 0x16d0
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh ; 0x16e0
        DB 05fh, 068h, 083h, 0c4h, 004h, 016h, 08dh, 046h, 0f0h, 050h ; 0x16f0
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x16fa 9a +st3 -> (19,0x003a) EMITTED
        DB 083h                                        ; 0x16ff
        DB 0c4h, 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1700

SEG08C  ENDS
        END
