; O35_0000.ASM - MAIN16.DLL ord-35 cell [0x0000,0x0360) (864 B of 8886; seg 35 gid 0x1110, 4 fns [0x0000..0x0360] + 4 inter-fn runs).
; Segment md5 ddea04e355d36d9b049708aed91ad18d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 55: st2 x8, st2+add x2, st3 x33, st5 x12; far-call sites 0.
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
; WORD SEGDEF (start 0x0000 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.

        .286

SEG35C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG35C

; MINTS T2Ledger16 (readout 022): @Op35_0000$qnv - the seg-35 offset-0 anchor
; (zero image bytes: PUBLIC + LABEL at the cell start).
        PUBLIC  @Op35_0000$qnv
@Op35_0000$qnv  LABEL   BYTE

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0000 | st3@ (4,0x2908) park @0x0000
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x000e | st3@ (4,0x294a) park @0x000e
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x001c | st3@ (4,0x294a) park @0x001c
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x002a | st5@ (35,0x0000) park @0x0036
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h ; 0x0038 | st5@ (35,0x000e) park @0x003e
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh ; 0x0046 | st2@ (57,0x23f8) park @0x0049; st5@ (35,0x001c) park @0x0046
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh ; 0x0054 | st3@ (55,0x0000) park @0x0061; st5@ (35,0x002a) park @0x005e; st2@ (35,0x0000) park @0x005b; st3@ (1,0x4106) park @0x0056
        DB 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0062
        DB 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c7h ; 0x0070 | st3@ (34,0x0fa8) park @0x0076
        DB 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0eeh ; 0x007e
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h ; 0x008c | st3@ (34,0x1486) park @0x008e
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 056h, 008h ; 0x009a | st3@ (34,0x0fa8) park @0x009e
        DB 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh ; 0x00a8
        DB 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch ; 0x00b6 | st3@ (34,0x0f3c) park @0x00ba
        DB 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h ; 0x00c4
        DB 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh ; 0x00d2 | st3@ (4,0x2908) park @0x00de
        DB 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h ; 0x00e0 | st3@ (4,0x294a) park @0x00e8
        DB 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h ; 0x00ee | st3@ (4,0x294a) park @0x00f6
        DB 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh ; 0x00fc
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h ; 0x010a | st5@ (35,0x00de) park @0x0110
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh ; 0x0118 | st2@ (57,0x23f8) park @0x011b; st5@ (35,0x00f6) park @0x0118
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh ; 0x0126 | st3@ (55,0x0000) park @0x0133; st5@ (35,0x0104) park @0x0130; st2@ (35,0x0000) park @0x012d; st3@ (1,0x4106) park @0x0128
        DB 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x0134
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh ; 0x0142 | st3@ (34,0x0e42) park @0x014e
        DB 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x0150
        DB 0e8h, 0e7h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h ; 0x015e
        DB 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh ; 0x016c | st3@ (34,0x0f3c) park @0x0179
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah ; 0x017a
        DB 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah ; 0x0188
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh ; 0x0196 | st3@ (4,0x2908) park @0x019d
        DB 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h ; 0x01a4 | st3@ (4,0x294a) park @0x01a7
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h ; 0x01b2 | st3@ (4,0x294a) park @0x01b5
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h ; 0x01c0
        DB 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh ; 0x01ce | st2@ (57,0x23f8) park @0x01da; st5@ (35,0x01b5) park @0x01d7; st5@ (35,0x019d) park @0x01cf
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h ; 0x01dc | st3@ (1,0x4106) park @0x01e7
        DB 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h ; 0x01ea | st3@ (55,0x0000) park @0x01f2; st5@ (35,0x01c3) park @0x01ef; st2@ (35,0x0000) park @0x01ec
        DB 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0eeh, 050h ; 0x01f8
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh ; 0x0206 | st3@ (34,0x0e42) park @0x0207
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h ; 0x0214
        DB 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h ; 0x0222
        DB 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0230 | st3@ (34,0x0f3c) park @0x0238
        DB 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h ; 0x023e
        DB 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh ; 0x024c
        DB 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h ; 0x025a | st3@ (35,0x215f) park @0x025c
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x0268
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 018h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h ; 0x0276 | st2@ (57,0x23f8) park @0x0281; st5@ (35,0x025c) park @0x027e
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 03eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0284 | st3@ (1,0x4106) park @0x028e
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h, 07eh ; 0x0292 | st3@ (55,0x0000) park @0x0299; st5@ (35,0x026a) park @0x0296; st2@ (35,0x0000) park @0x0293
        DB 006h, 000h, 075h, 016h, 06ah, 068h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h ; 0x02a0 | st3@ (1,0x402a) park @0x02a7
        DB 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 0bfh, 001h, 0b8h, 002h ; 0x02ae
        DB 000h, 066h, 098h, 066h, 050h, 06ah, 012h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x02bc
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h ; 0x02ca | st3@ (28,0x0f96) park @0x02ca
        DB 000h, 000h, 026h, 0c7h, 007h, 0fah, 021h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah ; 0x02d8 | st2@ (35,0x21f2) park @0x02d8
        DB 000h, 000h, 026h, 0c7h, 047h, 018h, 05ah, 022h, 08bh, 046h, 006h, 005h, 044h, 000h ; 0x02e6 | st2@ (35,0x21f2) park @0x02e6
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h ; 0x02f4 | st3@ (36,0x0279) park @0x02f9
        DB 006h, 005h, 054h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0302 | st3@ (18,0x0315) park @0x030b
        DB 0c4h, 004h, 066h, 0c7h, 046h, 0d8h, 000h, 000h, 000h, 000h, 0e9h, 0e3h, 000h, 06ah ; 0x0310
        DB 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0d6h, 089h, 046h ; 0x031e | st3@ (1,0x402a) park @0x0320
        DB 0d4h, 066h, 08bh, 046h, 0d8h, 066h, 089h, 046h, 0cch, 066h, 0ffh, 076h, 0cch, 0ffh ; 0x032c
        DB 076h, 00eh, 0ffh, 076h, 00ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h ; 0x033a | st3@ (24,0x0ec1) park @0x0340
        DB 056h, 0d2h, 089h, 046h, 0d0h, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 09ah, 0ffh, 0ffh ; 0x0348 | st3@ (12,0x071c) park @0x0354
        DB 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0cah, 089h, 046h ; 0x0356

SEG35C  ENDS
        END
