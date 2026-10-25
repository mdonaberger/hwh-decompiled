; O8_1278.ASM - MAIN16.DLL ord-8 cell [0x1278,0x1550) (728 B of 9192; seg 8 gid 0x1038, fn [0x12aa,0x1550) + head run [0x1278,0x12aa)).
; Segment md5 3e49b65f8d6b0e534a71e5f2c45879f4. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 27: st2 x2, st2+add x2, st3 x19, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op8_ rows in any
; skel27 cell; the landed inbound demand is 197
; records from 27 LANDED sources (by-st st2 87 / st3 68 / st5 42;
; distinct target offsets 47; top 0x1a05 x50, 0x1bf3 x34, 0x19d1 x26, 0x1bbf x18) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O8_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; the
; SEG08C block then the SEG04C block as the wave-W4A group AFTER
; the wave-W3E group (uniform cost-rank order: ord 8 rank 42, then
; ord 4 rank 44; after the W1/W2/W3A/W3B/W3C/W3D/W3E groups - all
; between the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ in
; S27CUT-A.RSP); LINK A ONLY; SEG27A.ASM's SEG08C/SEG04C stub
; bytes retire (empty SEGDEFs retained - the stub-byte retirement
; law).  See src2/target/w4a-manifest.md for the full
; choreography, census reconciliation, and the hub verdicts.
; WORD SEGDEF (start 0x1278 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

SEG08C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG08C

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1278 | st3@ (8,0x1b7b) park @0x1278
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0d6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1286 | st3@ (8,0x1b7b) park @0x1286
        DB 000h, 000h, 000h, 000h, 0b8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x1294 | st5@ (8,0x1278) park @0x12a0
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x12a2 | st2@ (57,0x04e4) park @0x12ab; st5@ (8,0x1286) park @0x12a8
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 06ah, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh ; 0x12b0 | st2@ (8,0x0000) park @0x12bd; st3@ (1,0x4106) park @0x12b8
        DB 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 090h, 00eh, 0e8h, 0e9h, 006h ; 0x12be | st3@ (55,0x0000) park @0x12c3; st5@ (8,0x1294) park @0x12c0
        DB 089h, 056h, 0b6h, 089h, 046h, 0b4h, 08bh, 046h, 006h, 005h, 015h, 000h, 0ffh, 076h ; 0x12cc
        DB 008h, 050h, 01eh, 068h, 0f0h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00eh, 026h ; 0x12da
        DB 0ffh, 077h, 00ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 089h, 046h, 0b2h ; 0x12e8 | st3@ (1,0x2c65) park @0x12ec
        DB 083h, 07eh, 0b2h, 001h, 074h, 032h, 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah ; 0x12f6
        DB 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 016h, 08dh, 046h, 0b0h ; 0x1304 | st5@ (8,0x1a05) park @0x1309; st2@ (8,0x1a05) park @0x1306
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08dh, 046h, 0b0h, 016h, 050h ; 0x1312 | st3@ (54,0x0eeb) park @0x1314
        DB 068h, 000h, 000h, 068h, 0d1h, 019h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ah ; 0x1320 | st3@ (55,0x18c9) park @0x1327; st2@ (8,0x19d1) park @0x1321
        DB 066h, 0c7h, 046h, 0ach, 00bh, 000h, 000h, 000h, 0e9h, 0f9h, 001h, 066h, 0ffh, 076h ; 0x132e
        DB 0ach, 06ah, 03ch, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x133c
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 089h, 056h, 0aah, 089h, 046h, 0a8h, 0ebh ; 0x134a | st3@ (34,0x15e2) park @0x134a
        DB 03ah, 066h, 08bh, 046h, 0a8h, 066h, 040h, 066h, 050h, 06ah, 03ch, 08bh, 046h, 006h ; 0x1358
        DB 005h, 004h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1366 | st3@ (34,0x15e2) park @0x136e
        DB 00ah, 089h, 056h, 0a6h, 089h, 046h, 0a4h, 066h, 08bh, 046h, 0a8h, 066h, 040h, 066h ; 0x1374
        DB 03bh, 046h, 0a4h, 074h, 00ah, 066h, 08bh, 046h, 0a4h, 066h, 089h, 046h, 0a8h, 0ebh ; 0x1382
        DB 002h, 0ebh, 007h, 066h, 083h, 07eh, 0a8h, 0ffh, 075h, 0bfh, 066h, 083h, 07eh, 0a8h ; 0x1390
        DB 0ffh, 074h, 076h, 066h, 08bh, 046h, 0a8h, 066h, 040h, 066h, 050h, 06ah, 03eh, 08bh ; 0x139e
        DB 046h, 006h, 005h, 004h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x13ac | st3@ (34,0x15e2) park @0x13b6
        DB 083h, 0c4h, 00ah, 089h, 056h, 0a2h, 089h, 046h, 0a0h, 0ebh, 03ah, 066h, 08bh, 046h ; 0x13ba
        DB 0a0h, 066h, 040h, 066h, 050h, 06ah, 03eh, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh ; 0x13c8
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 089h, 056h, 09eh ; 0x13d6 | st3@ (34,0x15e2) park @0x13da
        DB 089h, 046h, 09ch, 066h, 08bh, 046h, 0a0h, 066h, 040h, 066h, 03bh, 046h, 09ch, 074h ; 0x13e4
        DB 00ah, 066h, 08bh, 046h, 09ch, 066h, 089h, 046h, 0a0h, 0ebh, 002h, 0ebh, 007h, 066h ; 0x13f2
        DB 083h, 07eh, 0a0h, 0ffh, 075h, 0bfh, 066h, 083h, 07eh, 0a0h, 0ffh, 075h, 008h, 066h ; 0x1400
        DB 0c7h, 046h, 0a8h, 0ffh, 0ffh, 0ffh, 0ffh, 0ebh, 008h, 066h, 0c7h, 046h, 0a0h, 0ffh ; 0x140e
        DB 0ffh, 0ffh, 0ffh, 066h, 083h, 07eh, 0a8h, 0ffh, 074h, 00ch, 066h, 08bh, 046h, 0a8h ; 0x141c
        DB 066h, 03bh, 046h, 0ach, 00fh, 086h, 0a6h, 000h, 066h, 083h, 07eh, 0a8h, 0ffh, 075h ; 0x142a
        DB 00ah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 008h, 0ebh, 004h, 066h, 08bh, 046h ; 0x1438
        DB 0a8h, 066h, 089h, 046h, 098h, 0c7h, 046h, 0c4h, 006h, 000h, 066h, 0ffh, 076h, 098h ; 0x1446
        DB 066h, 0ffh, 076h, 0ach, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh, 076h, 008h, 050h ; 0x1454
        DB 016h, 08dh, 046h, 0eah, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 08dh ; 0x1462 | st3@ (34,0x1d6a) park @0x1468
        DB 046h, 0eah, 016h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h ; 0x1470 | st3@ (33,0x1c24) park @0x1475
        DB 096h, 089h, 046h, 094h, 06ah, 002h, 016h, 08dh, 046h, 0eah, 050h, 09ah, 0ffh, 0ffh ; 0x147e | st3@ (33,0x136b) park @0x148a
        DB 000h, 000h, 083h, 0c4h, 006h, 0ffh, 076h, 096h, 0ffh, 076h, 094h, 09ah, 0ffh, 0ffh ; 0x148c | st3@ (10,0x12cd) park @0x1498
        DB 000h, 000h, 083h, 0c4h, 004h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h ; 0x149a
        DB 066h, 06ah, 0ffh, 066h, 06ah, 0ffh, 0ffh, 076h, 096h, 0ffh, 076h, 094h, 0ffh, 076h ; 0x14a8
        DB 0b6h, 0ffh, 076h, 0b4h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch, 0ffh, 076h ; 0x14b6 | st3@ (2,0x0d71) park @0x14bb
        DB 096h, 0ffh, 076h, 094h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 066h, 08bh ; 0x14c4 | st3@ (1,0x3f8a) park @0x14c9
        DB 046h, 098h, 066h, 089h, 046h, 0ach, 066h, 083h, 07eh, 0a8h, 0ffh, 074h, 053h, 0ffh ; 0x14d2
        DB 076h, 0b6h, 0ffh, 076h, 0b4h, 016h, 0c7h, 046h, 0c4h, 00eh, 000h, 066h, 0ffh, 076h ; 0x14e0
        DB 0a0h, 066h, 08bh, 046h, 0a4h, 066h, 040h, 066h, 050h, 08bh, 046h, 006h, 005h, 004h ; 0x14ee
        DB 000h, 0ffh, 076h, 008h, 050h, 016h, 08dh, 046h, 0d6h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x14fc | st3@ (34,0x1d6a) park @0x1507
        DB 000h, 083h, 0c4h, 010h, 08dh, 046h, 0d6h, 050h, 00eh, 0e8h, 07bh, 0f1h, 083h, 0c4h ; 0x150a
        DB 008h, 06ah, 002h, 016h, 08dh, 046h, 0d6h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1518 | st3@ (33,0x136b) park @0x1521
        DB 0c4h, 006h, 066h, 08bh, 046h, 09ch, 066h, 040h, 066h, 089h, 046h, 0ach, 0c4h, 05eh ; 0x1526
        DB 006h, 066h, 026h, 08bh, 047h, 008h, 066h, 03bh, 046h, 0ach, 00fh, 087h, 0f7h, 0fdh ; 0x1534
        DB 08bh, 046h, 0b8h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1542

SEG08C  ENDS
        END
