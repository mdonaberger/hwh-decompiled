; O52_14B6.ASM - MAIN16.DLL ord-52 cell [0x14b6,0x1662) (428 B of 6693; seg 52 gid 0x1198, the 5-fn chain [0x14b6..0x1662) (14b6/14e7/1550/15a9/15da)).
; Segment md5 98cdf2aee0256818e57b678eceea9484. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 16: st2 x5, st2+add x3, st3 x8; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG52C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG52C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x14b6 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=3, data=0, record-demand asserted):
;   @Op52_14b6$qnv@0x14b6, @Op52_1550$qnv@0x1550, @Op52_15a9$qnv@0x15a9


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR

SEG52C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG52C

        PUBLIC  @Op52_14b6$qnv, @Op52_1550$qnv, @Op52_15a9$qnv

@Op52_14b6$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x14b6 | st2@ (57,0x3820) park @0x14b7
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x14c2 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00eh, 026h, 0ffh, 077h, 00ch, 0c4h, 05eh, 006h; 0x14c7
        DB 026h, 0c4h, 05fh, 00ch, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 03ch, 083h, 0c4h, 004h; 0x14d5
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x14e3 | st2@ (57,0x3820) park @0x14e8
        DB 033h, 0c0h                                                                        ; 0x14f1
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x14f3 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 019h                              ; 0x14f8
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x1501 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 02dh, 066h; 0x1506
        DB 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h; 0x1514
        DB 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 02dh, 0edh, 083h; 0x1522
        DB 0c4h, 014h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h; 0x1530 | st2@ (52,0x1a05) park @0x1539
        DB 00dh, 01ah, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h; 0x153e
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x154c
@Op52_1550$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x1550 | st2@ (57,0x3820) park @0x1551
        DB 033h, 0c0h                                                                        ; 0x155a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x155c st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x1561
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x156f | st2@ (52,0x1a05) park @0x1579
        DB 007h, 00dh, 01ah, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h; 0x157d
        DB 098h, 0edh, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x158b
        DB 0ffh, 076h, 006h                                                                  ; 0x1599
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x159c st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x15a1
@Op52_15a9$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x15a9 | st2@ (57,0x3820) park @0x15aa
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x15af
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x15b5 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00eh, 026h, 0ffh, 077h, 00ch, 0c4h, 05eh, 006h; 0x15ba
        DB 026h, 0c4h, 05fh, 00ch, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 040h, 083h, 0c4h, 004h; 0x15c8
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x15d6 | st2@ (57,0x3820) park @0x15db
        DB 033h, 0c0h                                                                        ; 0x15e4
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x15e6 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 025h                              ; 0x15eb
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x15f4 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 04ch, 066h; 0x15f9
        DB 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 0ffh, 076h, 008h; 0x1607
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 03fh, 0ech, 083h, 0c4h, 014h, 0c4h, 05eh, 006h; 0x1615
        DB 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0fdh, 019h, 0c4h, 05eh, 006h; 0x1623 | st2@ (52,0x19f5) park @0x1627
        DB 066h, 08bh, 046h, 00eh, 066h, 026h, 089h, 047h, 01dh, 0c4h, 05eh, 006h, 066h, 08bh; 0x1631
        DB 046h, 012h, 066h, 026h, 089h, 047h, 021h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah; 0x163f
        DB 066h, 026h, 089h, 047h, 019h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h; 0x164d
        DB 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                                          ; 0x165b

SEG52C  ENDS
        END
