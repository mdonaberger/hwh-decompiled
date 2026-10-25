; U15817A2.ASM - UNLOCK.EXE ord-10 cell [0x1158,0x17a2) (1610 B of 7836; seg 10 gid 0x1048, census band).
; NEAR TWIN (measured this session): fixup tables identical (185/185); data differs at EIGHT per-binary immediate sites (16 B in 8 clusters of 2 B: [0x1535,0x1537) H=32 12 U=26 0b; [0x157a,0x157c) same pair; [0x1dcf,0x1dd1) H=1c 34 U=04 2d; [0x1dd3,0x1dd5) H=38 12 U=2c 0b; [0x1dea,0x1dec) same pair; [0x1dee,0x1df0) H=45 12 U=39 0b; [0x1e40,0x1e42) H=36 12 U=2a 0b; [0x1e65,0x1e67) same pair) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 64 fns (1E-class) 7,017 B + 17 runs 819 B = 7,836 checksum-true (both binaries, identical span tables); 185 fixups by-tgt 1:70 12:1 14:6 24:1 25:19 28:5 8:5 9:6 IMP:8 a:64; by-stype st2 7 / st3 170 / st5 8; 118 far-call sites.; 8 of the st5/st3 rows are IMPORT-band imm/call sites (@OpIMP_0003 umbrella; parked RAW where not 9a)
; zone md5 224bdc733829a239d61b6cdb6ff08b4d fixups 72 span 1610 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41b4 class, landed); (18,12f7)(20,0e39)(20,10bd)(20,19ce)(20,1e01)(37,0269)(37,0284)(37,147c)(8,0352)(8,0b95)(8,0c2a)(8,0d9a) neighbor providers (NEW EXT43 scaffold mints); (9,*)(40,*)(36,0de0)(37,0ddd)(37,103c) real providers (landed); IMP:8 -> @OpIMP_0003 umbrella (landed, no IMPORT.LIB rows); st2 (10,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG10C group in both EXE RSPs target-offset order (the S43PA4 split: SEG11C..SEG13C cushions S43PA4A slot between the SEG10C/SEG14C bands); WORD SEGDEF at the 0x1158 start; mints 2.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w2, org run 20261024-0252, lane ExeW2. PARKED UNWIRED.

        .286

        EXTRN   @Op18_12f7$qnv:FAR
        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_0e39$qnv:FAR
        EXTRN   @Op36_0de0$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op40_030b$qnv:FAR

        PUBLIC  @Op10_14f8$qnv
        PUBLIC  @Op10_1547$qnv
        PUBLIC  @Op10_15b9$qnv
        PUBLIC  @Op10_1652$qnv

SEG10C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG10C

FN1158:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1158
        DB 08eh, 0d8h, 0b8h, 00ch, 000h                ; 0x1160
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1165 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 016h, 08dh, 046h          ; 0x116a
        DB 0fah, 050h, 06ah, 001h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1170
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 078h, 083h, 0c4h, 012h, 089h, 056h, 0f4h ; 0x1180
        DB 089h, 046h, 0f2h, 08bh, 046h, 0f2h, 00bh, 046h, 0f4h, 074h, 020h, 0ffh, 076h, 0f4h, 0ffh, 076h ; 0x1190
        DB 0f2h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh ; 0x11a0
        DB 09ch, 000h, 083h, 0c4h, 008h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh, 006h, 026h, 083h ; 0x11b0
        DB 07fh, 011h, 000h, 075h, 008h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 0ebh, 006h, 0bah, 0ffh, 0ffh ; 0x11c0
        DB 0b8h, 0ffh, 0ffh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x11d0
FN11da:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x11da
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h    ; 0x11e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x11e7 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 0f6h                      ; 0x11ec
        DB 050h, 016h, 08dh, 046h, 0fah, 050h, 06ah, 001h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x11f0
        DB 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 078h, 083h, 0c4h ; 0x1200
        DB 012h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 08bh, 046h, 0f2h, 00bh, 046h, 0f4h, 074h, 021h, 0c4h ; 0x1210
        DB 05eh, 0f6h, 066h, 026h, 0ffh, 037h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0ffh, 076h, 0fch, 0ffh ; 0x1220
        DB 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0a8h, 000h, 083h, 0c4h, 00ch ; 0x1230
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x1240
FN1247:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1247
        DB 0d8h, 0b8h, 00ch, 000h                      ; 0x1250
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1254 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 0f6h, 050h, 016h, 08dh    ; 0x1259
        DB 046h, 0fah, 050h, 06ah, 001h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1260
        DB 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 078h, 083h, 0c4h, 012h, 089h, 056h ; 0x1270
        DB 0f4h, 089h, 046h, 0f2h, 08bh, 046h, 0f2h, 00bh, 046h, 0f4h, 074h, 02fh, 066h, 0ffh, 076h, 016h ; 0x1280
        DB 0ffh, 076h, 014h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0c4h, 05eh, 0f6h, 066h, 026h, 0ffh ; 0x1290
        DB 037h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah ; 0x12a0
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0a0h, 000h, 083h, 0c4h, 018h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x12b0
        DB 04dh, 0cbh                                  ; 0x12c0
FN12c2:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x12c2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x12cf 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 016h, 08dh, 046h, 0fah, 050h, 06ah, 001h, 0ffh, 076h ; 0x12d4
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh ; 0x12e0
        DB 026h, 0ffh, 05fh, 078h, 083h, 0c4h, 012h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 08bh, 046h, 0f6h ; 0x12f0
        DB 00bh, 046h, 0f8h, 074h, 01ah, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x1300
        DB 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0b4h, 000h, 083h, 0c4h, 008h, 08dh ; 0x1310
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x1320
FN1326:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1326
        DB 0b8h, 008h, 000h                            ; 0x1330
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1333 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 016h, 08dh, 046h, 0fah, 050h ; 0x1338
        DB 06ah, 001h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh ; 0x1340
        DB 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 078h, 083h, 0c4h, 012h, 089h, 056h, 0f8h, 089h, 046h ; 0x1350
        DB 0f6h, 08bh, 046h, 0f6h, 00bh, 046h, 0f8h, 074h, 01ah, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0ffh ; 0x1360
        DB 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0b8h, 000h ; 0x1370
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1380
FN138a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x138a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h    ; 0x1390
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1397 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 0f6h                      ; 0x139c
        DB 050h, 016h, 08dh, 046h, 0fah, 050h, 06ah, 001h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x13a0
        DB 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 078h, 083h, 0c4h ; 0x13b0
        DB 012h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 08bh, 046h, 0f2h, 00bh, 046h, 0f4h, 074h, 020h, 0ffh ; 0x13c0
        DB 076h, 0f8h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x13d0
        DB 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0bch, 000h, 083h, 0c4h, 00ch, 08dh ; 0x13e0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h ; 0x13f0; st3@0x13fc (8,0x0c2a) RAW/DEBT
        DB 043h, 04dh, 061h, 063h, 052h, 046h, 069h, 06ch, 020h, 02ah, 000h, 004h, 000h, 090h, 020h, 00ah ; 0x1400
        DB 000h, 0ffh, 0ffh, 000h, 000h, 043h, 043h, 068h, 06eh, 052h, 046h, 069h, 06ch, 020h, 02ah, 000h ; 0x1410; st3@0x1411 (8,0x0b95) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1420; st3@0x1420 (10,0x14cc) RAW/DEBT; st3@0x1428 (10,0x00b9) RAW/DEBT; st3@0x142c (10,0x0079) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1430; st3@0x1430 (10,0x009a) RAW/DEBT; st3@0x1434 (10,0x012d) RAW/DEBT; st3@0x1438 (10,0x0149) RAW/DEBT; st3@0x143c (10,0x018c) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1440; st3@0x1440 (10,0x026e) RAW/DEBT; st3@0x1444 (10,0x0383) RAW/DEBT; st3@0x1448 (10,0x047d) RAW/DEBT; st3@0x144c (10,0x057c) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1450; st3@0x1450 (10,0x05cf) RAW/DEBT; st3@0x1454 (10,0x06b9) RAW/DEBT; st3@0x1458 (10,0x070b) RAW/DEBT; st3@0x145c (10,0x074e) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1460; st3@0x1460 (10,0x0798) RAW/DEBT; st3@0x1464 (10,0x07f2) RAW/DEBT; st3@0x1468 (10,0x084f) RAW/DEBT; st3@0x146c (10,0x08b6) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1470; st3@0x1470 (10,0x08e7) RAW/DEBT; st3@0x1474 (10,0x0921) RAW/DEBT; st3@0x1478 (10,0x0987) RAW/DEBT; st3@0x147c (10,0x09bc) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1480; st3@0x1480 (10,0x0a52) RAW/DEBT; st3@0x1484 (10,0x0abf) RAW/DEBT; st3@0x1488 (10,0x0b26) RAW/DEBT; st3@0x148c (10,0x0bd7) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1490; st3@0x1490 (10,0x0c44) RAW/DEBT; st3@0x1494 (10,0x0cf4) RAW/DEBT; st3@0x1498 (10,0x0d64) RAW/DEBT; st3@0x149c (10,0x0e39) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x14a0; st3@0x14a0 (10,0x0eb1) RAW/DEBT; st3@0x14a4 (10,0x0f6d) RAW/DEBT; st3@0x14a8 (10,0x0fd1) RAW/DEBT; st3@0x14ac (10,0x105d) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x14b0; st3@0x14b0 (10,0x10d0) RAW/DEBT; st3@0x14b4 (10,0x1158) RAW/DEBT; st3@0x14b8 (10,0x11da) RAW/DEBT; st3@0x14bc (10,0x1247) RAW/DEBT
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 013h, 000h, 003h, 000h ; 0x14c0; st3@0x14c0 (10,0x12c2) RAW/DEBT; st3@0x14c4 (10,0x1326) RAW/DEBT; st3@0x14c8 (10,0x138a) RAW/DEBT
        DB 01ah, 000h, 000h, 000h, 051h, 010h, 024h, 000h, 028h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x14d0
        DB 000h, 000h, 000h, 000h, 000h, 000h, 043h, 04dh, 061h, 063h, 052h, 04dh, 067h, 072h, 000h, 000h ; 0x14e0
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x14f0
FN14f8:
@Op10_14f8$qnv:                          ; = FN14F8 (the SEG10C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x14f8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x1500
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1504 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h    ; 0x1509
        DB 06ah, 004h                                  ; 0x1510
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x1512 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h ; 0x1517
        DB 00bh, 0c2h, 074h, 013h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h ; 0x1520; st2@0x152b (10,0x1641) RAW/DEBT
        DB 049h, 016h, 066h, 0ffh, 006h, 026h, 00bh, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h ; 0x1530
        DB 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh    ; 0x1540
FN1547:
@Op10_1547$qnv:                          ; = FN1547 (the SEG10C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1547
        DB 0d8h, 033h, 0c0h                            ; 0x1550
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1553 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh ; 0x1558
        DB 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 074h, 027h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h ; 0x1560
        DB 000h, 000h, 026h, 0c7h, 007h, 049h, 016h, 066h, 0ffh, 00eh, 026h, 00bh, 0f7h, 0c6h, 001h, 000h ; 0x1570; st2@0x1570 (10,0x1641) RAW/DEBT
        DB 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1580
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x1588 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x158d
        DB 05eh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h ; 0x1590; st3@0x1595 (10,0x162d) RAW/DEBT
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x15a0
        DB 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x15b0; st5@0x15b7 (10,0x1595) RAW/DEBT
FN15b9:
@Op10_15b9$qnv:                          ; = FN15B9 (the SEG10C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x15b9
        DB 01eh, 08eh, 0d8h, 0b8h, 022h, 000h          ; 0x15c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x15c6 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh                ; 0x15cb; st2@0x15cc (10,0x14f8) RAW/DEBT; st5@0x15cf (10,0x15a3) RAW/DEBT
        DB 0ffh                                        ; 0x15d0
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x15d1 9a +st3 -> (40,0x0000) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 066h, 083h ; 0x15d6
        DB 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x15e0
        CALL    FAR PTR @Op40_030b$qnv                 ; 0x15ed 9a +st3 -> (40,0x030b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h ; 0x15f2
        DB 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h ; 0x1600; e8 -> 0x1612 intra-cell
        DB 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh ; 0x1610; e8 -> 0x1623 intra-cell
        DB 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 004h, 000h, 010h ; 0x1620
        DB 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 043h, 04fh, 062h, 06ah, 065h, 063h, 074h, 020h, 02ah ; 0x1630; st3@0x1633 (8,0x0d9a) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x1640; st3@0x1641 (8,0x0d9a) RAW/DEBT; st3@0x1649 (10,0x1547) RAW/DEBT; st3@0x164d (10,0x15b9) RAW/DEBT
        DB 000h, 000h                                  ; 0x1650
FN1652:
@Op10_1652$qnv:                          ; = FN1652 (the SEG10C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1652
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x165e 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 00ah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1663
        DB 006h                                        ; 0x1670
        CALL    FAR PTR @Op18_12f7$qnv                 ; 0x1671 9a +st3 -> (18,0x12f7) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 066h, 033h, 0c0h, 066h ; 0x1676
        DB 026h, 089h, 047h, 01ch, 0c4h, 05eh, 006h, 026h, 089h, 047h, 020h, 066h, 098h, 0c4h, 05eh, 006h ; 0x1680
        DB 066h, 026h, 089h, 047h, 018h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 026h, 002h, 000h, 0c4h, 05eh ; 0x1690
        DB 006h, 026h, 0c7h, 047h, 028h, 002h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 02ah, 002h, 000h ; 0x16a0
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 024h, 014h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x16b0
FN16bd:
        DB 08ch, 0d0h, 090h                            ; 0x16bd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x16c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x16ca 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x16cf
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh ; 0x16d0
        DB 044h, 083h, 0c4h, 004h, 00ah, 0c0h, 00fh, 084h, 0b0h, 000h, 016h, 08dh, 046h, 0f2h, 050h, 0c4h ; 0x16e0
        DB 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; 0x16f0
        CALL    FAR PTR @Op20_0e39$qnv                 ; 0x16fa 9a +st3 -> (20,0x0e39) EMITTED
        DB 083h                                        ; 0x16ff
        DB 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 026h, 001h, 046h, 0f2h, 0c4h, 05eh, 006h, 026h ; 0x1700
        DB 08bh, 047h, 022h, 0c4h, 05eh, 006h, 026h, 0f7h, 06fh, 024h, 003h, 046h, 0f2h, 089h, 046h, 0f6h ; 0x1710
        DB 016h, 08dh, 046h, 0f2h, 050h, 016h, 08dh, 046h, 0f2h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x1720
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x1730 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0fah, 050h, 016h, 08dh, 046h ; 0x1735
        DB 0fch, 050h, 016h, 08dh, 046h, 0f2h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h ; 0x1740
        DB 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 058h, 083h, 0c4h, 010h, 066h, 00fh, 0bfh, 046h, 0fah ; 0x1750
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 057h, 018h, 066h, 04ah, 066h, 03bh, 0c2h, 07eh, 00bh, 0c4h ; 0x1760
        DB 05eh, 006h, 026h, 08bh, 047h, 018h, 048h, 089h, 046h, 0fah, 08bh, 076h, 0fch, 0ebh, 016h, 056h ; 0x1770
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh ; 0x1780
        DB 06ch, 083h, 0c4h, 006h, 046h, 03bh, 076h, 0fah, 07eh, 0e5h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x1790
        DB 04dh, 0cbh                                  ; 0x17a0

; DEBT rows:
;   0x13fc st3 -> (8,0x0c2a)
;   0x1411 st3 -> (8,0x0b95)
;   0x1420 st3 -> (10,0x14cc)
;   0x1428 st3 -> (10,0x00b9)
;   0x142c st3 -> (10,0x0079)
;   0x1430 st3 -> (10,0x009a)
;   0x1434 st3 -> (10,0x012d)
;   0x1438 st3 -> (10,0x0149)
;   0x143c st3 -> (10,0x018c)
;   0x1440 st3 -> (10,0x026e)
;   0x1444 st3 -> (10,0x0383)
;   0x1448 st3 -> (10,0x047d)
;   0x144c st3 -> (10,0x057c)
;   0x1450 st3 -> (10,0x05cf)
;   0x1454 st3 -> (10,0x06b9)
;   0x1458 st3 -> (10,0x070b)
;   0x145c st3 -> (10,0x074e)
;   0x1460 st3 -> (10,0x0798)
;   0x1464 st3 -> (10,0x07f2)
;   0x1468 st3 -> (10,0x084f)
;   0x146c st3 -> (10,0x08b6)
;   0x1470 st3 -> (10,0x08e7)
;   0x1474 st3 -> (10,0x0921)
;   0x1478 st3 -> (10,0x0987)
;   0x147c st3 -> (10,0x09bc)
;   0x1480 st3 -> (10,0x0a52)
;   0x1484 st3 -> (10,0x0abf)
;   0x1488 st3 -> (10,0x0b26)
;   0x148c st3 -> (10,0x0bd7)
;   0x1490 st3 -> (10,0x0c44)
;   0x1494 st3 -> (10,0x0cf4)
;   0x1498 st3 -> (10,0x0d64)
;   0x149c st3 -> (10,0x0e39)
;   0x14a0 st3 -> (10,0x0eb1)
;   0x14a4 st3 -> (10,0x0f6d)
;   0x14a8 st3 -> (10,0x0fd1)
;   0x14ac st3 -> (10,0x105d)
;   0x14b0 st3 -> (10,0x10d0)
;   0x14b4 st3 -> (10,0x1158)
;   0x14b8 st3 -> (10,0x11da)
;   0x14bc st3 -> (10,0x1247)
;   0x14c0 st3 -> (10,0x12c2)
;   0x14c4 st3 -> (10,0x1326)
;   0x14c8 st3 -> (10,0x138a)
;   0x152b st2 -> (10,0x1641)
;   0x1570 st2 -> (10,0x1641)
;   0x1595 st3 -> (10,0x162d)
;   0x15b7 st5 -> (10,0x1595)
;   0x15cc st2 -> (10,0x14f8)
;   0x15cf st5 -> (10,0x15a3)
;   0x1633 st3 -> (8,0x0d9a)
;   0x1641 st3 -> (8,0x0d9a)
;   0x1649 st3 -> (10,0x1547)
;   0x164d st3 -> (10,0x15b9)

SEG10C  ENDS
        END
