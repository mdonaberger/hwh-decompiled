; O44_2401.ASM - MAIN16.DLL ord-44 cell [0x2401,0x2619) (536 B of 17498; seg 44 gid 0x1158, fn [0x2401,0x2491) + fn [0x24f1,0x2619) + run [0x2491,0x24f1) - BYTE at the odd seam).
; Segment md5 45e64cab508f37b1dcd8e360148eea8e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 26: st2 x3, st3 x19, st5 x4; far-call sites 0.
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
; BYTE SEGDEF (start 0x2401 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.

        .286

SEG44C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG44C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x2401 | st3@ (1,0x4106) park @0x240e; st2@ (57,0x2c14) park @0x2402
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 080h, 000h, 001h, 080h, 07eh ; 0x240f
        DB 00ah, 000h, 074h, 017h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 081h, 000h, 001h, 0ffh ; 0x241d
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ffh ; 0x242b | st3@ (40,0x25e6) park @0x2431
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah ; 0x2439 | st3@ (40,0x0bf1) park @0x243f
        DB 0c0h, 074h, 035h, 080h, 07eh, 00ah, 000h, 075h, 02fh, 06ah, 000h, 06ah, 008h, 0ffh ; 0x2447
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0a3h, 0f9h, 083h, 0c4h, 008h, 06ah, 000h ; 0x2455
        DB 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 092h, 0f9h, 083h, 0c4h ; 0x2463
        DB 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 088h, 0fbh, 083h, 0c4h, 004h ; 0x2471
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 067h, 000h, 083h, 0c4h, 004h ; 0x247f
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h ; 0x248d | st3@ (40,0x2666) park @0x2491
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0f6h, 0ffh, 000h, 000h ; 0x249b | st3@ (40,0x2666) park @0x249f
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0f2h, 0ffh, 000h, 000h ; 0x24a9 | st3@ (40,0x2666) park @0x24ad
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d4h, 0ffh, 000h, 000h, 005h, 000h ; 0x24b7
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x24c5 | st5@ (44,0x2491) park @0x24cf
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x24d3 | st5@ (44,0x249f) park @0x24df
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 026h, 000h, 005h, 000h, 000h, 000h ; 0x24e1
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 03eh ; 0x24ef | st2@ (57,0x2c14) park @0x24f2; st5@ (44,0x24ad) park @0x24ef
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh ; 0x24fd | st3@ (55,0x0000) park @0x250a; st5@ (44,0x24bb) park @0x2507; st2@ (44,0x0000) park @0x2504; st3@ (1,0x4106) park @0x24ff
        DB 0ffh, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x250b | st3@ (40,0x0bf1) park @0x2515
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 00fh, 084h, 0deh, 004h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x2519
        DB 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 00fh, 084h, 084h ; 0x2527 | st3@ (40,0x0bf1) park @0x2529
        DB 001h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h ; 0x2535
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x2543 | st3@ (52,0x039f) park @0x254e; st3@ (24,0x0ec1) park @0x2544
        DB 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 0c4h ; 0x2551
        DB 05eh, 006h, 066h, 026h, 085h, 087h, 08ch, 000h, 00fh, 085h, 04fh, 001h, 0c4h, 05eh ; 0x255f
        DB 006h, 026h, 080h, 0bfh, 0bbh, 000h, 000h, 00fh, 085h, 087h, 000h, 066h, 06ah, 000h ; 0x256d
        DB 08bh, 046h, 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x257b | st3@ (24,0x0ec1) park @0x2586
        DB 000h, 083h, 0c4h, 008h, 052h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x2589 | st3@ (52,0x03bf) park @0x2590
        DB 00ah, 0c0h, 074h, 064h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 07fh, 000h, 074h, 05ah ; 0x2597
        DB 016h, 08dh, 046h, 0cch, 050h, 016h, 08dh, 046h, 0d0h, 050h, 066h, 06ah, 000h, 08bh ; 0x25a5
        DB 046h, 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x25b3 | st3@ (24,0x0ec1) park @0x25bd
        DB 083h, 0c4h, 008h, 052h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 066h ; 0x25c1 | st3@ (52,0x03db) park @0x25c7
        DB 0ffh, 076h, 0cch, 066h, 0ffh, 076h, 0d0h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h ; 0x25cf
        DB 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 066h, 0ffh ; 0x25dd | st3@ (2,0x0ef8) park @0x25e2
        DB 076h, 0cch, 066h, 0ffh, 076h, 0d0h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x25eb | st3@ (42,0x3d8d) park @0x25f8
        DB 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 06eh ; 0x25f9
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h ; 0x2607 | st3@ (24,0x0ec1) park @0x260d
        DB 056h, 0cah, 089h, 046h                          ; 0x2615

SEG44C  ENDS
        END
