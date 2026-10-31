; O35_1B17.ASM - MAIN16.DLL ord-35 cell [0x1b17,0x20c0) (1449 B of 8886; seg 35 gid 0x1110, fn [0x1b5b,0x20c0) + head run [0x1b17,0x1b5b) - BYTE at the odd seam).
; Segment md5 ddea04e355d36d9b049708aed91ad18d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 75: st2 x2, st2+add x18, st3 x44, st5 x11; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op35_ rows in any
; skel27 cell; the landed inbound demand is 26
; records from 6 LANDED sources (by-st st2 3 / st3 23;
; distinct target offsets 16; top 0x21e2 x3, 0x1536 x3, 0x226a x3, 0x16c8 x2) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O35_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes; the wire lane
; owns the wire files): TASM /ml /t; the SEG35C block then the
; SEG44C block as the wave-W4E group, LINK A ONLY (S27CUT-A.RSP),
; in the FINAL W4 rank order recomputed from
; segments-manifest.json:
;   29(24) < 50(38) < 17(39) < 35(40) < 11(41) < 8(42) < 40(43)
;   < 4(44) < 42(45) < 44(46)   (Sigma 110,320 B; the full W4
;   wave)
; i.e. the O35_ block slots BETWEEN the O17 group and the O11
; group (current RSP lines 163/164) and the O44_ block slots
; AFTER the O42 group and BEFORE the T-cell tail (current lines
; 183/184; the O42_3DF9.OBJ+ row continues into the O44 block).
; GLOB-SORT HAZARD: O44_*/O35_* sort lexically BEFORE the
; O4_*/O3_* files ('4'/'5' < '_' at position 3), so a naive glob
; scatters the W4E band INTO the W4A/W3 blocks - the group order
; is EXPLICIT.  The pre-flight found NO PQ0E6E-class partial
; carrier for either segment - zero -zCSEG35C/-zCSEG44C tokens
; exist; the SEG27B.ASM stub bytes retire (SEG35C block lines
; 68-70, stub byte line 69; SEG44C block lines 125-127, stub
; byte line 126; empty SEGDEFs retained - the stub-byte
; retirement law; the SEG41C/SEG43C blocks in the same file are
; the in-file precedent).  The EXT27AV.ASM @Op44_2c2b$qnv trio
; (lines 377-379) retires name-matched, ATOMIC (the LINK-A
; provider; duplicate-public fatal otherwise); the EXT27A.ASM
; trio (lines 408-410) STAYS (LINK-B-ONLY, the W3A law).  See
; src2/target/w4e-manifest.md for the full choreography, the
; per-ord DD-flags note, census reconciliation, and the hub
; verdicts.
; BYTE SEGDEF (start 0x1b17 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.

        .286

SEG35C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG35C

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1b17 | st3@ (8,0x2197) park @0x1b21; st3@ (8,0x22c7) park @0x1b17
        DB 004h, 000h, 0deh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1b25 | st3@ (35,0x215f) park @0x1b2f
        DB 087h, 020h, 0dah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1b33
        DB 0bch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x1b41
        DB 018h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 018h, 000h, 0ffh, 0ffh, 0b8h, 0ffh ; 0x1b4f | st2@ (57,0x23f8) park @0x1b5c; st5@ (35,0x1b17) park @0x1b59; st5@ (35,0x1b2f) park @0x1b51
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 076h, 000h, 09ah, 0ffh, 0ffh ; 0x1b5d | st3@ (1,0x4106) park @0x1b69
        DB 000h, 000h, 056h, 057h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x1b6b | st3@ (55,0x0000) park @0x1b76; st5@ (35,0x1b3d) park @0x1b73; st2@ (35,0x0000) park @0x1b70
        DB 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 068h, 09ah, 0ffh, 0ffh, 000h ; 0x1b79 | st3@ (1,0x402a) park @0x1b84
        DB 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h ; 0x1b87
        DB 00dh, 005h, 0b8h, 002h, 000h, 066h, 098h, 066h, 050h, 06ah, 012h, 0ffh, 076h, 008h ; 0x1b95
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h ; 0x1ba3 | st3@ (28,0x0f96) park @0x1ba7
        DB 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0fah, 021h, 0c4h, 05eh, 006h ; 0x1bb1 | st2@ (35,0x21f2) park @0x1bb5
        DB 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h, 047h, 018h, 05ah, 022h, 08bh, 046h ; 0x1bbf | st2@ (35,0x21f2) park @0x1bc3
        DB 006h, 005h, 044h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1bcd | st3@ (36,0x0279) park @0x1bd6
        DB 0c4h, 004h, 08bh, 046h, 006h, 005h, 054h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x1bdb | st3@ (18,0x0315) park @0x1be8
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 008h ; 0x1be9
        DB 066h, 089h, 046h, 0b0h, 016h, 08dh, 046h, 0bah, 050h, 016h, 08dh, 046h, 0b4h, 050h ; 0x1bf7
        DB 016h, 08dh, 046h, 0b6h, 050h, 01eh, 068h, 07bh, 026h, 0ffh, 076h, 0b2h, 0ffh, 076h ; 0x1c05
        DB 0b0h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 014h, 08bh, 0f0h, 083h, 0feh, 003h ; 0x1c13 | st3@ (1,0x2c65) park @0x1c15
        DB 074h, 032h, 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h ; 0x1c21 | st2@ (8,0x1a05) park @0x1c2d
        DB 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 016h, 08dh, 046h, 0aeh, 050h, 09ah, 0ffh, 0ffh ; 0x1c2f | st3@ (54,0x0eeb) park @0x1c3b; st5@ (8,0x1a05) park @0x1c30
        DB 000h, 000h, 083h, 0c4h, 004h, 08dh, 046h, 0aeh, 016h, 050h, 068h, 000h, 000h, 068h ; 0x1c3d | st2@ (8,0x19d1) park @0x1c48
        DB 0d1h, 019h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ah, 066h, 083h, 03eh, 006h ; 0x1c4b | st3@ (55,0x18c9) park @0x1c4e
        DB 021h, 02ch, 075h, 055h, 083h, 07eh, 0b4h, 02bh, 07ch, 03dh, 083h, 07eh, 0b4h, 03dh ; 0x1c59
        DB 07fh, 037h, 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h ; 0x1c67 | st2@ (7,0x0fe5) park @0x1c73
        DB 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 066h, 06ah, 000h, 06ah, 000h, 016h, 08dh, 046h ; 0x1c75 | st5@ (7,0x0fe5) park @0x1c76
        DB 0a6h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 08dh, 046h, 0a6h, 016h ; 0x1c83 | st3@ (54,0x0e02) park @0x1c86
        DB 050h, 068h, 000h, 000h, 068h, 0b1h, 00fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1c91 | st3@ (55,0x18c9) park @0x1c99; st2@ (7,0x0fb1) park @0x1c93
        DB 01ah, 083h, 07eh, 0b4h, 043h, 07ch, 00ah, 083h, 07eh, 0b4h, 047h, 07fh, 004h, 083h ; 0x1c9f
        DB 06eh, 0b4h, 018h, 0ebh, 010h, 083h, 07eh, 0b4h, 043h, 07ch, 00ah, 083h, 07eh, 0b4h ; 0x1cad
        DB 047h, 07fh, 004h, 083h, 06eh, 0b4h, 005h, 06ah, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1cbb | st3@ (1,0x402a) park @0x1cc5
        DB 083h, 0c4h, 002h, 089h, 056h, 0dch, 089h, 046h, 0dah, 00bh, 0c2h, 074h, 024h, 0c7h ; 0x1cc9
        DB 046h, 0c8h, 00eh, 000h, 0ffh, 076h, 0b4h, 0ffh, 076h, 0dch, 0ffh, 076h, 0dah, 09ah ; 0x1cd7
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 036h, 083h, 02eh, 010h, 000h, 002h ; 0x1ce5 | st3@ (33,0x0f82) park @0x1ce5
        DB 0c7h, 046h, 0c8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0dch, 08bh, 046h, 0dah, 0c4h ; 0x1cf3
        DB 05eh, 006h, 026h, 089h, 057h, 066h, 026h, 089h, 047h, 064h, 083h, 046h, 0b0h, 009h ; 0x1d01
        DB 0c7h, 046h, 0c8h, 016h, 000h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x1d0f | st3@ (36,0x0279) park @0x1d1a
        DB 000h, 083h, 0c4h, 004h, 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1d1d | st3@ (18,0x0315) park @0x1d27
        DB 083h, 0c4h, 004h, 033h, 0ffh, 0e9h, 01eh, 003h, 016h, 08dh, 046h, 0b8h, 050h, 01eh ; 0x1d2b
        DB 068h, 08ah, 026h, 0ffh, 076h, 0b2h, 0ffh, 076h, 0b0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1d39 | st3@ (1,0x2c65) park @0x1d43
        DB 083h, 0c4h, 00ch, 08bh, 0f0h, 083h, 0feh, 001h, 074h, 032h, 066h, 06ah, 000h, 06ah ; 0x1d47
        DB 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h ; 0x1d55 | st5@ (8,0x1a05) park @0x1d5e; st2@ (8,0x1a05) park @0x1d5b
        DB 016h, 08dh, 046h, 0a4h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08dh ; 0x1d63 | st3@ (54,0x0eeb) park @0x1d69
        DB 046h, 0a4h, 016h, 050h, 068h, 000h, 000h, 068h, 0d1h, 019h, 09ah, 0ffh, 0ffh, 000h ; 0x1d71 | st3@ (55,0x18c9) park @0x1d7c; st2@ (8,0x19d1) park @0x1d76
        DB 000h, 083h, 0c4h, 01ah, 0ebh, 003h, 0ffh, 046h, 0b0h, 0c4h, 05eh, 0b0h, 026h, 08ah ; 0x1d7f
        DB 007h, 098h, 03dh, 020h, 000h, 074h, 0f1h, 0ebh, 003h, 0ffh, 046h, 0b0h, 0c4h, 05eh ; 0x1d8d
        DB 0b0h, 026h, 08ah, 007h, 098h, 03dh, 020h, 000h, 075h, 0f1h, 06ah, 00ah, 09ah, 0ffh ; 0x1d9b | st3@ (1,0x402a) park @0x1da8
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0a2h, 089h, 046h, 0a0h, 08bh, 046h ; 0x1da9
        DB 0a0h, 005h, 002h, 000h, 0ffh, 076h, 0a2h, 050h, 01eh, 068h, 08fh, 026h, 0ffh, 076h ; 0x1db7
        DB 0b2h, 0ffh, 076h, 0b0h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 08bh, 0f0h ; 0x1dc5 | st3@ (1,0x2c65) park @0x1dca
        DB 083h, 0feh, 001h, 074h, 032h, 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h ; 0x1dd3
        DB 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 016h, 08dh, 046h, 09eh, 050h ; 0x1de1 | st5@ (8,0x1a05) park @0x1de5; st2@ (8,0x1a05) park @0x1de2
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08dh, 046h, 09eh, 016h, 050h, 068h ; 0x1def | st3@ (54,0x0eeb) park @0x1df0
        DB 000h, 000h, 068h, 0d1h, 019h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ah, 0ebh ; 0x1dfd | st3@ (55,0x18c9) park @0x1e03; st2@ (8,0x19d1) park @0x1dfd
        DB 003h, 0ffh, 046h, 0b0h, 0c4h, 05eh, 0b0h, 026h, 08ah, 007h, 098h, 03dh, 020h, 000h ; 0x1e0b
        DB 074h, 0f1h, 0ebh, 003h, 0ffh, 046h, 0b0h, 0c4h, 05eh, 0b0h, 026h, 08ah, 007h, 098h ; 0x1e19
        DB 03dh, 020h, 000h, 075h, 0f1h, 0ffh, 076h, 0a2h, 0ffh, 076h, 0a0h, 01eh, 068h, 094h ; 0x1e27
        DB 026h, 0ffh, 076h, 0b2h, 0ffh, 076h, 0b0h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1e35 | st3@ (1,0x2c65) park @0x1e3d
        DB 00ch, 08bh, 0f0h, 083h, 0feh, 001h, 074h, 032h, 066h, 06ah, 000h, 06ah, 000h, 06ah ; 0x1e43
        DB 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 016h, 08dh ; 0x1e51 | st5@ (8,0x1a05) park @0x1e58; st2@ (8,0x1a05) park @0x1e55
        DB 046h, 09ch, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08dh, 046h, 09ch ; 0x1e5f | st3@ (54,0x0eeb) park @0x1e63
        DB 016h, 050h, 068h, 000h, 000h, 068h, 0d1h, 019h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1e6d | st3@ (55,0x18c9) park @0x1e76; st2@ (8,0x19d1) park @0x1e70
        DB 0c4h, 01ah, 0ebh, 003h, 0ffh, 046h, 0b0h, 0c4h, 05eh, 0b0h, 026h, 08ah, 007h, 098h ; 0x1e7b
        DB 03dh, 020h, 000h, 074h, 0f1h, 0ebh, 003h, 0ffh, 046h, 0b0h, 0c4h, 05eh, 0b0h, 026h ; 0x1e89
        DB 08ah, 007h, 098h, 03dh, 020h, 000h, 075h, 0f1h, 016h, 08dh, 046h, 09ah, 050h, 01eh ; 0x1e97
        DB 068h, 099h, 026h, 0ffh, 076h, 0b2h, 0ffh, 076h, 0b0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1ea5 | st3@ (1,0x2c65) park @0x1eaf
        DB 083h, 0c4h, 00ch, 08bh, 0f0h, 0c4h, 05eh, 0a0h, 08bh, 046h, 09ah, 026h, 089h, 047h ; 0x1eb3
        DB 004h, 083h, 0feh, 001h, 074h, 032h, 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah ; 0x1ec1
        DB 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 016h, 08dh, 046h, 098h ; 0x1ecf | st5@ (8,0x1a05) park @0x1ed4; st2@ (8,0x1a05) park @0x1ed1
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08dh, 046h, 098h, 016h, 050h ; 0x1edd | st3@ (54,0x0eeb) park @0x1edf
        DB 068h, 000h, 000h, 068h, 0d1h, 019h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ah ; 0x1eeb | st3@ (55,0x18c9) park @0x1ef2; st2@ (8,0x19d1) park @0x1eec
        DB 0ebh, 003h, 0ffh, 046h, 0b0h, 0c4h, 05eh, 0b0h, 026h, 08ah, 007h, 098h, 03dh, 020h ; 0x1ef9
        DB 000h, 074h, 0f1h, 0ebh, 003h, 0ffh, 046h, 0b0h, 0c4h, 05eh, 0b0h, 026h, 08ah, 007h ; 0x1f07
        DB 098h, 03dh, 020h, 000h, 075h, 0f1h, 08bh, 046h, 0a0h, 005h, 006h, 000h, 0ffh, 076h ; 0x1f15
        DB 0a2h, 050h, 01eh, 068h, 09eh, 026h, 0ffh, 076h, 0b2h, 0ffh, 076h, 0b0h, 09ah, 0ffh ; 0x1f23 | st3@ (1,0x2c65) park @0x1f30
        DB 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 08bh, 0f0h, 083h, 0feh, 001h, 074h, 032h, 066h ; 0x1f31
        DB 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh ; 0x1f3f | st5@ (8,0x1a05) park @0x1f4b; st2@ (8,0x1a05) park @0x1f48
        DB 066h, 06ah, 000h, 016h, 08dh, 046h, 096h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1f4d | st3@ (54,0x0eeb) park @0x1f56
        DB 0c4h, 004h, 08dh, 046h, 096h, 016h, 050h, 068h, 000h, 000h, 068h, 0d1h, 019h, 09ah ; 0x1f5b | st2@ (8,0x19d1) park @0x1f63
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ah, 0ebh, 003h, 0ffh, 046h, 0b0h, 0c4h, 05eh ; 0x1f69 | st3@ (55,0x18c9) park @0x1f69
        DB 0b0h, 026h, 08ah, 007h, 098h, 03dh, 020h, 000h, 074h, 0f1h, 0ebh, 003h, 0ffh, 046h ; 0x1f77
        DB 0b0h, 0c4h, 05eh, 0b0h, 026h, 08ah, 007h, 098h, 03dh, 020h, 000h, 075h, 0f1h, 08bh ; 0x1f85
        DB 046h, 0a0h, 005h, 008h, 000h, 0ffh, 076h, 0a2h, 050h, 01eh, 068h, 0a3h, 026h, 0ffh ; 0x1f93
        DB 076h, 0b2h, 0ffh, 076h, 0b0h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 08bh ; 0x1fa1 | st3@ (1,0x2c65) park @0x1fa7
        DB 0f0h, 083h, 0feh, 001h, 074h, 032h, 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah ; 0x1faf
        DB 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 016h, 08dh, 046h, 094h ; 0x1fbd | st5@ (8,0x1a05) park @0x1fc2; st2@ (8,0x1a05) park @0x1fbf
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08dh, 046h, 094h, 016h, 050h ; 0x1fcb | st3@ (54,0x0eeb) park @0x1fcd
        DB 068h, 000h, 000h, 068h, 0d1h, 019h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ah ; 0x1fd9 | st3@ (55,0x18c9) park @0x1fe0; st2@ (8,0x19d1) park @0x1fda
        DB 0ebh, 003h, 0ffh, 046h, 0b0h, 0c4h, 05eh, 0b0h, 026h, 08ah, 007h, 098h, 03dh, 020h ; 0x1fe7
        DB 000h, 074h, 0f1h, 0ebh, 003h, 0ffh, 046h, 0b0h, 0c4h, 05eh, 0b0h, 026h, 08ah, 007h ; 0x1ff5
        DB 098h, 03dh, 020h, 000h, 075h, 0f1h, 0ffh, 076h, 0b8h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x2003 | st3@ (12,0x0641) park @0x200d
        DB 083h, 0c4h, 002h, 089h, 056h, 092h, 089h, 046h, 090h, 066h, 08bh, 046h, 090h, 066h ; 0x2011
        DB 089h, 046h, 08ch, 0ffh, 076h, 08eh, 0ffh, 076h, 08ch, 016h, 08dh, 046h, 0deh, 050h ; 0x201f
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 08bh, 046h, 0a0h, 066h, 089h ; 0x202d | st3@ (5,0x095b) park @0x202e
        DB 046h, 088h, 0ffh, 076h, 08ah, 0ffh, 076h, 088h, 016h, 08dh, 046h, 0eeh, 050h, 09ah ; 0x203b
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 047h, 03bh, 07eh, 0bah, 00fh, 08ch, 0dbh ; 0x2049 | st3@ (5,0x095b) park @0x2049
        DB 0fch, 016h, 08dh, 046h, 0deh, 050h, 08bh, 046h, 006h, 005h, 054h, 000h, 0ffh, 076h ; 0x2057
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 016h, 08dh, 046h, 0eeh ; 0x2065 | st3@ (18,0x01b6) park @0x2068
        DB 050h, 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x2073 | st3@ (36,0x0141) park @0x207f
        DB 000h, 000h, 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh ; 0x2081 | st3@ (18,0x0039) park @0x208e
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah ; 0x208f
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh ; 0x209d | st3@ (36,0x0015) park @0x209d
        DB 046h, 0bch, 036h, 0a3h, 014h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 05fh, 05eh ; 0x20ab
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh        ; 0x20b9

SEG35C  ENDS
        END
