; O35_0850.ASM - MAIN16.DLL ord-35 cell [0x0850,0x0beb) (923 B of 8886; seg 35 gid 0x1110, fn [0x0850,0x08e4) + fn [0x08e4,0x0932) + fn [0x0932,0x09e4) + fn [0x09e4,0x0a91) + fn [0x0a91,0x0b3e) + fn [0x0b3e,0x0beb)).
; Segment md5 ddea04e355d36d9b049708aed91ad18d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 34: st2 x6, st2+add x2, st3 x26; far-call sites 0.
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
; WORD SEGDEF (start 0x0850 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.

        .286

SEG35C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG35C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x0850 | st3@ (1,0x4106) park @0x085d; st2@ (57,0x23f8) park @0x0851
        DB 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 068h, 09ah, 0ffh ; 0x085e | st3@ (1,0x402a) park @0x086b
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h ; 0x086c
        DB 074h, 058h, 0b8h, 002h, 000h, 066h, 098h, 066h, 050h, 06ah, 012h, 0ffh, 076h, 008h ; 0x087a
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h ; 0x0888 | st3@ (28,0x0f96) park @0x088c
        DB 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0fah, 021h, 0c4h, 05eh, 006h ; 0x0896 | st2@ (35,0x21f2) park @0x089a
        DB 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h, 047h, 018h, 05ah, 022h, 08bh, 046h ; 0x08a4 | st2@ (35,0x21f2) park @0x08a8
        DB 006h, 005h, 044h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x08b2 | st3@ (36,0x0279) park @0x08bb
        DB 0c4h, 004h, 08bh, 046h, 006h, 005h, 054h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x08c0 | st3@ (18,0x0315) park @0x08cd
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h ; 0x08ce
        DB 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x08dc | st2@ (57,0x23f8) park @0x08e5
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh ; 0x08ea | st3@ (1,0x4106) park @0x08f2
        DB 006h, 026h, 0c4h, 05fh, 064h, 026h, 0c4h, 05fh, 006h, 026h, 0ffh, 077h, 028h, 066h ; 0x08f8
        DB 068h, 073h, 06eh, 064h, 020h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0bch, 004h ; 0x0906
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h ; 0x0914
        DB 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0922
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch ; 0x0930 | st2@ (57,0x23f8) park @0x0933
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah ; 0x093e | st3@ (1,0x4106) park @0x0940
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 08bh, 046h, 006h, 005h, 054h, 000h, 0ffh, 076h ; 0x094c
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach ; 0x095a | st3@ (5,0x0b5b) park @0x095d
        DB 0d0h, 010h, 083h, 0c4h, 008h, 066h, 083h, 0f8h, 0ffh, 074h, 005h, 0b8h, 001h, 000h ; 0x0968
        DB 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 00ch, 01eh, 068h, 0f9h, 024h, 09ah, 0ffh ; 0x0976 | st3@ (29,0x1a6d) park @0x0983
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 066h, 0c7h, 046h, 0f6h, 000h, 000h, 000h, 000h ; 0x0984
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 08bh, 046h, 006h, 005h, 054h, 000h, 0ffh, 076h ; 0x0992
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0f8h, 089h ; 0x09a0 | st3@ (18,0x00dd) park @0x09a3
        DB 046h, 0f6h, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0f2h, 066h, 0ffh, 076h, 0f2h ; 0x09ae
        DB 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x09bc | st3@ (24,0x0ec1) park @0x09c7
        DB 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 00eh, 066h, 026h, 08bh, 01fh, 08eh, 0c2h, 066h ; 0x09ca
        DB 093h, 066h, 026h, 089h, 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x09d8 | st2@ (57,0x23f8) park @0x09e5
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h, 09ah, 0ffh, 0ffh ; 0x09e6 | st3@ (1,0x4106) park @0x09f2
        DB 000h, 000h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh ; 0x09f4
        DB 076h, 0fah, 08bh, 046h, 006h, 005h, 054h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x0a02 | st3@ (5,0x0b5b) park @0x0a0f
        DB 0ffh, 000h, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h ; 0x0a10
        DB 008h, 066h, 083h, 0f8h, 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h ; 0x0a1e
        DB 00ah, 0c0h, 075h, 00ch, 01eh, 068h, 02dh, 025h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0a2c | st3@ (29,0x1a6d) park @0x0a35
        DB 0c4h, 004h, 066h, 0c7h, 046h, 0f6h, 000h, 000h, 000h, 000h, 0ffh, 076h, 00ch, 0ffh ; 0x0a3a
        DB 076h, 00ah, 08bh, 046h, 006h, 005h, 054h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x0a48 | st3@ (18,0x00dd) park @0x0a55
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 08bh ; 0x0a56
        DB 046h, 0f6h, 066h, 089h, 046h, 0f2h, 066h, 0ffh, 076h, 0f2h, 08bh, 046h, 006h, 005h ; 0x0a64
        DB 044h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x0a72 | st3@ (24,0x0ec1) park @0x0a79
        DB 08bh, 05eh, 00eh, 08eh, 0c2h, 093h, 026h, 089h, 047h, 004h, 08dh, 066h, 0feh, 01fh ; 0x0a80
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x0a8e | st2@ (57,0x23f8) park @0x0a92
        DB 00ch, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h ; 0x0a9c | st3@ (1,0x4106) park @0x0a9f
        DB 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 08bh, 046h, 006h, 005h, 054h, 000h, 0ffh ; 0x0aaa
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh ; 0x0ab8 | st3@ (5,0x0b5b) park @0x0abc
        DB 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 083h, 0f8h, 0ffh, 074h, 005h, 0b8h, 001h ; 0x0ac6
        DB 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 00ch, 01eh, 068h, 064h, 025h, 09ah ; 0x0ad4
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 066h, 0c7h, 046h, 0f6h, 000h, 000h, 000h ; 0x0ae2 | st3@ (29,0x1a6d) park @0x0ae2
        DB 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 08bh, 046h, 006h, 005h, 054h, 000h, 0ffh ; 0x0af0
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0f8h ; 0x0afe | st3@ (18,0x00dd) park @0x0b02
        DB 089h, 046h, 0f6h, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0f2h, 066h, 0ffh, 076h ; 0x0b0c
        DB 0f2h, 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x0b1a | st3@ (24,0x0ec1) park @0x0b26
        DB 000h, 000h, 083h, 0c4h, 008h, 08bh, 05eh, 00eh, 08eh, 0c2h, 093h, 026h, 089h, 047h ; 0x0b28
        DB 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x0b36 | st2@ (57,0x23f8) park @0x0b3f
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 08bh ; 0x0b44 | st3@ (1,0x4106) park @0x0b4c
        DB 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 08bh, 046h ; 0x0b52
        DB 006h, 005h, 054h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h ; 0x0b60 | st3@ (5,0x0b5b) park @0x0b69
        DB 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 083h, 0f8h ; 0x0b6e
        DB 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 00ch ; 0x0b7c
        DB 01eh, 068h, 094h, 025h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 066h, 0c7h ; 0x0b8a | st3@ (29,0x1a6d) park @0x0b8f
        DB 046h, 0f6h, 000h, 000h, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 08bh, 046h ; 0x0b98
        DB 006h, 005h, 054h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0ba6 | st3@ (18,0x00dd) park @0x0baf
        DB 0c4h, 008h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 08bh, 046h, 0f6h, 066h, 089h ; 0x0bb4
        DB 046h, 0f2h, 066h, 0ffh, 076h, 0f2h, 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh, 076h ; 0x0bc2
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 05eh, 00eh, 08eh ; 0x0bd0 | st3@ (24,0x0ec1) park @0x0bd3
        DB 0c2h, 093h, 026h, 089h, 047h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0bde

SEG35C  ENDS
        END
