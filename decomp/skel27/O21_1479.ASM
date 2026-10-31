; O21_1479.ASM - MAIN16.DLL ord-21 cell [0x1479,0x1670) (503 B of 7044; seg 21 gid 0x10a0, the 2-fn chain [0x1479..0x15b4) (1479/149e) + run [0x15b4,0x1670)).
; Segment md5 7d2b556a3c592d1a538cb05751481ec6. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 48: st2 x2, st2+add x4, st3 x38, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG21C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG21C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1479 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.
; MINTS 004-recw3b (fn=1, data=1, record-demand asserted):
;   @Op21_1479$qnv@0x1479, @Op21_161c$qnv@0x161c
; MINTS 002-s2bconv (fn=0, data=1, record-demand asserted; probe s2b boot-3 EMITTABLE):
;   @Op21_15b4$qnv@0x15b4

        .286

        EXTRN   @Op12_0641$qnv:FAR
        EXTRN   @Op1_2c65$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op21_0e9c$qnv:FAR
        EXTRN   @Op21_0fb2$qnv:FAR
        EXTRN   @Op21_10c6$qnv:FAR
        EXTRN   @Op21_1204$qnv:FAR
        EXTRN   @Op21_12ee$qnv:FAR
        EXTRN   @Op21_13f0$qnv:FAR
        EXTRN   @Op21_1451$qnv:FAR
        EXTRN   @Op21_19ce$qnv:FAR
        EXTRN   @Op2_1793$qnv:FAR
        EXTRN   @Op2_17d2$qnv:FAR
        EXTRN   @Op2_17f2$qnv:FAR
        EXTRN   @Op2_18d8$qnv:FAR
        EXTRN   @Op2_1902$qnv:FAR
        EXTRN   @Op2_1919$qnv:FAR
        EXTRN   @Op2_1954$qnv:FAR
        EXTRN   @Op2_1b92$qnv:FAR
        EXTRN   @Op2_1d86$qnv:FAR
        EXTRN   @Op30_0c3a$qnv:FAR
        EXTRN   @Op51_1784$qnv:FAR
        EXTRN   @Op51_1e72$qnv:FAR
        EXTRN   @Op54_0eeb$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   @Op8_19d1$qnv:FAR
        EXTRN   @Op8_1a05$qnv:FAR
        EXTRN   @Op9_0a26$qnv:FAR
        EXTRN   @Op9_0ab8$qnv:FAR
        EXTRN   @Op9_0c1a$qnv:FAR

SEG21C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG21C

        PUBLIC  @Op21_1479$qnv, @Op21_15b4$qnv, @Op21_161c$qnv

@Op21_1479$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x1479 | st2@ (57,0x1ace) park @0x147a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1485 st3@ (1,0x4106) EMITTED
        DB 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x148a | st3@ (42,0x3502) park @0x1493
        DB 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x1498 | st2@ (57,0x1ace) park @0x149f
        DB 08eh, 0d8h, 0b8h, 00eh, 000h                                                      ; 0x14a6
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x14ab st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 049h                              ; 0x14b0
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x14b9 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 0d4h; 0x14be
        DB 000h                                                                              ; 0x14cc
        CALL   FAR PTR @Op30_0c3a$qnv                                                        ; 0x14cd st3@ (30,0xc3a) EMITTED
        DB 066h, 098h, 066h, 050h, 06ah, 010h, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x14d2
        CALL   FAR PTR @Op9_0ab8$qnv                                                         ; 0x14de st3@ (9,0xab8) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x14e3 | st2@ (21,0x15b4) park @0x14ed
        DB 007h, 0bch, 015h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h; 0x14f1 | st2@ (21,0x15b4) park @0x14fb
        DB 047h, 018h, 018h, 016h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 008h, 066h, 089h; 0x14ff
        DB 046h, 0f2h, 016h, 08dh, 046h, 0f6h, 050h, 016h, 08dh, 046h, 0f8h, 050h, 016h, 08dh; 0x150d
        DB 046h, 0fah, 050h, 01eh, 068h, 0f9h, 01ah, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h      ; 0x151b
        CALL   FAR PTR @Op1_2c65$qnv                                                         ; 0x1528 st3@ (1,0x2c65) EMITTED
        DB 083h, 0c4h, 014h, 089h, 046h, 0fch, 083h, 07eh, 0fch, 003h, 074h, 032h, 066h, 06ah; 0x152d
        DB 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h                                           ; 0x153b
        PUSH   SEG @Op8_1a05$qnv                                                              ; 0x1542 st2@ (8,0x1a05) EMITTED
        DB 068h, 0ffh, 0ffh, 066h                                                             ; 0x1545 | st5@ (8,0x1a05) park @0x1546
        DB 06ah, 000h, 016h, 08dh, 046h, 0f0h, 050h                                          ; 0x1549
        CALL   FAR PTR @Op54_0eeb$qnv                                                        ; 0x1550 st3@ (54,0xeeb) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 046h, 0f0h, 016h, 050h                                     ; 0x1555
        PUSH   SEG @Op8_19d1$qnv                                                              ; 0x155d st2@ (8,0x19d1) EMITTED
        DB 068h, 0d1h, 019h                                                                   ; 0x1560
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x1563 st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 0c4h, 05eh, 006h, 006h, 053h, 083h, 07eh, 0f6h, 001h, 075h, 005h; 0x1568
        DB 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 05bh, 007h, 026h, 088h, 047h, 048h, 0ffh; 0x1576
        DB 076h, 0f8h                                                                        ; 0x1584
        CALL   FAR PTR @Op12_0641$qnv                                                        ; 0x1586 st3@ (12,0x641) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 046h, 026h, 089h, 047h, 044h; 0x158b
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 042h, 001h, 066h, 036h, 0ffh, 006h, 010h, 000h; 0x1599
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh       ; 0x15a7
@Op21_15b4$qnv:
        DB 0ffh                                                                               ; 0x15b4 | st3@ (8,0x1db5) park @0x15b4
        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                                          ; 0x15b5
        DD     FAR PTR @Op21_0e9c$qnv                                                        ; 0x15bc st3@ (21,0xe9c) EMITTED
        DD     FAR PTR @Op2_1d86$qnv                                                         ; 0x15c0 st3@ (2,0x1d86) EMITTED
        DD     FAR PTR @Op51_1e72$qnv                                                        ; 0x15c4 st3@ (51,0x1e72) EMITTED
        DD     FAR PTR @Op2_17d2$qnv                                                         ; 0x15c8 st3@ (2,0x17d2) EMITTED
        DD     FAR PTR @Op2_1793$qnv                                                         ; 0x15cc st3@ (2,0x1793) EMITTED
        DD     FAR PTR @Op2_17f2$qnv                                                         ; 0x15d0 st3@ (2,0x17f2) EMITTED
        DD     FAR PTR @Op2_18d8$qnv                                                         ; 0x15d4 st3@ (2,0x18d8) EMITTED
        DD     FAR PTR @Op21_1479$qnv                                                        ; 0x15d8 st3@ (21,0x1479) EMITTED
        DD     FAR PTR @Op2_1902$qnv                                                         ; 0x15dc st3@ (2,0x1902) EMITTED
        DD     FAR PTR @Op2_1919$qnv                                                         ; 0x15e0 st3@ (2,0x1919) EMITTED
        DD     FAR PTR @Op2_1954$qnv                                                         ; 0x15e4 st3@ (2,0x1954) EMITTED
        DD     FAR PTR @Op21_0fb2$qnv                                                        ; 0x15e8 st3@ (21,0xfb2) EMITTED
        DD     FAR PTR @Op2_1b92$qnv                                                         ; 0x15ec st3@ (2,0x1b92) EMITTED
        DD     FAR PTR @Op21_19ce$qnv                                                        ; 0x15f0 st3@ (21,0x19ce) EMITTED
        DD     FAR PTR @Op51_1784$qnv                                                        ; 0x15f4 st3@ (51,0x1784) EMITTED
        DD     FAR PTR @Op21_12ee$qnv                                                        ; 0x15f8 st3@ (21,0x12ee) EMITTED
        DD     FAR PTR @Op21_13f0$qnv                                                        ; 0x15fc st3@ (21,0x13f0) EMITTED
        DD     FAR PTR @Op21_1451$qnv                                                        ; 0x1600 st3@ (21,0x1451) EMITTED
        DD     FAR PTR @Op9_0a26$qnv                                                         ; 0x1604 st3@ (9,0xa26) EMITTED
        DD     FAR PTR @Op9_0c1a$qnv                                                         ; 0x1608 st3@ (9,0xc1a) EMITTED
        DD     FAR PTR @Op21_1204$qnv                                                        ; 0x160c st3@ (21,0x1204) EMITTED
        DD     FAR PTR @Op21_10c6$qnv                                                        ; 0x1610 st3@ (21,0x10c6) EMITTED
        DB 018h, 000h, 05ch, 000h                                                            ; 0x1614
        DD     FAR PTR @Op21_161c$qnv                                                        ; 0x1618 st3@ (21,0x161c) EMITTED
@Op21_161c$qnv:
        DB 08bh                                                                              ; 0x161c
        DB 0dch, 036h, 083h, 047h, 004h, 0e8h, 0eah, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x161d | st3@ (21,0x0e9c) park @0x1624; st3@ (4,0x2908) park @0x1628
        DB 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h ; 0x162b | st3@ (4,0x294a) park @0x1636
        DB 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h ; 0x1639 | st3@ (4,0x294a) park @0x1644
        DB 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1647
        DB 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h ; 0x1655 | st5@ (21,0x1628) park @0x165e
        DB 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh ; 0x1663 | st5@ (21,0x1644) park @0x166e; st5@ (21,0x1636) park @0x1666

SEG21C  ENDS
        END
