; O47_1E55.ASM - MAIN16.DLL ord-47 cell [0x1e55,0x21fa) (933 B of 8698; seg 47 gid 0x1170, fn [0x1e55,0x2010) + fn [0x2010,0x203d) + fn [0x203d,0x20f2) + fn [0x2101,0x2122) + fn [0x2122,0x213e) + run [0x20f2,0x2101) + tail run [0x213e,0x21fa) - BYTE at the odd seam, segment total 8698 even).
; Segment md5 8446d580863f8479a3a6f84490b25b5d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 44: st2 x6, st3 x37, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG47C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG47C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1e55 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

        EXTRN   @Op13_0618$qnv:FAR

SEG47C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG47C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 03eh, 000h, 09ah ; 0x1e55 | st2@ (57,0x2c8c) park @0x1e56
        DB 0ffh, 0ffh, 000h, 000h, 056h, 057h, 08bh, 07eh, 00ah, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh ; 0x1e63 | st5@ (47,0x1e3f) park @0x1e70; st2@ (47,0x0000) park @0x1e6d; st3@ (1,0x4106) park @0x1e63
        DB 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 057h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x1e71 | st3@ (55,0x0000) park @0x1e73
        DB 00eh, 0e8h, 08dh, 001h, 083h, 0c4h, 006h, 089h, 046h, 0dah, 08bh, 0c7h, 0c1h, 0e0h ; 0x1e7f
        DB 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 066h, 026h, 08bh, 087h, 0b6h, 000h, 066h, 089h ; 0x1e8d
        DB 046h, 0d6h, 08bh, 0dfh, 0c1h, 0e3h, 002h, 08bh, 087h, 092h, 02ch, 08bh, 097h, 090h ; 0x1e9b
        DB 02ch, 089h, 046h, 0d4h, 089h, 056h, 0d2h, 090h, 00eh, 0e8h, 04ch, 002h, 03bh, 046h ; 0x1ea9
        DB 0dah, 07ch, 04eh, 0ffh, 076h, 0dah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h ; 0x1eb7 | st3@ (14,0x0dfc) park @0x1ebe
        DB 089h, 056h, 0c2h, 089h, 046h, 0c0h, 0c6h, 046h, 0d1h, 001h, 0c4h, 05eh, 0c0h, 026h ; 0x1ec5
        DB 08bh, 047h, 008h, 069h, 0c0h, 0e8h, 003h, 040h, 066h, 098h, 066h, 089h, 046h, 0c4h ; 0x1ed3
        DB 0c4h, 05eh, 0c0h, 026h, 08bh, 047h, 008h, 069h, 0c0h, 0e8h, 003h, 066h, 098h, 066h ; 0x1ee1
        DB 089h, 046h, 0cch, 0c4h, 05eh, 0c0h, 026h, 08bh, 047h, 008h, 069h, 0c0h, 0e8h, 003h ; 0x1eef
        DB 040h, 066h, 098h, 066h, 089h, 046h, 0c8h, 0ebh, 01eh, 0ebh, 01ch, 0c6h, 046h, 0d1h ; 0x1efd
        DB 000h, 066h, 0c7h, 046h, 0c4h, 008h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0cch, 007h ; 0x1f0b
        DB 000h, 000h, 000h, 066h, 0c7h, 046h, 0c8h, 008h, 000h, 000h, 000h, 06ah, 015h, 09ah ; 0x1f19
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh ; 0x1f27 | st3@ (1,0x402a) park @0x1f27
        DB 0c2h, 074h, 03fh, 0c7h, 046h, 0e8h, 00eh, 000h, 0ffh, 076h, 0d4h, 0ffh, 076h, 0d2h ; 0x1f35
        DB 0ffh, 076h, 0c4h, 0ffh, 076h, 0c8h, 0ffh, 076h, 0cch, 066h, 0ffh, 076h, 0d6h, 0c4h ; 0x1f43
        DB 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h, 0ffh, 076h, 0fch, 0ffh ; 0x1f51
        DB 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 016h, 066h, 036h, 083h, 02eh ; 0x1f5f | st3@ (13,0x0186) park @0x1f62
        DB 010h, 000h, 003h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh ; 0x1f6d
        DB 046h, 0fah, 08bh, 0dfh, 0c1h, 0e3h, 002h, 0c4h, 076h, 006h, 003h, 0f3h, 026h, 089h ; 0x1f7b
        DB 094h, 084h, 000h, 026h, 089h, 084h, 082h, 000h, 080h, 07eh, 0d1h, 000h, 074h, 02bh ; 0x1f89
        DB 057h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0f5h, 0fch, 083h, 0c4h, 006h ; 0x1f97
        DB 050h, 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0ffh, 0b7h ; 0x1fa5
        DB 084h, 000h, 026h, 0ffh, 0b7h, 082h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1fb3 | st3@ (13,0x0563) park @0x1fbb
        DB 006h, 08ah, 046h, 0d1h, 050h, 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h ; 0x1fc1
        DB 0d8h, 026h, 0ffh, 0b7h, 084h, 000h, 026h, 0ffh, 0b7h, 082h, 000h, 09ah, 0ffh, 0ffh ; 0x1fcf | st3@ (13,0x034b) park @0x1fdb
        DB 000h, 000h, 083h, 0c4h, 006h, 06ah, 001h, 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h, 05eh ; 0x1fdd
        DB 006h, 003h, 0d8h, 026h, 0ffh, 0b7h, 084h, 000h, 026h, 0ffh, 0b7h, 082h, 000h, 09ah ; 0x1feb
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h ; 0x1ff9 | st3@ (13,0x0315) park @0x1ff9
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x2007 | st2@ (57,0x2c8c) park @0x2011
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 0ffh ; 0x2015 | st3@ (1,0x4106) park @0x201d
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0f5h, 000h, 083h, 0c4h, 004h, 003h ; 0x2023
        DB 046h, 00ah, 08bh, 0f0h, 046h, 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x2031 | st2@ (57,0x2c8c) park @0x203e
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 014h, 000h, 09ah, 0ffh, 0ffh ; 0x203f | st3@ (1,0x4106) park @0x204b
        DB 000h, 000h, 056h, 057h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00ah, 026h, 08bh, 057h ; 0x204d
        DB 008h, 083h, 0c2h, 008h, 089h, 046h, 0f8h, 089h, 056h, 0f6h, 0ffh, 076h, 00ah, 0ffh ; 0x205b
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 09eh, 0ffh, 083h, 0c4h, 006h, 089h, 046h ; 0x2069
        DB 0fch, 0c6h, 046h, 0fbh, 000h, 033h, 0f6h, 033h, 0ffh, 0ebh, 033h, 066h, 00fh, 0bfh ; 0x2077
        DB 0c6h, 066h, 089h, 046h, 0f2h, 066h, 0ffh, 076h, 0f2h, 0ffh, 076h, 0f8h, 0ffh, 076h ; 0x2085
        DB 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0f0h, 089h, 046h ; 0x2093 | st3@ (24,0x0ec1) park @0x2095
        DB 0eeh, 0c4h, 05eh, 0eeh, 026h, 08bh, 047h, 017h, 03bh, 046h, 0fch, 075h, 006h, 0c6h ; 0x20a1
        DB 046h, 0fbh, 001h, 08bh, 0feh, 046h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 0f6h, 066h ; 0x20af
        DB 026h, 03bh, 047h, 004h, 073h, 006h, 080h, 07eh, 0fbh, 000h, 074h, 0b9h, 080h, 07eh ; 0x20bd
        DB 0fbh, 000h, 074h, 025h, 066h, 00fh, 0bfh, 0c7h, 066h, 089h, 046h, 0eah, 066h, 0ffh ; 0x20cb
        DB 076h, 0eah, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x20d9 | st3@ (24,0x0ec1) park @0x20e2
        DB 0c4h, 008h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ebh, 004h, 033h ; 0x20e7
        DB 0d2h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x20f5 | st2@ (57,0x2c8c) park @0x2102
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x2103 | st3@ (1,0x4106) park @0x210e
        DB 000h, 056h, 09ah, 0ffh, 0ffh, 000h, 000h, 08bh, 0f0h, 04eh, 08bh, 0c6h, 05eh, 01fh ; 0x2111 | st3@ (14,0x0e28) park @0x2114
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x211f | st2@ (57,0x2c8c) park @0x2123
        DB 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 018h, 01fh ; 0x212d | st3@ (1,0x4106) park @0x212f
        DB 05dh, 04dh, 0cbh, 004h, 000h, 090h, 020h, 00ah, 000h ; 0x213b
        DD     FAR PTR @Op13_0618$qnv ; 0x2144 st3@ (13,0x0618) EMITTED
        DB 041h ; 0x2148
        DB 06eh, 069h, 06dh, 061h, 074h, 069h, 06fh, 06eh, 042h, 075h, 074h, 074h, 06fh, 06eh ; 0x2149
        DB 020h, 02ah, 000h ; pre-split piece
; MINTS T4T5Ledger16 (readout 024/025): @Op47_215a$qnv - true-split at the
; additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op47_215a$qnv
@Op47_215a$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h ; 0x2157 | st3@ (47,0x061a) park @0x2162; st3@ (47,0x218a) park @0x215a

        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh ; 0x2165 | st3@ (47,0x0f78) park @0x2172; st3@ (47,0x0f4b) park @0x216e; st3@ (7,0x09ff) park @0x216a; st3@ (47,0x0f34) park @0x2166
        DB 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x2173 | st3@ (7,0x09dc) park @0x217e; st3@ (7,0x09bb) park @0x217a; st3@ (47,0x10ee) park @0x2176
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0eah, 000h, 003h, 000h, 026h ; 0x2181 | st3@ (47,0x0941) park @0x2186; st3@ (47,0x082c) park @0x2182
        DB 000h, 000h, 000h, 077h, 010h, 02ch, 000h, 038h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x218f
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 018h, 000h, 018h, 000h, 0ffh, 0ffh, 000h ; 0x219d | st3@ (47,0x061a) park @0x21a8
        DB 000h, 005h, 000h, 03ch, 000h, 053h, 065h, 074h, 075h, 070h, 000h, 0ffh, 0ffh, 000h ; 0x21ab | st3@ (4,0x2b4f) park @0x21b6
        DB 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh ; 0x21b9 | st3@ (4,0x2908) park @0x21c6
        DB 0ffh, 000h, 000h, 01ch, 000h, 0ffh, 0ffh, 000h, 000h, 030h, 000h, 0ffh, 0ffh, 000h ; 0x21c7 | st3@ (4,0x2a35) park @0x21d2; st3@ (20,0x1e91) park @0x21cc
        DB 000h, 03ch, 000h, 0ffh, 0ffh, 000h, 000h, 04bh, 000h, 0ffh, 0ffh, 000h, 000h, 05ah ; 0x21d5 | st3@ (12,0x1c0f) park @0x21de; st3@ (4,0x2a35) park @0x21d8
        DB 000h, 0ffh, 0ffh, 000h, 000h, 064h, 000h, 0ffh, 0ffh, 000h, 000h, 06eh, 000h, 0ffh ; 0x21e3 | st3@ (12,0x1c0f) park @0x21f0; st3@ (12,0x1c0f) park @0x21ea; st3@ (12,0x1c0f) park @0x21e4
        DB 0ffh, 000h, 000h, 078h, 000h, 000h, 000h, 000h, 000h ; 0x21f1

SEG47C  ENDS
        END
