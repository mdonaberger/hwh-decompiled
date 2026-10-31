; O44_2619.ASM - MAIN16.DLL ord-44 cell [0x2619,0x2a1c) (1027 B of 17498; seg 44 gid 0x1158, run [0x2619,0x2a1c) - BYTE at the odd seam).
; Segment md5 45e64cab508f37b1dcd8e360148eea8e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 32: st3 x32; far-call sites 0.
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
; BYTE SEGDEF (start 0x2619 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.

        .286

SEG44C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG44C

        DB 0c8h, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h, 0c4h, 05eh, 0c8h, 026h, 0c4h, 01fh, 026h ; 0x2619
        DB 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 06eh ; 0x2627
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h ; 0x2635 | st3@ (24,0x0ec1) park @0x263b
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h ; 0x2643 | st3@ (52,0x039f) park @0x2645
        DB 010h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 009h, 087h, 08ch, 000h, 066h ; 0x2651
        DB 06ah, 000h, 08bh, 046h, 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x265f | st3@ (5,0x0aa1) park @0x266c
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h ; 0x266d
        DB 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah ; 0x267b
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h ; 0x2689 | st3@ (55,0x030b) park @0x2689
        DB 006h, 010h, 000h, 0c7h, 046h, 0e0h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh ; 0x2697
        DB 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h ; 0x26a5
        DB 0c7h, 046h, 0e0h, 006h, 000h, 0ebh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x26b3
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 00fh, 084h, 08eh, 001h, 066h ; 0x26c1 | st3@ (40,0x0bf1) park @0x26c1
        DB 06ah, 000h, 08bh, 046h, 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x26cf | st3@ (24,0x0ec1) park @0x26dc
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h ; 0x26dd | st3@ (52,0x039f) park @0x26e6
        DB 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 083h, 0f8h ; 0x26eb
        DB 001h, 00fh, 085h, 05eh, 001h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 08ch, 000h ; 0x26f9
        DB 0a8h, 001h, 00fh, 085h, 04fh, 001h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 0bbh, 000h ; 0x2707
        DB 000h, 00fh, 085h, 087h, 000h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 06eh, 000h ; 0x2715
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h ; 0x2723 | st3@ (24,0x0ec1) park @0x2728
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 064h, 0c4h, 05eh ; 0x2731 | st3@ (52,0x03bf) park @0x2732
        DB 006h, 026h, 080h, 07fh, 07fh, 000h, 074h, 05ah, 016h, 08dh, 046h, 0cch, 050h, 016h ; 0x273f
        DB 08dh, 046h, 0d0h, 050h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 06eh, 000h, 0ffh ; 0x274d
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 09ah ; 0x275b | st3@ (24,0x0ec1) park @0x275f
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 0cch, 066h, 0ffh, 076h ; 0x2769 | st3@ (52,0x03db) park @0x2769
        DB 0d0h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh ; 0x2777 | st3@ (2,0x0ef8) park @0x2784
        DB 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 0cch, 066h, 0ffh, 076h, 0d0h ; 0x2785
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch ; 0x2793 | st3@ (42,0x3d8d) park @0x279a
        DB 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x27a1
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0c6h, 089h, 046h, 0c4h, 0ffh ; 0x27af | st3@ (24,0x0ec1) park @0x27af
        DB 076h, 0c6h, 0ffh, 076h, 0c4h, 0c4h, 05eh, 0c4h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x27bd
        DB 004h, 083h, 0c4h, 004h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 06eh, 000h, 0ffh ; 0x27cb
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 09ah ; 0x27d9 | st3@ (24,0x0ec1) park @0x27dd
        DB 0ffh, 0ffh, 000h, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h ; 0x27e7 | st3@ (52,0x039f) park @0x27e7
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 009h, 087h, 08ch, 000h, 066h, 06ah, 000h ; 0x27f5
        DB 08bh, 046h, 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x2803 | st3@ (5,0x0aa1) park @0x280e
        DB 000h, 083h, 0c4h, 008h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h ; 0x2811
        DB 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh ; 0x281f | st3@ (55,0x030b) park @0x282b
        DB 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h ; 0x282d
        DB 000h, 0c7h, 046h, 0e0h, 01eh, 000h, 06ah, 003h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x283b
        DB 0c4h, 05eh, 0f6h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h ; 0x2849
        DB 0e0h, 016h, 000h, 0ebh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh ; 0x2857 | st3@ (40,0x0bf1) park @0x2863
        DB 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 00fh, 084h, 08eh, 001h, 066h, 06ah, 000h ; 0x2865
        DB 08bh, 046h, 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x2873 | st3@ (24,0x0ec1) park @0x287e
        DB 000h, 083h, 0c4h, 008h, 052h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c1h, 0e0h ; 0x2881 | st3@ (52,0x039f) park @0x2888
        DB 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 083h, 0f8h, 002h, 00fh ; 0x288f
        DB 085h, 05eh, 001h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 08ch, 000h, 0a8h, 002h ; 0x289d
        DB 00fh, 085h, 04fh, 001h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 0bbh, 000h, 000h, 00fh ; 0x28ab
        DB 085h, 087h, 000h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 06eh, 000h, 0ffh, 076h ; 0x28b9
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 09ah, 0ffh ; 0x28c7 | st3@ (52,0x03bf) park @0x28d4; st3@ (24,0x0ec1) park @0x28ca
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 064h, 0c4h, 05eh, 006h, 026h ; 0x28d5
        DB 080h, 07fh, 07fh, 000h, 074h, 05ah, 016h, 08dh, 046h, 0cch, 050h, 016h, 08dh, 046h ; 0x28e3
        DB 0d0h, 050h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h ; 0x28f1
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 09ah, 0ffh, 0ffh ; 0x28ff | st3@ (52,0x03db) park @0x290b; st3@ (24,0x0ec1) park @0x2901
        DB 000h, 000h, 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 0cch, 066h, 0ffh, 076h, 0d0h, 0c4h ; 0x290d
        DB 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h ; 0x291b | st3@ (2,0x0ef8) park @0x2926
        DB 000h, 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 0cch, 066h, 0ffh, 076h, 0d0h, 0ffh, 076h ; 0x2929
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 066h, 06ah ; 0x2937 | st3@ (42,0x3d8d) park @0x293c
        DB 000h, 08bh, 046h, 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x2945 | st3@ (24,0x0ec1) park @0x2951
        DB 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0c2h, 089h, 046h, 0c0h, 0ffh, 076h, 0c2h ; 0x2953
        DB 0ffh, 076h, 0c0h, 0c4h, 05eh, 0c0h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h ; 0x2961
        DB 0c4h, 004h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h ; 0x296f
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 09ah, 0ffh, 0ffh ; 0x297d | st3@ (52,0x039f) park @0x2989; st3@ (24,0x0ec1) park @0x297f
        DB 000h, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h ; 0x298b
        DB 0c4h, 05eh, 006h, 066h, 026h, 009h, 087h, 08ch, 000h, 066h, 06ah, 000h, 08bh, 046h ; 0x2999
        DB 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x29a7 | st3@ (5,0x0aa1) park @0x29b0
        DB 0c4h, 008h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 074h ; 0x29b5
        DB 03ah, 06ah, 000h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x29c3 | st3@ (55,0x030b) park @0x29cd
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h ; 0x29d1
        DB 046h, 0e0h, 02eh, 000h, 06ah, 003h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0c4h, 05eh ; 0x29df
        DB 0f2h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e0h, 026h ; 0x29ed
        DB 000h, 0ebh, 000h, 0ebh, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h ; 0x29fb
        DB 09fh, 003h, 083h, 0c4h, 004h, 08bh, 046h, 0d4h, 036h, 0a3h, 014h, 000h, 08dh, 066h ; 0x2a09
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                    ; 0x2a17

SEG44C  ENDS
        END
