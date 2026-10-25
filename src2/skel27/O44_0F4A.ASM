; O44_0F4A.ASM - MAIN16.DLL ord-44 cell [0x0f4a,0x1417) (1229 B of 17498; seg 44 gid 0x1158, 3 fns [0x0f4a..0x1417] + 4 inter-fn runs).
; Segment md5 45e64cab508f37b1dcd8e360148eea8e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 69: st2 x6, st3 x41, st5 x22; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; MINT x1 (the landed-EMITTED law; the w4c ord-29 / w4d
; ord-42 precedents; the 003-w4c/w4d sec.5
; pre-authorization CONFIRMED by this lane's live EXTRN
; sweep):
;   @Op44_2c2b$qnv  x1: TB9BCC6 (EXTRN line 16; the
;       EMITTED `call FAR PTR @Op44_2c2b$qnv` row at
;       line 36)
; The demanding row is the EMITTED CALL FAR PTR st3 record
; ((44,0x2c2b)) from wired ord 28 at source offset 0x0bdc
; (the operand of the 0x9A opcode at 0x0bdb; generator
; re-verified the record from the NE fixup table).  The
; offset is a census6 fn start (generator-asserted).  The
; name binds today to the inert retf scaffold trios:
; EXT27AV.ASM (PUBLIC/label/DB lines 377-379; the LINK-A
; provider per S27CUT-A.RSP line 192) retires at wiring,
; name-matched, ATOMIC -- duplicate-public fatal
; otherwise; EXT27A.ASM (lines 408-410) is LINK-B-ONLY
; (S27CUT-B.RSP line 2) and STAYS -- the W3A law; link B
; never links the O44 cells, so its trio is inert there
; (its retirement joins any future link-B re-ticket
; round); EXT27AM carries NO @Op44 trio (checked).  A
; second landed row into (44,0x2c2b) -- ord 53, st3, soff
; 0x0724 -- rides PARKED at source (the O53_06FB
; annotation row; not a link demand) and re-binds at the
; record-parity passes.  The demanding EMITTED row
; re-resolves from the inert scaffold to REAL ord-44 code
; (consuming bytes untouched; only the provider side
; re-binds).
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
; WORD SEGDEF (start 0x0f4a even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.

        .286

SEG44C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG44C

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0f4a | st3@ (4,0x2908) park @0x0f4a
        DB 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0eah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0f58 | st3@ (44,0x4046) park @0x0f58
        DB 000h, 000h, 000h, 000h, 0cch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0f66 | st5@ (44,0x0f4a) park @0x0f72
        DB 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h ; 0x0f74
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 058h ; 0x0f82 | st2@ (57,0x2c14) park @0x0f85; st5@ (44,0x0f58) park @0x0f82
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh ; 0x0f90 | st3@ (55,0x0000) park @0x0f9d; st5@ (44,0x0f66) park @0x0f9a; st2@ (44,0x0000) park @0x0f97; st3@ (1,0x4106) park @0x0f92
        DB 0ffh, 000h, 000h, 066h, 0c7h, 046h, 0c8h, 000h, 000h, 000h, 000h, 0c7h, 046h, 0d8h ; 0x0f9e
        DB 006h, 000h, 066h, 06ah, 000h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0fac | st3@ (34,0x0e42) park @0x0fb7
        DB 000h, 083h, 0c4h, 008h, 016h, 08dh, 046h, 0a6h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0fba | st3@ (51,0x05a0) park @0x0fc4
        DB 083h, 0c4h, 004h, 06ah, 04bh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h ; 0x0fc8 | st3@ (1,0x402a) park @0x0fce
        DB 056h, 0ech, 089h, 046h, 0eah, 00bh, 0c2h, 074h, 03ah, 0c7h, 046h, 0d8h, 016h, 000h ; 0x0fd6
        DB 016h, 08dh, 046h, 0a6h, 050h, 016h, 08dh, 046h, 0eeh, 050h, 066h, 08bh, 046h, 00ah ; 0x0fe4
        DB 066h, 040h, 066h, 050h, 066h, 0ffh, 076h, 00ah, 066h, 06ah, 000h, 0ffh, 076h, 0ech ; 0x0ff2
        DB 0ffh, 076h, 0eah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 018h, 066h, 036h, 083h ; 0x1000 | st3@ (53,0x074b) park @0x1004
        DB 02eh, 010h, 000h, 007h, 0c7h, 046h, 0d8h, 00eh, 000h, 0ebh, 000h, 08bh, 056h, 0ech ; 0x100e
        DB 08bh, 046h, 0eah, 089h, 056h, 0cah, 089h, 046h, 0c8h, 066h, 083h, 07eh, 0c8h, 000h ; 0x101c
        DB 074h, 015h, 06ah, 001h, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h, 0ffh, 076h, 008h, 0ffh ; 0x102a
        DB 076h, 006h, 00eh, 0e8h, 0aeh, 0feh, 083h, 0c4h, 00ah, 06ah, 002h, 016h, 08dh, 046h ; 0x1038
        DB 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 046h, 0cch, 036h ; 0x1046 | st3@ (34,0x0f3c) park @0x1049
        DB 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h ; 0x1054 | st3@ (44,0x406c) park @0x105e
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1062 | st3@ (44,0x408e) park @0x106c
        DB 087h, 020h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1070
        DB 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x107e
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h ; 0x108c | st5@ (44,0x105e) park @0x108e
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x109a | st2@ (57,0x2c14) park @0x10a1; st5@ (44,0x106c) park @0x109e
        DB 08eh, 0d8h, 0b8h, 032h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 014h ; 0x10a8 | st3@ (1,0x4106) park @0x10ae
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h, 07eh ; 0x10b6 | st3@ (55,0x0000) park @0x10bd; st5@ (44,0x107a) park @0x10ba; st2@ (44,0x0000) park @0x10b7
        DB 00ah, 000h, 00fh, 085h, 095h, 000h, 066h, 0c7h, 046h, 0d0h, 000h, 000h, 000h, 000h ; 0x10c4
        DB 00bh, 0f6h, 07ch, 032h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 006h, 066h, 026h, 03bh ; 0x10d2
        DB 047h, 00ch, 073h, 024h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0cch, 066h, 0ffh ; 0x10e0
        DB 076h, 0cch, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x10ee | st3@ (24,0x0ec1) park @0x10fb
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0d2h, 089h, 046h, 0d0h, 06ah, 025h ; 0x10fc
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x110a | st3@ (1,0x402a) park @0x110b
        DB 00bh, 0c2h, 074h, 039h, 0c7h, 046h, 0e4h, 00eh, 000h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x1118
        DB 077h, 04ah, 026h, 0ffh, 077h, 048h, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d0h, 066h, 00fh ; 0x1126
        DB 0bfh, 046h, 012h, 066h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh ; 0x1134 | st3@ (52,0x15da) park @0x1140
        DB 000h, 000h, 083h, 0c4h, 010h, 066h, 036h, 083h, 02eh, 010h, 000h, 003h, 0c7h, 046h ; 0x1142
        DB 0e4h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 0ebh, 04fh, 0ebh ; 0x1150
        DB 053h, 06ah, 019h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0f8h ; 0x115e | st3@ (1,0x402a) park @0x1162
        DB 089h, 046h, 0f6h, 00bh, 0c2h, 074h, 033h, 0c7h, 046h, 0e4h, 01eh, 000h, 066h, 08bh ; 0x116c
        DB 046h, 00eh, 066h, 040h, 066h, 050h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh ; 0x117a
        DB 076h, 00ah, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1188 | st3@ (52,0x14e7) park @0x1191
        DB 0c4h, 010h, 066h, 036h, 083h, 02eh, 010h, 000h, 003h, 0c7h, 046h, 0e4h, 016h, 000h ; 0x1196
        DB 0ebh, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 089h, 056h, 0d6h, 089h, 046h, 0d4h ; 0x11a4
        DB 06ah, 001h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x11b2
        DB 00eh, 0e8h, 028h, 0fdh, 083h, 0c4h, 00ah, 08bh, 046h, 0d8h, 036h, 0a3h, 014h, 000h ; 0x11c0
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h ; 0x11ce | st3@ (44,0x40b0) park @0x11d6
        DB 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh ; 0x11dc
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h ; 0x11ea
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h ; 0x11f8 | st2@ (57,0x2c14) park @0x11fb; st5@ (44,0x11d6) park @0x11f8
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh ; 0x1206 | st3@ (55,0x0000) park @0x1213; st5@ (44,0x11e4) park @0x1210; st2@ (44,0x0000) park @0x120d; st3@ (1,0x4106) park @0x1208
        DB 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1214 | st3@ (51,0x1e3a) park @0x121e
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 068h, 06ah, 019h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1222 | st3@ (1,0x402a) park @0x122c
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 033h, 0c7h ; 0x1230
        DB 046h, 0e8h, 00eh, 000h, 066h, 08bh, 046h, 00eh, 066h, 040h, 066h, 050h, 066h, 0ffh ; 0x123e
        DB 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x124c
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 066h, 036h, 083h, 02eh, 010h, 000h ; 0x125a | st3@ (52,0x18f2) park @0x125b
        DB 003h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah ; 0x1268
        DB 089h, 056h, 0dah, 089h, 046h, 0d8h, 06ah, 001h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h ; 0x1276
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 05eh, 0fch, 083h, 0c4h, 00ah, 08bh ; 0x1284
        DB 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh ; 0x1292 | st3@ (4,0x2908) park @0x129f
        DB 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h ; 0x12a0 | st3@ (20,0x1e39) park @0x12a9
        DB 000h, 0deh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0d2h, 0ffh, 000h ; 0x12ae | st3@ (20,0x1e91) park @0x12b3
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0c2h, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x12bc | st3@ (4,0x2908) park @0x12bd
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0b2h, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x12ca | st3@ (4,0x2908) park @0x12cb
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0a2h, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x12d8 | st3@ (4,0x2908) park @0x12d9
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 092h, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x12e6 | st3@ (4,0x2908) park @0x12e7
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 082h, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x12f4 | st3@ (4,0x2908) park @0x12f5
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 072h, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x1302 | st3@ (4,0x2908) park @0x1303
        DB 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 06eh, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x1310 | st3@ (44,0x40d3) park @0x1311
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 002h, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x131e | st3@ (4,0x2908) park @0x131f
        DB 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 06ah, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x132c | st3@ (44,0x40d3) park @0x132d
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 002h, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x133a | st3@ (4,0x2908) park @0x133b
        DB 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 066h, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x1348 | st3@ (44,0x40d3) park @0x1349
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 002h, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x1356 | st3@ (4,0x2908) park @0x1357
        DB 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 062h, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x1364 | st3@ (44,0x40d3) park @0x1365
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 002h, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x1372 | st3@ (4,0x2908) park @0x1373
        DB 000h, 000h, 000h, 000h, 000h, 044h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x1380 | st5@ (44,0x129f) park @0x138d
        DB 0ffh, 006h, 000h, 005h, 000h, 010h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 014h ; 0x138e | st5@ (44,0x12cb) park @0x1395
        DB 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 014h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h ; 0x139c | st5@ (44,0x12e7) park @0x13a5; st5@ (44,0x12d9) park @0x139d
        DB 000h, 014h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 014h, 000h, 0ffh, 0ffh, 00eh ; 0x13aa | st5@ (44,0x1303) park @0x13b5; st5@ (44,0x12f5) park @0x13ad
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 036h, 000h, 005h, 000h, 014h, 000h, 0ffh ; 0x13b8 | st5@ (44,0x1311) park @0x13c5
        DB 0ffh, 03eh, 000h, 005h, 000h, 014h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 000h ; 0x13c6 | st5@ (44,0x131f) park @0x13cd
        DB 000h, 0ffh, 0ffh, 04eh, 000h, 005h, 000h, 014h, 000h, 0ffh, 0ffh, 056h, 000h, 005h ; 0x13d4 | st5@ (44,0x132d) park @0x13dd
        DB 000h, 014h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 066h ; 0x13e2 | st5@ (44,0x133b) park @0x13e5
        DB 000h, 005h, 000h, 014h, 000h, 0ffh, 0ffh, 06eh, 000h, 005h, 000h, 014h, 000h, 0ffh ; 0x13f0 | st5@ (44,0x1349) park @0x13f5; st5@ (44,0x1357) park @0x13fd
        DB 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 07eh, 000h, 005h, 000h, 010h ; 0x13fe
        DB 000h, 0ffh, 0ffh, 086h, 000h, 005h, 000h, 010h, 000h, 0ffh, 0ffh ; 0x140c | st5@ (44,0x1373) park @0x1415; st5@ (44,0x1365) park @0x140d

SEG44C  ENDS
        END
