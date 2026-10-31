; O44_03AC.ASM - MAIN16.DLL ord-44 cell [0x03ac,0x0b6a) (1982 B of 17498; seg 44 gid 0x1158, run [0x03ac,0x0b6a)).
; Segment md5 45e64cab508f37b1dcd8e360148eea8e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 48: st3 x48; far-call sites 0.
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
; WORD SEGDEF (start 0x03ac even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.

        .286

SEG44C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG44C

        DB 0c8h, 066h, 083h, 07eh, 0c8h, 000h, 075h, 014h, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x03ac
        DB 047h, 02ch, 066h, 089h, 046h, 0c8h, 066h, 0c7h, 046h, 0c4h, 000h, 000h, 000h, 000h ; 0x03ba
        DB 066h, 0ffh, 076h, 0c4h, 066h, 08bh, 046h, 0f6h, 066h, 048h, 066h, 083h, 0f8h, 0ffh ; 0x03c8
        DB 07eh, 008h, 066h, 08bh, 046h, 0f6h, 066h, 048h, 0ebh, 003h, 066h, 033h, 0c0h, 066h ; 0x03d6
        DB 050h, 066h, 06ah, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h ; 0x03e4
        DB 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 089h, 056h, 0b6h, 089h, 046h ; 0x03f2 | st3@ (2,0x119e) park @0x03f4
        DB 0b4h, 0ffh, 076h, 0b6h, 0ffh, 076h, 0b4h, 0c4h, 05eh, 0b4h, 026h, 0c4h, 01fh, 026h ; 0x0400
        DB 0ffh, 05fh, 004h, 0e9h, 065h, 002h, 066h, 083h, 07eh, 0c8h, 000h, 075h, 013h, 0c4h ; 0x040e
        DB 05eh, 0c0h, 066h, 026h, 083h, 07fh, 004h, 012h, 075h, 008h, 066h, 08bh, 046h, 0c0h ; 0x041c
        DB 066h, 089h, 046h, 0c8h, 066h, 083h, 07eh, 0bch, 000h, 075h, 013h, 0c4h, 05eh, 0c0h ; 0x042a
        DB 066h, 026h, 083h, 07fh, 004h, 007h, 075h, 008h, 066h, 08bh, 046h, 0c0h, 066h, 089h ; 0x0438
        DB 046h, 0bch, 033h, 0f6h, 0e9h, 00ch, 002h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h ; 0x0446
        DB 0b0h, 066h, 0ffh, 076h, 0b0h, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h ; 0x0454
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0aeh, 089h, 046h ; 0x0462 | st3@ (24,0x0ec1) park @0x0464
        DB 0ach, 0c4h, 05eh, 0ach, 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h ; 0x0470
        DB 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 00fh, 085h, 0d0h, 001h, 066h, 00fh, 0bfh, 0c6h ; 0x047e
        DB 066h, 089h, 046h, 0a8h, 066h, 0ffh, 076h, 0a8h, 08bh, 046h, 006h, 005h, 008h, 000h ; 0x048c
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h ; 0x049a | st3@ (24,0x0ec1) park @0x049f
        DB 0ffh, 076h, 0c2h, 0ffh, 076h, 0c0h, 0c4h, 05eh, 0c0h, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x04a8
        DB 05fh, 048h, 083h, 0c4h, 008h, 00ah, 0c0h, 00fh, 084h, 097h, 001h, 0c4h, 05eh, 0c0h ; 0x04b6
        DB 066h, 026h, 083h, 07fh, 004h, 004h, 075h, 042h, 0c4h, 05eh, 0c0h, 066h, 026h, 0ffh ; 0x04c4
        DB 077h, 004h, 066h, 06ah, 000h, 0ffh, 076h, 0c2h, 0ffh, 076h, 0c0h, 066h, 00fh, 0bfh ; 0x04d2
        DB 0c6h, 066h, 089h, 046h, 0a4h, 066h, 0ffh, 076h, 0a4h, 08bh, 046h, 006h, 005h, 018h ; 0x04e0
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 005h ; 0x04ee | st3@ (24,0x0ec1) park @0x04f4
        DB 004h, 000h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h ; 0x04fc | st3@ (45,0x0324) park @0x0507
        DB 000h, 083h, 0c4h, 014h, 0c4h, 05eh, 0c0h, 066h, 026h, 083h, 07fh, 004h, 013h, 075h ; 0x050a
        DB 042h, 0c4h, 05eh, 0c0h, 066h, 026h, 0ffh, 077h, 004h, 066h, 06ah, 000h, 0ffh, 076h ; 0x0518
        DB 0c2h, 0ffh, 076h, 0c0h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0a0h, 066h, 0ffh ; 0x0526
        DB 076h, 0a0h, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x0534 | st3@ (24,0x0ec1) park @0x0541
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 005h, 00eh, 000h, 052h, 050h, 0ffh, 076h, 008h ; 0x0542
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 014h, 0c4h, 05eh, 0c0h ; 0x0550 | st3@ (45,0x0324) park @0x0554
        DB 066h, 026h, 083h, 07fh, 004h, 002h, 075h, 042h, 0c4h, 05eh, 0c0h, 066h, 026h, 0ffh ; 0x055e
        DB 077h, 004h, 066h, 06ah, 000h, 0ffh, 076h, 0c2h, 0ffh, 076h, 0c0h, 066h, 00fh, 0bfh ; 0x056c
        DB 0c6h, 066h, 089h, 046h, 09ch, 066h, 0ffh, 076h, 09ch, 08bh, 046h, 006h, 005h, 018h ; 0x057a
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 005h ; 0x0588 | st3@ (24,0x0ec1) park @0x058e
        DB 018h, 000h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h ; 0x0596 | st3@ (45,0x0324) park @0x05a1
        DB 000h, 083h, 0c4h, 014h, 0c4h, 05eh, 0c0h, 066h, 026h, 083h, 07fh, 004h, 003h, 074h ; 0x05a4
        DB 016h, 0c4h, 05eh, 0c0h, 066h, 026h, 083h, 07fh, 004h, 00fh, 074h, 00bh, 0c4h, 05eh ; 0x05b2
        DB 0c0h, 066h, 026h, 083h, 07fh, 004h, 010h, 075h, 042h, 0c4h, 05eh, 0c0h, 066h, 026h ; 0x05c0
        DB 0ffh, 077h, 004h, 066h, 06ah, 000h, 0ffh, 076h, 0c2h, 0ffh, 076h, 0c0h, 066h, 00fh ; 0x05ce
        DB 0bfh, 0c6h, 066h, 089h, 046h, 098h, 066h, 0ffh, 076h, 098h, 08bh, 046h, 006h, 005h ; 0x05dc
        DB 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x05ea | st3@ (24,0x0ec1) park @0x05f1
        DB 005h, 022h, 000h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh ; 0x05f8 | st3@ (45,0x0324) park @0x0604
        DB 000h, 000h, 083h, 0c4h, 014h, 0c4h, 05eh, 0c0h, 066h, 026h, 083h, 07fh, 004h, 00eh ; 0x0606
        DB 075h, 042h, 0c4h, 05eh, 0c0h, 066h, 026h, 0ffh, 077h, 004h, 066h, 06ah, 000h, 0ffh ; 0x0614
        DB 076h, 0c2h, 0ffh, 076h, 0c0h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 094h, 066h ; 0x0622
        DB 0ffh, 076h, 094h, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x0630
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 005h, 02ch, 000h, 052h, 050h, 0ffh, 076h ; 0x063e | st3@ (24,0x0ec1) park @0x063e
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 014h, 046h, 066h ; 0x064c | st3@ (45,0x0324) park @0x0651
        DB 00fh, 0bfh, 0c6h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 00ch, 00fh, 082h, 0e4h ; 0x065a
        DB 0fdh, 0ffh, 076h, 0b6h, 0ffh, 076h, 0b4h, 0c4h, 05eh, 0b4h, 026h, 0c4h, 01fh, 026h ; 0x0668
        DB 0ffh, 05fh, 008h, 083h, 0c4h, 004h, 089h, 056h, 0c2h, 089h, 046h, 0c0h, 066h, 083h ; 0x0676
        DB 07eh, 0c0h, 000h, 00fh, 085h, 089h, 0fdh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h ; 0x0684
        DB 048h, 066h, 03bh, 046h, 0c8h, 00fh, 084h, 081h, 000h, 066h, 06ah, 012h, 0ffh, 076h ; 0x0692
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 033h, 0ffh ; 0x06a0 | st3@ (45,0x047c) park @0x06a5
        DB 0ebh, 031h, 066h, 00fh, 0bfh, 0c7h, 066h, 089h, 086h, 070h, 0ffh, 066h, 0ffh, 0b6h ; 0x06ae
        DB 070h, 0ffh, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x06bc | st3@ (24,0x0ec1) park @0x06c9
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x06ca
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 047h, 066h, 00fh, 0bfh, 0c7h, 0c4h ; 0x06d8 | st3@ (45,0x0536) park @0x06d9
        DB 05eh, 006h, 066h, 026h, 03bh, 047h, 00ch, 072h, 0c1h, 0c4h, 05eh, 006h, 066h, 08bh ; 0x06e6
        DB 046h, 0c8h, 066h, 026h, 089h, 047h, 048h, 06ah, 0ffh, 06ah, 012h, 066h, 0ffh, 076h ; 0x06f4
        DB 0c4h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 04ah, 026h, 0ffh, 077h, 048h, 0ffh, 076h ; 0x0702
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 087h, 009h, 083h, 0c4h, 010h, 0c4h, 05eh ; 0x0710
        DB 006h, 066h, 026h, 08bh, 047h, 04ch, 066h, 03bh, 046h, 0bch, 074h, 07eh, 066h, 083h ; 0x071e
        DB 07eh, 0bch, 000h, 075h, 000h, 066h, 06ah, 007h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x072c
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 083h, 07eh, 0bch, 000h, 075h ; 0x073a | st3@ (45,0x047c) park @0x073b
        DB 019h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h ; 0x0748
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ebh, 00bh, 0c4h, 05eh ; 0x0756 | st3@ (24,0x0ec1) park @0x0757
        DB 0bch, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0764
        DB 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 066h, 08bh ; 0x0772 | st3@ (45,0x0536) park @0x0774
        DB 046h, 0bch, 066h, 026h, 089h, 047h, 04ch, 06ah, 0ffh, 06ah, 007h, 066h, 0ffh, 076h ; 0x0780
        DB 0b8h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 04eh, 026h, 0ffh, 077h, 04ch, 0ffh, 076h ; 0x078e
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0fbh, 008h, 083h, 0c4h, 010h, 033h, 0f6h ; 0x079c
        DB 0e9h, 048h, 002h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 090h, 066h, 0ffh, 076h ; 0x07aa
        DB 090h, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x07b8 | st3@ (24,0x0ec1) park @0x07c4
        DB 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 08eh, 089h, 046h, 08ch, 0c4h, 05eh, 08ch ; 0x07c6
        DB 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h ; 0x07d4
        DB 00ah, 0c0h, 00fh, 085h, 00ch, 002h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 088h ; 0x07e2
        DB 066h, 0ffh, 076h, 088h, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h ; 0x07f0
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 005h, 004h, 000h, 052h, 050h, 0ffh ; 0x07fe | st3@ (24,0x0ec1) park @0x07ff
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h ; 0x080c | st3@ (45,0x0389) park @0x0812
        DB 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 084h, 066h, 0ffh, 076h, 084h, 08bh, 046h, 006h ; 0x081a
        DB 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0828 | st3@ (24,0x0ec1) park @0x0830
        DB 008h, 005h, 00eh, 000h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x0836 | st3@ (45,0x0389) park @0x0843
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 080h ; 0x0844
        DB 066h, 0ffh, 076h, 080h, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h ; 0x0852
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 005h, 018h, 000h, 052h, 050h, 0ffh ; 0x0860 | st3@ (24,0x0ec1) park @0x0861
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h ; 0x086e | st3@ (45,0x0389) park @0x0874
        DB 00fh, 0bfh, 0c6h, 066h, 089h, 086h, 07ch, 0ffh, 066h, 0ffh, 0b6h, 07ch, 0ffh, 08bh ; 0x087c
        DB 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x088a | st3@ (24,0x0ec1) park @0x0894
        DB 083h, 0c4h, 008h, 005h, 022h, 000h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0898
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h ; 0x08a6 | st3@ (45,0x0389) park @0x08a7
        DB 086h, 078h, 0ffh, 066h, 0ffh, 0b6h, 078h, 0ffh, 08bh, 046h, 006h, 005h, 018h, 000h ; 0x08b4
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 005h, 02ch ; 0x08c2 | st3@ (24,0x0ec1) park @0x08c7
        DB 000h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x08d0 | st3@ (45,0x0389) park @0x08da
        DB 083h, 0c4h, 008h, 0c6h, 086h, 073h, 0ffh, 000h, 056h, 06ah, 004h, 066h, 00fh, 0bfh ; 0x08de
        DB 0c6h, 066h, 089h, 086h, 06eh, 0ffh, 066h, 0ffh, 0b6h, 06eh, 0ffh, 08bh, 046h, 006h ; 0x08ec
        DB 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x08fa | st3@ (24,0x0ec1) park @0x0902
        DB 008h, 005h, 004h, 000h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x0908 | st3@ (45,0x03d1) park @0x0915
        DB 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 056h, 06ah, 013h, 066h, 00fh, 0bfh, 0c6h, 066h ; 0x0916
        DB 089h, 086h, 06ah, 0ffh, 066h, 0ffh, 0b6h, 06ah, 0ffh, 08bh, 046h, 006h, 005h, 018h ; 0x0924
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 005h ; 0x0932 | st3@ (24,0x0ec1) park @0x0938
        DB 00eh, 000h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h ; 0x0940 | st3@ (45,0x03d1) park @0x094b
        DB 000h, 083h, 0c4h, 00ch, 056h, 06ah, 002h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 086h ; 0x094e
        DB 066h, 0ffh, 066h, 0ffh, 0b6h, 066h, 0ffh, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh ; 0x095c
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 005h, 018h, 000h ; 0x096a | st3@ (24,0x0ec1) park @0x096e
        DB 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0978 | st3@ (45,0x03d1) park @0x0981
        DB 0c4h, 00ch, 056h, 06ah, 003h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 086h, 062h, 0ffh ; 0x0986
        DB 066h, 0ffh, 0b6h, 062h, 0ffh, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h ; 0x0994
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 005h, 022h, 000h, 052h, 050h ; 0x09a2 | st3@ (24,0x0ec1) park @0x09a4
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch ; 0x09b0 | st3@ (45,0x03d1) park @0x09b7
        DB 056h, 06ah, 00eh, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 086h, 05eh, 0ffh, 066h, 0ffh ; 0x09be
        DB 0b6h, 05eh, 0ffh, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x09cc
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 005h, 02ch, 000h, 052h, 050h, 0ffh, 076h ; 0x09da | st3@ (24,0x0ec1) park @0x09da
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 046h, 066h ; 0x09e8 | st3@ (45,0x03d1) park @0x09ed
        DB 00fh, 0bfh, 0c6h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 01ch, 00fh, 082h, 0a8h ; 0x09f6
        DB 0fdh, 066h, 083h, 07eh, 0b4h, 000h, 074h, 051h, 066h, 08bh, 046h, 0b4h, 066h, 089h ; 0x0a04
        DB 046h, 0eeh, 066h, 083h, 07eh, 0eeh, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f0h ; 0x0a12
        DB 0ffh, 076h, 0eeh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h ; 0x0a20 | st3@ (55,0x030b) park @0x0a24
        DB 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0d8h, 016h, 000h, 06ah, 003h ; 0x0a2e
        DB 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 0c4h, 05eh, 0eeh, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x0a3c
        DB 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d8h, 00eh, 000h, 0ebh, 000h, 066h, 0c7h, 046h ; 0x0a4a
        DB 0b4h, 000h, 000h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh ; 0x0a58 | st3@ (42,0x02f8) park @0x0a64
        DB 000h, 000h, 083h, 0c4h, 004h, 0e9h, 08fh, 000h, 066h, 06ah, 000h, 08bh, 046h, 006h ; 0x0a66
        DB 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0a74 | st3@ (24,0x0ec1) park @0x0a7c
        DB 008h, 089h, 096h, 076h, 0ffh, 089h, 086h, 074h, 0ffh, 0ffh, 0b6h, 076h, 0ffh, 0ffh ; 0x0a82
        DB 0b6h, 074h, 0ffh, 0c4h, 09eh, 074h, 0ffh, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h ; 0x0a90
        DB 083h, 0c4h, 004h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 06eh, 000h, 0ffh, 076h ; 0x0a9e
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0ech, 089h ; 0x0aac | st3@ (5,0x0aa1) park @0x0aaf
        DB 046h, 0eah, 066h, 083h, 07eh, 0eah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0ech ; 0x0aba
        DB 0ffh, 076h, 0eah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h ; 0x0ac8 | st3@ (55,0x030b) park @0x0acc
        DB 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0d8h, 026h, 000h, 06ah, 003h ; 0x0ad6
        DB 0ffh, 076h, 0ech, 0ffh, 076h, 0eah, 0c4h, 05eh, 0eah, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x0ae4
        DB 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d8h, 01eh, 000h, 0ebh, 000h, 0ffh, 076h, 008h ; 0x0af2
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 00fh ; 0x0b00 | st3@ (40,0x0bf1) park @0x0b04
        DB 085h, 05dh, 0ffh, 066h, 06ah, 000h, 066h, 06ah, 0ffh, 066h, 0ffh, 076h, 0f6h, 0ffh ; 0x0b0e
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 0c4h ; 0x0b1c | st3@ (42,0x3c46) park @0x0b22
        DB 05eh, 006h, 026h, 089h, 057h, 036h, 026h, 089h, 047h, 034h, 0ffh, 076h, 008h, 0ffh ; 0x0b2a
        DB 076h, 006h, 090h, 00eh, 0e8h, 06bh, 022h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h ; 0x0b38
        DB 0c6h, 087h, 0bbh, 000h, 000h, 06ah, 002h, 016h, 08dh, 046h, 0f2h, 050h, 09ah, 0ffh ; 0x0b46 | st3@ (48,0x0a42) park @0x0b53
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 046h, 0cch, 036h, 0a3h, 014h, 000h, 05fh ; 0x0b54
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh  ; 0x0b62

SEG44C  ENDS
        END
