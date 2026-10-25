; O17_145A.ASM - MAIN16.DLL ord-17 cell [0x145a,0x23d6) (3964 B of 10040; seg 17 gid 0x1080, run [0x145a,0x23d6)).
; Segment md5 7be16c8d3e812eb33d21622076f3683b. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 115: st3 x115; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op17_ rows in any
; skel27 cell; the landed inbound demand is 4
; records from 2 LANDED sources (by-st st2 3 / st3 1;
; distinct target offsets 2; top 0x26b0 x3, 0x0c51 x1) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O17_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; the
; SEG17C block then the SEG11C block as the wave-W4B group AFTER
; the wave-W4A group (uniform cost-rank order: ord 17 rank 39,
; then ord 11 rank 41; after the W1/W2/W3A/W3B/W3C/W3D/W3E/W4A
; groups - all between the wave-W1B block at O54_0EA8.OBJ+ and
; T50TRIO.OBJ in S27CUT-A.RSP); LINK A ONLY; SEG27A.ASM's
; SEG17C/SEG11C stub bytes retire (empty SEGDEFs retained - the
; stub-byte retirement law).  See src2/target/w4b-manifest.md for
; the full choreography, census reconciliation, and the hub
; verdicts.
; WORD SEGDEF (start 0x145a even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

SEG17C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG17C

        DB 0bfh, 0c7h, 066h, 089h, 046h, 0c2h, 066h, 0ffh, 076h, 0c2h, 0ffh, 076h, 014h, 0ffh ; 0x145a
        DB 076h, 012h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 09ah, 0ffh ; 0x1468 | st3@ (12,0x06dc) park @0x1475; st3@ (24,0x0ec1) park @0x146b
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0c8h, 089h, 046h, 0c6h, 0c4h, 05eh ; 0x1476
        DB 0c6h, 026h, 08bh, 047h, 03eh, 089h, 046h, 0c0h, 066h, 00fh, 0bfh, 0c7h, 066h, 089h ; 0x1484
        DB 046h, 0bah, 066h, 0ffh, 076h, 0bah, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 09ah, 0ffh ; 0x1492 | st3@ (24,0x0ec1) park @0x149f
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0b8h, 089h, 046h, 0b6h, 0c4h, 05eh ; 0x14a0
        DB 0b6h, 026h, 08bh, 047h, 017h, 06bh, 0c0h, 00ah, 089h, 046h, 0beh, 01eh, 068h, 0e6h ; 0x14ae
        DB 008h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x14bc | st3@ (33,0x1aeb) park @0x14c4
        DB 008h, 00ah, 0c0h, 075h, 02ch, 01eh, 068h, 0e9h, 008h, 0ffh, 076h, 010h, 0ffh, 076h ; 0x14ca
        DB 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 016h, 01eh ; 0x14d8 | st3@ (33,0x1aeb) park @0x14da
        DB 068h, 0efh, 008h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x14e6 | st3@ (33,0x1aeb) park @0x14f0
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 032h, 08bh, 046h, 0e6h, 03dh, 001h, 000h, 074h ; 0x14f4
        DB 007h, 03dh, 002h, 000h, 074h, 008h, 0ebh, 00ch, 01eh, 068h, 0f5h, 008h, 0ebh, 00ah ; 0x1502
        DB 01eh, 068h, 0f8h, 008h, 0ebh, 004h, 01eh, 068h, 0fch, 008h, 0ffh, 076h, 00ch, 0ffh ; 0x1510
        DB 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ebh, 000h, 0e9h, 0b3h ; 0x151e | st3@ (34,0x10a6) park @0x1521
        DB 00dh, 01eh, 068h, 0ffh, 008h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh ; 0x152c | st3@ (33,0x1aeb) park @0x1538
        DB 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 02ch, 01eh, 068h, 003h, 009h, 0ffh ; 0x153a
        DB 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah ; 0x1548 | st3@ (33,0x1aeb) park @0x154e
        DB 0c0h, 075h, 016h, 01eh, 068h, 00ah, 009h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah ; 0x1556
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 032h, 08bh, 046h, 0e6h ; 0x1564 | st3@ (33,0x1aeb) park @0x1564
        DB 03dh, 001h, 000h, 074h, 007h, 03dh, 002h, 000h, 074h, 008h, 0ebh, 00ch, 01eh, 068h ; 0x1572
        DB 011h, 009h, 0ebh, 00ah, 01eh, 068h, 015h, 009h, 0ebh, 004h, 01eh, 068h, 019h, 009h ; 0x1580
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x158e | st3@ (34,0x10a6) park @0x1595
        DB 0ebh, 000h, 0e9h, 03fh, 00dh, 01eh, 068h, 01dh, 009h, 0ffh, 076h, 010h, 0ffh, 076h ; 0x159c
        DB 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 02ch, 01eh ; 0x15aa | st3@ (33,0x1aeb) park @0x15ac
        DB 068h, 021h, 009h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x15b8 | st3@ (33,0x1aeb) park @0x15c2
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 016h, 01eh, 068h, 028h, 009h, 0ffh, 076h, 010h ; 0x15c6
        DB 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h ; 0x15d4 | st3@ (33,0x1aeb) park @0x15d8
        DB 032h, 08bh, 046h, 0e6h, 03dh, 001h, 000h, 074h, 007h, 03dh, 002h, 000h, 074h, 008h ; 0x15e2
        DB 0ebh, 00ch, 01eh, 068h, 02fh, 009h, 0ebh, 00ah, 01eh, 068h, 033h, 009h, 0ebh, 004h ; 0x15f0
        DB 01eh, 068h, 037h, 009h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h ; 0x15fe | st3@ (34,0x10a6) park @0x1609
        DB 000h, 083h, 0c4h, 008h, 0ebh, 000h, 0e9h, 0cbh, 00ch, 01eh, 068h, 03ah, 009h, 0ffh ; 0x160c
        DB 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah ; 0x161a | st3@ (33,0x1aeb) park @0x1620
        DB 0c0h, 075h, 016h, 01eh, 068h, 040h, 009h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah ; 0x1628
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 022h, 0c4h, 05eh, 0eah ; 0x1636 | st3@ (33,0x1aeb) park @0x1636
        DB 026h, 08bh, 047h, 008h, 026h, 08bh, 057h, 006h, 083h, 0c2h, 00eh, 089h, 046h, 0b4h ; 0x1644
        DB 089h, 056h, 0b2h, 0c4h, 05eh, 0b2h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h ; 0x1652
        DB 0e9h, 06fh, 00ch, 01eh, 068h, 048h, 009h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah ; 0x1660
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 03dh, 066h, 00fh, 0bfh ; 0x166e | st3@ (33,0x1aeb) park @0x166e
        DB 0c7h, 066h, 089h, 046h, 0aeh, 066h, 0ffh, 076h, 0aeh, 0ffh, 076h, 014h, 0ffh, 076h ; 0x167c
        DB 012h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0ach, 089h, 046h ; 0x168a | st3@ (24,0x0ec1) park @0x168c
        DB 0aah, 08bh, 046h, 0ach, 08bh, 056h, 0aah, 083h, 0c2h, 019h, 089h, 046h, 0a8h, 089h ; 0x1698
        DB 056h, 0a6h, 0c4h, 05eh, 0a6h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0e9h ; 0x16a6
        DB 01ch, 00ch, 01eh, 068h, 04dh, 009h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh ; 0x16b4 | st3@ (33,0x1aeb) park @0x16c1
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 022h, 0ffh, 076h, 0d2h, 0ffh ; 0x16c2
        DB 076h, 0d0h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0a4h, 089h ; 0x16d0 | st3@ (33,0x0b98) park @0x16d3
        DB 046h, 0a2h, 0c4h, 05eh, 0a2h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0e9h ; 0x16de
        DB 0e4h, 00bh, 01eh, 068h, 057h, 009h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh ; 0x16ec | st3@ (33,0x1aeb) park @0x16f9
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 016h, 01eh, 068h, 067h, 009h ; 0x16fa
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x1708 | st3@ (33,0x1aeb) park @0x170f
        DB 00ah, 0c0h, 074h, 022h, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 09ah, 0ffh, 0ffh, 000h ; 0x1716 | st3@ (33,0x0bb6) park @0x1721
        DB 000h, 083h, 0c4h, 004h, 089h, 056h, 0a0h, 089h, 046h, 09eh, 0c4h, 05eh, 09eh, 026h ; 0x1724
        DB 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0e9h, 096h, 00bh, 01eh, 068h, 077h, 009h ; 0x1732
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x1740 | st3@ (33,0x1aeb) park @0x1747
        DB 00ah, 0c0h, 074h, 022h, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 09ah, 0ffh, 0ffh, 000h ; 0x174e | st3@ (33,0x0bd4) park @0x1759
        DB 000h, 083h, 0c4h, 004h, 089h, 056h, 09ch, 089h, 046h, 09ah, 0c4h, 05eh, 09ah, 026h ; 0x175c
        DB 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0e9h, 05eh, 00bh, 01eh, 068h, 081h, 009h ; 0x176a
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x1778 | st3@ (33,0x1aeb) park @0x177f
        DB 00ah, 0c0h, 075h, 016h, 01eh, 068h, 08ah, 009h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x1786
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 02eh, 08bh, 046h ; 0x1794 | st3@ (33,0x1aeb) park @0x1795
        DB 0cah, 06bh, 0c0h, 00ah, 005h, 0e9h, 003h, 089h, 046h, 0f8h, 08bh, 046h, 008h, 08bh ; 0x17a2
        DB 056h, 006h, 083h, 0c2h, 018h, 089h, 046h, 0f4h, 089h, 056h, 0f2h, 08bh, 046h, 008h ; 0x17b0
        DB 08bh, 056h, 006h, 081h, 0c2h, 01ch, 001h, 089h, 046h, 0f0h, 089h, 056h, 0eeh, 0e9h ; 0x17be
        DB 012h, 00bh, 01eh, 068h, 096h, 009h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh ; 0x17cc | st3@ (33,0x1aeb) park @0x17d9
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 02ch, 01eh, 068h, 0a2h, 009h ; 0x17da
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x17e8 | st3@ (33,0x1aeb) park @0x17ef
        DB 00ah, 0c0h, 075h, 016h, 01eh, 068h, 0b1h, 009h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x17f6
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 02eh, 08bh, 046h ; 0x1804 | st3@ (33,0x1aeb) park @0x1805
        DB 0cah, 06bh, 0c0h, 00ah, 005h, 0eah, 003h, 089h, 046h, 0f8h, 08bh, 046h, 008h, 08bh ; 0x1812
        DB 056h, 006h, 083h, 0c2h, 018h, 089h, 046h, 0f4h, 089h, 056h, 0f2h, 08bh, 046h, 008h ; 0x1820
        DB 08bh, 056h, 006h, 081h, 0c2h, 01ch, 001h, 089h, 046h, 0f0h, 089h, 056h, 0eeh, 0e9h ; 0x182e
        DB 0a2h, 00ah, 01eh, 068h, 0c0h, 009h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh ; 0x183c | st3@ (33,0x1aeb) park @0x1849
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 06eh, 01eh, 068h, 0d3h, 009h ; 0x184a
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x1858 | st3@ (33,0x1aeb) park @0x185f
        DB 00ah, 0c0h, 075h, 058h, 01eh, 068h, 0e6h, 009h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x1866
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 042h, 01eh, 068h ; 0x1874 | st3@ (33,0x1aeb) park @0x1875
        DB 0f1h, 009h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1882 | st3@ (33,0x1aeb) park @0x188b
        DB 0c4h, 008h, 00ah, 0c0h, 075h, 02ch, 01eh, 068h, 002h, 00ah, 0ffh, 076h, 010h, 0ffh ; 0x1890
        DB 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 016h ; 0x189e | st3@ (33,0x1aeb) park @0x18a1
        DB 01eh, 068h, 013h, 00ah, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h ; 0x18ac | st3@ (33,0x1aeb) park @0x18b7
        DB 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 02eh, 08bh, 046h, 0cah, 06bh, 0c0h, 00ah ; 0x18ba
        DB 005h, 0ebh, 003h, 089h, 046h, 0f8h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h ; 0x18c8
        DB 02ch, 089h, 046h, 0f4h, 089h, 056h, 0f2h, 08bh, 046h, 008h, 08bh, 056h, 006h, 081h ; 0x18d6
        DB 0c2h, 030h, 001h, 089h, 046h, 0f0h, 089h, 056h, 0eeh, 0e9h, 0f0h, 009h, 01eh, 068h ; 0x18e4
        DB 01ch, 00ah, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x18f2 | st3@ (33,0x1aeb) park @0x18fb
        DB 0c4h, 008h, 00ah, 0c0h, 075h, 042h, 01eh, 068h, 02dh, 00ah, 0ffh, 076h, 010h, 0ffh ; 0x1900
        DB 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 02ch ; 0x190e | st3@ (33,0x1aeb) park @0x1911
        DB 01eh, 068h, 03eh, 00ah, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h ; 0x191c | st3@ (33,0x1aeb) park @0x1927
        DB 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 016h, 01eh, 068h, 04dh, 00ah, 0ffh, 076h ; 0x192a
        DB 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h ; 0x1938 | st3@ (33,0x1aeb) park @0x193d
        DB 074h, 02eh, 08bh, 046h, 0cah, 06bh, 0c0h, 00ah, 005h, 0ech, 003h, 089h, 046h, 0f8h ; 0x1946
        DB 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 02ch, 089h, 046h, 0f4h, 089h, 056h ; 0x1954
        DB 0f2h, 08bh, 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h, 030h, 001h, 089h, 046h, 0f0h ; 0x1962
        DB 089h, 056h, 0eeh, 0e9h, 06ah, 009h, 01eh, 068h, 05ch, 00ah, 0ffh, 076h, 010h, 0ffh ; 0x1970
        DB 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 022h ; 0x197e | st3@ (33,0x1aeb) park @0x1981
        DB 0ffh, 076h, 0c8h, 0ffh, 076h, 0c6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x198c | st3@ (18,0x1e42) park @0x1993
        DB 089h, 056h, 098h, 089h, 046h, 096h, 0c4h, 05eh, 096h, 026h, 0ffh, 077h, 00ah, 026h ; 0x199a
        DB 0ffh, 077h, 008h, 0e9h, 024h, 009h, 01eh, 068h, 067h, 00ah, 0ffh, 076h, 010h, 0ffh ; 0x19a8
        DB 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 016h ; 0x19b6 | st3@ (33,0x1aeb) park @0x19b9
        DB 01eh, 068h, 078h, 00ah, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h ; 0x19c4 | st3@ (33,0x1aeb) park @0x19cf
        DB 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 022h, 0ffh, 076h, 0c8h, 0ffh, 076h, 0c6h ; 0x19d2
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 094h, 089h, 046h, 092h ; 0x19e0 | st3@ (18,0x1e24) park @0x19e1
        DB 0c4h, 05eh, 092h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0e9h, 0d6h, 008h ; 0x19ee
        DB 01eh, 068h, 089h, 00ah, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h ; 0x19fc | st3@ (33,0x1aeb) park @0x1a07
        DB 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 022h, 0ffh, 076h, 0c8h, 0ffh, 076h, 0c6h ; 0x1a0a
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 090h, 089h, 046h, 08eh ; 0x1a18 | st3@ (18,0x1e06) park @0x1a19
        DB 0c4h, 05eh, 08eh, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0e9h, 09eh, 008h ; 0x1a26
        DB 01eh, 068h, 094h, 00ah, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h ; 0x1a34 | st3@ (33,0x1aeb) park @0x1a3f
        DB 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 016h, 01eh, 068h, 09eh, 00ah, 0ffh, 076h ; 0x1a42
        DB 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h ; 0x1a50 | st3@ (33,0x1aeb) park @0x1a55
        DB 074h, 02eh, 08bh, 046h, 0c0h, 06bh, 0c0h, 00ah, 005h, 0d1h, 007h, 089h, 046h, 0f8h ; 0x1a5e
        DB 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 040h, 089h, 046h, 0f4h, 089h, 056h ; 0x1a6c
        DB 0f2h, 08bh, 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h, 044h, 001h, 089h, 046h, 0f0h ; 0x1a7a
        DB 089h, 056h, 0eeh, 0e9h, 052h, 008h, 01eh, 068h, 0abh, 00ah, 0ffh, 076h, 010h, 0ffh ; 0x1a88
        DB 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 02ch ; 0x1a96 | st3@ (33,0x1aeb) park @0x1a99
        DB 01eh, 068h, 0b8h, 00ah, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h ; 0x1aa4 | st3@ (33,0x1aeb) park @0x1aaf
        DB 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 016h, 01eh, 068h, 0c8h, 00ah, 0ffh, 076h ; 0x1ab2
        DB 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h ; 0x1ac0 | st3@ (33,0x1aeb) park @0x1ac5
        DB 074h, 02eh, 08bh, 046h, 0c0h, 06bh, 0c0h, 00ah, 005h, 0d2h, 007h, 089h, 046h, 0f8h ; 0x1ace
        DB 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 040h, 089h, 046h, 0f4h, 089h, 056h ; 0x1adc
        DB 0f2h, 08bh, 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h, 044h, 001h, 089h, 046h, 0f0h ; 0x1aea
        DB 089h, 056h, 0eeh, 0e9h, 0e2h, 007h, 01eh, 068h, 0d8h, 00ah, 0ffh, 076h, 010h, 0ffh ; 0x1af8
        DB 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 06eh ; 0x1b06 | st3@ (33,0x1aeb) park @0x1b09
        DB 01eh, 068h, 0ech, 00ah, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h ; 0x1b14 | st3@ (33,0x1aeb) park @0x1b1f
        DB 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 058h, 01eh, 068h, 000h, 00bh, 0ffh, 076h ; 0x1b22
        DB 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h ; 0x1b30 | st3@ (33,0x1aeb) park @0x1b35
        DB 075h, 042h, 01eh, 068h, 00ch, 00bh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh ; 0x1b3e | st3@ (33,0x1aeb) park @0x1b4b
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 02ch, 01eh, 068h, 01eh, 00bh ; 0x1b4c
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x1b5a | st3@ (33,0x1aeb) park @0x1b61
        DB 00ah, 0c0h, 075h, 016h, 01eh, 068h, 030h, 00bh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x1b68
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 00bh, 08bh, 046h ; 0x1b76 | st3@ (33,0x1aeb) park @0x1b77
        DB 0c0h, 06bh, 0c0h, 00ah, 005h, 0d3h, 007h, 0ebh, 061h, 01eh, 068h, 03ah, 00bh, 0ffh ; 0x1b84
        DB 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah ; 0x1b92 | st3@ (33,0x1aeb) park @0x1b98
        DB 0c0h, 075h, 042h, 01eh, 068h, 04ch, 00bh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah ; 0x1ba0
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 02ch, 01eh, 068h, 05eh ; 0x1bae | st3@ (33,0x1aeb) park @0x1bae
        DB 00bh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1bbc | st3@ (33,0x1aeb) park @0x1bc4
        DB 008h, 00ah, 0c0h, 075h, 016h, 01eh, 068h, 06eh, 00bh, 0ffh, 076h, 010h, 0ffh, 076h ; 0x1bca
        DB 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 02eh, 08bh ; 0x1bd8 | st3@ (33,0x1aeb) park @0x1bda
        DB 046h, 0c0h, 06bh, 0c0h, 00ah, 005h, 0d4h, 007h, 089h, 046h, 0f8h, 08bh, 046h, 008h ; 0x1be6
        DB 08bh, 056h, 006h, 083h, 0c2h, 054h, 089h, 046h, 0f4h, 089h, 056h, 0f2h, 08bh, 046h ; 0x1bf4
        DB 008h, 08bh, 056h, 006h, 081h, 0c2h, 058h, 001h, 089h, 046h, 0f0h, 089h, 056h, 0eeh ; 0x1c02
        DB 0e9h, 0cdh, 006h, 01eh, 068h, 07eh, 00bh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah ; 0x1c10
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 01dh, 08bh, 046h, 0dch ; 0x1c1e | st3@ (33,0x1aeb) park @0x1c1e
        DB 08bh, 056h, 0dah, 083h, 0c2h, 00eh, 089h, 046h, 08ch, 089h, 056h, 08ah, 0c4h, 05eh ; 0x1c2c
        DB 08ah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0e9h, 08ch, 006h, 01eh, 068h ; 0x1c3a
        DB 083h, 00bh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1c48 | st3@ (33,0x1aeb) park @0x1c51
        DB 0c4h, 008h, 00ah, 0c0h, 074h, 02eh, 08bh, 046h, 0d4h, 06bh, 0c0h, 00ah, 005h, 0b9h ; 0x1c56
        DB 00bh, 089h, 046h, 0f8h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 068h, 089h ; 0x1c64
        DB 046h, 0f4h, 089h, 056h, 0f2h, 08bh, 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h, 06ch ; 0x1c72
        DB 001h, 089h, 046h, 0f0h, 089h, 056h, 0eeh, 0e9h, 056h, 006h, 01eh, 068h, 08ah, 00bh ; 0x1c80
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x1c8e | st3@ (33,0x1aeb) park @0x1c95
        DB 00ah, 0c0h, 074h, 02eh, 08bh, 046h, 0d4h, 06bh, 0c0h, 00ah, 005h, 0bah, 00bh, 089h ; 0x1c9c
        DB 046h, 0f8h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 07ch, 089h, 046h, 0f4h ; 0x1caa
        DB 089h, 056h, 0f2h, 08bh, 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h, 080h, 001h, 089h ; 0x1cb8
        DB 046h, 0f0h, 089h, 056h, 0eeh, 0e9h, 012h, 006h, 01eh, 068h, 09ch, 00bh, 0ffh, 076h ; 0x1cc6
        DB 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h ; 0x1cd4 | st3@ (33,0x1aeb) park @0x1cd9
        DB 074h, 02fh, 08bh, 046h, 0d4h, 06bh, 0c0h, 00ah, 005h, 0bbh, 00bh, 089h, 046h, 0f8h ; 0x1ce2
        DB 08bh, 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h, 090h, 000h, 089h, 046h, 0f4h, 089h ; 0x1cf0
        DB 056h, 0f2h, 08bh, 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h, 094h, 001h, 089h, 046h ; 0x1cfe
        DB 0f0h, 089h, 056h, 0eeh, 0e9h, 0cdh, 005h, 01eh, 068h, 0ach, 00bh, 0ffh, 076h, 010h ; 0x1d0c
        DB 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h ; 0x1d1a | st3@ (33,0x1aeb) park @0x1d1e
        DB 02fh, 08bh, 046h, 0d4h, 06bh, 0c0h, 00ah, 005h, 0bch, 00bh, 089h, 046h, 0f8h, 08bh ; 0x1d28
        DB 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h, 0a4h, 000h, 089h, 046h, 0f4h, 089h, 056h ; 0x1d36
        DB 0f2h, 08bh, 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h, 0a8h, 001h, 089h, 046h, 0f0h ; 0x1d44
        DB 089h, 056h, 0eeh, 0e9h, 088h, 005h, 01eh, 068h, 0bfh, 00bh, 0ffh, 076h, 010h, 0ffh ; 0x1d52
        DB 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 02fh ; 0x1d60 | st3@ (33,0x1aeb) park @0x1d63
        DB 08bh, 046h, 0d4h, 06bh, 0c0h, 00ah, 005h, 0bdh, 00bh, 089h, 046h, 0f8h, 08bh, 046h ; 0x1d6e
        DB 008h, 08bh, 056h, 006h, 081h, 0c2h, 0b8h, 000h, 089h, 046h, 0f4h, 089h, 056h, 0f2h ; 0x1d7c
        DB 08bh, 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h, 0bch, 001h, 089h, 046h, 0f0h, 089h ; 0x1d8a
        DB 056h, 0eeh, 0e9h, 043h, 005h, 01eh, 068h, 0d0h, 00bh, 0ffh, 076h, 010h, 0ffh, 076h ; 0x1d98
        DB 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 042h, 01eh ; 0x1da6 | st3@ (33,0x1aeb) park @0x1da8
        DB 068h, 0dch, 00bh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1db4 | st3@ (33,0x1aeb) park @0x1dbe
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 02ch, 01eh, 068h, 0ebh, 00bh, 0ffh, 076h, 010h ; 0x1dc2
        DB 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h ; 0x1dd0 | st3@ (33,0x1aeb) park @0x1dd4
        DB 016h, 01eh, 068h, 0f5h, 00bh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh ; 0x1dde | st3@ (33,0x1aeb) park @0x1dea
        DB 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 02ch, 08bh, 046h, 0e8h, 005h, 0a1h ; 0x1dec
        DB 00fh, 089h, 046h, 0f8h, 08bh, 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h, 0cch, 000h ; 0x1dfa
        DB 089h, 046h, 0f4h, 089h, 056h, 0f2h, 08bh, 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h ; 0x1e08
        DB 0d0h, 001h, 089h, 046h, 0f0h, 089h, 056h, 0eeh, 0e9h, 0bfh, 004h, 01eh, 068h, 002h ; 0x1e16
        DB 00ch, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1e24 | st3@ (33,0x1aeb) park @0x1e2c
        DB 008h, 00ah, 0c0h, 00fh, 085h, 09ch, 000h, 01eh, 068h, 011h, 00ch, 0ffh, 076h, 010h ; 0x1e32
        DB 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 00fh ; 0x1e40 | st3@ (33,0x1aeb) park @0x1e44
        DB 085h, 084h, 000h, 01eh, 068h, 023h, 00ch, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah ; 0x1e4e
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 06eh, 01eh, 068h, 030h ; 0x1e5c | st3@ (33,0x1aeb) park @0x1e5c
        DB 00ch, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1e6a | st3@ (33,0x1aeb) park @0x1e72
        DB 008h, 00ah, 0c0h, 075h, 058h, 01eh, 068h, 040h, 00ch, 0ffh, 076h, 010h, 0ffh, 076h ; 0x1e78
        DB 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 042h, 01eh ; 0x1e86 | st3@ (33,0x1aeb) park @0x1e88
        DB 068h, 04fh, 00ch, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1e94 | st3@ (33,0x1aeb) park @0x1e9e
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 02ch, 01eh, 068h, 061h, 00ch, 0ffh, 076h, 010h ; 0x1ea2
        DB 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h ; 0x1eb0 | st3@ (33,0x1aeb) park @0x1eb4
        DB 016h, 01eh, 068h, 06eh, 00ch, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh ; 0x1ebe | st3@ (33,0x1aeb) park @0x1eca
        DB 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 02ch, 08bh, 046h, 0e8h, 005h, 0a2h ; 0x1ecc
        DB 00fh, 089h, 046h, 0f8h, 08bh, 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h, 0cch, 000h ; 0x1eda
        DB 089h, 046h, 0f4h, 089h, 056h, 0f2h, 08bh, 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h ; 0x1ee8
        DB 0d0h, 001h, 089h, 046h, 0f0h, 089h, 056h, 0eeh, 0e9h, 0dfh, 003h, 01eh, 068h, 07eh ; 0x1ef6
        DB 00ch, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1f04 | st3@ (33,0x1aeb) park @0x1f0c
        DB 008h, 00ah, 0c0h, 075h, 06eh, 01eh, 068h, 094h, 00ch, 0ffh, 076h, 010h, 0ffh, 076h ; 0x1f12
        DB 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 058h, 01eh ; 0x1f20 | st3@ (33,0x1aeb) park @0x1f22
        DB 068h, 0aah, 00ch, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1f2e | st3@ (33,0x1aeb) park @0x1f38
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 042h, 01eh, 068h, 0b8h, 00ch, 0ffh, 076h, 010h ; 0x1f3c
        DB 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h ; 0x1f4a | st3@ (33,0x1aeb) park @0x1f4e
        DB 02ch, 01eh, 068h, 0cch, 00ch, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh ; 0x1f58 | st3@ (33,0x1aeb) park @0x1f64
        DB 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 016h, 01eh, 068h, 0e0h, 00ch, 0ffh ; 0x1f66
        DB 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah ; 0x1f74 | st3@ (33,0x1aeb) park @0x1f7a
        DB 0c0h, 074h, 02ch, 08bh, 046h, 0e8h, 005h, 0a3h, 00fh, 089h, 046h, 0f8h, 08bh, 046h ; 0x1f82
        DB 008h, 08bh, 056h, 006h, 081h, 0c2h, 0e0h, 000h, 089h, 046h, 0f4h, 089h, 056h, 0f2h ; 0x1f90
        DB 08bh, 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h, 0e4h, 001h, 089h, 046h, 0f0h, 089h ; 0x1f9e
        DB 056h, 0eeh, 0e9h, 02fh, 003h, 01eh, 068h, 0ech, 00ch, 0ffh, 076h, 010h, 0ffh, 076h ; 0x1fac
        DB 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 016h, 01eh ; 0x1fba | st3@ (33,0x1aeb) park @0x1fbc
        DB 068h, 000h, 00dh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1fc8 | st3@ (33,0x1aeb) park @0x1fd2
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 02ch, 08bh, 046h, 0e8h, 005h, 0a4h, 00fh, 089h ; 0x1fd6
        DB 046h, 0f8h, 08bh, 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h, 0e0h, 000h, 089h, 046h ; 0x1fe4
        DB 0f4h, 089h, 056h, 0f2h, 08bh, 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h, 0e4h, 001h ; 0x1ff2
        DB 089h, 046h, 0f0h, 089h, 056h, 0eeh, 0e9h, 0d7h, 002h, 01eh, 068h, 012h, 00dh, 0ffh ; 0x2000
        DB 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah ; 0x200e | st3@ (33,0x1aeb) park @0x2014
        DB 0c0h, 075h, 042h, 01eh, 068h, 023h, 00dh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah ; 0x201c
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 02ch, 01eh, 068h, 031h ; 0x202a | st3@ (33,0x1aeb) park @0x202a
        DB 00dh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x2038 | st3@ (33,0x1aeb) park @0x2040
        DB 008h, 00ah, 0c0h, 075h, 016h, 01eh, 068h, 03eh, 00dh, 0ffh, 076h, 010h, 0ffh, 076h ; 0x2046
        DB 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 02ch, 08bh ; 0x2054 | st3@ (33,0x1aeb) park @0x2056
        DB 046h, 0beh, 005h, 089h, 013h, 089h, 046h, 0f8h, 08bh, 046h, 008h, 08bh, 056h, 006h ; 0x2062
        DB 081h, 0c2h, 0cch, 000h, 089h, 046h, 0f4h, 089h, 056h, 0f2h, 08bh, 046h, 008h, 08bh ; 0x2070
        DB 056h, 006h, 081h, 0c2h, 0d0h, 001h, 089h, 046h, 0f0h, 089h, 056h, 0eeh, 0e9h, 053h ; 0x207e
        DB 002h, 01eh, 068h, 048h, 00dh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh ; 0x208c | st3@ (33,0x1aeb) park @0x2098
        DB 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 00fh, 085h, 09ch, 000h, 01eh, 068h, 05ch ; 0x209a
        DB 00dh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x20a8 | st3@ (33,0x1aeb) park @0x20b0
        DB 008h, 00ah, 0c0h, 00fh, 085h, 084h, 000h, 01eh, 068h, 06dh, 00dh, 0ffh, 076h, 010h ; 0x20b6
        DB 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h ; 0x20c4 | st3@ (33,0x1aeb) park @0x20c8
        DB 06eh, 01eh, 068h, 07dh, 00dh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh ; 0x20d2 | st3@ (33,0x1aeb) park @0x20de
        DB 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 058h, 01eh, 068h, 08ah, 00dh, 0ffh ; 0x20e0
        DB 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah ; 0x20ee | st3@ (33,0x1aeb) park @0x20f4
        DB 0c0h, 075h, 042h, 01eh, 068h, 09eh, 00dh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah ; 0x20fc
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 02ch, 01eh, 068h, 0afh ; 0x210a | st3@ (33,0x1aeb) park @0x210a
        DB 00dh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x2118 | st3@ (33,0x1aeb) park @0x2120
        DB 008h, 00ah, 0c0h, 075h, 016h, 01eh, 068h, 0bfh, 00dh, 0ffh, 076h, 010h, 0ffh, 076h ; 0x2126
        DB 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 02ch, 08bh ; 0x2134 | st3@ (33,0x1aeb) park @0x2136
        DB 046h, 0beh, 005h, 08ah, 013h, 089h, 046h, 0f8h, 08bh, 046h, 008h, 08bh, 056h, 006h ; 0x2142
        DB 081h, 0c2h, 0f4h, 000h, 089h, 046h, 0f4h, 089h, 056h, 0f2h, 08bh, 046h, 008h, 08bh ; 0x2150
        DB 056h, 006h, 081h, 0c2h, 0f8h, 001h, 089h, 046h, 0f0h, 089h, 056h, 0eeh, 0e9h, 073h ; 0x215e
        DB 001h, 01eh, 068h, 0cch, 00dh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh ; 0x216c | st3@ (33,0x1aeb) park @0x2178
        DB 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 00fh, 085h, 084h, 000h, 01eh, 068h, 0e2h ; 0x217a
        DB 00dh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x2188 | st3@ (33,0x1aeb) park @0x2190
        DB 008h, 00ah, 0c0h, 075h, 06eh, 01eh, 068h, 0fah, 00dh, 0ffh, 076h, 010h, 0ffh, 076h ; 0x2196
        DB 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 058h, 01eh ; 0x21a4 | st3@ (33,0x1aeb) park @0x21a6
        DB 068h, 012h, 00eh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x21b2 | st3@ (33,0x1aeb) park @0x21bc
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 042h, 01eh, 068h, 022h, 00eh, 0ffh, 076h, 010h ; 0x21c0
        DB 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h ; 0x21ce | st3@ (33,0x1aeb) park @0x21d2
        DB 02ch, 01eh, 068h, 036h, 00eh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh ; 0x21dc | st3@ (33,0x1aeb) park @0x21e8
        DB 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 016h, 01eh, 068h, 04ah, 00eh, 0ffh ; 0x21ea
        DB 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah ; 0x21f8 | st3@ (33,0x1aeb) park @0x21fe
        DB 0c0h, 074h, 02ch, 08bh, 046h, 0beh, 005h, 08bh, 013h, 089h, 046h, 0f8h, 08bh, 046h ; 0x2206
        DB 008h, 08bh, 056h, 006h, 081h, 0c2h, 008h, 001h, 089h, 046h, 0f4h, 089h, 056h, 0f2h ; 0x2214
        DB 08bh, 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h, 00ch, 002h, 089h, 046h, 0f0h, 089h ; 0x2222
        DB 056h, 0eeh, 0e9h, 0abh, 000h, 01eh, 068h, 056h, 00eh, 0ffh, 076h, 010h, 0ffh, 076h ; 0x2230
        DB 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 058h, 01eh ; 0x223e | st3@ (33,0x1aeb) park @0x2240
        DB 068h, 06ah, 00eh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x224c | st3@ (33,0x1aeb) park @0x2256
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 042h, 01eh, 068h, 080h, 00eh, 0ffh, 076h, 010h ; 0x225a
        DB 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h ; 0x2268 | st3@ (33,0x1aeb) park @0x226c
        DB 02ch, 01eh, 068h, 096h, 00eh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh ; 0x2276 | st3@ (33,0x1aeb) park @0x2282
        DB 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 016h, 01eh, 068h, 0a8h, 00eh, 0ffh ; 0x2284
        DB 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah ; 0x2292 | st3@ (33,0x1aeb) park @0x2298
        DB 0c0h, 074h, 02bh, 08bh, 046h, 0beh, 005h, 08ch, 013h, 089h, 046h, 0f8h, 08bh, 046h ; 0x22a0
        DB 008h, 08bh, 056h, 006h, 081h, 0c2h, 008h, 001h, 089h, 046h, 0f4h, 089h, 056h, 0f2h ; 0x22ae
        DB 08bh, 046h, 008h, 08bh, 056h, 006h, 081h, 0c2h, 00ch, 002h, 089h, 046h, 0f0h, 089h ; 0x22bc
        DB 056h, 0eeh, 0ebh, 012h, 01eh, 068h, 0bah, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x22ca
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 083h, 07eh, 0f8h, 000h, 00fh, 084h ; 0x22d8 | st3@ (34,0x10a6) park @0x22d9
        DB 0e5h, 000h, 080h, 07eh, 0f7h, 000h, 074h, 060h, 08bh, 0c7h, 003h, 0c0h, 0c4h, 05eh ; 0x22e6
        DB 0f2h, 003h, 0d8h, 026h, 083h, 03fh, 000h, 075h, 017h, 0ffh, 076h, 0f8h, 090h, 00eh ; 0x22f4
        DB 0e8h, 0a3h, 002h, 083h, 0c4h, 002h, 08bh, 0d7h, 003h, 0d2h, 0c4h, 05eh, 0f2h, 003h ; 0x2302
        DB 0dah, 026h, 089h, 007h, 068h, 000h, 001h, 016h, 08dh, 086h, 088h, 0feh, 050h, 08bh ; 0x2310
        DB 0c7h, 003h, 0c0h, 0c4h, 05eh, 0f2h, 003h, 0d8h, 026h, 0ffh, 037h, 0ffh, 076h, 0f8h ; 0x231e
        DB 090h, 00eh, 0e8h, 0b5h, 001h, 083h, 0c4h, 00ah, 08bh, 0c7h, 003h, 0c0h, 0c4h, 05eh ; 0x232c
        DB 0f2h, 003h, 0d8h, 026h, 08bh, 007h, 08bh, 0d7h, 003h, 0d2h, 0c4h, 05eh, 0eeh, 003h ; 0x233a
        DB 0dah, 026h, 089h, 007h, 0ebh, 06bh, 080h, 07eh, 0f6h, 000h, 074h, 031h, 0ffh, 076h ; 0x2348
        DB 0f8h, 090h, 00eh, 0e8h, 04ch, 002h, 083h, 0c4h, 002h, 089h, 046h, 088h, 0ffh, 076h ; 0x2356
        DB 0f8h, 090h, 00eh, 0e8h, 07bh, 002h, 083h, 0c4h, 002h, 03dh, 001h, 000h, 07eh, 011h ; 0x2364
        DB 08bh, 0c7h, 003h, 0c0h, 0c4h, 05eh, 0eeh, 003h, 0d8h, 026h, 08bh, 007h, 03bh, 046h ; 0x2372
        DB 088h, 074h, 0d1h, 0ebh, 00eh, 0ffh, 076h, 0f8h, 090h, 00eh, 0e8h, 01bh, 002h, 083h ; 0x2380
        DB 0c4h, 002h, 089h, 046h, 088h, 068h, 000h, 001h, 016h, 08dh, 086h, 088h, 0feh, 050h ; 0x238e
        DB 0ffh, 076h, 088h, 0ffh, 076h, 0f8h, 090h, 00eh, 0e8h, 03fh, 001h, 083h, 0c4h, 00ah ; 0x239c
        DB 08bh, 0c7h, 003h, 0c0h, 0c4h, 05eh, 0eeh, 003h, 0d8h, 08bh, 046h, 088h, 026h, 089h ; 0x23aa
        DB 007h, 016h, 08dh, 086h, 088h, 0feh, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah ; 0x23b8
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x23c6 | st3@ (34,0x10a6) park @0x23c6
        DB 04dh, 0cbh                                      ; 0x23d4

SEG17C  ENDS
        END
