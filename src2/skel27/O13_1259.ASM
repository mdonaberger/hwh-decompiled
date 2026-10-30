; O13_1259.ASM - MAIN16.DLL ord-13 cell [0x1259,0x1483) (554 B of 7355; seg 13 gid 0x1060, run [0x1259,0x13d6) + fn [0x13d6,0x13eb) + run [0x13eb,0x140f) + the 2-fn chain [0x140f..0x1483) (140f/145a)).
; Segment md5 60b82c4f479b3c06838d8dfae787a4b1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 29: st2 x3, st3 x26; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG13C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG13C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1259 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=0, data=5, record-demand asserted):
;   @Op13_1259$qnv@0x1259, @Op13_126e$qnv@0x126e, @Op13_12c2$qnv@0x12c2
;   @Op13_1328$qnv@0x1328, @Op13_1390$qnv@0x1390


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op5_0b5b$qnv:FAR
        EXTRN   @Op13_112c$qnv:FAR
        EXTRN   @Op13_1185$qnv:FAR
        EXTRN   @Op13_11c9$qnv:FAR
        EXTRN   @Op13_11de$qnv:FAR
        EXTRN   @Op13_1483$qnv:FAR
        EXTRN   @Op13_160b$qnv:FAR
        EXTRN   @Op25_03ef$qnv:FAR
        EXTRN   @Op6_18c3$qnv:FAR
        EXTRN   @Op7_1036$qnv:FAR

SEG13C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG13C

        PUBLIC  @Op13_1259$qnv, @Op13_126e$qnv, @Op13_12c2$qnv, @Op13_1328$qnv
        PUBLIC  @Op13_1390$qnv

@Op13_1259$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                                ; 0x1259
        DD     FAR PTR @Op13_126e$qnv                                                        ; 0x125f st3@ (13,0x126e) EMITTED
        DB 052h, 065h, 073h, 050h, 072h, 06fh, 078h, 079h, 020h, 02ah, 000h                  ; 0x1263
@Op13_126e$qnv:
        DB 01ch, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 030h, 000h, 03ch, 000h; 0x126e
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h; 0x127c
        DB 003h, 000h                                                                        ; 0x128a
        DD     FAR PTR @Op25_03ef$qnv                                                        ; 0x128c st3@ (25,0x3ef) EMITTED
        DB 005h, 000h, 040h, 000h, 052h, 065h, 073h, 050h, 072h, 06fh, 078h, 079h, 000h, 000h; 0x1290
        DD     FAR PTR @Op6_18c3$qnv                                                         ; 0x129e st3@ (6,0x18c3) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x12a2
        DB 000h, 000h                                                                        ; 0x12b0 | st3@ (14,0x01c0) park @0x12ba
; MINTS T2Ledger16 (readout 022): @Op13_12b2$qnv - the additive
; home at the standing row start (zero image bytes).
        PUBLIC  @Op13_12b2$qnv
@Op13_12b2$qnv:
        DD     FAR PTR @Op13_12c2$qnv                                                        ; 0x12b2 st3@ (13,0x12c2) EMITTED
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h            ; 0x12b6 | st3@ (14,0x01c0) park @0x12ba; st3@ (14,0x0089) park @0x12be
@Op13_12c2$qnv:
        DB 010h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 042h, 000h, 04eh, 000h; 0x12c2
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 006h, 000h; 0x12d0
        DB 006h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 052h, 000h, 044h, 079h, 06eh, 052h; 0x12de | st3@ (14,0x01c0) park @0x12e0
        DB 065h, 066h, 041h, 072h, 072h, 061h, 079h, 03ch, 052h, 065h, 073h, 050h, 061h, 074h; 0x12ec
        DB 068h, 045h, 06eh, 074h, 072h, 079h, 020h, 02ah, 03eh, 000h, 0ffh, 0ffh, 000h, 000h; 0x12fa | st3@ (4,0x2d35) park @0x1304
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1308
        DB 000h, 000h                                                                        ; 0x1316
; MINTS TQ2Ledger16 (readout 027): @Op13_1318$qnv - additive home at
; the standing row start (zero image bytes).
        PUBLIC  @Op13_1318$qnv
@Op13_1318$qnv:
        DD     FAR PTR @Op13_1328$qnv                                                        ; 0x1318 st3@ (13,0x1328) EMITTED
        DB 000h, 000h, 000h, 000h                                                            ; 0x131c
        DD     FAR PTR @Op13_160b$qnv                                                        ; 0x1320 st3@ (13,0x160b) EMITTED
        DD     FAR PTR @Op13_1483$qnv                                                        ; 0x1324 st3@ (13,0x1483) EMITTED
@Op13_1328$qnv:
        DB 010h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 03ch, 000h, 048h, 000h; 0x1328
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 006h, 000h; 0x1336
        DB 006h, 000h                                                                        ; 0x1344
        DD     FAR PTR @Op13_160b$qnv                                                        ; 0x1346 st3@ (13,0x160b) EMITTED
        DB 005h, 000h, 04ch, 000h, 044h, 079h, 06eh, 052h, 065h, 066h, 041h, 072h, 072h, 061h; 0x134a
        DB 079h, 03ch, 052h, 065h, 073h, 050h, 072h, 06fh, 078h, 079h, 03eh, 000h, 0ffh, 0ffh; 0x1358 | st3@ (4,0x2d35) park @0x1364
        DB 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1366
        DB 000h, 000h, 000h, 000h                                                            ; 0x1374
; MINTS TQ2Ledger16 (readout 027): @Op13_1378$qnv - additive home at
; the standing row start (zero image bytes).
        PUBLIC  @Op13_1378$qnv
@Op13_1378$qnv:
        DD     FAR PTR @Op13_1390$qnv                                                        ; 0x1378 st3@ (13,0x1390) EMITTED
        DB 000h, 000h, 000h, 000h                                                            ; 0x137c
        DD     FAR PTR @Op13_112c$qnv                                                        ; 0x1380 st3@ (13,0x112c) EMITTED
        DD     FAR PTR @Op13_1185$qnv                                                        ; 0x1384 st3@ (13,0x1185) EMITTED
        DD     FAR PTR @Op13_11c9$qnv                                                        ; 0x1388 st3@ (13,0x11c9) EMITTED
        DD     FAR PTR @Op13_11de$qnv                                                        ; 0x138c st3@ (13,0x11de) EMITTED
@Op13_1390$qnv:
        DB 022h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 032h, 000h, 03eh, 000h; 0x1390
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 007h, 000h; 0x139e
        DB 007h, 000h                                                                        ; 0x13ac
        DD     FAR PTR @Op13_112c$qnv                                                        ; 0x13ae st3@ (13,0x112c) EMITTED
        DB 005h, 000h, 042h, 000h, 041h, 06dh, 062h, 069h, 065h, 06eh, 074h, 044h, 065h, 066h; 0x13b2
        DB 06eh, 000h                                                                        ; 0x13c0
        DD     FAR PTR @Op7_1036$qnv                                                         ; 0x13c2 st3@ (7,0x1036) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x13c6
        DB 000h, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h; 0x13d4 | st2@ (57,0x07b6) park @0x13d7
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x13e2 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x13e7
        DD     FAR PTR @Op13_1259$qnv                                                        ; 0x13eb st3@ (13,0x1259) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x13ef
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x13fd
        DB 000h, 000h, 0ebh, 013h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x140b | st2@ (57,0x07b6) park @0x1410
        DB 0b8h, 004h, 000h                                                                  ; 0x1419
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x141c st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah; 0x1421
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                                ; 0x142f
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x1435 st3@ (5,0xb5b) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 083h; 0x143a
        DB 0f8h, 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh; 0x1448
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x1456 | st2@ (57,0x07b6) park @0x145b
        DB 033h, 0c0h                                                                        ; 0x1464
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1466 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x146b
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x1477 st3@ (5,0xb5b) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh                                          ; 0x147c

SEG13C  ENDS
        END
