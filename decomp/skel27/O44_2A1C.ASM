; O44_2A1C.ASM - MAIN16.DLL ord-44 cell [0x2a1c,0x2dff) (995 B of 17498; seg 44 gid 0x1158, 15 fns [0x2a1c..0x2dff] + 0 inter-fn runs).
; Segment md5 45e64cab508f37b1dcd8e360148eea8e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 59: st2 x15, st3 x44; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op44_2c2b$qnv@0x2c2b.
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
; WORD SEGDEF (start 0x2a1c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.
; MINTS 092-mintall16 (fn=0, data=1; the 114-name carrier-vacate mint, iso-true):
;   @PopupHideThing44$qnvl@0x15d (iso-true 002c:2b79)

        .286

        PUBLIC  @Op44_2a92$qnv, _O44_2a92
        PUBLIC  @Op44_2c56$qnv, _O44_2c56, _O44_2c2b
SEG44C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG44C

        PUBLIC  @Op44_2c2b$qnv
        PUBLIC  @PopupHideThing44$qnvl

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x2a1c | st3@ (1,0x4106) park @0x2a29; st2@ (57,0x2c14) park @0x2a1d
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 080h, 000h, 000h, 075h, 012h ; 0x2a2a
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x2a38 | st3@ (40,0x0c1b) park @0x2a3f
        DB 00ah, 0c0h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh ; 0x2a46
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x2a54 | st2@ (57,0x2c14) park @0x2a56
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 064h, 066h ; 0x2a62 | st3@ (1,0x4106) park @0x2a63
        DB 089h, 046h, 0fah, 06ah, 002h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 036h, 04eh ; 0x2a70
        DB 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 08dh ; 0x2a7e | st3@ (50,0x12e5) park @0x2a84
        DB      066h, 0FEh, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x2a8c
@Op44_2a92$qnv:
_O44_2a92:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh  ; 0x2a92 | 0x2a8c | st2@ (57,0x2c14) park @0x2a93
        DB 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00eh, 0ffh, 076h ; 0x2a9a | st3@ (1,0x4106) park @0x2a9f
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh ; 0x2aa8 | st3@ (50,0x18b9) park @0x2ab5
        DB 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x2ab6 | st2@ (57,0x2c14) park @0x2ac1
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 09ah ; 0x2ac4 | st3@ (1,0x4106) park @0x2acd
        DB 0ffh, 0ffh, 000h, 000h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ah, 026h, 0ffh ; 0x2ad2 | st3@ (10,0x0895) park @0x2ad2
        DB 077h, 028h, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h ; 0x2ae0 | st3@ (50,0x1419) park @0x2aeb
        DB 000h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x2aee | st2@ (57,0x2c14) park @0x2af7
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 00eh ; 0x2afc | st3@ (1,0x4106) park @0x2b03
        DB 026h, 08ah, 047h, 03eh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 050h ; 0x2b0a | st3@ (15,0x0c5e) park @0x2b10
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 036h ; 0x2b18
        DB 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00eh ; 0x2b26 | st3@ (50,0x1b5b) park @0x2b2d
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x2b34 | st2@ (57,0x2c14) park @0x2b39
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 050h, 0ffh ; 0x2b42 | st3@ (30,0x16ec) park @0x2b4a; st3@ (1,0x4106) park @0x2b45
        DB 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h ; 0x2b50 | st3@ (12,0x071c) park @0x2b56
        DB 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch ; 0x2b5e
        DB 04fh,09ah,0ffh,0ffh,000h,000h,083h,0c4h,00eh,01fh,05dh,04dh,0cbh
@PopupHideThing44$qnvl:
        DB 0b8h
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x2b7a | st3@ (1,0x4106) park @0x2b86; st2@ (57,0x2c14) park @0x2b7a
        DB 000h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x2b88 | st3@ (27,0x0cc2) park @0x2b8b
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh ; 0x2b96 | st3@ (12,0x0764) park @0x2b97
        DB 076h, 00ah, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h ; 0x2ba4 | st3@ (50,0x0d9c) park @0x2baf
        DB 000h, 083h, 0c4h, 00eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x2bb2 | st2@ (57,0x2c14) park @0x2bbb
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 09ah, 0ffh, 0ffh ; 0x2bc0 | st3@ (30,0x0c3a) park @0x2bcc; st3@ (1,0x4106) park @0x2bc7
        DB 000h, 000h, 050h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h ; 0x2bce
        DB 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch ; 0x2bdc
        DB 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 012h, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x2bea | st3@ (50,0x19c9) park @0x2bec
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x2bf8 | st2@ (57,0x2c14) park @0x2bf8; st3@ (1,0x4106) park @0x2c04
        DB 000h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 050h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x2c06 | st3@ (19,0x1102) park @0x2c09
        DB 0ffh, 076h, 00ah, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh ; 0x2c14 | st3@ (50,0x1a8e) park @0x2c20
        DB 000h, 000h, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh ; 0x2c22
@Op44_2c2b$qnv:
_O44_2c2b:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x2c2b | st3@ (1,0x4106) park @0x2c38; st2@ (57,0x2c14) park @0x2c2c
        DB 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 036h, 04eh, 04fh, 0ffh ; 0x2c39
        DB 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh ; 0x2c47 | st3@ (50,0x1727) park @0x2c4b
        DB      0CBh  ; 0x2c55
@Op44_2c56$qnv:
_O44_2c56:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah  ; 0x2c56 | 0x2c55 | st2@ (57,0x2c14) park @0x2c57
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 036h, 04eh, 04fh ; 0x2c63 | st3@ (1,0x4106) park @0x2c63
        DB 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh ; 0x2c71 | st3@ (50,0x17ac) park @0x2c76
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2c7f | st2@ (57,0x2c14) park @0x2c82
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 050h, 0ffh, 076h, 00ch ; 0x2c8d | st3@ (49,0x16f1) park @0x2c93; st3@ (1,0x4106) park @0x2c8e
        DB 0ffh, 076h, 00ah, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh ; 0x2c9b | st3@ (50,0x1be9) park @0x2ca7
        DB 000h, 000h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x2ca9 | st2@ (57,0x2c14) park @0x2cb3
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 09ah, 0ffh ; 0x2cb7 | st3@ (49,0x16f1) park @0x2cc4; st3@ (1,0x4106) park @0x2cbf
        DB 0ffh, 000h, 000h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 036h, 04eh, 04fh ; 0x2cc5
        DB 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 01fh, 05dh ; 0x2cd3 | st3@ (50,0x1c71) park @0x2cd8
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 014h ; 0x2ce1 | st2@ (57,0x2c14) park @0x2ce4
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 036h ; 0x2cef | st3@ (1,0x4106) park @0x2cf1
        DB 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x2cfd | st3@ (50,0x1e68) park @0x2d04
        DB 0c4h, 01eh, 04ch, 04fh, 026h, 083h, 07fh, 014h, 002h, 00fh, 085h, 08bh, 000h, 016h ; 0x2d0b
        DB 08dh, 046h, 0f6h, 050h, 016h, 08dh, 046h, 0fah, 050h, 066h, 06ah, 000h, 08bh, 046h ; 0x2d19
        DB 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x2d27 | st3@ (24,0x0ec1) park @0x2d30
        DB 0c4h, 008h, 052h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 0c4h, 05eh ; 0x2d35 | st3@ (52,0x03db) park @0x2d3a
        DB 006h, 066h, 026h, 083h, 07fh, 072h, 001h, 076h, 057h, 066h, 06ah, 001h, 08bh, 046h ; 0x2d43
        DB 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x2d51 | st3@ (24,0x0ec1) park @0x2d5a
        DB 0c4h, 008h, 089h, 056h, 0ech, 089h, 046h, 0eah, 0c4h, 05eh, 0eah, 066h, 026h, 083h ; 0x2d5f
        DB 07fh, 015h, 001h, 075h, 031h, 016h, 08dh, 046h, 0eeh, 050h, 016h, 08dh, 046h, 0f2h ; 0x2d6d
        DB 050h, 066h, 06ah, 001h, 08bh, 046h, 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h ; 0x2d7b
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x2d89 | st3@ (52,0x03db) park @0x2d94; st3@ (24,0x0ec1) park @0x2d8a
        DB 000h, 083h, 0c4h, 00ch, 066h, 08bh, 046h, 0eeh, 066h, 089h, 046h, 0f6h, 08dh, 066h ; 0x2d97
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x2da5 | st2@ (57,0x2c14) park @0x2dab
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh ; 0x2db3 | st3@ (1,0x4106) park @0x2db7
        DB 093h, 000h, 000h, 074h, 039h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 093h, 000h, 000h ; 0x2dc1
        DB 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 084h, 000h, 000h, 000h, 000h, 000h, 0c4h ; 0x2dcf
        DB 05eh, 006h, 026h, 0c6h, 087h, 092h, 000h, 001h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h ; 0x2ddd
        DB 091h, 000h, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 09eh, 0ddh, 083h ; 0x2deb
        DB 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh              ; 0x2df9

SEG44C  ENDS
        END
