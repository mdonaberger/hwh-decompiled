; O35_0F79.ASM - MAIN16.DLL ord-35 cell [0x0f79,0x135f) (998 B of 8886; seg 35 gid 0x1110, fn [0x1019,0x12cb) + head run [0x0f79,0x1019) + tail run [0x12cb,0x135f) - BYTE at the odd seam).
; Segment md5 ddea04e355d36d9b049708aed91ad18d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 58: st2 x2, st2+add x2, st3 x39, st5 x15; far-call sites 0.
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
; BYTE SEGDEF (start 0x0f79 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.

        .286

SEG35C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG35C

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0f79 | st3@ (4,0x2908) park @0x0f79
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0deh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0f87 | st3@ (4,0x2908) park @0x0f87
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0ceh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0f95 | st3@ (4,0x2908) park @0x0f95
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0beh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0fa3 | st3@ (4,0x2908) park @0x0fa3
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0aeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0fb1 | st3@ (4,0x2908) park @0x0fb1
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0fbf | st3@ (4,0x294a) park @0x0fbf
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0fcd | st3@ (4,0x294a) park @0x0fcd
        DB 000h, 000h, 000h, 000h, 090h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0fdb | st5@ (35,0x0f79) park @0x0fe7
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h ; 0x0fe9 | st5@ (35,0x0f87) park @0x0fef
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x0ff7 | st5@ (35,0x0f95) park @0x0ff7; st5@ (35,0x0fa3) park @0x0fff
        DB 004h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 02eh, 000h ; 0x1005 | st5@ (35,0x0fbf) park @0x100f; st5@ (35,0x0fb1) park @0x1007
        DB 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x1013 | st2@ (57,0x23f8) park @0x101a; st5@ (35,0x0fcd) park @0x1017
        DB 08eh, 0d8h, 0b8h, 08ah, 001h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 0b8h, 0ffh, 0ffh ; 0x1021 | st2@ (35,0x0000) park @0x102d; st3@ (1,0x4106) park @0x1027
        DB 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 08dh, 086h, 074h, 0feh, 016h, 050h ; 0x102f | st3@ (55,0x0000) park @0x1033; st5@ (35,0x0fdb) park @0x1030
        DB 01eh, 068h, 0f8h, 023h, 0b9h, 000h, 001h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h ; 0x103d | st3@ (1,0x47c9) park @0x1045
        DB 09ch, 006h, 000h, 066h, 06ah, 000h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh ; 0x104b | st3@ (34,0x0e42) park @0x1057
        DB 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 058h, 066h ; 0x1059
        DB 089h, 046h, 08ch, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 064h, 026h, 08bh, 077h, 004h ; 0x1067
        DB 066h, 083h, 03eh, 006h, 021h, 02ch, 075h, 00fh, 083h, 0feh, 02bh, 07ch, 008h, 083h ; 0x1075
        DB 0feh, 02fh, 07fh, 003h, 083h, 0c6h, 018h, 0ebh, 00dh, 083h, 0feh, 03eh, 07ch, 008h ; 0x1083
        DB 083h, 0feh, 042h, 07fh, 003h, 083h, 0c6h, 005h, 0ffh, 076h, 08ch, 056h, 06ah, 012h ; 0x1091
        DB 01eh, 068h, 01dh, 026h, 016h, 08dh, 086h, 074h, 0feh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x109f | st3@ (1,0x2bdf) park @0x10aa
        DB 000h, 083h, 0c4h, 00eh, 089h, 046h, 08ah, 083h, 07eh, 08ah, 0ffh, 075h, 032h, 066h ; 0x10ad
        DB 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh ; 0x10bb | st5@ (8,0x1bf3) park @0x10c7; st2@ (8,0x1bf3) park @0x10c4
        DB 066h, 06ah, 000h, 016h, 08dh, 046h, 088h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x10c9 | st3@ (54,0x0f2e) park @0x10d2
        DB 0c4h, 004h, 08dh, 046h, 088h, 016h, 050h, 068h, 000h, 000h, 068h, 0bfh, 01bh, 09ah ; 0x10d7 | st2@ (8,0x1bbf) park @0x10df
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ah, 0c7h, 046h, 09ch, 00eh, 000h, 016h, 08dh ; 0x10e5 | st3@ (55,0x18c9) park @0x10e5
        DB 086h, 074h, 0feh, 050h, 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x10f3 | st3@ (34,0x0e42) park @0x10fd
        DB 083h, 0c4h, 008h, 052h, 050h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x1101 | st3@ (34,0x1486) park @0x110c
        DB 000h, 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh ; 0x110f | st3@ (34,0x0f3c) park @0x111b
        DB 000h, 000h, 083h, 0c4h, 006h, 066h, 0c7h, 046h, 084h, 000h, 000h, 000h, 000h, 0e9h ; 0x111d
        DB 00ch, 001h, 066h, 08bh, 046h, 084h, 066h, 089h, 086h, 07ch, 0ffh, 066h, 0ffh, 0b6h ; 0x112b
        DB 07ch, 0ffh, 08bh, 046h, 00ah, 005h, 044h, 000h, 0ffh, 076h, 00ch, 050h, 09ah, 0ffh ; 0x1139 | st3@ (24,0x0ec1) park @0x1146
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 082h, 089h, 046h, 080h, 066h, 08bh ; 0x1147
        DB 046h, 084h, 066h, 089h, 086h, 078h, 0ffh, 066h, 0ffh, 0b6h, 078h, 0ffh, 08bh, 046h ; 0x1155
        DB 00ah, 005h, 054h, 000h, 0ffh, 076h, 00ch, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1163 | st3@ (24,0x0ec1) park @0x116c
        DB 0c4h, 008h, 089h, 096h, 076h, 0ffh, 089h, 086h, 074h, 0ffh, 0c4h, 09eh, 074h, 0ffh ; 0x1171
        DB 026h, 0ffh, 077h, 015h, 01eh, 068h, 02fh, 026h, 016h, 08dh, 086h, 074h, 0feh, 050h ; 0x117f
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0c7h, 046h, 09ch, 016h, 000h, 016h ; 0x118d | st3@ (1,0x2bdf) park @0x118e
        DB 08dh, 086h, 074h, 0feh, 050h, 016h, 08dh, 046h, 0ceh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x119b | st3@ (34,0x0e42) park @0x11a6
        DB 000h, 083h, 0c4h, 008h, 052h, 050h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh ; 0x11a9 | st3@ (34,0x1486) park @0x11b5
        DB 000h, 000h, 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h, 0ceh, 050h, 09ah, 0ffh ; 0x11b7 | st3@ (34,0x0f3c) park @0x11c4
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c4h, 05eh, 080h, 026h, 0ffh, 077h, 008h, 0c4h ; 0x11c5
        DB 05eh, 080h, 026h, 0ffh, 077h, 006h, 0c4h, 05eh, 080h, 026h, 0ffh, 077h, 004h, 0c4h ; 0x11d3
        DB 05eh, 080h, 026h, 0ffh, 037h, 0c4h, 05eh, 080h, 026h, 0ffh, 077h, 002h, 01eh, 068h ; 0x11e1
        DB 035h, 026h, 016h, 08dh, 086h, 074h, 0feh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x11ef | st3@ (1,0x2bdf) park @0x11f8
        DB 0c4h, 012h, 0c7h, 046h, 09ch, 01eh, 000h, 016h, 08dh, 086h, 074h, 0feh, 050h, 016h ; 0x11fd
        DB 08dh, 046h, 0beh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h ; 0x120b | st3@ (34,0x0e42) park @0x1210
        DB 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 06ah ; 0x1219 | st3@ (34,0x1486) park @0x121f
        DB 002h, 016h, 08dh, 046h, 0beh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x1227 | st3@ (34,0x0f3c) park @0x122e
        DB 066h, 0ffh, 046h, 084h, 066h, 08bh, 046h, 084h, 066h, 03bh, 046h, 08ch, 00fh, 082h ; 0x1235
        DB 0e8h, 0feh, 0c7h, 046h, 09ch, 026h, 000h, 01eh, 068h, 04fh, 026h, 016h, 08dh, 046h ; 0x1243
        DB 0aeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 016h, 08dh ; 0x1251 | st3@ (34,0x0e42) park @0x1254
        DB 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 06ah, 002h, 016h ; 0x125f | st3@ (34,0x1486) park @0x1263
        DB 08dh, 046h, 0aeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h ; 0x126d | st3@ (34,0x0f3c) park @0x1272
        DB 09ch, 02eh, 000h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x127b
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h ; 0x1289 | st3@ (34,0x0fa8) park @0x128a
        DB 0c7h, 046h, 09ch, 036h, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h ; 0x1297
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 09ch, 02eh, 000h, 083h ; 0x12a5 | st3@ (34,0x0f3c) park @0x12a6
        DB 046h, 0aah, 004h, 083h, 056h, 0ach, 000h, 08bh, 046h, 090h, 036h, 0a3h, 014h, 000h ; 0x12b3
        DB 058h, 05ah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h ; 0x12c1 | st3@ (4,0x2908) park @0x12cb
        DB 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0deh, 0ffh ; 0x12cf | st3@ (4,0x2908) park @0x12d5
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0ceh, 0ffh ; 0x12dd | st3@ (4,0x2908) park @0x12e3
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0beh, 0ffh ; 0x12eb | st3@ (4,0x2908) park @0x12f1
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0aeh, 0ffh ; 0x12f9 | st3@ (4,0x2908) park @0x12ff
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h ; 0x1307 | st3@ (4,0x294a) park @0x130d
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h ; 0x1315 | st3@ (4,0x294a) park @0x131b
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 090h, 0ffh, 000h, 000h ; 0x1323
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 008h, 000h, 0ffh, 0ffh ; 0x1331 | st5@ (35,0x12e3) park @0x133d; st5@ (35,0x12cb) park @0x1335
        DB 006h, 000h, 005h, 000h, 008h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 008h, 000h ; 0x133f | st5@ (35,0x12f1) park @0x1345
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 008h, 000h, 0ffh, 0ffh, 026h, 000h, 005h, 000h ; 0x134d | st5@ (35,0x130d) park @0x1355; st5@ (35,0x12ff) park @0x134d
        DB 008h, 000h, 0ffh, 0ffh                          ; 0x135b | st5@ (35,0x131b) park @0x135d

SEG35C  ENDS
        END
