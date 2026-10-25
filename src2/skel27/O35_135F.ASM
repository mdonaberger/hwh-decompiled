; O35_135F.ASM - MAIN16.DLL ord-35 cell [0x135f,0x174a) (1003 B of 8886; seg 35 gid 0x1110, fn [0x135f,0x1536) + fn [0x1536,0x15c4) + fn [0x15c4,0x1646) + fn [0x1646,0x16c8) + fn [0x16c8,0x174a) - BYTE at the odd seam).
; Segment md5 ddea04e355d36d9b049708aed91ad18d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 49: st2 x6, st3 x42, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op35_ rows in any
; skel27 cell; the landed inbound demand is 26
; records from 6 LANDED sources (by-st st2 3 / st3 23;
; distinct target offsets 16; top 0x21e2 x3, 0x1536 x3, 0x226a x3, 0x16c8 x2) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O35_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes; the wire lane
; owns the wire files): TASM /ml /t; the SEG35C block then the
; SEG44C block as the wave-W4E group, LINK A ONLY (S27CUT-A.RSP),
; in the FINAL W4 rank order recomputed from
; segments-manifest.json:
;   29(24) < 50(38) < 17(39) < 35(40) < 11(41) < 8(42) < 40(43)
;   < 4(44) < 42(45) < 44(46)   (Sigma 110,320 B; the full W4
;   wave)
; i.e. the O35_ block slots BETWEEN the O17 group and the O11
; group (current RSP lines 163/164) and the O44_ block slots
; AFTER the O42 group and BEFORE the T-cell tail (current lines
; 183/184; the O42_3DF9.OBJ+ row continues into the O44 block).
; GLOB-SORT HAZARD: O44_*/O35_* sort lexically BEFORE the
; O4_*/O3_* files ('4'/'5' < '_' at position 3), so a naive glob
; scatters the W4E band INTO the W4A/W3 blocks - the group order
; is EXPLICIT.  The pre-flight found NO PQ0E6E-class partial
; carrier for either segment - zero -zCSEG35C/-zCSEG44C tokens
; exist; the SEG27B.ASM stub bytes retire (SEG35C block lines
; 68-70, stub byte line 69; SEG44C block lines 125-127, stub
; byte line 126; empty SEGDEFs retained - the stub-byte
; retirement law; the SEG41C/SEG43C blocks in the same file are
; the in-file precedent).  The EXT27AV.ASM @Op44_2c2b$qnv trio
; (lines 377-379) retires name-matched, ATOMIC (the LINK-A
; provider; duplicate-public fatal otherwise); the EXT27A.ASM
; trio (lines 408-410) STAYS (LINK-B-ONLY, the W3A law).  See
; src2/target/w4e-manifest.md for the full choreography, the
; per-ord DD-flags note, census reconciliation, and the hub
; verdicts.
; BYTE SEGDEF (start 0x135f ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.

        .286

SEG35C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG35C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 07eh, 000h, 09ah ; 0x135f | st2@ (57,0x23f8) park @0x1360
        DB 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x136d | st3@ (55,0x0000) park @0x1378; st5@ (35,0x1329) park @0x1375; st2@ (35,0x0000) park @0x1372; st3@ (1,0x4106) park @0x136d
        DB 000h, 0c7h, 046h, 09ch, 006h, 000h, 066h, 06ah, 000h, 016h, 08dh, 046h, 0eeh, 050h ; 0x137b
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 06ah, 000h, 016h, 08dh, 046h ; 0x1389 | st3@ (34,0x0e42) park @0x138a
        DB 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c7h, 046h, 09ch, 00eh ; 0x1397 | st3@ (34,0x0e42) park @0x139a
        DB 000h, 01eh, 068h, 053h, 026h, 016h, 08dh, 046h, 0ceh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x13a5 | st3@ (34,0x0e42) park @0x13b0
        DB 000h, 083h, 0c4h, 008h, 089h, 056h, 08eh, 089h, 046h, 08ch, 0ffh, 076h, 08eh, 0ffh ; 0x13b3
        DB 076h, 08ch, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x13c1 | st3@ (34,0x1486) park @0x13c9
        DB 008h, 06ah, 002h, 016h, 08dh, 046h, 0ceh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x13cf | st3@ (34,0x0f3c) park @0x13d8
        DB 0c4h, 006h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 064h, 026h, 08bh, 047h, 008h, 026h ; 0x13dd
        DB 08bh, 057h, 006h, 083h, 0c2h, 02eh, 089h, 046h, 08ah, 089h, 056h, 088h, 0c4h, 05eh ; 0x13eb
        DB 088h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 016h, 08dh, 046h, 0deh, 050h ; 0x13f9
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 06ah, 000h, 016h, 08dh, 046h ; 0x1407 | st3@ (34,0x10a6) park @0x1408
        DB 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h ; 0x1415 | st3@ (34,0x105a) park @0x1418
        DB 026h, 08ah, 007h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 050h, 066h ; 0x1423 | st3@ (10,0x1294) park @0x1428
        DB 06ah, 000h, 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1431 | st3@ (34,0x105a) park @0x1439
        DB 008h, 08bh, 0d8h, 08eh, 0c2h, 058h, 026h, 088h, 007h, 016h, 08dh, 046h, 0deh, 050h ; 0x143f
        DB 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c7h ; 0x144d | st3@ (34,0x1486) park @0x1453
        DB 046h, 09ch, 016h, 000h, 01eh, 068h, 058h, 026h, 016h, 08dh, 046h, 0beh, 050h, 09ah ; 0x145b
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 086h, 089h, 046h, 084h, 0ffh ; 0x1469 | st3@ (34,0x0e42) park @0x1469
        DB 076h, 086h, 0ffh, 076h, 084h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x1477 | st3@ (34,0x1486) park @0x1482
        DB 000h, 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h, 0beh, 050h, 09ah, 0ffh, 0ffh ; 0x1485 | st3@ (34,0x0f3c) park @0x1491
        DB 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 09ch, 01eh, 000h, 01eh, 068h, 05bh, 026h ; 0x1493
        DB 016h, 08dh, 046h, 0aeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h ; 0x14a1 | st3@ (34,0x0e42) park @0x14a7
        DB 056h, 082h, 089h, 046h, 080h, 0ffh, 076h, 082h, 0ffh, 076h, 080h, 016h, 08dh, 046h ; 0x14af
        DB 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh ; 0x14bd | st3@ (34,0x1486) park @0x14c0
        DB 046h, 0aeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 09ch ; 0x14cb | st3@ (34,0x0f3c) park @0x14cf
        DB 026h, 000h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x14d9
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h ; 0x14e7 | st3@ (34,0x0fa8) park @0x14e7
        DB 046h, 09ch, 02eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0deh, 050h, 09ah ; 0x14f5
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h ; 0x1503 | st3@ (34,0x0f3c) park @0x1503
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 09ch, 026h, 000h, 083h ; 0x1511 | st3@ (34,0x0f3c) park @0x1512
        DB 046h, 0aah, 004h, 083h, 056h, 0ach, 000h, 08bh, 046h, 090h, 036h, 0a3h, 014h, 000h ; 0x151f
        DB 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x152d | st2@ (57,0x23f8) park @0x1537
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh ; 0x153b | st3@ (1,0x4106) park @0x1544
        DB 076h, 00ch, 0ffh, 076h, 00ah, 08bh, 046h, 006h, 005h, 054h, 000h, 0ffh, 076h, 008h ; 0x1549
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h ; 0x1557 | st3@ (18,0x00dd) park @0x1559
        DB 0fah, 066h, 083h, 07eh, 0fah, 0ffh, 074h, 040h, 06ah, 001h, 0ffh, 076h, 00ch, 0ffh ; 0x1565
        DB 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 08bh, 046h, 0fah ; 0x1573 | st3@ (12,0x1236) park @0x1576
        DB 066h, 089h, 046h, 0f6h, 066h, 0ffh, 076h, 0f6h, 08bh, 046h, 006h, 005h, 044h, 000h ; 0x1581
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h ; 0x158f | st3@ (24,0x0ec1) park @0x1594
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x159d | st3@ (12,0x0b27) park @0x15a4
        DB 0ebh, 010h, 06ah, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h ; 0x15ab | st3@ (12,0x1236) park @0x15b6
        DB 000h, 083h, 0c4h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x15b9 | st2@ (57,0x23f8) park @0x15c5
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h, 09ah, 0ffh, 0ffh, 000h ; 0x15c7 | st3@ (1,0x4106) park @0x15d2
        DB 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 08bh, 046h, 006h, 005h, 054h, 000h, 0ffh ; 0x15d5
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0fch ; 0x15e3 | st3@ (18,0x00dd) park @0x15e7
        DB 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 0ffh, 074h, 036h, 066h, 08bh, 046h, 0fah ; 0x15f1
        DB 066h, 089h, 046h, 0f6h, 066h, 0ffh, 076h, 0f6h, 08bh, 046h, 006h, 005h, 044h, 000h ; 0x15ff
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 0d8h ; 0x160d | st3@ (24,0x0ec1) park @0x1612
        DB 08eh, 0c2h, 026h, 0ffh, 077h, 004h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh ; 0x161b | st3@ (12,0x1217) park @0x1628
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0ebh, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x1629
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1637 | st3@ (12,0x091f) park @0x1638
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x1645 | st2@ (57,0x23f8) park @0x1647
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 08bh, 046h, 006h ; 0x1653 | st3@ (1,0x4106) park @0x1654
        DB 005h, 054h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1661 | st3@ (18,0x00dd) park @0x1669
        DB 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 0ffh, 074h, 036h ; 0x166f
        DB 066h, 08bh, 046h, 0fah, 066h, 089h, 046h, 0f6h, 066h, 0ffh, 076h, 0f6h, 08bh, 046h ; 0x167d
        DB 006h, 005h, 044h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x168b | st3@ (24,0x0ec1) park @0x1694
        DB 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 0ffh, 077h, 006h, 0ffh, 076h, 00ch, 0ffh ; 0x1699
        DB 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0ebh, 00eh, 0ffh, 076h ; 0x16a7 | st3@ (12,0x0ad1) park @0x16aa
        DB 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08dh, 066h ; 0x16b5 | st3@ (12,0x09b8) park @0x16ba
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x16c3 | st2@ (57,0x23f8) park @0x16c9
        DB 0d8h, 0b8h, 008h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x16d1 | st3@ (1,0x4106) park @0x16d6
        DB 00ah, 08bh, 046h, 006h, 005h, 054h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x16df | st3@ (18,0x00dd) park @0x16eb
        DB 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh ; 0x16ed
        DB 0fah, 0ffh, 074h, 036h, 066h, 08bh, 046h, 0fah, 066h, 089h, 046h, 0f6h, 066h, 0ffh ; 0x16fb
        DB 076h, 0f6h, 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x1709 | st3@ (24,0x0ec1) park @0x1716
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 0ffh, 077h, 008h ; 0x1717
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x1725 | st3@ (12,0x0a2e) park @0x172c
        DB 0ebh, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1733 | st3@ (12,0x0942) park @0x173c
        DB 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1741

SEG35C  ENDS
        END
