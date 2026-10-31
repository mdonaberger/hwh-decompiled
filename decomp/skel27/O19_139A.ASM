; O19_139A.ASM - MAIN16.DLL ord-19 cell [0x139a,0x1603) (617 B of 6169; seg 19 gid 0x1090, run [0x139a,0x13d6) + fns [0x13d6,0x1459)/[0x1495,0x1518)/[0x1518,0x1596)/[0x1596,0x1603) + run).
; Segment md5 42857ce4f08669c7e2bd4d4cc360fb36. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 36: st2 x6, st2+add x2, st3 x22, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG19C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG19C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x139a even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op19_1518$qnv@0x1518, @Op19_1596$qnv@0x1596


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG19C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG19C

        PUBLIC  @Op19_1518$qnv, @Op19_1596$qnv

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x139a | st3@ (4,0x294a) park @0x13a4; st3@ (4,0x2908) park @0x139a
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x13a8 | st3@ (4,0x294a) park @0x13b2
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x13b6
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x13c4 | st5@ (19,0x139a) park @0x13cc
        DB 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x13d2 | st2@ (57,0x1330) park @0x13d7; st5@ (19,0x13b2) park @0x13d4
        DB 0b8h, 02eh, 000h                                                                  ; 0x13e0 | st5@ (19,0x13c0) park @0x13ec; st2@ (19,0x12bc) park @0x13e9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x13e3 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x13e8 | st5@ (19,0x13c0) park @0x13ec; st2@ (19,0x12bc) park @0x13e9
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x13ee st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x13f3
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x1401
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x1409 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x140e
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x141c
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x142a
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1434 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x1439
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x1447
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x1455 | st3@ (4,0x2908) park @0x1459
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1463 | st3@ (4,0x294a) park @0x1463
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1471 | st3@ (4,0x294a) park @0x1471
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x147f | st5@ (19,0x1459) park @0x148b
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x148d | st5@ (19,0x1471) park @0x1493; st2@ (57,0x1330) park @0x1496
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x149b | st2@ (19,0x12bc) park @0x14a8
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x14a2 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x14a7 | st5@ (19,0x147f) park @0x14ab; st2@ (19,0x12bc) park @0x14a8
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x14ad st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x14b2
        DB 0eeh, 050h                                                                        ; 0x14c0
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x14c2 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x14c7
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x14d5
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x14e3
        DB 0eeh, 050h                                                                        ; 0x14f1
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x14f3 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x14f8
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x1506
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1514
@Op19_1518$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x1518 | st2@ (57,0x1330) park @0x1519
        DB 033h, 0c0h                                                                        ; 0x1522
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1524 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 017h                              ; 0x1529
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x1532 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 042h, 0ffh; 0x1537
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h; 0x1545 | st3@ (29,0x18d0) park @0x154b
        DB 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0fdh, 017h, 066h; 0x1553 | st2@ (19,0x17f5) park @0x1559
        DB 06ah, 000h, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh, 076h, 008h, 050h            ; 0x1561
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x156d st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 015h, 0ffh, 0ffh, 0c4h, 05eh; 0x1572
        DB 006h, 026h, 0c6h, 047h, 014h, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h; 0x1580
        DB 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                                   ; 0x158e
@Op19_1596$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x1596 | st2@ (57,0x1330) park @0x1597
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x159c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x15a2 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x15a7
        DB 000h, 074h, 046h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x15b5 | st2@ (19,0x17f5) park @0x15bf
        DB 007h, 0fdh, 017h, 06ah, 002h, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh, 076h, 008h; 0x15c3
        DB 050h                                                                              ; 0x15d1
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x15d2 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh; 0x15d7 | st3@ (29,0x191a) park @0x15e3
        DB 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x15e5
        DB 0ffh, 076h, 006h                                                                  ; 0x15f3
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x15f6 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x15fb

SEG19C  ENDS
        END
