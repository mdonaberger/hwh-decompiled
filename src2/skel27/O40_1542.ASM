; O40_1542.ASM - MAIN16.DLL ord-40 cell [0x1542,0x1b6c) (1578 B of 9975; seg 40 gid 0x1138, run [0x1542,0x1b6c)).
; Segment md5 09a5f3af5d93dc450cddc5279a3bcbd5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 31: st3 x31; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op40_ rows in any
; skel27 cell; the landed inbound demand is 79
; records from 13 LANDED sources (by-st st2 12 / st3 67;
; distinct target offsets 30; top 0x0cad x21, 0x0c72 x5, 0x204a x4, 0x0cff x4) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O40_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes; lane WireW4c owns
; the wire files): TASM /ml /t; the SEG40C block then the SEG42C
; block as the wave-W4D group AFTER the wave-W4C group (uniform
; cost-rank order: ord 40 rank 43, then ord 42 rank 45; after the
; W1/W2/W3A/W3B/W3C/W3D/W3E/W4A/W4B/W4C groups - all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ in
; S27CUT-A.RSP); LINK A ONLY; SEG27B.ASM's SEG40C stub byte (lines
; 100-102) AND SEG42C stub byte (lines 111-113) retire (empty
; SEGDEFs retained - the stub-byte retirement law; the SEG41C/
; SEG43C blocks in the same file are the in-file precedent).  The
; pre-flight found NO PQ0E6E-class partial carrier for either
; segment - zero -zCSEG40C/-zCSEG42C tokens exist; nothing else
; to pull from any RSP tail.  See src2/target/w4d-manifest.md for
; the full choreography, the per-ord DD-flags note, census
; reconciliation, and the hub verdicts.
; WORD SEGDEF (start 0x1542 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

SEG40C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG40C

        DB 0cch, 0ffh, 076h, 0cah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h ; 0x1542 | st3@ (5,0x0b5b) park @0x154d
        DB 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h ; 0x1550
        DB 083h, 0f8h, 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h ; 0x155e
        DB 075h, 003h, 0ffh, 046h, 0f6h, 047h, 066h, 00fh, 0bfh, 0c7h, 0c4h, 05eh, 006h, 066h ; 0x156c
        DB 026h, 03bh, 047h, 00ch, 00fh, 082h, 077h, 0feh, 0e9h, 0d6h, 001h, 083h, 07eh, 0f8h ; 0x157a
        DB 000h, 00fh, 08eh, 0e7h, 000h, 0ffh, 076h, 0f8h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x1588
        DB 09fh, 05ch, 005h, 083h, 0c4h, 002h, 040h, 089h, 046h, 0fah, 033h, 0ffh, 033h, 0f6h ; 0x1596
        DB 0e9h, 087h, 000h, 0ebh, 001h, 046h, 06ah, 001h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h ; 0x15a4
        DB 046h, 0c6h, 066h, 0ffh, 076h, 0c6h, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h ; 0x15b2
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 090h, 00eh ; 0x15c0 | st3@ (24,0x0ec1) park @0x15c3
        DB 0e8h, 09bh, 005h, 083h, 0c4h, 006h, 00ah, 0c0h, 074h, 0d1h, 066h, 00fh, 0bfh, 0c6h ; 0x15ce
        DB 066h, 089h, 046h, 0c2h, 066h, 0ffh, 076h, 0c2h, 08bh, 046h, 006h, 005h, 008h, 000h ; 0x15dc
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h ; 0x15ea | st3@ (24,0x0ec1) park @0x15ef
        DB 0c0h, 089h, 046h, 0beh, 0ffh, 076h, 0c0h, 0ffh, 076h, 0beh, 0ffh, 076h, 00ch, 0ffh ; 0x15f8
        DB 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach ; 0x1606 | st3@ (5,0x0b5b) park @0x1609
        DB 0d0h, 010h, 083h, 0c4h, 008h, 066h, 083h, 0f8h, 0ffh, 074h, 005h, 0b8h, 001h, 000h ; 0x1614
        DB 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 00fh, 085h, 07dh, 0ffh, 047h, 046h, 03bh, 07eh ; 0x1622
        DB 0fah, 00fh, 08ch, 072h, 0ffh, 04eh, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0bah ; 0x1630
        DB 066h, 0ffh, 076h, 0bah, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h ; 0x163e
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0b8h, 089h, 046h, 0b6h ; 0x164c | st3@ (24,0x0ec1) park @0x164d
        DB 0ffh, 076h, 0b8h, 0ffh, 076h, 0b6h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh ; 0x165a | st3@ (5,0x095b) park @0x1667
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ffh, 04eh, 0f8h, 0e9h, 0e4h, 000h, 0ffh, 076h ; 0x1668
        DB 0f6h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 05ch, 005h, 083h, 0c4h, 002h, 040h ; 0x1676
        DB 089h, 046h, 0fah, 033h, 0ffh, 033h, 0f6h, 0e9h, 087h, 000h, 0ebh, 001h, 046h, 06ah ; 0x1684
        DB 000h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0b2h, 066h, 0ffh, 076h, 0b2h, 08bh ; 0x1692
        DB 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x16a0 | st3@ (24,0x0ec1) park @0x16aa
        DB 083h, 0c4h, 008h, 052h, 050h, 090h, 00eh, 0e8h, 0b4h, 004h, 083h, 0c4h, 006h, 00ah ; 0x16ae
        DB 0c0h, 074h, 0d1h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0aeh, 066h, 0ffh, 076h ; 0x16bc
        DB 0aeh, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x16ca | st3@ (24,0x0ec1) park @0x16d6
        DB 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0ach, 089h, 046h, 0aah, 0ffh, 076h, 0ach ; 0x16d8
        DB 0ffh, 076h, 0aah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x16e6 | st3@ (5,0x0b5b) park @0x16f0
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 083h ; 0x16f4
        DB 0f8h, 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 00fh ; 0x1702
        DB 085h, 07dh, 0ffh, 047h, 046h, 03bh, 07eh, 0fah, 00fh, 08ch, 072h, 0ffh, 04eh, 066h ; 0x1710
        DB 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0a6h, 066h, 0ffh, 076h, 0a6h, 08bh, 046h, 006h ; 0x171e
        DB 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x172c | st3@ (24,0x0ec1) park @0x1734
        DB 008h, 089h, 056h, 0a4h, 089h, 046h, 0a2h, 0ffh, 076h, 0a4h, 0ffh, 076h, 0a2h, 0ffh ; 0x173a
        DB 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ffh ; 0x1748 | st3@ (5,0x095b) park @0x174e
        DB 04eh, 0f6h, 0ffh, 046h, 0fch, 083h, 07eh, 0fch, 001h, 07fh, 00ah, 08bh, 046h, 0f8h ; 0x1756
        DB 003h, 046h, 0f6h, 00fh, 08fh, 01ah, 0feh, 0e9h, 0dch, 001h, 083h, 07eh, 0f6h, 000h ; 0x1764
        DB 00fh, 08eh, 0e7h, 000h, 0ffh, 076h, 0f6h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh ; 0x1772
        DB 05ch, 005h, 083h, 0c4h, 002h, 040h, 089h, 046h, 0fah, 033h, 0ffh, 033h, 0f6h, 0e9h ; 0x1780
        DB 087h, 000h, 0ebh, 001h, 046h, 06ah, 000h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h ; 0x178e
        DB 09eh, 066h, 0ffh, 076h, 09eh, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h ; 0x179c
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 090h, 00eh, 0e8h ; 0x17aa | st3@ (24,0x0ec1) park @0x17ac
        DB 0b2h, 003h, 083h, 0c4h, 006h, 00ah, 0c0h, 074h, 0d1h, 066h, 00fh, 0bfh, 0c6h, 066h ; 0x17b8
        DB 089h, 046h, 09ah, 066h, 0ffh, 076h, 09ah, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh ; 0x17c6
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 098h ; 0x17d4 | st3@ (24,0x0ec1) park @0x17d8
        DB 089h, 046h, 096h, 0ffh, 076h, 098h, 0ffh, 076h, 096h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x17e2
        DB 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h ; 0x17f0 | st3@ (5,0x0b5b) park @0x17f2
        DB 010h, 083h, 0c4h, 008h, 066h, 083h, 0f8h, 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh ; 0x17fe
        DB 002h, 033h, 0c0h, 00ah, 0c0h, 00fh, 085h, 07dh, 0ffh, 047h, 046h, 03bh, 07eh, 0fah ; 0x180c
        DB 00fh, 08ch, 072h, 0ffh, 04eh, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 092h, 066h ; 0x181a
        DB 0ffh, 076h, 092h, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x1828
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 090h, 089h, 046h, 08eh, 0ffh ; 0x1836 | st3@ (24,0x0ec1) park @0x1836
        DB 076h, 090h, 0ffh, 076h, 08eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh ; 0x1844 | st3@ (5,0x095b) park @0x1850
        DB 000h, 000h, 083h, 0c4h, 008h, 0ffh, 04eh, 0f6h, 0e9h, 0eah, 000h, 0ffh, 076h, 0f8h ; 0x1852
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 05ch, 005h, 083h, 0c4h, 002h, 040h, 089h ; 0x1860
        DB 046h, 0fah, 033h, 0ffh, 033h, 0f6h, 0e9h, 087h, 000h, 0ebh, 001h, 046h, 06ah, 001h ; 0x186e
        DB 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 08ah, 066h, 0ffh, 076h, 08ah, 08bh, 046h ; 0x187c
        DB 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x188a | st3@ (24,0x0ec1) park @0x1893
        DB 0c4h, 008h, 052h, 050h, 090h, 00eh, 0e8h, 0cbh, 002h, 083h, 0c4h, 006h, 00ah, 0c0h ; 0x1898
        DB 074h, 0d1h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 086h, 066h, 0ffh, 076h, 086h ; 0x18a6
        DB 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x18b4 | st3@ (24,0x0ec1) park @0x18bf
        DB 000h, 083h, 0c4h, 008h, 089h, 056h, 084h, 089h, 046h, 082h, 0ffh, 076h, 084h, 0ffh ; 0x18c2
        DB 076h, 082h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 066h ; 0x18d0 | st3@ (5,0x0b5b) park @0x18d9
        DB 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 083h, 0f8h ; 0x18de
        DB 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 00fh, 085h ; 0x18ec
        DB 07dh, 0ffh, 047h, 046h, 03bh, 07eh, 0fah, 00fh, 08ch, 072h, 0ffh, 04eh, 066h, 00fh ; 0x18fa
        DB 0bfh, 0c6h, 066h, 089h, 086h, 07eh, 0ffh, 066h, 0ffh, 0b6h, 07eh, 0ffh, 08bh, 046h ; 0x1908
        DB 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1916 | st3@ (24,0x0ec1) park @0x191f
        DB 0c4h, 008h, 089h, 096h, 07ch, 0ffh, 089h, 086h, 07ah, 0ffh, 0ffh, 0b6h, 07ch, 0ffh ; 0x1924
        DB 0ffh, 0b6h, 07ah, 0ffh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h ; 0x1932 | st3@ (5,0x095b) park @0x193d
        DB 000h, 083h, 0c4h, 008h, 0ffh, 04eh, 0f8h, 0ffh, 046h, 0fch, 083h, 07eh, 0fch, 002h ; 0x1940
        DB 075h, 00ah, 08bh, 046h, 0f8h, 003h, 046h, 0f6h, 00fh, 08fh, 014h, 0feh, 0e9h, 0f2h ; 0x194e
        DB 001h, 083h, 07eh, 0f8h, 000h, 00fh, 08eh, 0f5h, 000h, 0ffh, 076h, 0f8h, 0c4h, 01eh ; 0x195c
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 05ch, 005h, 083h, 0c4h, 002h, 040h, 089h, 046h, 0fah ; 0x196a
        DB 033h, 0ffh, 033h, 0f6h, 0e9h, 08fh, 000h, 0ebh, 001h, 046h, 06ah, 001h, 066h, 00fh ; 0x1978
        DB 0bfh, 0c6h, 066h, 089h, 086h, 076h, 0ffh, 066h, 0ffh, 0b6h, 076h, 0ffh, 08bh, 046h ; 0x1986
        DB 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1994 | st3@ (24,0x0ec1) park @0x199d
        DB 0c4h, 008h, 052h, 050h, 090h, 00eh, 0e8h, 0c1h, 001h, 083h, 0c4h, 006h, 00ah, 0c0h ; 0x19a2
        DB 074h, 0cfh, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 086h, 072h, 0ffh, 066h, 0ffh, 0b6h ; 0x19b0
        DB 072h, 0ffh, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x19be | st3@ (24,0x0ec1) park @0x19cb
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 096h, 070h, 0ffh, 089h, 086h, 06eh, 0ffh ; 0x19cc
        DB 0ffh, 0b6h, 070h, 0ffh, 0ffh, 0b6h, 06eh, 0ffh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x19da
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h ; 0x19e8 | st3@ (5,0x0b5b) park @0x19e9
        DB 083h, 0c4h, 008h, 066h, 083h, 0f8h, 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h ; 0x19f6
        DB 033h, 0c0h, 00ah, 0c0h, 00fh, 085h, 075h, 0ffh, 047h, 046h, 03bh, 07eh, 0fah, 00fh ; 0x1a04
        DB 08ch, 06ah, 0ffh, 04eh, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 086h, 06ah, 0ffh, 066h ; 0x1a12
        DB 0ffh, 0b6h, 06ah, 0ffh, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h ; 0x1a20
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 096h, 068h, 0ffh, 089h, 086h ; 0x1a2e | st3@ (24,0x0ec1) park @0x1a2f
        DB 066h, 0ffh, 0ffh, 0b6h, 068h, 0ffh, 0ffh, 0b6h, 066h, 0ffh, 0ffh, 076h, 00ch, 0ffh ; 0x1a3c
        DB 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ffh, 04eh, 0f8h, 0e9h ; 0x1a4a | st3@ (5,0x095b) park @0x1a4d
        DB 0f2h, 000h, 0ffh, 076h, 0f6h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 05ch, 005h ; 0x1a58
        DB 083h, 0c4h, 002h, 040h, 089h, 046h, 0fah, 033h, 0ffh, 033h, 0f6h, 0e9h, 08fh, 000h ; 0x1a66
        DB 0ebh, 001h, 046h, 06ah, 000h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 086h, 062h, 0ffh ; 0x1a74
        DB 066h, 0ffh, 0b6h, 062h, 0ffh, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h ; 0x1a82
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 090h, 00eh, 0e8h ; 0x1a90 | st3@ (24,0x0ec1) park @0x1a92
        DB 0cch, 000h, 083h, 0c4h, 006h, 00ah, 0c0h, 074h, 0cfh, 066h, 00fh, 0bfh, 0c6h, 066h ; 0x1a9e
        DB 089h, 086h, 05eh, 0ffh, 066h, 0ffh, 0b6h, 05eh, 0ffh, 08bh, 046h, 006h, 005h, 008h ; 0x1aac
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h ; 0x1aba | st3@ (24,0x0ec1) park @0x1ac0
        DB 096h, 05ch, 0ffh, 089h, 086h, 05ah, 0ffh, 0ffh, 0b6h, 05ch, 0ffh, 0ffh, 0b6h, 05ah ; 0x1ac8
        DB 0ffh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c1h ; 0x1ad6 | st3@ (5,0x0b5b) park @0x1ade
        DB 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 083h, 0f8h, 0ffh ; 0x1ae4
        DB 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 00fh, 085h, 075h ; 0x1af2
        DB 0ffh, 047h, 046h, 03bh, 07eh, 0fah, 00fh, 08ch, 06ah, 0ffh, 04eh, 066h, 00fh, 0bfh ; 0x1b00
        DB 0c6h, 066h, 089h, 086h, 056h, 0ffh, 066h, 0ffh, 0b6h, 056h, 0ffh, 08bh, 046h, 006h ; 0x1b0e
        DB 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1b1c | st3@ (24,0x0ec1) park @0x1b24
        DB 008h, 089h, 096h, 054h, 0ffh, 089h, 086h, 052h, 0ffh, 0ffh, 0b6h, 054h, 0ffh, 0ffh ; 0x1b2a
        DB 0b6h, 052h, 0ffh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1b38 | st3@ (5,0x095b) park @0x1b42
        DB 083h, 0c4h, 008h, 0ffh, 04eh, 0f6h, 0ffh, 046h, 0fch, 08bh, 046h, 0f8h, 003h, 046h ; 0x1b46
        DB 0f6h, 00fh, 08fh, 004h, 0feh, 08bh, 046h, 0fch, 048h, 0c4h, 05eh, 00eh, 026h, 089h ; 0x1b54
        DB 007h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1b62

SEG40C  ENDS
        END
