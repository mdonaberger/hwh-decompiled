; O44_39FB.ASM - MAIN16.DLL ord-44 cell [0x39fb,0x445a) (2655 B of 17498; seg 44 gid 0x1158, fn [0x3c10,0x4046) + head run [0x39fb,0x3c10) + tail run [0x4046,0x445a) - BYTE at the odd seam, segment total 17498 even).
; Segment md5 45e64cab508f37b1dcd8e360148eea8e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 68: st2 x2, st3 x62, st5 x4; far-call sites 0.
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
; BYTE SEGDEF (start 0x39fb ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.

        .286

        PUBLIC  @Op44_4212$qnv, _O44_4212
        PUBLIC  @Op44_43ae$qnv, _O44_43ae
SEG44C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG44C

        DB 0c7h, 046h, 0d4h, 006h, 000h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x39fb | st3@ (41,0x0dc4) park @0x3a06
        DB 000h, 083h, 0c4h, 004h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h ; 0x3a09 | st3@ (10,0x15e2) park @0x3a14
        DB 000h, 083h, 0c4h, 004h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h, 05bh, 0f6h ; 0x3a17
        DB 083h, 0c4h, 004h, 066h, 0ffh, 076h, 016h, 066h, 0ffh, 076h, 012h, 0ffh, 076h, 010h ; 0x3a25
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h ; 0x3a33
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0c4h, 001h, 083h, 0c4h, 018h ; 0x3a41
        DB 06ah, 02bh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0ech, 089h ; 0x3a4f | st3@ (1,0x402a) park @0x3a52
        DB 046h, 0eah, 00bh, 0c2h, 074h, 054h, 0c7h, 046h, 0d4h, 016h, 000h, 06ah, 001h, 066h ; 0x3a5d
        DB 0ffh, 076h, 016h, 066h, 0ffh, 076h, 012h, 083h, 0ech, 010h, 0c7h, 046h, 0d4h, 01eh ; 0x3a6b
        DB 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0aah, 050h, 09ah, 0ffh ; 0x3a79 | st3@ (34,0x0fa8) park @0x3a86
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 06ah, 000h, 0c7h, 046h, 0d4h, 016h, 000h ; 0x3a87
        DB 0ffh, 076h, 0ech, 0ffh, 076h, 0eah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 022h ; 0x3a95 | st3@ (52,0x0f1c) park @0x3a9c
        DB 066h, 036h, 083h, 02eh, 010h, 000h, 007h, 0c7h, 046h, 0d4h, 00eh, 000h, 08bh, 056h ; 0x3aa3
        DB 0ech, 08bh, 046h, 0eah, 0ebh, 006h, 08bh, 056h, 0ech, 08bh, 046h, 0eah, 089h, 056h ; 0x3ab1
        DB 0c6h, 089h, 046h, 0c4h, 06ah, 001h, 0ffh, 076h, 0c6h, 0ffh, 076h, 0c4h, 0ffh, 076h ; 0x3abf
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 017h, 0d4h, 083h, 0c4h, 00ah, 0ebh, 031h, 06ah ; 0x3acd
        DB 001h, 066h, 06ah, 000h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x3adb | st3@ (24,0x0ec1) park @0x3ae5
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0f4h ; 0x3ae9
        DB 0d3h, 083h, 0c4h, 00ah, 066h, 06ah, 000h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh ; 0x3af7 | st3@ (5,0x0aa1) park @0x3b04
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 083h, 07eh, 0f2h, 000h, 077h, 0c8h, 06ah ; 0x3b05
        DB 02bh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0e8h, 089h, 046h ; 0x3b13 | st3@ (1,0x402a) park @0x3b15
        DB 0e6h, 00bh, 0c2h, 074h, 052h, 0c7h, 046h, 0d4h, 02eh, 000h, 06ah, 003h, 066h, 0ffh ; 0x3b21
        DB 076h, 016h, 066h, 0ffh, 076h, 016h, 083h, 0ech, 010h, 0c7h, 046h, 0d4h, 036h, 000h ; 0x3b2f
        DB 01eh, 068h, 02ah, 02ch, 016h, 08dh, 046h, 0aah, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x3b3d | st3@ (34,0x0e42) park @0x3b47
        DB 083h, 0c4h, 008h, 066h, 06ah, 000h, 0c7h, 046h, 0d4h, 02eh, 000h, 0ffh, 076h, 0e8h ; 0x3b4b
        DB 0ffh, 076h, 0e6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 022h, 066h, 036h, 083h ; 0x3b59 | st3@ (52,0x0f1c) park @0x3b5d
        DB 02eh, 010h, 000h, 007h, 0c7h, 046h, 0d4h, 026h, 000h, 08bh, 056h, 0e8h, 08bh, 046h ; 0x3b67
        DB 0e6h, 0ebh, 006h, 08bh, 056h, 0e8h, 08bh, 046h, 0e6h, 089h, 056h, 0c6h, 089h, 046h ; 0x3b75
        DB 0c4h, 06ah, 001h, 0ffh, 076h, 0c6h, 0ffh, 076h, 0c4h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x3b83
        DB 006h, 00eh, 0e8h, 056h, 0d3h, 083h, 0c4h, 00ah, 06ah, 002h, 016h, 08dh, 046h, 0eeh ; 0x3b91
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 046h, 0c8h, 036h, 0a3h ; 0x3b9f | st3@ (41,0x0ab5) park @0x3ba1
        DB 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h ; 0x3bad | st3@ (4,0x2908) park @0x3bb6
        DB 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0deh, 0ffh, 000h ; 0x3bbb | st3@ (4,0x2908) park @0x3bc0
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0dah, 0ffh, 000h ; 0x3bc9 | st3@ (44,0x40d3) park @0x3bce
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 07ch, 0ffh, 000h ; 0x3bd7 | st3@ (4,0x2908) park @0x3bdc
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0bch, 0ffh, 000h, 000h, 005h ; 0x3be5
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 00eh ; 0x3bf3 | st5@ (44,0x3bb6) park @0x3bf6
        DB 000h, 005h, 000h, 008h, 000h, 0ffh, 0ffh, 016h, 000h, 005h, 000h, 008h, 000h, 0ffh ; 0x3c01 | st5@ (44,0x3bdc) park @0x3c0e; st5@ (44,0x3bce) park @0x3c06
        DB 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 064h, 000h ; 0x3c0f | st2@ (57,0x2c14) park @0x3c11
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah ; 0x3c1d | st5@ (44,0x3bea) park @0x3c28; st2@ (44,0x0000) park @0x3c25; st3@ (1,0x4106) park @0x3c1e
        DB 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0c8h, 006h, 000h, 066h, 06ah, 000h, 016h, 08dh ; 0x3c2b | st3@ (55,0x0000) park @0x3c2b
        DB 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c7h, 046h, 0b8h ; 0x3c39 | st3@ (34,0x0e42) park @0x3c3d
        DB 000h, 000h, 01eh, 068h, 02bh, 02ch, 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh ; 0x3c47 | st3@ (34,0x0e42) park @0x3c53
        DB 000h, 000h, 083h, 0c4h, 008h, 066h, 0c7h, 046h, 016h, 000h, 000h, 000h, 000h, 0c4h ; 0x3c55
        DB 05eh, 012h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h ; 0x3c63 | st3@ (1,0x0f52) park @0x3c6e
        DB 000h, 083h, 0c4h, 004h, 066h, 00fh, 0b7h, 0c0h, 066h, 089h, 046h, 01ah, 066h, 08bh ; 0x3c71
        DB 046h, 01ah, 066h, 02bh, 046h, 016h, 066h, 03dh, 0c4h, 009h, 000h, 000h, 07eh, 00eh ; 0x3c7f
        DB 066h, 08bh, 046h, 016h, 066h, 005h, 0c4h, 009h, 000h, 000h, 066h, 089h, 046h, 01ah ; 0x3c8d
        DB 066h, 08bh, 046h, 01ah, 066h, 02bh, 046h, 016h, 066h, 089h, 046h, 09eh, 066h, 08bh ; 0x3c9b
        DB 046h, 09eh, 066h, 040h, 066h, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh ; 0x3ca9 | st3@ (34,0x13e5) park @0x3cb6
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh ; 0x3cb7 | st3@ (51,0x0442) park @0x3cc4
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 00fh, 084h, 047h, 003h, 0c6h, 046h ; 0x3cc5
        DB 0bbh, 000h, 066h, 08bh, 046h, 016h, 066h, 089h, 046h, 0b4h, 066h, 08bh, 046h, 016h ; 0x3cd3
        DB 066h, 089h, 046h, 0b0h, 066h, 08bh, 046h, 0b0h, 066h, 02bh, 046h, 0b4h, 066h, 089h ; 0x3ce1
        DB 046h, 0ach, 08bh, 07eh, 0b0h, 0c6h, 046h, 0a7h, 000h, 0e9h, 0feh, 002h, 066h, 08bh ; 0x3cef
        DB 046h, 01ah, 066h, 048h, 066h, 089h, 046h, 0b0h, 066h, 08bh, 046h, 0b0h, 066h, 02bh ; 0x3cfd
        DB 046h, 0b4h, 066h, 089h, 046h, 0ach, 066h, 083h, 07eh, 0ach, 04ch, 07ch, 00ch, 066h ; 0x3d0b
        DB 08bh, 046h, 0b4h, 066h, 083h, 0c0h, 04bh, 066h, 089h, 046h, 0b0h, 066h, 08bh, 046h ; 0x3d19
        DB 0b0h, 066h, 02bh, 046h, 0b4h, 066h, 089h, 046h, 0ach, 066h, 08bh, 046h, 01ah, 066h ; 0x3d27
        DB 048h, 066h, 03bh, 046h, 0b0h, 075h, 004h, 0c6h, 046h, 0bbh, 001h, 080h, 07eh, 0bbh ; 0x3d35
        DB 000h, 075h, 029h, 06ah, 00dh, 06ah, 00dh, 06ah, 00dh, 06ah, 00dh, 0ffh, 076h, 014h ; 0x3d43
        DB 0ffh, 076h, 012h, 066h, 0ffh, 076h, 01ah, 066h, 0ffh, 076h, 016h, 066h, 0ffh, 076h ; 0x3d51
        DB 0b4h, 016h, 08dh, 046h, 0b0h, 050h, 00eh, 0e8h, 0bbh, 0deh, 083h, 0c4h, 01ch, 088h ; 0x3d5f
        DB 046h, 0bbh, 080h, 07eh, 0bbh, 000h, 075h, 029h, 06ah, 022h, 06ah, 021h, 06ah, 03fh ; 0x3d6d
        DB 06ah, 02eh, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 01ah, 066h, 0ffh ; 0x3d7b
        DB 076h, 016h, 066h, 0ffh, 076h, 0b4h, 016h, 08dh, 046h, 0b0h, 050h, 00eh, 0e8h, 08ch ; 0x3d89
        DB 0deh, 083h, 0c4h, 01ch, 088h, 046h, 0bbh, 080h, 07eh, 0bbh, 000h, 075h, 029h, 06ah ; 0x3d97
        DB 02ch, 06ah, 03ah, 06ah, 03bh, 06ah, 02ch, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 066h ; 0x3da5
        DB 0ffh, 076h, 01ah, 066h, 0ffh, 076h, 016h, 066h, 0ffh, 076h, 0b4h, 016h, 08dh, 046h ; 0x3db3
        DB 0b0h, 050h, 00eh, 0e8h, 05dh, 0deh, 083h, 0c4h, 01ch, 088h, 046h, 0bbh, 080h, 07eh ; 0x3dc1
        DB 0bbh, 000h, 075h, 029h, 06ah, 020h, 06ah, 020h, 06ah, 020h, 06ah, 020h, 0ffh, 076h ; 0x3dcf
        DB 014h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 01ah, 066h, 0ffh, 076h, 016h, 066h, 0ffh ; 0x3ddd
        DB 076h, 0b4h, 016h, 08dh, 046h, 0b0h, 050h, 00eh, 0e8h, 02eh, 0deh, 083h, 0c4h, 01ch ; 0x3deb
        DB 088h, 046h, 0bbh, 08bh, 07eh, 0b0h, 066h, 08bh, 046h, 0b4h, 066h, 089h, 046h, 0b0h ; 0x3df9
        DB 033h, 0f6h, 0ebh, 03bh, 066h, 08bh, 046h, 0b0h, 066h, 02bh, 046h, 016h, 066h, 050h ; 0x3e07
        DB 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0c4h, 05eh, 012h, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x3e15
        DB 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h, 098h, 03dh ; 0x3e23
        DB 00dh, 000h, 075h, 001h, 046h, 066h, 0ffh, 046h, 0b0h, 066h, 08bh, 046h, 0b0h, 066h ; 0x3e31
        DB 02bh, 046h, 0b4h, 066h, 089h, 046h, 0ach, 066h, 08bh, 046h, 0b0h, 066h, 03bh, 046h ; 0x3e3f
        DB 01ah, 07dh, 013h, 066h, 083h, 07eh, 0ach, 04ch, 07dh, 00ch, 066h, 083h, 07eh, 0ach ; 0x3e4d
        DB 000h, 07ch, 005h, 083h, 0feh, 002h, 07ch, 0a8h, 083h, 0feh, 002h, 07ch, 02ah, 066h ; 0x3e5b
        DB 0ffh, 04eh, 0b0h, 066h, 00fh, 0bfh, 0c7h, 066h, 03bh, 046h, 0b0h, 07eh, 006h, 066h ; 0x3e69
        DB 08bh, 046h, 0b0h, 0ebh, 004h, 066h, 00fh, 0bfh, 0c7h, 066h, 089h, 046h, 0b0h, 066h ; 0x3e77
        DB 08bh, 046h, 0b0h, 066h, 02bh, 046h, 0b4h, 066h, 089h, 046h, 0ach, 0ebh, 014h, 066h ; 0x3e85
        DB 00fh, 0bfh, 0c7h, 066h, 089h, 046h, 0b0h, 066h, 08bh, 046h, 0b0h, 066h, 02bh, 046h ; 0x3e93
        DB 0b4h, 066h, 089h, 046h, 0ach, 066h, 08bh, 046h, 0b0h, 066h, 02bh, 046h, 0b4h, 066h ; 0x3ea1
        DB 089h, 046h, 0ach, 066h, 08bh, 046h, 0b4h, 066h, 089h, 046h, 0a8h, 0ebh, 036h, 066h ; 0x3eaf
        DB 08bh, 046h, 0a8h, 066h, 02bh, 046h, 016h, 066h, 050h, 0ffh, 076h, 014h, 0ffh, 076h ; 0x3ebd
        DB 012h, 0c4h, 05eh, 012h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 008h ; 0x3ecb
        DB 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h, 050h, 016h, 08dh, 046h, 0eeh, 050h, 09ah ; 0x3ed9
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 0ffh, 046h, 0a8h, 066h, 08bh, 046h ; 0x3ee7 | st3@ (34,0x11fd) park @0x3ee7
        DB 0a8h, 066h, 03bh, 046h, 0b0h, 07eh, 0c0h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh ; 0x3ef5 | st3@ (51,0x0442) park @0x3f02
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 00fh, 084h, 0bdh, 000h, 016h, 08dh ; 0x3f03
        DB 046h, 0deh, 050h, 066h, 08bh, 046h, 0b4h, 066h, 02bh, 046h, 016h, 066h, 00fh, 0bfh ; 0x3f11
        DB 056h, 0b8h, 066h, 00fh, 0afh, 056h, 0e2h, 066h, 003h, 0c2h, 066h, 050h, 0ffh, 076h ; 0x3f1f
        DB 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 0ffh, 046h ; 0x3f2d | st3@ (34,0x1907) park @0x3f32
        DB 0b8h, 06ah, 02bh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0dch ; 0x3f3b | st3@ (1,0x402a) park @0x3f3f
        DB 089h, 046h, 0dah, 00bh, 0c2h, 074h, 054h, 0c7h, 046h, 0c8h, 016h, 000h, 06ah, 003h ; 0x3f49
        DB 066h, 0ffh, 076h, 0b4h, 066h, 0ffh, 076h, 0b4h, 083h, 0ech, 010h, 0c7h, 046h, 0c8h ; 0x3f57
        DB 01eh, 000h, 016h, 08dh, 046h, 0eeh, 050h, 016h, 08dh, 086h, 07ch, 0ffh, 050h, 09ah ; 0x3f65
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 06ah, 000h, 0c7h, 046h, 0c8h, 016h ; 0x3f73 | st3@ (34,0x0fa8) park @0x3f73
        DB 000h, 0ffh, 076h, 0dch, 0ffh, 076h, 0dah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x3f81 | st3@ (52,0x0f1c) park @0x3f89
        DB 022h, 066h, 036h, 083h, 02eh, 010h, 000h, 007h, 0c7h, 046h, 0c8h, 00eh, 000h, 08bh ; 0x3f8f
        DB 056h, 0dch, 08bh, 046h, 0dah, 0ebh, 006h, 08bh, 056h, 0dch, 08bh, 046h, 0dah, 089h ; 0x3f9d
        DB 056h, 0a4h, 089h, 046h, 0a2h, 066h, 08bh, 046h, 0a2h, 066h, 089h, 046h, 09ah, 0ffh ; 0x3fab
        DB 076h, 09ch, 0ffh, 076h, 09ah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh ; 0x3fb9 | st3@ (5,0x095b) park @0x3fc5
        DB 000h, 000h, 083h, 0c4h, 008h, 01eh, 068h, 039h, 02ch, 016h, 08dh, 046h, 0eeh, 050h ; 0x3fc7
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 0ffh, 046h, 0b0h, 066h, 08bh ; 0x3fd5 | st3@ (34,0x10a6) park @0x3fd6
        DB 046h, 0b0h, 066h, 089h, 046h, 0b4h, 066h, 08bh, 046h, 0b0h, 066h, 02bh, 046h, 0b4h ; 0x3fe3
        DB 066h, 089h, 046h, 0ach, 0c6h, 046h, 0bbh, 000h, 066h, 08bh, 046h, 0b0h, 066h, 03bh ; 0x3ff1
        DB 046h, 01ah, 00fh, 08ch, 0f6h, 0fch, 016h, 08dh, 046h, 0deh, 050h, 0ffh, 076h, 010h ; 0x3fff
        DB 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 06ah, 002h, 016h ; 0x400d | st3@ (34,0x1486) park @0x4011
        DB 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h ; 0x401b | st3@ (34,0x0f3c) park @0x4020
        DB 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh ; 0x4029 | st3@ (34,0x0f3c) park @0x402f
        DB 046h, 0bch, 036h, 0a3h, 014h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x4037
        DB 0cbh, 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 054h, 06fh, 06bh ; 0x4045 | st3@ (44,0x43ae) park @0x404c
        DB 065h, 06eh, 04dh, 061h, 069h, 06eh, 054h, 069h, 074h, 06ch, 065h, 049h, 06eh, 073h ; 0x4053
        DB 074h, 072h, 075h, 063h, 074h, 069h, 06fh, 06eh, 020h, 02ah, 000h, 004h, 000h, 090h ; 0x4061
        DB 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 054h, 06fh, 06bh, 065h, 06eh, 052h, 065h ; 0x406f | st3@ (44,0x435e) park @0x4072
        DB 073h, 065h, 074h, 049h, 06eh, 073h, 074h, 072h, 075h, 063h, 074h, 069h, 06fh, 06eh ; 0x407d
        DB 020h, 02ah, 000h, 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 054h ; 0x408b | st3@ (44,0x430e) park @0x4094
        DB 06fh, 06bh, 065h, 06eh, 04dh, 061h, 069h, 06eh, 074h, 049h, 06eh, 073h, 074h, 072h ; 0x4099
        DB 075h, 063h, 074h, 069h, 06fh, 06eh, 020h, 02ah, 000h, 004h, 000h, 090h, 020h, 00ah ; 0x40a7
        DB 000h, 0ffh, 0ffh, 000h, 000h, 054h, 06fh, 06bh, 065h, 06eh, 049h, 06eh, 073h, 065h ; 0x40b5 | st3@ (44,0x42bc) park @0x40b6
        DB 072h, 074h, 049h, 06eh, 073h, 074h, 072h, 075h, 063h, 074h, 069h, 06fh, 06eh, 020h ; 0x40c3
        DB 02ah, 000h, 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 054h, 06fh ; 0x40d1 | st3@ (44,0x4264) park @0x40d9
        DB 06bh, 065h, 06eh, 053h, 070h, 065h, 065h, 063h, 068h, 049h, 06eh, 073h, 074h, 072h ; 0x40df
        DB 075h, 063h, 074h, 069h, 06fh, 06eh, 020h, 02ah, 000h, 004h, 000h, 090h, 020h, 00ah ; 0x40ed
        DB 000h, 0ffh, 0ffh, 000h, 000h, 054h, 06fh, 06bh, 065h, 06eh, 043h, 06fh, 06dh, 06dh ; 0x40fb | st3@ (44,0x4212) park @0x40fc
        DB 061h, 06eh, 064h, 049h, 06eh, 073h, 074h, 072h, 075h, 063h, 074h, 069h, 06fh, 06eh ; 0x4109
        DB 020h, 02ah, 000h, 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 055h ; 0x4117 | st3@ (44,0x41bc) park @0x4120
        DB 070h, 064h, 061h, 074h, 065h, 043h, 068h, 061h, 072h, 061h, 063h, 074h, 065h, 072h ; 0x4125
        DB 049h, 06eh, 073h, 074h, 072h, 075h, 063h, 074h, 069h, 06fh, 06eh, 020h, 02ah, 000h ; 0x4133
        DB 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 055h, 070h, 064h, 061h ; 0x4141 | st3@ (44,0x4164) park @0x4147
        DB 074h, 065h, 053h, 074h, 061h, 067h, 065h, 049h, 06eh, 073h, 074h, 072h, 075h, 063h ; 0x414f
        DB 074h, 069h, 06fh, 06eh, 020h, 02ah, 000h, 031h, 000h, 003h, 000h, 026h, 000h, 000h ; 0x415d
        DB 000h, 077h, 010h, 03eh, 000h, 04ah, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x416b
        DB 000h, 000h, 000h, 000h, 000h, 00ah, 000h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 005h ; 0x4179 | st3@ (52,0x0b5a) park @0x4182
        DB 000h, 04eh, 000h, 055h, 070h, 064h, 061h, 074h, 065h, 053h, 074h, 061h, 067h, 065h ; 0x4187
        DB 049h, 06eh, 073h, 074h, 072h, 075h, 063h, 074h, 069h, 06fh, 06eh, 000h, 000h, 0ffh ; 0x4195 | st3@ (44,0x4408) park @0x41a2
        DB 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x41a3
        DB 000h, 0ffh, 0ffh, 000h, 000h, 01dh, 000h, 000h, 000h, 000h, 000h, 021h, 000h, 003h ; 0x41b1 | st3@ (8,0x2197) park @0x41b2
        DB 000h, 026h, 000h, 000h, 000h, 077h, 010h, 042h, 000h, 04eh, 000h, 000h, 000h, 000h ; 0x41bf
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 004h, 000h, 004h, 000h, 0ffh ; 0x41cd | st3@ (52,0x07db) park @0x41da
        DB 0ffh, 000h, 000h, 005h, 000h, 052h, 000h, 055h, 070h, 064h, 061h, 074h, 065h, 043h ; 0x41db
        DB 068h, 061h, 072h, 061h, 063h, 074h, 065h, 072h, 049h, 06eh, 073h, 074h, 072h, 075h ; 0x41e9
        DB 063h, 074h, 069h, 06fh, 06eh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h ; 0x41f7 | st3@ (44,0x4408) park @0x41fe
        DB      000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x4205 | 0x4205
@Op44_4212$qnv:
_O44_4212:
        DB      01Bh  ; 0x4212
        DB 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 03eh, 000h, 04ah, 000h, 000h ; 0x4213
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h, 003h ; 0x4221
        DB 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 04eh, 000h, 054h, 06fh, 06bh, 065h, 06eh ; 0x422f | st3@ (53,0x02f0) park @0x4230
        DB 043h, 06fh, 06dh, 06dh, 061h, 06eh, 064h, 049h, 06eh, 073h, 074h, 072h, 075h, 063h ; 0x423d
        DB 074h, 069h, 06fh, 06eh, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h ; 0x424b | st3@ (35,0x226a) park @0x4250
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 02bh, 000h, 003h ; 0x4259
        DB 000h, 026h, 000h, 000h, 000h, 077h, 010h, 03eh, 000h, 04ah, 000h, 000h, 000h, 000h ; 0x4267
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 007h, 000h, 007h, 000h, 0ffh ; 0x4275 | st3@ (52,0x105e) park @0x4282
        DB 0ffh, 000h, 000h, 005h, 000h, 04eh, 000h, 054h, 06fh, 06bh, 065h, 06eh, 053h, 070h ; 0x4283
        DB 065h, 065h, 063h, 068h, 049h, 06eh, 073h, 074h, 072h, 075h, 063h, 074h, 069h, 06fh ; 0x4291
        DB 06eh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h ; 0x429f | st3@ (35,0x226a) park @0x42a2
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 019h, 000h, 000h, 000h, 000h ; 0x42ad | st3@ (4,0x2908) park @0x42b2
        DB 000h, 019h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 03eh, 000h, 04ah ; 0x42bb
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h ; 0x42c9
        DB 000h, 003h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 04eh, 000h, 054h, 06fh, 06bh ; 0x42d7 | st3@ (52,0x195b) park @0x42da
        DB 065h, 06eh, 049h, 06eh, 073h, 065h, 072h, 074h, 049h, 06eh, 073h, 074h, 072h, 075h ; 0x42e5
        DB 063h, 074h, 069h, 06fh, 06eh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h ; 0x42f3 | st3@ (35,0x226a) park @0x42fa
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 019h ; 0x4301
        DB 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 03ch, 000h, 048h, 000h, 000h ; 0x430f
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h, 003h ; 0x431d
        DB 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 04ch, 000h, 054h, 06fh, 06bh, 065h, 06eh ; 0x432b | st3@ (52,0x1550) park @0x432c
        DB 04dh, 061h, 069h, 06eh, 074h, 049h, 06eh, 073h, 074h, 072h, 075h, 063h, 074h, 069h ; 0x4339
        DB 06fh, 06eh, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h ; 0x4347 | st3@ (35,0x226a) park @0x434a
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 025h, 000h, 003h, 000h, 026h ; 0x4355
        DB 000h, 000h, 000h, 077h, 010h, 03ch, 000h, 048h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4363
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h, 003h, 000h, 0ffh, 0ffh, 000h ; 0x4371 | st3@ (52,0x1662) park @0x437c
        DB 000h, 005h, 000h, 04ch, 000h, 054h, 06fh, 06bh, 065h, 06eh, 052h, 065h, 073h, 065h ; 0x437f
        DB 074h, 049h, 06eh, 073h, 074h, 072h, 075h, 063h, 074h, 069h, 06fh, 06eh, 000h, 0ffh ; 0x438d | st3@ (35,0x226a) park @0x439a
        DB 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x439b
        DB      000h, 000h, 000h, 000h, 000h  ; 0x43a9 | 0x43a9
@Op44_43ae$qnv:
_O44_43ae:
        DB      04Bh, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h  ; 0x43ae
        DB 010h, 040h, 000h, 04ch, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x43b7
        DB 000h, 000h, 000h, 007h, 000h, 007h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 050h ; 0x43c5 | st3@ (53,0x081b) park @0x43cc
        DB 000h, 054h, 06fh, 06bh, 065h, 06eh, 04dh, 061h, 069h, 06eh, 054h, 069h, 074h, 06ch ; 0x43d3
        DB 065h, 049h, 06eh, 073h, 074h, 072h, 075h, 063h, 074h, 069h, 06fh, 06eh, 000h, 0ffh ; 0x43e1 | st3@ (35,0x226a) park @0x43ee
        DB 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x43ef
        DB 000h, 0ffh, 0ffh, 000h, 000h, 019h, 000h, 000h, 000h, 000h, 000h, 01dh, 000h, 003h ; 0x43fd | st3@ (4,0x2908) park @0x43fe
        DB 000h, 026h, 000h, 000h, 000h, 077h, 010h, 03eh, 000h, 04ah, 000h, 000h, 000h, 000h ; 0x440b
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h, 003h, 000h, 0ffh ; 0x4419 | st3@ (52,0x0701) park @0x4426
        DB 0ffh, 000h, 000h, 005h, 000h, 04eh, 000h, 054h, 06fh, 06bh, 065h, 06eh, 055h, 070h ; 0x4427
        DB 064h, 061h, 074h, 065h, 049h, 06eh, 073h, 074h, 072h, 075h, 063h, 074h, 069h, 06fh ; 0x4435
        DB 06eh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h ; 0x4443 | st3@ (35,0x226a) park @0x4446
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4451

SEG44C  ENDS
        END
