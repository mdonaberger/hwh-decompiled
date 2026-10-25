; O49_132A.ASM - MAIN16.DLL ord-49 cell [0x132a,0x150a) (480 B of 6810; seg 49 gid 0x1180, fn [0x132a,0x1392) + run [0x1392,0x13b6) + fn [0x13b6,0x146e) + run [0x146e,0x150a)).
; Segment md5 47b33d019e64e39dc07f58979fa3143f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 29: st2 x3, st2+add x2, st3 x17, st5 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG49C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27B.ASM's SEG49C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x132a even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op49_132a$qnv@0x132a, @Op49_13b6$qnv@0x13b6


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op9_0a50$qnv:FAR
        EXTRN   @Op9_0b32$qnv:FAR

SEG49C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG49C

        PUBLIC  @Op49_132a$qnv, @Op49_13b6$qnv

@Op49_132a$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x132a | st2@ (57,0x2e48) park @0x132b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1336 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x133b
        DB 000h, 074h, 041h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x1349 | st2@ (49,0x1a26) park @0x1353
        DB 007h, 02eh, 01ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h; 0x1357 | st2@ (49,0x1a26) park @0x1361
        DB 047h, 018h, 08ah, 01ah, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h           ; 0x1365
        CALL   FAR PTR @Op9_0a50$qnv                                                        ; 0x1371 st3@ (9,0xa50) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x1376
        DB 006h                                                                             ; 0x1384
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x1385 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h; 0x138a | st3@ (8,0x1b1b) park @0x1392
        DB 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh; 0x1398
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h; 0x13a6
        DB 0ffh, 0ffh                                                                       ; 0x13b4 | st5@ (49,0x1392) park @0x13b4; st2@ (57,0x2e48) park @0x13b7
@Op49_13b6$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h           ; 0x13b6
        DB 000h                                                                              ; 0x13c2 | st5@ (49,0x13a0) park @0x13cc; st2@ (49,0x104c) park @0x13c9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x13c3 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x13c8 | st5@ (49,0x13a0) park @0x13cc; st2@ (49,0x104c) park @0x13c9
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x13ce st3@ (55,0x0) EMITTED
        DB 066h, 083h, 07eh, 00ah, 000h, 075h, 055h, 06ah, 049h                              ; 0x13d3
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x13dc st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 033h, 0c7h; 0x13e1
        DB 046h, 0e8h, 00eh, 000h, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 048h, 050h, 0c4h, 05eh; 0x13ef
        DB 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 0ffh, 076h, 0fch, 0ffh, 076h; 0x13fd
        DB 0fah, 00eh, 0e8h, 098h, 0feh, 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h, 000h; 0x140b
        DB 00eh, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah; 0x1419
        DB 089h, 056h, 0dah, 089h, 046h, 0d8h, 0ebh, 008h, 066h, 08bh, 046h, 00ah, 066h, 089h; 0x1427
        DB 046h, 0d8h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x1435
        CALL   FAR PTR @Op9_0b32$qnv                                                        ; 0x1443 st3@ (9,0xb32) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 048h, 0c4h, 05eh, 0d8h, 026h; 0x1448
        DB 088h, 047h, 048h, 08bh, 056h, 0dah, 08bh, 046h, 0d8h, 08bh, 05eh, 0dch, 036h, 089h; 0x1456
        DB 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h; 0x1464 | st3@ (4,0x2908) park @0x146e
        DB 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x1472 | st3@ (4,0x2908) park @0x147c
        DB 004h, 000h, 0deh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0ceh, 0ffh; 0x1480 | st3@ (4,0x2908) park @0x1486
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0beh, 0ffh, 000h, 000h, 000h, 000h; 0x148e | st3@ (4,0x2908) park @0x1490
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0aeh, 0ffh, 000h, 000h, 0ffh, 0ffh; 0x149c | st3@ (4,0x2908) park @0x149e; st3@ (4,0x2908) park @0x14a8
        DB 000h, 000h, 004h, 000h, 09eh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h; 0x14aa | st3@ (4,0x2908) park @0x14b2
        DB 08eh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h; 0x14b8 | st3@ (4,0x294a) park @0x14c0
        DB 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h; 0x14c6 | st3@ (4,0x294a) park @0x14ce
        DB 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 070h, 0ffh; 0x14d4
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h; 0x14e2 | st5@ (49,0x146e) park @0x14e8
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x14f0 | st5@ (49,0x147c) park @0x14f0; st5@ (49,0x149e) park @0x14f8
        DB 004h, 000h, 0ffh, 0ffh, 01eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh           ; 0x14fe | st5@ (49,0x14c0) park @0x1500; st5@ (49,0x14ce) park @0x1508

SEG49C  ENDS
        END
