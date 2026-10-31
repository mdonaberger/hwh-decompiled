; O30_136F.ASM - MAIN16.DLL ord-30 cell [0x136f,0x1629) (698 B of 7351; seg 30 gid 0x10e8, fn [0x13d5,0x14fa) + fn [0x1542,0x1629) + head run [0x136f,0x13d5) + run [0x14fa,0x1542) - BYTE at the odd seam).
; Segment md5 573da7af315231748d5fd070225afaed. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 40: st2 x4, st2+add x2, st3 x25, st5 x9; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG30C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG30C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x136f ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG30C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG30C

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x136f | st3@ (4,0x2908) park @0x1379; st3@ (4,0x2908) park @0x136f
        DB 004h, 000h, 0deh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0ceh, 0ffh ; 0x137d | st3@ (4,0x2908) park @0x1383
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0beh, 0ffh, 000h, 000h, 000h, 000h ; 0x138b | st3@ (4,0x2908) park @0x138d
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h ; 0x1399 | st3@ (4,0x294a) park @0x139b
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h ; 0x13a7 | st3@ (4,0x294a) park @0x13a9
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0a0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x13b5
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 010h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h ; 0x13c3 | st5@ (30,0x139b) park @0x13cb; st5@ (30,0x136f) park @0x13c3
        DB 010h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x13d1 | st2@ (57,0x20e0) park @0x13d6; st5@ (30,0x13a9) park @0x13d3
        DB 0b8h, 062h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh ; 0x13df | st5@ (30,0x13b7) park @0x13eb; st2@ (30,0x0f4e) park @0x13e8; st3@ (1,0x4106) park @0x13e3
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 048h, 09ah, 0ffh ; 0x13ed | st3@ (30,0x1c73) park @0x13fa; st3@ (55,0x0000) park @0x13ee
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 09eh, 089h, 046h, 09ch, 0c7h, 046h ; 0x13fb
        DB 0ach, 006h, 000h, 08bh, 046h, 00ah, 005h, 02ch, 000h, 0ffh, 076h, 00ch, 050h, 016h ; 0x1409
        DB 08bh, 046h, 09ch, 005h, 00eh, 000h, 0ffh, 076h, 09eh, 050h, 016h, 01eh, 068h, 0e0h ; 0x1417
        DB 020h, 016h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 044h, 005h, 019h, 000h, 026h, 0ffh ; 0x1425
        DB 077h, 046h, 050h, 08bh, 046h, 00ah, 005h, 01ch, 000h, 0ffh, 076h, 00ch, 050h, 016h ; 0x1433
        DB 08dh, 046h, 0eeh, 050h, 00eh, 0e8h, 04dh, 0fbh, 083h, 0c4h, 00ch, 08dh, 046h, 0eeh ; 0x1441
        DB 050h, 016h, 08dh, 046h, 0deh, 050h, 00eh, 0e8h, 0ceh, 0fch, 083h, 0c4h, 00ch, 08dh ; 0x144f
        DB 046h, 0deh, 050h, 016h, 08dh, 046h, 0ceh, 050h, 00eh, 0e8h, 02dh, 0fbh, 083h, 0c4h ; 0x145d
        DB 00ch, 08dh, 046h, 0ceh, 050h, 016h, 08dh, 046h, 0beh, 050h, 00eh, 0e8h, 01dh, 0fbh ; 0x146b
        DB 083h, 0c4h, 00ch, 06ah, 002h, 016h, 08dh, 046h, 0ceh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x1479 | st3@ (34,0x0f3c) park @0x1484
        DB 000h, 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh ; 0x1487 | st3@ (34,0x0f3c) park @0x1493
        DB 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh ; 0x1495 | st3@ (34,0x0f3c) park @0x14a2
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0ach, 00eh, 000h, 016h, 08dh, 046h ; 0x14a3
        DB 0beh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x14b1 | st3@ (34,0x0fa8) park @0x14ba
        DB 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0ach, 016h, 000h, 052h ; 0x14bf
        DB 050h, 06ah, 002h, 016h, 08dh, 046h, 0beh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x14cd | st3@ (34,0x0f3c) park @0x14d6
        DB 0c4h, 006h, 0c7h, 046h, 0ach, 00eh, 000h, 083h, 046h, 0bah, 004h, 083h, 056h, 0bch ; 0x14db
        DB 000h, 08bh, 046h, 0a0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh ; 0x14e9
        DB 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h ; 0x14f7 | st3@ (4,0x2908) park @0x14fa
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h ; 0x1505 | st3@ (4,0x294a) park @0x1508
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h ; 0x1513 | st3@ (4,0x294a) park @0x1516
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h ; 0x1521
        DB 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h ; 0x152f | st5@ (30,0x1508) park @0x1538; st5@ (30,0x14fa) park @0x1530
        DB 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x153d | st2@ (57,0x20e0) park @0x1543; st5@ (30,0x1516) park @0x1540
        DB 0d8h, 0b8h, 0b2h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh ; 0x154b | st5@ (30,0x1524) park @0x1558; st2@ (30,0x0f4e) park @0x1555; st3@ (1,0x4106) park @0x1550
        DB 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 048h, 0c4h ; 0x1559 | st3@ (55,0x0000) park @0x155b
        DB 05eh, 00ah, 026h, 0c4h, 05fh, 044h, 026h, 0ffh, 077h, 015h, 06ah, 002h, 01eh, 068h ; 0x1567
        DB 0e8h, 020h, 016h, 08dh, 086h, 04ch, 0ffh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1575 | st3@ (1,0x2bdf) park @0x157e
        DB 0c4h, 00eh, 089h, 046h, 0ceh, 083h, 07eh, 0ceh, 0ffh, 075h, 032h, 066h, 06ah, 000h ; 0x1583
        DB 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah ; 0x1591 | st5@ (8,0x1bf3) park @0x159b; st2@ (8,0x1bf3) park @0x1598
        DB 000h, 016h, 08dh, 046h, 0cch, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x159f | st3@ (54,0x0f2e) park @0x15a6
        DB 08dh, 046h, 0cch, 016h, 050h, 068h, 000h, 000h, 068h, 0bfh, 01bh, 09ah, 0ffh, 0ffh ; 0x15ad | st3@ (55,0x18c9) park @0x15b9; st2@ (8,0x1bbf) park @0x15b3
        DB 000h, 000h, 083h, 0c4h, 01ah, 0c7h, 046h, 0dch, 006h, 000h, 016h, 08dh, 086h, 04ch ; 0x15bb
        DB 0ffh, 050h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x15c9 | st3@ (34,0x0e42) park @0x15d1
        DB 008h, 0c7h, 046h, 0dch, 00eh, 000h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 076h, 008h ; 0x15d7
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 056h, 008h ; 0x15e5 | st3@ (34,0x0fa8) park @0x15e9
        DB 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh ; 0x15f3
        DB 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch ; 0x1601 | st3@ (34,0x0f3c) park @0x1605
        DB 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h ; 0x160f
        DB 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x161d

SEG30C  ENDS
        END
