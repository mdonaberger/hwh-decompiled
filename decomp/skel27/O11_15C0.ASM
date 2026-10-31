; O11_15C0.ASM - MAIN16.DLL ord-11 cell [0x15c0,0x19d6) (1046 B of 10840; seg 11 gid 0x1050, fn [0x15c0,0x161d) + fn [0x161d,0x16da) + fn [0x16da,0x1785) + fn [0x1785,0x1897) + fn [0x1897,0x19b1) + fn [0x19b1,0x19d6)).
; Segment md5 a77fbb1e18e28511befce8f6fac653e1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 33: st2 x6, st2+add x3, st3 x21, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op11_ rows in any
; skel27 cell; the landed inbound demand is 47
; records from 3 LANDED sources (by-st st3 47;
; distinct target offsets 28; top 0x2855 x6, 0x2882 x6, 0x098f x5, 0x2933 x4) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O11_ cells take the provider PUBLICs at that round).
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
; WORD SEGDEF (start 0x15c0 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

SEG11C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG11C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h, 09ah ; 0x15c0 | st2@ (57,0x05ea) park @0x15c1
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 095h, 000h, 000h ; 0x15ce | st3@ (1,0x4106) park @0x15ce
        DB 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0f1h, 000h, 083h ; 0x15dc
        DB 0c4h, 004h, 08bh, 046h, 00ah, 089h, 046h, 0fch, 0ffh, 076h, 0fch, 068h, 000h, 000h ; 0x15ea | st2@ (12,0x1dab) park @0x15f6
        DB 068h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 08ch, 000h, 026h, 0ffh, 0b7h ; 0x15f8 | st5@ (12,0x1dab) park @0x15f9
        DB 08ah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 02ch, 083h, 0c4h, 00ah, 0b8h ; 0x1606
        DB 001h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x1614 | st2@ (57,0x05ea) park @0x161e
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h ; 0x1622 | st3@ (1,0x4106) park @0x162b
        DB 05eh, 006h, 066h, 026h, 083h, 0bfh, 095h, 000h, 000h, 074h, 06eh, 0c4h, 05eh, 006h ; 0x1630
        DB 066h, 026h, 08bh, 087h, 095h, 000h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h ; 0x163e
        DB 080h, 07fh, 03dh, 000h, 074h, 02ch, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh ; 0x164c | st3@ (12,0x0b95) park @0x1659
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 01ah, 0c4h, 05eh, 0fah, 026h ; 0x165a
        DB 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah ; 0x1668
        DB 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 074h, 025h ; 0x1676
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 097h, 000h, 026h, 0ffh, 0b7h, 095h, 000h, 09ah ; 0x1684
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1692 | st3@ (12,0x0764) park @0x1692
        DB 006h, 090h, 00eh, 0e8h, 0b0h, 009h, 083h, 0c4h, 008h, 08bh, 046h, 00ah, 089h, 046h ; 0x16a0
        DB 0f8h, 0ffh, 076h, 0f8h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x16ae | st5@ (12,0x1dab) park @0x16b6; st2@ (12,0x1dab) park @0x16b3
        DB 0ffh, 0b7h, 08ch, 000h, 026h, 0ffh, 0b7h, 08ah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x16bc
        DB 0ffh, 05fh, 02ch, 083h, 0c4h, 00ah, 0b8h, 001h, 000h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x16ca
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x16d8 | st2@ (57,0x05ea) park @0x16db
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 0a4h, 000h, 000h ; 0x16e6 | st3@ (1,0x4106) park @0x16e7
        DB 00fh, 085h, 089h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 095h, 000h, 000h ; 0x16f4
        DB 074h, 07dh, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 095h, 000h, 026h, 083h, 07fh, 017h ; 0x1702
        DB 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 063h ; 0x1710
        DB 08bh, 046h, 006h, 005h, 046h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x171e | st3@ (12,0x1ef3) park @0x1729
        DB 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 064h, 000h, 0ffh, 076h, 008h, 050h ; 0x172c
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 082h, 000h ; 0x173a | st3@ (12,0x1ef3) park @0x173b
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h ; 0x1748 | st3@ (12,0x1ef3) park @0x174d
        DB 006h, 005h, 073h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1756 | st3@ (12,0x1ef3) park @0x175f
        DB 0c4h, 004h, 08bh, 046h, 006h, 005h, 055h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x1764 | st3@ (12,0x1ef3) park @0x1771
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0a4h, 000h ; 0x1772
        DB 001h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1780 | st2@ (57,0x05ea) park @0x1786
        DB 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 080h ; 0x178e | st3@ (1,0x4106) park @0x1793
        DB 0bfh, 0a4h, 000h, 000h, 00fh, 084h, 0ech, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h ; 0x179c
        DB 0bfh, 095h, 000h, 000h, 00fh, 084h, 0deh, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh ; 0x17aa
        DB 095h, 000h, 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h ; 0x17b8
        DB 033h, 0c0h, 00ah, 0c0h, 00fh, 085h, 0c2h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x17c6
        DB 087h, 095h, 000h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 03dh ; 0x17d4
        DB 000h, 074h, 02ch, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x17e2 | st3@ (12,0x0b95) park @0x17ec
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 01ah, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 017h ; 0x17f0
        DB 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 005h ; 0x17fe
        DB 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 074h, 079h, 0c4h, 05eh, 006h ; 0x180c
        DB 026h, 080h, 0bfh, 09dh, 000h, 000h, 075h, 00bh, 0c4h, 05eh, 006h, 026h, 080h, 0bfh ; 0x181a
        DB 0a5h, 000h, 000h, 075h, 012h, 08bh, 046h, 006h, 005h, 046h, 000h, 0ffh, 076h, 008h ; 0x1828
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 064h ; 0x1836 | st3@ (12,0x1f4f) park @0x1838
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh ; 0x1844 | st3@ (12,0x1f4f) park @0x184a
        DB 046h, 006h, 005h, 082h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1852 | st3@ (12,0x1f4f) park @0x185c
        DB 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 073h, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x1860
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 055h, 000h, 0ffh ; 0x186e | st3@ (12,0x1f4f) park @0x186e
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h ; 0x187c | st3@ (12,0x1f4f) park @0x1880
        DB 026h, 0c6h, 087h, 0a4h, 000h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x188a
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h, 09ah, 0ffh ; 0x1898 | st3@ (1,0x4106) park @0x18a5; st2@ (57,0x05ea) park @0x1898
        DB 0ffh, 000h, 000h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 050h, 026h, 0ffh ; 0x18a6
        DB 077h, 04eh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 006h, 06ah ; 0x18b4
        DB 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 05fh, 026h, 0ffh, 077h, 05dh, 0c4h, 01eh ; 0x18c2
        DB 00ch, 04fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 006h, 06ah, 000h, 0c4h, 05eh, 006h ; 0x18d0
        DB 026h, 0ffh, 077h, 06eh, 026h, 0ffh, 077h, 06ch, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x18de
        DB 05fh, 024h, 083h, 0c4h, 006h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 07dh ; 0x18ec
        DB 026h, 0ffh, 077h, 07bh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h ; 0x18fa
        DB 006h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 08ch, 000h, 026h, 0ffh, 0b7h ; 0x1908
        DB 08ah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 006h, 0c4h ; 0x1916
        DB 05eh, 006h, 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh, 0c4h, 01eh, 00ch, 04fh ; 0x1924
        DB 026h, 0ffh, 05fh, 07ch, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 08dh ; 0x1932
        DB 046h, 0fah, 016h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 025h ; 0x1940
        DB 002h, 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 029h, 0feh ; 0x194e
        DB 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 017h, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x195c
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh ; 0x196a | st3@ (12,0x1ef3) park @0x196a
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 00ah ; 0x1978 | st3@ (12,0x1ef3) park @0x197c
        DB 089h, 046h, 0f8h, 0ffh, 076h, 0f8h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 0c4h, 05eh ; 0x1986 | st5@ (12,0x1dab) park @0x1990; st2@ (12,0x1dab) park @0x198d
        DB 006h, 026h, 0ffh, 0b7h, 08ch, 000h, 026h, 0ffh, 0b7h, 08ah, 000h, 0c4h, 01eh, 00ch ; 0x1994
        DB 04fh, 026h, 0ffh, 05fh, 02ch, 083h, 0c4h, 00ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x19a2
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x19b0 | st2@ (57,0x05ea) park @0x19b2
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x19be | st3@ (1,0x4106) park @0x19be
        DB 0e8h, 0c8h, 0feh, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x19cc

SEG11C  ENDS
        END
