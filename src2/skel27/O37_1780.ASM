; O37_1780.ASM - MAIN16.DLL ord-37 cell [0x1780,0x19c6) (582 B of 8463; seg 37 gid 0x1120, fn [0x1780,0x1814) + fn [0x1814,0x189b) + fn [0x189b,0x18ea) + fn [0x18ea,0x190f) + fn [0x190f,0x194d) + fn [0x194d,0x1981) + fn [0x1981,0x1996) + fn [0x1996,0x19c6)).
; Segment md5 6adcd4586f0a2a24b5253ec25410c987. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 25: st2 x9, st2+add x1, st3 x13, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG37C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG37C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1780 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG37C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG37C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 016h, 000h, 09ah ; 0x1780 | st2@ (57,0x26f0) park @0x1781
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 00eh, 066h, 026h, 08bh, 007h, 066h, 089h, 046h ; 0x178e | st3@ (1,0x4106) park @0x178e
        DB 0fah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x179c
        DB 00eh, 0e8h, 066h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0ffh ; 0x17aa
        DB 076h, 0f8h, 0ffh, 076h, 0f6h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x17b8 | st3@ (11,0x2882) park @0x17c3
        DB 000h, 083h, 0c4h, 008h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h ; 0x17c6 | st3@ (11,0x2855) park @0x17d1
        DB 000h, 083h, 0c4h, 004h, 089h, 056h, 0ech, 089h, 046h, 0eah, 0ffh, 076h, 0f8h, 0ffh ; 0x17d4
        DB 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 046h, 0e8h, 08bh ; 0x17e2 | st3@ (11,0x2933) park @0x17e5
        DB 046h, 0ech, 003h, 046h, 0e8h, 001h, 046h, 0fch, 08bh, 046h, 0f2h, 02bh, 046h, 0eeh ; 0x17f0
        DB 003h, 046h, 0eah, 001h, 046h, 0fah, 066h, 08bh, 046h, 0fah, 066h, 00fh, 0a4h, 0c2h ; 0x17fe
        DB 010h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x180c | st2@ (57,0x26f0) park @0x1815
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c7h ; 0x181a | st3@ (1,0x4106) park @0x1822
        DB 046h, 0fah, 000h, 000h, 000h, 000h, 066h, 083h, 07eh, 00ah, 000h, 074h, 059h, 066h ; 0x1828
        DB 0c7h, 046h, 0f6h, 000h, 000h, 000h, 000h, 0ebh, 041h, 066h, 08bh, 046h, 0f6h, 066h ; 0x1836
        DB 089h, 046h, 0eeh, 066h, 0ffh, 076h, 0eeh, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh ; 0x1844
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0f4h ; 0x1852 | st3@ (24,0x0f0e) park @0x1856
        DB 089h, 046h, 0f2h, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 087h, 095h, 000h, 066h, 03bh ; 0x1860
        DB 046h, 00ah, 075h, 00ah, 066h, 08bh, 046h, 0f2h, 066h, 089h, 046h, 0fah, 0ebh, 012h ; 0x186e
        DB 066h, 0ffh, 046h, 0f6h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 01ch, 066h, 03bh ; 0x187c
        DB 046h, 0f6h, 077h, 0b1h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh ; 0x188a
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x1898 | st2@ (57,0x26f0) park @0x189c
        DB 002h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 08bh, 046h, 00ah, 06bh, 0c0h, 0c4h, 089h ; 0x18a6 | st3@ (1,0x4106) park @0x18a9
        DB 046h, 0fch, 0ffh, 076h, 0fch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 044h, 026h, 0ffh ; 0x18b4
        DB 077h, 042h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 006h, 0ffh ; 0x18c2
        DB 076h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 032h, 000h, 083h ; 0x18d0
        DB 0c4h, 006h, 0b8h, 001h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x18de | st2@ (57,0x26f0) park @0x18eb
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x18ec | st3@ (1,0x4106) park @0x18f7
        DB 000h, 0ffh, 076h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 015h, 0fah ; 0x18fa
        DB 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x1908 | st2@ (57,0x26f0) park @0x1910
        DB 01eh, 08eh, 0d8h, 0b8h, 002h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 08bh, 046h, 00ah ; 0x1916 | st3@ (1,0x4106) park @0x191d
        DB 089h, 046h, 0fch, 0ffh, 076h, 0fch, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 0c4h, 05eh ; 0x1924 | st5@ (12,0x1dab) park @0x192e; st2@ (12,0x1dab) park @0x192b
        DB 006h, 026h, 0ffh, 077h, 044h, 026h, 0ffh, 077h, 042h, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x1932
        DB 0ffh, 05fh, 02ch, 083h, 0c4h, 00ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x1940
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x194e | st3@ (1,0x4106) park @0x195a; st2@ (57,0x26f0) park @0x194e
        DB 000h, 000h, 06ah, 001h, 06ah, 000h, 0ffh, 076h, 00ch, 068h, 0ffh, 0ffh, 068h, 0ffh ; 0x195c | st5@ (37,0x1dde) park @0x1969; st2@ (37,0x0000) park @0x1966
        DB 0ffh, 0ffh, 076h, 00ah, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0bch, 002h, 083h ; 0x196a
        DB 0c4h, 00ch, 0b8h, 001h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x1978 | st2@ (57,0x26f0) park @0x1982
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 01fh, 05dh ; 0x1986 | st3@ (1,0x4106) park @0x198e
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1994 | st2@ (57,0x26f0) park @0x1997
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 068h, 0ffh, 0f3h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x19a2 | st3@ (1,0x4106) park @0x19a3
        DB 08bh, 046h, 006h, 005h, 06fh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x19b0 | st3@ (34,0x0964) park @0x19bb
        DB 000h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh  ; 0x19be

SEG37C  ENDS
        END
