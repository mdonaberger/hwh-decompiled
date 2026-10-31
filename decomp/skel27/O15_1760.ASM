; O15_1760.ASM - MAIN16.DLL ord-15 cell [0x1760,0x19e9) (649 B of 8028; seg 15 gid 0x1070, fn [0x179c,0x181f) + fn [0x185b,0x18de) + fn [0x18de,0x1968) + fn [0x1968,0x19e9) + head run [0x1760,0x179c) + run [0x181f,0x185b)).
; Segment md5 aa1aa0490c03dab9228ec23dcaf7a99f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 38: st2 x6, st2+add x2, st3 x24, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG15C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG15C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1760 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG15C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG15C

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1760 | st3@ (4,0x294a) park @0x176a; st3@ (4,0x2908) park @0x1760
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x176e | st3@ (4,0x294a) park @0x1778
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x177c
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x178a | st5@ (15,0x1760) park @0x1792
        DB 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1798 | st2@ (57,0x0846) park @0x179d; st5@ (15,0x1778) park @0x179a
        DB 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh ; 0x17a6 | st5@ (15,0x1786) park @0x17b2; st2@ (15,0x1682) park @0x17af; st3@ (1,0x4106) park @0x17aa
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh ; 0x17b4 | st3@ (55,0x0000) park @0x17b5
        DB 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h, 09ah ; 0x17c2
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x17d0 | st3@ (34,0x0e42) park @0x17d0
        DB 006h, 00eh, 0e8h, 0e7h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h ; 0x17de
        DB 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h ; 0x17ec
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h ; 0x17fa | st3@ (34,0x0f3c) park @0x17fb
        DB 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h ; 0x1808
        DB 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h ; 0x1816 | st3@ (4,0x2908) park @0x181f
        DB 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h ; 0x1824 | st3@ (4,0x294a) park @0x1829
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h ; 0x1832 | st3@ (4,0x294a) park @0x1837
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h ; 0x1840
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h ; 0x184e | st5@ (15,0x1837) park @0x1859; st5@ (15,0x181f) park @0x1851
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh ; 0x185c | st3@ (1,0x4106) park @0x1869; st2@ (57,0x0846) park @0x185c
        DB 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x186a | st3@ (55,0x0000) park @0x1874; st5@ (15,0x1845) park @0x1871; st2@ (15,0x1682) park @0x186e
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h ; 0x1878
        DB 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h ; 0x1886 | st3@ (34,0x0e42) park @0x1889
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh ; 0x1894
        DB 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h ; 0x18a2
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x18b0 | st3@ (34,0x0f3c) park @0x18ba
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h ; 0x18be
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh ; 0x18cc
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x18da | st2@ (57,0x0846) park @0x18df
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 014h ; 0x18e8 | st3@ (1,0x4106) park @0x18eb
        DB 06ah, 03fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h ; 0x18f6 | st3@ (1,0x402a) park @0x18f9
        DB 046h, 006h, 00bh, 0c2h, 074h, 04eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x1904 | st3@ (7,0x0ca8) park @0x1911
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h ; 0x1912 | st2@ (15,0x1cd5) park @0x191f
        DB 000h, 026h, 0c7h, 007h, 0ddh, 01ch, 066h, 06ah, 032h, 08bh, 046h, 006h, 005h, 020h ; 0x1920
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h ; 0x192e | st3@ (15,0x1e33) park @0x1934
        DB 06ah, 000h, 08bh, 046h, 006h, 005h, 02ch, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x193c | st3@ (34,0x0e42) park @0x1949
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 03eh, 000h ; 0x194a
        DB 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh ; 0x1958
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1966 | st2@ (57,0x0846) park @0x1969
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h ; 0x1974 | st3@ (1,0x4106) park @0x1975
        DB 000h, 066h, 083h, 07eh, 006h, 000h, 074h, 05ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x1982
        DB 002h, 000h, 000h, 026h, 0c7h, 007h, 0ddh, 01ch, 06ah, 002h, 08bh, 046h, 006h, 005h ; 0x1990 | st2@ (15,0x1cd5) park @0x1991
        DB 02ch, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x199e | st3@ (34,0x0f3c) park @0x19a5
        DB 06ah, 002h, 08bh, 046h, 006h, 005h, 020h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x19ac | st3@ (15,0x1d91) park @0x19b9
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x19ba
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh ; 0x19c8 | st3@ (7,0x0d36) park @0x19c9
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x19d6 | st3@ (1,0x3f8a) park @0x19dd
        DB 05eh, 01fh, 05dh, 04dh, 0cbh                    ; 0x19e4

SEG15C  ENDS
        END
