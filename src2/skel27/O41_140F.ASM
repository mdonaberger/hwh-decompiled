; O41_140F.ASM - MAIN16.DLL ord-41 cell [0x140f,0x15db) (460 B of 5595; seg 41 gid 0x1140, fns [0x140f..0x15db) - the 21-B fn tail runs).
; Segment md5 e0f850b1988be2ea0e1375c36cf59af1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 35: st2 x14, st3 x21; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG41C block in
; S27CUT-A/B.RSP directly after the wave-W1B block (after O54_0EA8.OBJ+, before
; T50TRIO.OBJ); SEG27B.ASM's SEG41C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x140f ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2a, org run 20261023-2235, lane WaveW2a.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op5_095b$qnv:FAR
        EXTRN   @Op5_0aa1$qnv:FAR
        EXTRN   @Op5_0b5b$qnv:FAR
        EXTRN   @Op5_0c72$qnv:FAR
        EXTRN   @Op5_0cd2$qnv:FAR
        EXTRN   @Op5_0d30$qnv:FAR

SEG41C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG41C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x140f | st2@ (57,0x2958) park @0x1410
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x141b st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x1420
        CALL   FAR PTR @Op5_095b$qnv                                                         ; 0x142c st3@ (5,0x95b) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x1431 | st2@ (57,0x2958) park @0x1439
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x143f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1444 st3@ (1,0x4106) EMITTED
        DB 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x1449
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x1452 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x1457 | st2@ (57,0x2958) park @0x145f
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x1465
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x146a st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 048h, 066h, 050h, 0ffh, 076h; 0x146f
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x147d
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x1481 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x1486 | st2@ (57,0x2958) park @0x148e
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x1494
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1499 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x149e
        CALL   FAR PTR @Op5_0c72$qnv                                                         ; 0x14aa st3@ (5,0xc72) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x14af | st2@ (57,0x2958) park @0x14b7
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x14bd
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x14c2 st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh; 0x14c7
        DB 076h, 006h                                                                        ; 0x14d5
        CALL   FAR PTR @Op5_0cd2$qnv                                                         ; 0x14d7 st3@ (5,0xcd2) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x14dc | st2@ (57,0x2958) park @0x14e4
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x14ea
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x14ef st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x14f4
        CALL   FAR PTR @Op5_0d30$qnv                                                         ; 0x1500 st3@ (5,0xd30) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x1505 | st2@ (57,0x2958) park @0x150d
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                                ; 0x1513
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1519 st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah; 0x151e
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                                ; 0x152c
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x1532 st3@ (5,0xb5b) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 000h, 0b8h, 0ffh, 0ffh; 0x1537 | st2@ (57,0x2a6e) park @0x1543
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                              ; 0x1545
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x154e st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x1553 | st2@ (57,0x2c14) park @0x1559
        DB 0d8h, 033h, 0c0h                                                                  ; 0x1561
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1564 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x1569 | st2@ (57,0x2c14) park @0x156f
        DB 0d8h, 033h, 0c0h                                                                  ; 0x1577
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x157a st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x157f | st2@ (57,0x2c3a) park @0x1585
        DB 0d8h, 033h, 0c0h                                                                  ; 0x158d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1590 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x1595 | st2@ (57,0x2c8c) park @0x159b
        DB 0d8h, 033h, 0c0h                                                                  ; 0x15a3
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x15a6 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x15ab | st2@ (57,0x2cfa) park @0x15b1
        DB 0d8h, 033h, 0c0h                                                                  ; 0x15b9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x15bc st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x15c1 | st2@ (57,0x3820) park @0x15c7
        DB 0d8h, 033h, 0c0h                                                                 ; 0x15cf
        CALL   FAR PTR @Op1_4106$qnv                                                        ; 0x15d2 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x15d7

SEG41C  ENDS
        END
