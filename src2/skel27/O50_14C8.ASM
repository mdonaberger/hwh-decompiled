; O50_14C8.ASM - MAIN16.DLL ord-50 cell [0x14c8,0x1941) (1145 B of 9128; seg 50 gid 0x1188, 7 fns [0x14c8..0x1941] + 0 inter-fn runs).
; Segment md5 35eedf7f54f01520dca4ac134fb05eaa. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 41: st2 x7, st3 x34; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op50_ rows in any
; skel27 cell; the landed inbound demand is 27
; records from 8 LANDED sources (by-st st3 27;
; distinct target offsets 20; top 0x0e6e x4, 0x1388 x3, 0x0c38 x2, 0x1419 x2) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O50_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes; lane WireW4 owns
; the wire files): TASM /ml /t; the SEG29C block then the SEG50C
; block as the wave-W4C group AFTER the wave-W4B group (uniform
; cost-rank order: ord 29 rank 24, then ord 50 rank 38; after the
; W1/W2/W3A/W3B/W3C/W3D/W3E/W4A/W4B groups - all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ in
; S27CUT-A.RSP); LINK A ONLY; SEG27B.ASM's SEG29C stub byte
; retires (empty SEGDEF retained - the stub-byte retirement law)
; and PQ0E6E.OBJ retires from the link-A RSP TAIL (its 5,011-B
; -zCSEG50C partial landing is absorbed by the O50 cells).  See
; src2/target/w4c-manifest.md for the full choreography, the
; per-ord DD-flags note, census reconciliation, and the hub
; verdicts.
; WORD SEGDEF (start 0x14c8 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4c, org run 20261024-0705, lane W4c.

        .286

        PUBLIC  @Op50_1657$qnv
        PUBLIC  @O50_1657$qusususus
SEG50C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG50C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x14c8 | st3@ (1,0x4106) park @0x14d5; st2@ (57,0x2e8c) park @0x14c9
        DB 0ffh, 000h, 000h, 056h, 08bh, 076h, 00eh, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h ; 0x14d6
        DB 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 074h, 01bh, 01eh, 068h, 077h, 030h, 09ah ; 0x14e4
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h ; 0x14f2 | st3@ (29,0x1963) park @0x14f2
        DB 003h, 0d8h, 026h, 0c7h, 047h, 034h, 000h, 000h, 056h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x1500
        DB 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h, 09ah, 0ffh ; 0x150e | st3@ (4,0x1274) park @0x151b
        DB 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h ; 0x151c
        DB 0dah, 026h, 001h, 047h, 034h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h ; 0x152a
        DB 026h, 083h, 07fh, 034h, 000h, 075h, 00ch, 01eh, 068h, 0a4h, 030h, 09ah, 0ffh, 0ffh ; 0x1538 | st3@ (29,0x1963) park @0x1544
        DB 000h, 000h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x1546 | st2@ (57,0x2e8c) park @0x1551
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 012h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1554 | st3@ (1,0x4106) park @0x155e
        DB 056h, 057h, 08bh, 07eh, 00eh, 0c4h, 05eh, 00ah, 066h, 026h, 083h, 07fh, 004h, 000h ; 0x1562
        DB 077h, 00ch, 01eh, 068h, 0c1h, 030h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x1570 | st3@ (29,0x1a6d) park @0x1577
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh ; 0x157e | st3@ (40,0x0cad) park @0x158a
        DB 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 00ah ; 0x158c
        DB 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0f6h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x159a
        DB 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0f4h, 089h, 046h ; 0x15a8 | st3@ (12,0x07c7) park @0x15aa
        DB 0f2h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x15b6 | st3@ (49,0x0ffc) park @0x15be
        DB 004h, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 015h ; 0x15c4
        DB 089h, 046h, 0ech, 0ffh, 076h, 0ech, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 0ffh, 076h ; 0x15d2
        DB 0f8h, 0ffh, 076h, 0f6h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 024h, 003h, 083h ; 0x15e0
        DB 0c4h, 00ah, 08bh, 0f0h, 01eh, 068h, 00ah, 031h, 056h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x15ee | st3@ (29,0x1a98) park @0x15f8
        DB 083h, 0c4h, 006h, 0ffh, 076h, 0ech, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 0c4h, 01eh ; 0x15fc
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 028h, 003h, 083h, 0c4h, 006h, 08bh, 0f0h, 01eh, 068h ; 0x160a
        DB 02ah, 031h, 056h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 0c7h, 003h ; 0x1618 | st3@ (29,0x1a98) park @0x161c
        DB 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h, 034h, 001h, 000h, 08bh, 0c7h ; 0x1626
        DB 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 075h, 00ch ; 0x1634
        DB 01eh, 068h, 03dh, 031h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05fh, 05eh ; 0x1642 | st3@ (29,0x1963) park @0x1647
        DB      08Dh, 066h, 0FEh, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x1650
@Op50_1657$qnv:
@O50_1657$qusususus:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh  ; 0x1657 | 0x1657 | 0x1650 | st2@ (57,0x2e8c) park @0x1658
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ch ; 0x165e | st3@ (1,0x4106) park @0x1664
        DB 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h ; 0x166c
        DB 074h, 01bh, 01eh, 068h, 05ah, 031h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x167a | st3@ (29,0x1963) park @0x1681
        DB 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h, 034h, 000h ; 0x1688
        DB 000h, 056h, 08ah, 046h, 00ah, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ah, 026h ; 0x1696
        DB 0ffh, 077h, 028h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 0d6h, 003h ; 0x16a4 | st3@ (29,0x10ec) park @0x16a8
        DB 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h, 034h, 056h, 08ah, 046h, 00ah ; 0x16b2
        DB 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 032h, 026h, 0ffh, 077h, 030h, 09ah, 0ffh ; 0x16c0 | st3@ (54,0x0ab9) park @0x16cd
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h ; 0x16ce
        DB 0dah, 026h, 001h, 047h, 034h, 056h, 08ah, 046h, 00ah, 050h, 0c4h, 05eh, 006h, 026h ; 0x16dc
        DB 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x16ea | st3@ (4,0x196a) park @0x16f2
        DB 008h, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h, 034h ; 0x16f8
        DB 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h ; 0x1706
        DB 075h, 00ch, 01eh, 068h, 087h, 031h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x1714 | st3@ (29,0x1963) park @0x171b
        DB 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1722 | st2@ (57,0x2e8c) park @0x1728
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ch, 08bh, 0c6h ; 0x1730 | st3@ (1,0x4106) park @0x1734
        DB 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 074h, 01bh ; 0x173e
        DB 01eh, 068h, 0a4h, 031h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 0c6h ; 0x174c | st3@ (29,0x1963) park @0x1751
        DB 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h, 034h, 000h, 000h, 056h ; 0x175a
        DB 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01eh, 026h, 0ffh, 077h, 01ch ; 0x1768
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh ; 0x1776 | st3@ (37,0x189b) park @0x1777
        DB 006h, 003h, 0dah, 026h, 001h, 047h, 034h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h ; 0x1784
        DB 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 075h, 00ch, 01eh, 068h, 0d1h, 031h, 09ah ; 0x1792
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x17a0 | st2@ (57,0x2e8c) park @0x17ad; st3@ (29,0x1963) park @0x17a0
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x17ae | st3@ (1,0x4106) park @0x17b9
        DB 000h, 056h, 08bh, 076h, 00ch, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h ; 0x17bc
        DB 026h, 083h, 07fh, 034h, 000h, 074h, 01bh, 01eh, 068h, 0eeh, 031h, 09ah, 0ffh, 0ffh ; 0x17ca | st3@ (29,0x1963) park @0x17d6
        DB 000h, 000h, 083h, 0c4h, 004h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h ; 0x17d8
        DB 026h, 0c7h, 047h, 034h, 000h, 000h, 056h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h ; 0x17e6
        DB 0ffh, 077h, 01eh, 026h, 0ffh, 077h, 01ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x17f4 | st3@ (37,0x194d) park @0x17fc
        DB 008h, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h, 034h ; 0x1802
        DB 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h ; 0x1810
        DB 075h, 00ch, 01eh, 068h, 01bh, 032h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x181e | st3@ (29,0x1963) park @0x1825
        DB 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x182c | st2@ (57,0x2e8c) park @0x1832
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00eh, 08bh, 0c6h ; 0x183a | st3@ (1,0x4106) park @0x183e
        DB 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 074h, 01bh ; 0x1848
        DB 01eh, 068h, 038h, 032h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 0c6h ; 0x1856 | st3@ (29,0x1963) park @0x185b
        DB 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h, 034h, 000h, 000h, 056h ; 0x1864
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 032h, 026h ; 0x1872
        DB 0ffh, 077h, 030h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 08bh, 0d6h, 003h ; 0x1880 | st3@ (54,0x0a20) park @0x1884
        DB 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h, 034h, 08bh, 0c6h, 003h, 0c0h ; 0x188e
        DB 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 075h, 00ch, 01eh, 068h ; 0x189c
        DB 065h, 032h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh ; 0x18aa | st3@ (29,0x1963) park @0x18ad
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x18b8 | st2@ (57,0x2e8c) park @0x18ba
        DB 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00eh, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh ; 0x18c6 | st3@ (1,0x4106) park @0x18c6
        DB 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 074h, 01bh, 01eh, 068h, 082h, 032h ; 0x18d4
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh ; 0x18e2 | st3@ (29,0x1963) park @0x18e3
        DB 006h, 003h, 0d8h, 026h, 0c7h, 047h, 034h, 000h, 000h, 056h, 0ffh, 076h, 00ch, 0ffh ; 0x18f0
        DB 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01eh, 026h, 0ffh, 077h, 01ch, 09ah ; 0x18fe
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h ; 0x190c | st3@ (37,0x19c6) park @0x190c
        DB 003h, 0dah, 026h, 001h, 047h, 034h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h ; 0x191a
        DB 0d8h, 026h, 083h, 07fh, 034h, 000h, 075h, 00ch, 01eh, 068h, 0afh, 032h, 09ah, 0ffh ; 0x1928 | st3@ (29,0x1963) park @0x1935
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x1936

SEG50C  ENDS
        END
