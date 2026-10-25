; O44_30EA.ASM - MAIN16.DLL ord-44 cell [0x30ea,0x3444) (858 B of 17498; seg 44 gid 0x1158, fn [0x3365,0x3444) + head run [0x30ea,0x3365)).
; Segment md5 45e64cab508f37b1dcd8e360148eea8e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 26: st2 x2, st3 x19, st5 x5; far-call sites 0.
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
; WORD SEGDEF (start 0x30ea even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.

        .286

SEG44C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG44C

        DB 033h, 0f6h, 0e9h, 0c3h, 001h, 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 0ffh, 076h, 008h ; 0x30ea
        DB 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h ; 0x30f8
        DB 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h, 098h, 03dh, 02dh, 000h, 075h ; 0x3106
        DB 05ch, 08dh, 044h, 001h, 066h, 098h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 057h, 004h ; 0x3114
        DB 066h, 04ah, 066h, 03bh, 0c2h, 073h, 048h, 08dh, 044h, 001h, 066h, 098h, 066h, 050h ; 0x3122
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x3130
        DB 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h, 098h, 03dh ; 0x313e
        DB 020h, 000h, 075h, 021h, 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 0ffh, 076h, 008h, 0ffh ; 0x314c
        DB 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h ; 0x315a
        DB 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 0c6h, 007h, 02ch, 080h, 07eh, 0bfh, 000h, 074h ; 0x3168
        DB 053h, 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h ; 0x3176
        DB 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h ; 0x3184
        DB 08eh, 0c2h, 026h, 08ah, 007h, 098h, 03dh, 02eh, 000h, 075h, 027h, 066h, 00fh, 0bfh ; 0x3192
        DB 0c6h, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x31a0
        DB 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 0c6h ; 0x31ae
        DB 007h, 020h, 0c6h, 046h, 0bfh, 001h, 0ebh, 004h, 0c6h, 046h, 0bfh, 000h, 0ebh, 02ah ; 0x31bc
        DB 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh ; 0x31ca
        DB 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh ; 0x31d8
        DB 0c2h, 026h, 08ah, 007h, 098h, 03dh, 02eh, 000h, 075h, 004h, 0c6h, 046h, 0bfh, 001h ; 0x31e6
        DB 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh ; 0x31f4
        DB 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh ; 0x3202
        DB 0c2h, 026h, 08ah, 007h, 098h, 03dh, 03fh, 000h, 074h, 04ch, 066h, 00fh, 0bfh, 0c6h ; 0x3210
        DB 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh ; 0x321e
        DB 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h ; 0x322c
        DB 098h, 03dh, 021h, 000h, 074h, 026h, 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 0ffh, 076h ; 0x323a
        DB 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h ; 0x3248
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h, 098h, 03dh, 02eh, 000h ; 0x3256
        DB 075h, 002h, 08bh, 0feh, 08bh, 0c6h, 02bh, 0c7h, 03dh, 0f4h, 001h, 07eh, 040h, 08bh ; 0x3264
        DB 0feh, 0c7h, 046h, 0cch, 00eh, 000h, 01eh, 068h, 025h, 02ch, 016h, 08dh, 046h, 0deh ; 0x3272
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh, 046h, 0deh, 016h, 050h ; 0x3280 | st3@ (34,0x0e42) park @0x3282
        DB 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x328e | st3@ (34,0x1907) park @0x329b
        DB 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 06ah, 002h, 016h, 08dh, 046h, 0deh, 050h, 09ah ; 0x329c
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 046h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh ; 0x32aa | st3@ (34,0x0f3c) park @0x32aa
        DB 006h, 066h, 026h, 03bh, 047h, 004h, 00fh, 082h, 02dh, 0feh, 06ah, 002h, 016h, 08dh ; 0x32b8
        DB 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 046h, 0c0h ; 0x32c6 | st3@ (34,0x0f3c) park @0x32ca
        DB 036h, 0a3h, 014h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh ; 0x32d4 | st3@ (20,0x1e91) park @0x32e1
        DB 0ffh, 000h, 000h, 004h, 000h, 0f2h, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h ; 0x32e2 | st3@ (4,0x2908) park @0x32eb
        DB 000h, 0e2h, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0d2h, 0ffh, 000h ; 0x32f0 | st3@ (4,0x2908) park @0x32f5
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0c2h, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x32fe | st3@ (4,0x2908) park @0x32ff
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0b2h, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x330c | st3@ (4,0x2908) park @0x330d
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0a2h, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x331a | st3@ (4,0x2908) park @0x331b
        DB 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 09eh, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x3328 | st3@ (8,0x1c0e) park @0x3329
        DB 000h, 000h, 000h, 000h, 000h, 080h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x3336 | st5@ (44,0x32e1) park @0x3343
        DB 0ffh, 006h, 000h, 005h, 000h, 00eh, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 00eh ; 0x3344 | st5@ (44,0x330d) park @0x334b
        DB 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 01eh, 000h, 005h ; 0x3352 | st5@ (44,0x331b) park @0x3353
        DB 000h, 00eh, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x3360 | st2@ (57,0x2c14) park @0x3366; st5@ (44,0x3329) park @0x3363
        DB 0d8h, 0b8h, 0ceh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh ; 0x336e | st5@ (44,0x3337) park @0x337b; st2@ (44,0x0000) park @0x3378; st3@ (1,0x4106) park @0x3373
        DB 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 08ch, 006h, 000h, 016h, 08dh, 046h ; 0x337c | st3@ (55,0x0000) park @0x337e
        DB 0f2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 016h, 08dh, 046h, 0fah ; 0x338a | st3@ (48,0x09d2) park @0x338d
        DB 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x3398 | st3@ (42,0x3be5) park @0x33a5
        DB 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 066h, 08bh, 046h, 0f6h, 066h, 089h, 086h, 07ch ; 0x33a6
        DB 0ffh, 066h, 0ffh, 076h, 0fah, 066h, 0ffh, 076h, 0f6h, 066h, 06ah, 0ffh, 0c4h, 05eh ; 0x33b4
        DB 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x33c2 | st3@ (2,0x119e) park @0x33cc
        DB 083h, 0c4h, 010h, 089h, 096h, 07ah, 0ffh, 089h, 086h, 078h, 0ffh, 066h, 0c7h, 086h ; 0x33d0
        DB 074h, 0ffh, 000h, 000h, 000h, 000h, 066h, 0c7h, 086h, 070h, 0ffh, 000h, 000h, 000h ; 0x33de
        DB 000h, 066h, 08bh, 046h, 0fah, 066h, 089h, 086h, 06ch, 0ffh, 066h, 08bh, 086h, 06ch ; 0x33ec
        DB 0ffh, 066h, 02bh, 046h, 0f6h, 066h, 050h, 016h, 08dh, 046h, 0e2h, 050h, 09ah, 0ffh ; 0x33fa | st3@ (34,0x12cc) park @0x3407
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 08bh, 086h, 06ch, 0ffh, 066h, 02bh, 046h ; 0x3408
        DB 0f6h, 066h, 050h, 016h, 08dh, 046h, 0d2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x3416 | st3@ (34,0x12cc) park @0x341f
        DB 0c4h, 008h, 066h, 068h, 080h, 000h, 000h, 000h, 016h, 08dh, 046h, 0c2h, 050h, 09ah ; 0x3424
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c6h, 086h, 05fh, 0ffh, 000h, 066h, 08bh ; 0x3432 | st3@ (34,0x12cc) park @0x3432
        DB 046h, 0cah, 066h, 089h                          ; 0x3440

SEG44C  ENDS
        END
