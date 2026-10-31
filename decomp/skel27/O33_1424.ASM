; O33_1424.ASM - MAIN16.DLL ord-33 cell [0x1424,0x15bf) (411 B of 7496; seg 33 gid 0x1100, the 5-fn chain [0x1424..0x15bf) (1424/1469/1515/1542/1592)).
; Segment md5 70c9bfd28c5d425107145d9e2e3cddb5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 16: st2 x5, st3 x11; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG33C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's SEG33C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1424 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.

        .286

        EXTRN   @Op1_0f26$qnv:FAR
        EXTRN   @Op1_0f52$qnv:FAR
        EXTRN   @Op1_0f76$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op29_1a6d$qnv:FAR

SEG33C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG33C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 000h, 001h      ; 0x1424 | st2@ (57,0x22bc) park @0x1425
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1431 st3@ (1,0x4106) EMITTED
        DB 016h, 08dh, 086h, 0feh, 0feh, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 01eh; 0x1436
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 060h, 005h, 083h, 0c4h, 008h, 016h, 08dh, 086h, 0feh; 0x1444
        DB 0feh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x1452 | st3@ (33,0x1aeb) park @0x145b
        DB 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h; 0x1460 | st2@ (57,0x22bc) park @0x146a
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h                                    ; 0x146e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1476 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 08bh, 047h, 00ah, 026h, 08bh, 057h; 0x147b
        DB 008h, 089h, 046h, 0fch, 089h, 056h, 0fah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah      ; 0x1489
        CALL   FAR PTR @Op1_0f52$qnv                                                         ; 0x1496 st3@ (1,0xf52) EMITTED
        DB 083h, 0c4h, 004h, 066h, 00fh, 0b7h, 0c0h, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 006h; 0x149b
        DB 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 0f6h, 075h, 01eh, 0ffh, 076h, 00ch; 0x14a9
        DB 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 08bh, 046h, 0fah, 026h, 003h, 047h, 00ch, 0ffh; 0x14b7
        DB 076h, 0fch, 050h                                                                  ; 0x14c5
        CALL   FAR PTR @Op1_0f26$qnv                                                         ; 0x14c8 st3@ (1,0xf26) EMITTED
        DB 083h, 0c4h, 008h, 0ebh, 036h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h; 0x14cd
        DB 03bh, 046h, 0f6h, 073h, 00eh, 01eh, 068h, 005h, 023h                              ; 0x14db
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x14e4 st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 01ah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h; 0x14e9
        DB 03bh, 046h, 0f6h, 076h, 00ch, 01eh, 068h, 031h, 023h                              ; 0x14f7
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x1500 st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh; 0x1505
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h; 0x1513 | st2@ (57,0x22bc) park @0x1516
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1521 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0ffh, 076h, 008h; 0x1526
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 02eh, 0ffh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh; 0x1534
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x1542 | st2@ (57,0x22bc) park @0x1543
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x154e st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 004h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h; 0x1553
        DB 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 08bh, 047h, 008h, 053h, 006h, 0c4h, 05eh; 0x1561
        DB 006h, 026h, 003h, 047h, 00ch, 007h, 05bh, 026h, 0ffh, 077h, 00ah, 050h            ; 0x156f
        CALL   FAR PTR @Op1_0f76$qnv                                                         ; 0x157b st3@ (1,0xf76) EMITTED
        DB 083h, 0c4h, 00ah, 00bh, 0c0h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h; 0x1580
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x158e | st2@ (57,0x22bc) park @0x1593
        DB 033h, 0c0h                                                                        ; 0x159c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x159e st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0ffh, 076h, 008h; 0x15a3
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 08ah, 0ffh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh; 0x15b1

SEG33C  ENDS
        END
