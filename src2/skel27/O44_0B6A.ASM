; O44_0B6A.ASM - MAIN16.DLL ord-44 cell [0x0b6a,0x0f4a) (992 B of 17498; seg 44 gid 0x1158, 9 fns [0x0b6a..0x0f4a] + 2 inter-fn runs).
; Segment md5 45e64cab508f37b1dcd8e360148eea8e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 38: st2 x10, st3 x26, st5 x2; far-call sites 0.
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
; WORD SEGDEF (start 0x0b6a even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.

        .286

        PUBLIC  @Op44_0eec$qnv, _O44_0eec
SEG44C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG44C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x0b6a | st3@ (1,0x4106) park @0x0b77; st2@ (57,0x2c14) park @0x0b6b
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 091h, 000h, 001h, 0ffh, 076h ; 0x0b78
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 01bh, 022h, 083h, 0c4h, 004h, 01fh, 05dh ; 0x0b86
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0b94 | st2@ (57,0x2c14) park @0x0b97
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h ; 0x0ba2 | st3@ (1,0x4106) park @0x0ba3
        DB 052h, 014h, 083h, 0c4h, 004h, 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x0bb0
        DB 00eh, 0e8h, 03fh, 018h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x0bbe | st2@ (57,0x2c14) park @0x0bca
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0bcc | st3@ (1,0x4106) park @0x0bd6
        DB 0c4h, 01eh, 04ch, 04fh, 026h, 083h, 07fh, 014h, 003h, 075h, 006h, 06ah, 001h, 06ah ; 0x0bda
        DB 008h, 0ebh, 004h, 06ah, 001h, 06ah, 009h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x0be8
        DB 00eh, 0e8h, 007h, 012h, 083h, 0c4h, 008h, 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0bf6
        DB 006h, 090h, 00eh, 0e8h, 0f7h, 017h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x0c04
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x0c12 | st3@ (1,0x4106) park @0x0c1e; st2@ (57,0x2c14) park @0x0c12
        DB 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 03ch, 001h, 073h, 003h, 0e9h ; 0x0c20
        DB 082h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 03ch, 001h, 075h, 03eh, 0c4h ; 0x0c2e
        DB 05eh, 006h, 066h, 026h, 083h, 0bfh, 088h, 000h, 000h, 075h, 002h, 0ebh, 02eh, 0c4h ; 0x0c3c
        DB 05eh, 006h, 066h, 026h, 0ffh, 0b7h, 088h, 000h, 066h, 06ah, 000h, 08bh, 046h, 006h ; 0x0c4a
        DB 005h, 038h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0c58 | st3@ (24,0x0ec1) park @0x0c60
        DB 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 046h, 012h ; 0x0c66
        DB 083h, 0c4h, 00ch, 0ebh, 039h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 03ch, 001h ; 0x0c74
        DB 076h, 02eh, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 0b7h, 088h, 000h, 066h, 06ah, 000h ; 0x0c82
        DB 08bh, 046h, 006h, 005h, 038h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0c90 | st3@ (24,0x0ec1) park @0x0c9b
        DB 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x0c9e
        DB 0e8h, 0c0h, 012h, 083h, 0c4h, 00ch, 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0cac
        DB 090h, 00eh, 0e8h, 042h, 017h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x0cba | st2@ (57,0x2c14) park @0x0cc7
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x0cc8 | st3@ (1,0x4106) park @0x0cd3
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 083h, 026h, 083h, 0c4h ; 0x0cd6
        DB 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 07fh, 001h, 06ah, 000h, 0ffh, 076h, 008h ; 0x0ce4
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 007h, 017h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh ; 0x0cf2
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x0d00 | st2@ (57,0x2c14) park @0x0d02
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0bah, 000h, 000h, 08bh ; 0x0d0e | st3@ (1,0x4106) park @0x0d0e
        DB 046h, 006h, 005h, 0b6h, 000h, 0ffh, 076h, 008h, 050h, 08bh, 046h, 006h, 005h, 0b2h ; 0x0d1c
        DB 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh ; 0x0d2a | st3@ (42,0x3be5) park @0x0d36
        DB 000h, 000h, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 0b2h, 000h ; 0x0d38
        DB 0c4h, 05eh, 006h, 066h, 026h, 03bh, 087h, 0b6h, 000h, 075h, 047h, 0c4h, 05eh, 006h ; 0x0d46
        DB 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0d54 | st3@ (2,0x0b88) park @0x0d5d
        DB 0c4h, 004h, 052h, 050h, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x0d62
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 066h, 06ah, 000h, 0c4h, 05eh, 006h, 026h ; 0x0d70 | st3@ (42,0x3b9d) park @0x0d70
        DB 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0d7e | st3@ (2,0x103c) park @0x0d86
        DB 008h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 092h, 000h, 001h, 0ebh, 020h, 0c4h, 05eh ; 0x0d8c
        DB 006h, 066h, 026h, 0ffh, 0b7h, 0b2h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 0b7h ; 0x0d9a
        DB 0b2h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0da8 | st3@ (42,0x3d8d) park @0x0db1
        DB 0c4h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0f3h, 000h, 083h ; 0x0db6
        DB 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0f2h, 0ffh ; 0x0dc4 | st3@ (20,0x1e91) park @0x0dca
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d4h, 0ffh, 000h, 000h ; 0x0dd2
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x0de0 | st2@ (57,0x2c14) park @0x0de7; st5@ (44,0x0dca) park @0x0de4
        DB 08eh, 0d8h, 0b8h, 02ah, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh ; 0x0dee | st2@ (44,0x0000) park @0x0df9; st3@ (1,0x4106) park @0x0df4
        DB 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0e0h, 006h, 000h, 016h, 08dh ; 0x0dfc | st3@ (55,0x0000) park @0x0dff; st5@ (44,0x0dd8) park @0x0dfc
        DB 046h, 0f2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h ; 0x0e0a | st3@ (48,0x09d2) park @0x0e0e
        DB 026h, 0c6h, 087h, 0bah, 000h, 000h, 016h, 08dh, 046h, 0fah, 050h, 016h, 08dh, 046h ; 0x0e18
        DB 0f6h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0e26 | st3@ (42,0x3be5) park @0x0e2f
        DB 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah ; 0x0e34
        DB 0ffh, 0ffh, 000h, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h ; 0x0e42 | st3@ (2,0x0b88) park @0x0e42
        DB 0c4h, 004h, 066h, 03bh, 046h, 0f6h, 075h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0e50
        DB 00eh, 0e8h, 09fh, 0feh, 0ebh, 032h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h ; 0x0e5e
        DB 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 066h ; 0x0e6c | st3@ (2,0x0b88) park @0x0e70
        DB 0ffh, 076h, 0f6h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0e7a | st3@ (42,0x3b9d) park @0x0e84
        DB 083h, 0c4h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 020h, 000h ; 0x0e88
        DB 083h, 0c4h, 004h, 06ah, 002h, 016h, 08dh, 046h, 0f2h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0e96 | st3@ (48,0x0a42) park @0x0ea1
        DB 000h, 083h, 0c4h, 006h, 08bh, 046h, 0d4h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh ; 0x0ea4
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0eb2 | st2@ (57,0x2c14) park @0x0eb7
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 080h, 03eh, 05ch, 04fh, 000h, 075h, 004h ; 0x0ec0 | st3@ (1,0x4106) park @0x0ec3
        DB 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 07eh, 001h, 0ffh, 076h ; 0x0ece
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0c5h, 01eh, 083h, 0c4h, 004h, 01fh, 05dh ; 0x0edc
        DB      04Dh, 0CBh  ; 0x0eea
@Op44_0eec$qnv:
_O44_0eec:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 0B8h, 008h  ; 0x0eec | 0x0eea | st2@ (57,0x2c14) park @0x0eed
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 080h, 07eh, 00eh, 000h, 074h, 01fh, 066h, 08bh ; 0x0ef8 | st3@ (1,0x4106) park @0x0efa
        DB 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 08bh, 046h ; 0x0f06
        DB 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ebh ; 0x0f14 | st3@ (5,0x095b) park @0x0f1d
        DB 01dh, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0f6h, 0ffh, 076h, 0f8h, 0ffh, 076h ; 0x0f22
        DB 0f6h, 08bh, 046h, 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x0f30 | st3@ (5,0x090e) park @0x0f3c
        DB 000h, 000h, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0f3e

SEG44C  ENDS
        END
