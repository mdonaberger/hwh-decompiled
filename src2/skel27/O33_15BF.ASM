; O33_15BF.ASM - MAIN16.DLL ord-33 cell [0x15bf,0x1736) (375 B of 7496; seg 33 gid 0x1100, the 6-fn chain [0x15bf..0x1736) (15bf/160f/165f/16af/16dc/1709)).
; Segment md5 70c9bfd28c5d425107145d9e2e3cddb5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 15: st2 x6, st3 x9; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG33C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's SEG33C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x15bf ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.

        .286

        EXTRN   @Op1_0f76$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR

SEG33C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG33C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x15bf | st2@ (57,0x22bc) park @0x15c0
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x15cb st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 004h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h; 0x15d0
        DB 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 08bh, 047h, 008h, 053h, 006h, 0c4h, 05eh; 0x15de
        DB 006h, 026h, 003h, 047h, 00ch, 007h, 05bh, 026h, 0ffh, 077h, 00ah, 050h            ; 0x15ec
        CALL   FAR PTR @Op1_0f76$qnv                                                         ; 0x15f8 st3@ (1,0xf76) EMITTED
        DB 083h, 0c4h, 00ah, 00bh, 0c0h, 07dh, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h; 0x15fd
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x160b | st2@ (57,0x22bc) park @0x1610
        DB 033h, 0c0h                                                                        ; 0x1619
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x161b st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 004h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h; 0x1620
        DB 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 08bh, 047h, 008h, 053h, 006h, 0c4h, 05eh; 0x162e
        DB 006h, 026h, 003h, 047h, 00ch, 007h, 05bh, 026h, 0ffh, 077h, 00ah, 050h            ; 0x163c
        CALL   FAR PTR @Op1_0f76$qnv                                                         ; 0x1648 st3@ (1,0xf76) EMITTED
        DB 083h, 0c4h, 00ah, 00bh, 0c0h, 07fh, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h; 0x164d
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x165b | st2@ (57,0x22bc) park @0x1660
        DB 033h, 0c0h                                                                        ; 0x1669
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x166b st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 004h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h; 0x1670
        DB 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 08bh, 047h, 008h, 053h, 006h, 0c4h, 05eh; 0x167e
        DB 006h, 026h, 003h, 047h, 00ch, 007h, 05bh, 026h, 0ffh, 077h, 00ah, 050h            ; 0x168c
        CALL   FAR PTR @Op1_0f76$qnv                                                         ; 0x1698 st3@ (1,0xf76) EMITTED
        DB 083h, 0c4h, 00ah, 00bh, 0c0h, 07eh, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h; 0x169d
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x16ab | st2@ (57,0x22bc) park @0x16b0
        DB 033h, 0c0h                                                                        ; 0x16b9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x16bb st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0ffh, 076h, 008h; 0x16c0
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0eah, 0feh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh; 0x16ce
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x16dc | st2@ (57,0x22bc) park @0x16dd
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x16e8 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0ffh, 076h, 008h; 0x16ed
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 00dh, 0ffh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh; 0x16fb
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x1709 | st2@ (57,0x22bc) park @0x170a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1715 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0ffh, 076h, 008h; 0x171a
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 030h, 0ffh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh; 0x1728

SEG33C  ENDS
        END
