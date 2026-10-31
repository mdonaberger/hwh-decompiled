; O44_1C24.ASM - MAIN16.DLL ord-44 cell [0x1c24,0x2004) (992 B of 17498; seg 44 gid 0x1158, 4 fns [0x1c24..0x2004] + 3 inter-fn runs).
; Segment md5 45e64cab508f37b1dcd8e360148eea8e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 31: st2 x7, st3 x18, st5 x6; far-call sites 0.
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
; WORD SEGDEF (start 0x1c24 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.

        .286

SEG44C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG44C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00eh, 000h, 09ah ; 0x1c24 | st2@ (57,0x2c14) park @0x1c25
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h ; 0x1c32 | st3@ (1,0x4106) park @0x1c32
        DB 0fah, 0c6h, 046h, 0f9h, 000h, 0c6h, 046h, 0f8h, 000h, 066h, 08bh, 046h, 0fah, 066h ; 0x1c40
        DB 02bh, 046h, 00ah, 066h, 089h, 046h, 0f0h, 066h, 08bh, 046h, 0fah, 066h, 089h, 046h ; 0x1c4e
        DB 0f4h, 0c6h, 046h, 0f8h, 000h, 0e9h, 00dh, 001h, 066h, 08bh, 046h, 0fah, 066h, 02bh ; 0x1c5c
        DB 046h, 00eh, 066h, 050h, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 0c4h, 05eh, 016h, 026h ; 0x1c6a
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h ; 0x1c78
        DB 08ah, 007h, 03ah, 046h, 01ah, 074h, 07bh, 066h, 08bh, 046h, 0fah, 066h, 02bh, 046h ; 0x1c86
        DB 00eh, 066h, 050h, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 0c4h, 05eh, 016h, 026h, 0c4h ; 0x1c94
        DB 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah ; 0x1ca2
        DB 007h, 03ah, 046h, 01ch, 074h, 052h, 066h, 08bh, 046h, 0fah, 066h, 02bh, 046h, 00eh ; 0x1cb0
        DB 066h, 050h, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 0c4h, 05eh, 016h, 026h, 0c4h, 01fh ; 0x1cbe
        DB 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h ; 0x1ccc
        DB 03ah, 046h, 01eh, 074h, 029h, 066h, 08bh, 046h, 0fah, 066h, 02bh, 046h, 00eh, 066h ; 0x1cda
        DB 050h, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 0c4h, 05eh, 016h, 026h, 0c4h, 01fh, 026h ; 0x1ce8
        DB 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h, 03ah ; 0x1cf6
        DB 046h, 020h, 075h, 059h, 08ah, 046h, 01ah, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1d04 | st3@ (10,0x0db0) park @0x1d0d
        DB 0c4h, 002h, 00ah, 0c0h, 074h, 045h, 066h, 08bh, 046h, 0fah, 066h, 02bh, 046h, 00eh ; 0x1d12
        DB 066h, 040h, 066h, 03bh, 046h, 012h, 07dh, 035h, 066h, 08bh, 046h, 0fah, 066h, 02bh ; 0x1d20
        DB 046h, 00eh, 066h, 040h, 066h, 050h, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 0c4h, 05eh ; 0x1d2e
        DB 016h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh ; 0x1d3c
        DB 0c2h, 026h, 08ah, 007h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 00ah ; 0x1d4a | st3@ (10,0x0e98) park @0x1d50
        DB 0c0h, 075h, 002h, 0ebh, 004h, 0c6h, 046h, 0f8h, 001h, 066h, 0ffh, 04eh, 0fah, 066h ; 0x1d58
        DB 08bh, 046h, 0fah, 066h, 02bh, 046h, 00ah, 066h, 089h, 046h, 0f0h, 066h, 08bh, 046h ; 0x1d66
        DB 0fah, 066h, 03bh, 046h, 012h, 07dh, 016h, 066h, 083h, 07eh, 0f0h, 04ch, 07dh, 00fh ; 0x1d74
        DB 066h, 083h, 07eh, 0f0h, 000h, 07ch, 008h, 080h, 07eh, 0f8h, 000h, 00fh, 084h, 0d3h ; 0x1d82
        DB 0feh, 080h, 07eh, 0f8h, 000h, 074h, 010h, 066h, 0ffh, 046h, 0fah, 066h, 08bh, 046h ; 0x1d90
        DB 0fah, 066h, 02bh, 046h, 00ah, 066h, 089h, 046h, 0f0h, 066h, 083h, 07eh, 0f0h, 000h ; 0x1d9e
        DB 07fh, 016h, 066h, 08bh, 046h, 0f4h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 0fah ; 0x1dac
        DB 066h, 02bh, 046h, 00ah, 066h, 089h, 046h, 0f0h, 0ebh, 004h, 0c6h, 046h, 0f9h, 001h ; 0x1dba
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 007h, 08ah, 046h, 0f9h ; 0x1dc8
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah ; 0x1dd6 | st3@ (44,0x40f6) park @0x1ddd
        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h ; 0x1de4
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x1df2 | st5@ (44,0x1ddd) park @0x1dff
        DB 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h ; 0x1e00 | st2@ (57,0x2c14) park @0x1e02
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh ; 0x1e0e | st3@ (55,0x0000) park @0x1e1a; st5@ (44,0x1deb) park @0x1e17; st2@ (44,0x0000) park @0x1e14; st3@ (1,0x4106) park @0x1e0f
        DB 000h, 000h, 06ah, 01bh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h ; 0x1e1c | st3@ (1,0x402a) park @0x1e21
        DB 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 033h, 0c7h, 046h, 0e8h, 00eh, 000h, 0ffh ; 0x1e2a
        DB 076h, 00ah, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 0ffh, 076h, 0fch ; 0x1e38
        DB 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 012h, 066h, 036h, 083h ; 0x1e46 | st3@ (53,0x025c) park @0x1e4a
        DB 02eh, 010h, 000h, 003h, 0c7h, 046h, 0e8h, 006h, 000h, 08bh, 056h, 0fch, 08bh, 046h ; 0x1e54
        DB 0fah, 0ebh, 006h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0dah, 089h, 046h ; 0x1e62
        DB 0d8h, 08ah, 046h, 00ch, 050h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h ; 0x1e70
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 067h, 0f0h, 083h, 0c4h, 00ah, 08bh, 046h, 0dch, 036h ; 0x1e7e
        DB 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h ; 0x1e8c | st3@ (44,0x411a) park @0x1e96
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1e9a
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x1ea8
        DB 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1eb6 | st2@ (57,0x2c14) park @0x1ebb; st5@ (44,0x1e96) park @0x1eb8
        DB 0b8h, 026h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh ; 0x1ec4 | st5@ (44,0x1ea4) park @0x1ed0; st2@ (44,0x0000) park @0x1ecd; st3@ (1,0x4106) park @0x1ec8
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 021h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1ed2 | st3@ (1,0x402a) park @0x1eda; st3@ (55,0x0000) park @0x1ed3
        DB 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 031h, 0c7h, 046h, 0e8h ; 0x1ee0
        DB 00eh, 000h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x1eee
        DB 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 066h, 036h ; 0x1efc | st3@ (52,0x0772) park @0x1f01
        DB 083h, 02eh, 010h, 000h, 004h, 0c7h, 046h, 0e8h, 006h, 000h, 08bh, 056h, 0fch, 08bh ; 0x1f0a
        DB 046h, 0fah, 0ebh, 006h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0dah, 089h ; 0x1f18
        DB 046h, 0d8h, 06ah, 001h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h, 0ffh ; 0x1f26
        DB 076h, 006h, 00eh, 0e8h, 0b2h, 0efh, 083h, 0c4h, 00ah, 08bh, 046h, 0dch, 036h, 0a3h ; 0x1f34
        DB 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h ; 0x1f42 | st3@ (44,0x4141) park @0x1f4b
        DB 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch ; 0x1f50
        DB 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h ; 0x1f5e
        DB 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x1f6c | st2@ (57,0x2c14) park @0x1f70; st5@ (44,0x1f4b) park @0x1f6d
        DB 026h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah ; 0x1f7a | st5@ (44,0x1f59) park @0x1f85; st2@ (44,0x0000) park @0x1f82; st3@ (1,0x4106) park @0x1f7d
        DB 0ffh, 0ffh, 000h, 000h, 06ah, 031h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h ; 0x1f88 | st3@ (1,0x402a) park @0x1f8f; st3@ (55,0x0000) park @0x1f88
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 035h, 0c7h, 046h, 0e8h, 00eh ; 0x1f96
        DB 000h, 066h, 0ffh, 076h, 00eh, 08bh, 046h, 006h, 005h, 038h, 000h, 0ffh, 076h, 008h ; 0x1fa4
        DB 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1fb2 | st3@ (52,0x0a41) park @0x1fba
        DB 00ch, 066h, 036h, 083h, 02eh, 010h, 000h, 00ah, 0c7h, 046h, 0e8h, 006h, 000h, 08bh ; 0x1fc0
        DB 056h, 0fch, 08bh, 046h, 0fah, 0ebh, 006h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h ; 0x1fce
        DB 056h, 0dah, 089h, 046h, 0d8h, 06ah, 001h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0ffh ; 0x1fdc
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0f9h, 0eeh, 083h, 0c4h, 00ah, 08bh, 046h ; 0x1fea
        DB 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1ff8

SEG44C  ENDS
        END
