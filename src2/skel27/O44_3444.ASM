; O44_3444.ASM - MAIN16.DLL ord-44 cell [0x3444,0x39be) (1402 B of 17498; seg 44 gid 0x1158, run [0x3444,0x39be)).
; Segment md5 45e64cab508f37b1dcd8e360148eea8e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 37: st3 x32, st5 x5; far-call sites 0.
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
; WORD SEGDEF (start 0x3444 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.

        .286

SEG44C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG44C

        DB 086h, 068h, 0ffh, 066h, 08bh, 046h, 0f6h, 066h, 089h, 086h, 07ch, 0ffh, 0ffh, 0b6h ; 0x3444
        DB 07ah, 0ffh, 0ffh, 0b6h, 078h, 0ffh, 0c4h, 09eh, 078h, 0ffh, 026h, 0c4h, 01fh, 026h ; 0x3452
        DB 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 089h, 096h, 05ch, 0ffh, 089h, 086h, 05ah, 0ffh ; 0x3460
        DB 066h, 08bh, 046h, 0f6h, 066h, 089h, 086h, 070h, 0ffh, 0e9h, 040h, 003h, 0ffh, 0b6h ; 0x346e
        DB 07ah, 0ffh, 0ffh, 0b6h, 078h, 0ffh, 0c4h, 09eh, 078h, 0ffh, 026h, 0c4h, 01fh, 026h ; 0x347c
        DB 0ffh, 05fh, 010h, 083h, 0c4h, 004h, 089h, 096h, 076h, 0ffh, 089h, 086h, 074h, 0ffh ; 0x348a
        DB 066h, 08bh, 086h, 074h, 0ffh, 066h, 03bh, 086h, 070h, 0ffh, 00fh, 08eh, 085h, 000h ; 0x3498
        DB 066h, 08bh, 086h, 074h, 0ffh, 066h, 02bh, 086h, 070h, 0ffh, 066h, 083h, 0c0h, 002h ; 0x34a6
        DB 066h, 050h, 016h, 08dh, 046h, 0c2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x34b4 | st3@ (34,0x13e5) park @0x34bc
        DB 008h, 066h, 08bh, 046h, 0cah, 066h, 089h, 086h, 068h, 0ffh, 066h, 06ah, 000h, 066h ; 0x34c2
        DB 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 0b6h, 074h, 0ffh, 066h, 0ffh, 0b6h, 070h ; 0x34d0
        DB 0ffh, 0ffh, 0b6h, 06ah, 0ffh, 0ffh, 0b6h, 068h, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x34de
        DB 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch ; 0x34ec | st3@ (2,0x0bde) park @0x34f3
        DB 016h, 08dh, 046h, 0c2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 016h ; 0x34fa | st3@ (34,0x1668) park @0x3500
        DB 08dh, 046h, 0c2h, 050h, 016h, 08dh, 046h, 0e2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x3508 | st3@ (34,0x1486) park @0x3512
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0c2h, 050h, 016h, 08dh, 046h, 0d2h, 050h, 09ah ; 0x3516
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 09eh, 05ah, 0ffh, 066h, 026h, 083h ; 0x3524 | st3@ (34,0x1486) park @0x3524
        DB 07fh, 004h, 011h, 00fh, 085h, 085h, 001h, 016h, 0c7h, 046h, 08ch, 00eh, 000h, 0ffh ; 0x3532
        DB 0b6h, 05ch, 0ffh, 0ffh, 0b6h, 05ah, 0ffh, 016h, 08dh, 046h, 0b2h, 050h, 09ah, 0ffh ; 0x3540 | st3@ (26,0x1ab7) park @0x354d
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh, 046h, 0b2h, 050h, 016h, 08dh, 046h, 0e2h ; 0x354e
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h ; 0x355c | st3@ (34,0x1486) park @0x355e
        DB 0b2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0ffh, 0b6h, 05ch, 0ffh ; 0x356a | st3@ (34,0x0f3c) park @0x356d
        DB 0ffh, 0b6h, 05ah, 0ffh, 0c4h, 09eh, 05ah, 0ffh, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x3578
        DB 010h, 083h, 0c4h, 004h, 089h, 096h, 062h, 0ffh, 089h, 086h, 060h, 0ffh, 08bh, 086h ; 0x3586
        DB 060h, 0ffh, 040h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 096h ; 0x3594 | st3@ (1,0x4080) park @0x3599
        DB 066h, 0ffh, 089h, 086h, 064h, 0ffh, 066h, 083h, 0beh, 064h, 0ffh, 000h, 00fh, 084h ; 0x35a2
        DB 0ebh, 000h, 0c7h, 086h, 030h, 0ffh, 000h, 000h, 0c7h, 086h, 032h, 0ffh, 000h, 000h ; 0x35b0
        DB 0c7h, 086h, 034h, 0ffh, 000h, 000h, 0c7h, 086h, 036h, 0ffh, 0ffh, 0ffh, 0c7h, 086h ; 0x35be
        DB 038h, 0ffh, 0ffh, 0ffh, 0c7h, 086h, 03ah, 0ffh, 0ffh, 0ffh, 0c7h, 086h, 03ch, 0ffh ; 0x35cc
        DB 000h, 000h, 0c7h, 086h, 03eh, 0ffh, 009h, 000h, 0c7h, 086h, 040h, 0ffh, 000h, 000h ; 0x35da
        DB 0c7h, 086h, 042h, 0ffh, 000h, 000h, 0c7h, 086h, 044h, 0ffh, 000h, 000h, 0c7h, 086h ; 0x35e8
        DB 046h, 0ffh, 000h, 000h, 0c7h, 086h, 04ch, 0ffh, 0ffh, 0ffh, 0c7h, 086h, 050h, 0ffh ; 0x35f6
        DB 001h, 000h, 0c7h, 086h, 04ah, 0ffh, 0ffh, 0ffh, 0c7h, 086h, 04eh, 0ffh, 001h, 000h ; 0x3604
        DB 0c7h, 086h, 048h, 0ffh, 000h, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah ; 0x3612
        DB 000h, 0ffh, 0b6h, 066h, 0ffh, 0ffh, 0b6h, 064h, 0ffh, 08dh, 086h, 030h, 0ffh, 08ch ; 0x3620
        DB 0d2h, 0b9h, 022h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 0b6h, 05ch, 0ffh, 0ffh ; 0x362e | st3@ (1,0x47eb) park @0x3633
        DB 0b6h, 05ah, 0ffh, 0c4h, 09eh, 05ah, 0ffh, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 014h ; 0x363c
        DB 083h, 0c4h, 036h, 066h, 08bh, 086h, 064h, 0ffh, 066h, 089h, 086h, 056h, 0ffh, 0c7h ; 0x364a
        DB 046h, 08ch, 016h, 000h, 0ffh, 0b6h, 058h, 0ffh, 0ffh, 0b6h, 056h, 0ffh, 016h, 08dh ; 0x3658
        DB 046h, 0a2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 096h, 054h ; 0x3666 | st3@ (34,0x0e42) park @0x366a
        DB 0ffh, 089h, 086h, 052h, 0ffh, 0ffh, 0b6h, 054h, 0ffh, 0ffh, 0b6h, 052h, 0ffh, 016h ; 0x3674
        DB 08dh, 046h, 0d2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 06ah, 002h ; 0x3682 | st3@ (34,0x1486) park @0x3687
        DB 016h, 08dh, 046h, 0a2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h ; 0x3690 | st3@ (34,0x0f3c) park @0x3696
        DB 083h, 0beh, 064h, 0ffh, 000h, 074h, 019h, 0ffh, 0b6h, 066h, 0ffh, 0ffh, 0b6h, 064h ; 0x369e
        DB 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 066h, 0c7h, 086h, 064h, 0ffh ; 0x36ac | st3@ (1,0x3f8a) park @0x36ae
        DB 000h, 000h, 000h, 000h, 0ffh, 0b6h, 05ch, 0ffh, 0ffh, 0b6h, 05ah, 0ffh, 09ah, 0ffh ; 0x36ba | st3@ (51,0x1e1e) park @0x36c7
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 00fh, 084h, 0bch, 000h, 080h, 0beh ; 0x36c8
        DB 05fh, 0ffh, 000h, 074h, 017h, 066h, 0ffh, 0b6h, 074h, 0ffh, 0ffh, 076h, 008h, 0ffh ; 0x36d6
        DB 076h, 006h, 00eh, 0e8h, 09ah, 0d8h, 083h, 0c4h, 008h, 0c6h, 086h, 05fh, 0ffh, 000h ; 0x36e4
        DB 066h, 0ffh, 0b6h, 074h, 0ffh, 066h, 0ffh, 0b6h, 07ch, 0ffh, 016h, 08dh, 046h, 0d2h ; 0x36f2
        DB 050h, 016h, 08dh, 046h, 0e2h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x3700
        DB 0e8h, 0adh, 002h, 083h, 0c4h, 014h, 016h, 08dh, 046h, 0e2h, 050h, 09ah, 0ffh, 0ffh ; 0x370e | st3@ (34,0x163c) park @0x371a
        DB 000h, 000h, 083h, 0c4h, 004h, 016h, 08dh, 046h, 0d2h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x371c | st3@ (34,0x163c) park @0x3727
        DB 000h, 083h, 0c4h, 004h, 066h, 08bh, 086h, 074h, 0ffh, 066h, 040h, 066h, 089h, 086h ; 0x372a
        DB 07ch, 0ffh, 080h, 0beh, 05fh, 0ffh, 000h, 074h, 023h, 0c4h, 09eh, 05ah, 0ffh, 066h ; 0x3738
        DB 026h, 083h, 07fh, 004h, 005h, 074h, 017h, 066h, 0ffh, 0b6h, 074h, 0ffh, 0ffh, 076h ; 0x3746
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0d8h, 083h, 0c4h, 008h, 0c6h, 086h, 05fh ; 0x3754
        DB 0ffh, 000h, 0c4h, 09eh, 05ah, 0ffh, 066h, 026h, 083h, 07fh, 004h, 009h, 075h, 005h ; 0x3762
        DB 0c6h, 086h, 05fh, 0ffh, 001h, 066h, 0ffh, 0b6h, 074h, 0ffh, 0ffh, 0b6h, 05ch, 0ffh ; 0x3770
        DB 0ffh, 0b6h, 05ah, 0ffh, 0c4h, 09eh, 05ah, 0ffh, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x377e
        DB 038h, 083h, 0c4h, 008h, 0ffh, 0b6h, 07ah, 0ffh, 0ffh, 0b6h, 078h, 0ffh, 0c4h, 09eh ; 0x378c
        DB 078h, 0ffh, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 004h, 089h, 096h ; 0x379a
        DB 05ch, 0ffh, 089h, 086h, 05ah, 0ffh, 066h, 08bh, 086h, 074h, 0ffh, 066h, 040h, 066h ; 0x37a8
        DB 089h, 086h, 070h, 0ffh, 066h, 083h, 0beh, 05ah, 0ffh, 000h, 00fh, 085h, 0b6h, 0fch ; 0x37b6
        DB 066h, 08bh, 086h, 070h, 0ffh, 066h, 03bh, 086h, 06ch, 0ffh, 00fh, 08fh, 0c3h, 000h ; 0x37c4
        DB 066h, 08bh, 086h, 06ch, 0ffh, 066h, 02bh, 086h, 070h, 0ffh, 066h, 040h, 066h, 050h ; 0x37d2
        DB 016h, 08dh, 046h, 0c2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h ; 0x37e0 | st3@ (34,0x13e5) park @0x37e6
        DB 08bh, 046h, 0cah, 066h, 089h, 086h, 068h, 0ffh, 066h, 06ah, 000h, 066h, 06ah, 000h ; 0x37ee
        DB 066h, 06ah, 000h, 066h, 0ffh, 0b6h, 06ch, 0ffh, 066h, 0ffh, 0b6h, 070h, 0ffh, 0ffh ; 0x37fc
        DB 0b6h, 06ah, 0ffh, 0ffh, 0b6h, 068h, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h ; 0x380a
        DB 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch, 016h, 08dh ; 0x3818 | st3@ (2,0x0bde) park @0x381d
        DB 046h, 0c2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 016h, 08dh, 046h ; 0x3826 | st3@ (34,0x1668) park @0x382a
        DB 0c2h, 050h, 016h, 08dh, 046h, 0e2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x3834 | st3@ (34,0x1486) park @0x383c
        DB 008h, 016h, 08dh, 046h, 0c2h, 050h, 016h, 08dh, 046h, 0d2h, 050h, 09ah, 0ffh, 0ffh ; 0x3842 | st3@ (34,0x1486) park @0x384e
        DB 000h, 000h, 083h, 0c4h, 008h, 080h, 0beh, 05fh, 0ffh, 000h, 074h, 017h, 066h, 0ffh ; 0x3850
        DB 0b6h, 074h, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 019h, 0d7h, 083h ; 0x385e
        DB 0c4h, 008h, 0c6h, 086h, 05fh, 0ffh, 000h, 066h, 0ffh, 0b6h, 06ch, 0ffh, 066h, 0ffh ; 0x386c
        DB 0b6h, 07ch, 0ffh, 016h, 08dh, 046h, 0d2h, 050h, 016h, 08dh, 046h, 0e2h, 050h, 0ffh ; 0x387a
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 02ch, 001h, 083h, 0c4h, 014h, 066h ; 0x3888
        DB 083h, 0beh, 078h, 0ffh, 000h, 074h, 053h, 066h, 08bh, 086h, 078h, 0ffh, 066h, 089h ; 0x3896
        DB 046h, 09eh, 066h, 083h, 07eh, 09eh, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0a0h ; 0x38a4
        DB 0ffh, 076h, 09eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h ; 0x38b2 | st3@ (55,0x030b) park @0x38b6
        DB 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 08ch, 026h, 000h, 06ah, 003h ; 0x38c0
        DB 0ffh, 076h, 0a0h, 0ffh, 076h, 09eh, 0c4h, 05eh, 09eh, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x38ce
        DB 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 08ch, 01eh, 000h, 0ebh, 000h, 066h, 0c7h, 086h ; 0x38dc
        DB 078h, 0ffh, 000h, 000h, 000h, 000h, 06ah, 002h, 016h, 08dh, 046h, 0c2h, 050h, 09ah ; 0x38ea
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0d2h, 050h ; 0x38f8 | st3@ (34,0x0f3c) park @0x38f8
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0e2h ; 0x3906 | st3@ (34,0x0f3c) park @0x3907
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h ; 0x3914 | st3@ (34,0x0f3c) park @0x3916
        DB 0f2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 046h, 080h, 036h ; 0x3922 | st3@ (48,0x0a42) park @0x3925
        DB 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h ; 0x3930 | st3@ (20,0x1e39) park @0x393a
        DB 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x393e | st3@ (44,0x40d3) park @0x3948
        DB 087h, 020h, 0eah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x394c | st3@ (4,0x2908) park @0x3956
        DB 004h, 000h, 0aah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x395a | st3@ (44,0x40d3) park @0x3964
        DB 087h, 020h, 0e6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x3968 | st3@ (4,0x2908) park @0x3972
        DB 004h, 000h, 0aah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3976
        DB 0c8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x3984 | st5@ (44,0x393a) park @0x398c
        DB 000h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 006h, 000h, 0ffh, 0ffh, 016h, 000h ; 0x3992 | st5@ (44,0x3948) park @0x399c
        DB 005h, 000h, 006h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x39a0 | st5@ (44,0x3956) park @0x39a4
        DB 026h, 000h, 005h, 000h, 006h, 000h, 0ffh, 0ffh, 02eh, 000h, 005h, 000h, 006h, 000h ; 0x39ae | st5@ (44,0x3964) park @0x39b4
        DB 0ffh, 0ffh                                      ; 0x39bc | st5@ (44,0x3972) park @0x39bc

SEG44C  ENDS
        END
