; O35_0BEB.ASM - MAIN16.DLL ord-35 cell [0x0beb,0x0f79) (910 B of 8886; seg 35 gid 0x1110, 6 fns [0x0beb..0x0f79] + 1 inter-fn runs - BYTE at the odd seam).
; Segment md5 ddea04e355d36d9b049708aed91ad18d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 43: st2 x7, st3 x34, st5 x2; far-call sites 0.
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
; BYTE SEGDEF (start 0x0beb ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.

        .286

SEG35C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG35C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 014h, 000h, 09ah ; 0x0beb | st2@ (57,0x23f8) park @0x0bec
        DB 0ffh, 0ffh, 000h, 000h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h ; 0x0bf9 | st3@ (1,0x4106) park @0x0bf9
        DB 0fch, 0ffh, 076h, 0fah, 08bh, 046h, 006h, 005h, 054h, 000h, 0ffh, 076h, 008h, 050h ; 0x0c07
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h ; 0x0c15 | st3@ (5,0x0b5b) park @0x0c16
        DB 083h, 0c4h, 008h, 066h, 083h, 0f8h, 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h ; 0x0c23
        DB 033h, 0c0h, 00ah, 0c0h, 074h, 00ch, 01eh, 068h, 0c4h, 025h, 09ah, 0ffh, 0ffh, 000h ; 0x0c31 | st3@ (29,0x1a6d) park @0x0c3c
        DB 000h, 083h, 0c4h, 004h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0f6h, 0ffh, 076h ; 0x0c3f
        DB 0f8h, 0ffh, 076h, 0f6h, 08bh, 046h, 006h, 005h, 054h, 000h, 0ffh, 076h, 008h, 050h ; 0x0c4d
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 06ah, 00ah, 09ah, 0ffh, 0ffh, 000h ; 0x0c5b | st3@ (1,0x402a) park @0x0c66; st3@ (5,0x095b) park @0x0c5c
        DB 000h, 083h, 0c4h, 002h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 0ffh, 076h, 00ch, 0ffh ; 0x0c69
        DB 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 0f2h, 026h ; 0x0c77 | st3@ (12,0x11df) park @0x0c7a
        DB 089h, 047h, 004h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0c85 | st3@ (12,0x0764) park @0x0c8f
        DB 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh ; 0x0c93 | st3@ (12,0x07a4) park @0x0c9f
        DB 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0ca1 | st3@ (14,0x19f3) park @0x0ca9
        DB 008h, 0c4h, 05eh, 0f2h, 026h, 089h, 047h, 006h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0caf
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0f0h, 089h, 046h, 0eeh ; 0x0cbd | st3@ (12,0x071c) park @0x0cbe
        DB 0c4h, 05eh, 0eeh, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 0f2h, 026h, 089h, 047h, 008h ; 0x0ccb
        DB 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 03bh, 0c4h, 05eh, 0f2h, 026h, 089h, 047h, 002h ; 0x0cd9
        DB 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 039h, 0c4h, 05eh, 0f2h, 026h, 089h, 007h, 066h ; 0x0ce7
        DB 08bh, 046h, 0f2h, 066h, 089h, 046h, 0eah, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah, 08bh ; 0x0cf5
        DB 046h, 006h, 005h, 044h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0d03 | st3@ (5,0x095b) park @0x0d0d
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x0d11 | st2@ (57,0x23f8) park @0x0d1c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 014h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0d1f | st3@ (1,0x4106) park @0x0d29
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0d2d
        DB 08bh, 046h, 006h, 005h, 054h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0d3b | st3@ (5,0x0b5b) park @0x0d46
        DB 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h ; 0x0d49
        DB 083h, 0f8h, 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h ; 0x0d57
        DB 075h, 00ch, 01eh, 068h, 0efh, 025h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x0d65 | st3@ (29,0x1a6d) park @0x0d6c
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 08bh, 046h, 006h, 005h, 054h, 000h, 0ffh, 076h ; 0x0d73
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0f8h, 089h ; 0x0d81 | st3@ (18,0x00dd) park @0x0d84
        DB 046h, 0f6h, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0f2h, 066h, 0ffh, 076h, 0f2h ; 0x0d8f
        DB 08bh, 046h, 006h, 005h, 054h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0d9d | st3@ (5,0x0aa1) park @0x0da8
        DB 000h, 083h, 0c4h, 008h, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0eah, 066h, 0ffh ; 0x0dab
        DB 076h, 0eah, 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x0db9 | st3@ (5,0x0aa1) park @0x0dc6
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 0ffh, 076h ; 0x0dc7
        DB 0f0h, 0ffh, 076h, 0eeh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08dh, 066h ; 0x0dd5 | st3@ (1,0x3f8a) park @0x0dda
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h ; 0x0de3 | st3@ (35,0x2171) park @0x0de8
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h ; 0x0df1
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h ; 0x0dff | st5@ (35,0x0de8) park @0x0e0a
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h, 09ah, 0ffh ; 0x0e0d | st3@ (1,0x4106) park @0x0e1a; st2@ (57,0x23f8) park @0x0e0d
        DB 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0e1b | st3@ (55,0x0000) park @0x0e25; st5@ (35,0x0df6) park @0x0e22; st2@ (35,0x0000) park @0x0e1f
        DB 066h, 0c7h, 046h, 0d8h, 000h, 000h, 000h, 000h, 06ah, 001h, 06ah, 006h, 0ffh, 036h ; 0x0e29
        DB 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x0e37 | st3@ (44,0x1e01) park @0x0e3e
        DB 06ah, 019h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h ; 0x0e45 | st3@ (1,0x402a) park @0x0e48
        DB 046h, 0fah, 00bh, 0c2h, 074h, 033h, 0c7h, 046h, 0e8h, 00eh, 000h, 066h, 08bh, 046h ; 0x0e53
        DB 00ah, 066h, 040h, 066h, 050h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0e61
        DB 006h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0e6f | st3@ (52,0x13ec) park @0x0e77
        DB 010h, 066h, 036h, 083h, 02eh, 010h, 000h, 003h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh ; 0x0e7d
        DB 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0dah, 089h, 046h, 0d8h, 066h ; 0x0e8b
        DB 083h, 07eh, 0d8h, 000h, 074h, 018h, 06ah, 001h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h ; 0x0e99
        DB 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0ea7 | st3@ (44,0x0eec) park @0x0eb0
        DB 0c4h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 00ah, 0c0h, 074h, 014h, 06ah, 001h, 06ah ; 0x0eb5 | st3@ (51,0x03e4) park @0x0eb8
        DB 007h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0ec3 | st3@ (44,0x1e01) park @0x0ecd
        DB 083h, 0c4h, 008h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh ; 0x0ed1
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0edf | st2@ (57,0x23f8) park @0x0ee3
        DB 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h ; 0x0eed | st3@ (1,0x4106) park @0x0eef
        DB 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x0efb | st3@ (45,0x080f) park @0x0f02
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0f09 | st2@ (57,0x23f8) park @0x0f0e
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh ; 0x0f17 | st3@ (1,0x4106) park @0x0f1a
        DB 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0f25 | st3@ (45,0x080f) park @0x0f2d
        DB 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0f33 | st2@ (57,0x23f8) park @0x0f39
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0f41 | st3@ (1,0x4106) park @0x0f45
        DB 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0f4f | st3@ (45,0x080f) park @0x0f58
        DB 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h ; 0x0f5d
        DB 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x0f6b | st3@ (44,0x2a55) park @0x0f6e

SEG35C  ENDS
        END
