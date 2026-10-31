; O8_1610.ASM - MAIN16.DLL ord-8 cell [0x1610,0x190f) (767 B of 9192; seg 8 gid 0x1038, fn [0x1610,0x190f)).
; Segment md5 3e49b65f8d6b0e534a71e5f2c45879f4. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 28: st2 x2, st2+add x2, st3 x22, st5 x2; far-call sites 0.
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
; WORD SEGDEF (start 0x1610 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

SEG08C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG08C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 066h, 000h, 09ah ; 0x1610 | st2@ (57,0x04e4) park @0x1611
        DB 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x161e | st3@ (55,0x0000) park @0x1629; st5@ (8,0x15ea) park @0x1626; st2@ (8,0x0000) park @0x1623; st3@ (1,0x4106) park @0x161e
        DB 000h, 090h, 00eh, 0e8h, 083h, 003h, 089h, 056h, 0bah, 089h, 046h, 0b8h, 0c7h, 046h ; 0x162c
        DB 0c8h, 006h, 000h, 066h, 068h, 080h, 000h, 000h, 000h, 016h, 08dh, 046h, 0eeh, 050h ; 0x163a
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 08bh, 046h, 0f6h, 066h, 089h ; 0x1648 | st3@ (34,0x12cc) park @0x1649
        DB 046h, 0b4h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 015h, 01eh, 068h, 0feh, 004h, 0ffh ; 0x1656
        DB 076h, 0b6h, 0ffh, 076h, 0b4h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 089h ; 0x1664 | st3@ (1,0x2bdf) park @0x166a
        DB 046h, 0b2h, 083h, 07eh, 0b2h, 0ffh, 075h, 032h, 066h, 06ah, 000h, 06ah, 000h, 06ah ; 0x1672
        DB 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 016h, 08dh ; 0x1680 | st5@ (8,0x1bf3) park @0x1687; st2@ (8,0x1bf3) park @0x1684
        DB 046h, 0b0h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08dh, 046h, 0b0h ; 0x168e | st3@ (54,0x0f2e) park @0x1692
        DB 016h, 050h, 068h, 000h, 000h, 068h, 0bfh, 01bh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x169c | st3@ (55,0x18c9) park @0x16a5; st2@ (8,0x1bbf) park @0x169f
        DB 0c4h, 01ah, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x16aa | st3@ (34,0x1668) park @0x16b2
        DB 004h, 016h, 08dh, 046h, 0eeh, 050h, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh, 076h ; 0x16b8
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 06ah, 0ffh, 066h ; 0x16c6 | st3@ (34,0x1486) park @0x16c9
        DB 06ah, 000h, 066h, 06ah, 0ffh, 0ffh, 076h, 0bah, 0ffh, 076h, 0b8h, 09ah, 0ffh, 0ffh ; 0x16d4 | st3@ (2,0x119e) park @0x16e0
        DB 000h, 000h, 083h, 0c4h, 010h, 089h, 056h, 0aeh, 089h, 046h, 0ach, 066h, 0c7h, 046h ; 0x16e2
        DB 0a8h, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0a4h, 000h, 000h, 000h, 000h, 066h ; 0x16f0
        DB 0c7h, 046h, 0a0h, 000h, 000h, 000h, 000h, 0ffh, 076h, 0bah, 0ffh, 076h, 0b8h, 09ah ; 0x16fe
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 09eh, 089h, 046h, 09ch, 0ffh ; 0x170c | st3@ (2,0x0b88) park @0x170c
        DB 076h, 0aeh, 0ffh, 076h, 0ach, 0c4h, 05eh, 0ach, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x171a
        DB 004h, 083h, 0c4h, 004h, 089h, 056h, 09ah, 089h, 046h, 098h, 0e9h, 0f7h, 000h, 0ffh ; 0x1728
        DB 076h, 0aeh, 0ffh, 076h, 0ach, 0c4h, 05eh, 0ach, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x1736
        DB 010h, 083h, 0c4h, 004h, 089h, 056h, 0aah, 089h, 046h, 0a8h, 066h, 08bh, 046h, 0a8h ; 0x1744
        DB 066h, 03bh, 046h, 0a4h, 07eh, 06eh, 066h, 08bh, 046h, 0a8h, 066h, 02bh, 046h, 0a4h ; 0x1752
        DB 066h, 083h, 0c0h, 002h, 066h, 050h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh ; 0x1760 | st3@ (34,0x13e5) park @0x176c
        DB 000h, 000h, 083h, 0c4h, 008h, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0b4h, 066h ; 0x176e
        DB 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 0a8h, 066h, 0ffh ; 0x177c
        DB 076h, 0a4h, 0ffh, 076h, 0b6h, 0ffh, 076h, 0b4h, 0ffh, 036h, 03eh, 04fh, 0ffh, 036h ; 0x178a
        DB 03ch, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch, 016h, 08dh, 046h, 0eeh ; 0x1798 | st3@ (2,0x0bde) park @0x179b
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 016h, 08dh, 046h, 0eeh, 050h ; 0x17a6 | st3@ (34,0x1668) park @0x17a8
        DB 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x17b4 | st3@ (34,0x1486) park @0x17bf
        DB 000h, 083h, 0c4h, 008h, 016h, 0c7h, 046h, 0c8h, 00eh, 000h, 0ffh, 076h, 09ah, 0ffh ; 0x17c2
        DB 076h, 098h, 016h, 08dh, 046h, 0deh, 050h, 0c4h, 05eh, 098h, 026h, 0c4h, 01fh, 026h ; 0x17d0
        DB 0ffh, 05fh, 050h, 083h, 0c4h, 008h, 08dh, 046h, 0deh, 050h, 08bh, 046h, 006h, 005h ; 0x17de
        DB 004h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x17ec | st3@ (34,0x1486) park @0x17f3
        DB 06ah, 002h, 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x17fa | st3@ (34,0x0f3c) park @0x1802
        DB 006h, 0ffh, 076h, 0aeh, 0ffh, 076h, 0ach, 0c4h, 05eh, 0ach, 026h, 0c4h, 01fh, 026h ; 0x1808
        DB 0ffh, 05fh, 008h, 083h, 0c4h, 004h, 089h, 056h, 09ah, 089h, 046h, 098h, 066h, 08bh ; 0x1816
        DB 046h, 0a8h, 066h, 040h, 066h, 089h, 046h, 0a4h, 066h, 083h, 07eh, 098h, 000h, 00fh ; 0x1824
        DB 085h, 000h, 0ffh, 066h, 08bh, 046h, 0a4h, 066h, 03bh, 046h, 09ch, 07fh, 06ah, 066h ; 0x1832
        DB 08bh, 046h, 09ch, 066h, 02bh, 046h, 0a4h, 066h, 040h, 066h, 050h, 016h, 08dh, 046h ; 0x1840
        DB 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 08bh, 046h, 0f6h ; 0x184e | st3@ (34,0x13e5) park @0x1851
        DB 066h, 089h, 046h, 0b4h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h ; 0x185c
        DB 0ffh, 076h, 09ch, 066h, 0ffh, 076h, 0a4h, 0ffh, 076h, 0b6h, 0ffh, 076h, 0b4h, 0ffh ; 0x186a
        DB 076h, 0bah, 0ffh, 076h, 0b8h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch, 016h ; 0x1878 | st3@ (2,0x0bde) park @0x187e
        DB 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 016h, 08dh ; 0x1886 | st3@ (34,0x1668) park @0x188b
        DB 046h, 0eeh, 050h, 08bh, 046h, 006h, 005h, 004h, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x1894
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 08bh, 046h, 0ach, 066h, 089h, 046h ; 0x18a2 | st3@ (34,0x1486) park @0x18a2
        DB 0dah, 066h, 083h, 07eh, 0dah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0dch, 0ffh ; 0x18b0
        DB 076h, 0dah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h ; 0x18be | st3@ (55,0x030b) park @0x18c1
        DB 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0c8h, 01eh, 000h, 06ah, 003h, 0ffh ; 0x18cc
        DB 076h, 0dch, 0ffh, 076h, 0dah, 0c4h, 05eh, 0dah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh ; 0x18da
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0c8h, 016h, 000h, 0ebh, 000h, 06ah, 002h, 016h, 08dh ; 0x18e8
        DB 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 046h, 0bch ; 0x18f6 | st3@ (34,0x0f3c) park @0x18fa
        DB 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1904

SEG08C  ENDS
        END
