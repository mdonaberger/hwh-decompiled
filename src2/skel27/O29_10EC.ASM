; O29_10EC.ASM - MAIN16.DLL ord-29 cell [0x10ec,0x14f2) (1030 B of 6892; seg 29 gid 0x10e0, 5 fns [0x10ec..0x14f2] + 3 inter-fn runs).
; Segment md5 82cf222ac3d6b440c9afd31f38195e2e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 41: st2 x6, st3 x30, st5 x5; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; MINT x2 (the landed-EMITTED law; the w3e ord-51 nine-mint
; precedent): the live EXTRN sweep (record-type-checked,
; exact scaffold spelling) demands:
;   @Op29_1963$qnv  x9: O23_0442, O32_0D39, O34_1BEB,
;                   O45_05E8, O52_1662, O6_1005, O7_0876,
;                   O9_0B32, TF9613C4
;   @Op29_1a6d$qnv  x18: O19_074F, O19_1603, O23_025C,
;                   O23_129C, O25_09F3, O32_1A09, O34_0F3C,
;                   O34_14FA, O38_1786, O38_1901, O5_0000,
;                   O6_0726, O6_09CB, O6_0DCB, O6_1207,
;                   T0575878, T0878D13, T0D13F6B
; All demanding rows are EMITTED CALL FAR PTR st3 records
; ((29,0x1963) / (29,0x1a6d)) from the record-parity mint
; program in wired cells.  Both offsets are census6 fn
; starts (generator-asserted).  The names bind today to
; inert retf scaffold publics; the landing MINTS the real
; offset-pinned PUBLICs and the EXT27AV trios retire at
; wiring, name-matched, ATOMIC -- duplicate-public fatal
; otherwise: EXT27AV.ASM x2 (PUBLIC/label/DB at lines
; 331-333 1a6d, 368-370 1963).  EXT27A carries the
; identical 2 trios but is LINK-B-ONLY -- stays untouched
; (the W3A law); its retirement joins any future link-B
; re-ticket round.  The demanding EMITTED rows re-resolve
; from the inert scaffold to REAL ord-29 code (consuming
; bytes untouched; only the provider side re-binds).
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
; WORD SEGDEF (start 0x10ec even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4c, org run 20261024-0705, lane W4c.

        .286

SEG29C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG29C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x10ec | st3@ (1,0x4106) park @0x10f9; st2@ (57,0x2046) park @0x10ed
        DB 0ffh, 000h, 000h, 080h, 07eh, 00ah, 000h, 075h, 00fh, 0c4h, 05eh, 006h, 026h, 083h ; 0x10fa
        DB 07fh, 014h, 002h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 08bh ; 0x1108
        DB 046h, 006h, 005h, 08fh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1116 | st3@ (12,0x1a58) park @0x1120
        DB 083h, 0c4h, 006h, 080h, 07eh, 00ah, 000h, 074h, 00fh, 0c4h, 05eh, 006h, 026h, 083h ; 0x1124
        DB 07fh, 014h, 002h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 08bh ; 0x1132
        DB 046h, 006h, 005h, 085h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1140 | st3@ (12,0x1a58) park @0x114a
        DB 083h, 0c4h, 006h, 080h, 07eh, 00ah, 000h, 075h, 00fh, 0c4h, 05eh, 006h, 026h, 083h ; 0x114e
        DB 07fh, 014h, 002h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 08bh ; 0x115c
        DB 046h, 006h, 005h, 08fh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x116a | st3@ (12,0x1a8e) park @0x1174
        DB 083h, 0c4h, 006h, 080h, 07eh, 00ah, 000h, 074h, 00fh, 0c4h, 05eh, 006h, 026h, 083h ; 0x1178
        DB 07fh, 014h, 002h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 08bh ; 0x1186
        DB 046h, 006h, 005h, 085h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1194 | st3@ (12,0x1a8e) park @0x119e
        DB 083h, 0c4h, 006h, 080h, 07eh, 00ah, 000h, 075h, 00fh, 0c4h, 05eh, 006h, 026h, 083h ; 0x11a2
        DB 07fh, 014h, 002h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 08bh ; 0x11b0
        DB 046h, 006h, 005h, 05dh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x11be | st3@ (12,0x1a8e) park @0x11c8
        DB 083h, 0c4h, 006h, 080h, 07eh, 00ah, 000h, 075h, 00fh, 0c4h, 05eh, 006h, 026h, 083h ; 0x11cc
        DB 07fh, 014h, 001h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 08bh ; 0x11da
        DB 046h, 006h, 005h, 067h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x11e8 | st3@ (12,0x1a8e) park @0x11f2
        DB 083h, 0c4h, 006h, 080h, 07eh, 00ah, 000h, 075h, 00fh, 0c4h, 05eh, 006h, 026h, 083h ; 0x11f6
        DB 07fh, 014h, 002h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 08bh ; 0x1204
        DB 046h, 006h, 005h, 07bh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1212 | st3@ (12,0x1a8e) park @0x121c
        DB 083h, 0c4h, 006h, 080h, 07eh, 00ah, 000h, 075h, 00fh, 0c4h, 05eh, 006h, 026h, 083h ; 0x1220
        DB 07fh, 014h, 003h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 08bh ; 0x122e
        DB 046h, 006h, 005h, 071h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x123c | st3@ (12,0x1a8e) park @0x1246
        DB 083h, 0c4h, 006h, 080h, 07eh, 00ah, 000h, 075h, 00fh, 0c4h, 05eh, 006h, 026h, 083h ; 0x124a
        DB 07fh, 014h, 002h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 08bh ; 0x1258
        DB 046h, 006h, 005h, 099h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1266 | st3@ (12,0x1a8e) park @0x1270
        DB 083h, 0c4h, 006h, 080h, 07eh, 00ah, 000h, 075h, 00fh, 0c4h, 05eh, 006h, 026h, 083h ; 0x1274
        DB 07fh, 014h, 002h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 08bh ; 0x1282
        DB 046h, 006h, 005h, 0a3h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1290 | st3@ (12,0x1a8e) park @0x129a
        DB 083h, 0c4h, 006h, 080h, 07eh, 00ah, 000h, 075h, 00fh, 0c4h, 05eh, 006h, 026h, 083h ; 0x129e
        DB 07fh, 014h, 002h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 08bh ; 0x12ac
        DB 046h, 006h, 005h, 0adh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x12ba | st3@ (12,0x1a8e) park @0x12c4
        DB 083h, 0c4h, 006h, 080h, 07eh, 00ah, 000h, 075h, 00fh, 0c4h, 05eh, 006h, 026h, 083h ; 0x12c8
        DB 07fh, 014h, 002h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 08bh ; 0x12d6
        DB 046h, 006h, 005h, 0b7h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x12e4 | st3@ (12,0x1a8e) park @0x12ee
        DB 083h, 0c4h, 006h, 080h, 07eh, 00ah, 000h, 075h, 00fh, 0c4h, 05eh, 006h, 026h, 083h ; 0x12f2
        DB 07fh, 014h, 002h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 08bh ; 0x1300
        DB 046h, 006h, 005h, 0c1h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x130e | st3@ (12,0x1a8e) park @0x1318
        DB 083h, 0c4h, 006h, 0ffh, 076h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x131c
        DB 082h, 0fdh, 083h, 0c4h, 006h, 0b8h, 001h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x132a | st2@ (57,0x2046) park @0x1337
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x1338 | st3@ (1,0x4106) park @0x1343
        DB 000h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1346 | st3@ (44,0x2046) park @0x1350
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x1354 | st2@ (57,0x2046) park @0x135c
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 003h, 0ffh, 036h ; 0x1362 | st3@ (1,0x4106) park @0x1368
        DB 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x1370 | st3@ (50,0x0e6e) park @0x1377
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h ; 0x137e | st3@ (29,0x16c1) park @0x1382
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0f6h, 0ffh, 000h, 000h ; 0x138c | st3@ (4,0x298c) park @0x1390
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d8h, 0ffh, 000h, 000h, 005h, 000h ; 0x139a
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x13a8 | st5@ (29,0x1382) park @0x13b2
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x13b6 | st5@ (29,0x1390) park @0x13c2
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h, 09ah ; 0x13c4 | st2@ (57,0x2046) park @0x13c5
        DB 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x13d2 | st3@ (55,0x0000) park @0x13dd; st5@ (29,0x139e) park @0x13da; st2@ (29,0x0000) park @0x13d7; st3@ (1,0x4106) park @0x13d2
        DB 000h, 06ah, 01ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch ; 0x13e0 | st3@ (1,0x402a) park @0x13e4
        DB 089h, 046h, 0fah, 00bh, 0c2h, 074h, 024h, 0c7h, 046h, 0e4h, 00eh, 000h, 068h, 0cbh ; 0x13ee
        DB 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x13fc | st3@ (39,0x0294) park @0x1404
        DB 006h, 066h, 036h, 083h, 02eh, 010h, 000h, 003h, 0c7h, 046h, 0e4h, 006h, 000h, 0ebh ; 0x140a
        DB 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 016h, 05ah, 04fh, 0a3h, 058h, 04fh ; 0x1418
        DB 0ffh, 036h, 05ah, 04fh, 0ffh, 036h, 058h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1426 | st3@ (7,0x035c) park @0x142f
        DB 0c4h, 004h, 066h, 0a1h, 058h, 04fh, 066h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h ; 0x1434
        DB 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh ; 0x1442 | st3@ (55,0x030b) park @0x144e
        DB 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h ; 0x1450
        DB 000h, 0c7h, 046h, 0e4h, 01eh, 000h, 06ah, 003h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x145e
        DB 0c4h, 05eh, 0f6h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h ; 0x146c
        DB 0e4h, 016h, 000h, 0ebh, 000h, 066h, 0c7h, 006h, 058h, 04fh, 000h, 000h, 000h, 000h ; 0x147a
        DB 08bh, 046h, 0d8h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1488
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1496 | st3@ (1,0x4106) park @0x14a3; st2@ (57,0x2046) park @0x1497
        DB 0ffh, 000h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh ; 0x14a4 | st3@ (29,0x16d7) park @0x14b0; st3@ (26,0x0b10) park @0x14a8
        DB 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x14b2 | st3@ (4,0x298c) park @0x14be
        DB 000h, 000h, 08fh, 040h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x14c0
        DB 000h, 000h, 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h ; 0x14ce
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x14dc | st5@ (29,0x14b0) park @0x14e0
        DB 016h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh  ; 0x14ea | st5@ (29,0x14be) park @0x14f0

SEG29C  ENDS
        END
