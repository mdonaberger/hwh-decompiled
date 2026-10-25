; O50_1941.ASM - MAIN16.DLL ord-50 cell [0x1941,0x1d87) (1094 B of 9128; seg 50 gid 0x1188, 8 fns [0x1941..0x1d87] + 0 inter-fn runs - BYTE at the odd seam).
; Segment md5 35eedf7f54f01520dca4ac134fb05eaa. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 40: st2 x8, st3 x32; far-call sites 0.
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
; BYTE SEGDEF (start 0x1941 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4c, org run 20261024-0705, lane W4c.

        .286

SEG50C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG50C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1941 | st3@ (1,0x4106) park @0x194e; st2@ (57,0x2e8c) park @0x1942
        DB 0ffh, 000h, 000h, 056h, 08bh, 076h, 00eh, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h ; 0x194f
        DB 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 074h, 01bh, 01eh, 068h, 0cch, 032h, 09ah ; 0x195d
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h ; 0x196b | st3@ (29,0x1963) park @0x196b
        DB 003h, 0d8h, 026h, 0c7h, 047h, 034h, 000h, 000h, 056h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x1979
        DB 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01ah, 026h, 0ffh, 077h, 018h, 09ah, 0ffh ; 0x1987 | st3@ (16,0x063d) park @0x1994
        DB 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h ; 0x1995
        DB 0dah, 026h, 001h, 047h, 034h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h ; 0x19a3
        DB 026h, 083h, 07fh, 034h, 000h, 075h, 00ch, 01eh, 068h, 0f9h, 032h, 09ah, 0ffh, 0ffh ; 0x19b1 | st3@ (29,0x1963) park @0x19bd
        DB 000h, 000h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x19bf | st2@ (57,0x2e8c) park @0x19ca
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h ; 0x19cd | st3@ (1,0x4106) park @0x19d6
        DB 08bh, 076h, 016h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h ; 0x19db
        DB 07fh, 034h, 000h, 074h, 01bh, 01eh, 068h, 016h, 033h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x19e9 | st3@ (29,0x1963) park @0x19f3
        DB 083h, 0c4h, 004h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h ; 0x19f7
        DB 047h, 034h, 000h, 000h, 056h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h ; 0x1a05
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x1a13
        DB 077h, 01eh, 026h, 0ffh, 077h, 01ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 012h ; 0x1a21 | st3@ (37,0x1254) park @0x1a28
        DB 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h, 034h, 08bh ; 0x1a2f
        DB 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 075h ; 0x1a3d
        DB 00ch, 01eh, 068h, 043h, 033h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh ; 0x1a4b | st3@ (29,0x1963) park @0x1a51
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1a59 | st2@ (57,0x2e8c) park @0x1a5e
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh ; 0x1a67 | st3@ (1,0x4106) park @0x1a6a
        DB 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01eh, 026h, 0ffh, 077h, 01ch, 09ah ; 0x1a75
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x1a83 | st2@ (57,0x2e8c) park @0x1a8f; st3@ (37,0x1058) park @0x1a83
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1a91 | st3@ (1,0x4106) park @0x1a9b
        DB 056h, 057h, 08bh, 07eh, 00eh, 08bh, 076h, 010h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh ; 0x1a9f
        DB 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 074h, 01bh, 01eh, 068h, 060h, 033h ; 0x1aad
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh ; 0x1abb | st3@ (29,0x1963) park @0x1abc
        DB 006h, 003h, 0d8h, 026h, 0c7h, 047h, 034h, 000h, 000h, 056h, 057h, 0ffh, 076h, 00ch ; 0x1ac9
        DB 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01eh, 026h, 0ffh, 077h, 01ch ; 0x1ad7
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh ; 0x1ae5 | st3@ (37,0x12bd) park @0x1ae6
        DB 006h, 003h, 0dah, 026h, 001h, 047h, 034h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah ; 0x1af3
        DB 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 03bh, 056h ; 0x1b01 | st3@ (40,0x0cad) park @0x1b06
        DB 00ch, 075h, 027h, 03bh, 046h, 00ah, 075h, 022h, 056h, 057h, 0c4h, 05eh, 006h, 026h ; 0x1b0f
        DB 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1b1d | st3@ (4,0x166e) park @0x1b25
        DB 008h, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h, 034h ; 0x1b2b
        DB 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h ; 0x1b39
        DB 075h, 00ch, 01eh, 068h, 08dh, 033h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x1b47 | st3@ (29,0x1963) park @0x1b4e
        DB 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x1b55 | st2@ (57,0x2e8c) park @0x1b5c
        DB 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 012h, 08bh ; 0x1b63 | st3@ (1,0x4106) park @0x1b68
        DB 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 074h ; 0x1b71
        DB 01bh, 01eh, 068h, 0aah, 033h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh ; 0x1b7f | st3@ (29,0x1963) park @0x1b85
        DB 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h, 034h, 000h, 000h ; 0x1b8d
        DB 056h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h ; 0x1b9b
        DB 05eh, 006h, 026h, 0ffh, 077h, 01eh, 026h, 0ffh, 077h, 01ch, 09ah, 0ffh, 0ffh, 000h ; 0x1ba9 | st3@ (37,0x11f1) park @0x1bb4
        DB 000h, 083h, 0c4h, 00eh, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h ; 0x1bb7
        DB 001h, 047h, 034h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h ; 0x1bc5
        DB 07fh, 034h, 000h, 075h, 00ch, 01eh, 068h, 0d7h, 033h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1bd3 | st3@ (29,0x1963) park @0x1bdd
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x1be1 | st2@ (57,0x2e8c) park @0x1bea
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h ; 0x1bef | st3@ (1,0x4106) park @0x1bf6
        DB 00eh, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h ; 0x1bfd
        DB 000h, 074h, 01bh, 01eh, 068h, 0f4h, 033h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1c0b | st3@ (29,0x1963) park @0x1c13
        DB 004h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h, 034h ; 0x1c19
        DB 000h, 000h, 056h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x1c27
        DB 077h, 01eh, 026h, 0ffh, 077h, 01ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah ; 0x1c35 | st3@ (37,0x1194) park @0x1c3c
        DB 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h, 034h, 08bh ; 0x1c43
        DB 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 075h ; 0x1c51
        DB 00ch, 01eh, 068h, 021h, 034h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh ; 0x1c5f | st3@ (29,0x1963) park @0x1c65
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1c6d | st2@ (57,0x2e8c) park @0x1c72
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00eh, 08bh, 0c6h, 003h ; 0x1c7b | st3@ (1,0x4106) park @0x1c7e
        DB 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 074h, 01bh, 01eh ; 0x1c89
        DB 068h, 03eh, 034h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 0c6h, 003h ; 0x1c97 | st3@ (29,0x1963) park @0x1c9b
        DB 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h, 034h, 000h, 000h, 056h, 0ffh ; 0x1ca5
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01eh, 026h, 0ffh ; 0x1cb3
        DB 077h, 01ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 08bh, 0d6h, 003h, 0d2h ; 0x1cc1 | st3@ (37,0x1137) park @0x1cc4
        DB 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h, 034h, 08bh, 0c6h, 003h, 0c0h, 0c4h ; 0x1ccf
        DB 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 075h, 00ch, 01eh, 068h, 06bh ; 0x1cdd
        DB 034h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x1ceb | st3@ (29,0x1963) park @0x1ced
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1cf9 | st3@ (1,0x4106) park @0x1d06; st2@ (57,0x2e8c) park @0x1cfa
        DB 0ffh, 000h, 000h, 056h, 08bh, 076h, 012h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h ; 0x1d07
        DB 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 074h, 01bh, 01eh, 068h, 088h, 034h, 09ah ; 0x1d15
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h ; 0x1d23 | st3@ (29,0x1963) park @0x1d23
        DB 003h, 0d8h, 026h, 0c7h, 047h, 034h, 000h, 000h, 056h, 0ffh, 076h, 010h, 0ffh, 076h ; 0x1d31
        DB 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01eh ; 0x1d3f
        DB 026h, 0ffh, 077h, 01ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00eh, 08bh, 0d6h ; 0x1d4d | st3@ (37,0x1ace) park @0x1d52
        DB 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h, 034h, 08bh, 0c6h, 003h ; 0x1d5b
        DB 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h, 075h, 00ch, 01eh ; 0x1d69
        DB 068h, 0b5h, 034h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh ; 0x1d77 | st3@ (29,0x1963) park @0x1d7b
        DB 04dh, 0cbh                                      ; 0x1d85

SEG50C  ENDS
        END
