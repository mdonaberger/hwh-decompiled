; O7_1406.ASM - MAIN16.DLL ord-7 cell [0x1406,0x18ac) (1190 B of 6316; seg 7 gid 0x1030, fn [0x1406,0x145f) @Op7_1406 + the 8-fn chain [0x14b4..0x1842) (14b4/1586/1645/16c8/1779/17e6/1818/182d) + tail run [0x1842,0x18ac)).
; Segment md5 481e9c5ec6e1e05b08a1bfacbe2032eb. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 72: st2 x12, st2+add x3, st3 x47, st5 x10; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op7_1406$qnv@0x1406.
; MINTS (the landed-EMITTED law; the O10_14DF/O5_0000 precedents): the landed
; ord-24 T-cells carry five real CALL FAR PTR rows into this segment --
; T025C575 @0x0290 -> (7,0x12dc), T025C575 @0x052c -> (7,0x1334),
; T0575878 @0x0800 -> (7,0x138d), T0878D13 @0x0c94 -> (7,0x13ae),
; T0878D13 @0x0cf2 -> (7,0x1406) -- which bind today to the inert EXT27A/EXT27AV
; scaffold PUBLICs.  The landing MINTS the real offset-pinned PUBLICs at those
; exact offsets (exact scaffold spellings); the five scaffold trios retire at
; wiring (EXT27A.ASM 302-316, EXT27AV.ASM 284-298) -- duplicate-public fatal
; otherwise.  The other 405 inbound records are parked-debt / not-yet-landed
; sources (G2 ledger, zero demand today).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG07C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG07C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1406 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=4, data=1, record-demand asserted):
;   @Op7_1779$qnv@0x1779, @Op7_17e6$qnv@0x17e6, @Op7_1818$qnv@0x1818
;   @Op7_182d$qnv@0x182d, @Op7_185e$qnv@0x185e
; MINTS 004-recw3b (fn=1, data=0, record-demand asserted):
;   @Op7_16c8$qnv@0x16c8



        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op34_10a6$qnv:FAR
        EXTRN   @Op7_03ae$qnv:FAR

SEG07C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG07C

        PUBLIC  @Op7_1406$qnv
        PUBLIC  @Op7_1779$qnv, @Op7_17e6$qnv, @Op7_1818$qnv, @Op7_182d$qnv
        PUBLIC  @Op7_185e$qnv
        PUBLIC  @Op7_16c8$qnv

@Op7_1406$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x1406 | st2@ (57,0x04e4) park @0x1407
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1412 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x1417
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x1425 | st2@ (7,0x145f) park @0x142f
        DB 007h, 067h, 014h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh; 0x1433 | st3@ (29,0x191a) park @0x143f
        DB 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x1441
        DB 0ffh, 076h, 006h                                                                  ; 0x144f
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x1452 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh ; pre-split piece
; MINTS TQ2Ledger16 (readout 027): @Op7_145f$qnv - true-split at the
; additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op7_145f$qnv
@Op7_145f$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h ; 0x1457 | st3@ (4,0x2bdb) park @0x145f

        DB 000h, 000h                                                                        ; 0x1465 | st3@ (4,0x2908) park @0x146c
        DD     FAR PTR @Op7_1406$qnv                                                         ; 0x1467 st3@ (7,0x1406) EMITTED
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h; 0x146b | st3@ (4,0x2908) park @0x146c
        DB 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1479 | st3@ (4,0x294a) park @0x147a
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1487 | st3@ (4,0x294a) park @0x1488
        DB 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh; 0x1495 | st5@ (7,0x146c) park @0x14a2
        DB 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h; 0x14a3 | st5@ (7,0x147a) park @0x14aa
        DB 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h; 0x14b1 | st2@ (57,0x04e4) park @0x14b5; st5@ (7,0x1488) park @0x14b2
        DB 02eh, 000h                                                                        ; 0x14bf | st2@ (7,0x146c) park @0x14c7; st5@ (7,0x1496) park @0x14ca
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x14c1 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x14c6 | st2@ (7,0x146c) park @0x14c7; st5@ (7,0x1496) park @0x14ca
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x14cc st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x14d1
        DB 0eeh, 050h                                                                        ; 0x14df
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x14e1 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x14e6
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x14f4
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x14f9 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x14fe
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x1509 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x150e
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x151c
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1525 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x152a
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x1538
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x1546 | st3@ (4,0x2908) park @0x154a
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1554 | st3@ (4,0x294a) park @0x1554
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1562 | st3@ (4,0x294a) park @0x1562
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x1570 | st5@ (7,0x154a) park @0x157c
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x157e | st2@ (57,0x04e4) park @0x1587; st5@ (7,0x1562) park @0x1584
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x158c | st2@ (7,0x146c) park @0x1599
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1593 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1598 | st2@ (7,0x146c) park @0x1599; st5@ (7,0x1570) park @0x159c
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x159e st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x15a3
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x15b1
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x15b9 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x15be
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x15cc
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x15da
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x15e4 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x15e9
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x15f7
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x1605 | st3@ (4,0x2908) park @0x1609
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1613 | st3@ (4,0x294a) park @0x1613
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1621 | st3@ (4,0x294a) park @0x1621
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x162f | st5@ (7,0x1609) park @0x163b
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x163d | st5@ (7,0x1621) park @0x1643; st2@ (57,0x04e4) park @0x1646
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x164b | st2@ (7,0x146c) park @0x1658
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1652 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1657 | st5@ (7,0x162f) park @0x165b; st2@ (7,0x146c) park @0x1658
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x165d st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x1662
        DB 0eeh, 050h                                                                        ; 0x1670
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x1672 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x1677
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x1685
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x1693
        DB 0eeh, 050h                                                                        ; 0x16a1
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x16a3 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x16a8
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x16b6
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x16c4
@Op7_16c8$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x16c8 | st2@ (57,0x04e4) park @0x16c9
        DB 0b8h, 004h, 000h                                                                  ; 0x16d2
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x16d5 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 026h                              ; 0x16da
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x16e3 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 071h, 06ah; 0x16e8
        DB 003h, 06ah, 002h, 06ah, 001h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x16f6
        DB 090h, 00eh, 0e8h, 053h, 0ebh, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 0c7h, 047h; 0x1704
        DB 002h, 000h, 000h, 026h, 0c7h, 007h, 04ah, 018h, 066h, 06ah, 000h, 08bh, 046h, 006h; 0x1712 | st2@ (7,0x1842) park @0x1713
        DB 005h, 016h, 000h, 0ffh, 076h, 008h, 050h                                          ; 0x1720
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x1727 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 066h, 08bh, 046h, 00ch, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah; 0x172c
        DB 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 08bh, 046h, 006h, 005h, 016h, 000h; 0x173a
        DB 0ffh, 076h, 008h, 050h                                                           ; 0x1748
        CALL   FAR PTR @Op34_10a6$qnv                                                       ; 0x174c st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 006h, 096h, 000h, 0c4h, 05eh; 0x1751
        DB 006h, 026h, 0c7h, 047h, 008h, 064h, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh; 0x175f
        DB 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh           ; 0x176d
@Op7_1779$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                                         ; 0x1779 | st2@ (57,0x04e4) park @0x177a
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x1780
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1785 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x178a
        DB 000h, 074h, 046h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x1798 | st2@ (7,0x1842) park @0x17a2
        DB 007h, 04ah, 018h, 06ah, 002h, 08bh, 046h, 006h, 005h, 016h, 000h, 0ffh, 076h, 008h; 0x17a6
        DB 050h                                                                              ; 0x17b4
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x17b5 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h; 0x17ba
        DB 039h, 0ebh, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h; 0x17c8
        DB 0ffh, 076h, 006h                                                                  ; 0x17d6
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x17d9 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x17de
@Op7_17e6$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x17e6 | st2@ (57,0x04e4) park @0x17e7
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x17ec
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x17f2 st3@ (1,0x4106) EMITTED
        DB 08bh, 046h, 006h, 005h, 016h, 000h, 0ffh, 076h, 008h, 050h, 06ah, 004h, 0ffh, 076h; 0x17f7
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0cdh, 0ech, 083h, 0c4h, 00ah, 0b8h, 001h; 0x1805
        DB 000h, 01fh, 05dh, 04dh, 0cbh                                                     ; 0x1813
@Op7_1818$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh                             ; 0x1818 | st2@ (57,0x04e4) park @0x1819
        DB 0d8h, 033h, 0c0h                                                                  ; 0x1821 | st2@ (57,0x04e4) park @0x182e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1824 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1829
@Op7_182d$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x182d | st2@ (57,0x04e4) park @0x182e
        DB 033h, 0c0h                                                                        ; 0x1837
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1839 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x183e
; MINTS TQ2Ledger16 (readout 027): @Op7_1842$qnv - additive home at
; the standing row start (zero image bytes).
        PUBLIC  @Op7_1842$qnv
@Op7_1842$qnv:
        DD     FAR PTR @Op7_185e$qnv                                                        ; 0x1842 st3@ (7,0x185e) EMITTED
        DB 000h, 000h, 000h, 000h                                                           ; 0x1846
        DD     FAR PTR @Op7_1779$qnv                                                        ; 0x184a st3@ (7,0x1779) EMITTED
        DD     FAR PTR @Op7_17e6$qnv                                                        ; 0x184e st3@ (7,0x17e6) EMITTED
        DD     FAR PTR @Op7_1818$qnv                                                        ; 0x1852 st3@ (7,0x1818) EMITTED
        DD     FAR PTR @Op7_03ae$qnv                                                        ; 0x1856 st3@ (7,0x3ae) EMITTED
        DD     FAR PTR @Op7_182d$qnv                                                        ; 0x185a st3@ (7,0x182d) EMITTED
@Op7_185e$qnv:
        DB 026h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 034h, 000h, 040h, 000h; 0x185e
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 007h, 000h; 0x186c
        DB 007h, 000h                                                                       ; 0x187a
        DD     FAR PTR @Op7_1779$qnv                                                        ; 0x187c st3@ (7,0x1779) EMITTED
        DB 005h, 000h, 044h, 000h, 043h, 06fh, 06eh, 066h, 069h, 072h, 06dh, 044h, 069h, 061h; 0x1880
        DB 06ch, 06fh, 067h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h; 0x188e | st3@ (4,0x29a5) park @0x1892
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 016h, 000h, 000h, 000h; 0x189c | st3@ (4,0x2908) park @0x18a2
        DB 000h, 000h                                                                       ; 0x18aa

SEG07C  ENDS
        END
