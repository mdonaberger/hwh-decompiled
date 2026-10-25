; O50_1D87.ASM - MAIN16.DLL ord-50 cell [0x1d87,0x21d4) (1101 B of 9128; seg 50 gid 0x1188, 9 fns [0x1d87..0x21d4] + 0 inter-fn runs - BYTE at the odd seam).
; Segment md5 35eedf7f54f01520dca4ac134fb05eaa. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 44: st2 x9, st3 x35; far-call sites 0.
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
; BYTE SEGDEF (start 0x1d87 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4c, org run 20261024-0705, lane W4c.

        .286

SEG50C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG50C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1d87 | st3@ (1,0x4106) park @0x1d94; st2@ (57,0x2e8c) park @0x1d88
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01ah, 026h, 0ffh, 077h, 018h ; 0x1d95
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x1da3 | st3@ (48,0x1dad) park @0x1da4
        DB 01eh, 026h, 0ffh, 077h, 01ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h ; 0x1db1 | st3@ (37,0x1ba1) park @0x1db7
        DB 05eh, 006h, 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h, 09ah, 0ffh, 0ffh, 000h ; 0x1dbf | st3@ (48,0x1dad) park @0x1dca
        DB 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 026h, 026h, 0ffh, 077h ; 0x1dcd
        DB 024h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x1ddb | st3@ (48,0x1dad) park @0x1ddd
        DB 077h, 02ah, 026h, 0ffh, 077h, 028h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x1de9 | st3@ (48,0x1dad) park @0x1df0
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02eh, 026h, 0ffh, 077h, 02ch, 09ah, 0ffh, 0ffh ; 0x1df7 | st3@ (48,0x1dad) park @0x1e03
        DB 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 032h, 026h, 0ffh ; 0x1e05
        DB 077h, 030h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 033h, 0d2h, 0ebh, 010h ; 0x1e13 | st3@ (54,0x0c0d) park @0x1e16
        DB 08bh, 0c2h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h, 034h, 000h ; 0x1e21
        DB 000h, 042h, 083h, 0fah, 040h, 07ch, 0ebh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x1e2f | st2@ (57,0x2e8c) park @0x1e3b
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1e3d | st3@ (1,0x4106) park @0x1e47
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01eh, 026h ; 0x1e4b
        DB 0ffh, 077h, 01ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh ; 0x1e59 | st3@ (37,0x1996) park @0x1e5d
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x1e67 | st2@ (57,0x2e8c) park @0x1e69
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h ; 0x1e75 | st3@ (1,0x4106) park @0x1e75
        DB 0ffh, 077h, 032h, 026h, 0ffh, 077h, 030h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1e83 | st3@ (54,0x0c9d) park @0x1e8b
        DB 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1e91 | st2@ (57,0x2e8c) park @0x1e97
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x1e9f | st3@ (1,0x4106) park @0x1ea3
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x1ead
        DB 0d1h, 0fbh, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x1ebb | st2@ (57,0x2e8c) park @0x1ec5
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh ; 0x1ec9 | st3@ (1,0x4106) park @0x1ed1
        DB 076h, 010h, 080h, 07eh, 00eh, 000h, 074h, 013h, 056h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x1ed7
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 081h, 0fdh, 0ebh, 011h, 056h ; 0x1ee5
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x1ef3
        DB 0e6h, 0fch, 083h, 0c4h, 00ah, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x1f01 | st2@ (57,0x2e8c) park @0x1f0c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h ; 0x1f0f | st3@ (1,0x4106) park @0x1f18
        DB 08bh, 076h, 012h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h ; 0x1f1d
        DB 07fh, 034h, 000h, 074h, 01bh, 01eh, 068h, 0d2h, 034h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1f2b | st3@ (29,0x1963) park @0x1f35
        DB 083h, 0c4h, 004h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h ; 0x1f39
        DB 047h, 034h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h ; 0x1f47
        DB 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 03bh, 056h, 00ch, 075h, 02ch ; 0x1f55 | st3@ (40,0x0cad) park @0x1f57
        DB 03bh, 046h, 00ah, 075h, 027h, 056h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0c4h, 05eh ; 0x1f63
        DB 006h, 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1f71 | st3@ (4,0x17bc) park @0x1f7b
        DB 083h, 0c4h, 00ah, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h ; 0x1f7f
        DB 047h, 034h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh ; 0x1f8d
        DB 034h, 000h, 075h, 00ch, 01eh, 068h, 0ffh, 034h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1f9b | st3@ (29,0x1963) park @0x1fa4
        DB 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x1fa9 | st2@ (57,0x2e8c) park @0x1fb1
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 012h ; 0x1fb7 | st3@ (1,0x4106) park @0x1fbd
        DB 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h ; 0x1fc5
        DB 074h, 01bh, 01eh, 068h, 01ch, 035h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x1fd3 | st3@ (29,0x1963) park @0x1fda
        DB 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h, 034h, 000h ; 0x1fe1
        DB 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh ; 0x1fef | st3@ (40,0x0cad) park @0x1ffc
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 03bh, 056h, 00ch, 075h, 02ch, 03bh, 046h, 00ah ; 0x1ffd
        DB 075h, 027h, 056h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x200b
        DB 077h, 022h, 026h, 0ffh, 077h, 020h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah ; 0x2019 | st3@ (4,0x16b2) park @0x2020
        DB 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h, 034h, 08bh ; 0x2027
        DB 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 075h ; 0x2035
        DB 00ch, 01eh, 068h, 049h, 035h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh ; 0x2043 | st3@ (29,0x1963) park @0x2049
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x2051 | st2@ (57,0x2e8c) park @0x2056
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00eh, 08bh, 0c6h, 003h ; 0x205f | st3@ (1,0x4106) park @0x2062
        DB 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 074h, 01bh, 01eh ; 0x206d
        DB 068h, 066h, 035h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 0c6h, 003h ; 0x207b | st3@ (29,0x1963) park @0x207f
        DB 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h, 034h, 000h, 000h, 056h, 0ffh ; 0x2089
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01eh, 026h, 0ffh ; 0x2097
        DB 077h, 01ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 08bh, 0d6h, 003h, 0d2h ; 0x20a5 | st3@ (37,0x1ebc) park @0x20a8
        DB 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h, 034h, 056h, 0c4h, 05eh, 006h, 026h ; 0x20b3
        DB 0ffh, 077h, 02eh, 026h, 0ffh, 077h, 02ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x20c1 | st3@ (47,0x0f8f) park @0x20c9
        DB 006h, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h, 034h ; 0x20cf
        DB 056h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 022h ; 0x20dd
        DB 026h, 0ffh, 077h, 020h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 08bh, 0d6h ; 0x20eb | st3@ (4,0x187e) park @0x20f0
        DB 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h, 034h, 08bh, 0c6h, 003h ; 0x20f9
        DB 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 075h, 00ch, 01eh ; 0x2107
        DB 068h, 093h, 035h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh ; 0x2115 | st3@ (29,0x1963) park @0x2119
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2123 | st2@ (57,0x2e8c) park @0x2126
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00eh, 08bh, 0c6h, 003h, 0c0h, 0c4h ; 0x2131 | st3@ (1,0x4106) park @0x2132
        DB 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 074h, 01bh, 01eh, 068h, 0b0h ; 0x213f
        DB 035h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 0c6h, 003h, 0c0h, 0c4h ; 0x214d | st3@ (29,0x1963) park @0x214f
        DB 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h, 034h, 000h, 000h, 056h, 0ffh, 076h, 00ch ; 0x215b
        DB 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01eh, 026h, 0ffh, 077h, 01ch ; 0x2169
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh ; 0x2177 | st3@ (37,0x1f74) park @0x2178
        DB 006h, 003h, 0dah, 026h, 001h, 047h, 034h, 056h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x2185
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h, 09ah, 0ffh, 0ffh ; 0x2193 | st3@ (4,0x190b) park @0x219f
        DB 000h, 000h, 083h, 0c4h, 00ah, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah ; 0x21a1
        DB 026h, 001h, 047h, 034h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h ; 0x21af
        DB 083h, 07fh, 034h, 000h, 075h, 00ch, 01eh, 068h, 0ddh, 035h, 09ah, 0ffh, 0ffh, 000h ; 0x21bd | st3@ (29,0x1963) park @0x21c8
        DB 000h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x21cb

SEG50C  ENDS
        END
