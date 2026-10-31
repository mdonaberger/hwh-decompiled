; O44_2004.ASM - MAIN16.DLL ord-44 cell [0x2004,0x2401) (1021 B of 17498; seg 44 gid 0x1158, 5 fns [0x2004..0x2401] + 3 inter-fn runs).
; Segment md5 45e64cab508f37b1dcd8e360148eea8e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 40: st2 x7, st3 x27, st5 x6; far-call sites 0.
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
; WORD SEGDEF (start 0x2004 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.

        .286

SEG44C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG44C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x2004 | st3@ (1,0x4106) park @0x2011; st2@ (57,0x2c14) park @0x2005
        DB 0ffh, 000h, 000h, 0c4h, 01eh, 04ch, 04fh, 026h, 083h, 07fh, 014h, 003h, 074h, 011h ; 0x2012
        DB 06ah, 001h, 06ah, 009h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0d3h, 0fdh ; 0x2020
        DB 083h, 0c4h, 008h, 06ah, 001h, 06ah, 002h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x202e
        DB 0e8h, 0c2h, 0fdh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x203c | st2@ (57,0x2c14) park @0x2047
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h ; 0x204a | st3@ (1,0x4106) park @0x2053
        DB 05eh, 006h, 026h, 0c6h, 087h, 0bah, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x2058
        DB 090h, 00eh, 0e8h, 06dh, 000h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x2066 | st2@ (57,0x2c14) park @0x2073
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x2074 | st3@ (1,0x4106) park @0x207f
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0bah, 000h, 001h, 0ffh, 076h, 008h, 0ffh ; 0x2082
        DB 076h, 006h, 090h, 00eh, 0e8h, 041h, 000h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x2090
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0f2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x209e | st3@ (20,0x1e91) park @0x209e
        DB 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x20ac | st3@ (40,0x2666) park @0x20ac
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x20ba | st5@ (44,0x209e) park @0x20c6
        DB 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 002h, 000h ; 0x20c8
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh ; 0x20d6 | st2@ (57,0x2c14) park @0x20d9; st5@ (44,0x20ac) park @0x20d6
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh ; 0x20e4 | st3@ (55,0x0000) park @0x20f1; st5@ (44,0x20ba) park @0x20ee; st2@ (44,0x0000) park @0x20eb; st3@ (1,0x4106) park @0x20e6
        DB 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 016h, 08dh, 046h, 0f2h, 050h, 09ah ; 0x20f2
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 0b8h, 0ffh, 0ffh ; 0x2100 | st3@ (48,0x09d2) park @0x2100
        DB 0ffh, 0ffh, 066h, 026h, 089h, 087h, 0b6h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 089h ; 0x210e
        DB 087h, 0b2h, 000h, 016h, 08dh, 046h, 0fah, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh ; 0x211c
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 066h ; 0x212a | st3@ (42,0x3be5) park @0x2130
        DB 08bh, 046h, 0fah, 066h, 089h, 046h, 0f6h, 066h, 0ffh, 076h, 0fah, 066h, 0ffh, 076h ; 0x2138
        DB 0f6h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x2146 | st3@ (42,0x3b9d) park @0x214e
        DB 00ch, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 081h, 000h, 000h, 075h, 005h, 0b8h, 001h ; 0x2154
        DB 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 01eh, 06ah, 002h, 016h, 08dh, 046h ; 0x2162
        DB 0f2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 056h, 0d0h, 036h ; 0x2170 | st3@ (48,0x0a42) park @0x2173
        DB 089h, 016h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 076h, 008h ; 0x217e
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 088h, 008h, 083h, 0c4h, 004h, 00ah, 0c0h, 075h ; 0x218c
        DB 01eh, 06ah, 002h, 016h, 08dh, 046h, 0f2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x219a | st3@ (48,0x0a42) park @0x21a3
        DB 0c4h, 006h, 08bh, 056h, 0d0h, 036h, 089h, 016h, 014h, 000h, 08dh, 066h, 0feh, 01fh ; 0x21a8
        DB 05dh, 04dh, 0cbh, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh ; 0x21b6 | st3@ (50,0x1d87) park @0x21c2
        DB 000h, 000h, 083h, 0c4h, 004h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0c4h, 002h ; 0x21c4
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 08ch, 000h, 0a8h, 004h, 074h, 017h, 080h ; 0x21d2
        DB 03eh, 05ch, 04fh, 000h, 074h, 010h, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh ; 0x21e0
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ebh, 05ch, 066h, 06ah, 000h, 08bh ; 0x21ee | st3@ (50,0x1001) park @0x21ef
        DB 046h, 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x21fc | st3@ (5,0x0aa1) park @0x2206
        DB 083h, 0c4h, 008h, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 066h, 083h, 07eh, 0eeh, 000h ; 0x220a
        DB 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 09ah, 0ffh, 0ffh, 000h ; 0x2218 | st3@ (55,0x030b) park @0x2223
        DB 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h ; 0x2226
        DB 0c7h, 046h, 0dch, 016h, 000h, 06ah, 003h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 0c4h ; 0x2234
        DB 05eh, 0eeh, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0dch ; 0x2242
        DB 00eh, 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 072h, 000h, 075h ; 0x2250
        DB 099h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 07eh, 000h, 0c4h, 05eh, 006h, 026h, 0c6h ; 0x225e
        DB 087h, 093h, 000h, 001h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 08ch, 000h, 000h ; 0x226c
        DB 000h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 022h, 00bh ; 0x227a
        DB 083h, 0c4h, 004h, 06ah, 002h, 016h, 08dh, 046h, 0f2h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x2288 | st3@ (48,0x0a42) park @0x2293
        DB 000h, 083h, 0c4h, 006h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh ; 0x2296
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h ; 0x22a4 | st3@ (40,0x2666) park @0x22a8
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eah, 0ffh, 000h, 000h ; 0x22b2 | st3@ (4,0x2908) park @0x22b6
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0cch, 0ffh, 000h, 000h, 005h, 000h ; 0x22c0
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x22ce | st5@ (44,0x22a8) park @0x22d8
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x22dc | st2@ (57,0x2c14) park @0x22e3; st5@ (44,0x22b6) park @0x22e0
        DB 08eh, 0d8h, 0b8h, 038h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h, 0b8h, 0ffh ; 0x22ea | st2@ (44,0x0000) park @0x22f7; st3@ (1,0x4106) park @0x22f0
        DB 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 033h, 0f6h, 0c6h, 046h, 0cbh ; 0x22f8 | st3@ (55,0x0000) park @0x22fd; st5@ (44,0x22c4) park @0x22fa
        DB 000h, 033h, 0ffh, 0e9h, 08dh, 000h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 06eh ; 0x2306
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h ; 0x2314 | st3@ (24,0x0ec1) park @0x231a
        DB 056h, 0c8h, 089h, 046h, 0c6h, 0c4h, 05eh, 0c6h, 066h, 026h, 08bh, 047h, 015h, 066h ; 0x2322
        DB 03bh, 046h, 00ah, 075h, 05fh, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 06eh, 000h ; 0x2330
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h ; 0x233e | st3@ (5,0x0aa1) park @0x2343
        DB 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh ; 0x234c
        DB 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h ; 0x235a | st3@ (55,0x030b) park @0x2360
        DB 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0d8h, 00eh, 000h ; 0x2368
        DB 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh ; 0x2376
        DB 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d8h, 006h, 000h, 0ebh, 000h, 046h ; 0x2384
        DB 0ebh, 004h, 0c6h, 046h, 0cbh, 001h, 047h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh ; 0x2392
        DB 072h, 000h, 076h, 008h, 080h, 07eh, 0cbh, 000h, 00fh, 084h, 060h, 0ffh, 00bh, 0f6h ; 0x23a0
        DB 07eh, 000h, 066h, 083h, 07eh, 00ah, 001h, 075h, 03ah, 0c7h, 046h, 0d8h, 016h, 000h ; 0x23ae
        DB 01eh, 068h, 024h, 02ch, 016h, 08dh, 046h, 0eah, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x23bc | st3@ (34,0x0e42) park @0x23c6
        DB 083h, 0c4h, 008h, 08dh, 046h, 0eah, 016h, 050h, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h ; 0x23ca
        DB 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh ; 0x23d8 | st3@ (50,0x1e68) park @0x23db
        DB 046h, 0eah, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 046h, 0cch ; 0x23e6 | st3@ (34,0x0f3c) park @0x23ea
        DB 036h, 0a3h, 014h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x23f4

SEG44C  ENDS
        END
