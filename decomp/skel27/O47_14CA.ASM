; O47_14CA.ASM - MAIN16.DLL ord-47 cell [0x14ca,0x1838) (878 B of 8698; seg 47 gid 0x1170, fn [0x14ca,0x14ef) + fn [0x14ef,0x152b) + fn [0x154f,0x1626) + fn [0x164a,0x1838) + run [0x152b,0x154f) + run [0x1626,0x164a)).
; Segment md5 8446d580863f8479a3a6f84490b25b5d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 30: st2 x8, st3 x16, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG47C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG47C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x14ca even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG47C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG47C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x14ca | st3@ (1,0x4106) park @0x14d7; st2@ (57,0x2c8c) park @0x14cb
        DB 0ffh, 000h, 000h, 0ffh, 036h, 08eh, 02ch, 0ffh, 036h, 08ch, 02ch, 090h, 00eh, 0e8h ; 0x14d8
        DB 007h, 000h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x14e6 | st2@ (57,0x2c8c) park @0x14f0
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 068h, 0ffh ; 0x14f4 | st2@ (47,0x0000) park @0x1501; st3@ (1,0x4106) park @0x14fc
        DB 0ffh, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 06ah, 006h, 06ah, 001h ; 0x1502 | st5@ (47,0x1876) park @0x150a; st2@ (47,0x0000) park @0x1507; st5@ (47,0x154f) park @0x1504
        DB 08bh, 046h, 006h, 005h, 01ah, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 008h, 0ffh ; 0x1510
        DB 076h, 006h, 00eh, 0e8h, 031h, 0feh, 083h, 0c4h, 014h, 01fh, 05dh, 04dh, 0cbh, 0ffh ; 0x151e | st3@ (47,0x213e) park @0x152b
        DB 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x152c
        DB 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h ; 0x153a
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x1548 | st2@ (57,0x2c8c) park @0x1550; st5@ (47,0x152b) park @0x154d
        DB 01eh, 08eh, 0d8h, 0b8h, 022h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 0b8h, 0ffh ; 0x1556 | st2@ (47,0x0000) park @0x1563; st3@ (1,0x4106) park @0x155d
        DB 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 033h, 0f6h, 0e9h, 09eh, 000h ; 0x1564 | st3@ (55,0x0000) park @0x1569; st5@ (47,0x1539) park @0x1566
        DB 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 01eh, 08ch, 02ch, 003h, 0d8h, 026h, 08bh, 087h ; 0x1572
        DB 09eh, 000h, 026h, 00bh, 087h, 0a0h, 000h, 074h, 075h, 08bh, 0c6h, 0c1h, 0e0h, 002h ; 0x1580
        DB 0c4h, 01eh, 08ch, 02ch, 003h, 0d8h, 026h, 08bh, 087h, 0a0h, 000h, 026h, 08bh, 097h ; 0x158e
        DB 09eh, 000h, 089h, 046h, 0fch, 089h, 056h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h ; 0x159c
        DB 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x15aa | st3@ (55,0x030b) park @0x15b4
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h ; 0x15b8
        DB 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh ; 0x15c6
        DB 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h ; 0x15d4
        DB 000h, 0ebh, 000h, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 01eh, 08ch, 02ch, 003h, 0d8h ; 0x15e2
        DB 026h, 0c7h, 087h, 0a0h, 000h, 000h, 000h, 026h, 0c7h, 087h, 09eh, 000h, 000h, 000h ; 0x15f0
        DB 056h, 0ffh, 036h, 08eh, 02ch, 0ffh, 036h, 08ch, 02ch, 090h, 00eh, 0e8h, 03eh, 000h ; 0x15fe
        DB 083h, 0c4h, 006h, 046h, 083h, 0feh, 006h, 00fh, 08ch, 05bh, 0ffh, 08bh, 046h, 0dch ; 0x160c
        DB 036h, 0a3h, 014h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh ; 0x161a | st3@ (47,0x213e) park @0x1626
        DB 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1628
        DB 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h ; 0x1636
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x1644 | st2@ (57,0x2c8c) park @0x164b; st5@ (47,0x1626) park @0x1648
        DB 08eh, 0d8h, 0b8h, 042h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h, 08bh, 07eh ; 0x1652 | st3@ (1,0x4106) park @0x1658
        DB 00ah, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 057h, 0ffh ; 0x1660 | st3@ (55,0x0000) park @0x1668; st5@ (47,0x1634) park @0x1665; st2@ (47,0x0000) park @0x1662
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0c0h, 001h, 083h, 0c4h, 006h, 089h ; 0x166e
        DB 046h, 0dah, 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 066h, 026h ; 0x167c
        DB 08bh, 087h, 0d2h, 000h, 066h, 089h, 046h, 0d6h, 08bh, 0dfh, 0c1h, 0e3h, 002h, 08bh ; 0x168a
        DB 087h, 0aeh, 02ch, 08bh, 097h, 0ach, 02ch, 089h, 046h, 0d4h, 089h, 056h, 0d2h, 083h ; 0x1698
        DB 07eh, 0dah, 0ffh, 00fh, 084h, 08ah, 000h, 06ah, 000h, 0ffh, 076h, 0dah, 09ah, 0ffh ; 0x16a6 | st3@ (48,0x105f) park @0x16b3
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0c2h, 089h, 046h, 0c0h, 066h, 06ah ; 0x16b4
        DB 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh ; 0x16c2 | st3@ (42,0x1db5) park @0x16cf
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0beh, 089h, 046h, 0bch, 0c6h, 046h ; 0x16d0
        DB 0d1h, 001h, 0c4h, 05eh, 0bch, 026h, 0c4h, 05fh, 064h, 026h, 08bh, 047h, 004h, 03bh ; 0x16de
        DB 046h, 0dah, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0d0h ; 0x16ec
        DB 0c4h, 05eh, 0c0h, 026h, 08bh, 047h, 008h, 06bh, 0c0h, 00ah, 005h, 003h, 000h, 066h ; 0x16fa
        DB 098h, 066h, 089h, 046h, 0c4h, 0c4h, 05eh, 0c0h, 026h, 08bh, 047h, 008h, 06bh, 0c0h ; 0x1708
        DB 00ah, 005h, 002h, 000h, 066h, 098h, 066h, 089h, 046h, 0cch, 0c4h, 05eh, 0c0h, 026h ; 0x1716
        DB 08bh, 047h, 008h, 06bh, 0c0h, 00ah, 005h, 003h, 000h, 066h, 098h, 066h, 089h, 046h ; 0x1724
        DB 0c8h, 0ebh, 022h, 0ebh, 020h, 0c6h, 046h, 0d1h, 000h, 0c6h, 046h, 0d0h, 000h, 066h ; 0x1732
        DB 0c7h, 046h, 0c4h, 005h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0cch, 005h, 000h, 000h ; 0x1740
        DB 000h, 066h, 0c7h, 046h, 0c8h, 006h, 000h, 000h, 000h, 06ah, 015h, 09ah, 0ffh, 0ffh ; 0x174e | st3@ (1,0x402a) park @0x175a
        DB 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h ; 0x175c
        DB 03fh, 0c7h, 046h, 0e8h, 00eh, 000h, 0ffh, 076h, 0d4h, 0ffh, 076h, 0d2h, 0ffh, 076h ; 0x176a
        DB 0c4h, 0ffh, 076h, 0c8h, 0ffh, 076h, 0cch, 066h, 0ffh, 076h, 0d6h, 0c4h, 05eh, 006h ; 0x1778
        DB 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x1786
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 016h, 066h, 036h, 083h, 02eh, 010h, 000h ; 0x1794 | st3@ (13,0x0186) park @0x1795
        DB 003h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah ; 0x17a2
        DB 08bh, 0dfh, 0c1h, 0e3h, 002h, 0c4h, 076h, 006h, 003h, 0f3h, 026h, 089h, 094h, 0a0h ; 0x17b0
        DB 000h, 026h, 089h, 084h, 09eh, 000h, 080h, 07eh, 0d1h, 000h, 074h, 020h, 08ah, 046h ; 0x17be
        DB 0d0h, 050h, 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0ffh ; 0x17cc
        DB 0b7h, 0a0h, 000h, 026h, 0ffh, 0b7h, 09eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x17da | st3@ (13,0x0563) park @0x17e3
        DB 0c4h, 006h, 08ah, 046h, 0d1h, 050h, 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h ; 0x17e8
        DB 003h, 0d8h, 026h, 0ffh, 0b7h, 0a0h, 000h, 026h, 0ffh, 0b7h, 09eh, 000h, 09ah, 0ffh ; 0x17f6 | st3@ (13,0x034b) park @0x1803
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 001h, 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h ; 0x1804
        DB 05eh, 006h, 003h, 0d8h, 026h, 0ffh, 0b7h, 0a0h, 000h, 026h, 0ffh, 0b7h, 09eh, 000h ; 0x1812
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 046h, 0dch, 036h, 0a3h, 014h ; 0x1820 | st3@ (13,0x0315) park @0x1821
        DB 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x182e

SEG47C  ENDS
        END
