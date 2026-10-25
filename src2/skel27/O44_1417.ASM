; O44_1417.ASM - MAIN16.DLL ord-44 cell [0x1417,0x1c24) (2061 B of 17498; seg 44 gid 0x1158, fn [0x1417,0x1c24) - BYTE at the odd seam).
; Segment md5 45e64cab508f37b1dcd8e360148eea8e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 49: st2 x2, st3 x46, st5 x1; far-call sites 0.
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
; BYTE SEGDEF (start 0x1417 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.

        .286

SEG44C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG44C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 0deh, 000h, 09ah ; 0x1417 | st2@ (57,0x2c14) park @0x1418
        DB 0ffh, 0ffh, 000h, 000h, 056h, 057h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh ; 0x1425 | st3@ (55,0x0000) park @0x1432; st5@ (44,0x1381) park @0x142f; st2@ (44,0x0000) park @0x142c; st3@ (1,0x4106) park @0x1425
        DB 0ffh, 000h, 000h, 0c7h, 086h, 050h, 0ffh, 006h, 000h, 01eh, 068h, 014h, 02ch, 016h ; 0x1433
        DB 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c7h, 086h ; 0x1441 | st3@ (34,0x0e42) park @0x1446
        DB 042h, 0ffh, 000h, 000h, 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x144f | st3@ (41,0x0dc4) park @0x1459
        DB 083h, 0c4h, 004h, 066h, 08bh, 046h, 00eh, 066h, 02bh, 046h, 00ah, 066h, 03dh, 0c4h ; 0x145d
        DB 009h, 000h, 000h, 07eh, 00eh, 066h, 08bh, 046h, 00ah, 066h, 005h, 0c4h, 009h, 000h ; 0x146b
        DB 000h, 066h, 089h, 046h, 00eh, 066h, 08bh, 046h, 00eh, 066h, 02bh, 046h, 00ah, 066h ; 0x1479
        DB 089h, 086h, 03ah, 0ffh, 08bh, 086h, 03ah, 0ffh, 040h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x1487 | st3@ (1,0x4080) park @0x1492
        DB 000h, 083h, 0c4h, 002h, 089h, 096h, 038h, 0ffh, 089h, 086h, 036h, 0ffh, 016h, 08dh ; 0x1495
        DB 046h, 0d2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 016h, 08dh, 046h ; 0x14a3 | st3@ (48,0x09d2) park @0x14a7
        DB 0dah, 050h, 016h, 08dh, 046h, 0d6h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x14b1
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 066h, 08bh, 046h, 00ah, 066h, 03bh, 046h ; 0x14bf | st3@ (42,0x3be5) park @0x14bf
        DB 0d6h, 07dh, 008h, 066h, 08bh, 046h, 0d6h, 066h, 089h, 046h, 00ah, 066h, 08bh, 046h ; 0x14cd
        DB 00eh, 066h, 03bh, 046h, 0dah, 07eh, 008h, 066h, 08bh, 046h, 0dah, 066h, 089h, 046h ; 0x14db
        DB 00eh, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 00eh ; 0x14e9
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 0b6h, 038h, 0ffh, 0ffh, 0b6h, 036h, 0ffh, 0c4h, 05eh ; 0x14f7
        DB 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1505 | st3@ (2,0x0bde) park @0x150f
        DB 083h, 0c4h, 01ch, 0ffh, 0b6h, 038h, 0ffh, 0ffh, 0b6h, 036h, 0ffh, 09ah, 0ffh, 0ffh ; 0x1513 | st3@ (10,0x0f50) park @0x151f
        DB 000h, 000h, 083h, 0c4h, 004h, 0ffh, 0b6h, 038h, 0ffh, 0ffh, 0b6h, 036h, 0ffh, 016h ; 0x1521
        DB 08dh, 046h, 0c2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 016h, 08dh ; 0x152f | st3@ (34,0x0e42) park @0x1534
        DB 046h, 0c2h, 050h, 090h, 00eh, 0e8h, 03bh, 01bh, 083h, 0c4h, 004h, 016h, 08dh, 046h ; 0x153d
        DB 0c2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 088h, 086h, 035h, 0ffh ; 0x154b | st3@ (51,0x0442) park @0x154e
        DB 083h, 07eh, 012h, 001h, 00fh, 085h, 0c4h, 005h, 080h, 0beh, 035h, 0ffh, 000h, 00fh ; 0x1559
        DB 084h, 0b8h, 005h, 0c7h, 086h, 050h, 0ffh, 00eh, 000h, 066h, 06ah, 000h, 016h, 08dh ; 0x1567
        DB 046h, 0b2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c6h, 086h, 034h ; 0x1575 | st3@ (34,0x0e42) park @0x1579
        DB 0ffh, 000h, 066h, 08bh, 046h, 00ah, 066h, 089h, 086h, 030h, 0ffh, 066h, 08bh, 046h ; 0x1583
        DB 00ah, 066h, 089h, 086h, 02ch, 0ffh, 066h, 08bh, 086h, 02ch, 0ffh, 066h, 02bh, 086h ; 0x1591
        DB 030h, 0ffh, 066h, 089h, 086h, 028h, 0ffh, 08bh, 086h, 02ch, 0ffh, 089h, 086h, 026h ; 0x159f
        DB 0ffh, 0c6h, 086h, 025h, 0ffh, 000h, 0e9h, 0d3h, 003h, 066h, 08bh, 046h, 00eh, 066h ; 0x15ad
        DB 048h, 066h, 089h, 086h, 02ch, 0ffh, 066h, 08bh, 086h, 02ch, 0ffh, 066h, 02bh, 086h ; 0x15bb
        DB 030h, 0ffh, 066h, 089h, 086h, 028h, 0ffh, 066h, 083h, 0beh, 028h, 0ffh, 04ch, 07ch ; 0x15c9
        DB 00eh, 066h, 08bh, 086h, 030h, 0ffh, 066h, 083h, 0c0h, 04bh, 066h, 089h, 086h, 02ch ; 0x15d7
        DB 0ffh, 066h, 08bh, 086h, 02ch, 0ffh, 066h, 02bh, 086h, 030h, 0ffh, 066h, 089h, 086h ; 0x15e5
        DB 028h, 0ffh, 066h, 08bh, 046h, 00eh, 066h, 048h, 066h, 03bh, 086h, 02ch, 0ffh, 075h ; 0x15f3
        DB 005h, 0c6h, 086h, 034h, 0ffh, 001h, 080h, 0beh, 034h, 0ffh, 000h, 075h, 056h, 06ah ; 0x1601
        DB 00dh, 06ah, 00dh, 06ah, 00dh, 06ah, 00dh, 0c7h, 086h, 050h, 0ffh, 016h, 000h, 0ffh ; 0x160f
        DB 0b6h, 038h, 0ffh, 0ffh, 0b6h, 036h, 0ffh, 016h, 08dh, 046h, 0a2h, 050h, 09ah, 0ffh ; 0x161d | st3@ (34,0x0e42) park @0x162a
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh, 046h, 0a2h, 016h, 050h, 066h, 0ffh, 076h ; 0x162b
        DB 00eh, 066h, 0ffh, 076h, 00ah, 066h, 0ffh, 0b6h, 030h, 0ffh, 016h, 08dh, 086h, 02ch ; 0x1639
        DB 0ffh, 050h, 090h, 00eh, 0e8h, 0d6h, 005h, 083h, 0c4h, 01ch, 088h, 086h, 034h, 0ffh ; 0x1647
        DB 06ah, 002h, 016h, 08dh, 046h, 0a2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1655 | st3@ (34,0x0f3c) park @0x165d
        DB 006h, 080h, 0beh, 034h, 0ffh, 000h, 075h, 056h, 06ah, 022h, 06ah, 021h, 06ah, 03fh ; 0x1663
        DB 06ah, 02eh, 0c7h, 086h, 050h, 0ffh, 01eh, 000h, 0ffh, 0b6h, 038h, 0ffh, 0ffh, 0b6h ; 0x1671
        DB 036h, 0ffh, 016h, 08dh, 046h, 092h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x167f | st3@ (34,0x0e42) park @0x1687
        DB 008h, 08dh, 046h, 092h, 016h, 050h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah ; 0x168d
        DB 066h, 0ffh, 0b6h, 030h, 0ffh, 016h, 08dh, 086h, 02ch, 0ffh, 050h, 090h, 00eh, 0e8h ; 0x169b
        DB 079h, 005h, 083h, 0c4h, 01ch, 088h, 086h, 034h, 0ffh, 06ah, 002h, 016h, 08dh, 046h ; 0x16a9
        DB 092h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 080h, 0beh, 034h, 0ffh ; 0x16b7 | st3@ (34,0x0f3c) park @0x16ba
        DB 000h, 075h, 056h, 06ah, 02ch, 06ah, 03ah, 06ah, 03bh, 06ah, 02ch, 0c7h, 086h, 050h ; 0x16c5
        DB 0ffh, 026h, 000h, 0ffh, 0b6h, 038h, 0ffh, 0ffh, 0b6h, 036h, 0ffh, 016h, 08dh, 046h ; 0x16d3
        DB 082h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh, 046h, 082h, 016h ; 0x16e1 | st3@ (34,0x0e42) park @0x16e4
        DB 050h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 066h, 0ffh, 0b6h, 030h, 0ffh ; 0x16ef
        DB 016h, 08dh, 086h, 02ch, 0ffh, 050h, 090h, 00eh, 0e8h, 01ch, 005h, 083h, 0c4h, 01ch ; 0x16fd
        DB 088h, 086h, 034h, 0ffh, 06ah, 002h, 016h, 08dh, 046h, 082h, 050h, 09ah, 0ffh, 0ffh ; 0x170b | st3@ (34,0x0f3c) park @0x1717
        DB 000h, 000h, 083h, 0c4h, 006h, 080h, 0beh, 034h, 0ffh, 000h, 075h, 059h, 06ah, 020h ; 0x1719
        DB 06ah, 020h, 06ah, 020h, 06ah, 020h, 0c7h, 086h, 050h, 0ffh, 02eh, 000h, 0ffh, 0b6h ; 0x1727
        DB 038h, 0ffh, 0ffh, 0b6h, 036h, 0ffh, 016h, 08dh, 086h, 072h, 0ffh, 050h, 09ah, 0ffh ; 0x1735 | st3@ (34,0x0e42) park @0x1742
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh, 086h, 072h, 0ffh, 016h, 050h, 066h, 0ffh ; 0x1743
        DB 076h, 00eh, 066h, 0ffh, 076h, 00ah, 066h, 0ffh, 0b6h, 030h, 0ffh, 016h, 08dh, 086h ; 0x1751
        DB 02ch, 0ffh, 050h, 090h, 00eh, 0e8h, 0bdh, 004h, 083h, 0c4h, 01ch, 088h, 086h, 034h ; 0x175f
        DB 0ffh, 06ah, 002h, 016h, 08dh, 086h, 072h, 0ffh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x176d | st3@ (34,0x0f3c) park @0x1777
        DB 083h, 0c4h, 006h, 08bh, 086h, 02ch, 0ffh, 089h, 086h, 026h, 0ffh, 066h, 08bh, 086h ; 0x177b
        DB 030h, 0ffh, 066h, 089h, 086h, 02ch, 0ffh, 033h, 0ffh, 0ebh, 02bh, 08bh, 086h, 02ch ; 0x1789
        DB 0ffh, 02bh, 046h, 00ah, 0c4h, 09eh, 036h, 0ffh, 003h, 0d8h, 026h, 08ah, 007h, 098h ; 0x1797
        DB 03dh, 00dh, 000h, 075h, 001h, 047h, 066h, 0ffh, 086h, 02ch, 0ffh, 066h, 08bh, 086h ; 0x17a5
        DB 02ch, 0ffh, 066h, 02bh, 086h, 030h, 0ffh, 066h, 089h, 086h, 028h, 0ffh, 066h, 08bh ; 0x17b3
        DB 086h, 02ch, 0ffh, 066h, 03bh, 046h, 00eh, 07dh, 015h, 066h, 083h, 0beh, 028h, 0ffh ; 0x17c1
        DB 04ch, 07dh, 00dh, 066h, 083h, 0beh, 028h, 0ffh, 000h, 07ch, 005h, 083h, 0ffh, 002h ; 0x17cf
        DB 07ch, 0b5h, 083h, 0ffh, 002h, 07ch, 035h, 066h, 0ffh, 08eh, 02ch, 0ffh, 066h, 00fh ; 0x17dd
        DB 0bfh, 086h, 026h, 0ffh, 066h, 03bh, 086h, 02ch, 0ffh, 07eh, 007h, 066h, 08bh, 086h ; 0x17eb
        DB 02ch, 0ffh, 0ebh, 006h, 066h, 00fh, 0bfh, 086h, 026h, 0ffh, 066h, 089h, 086h, 02ch ; 0x17f9
        DB 0ffh, 066h, 08bh, 086h, 02ch, 0ffh, 066h, 02bh, 086h, 030h, 0ffh, 066h, 089h, 086h ; 0x1807
        DB 028h, 0ffh, 0ebh, 01ah, 066h, 00fh, 0bfh, 086h, 026h, 0ffh, 066h, 089h, 086h, 02ch ; 0x1815
        DB 0ffh, 066h, 08bh, 086h, 02ch, 0ffh, 066h, 02bh, 086h, 030h, 0ffh, 066h, 089h, 086h ; 0x1823
        DB 028h, 0ffh, 066h, 08bh, 086h, 02ch, 0ffh, 066h, 02bh, 086h, 030h, 0ffh, 066h, 089h ; 0x1831
        DB 086h, 028h, 0ffh, 08bh, 0b6h, 030h, 0ffh, 0ebh, 01dh, 08bh, 0c6h, 02bh, 046h, 00ah ; 0x183f
        DB 0c4h, 09eh, 036h, 0ffh, 003h, 0d8h, 026h, 08ah, 007h, 050h, 016h, 08dh, 046h, 0b2h ; 0x184d
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 046h, 066h, 00fh, 0bfh, 0c6h ; 0x185b | st3@ (34,0x11fd) park @0x185d
        DB 066h, 03bh, 086h, 02ch, 0ffh, 07eh, 0d8h, 016h, 08dh, 046h, 0b2h, 050h, 09ah, 0ffh ; 0x1869 | st3@ (51,0x0442) park @0x1876
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 00fh, 084h, 0d2h, 000h, 016h, 08dh ; 0x1877
        DB 046h, 0eeh, 050h, 066h, 08bh, 086h, 030h, 0ffh, 066h, 02bh, 046h, 00ah, 066h, 00fh ; 0x1885
        DB 0bfh, 096h, 042h, 0ffh, 066h, 00fh, 0afh, 056h, 0f2h, 066h, 003h, 0c2h, 066h, 050h ; 0x1893
        DB 016h, 08dh, 046h, 0c2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 0ffh ; 0x18a1 | st3@ (34,0x1907) park @0x18a7
        DB 086h, 042h, 0ffh, 06ah, 02bh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h ; 0x18af | st3@ (1,0x402a) park @0x18b5
        DB 096h, 070h, 0ffh, 089h, 086h, 06eh, 0ffh, 00bh, 0c2h, 074h, 05eh, 0c7h, 086h, 050h ; 0x18bd
        DB 0ffh, 03eh, 000h, 06ah, 003h, 066h, 0ffh, 0b6h, 030h, 0ffh, 066h, 0ffh, 0b6h, 030h ; 0x18cb
        DB 0ffh, 083h, 0ech, 010h, 0c7h, 086h, 050h, 0ffh, 046h, 000h, 016h, 08dh, 046h, 0b2h ; 0x18d9
        DB 050h, 016h, 08dh, 086h, 002h, 0ffh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x18e7 | st3@ (34,0x0fa8) park @0x18ef
        DB 008h, 066h, 06ah, 000h, 0c7h, 086h, 050h, 0ffh, 03eh, 000h, 0ffh, 0b6h, 070h, 0ffh ; 0x18f5
        DB 0ffh, 0b6h, 06eh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 022h, 066h, 036h ; 0x1903 | st3@ (52,0x0f1c) park @0x1908
        DB 083h, 02eh, 010h, 000h, 007h, 0c7h, 086h, 050h, 0ffh, 036h, 000h, 08bh, 096h, 070h ; 0x1911
        DB 0ffh, 08bh, 086h, 06eh, 0ffh, 0ebh, 008h, 08bh, 096h, 070h, 0ffh, 08bh, 086h, 06eh ; 0x191f
        DB 0ffh, 089h, 096h, 040h, 0ffh, 089h, 086h, 03eh, 0ffh, 066h, 08bh, 086h, 03eh, 0ffh ; 0x192d
        DB 066h, 089h, 086h, 020h, 0ffh, 0ffh, 0b6h, 022h, 0ffh, 0ffh, 0b6h, 020h, 0ffh, 016h ; 0x193b
        DB 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01eh, 068h ; 0x1949 | st3@ (5,0x095b) park @0x194e
        DB 022h, 02ch, 016h, 08dh, 046h, 0b2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1957 | st3@ (34,0x10a6) park @0x195f
        DB 008h, 066h, 0ffh, 086h, 02ch, 0ffh, 066h, 08bh, 086h, 02ch, 0ffh, 066h, 089h, 086h ; 0x1965
        DB 030h, 0ffh, 066h, 08bh, 086h, 02ch, 0ffh, 066h, 02bh, 086h, 030h, 0ffh, 066h, 089h ; 0x1973
        DB 086h, 028h, 0ffh, 0c6h, 086h, 034h, 0ffh, 000h, 066h, 08bh, 086h, 02ch, 0ffh, 066h ; 0x1981
        DB 03bh, 046h, 00eh, 00fh, 08ch, 020h, 0fch, 016h, 08dh, 046h, 0eeh, 050h, 016h, 08dh ; 0x198f
        DB 046h, 0c2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 06ah, 02bh, 09ah ; 0x199d | st3@ (34,0x1486) park @0x19a1
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 096h, 06ch, 0ffh, 089h, 086h, 06ah ; 0x19ab | st3@ (1,0x402a) park @0x19ab
        DB 0ffh, 00bh, 0c2h, 074h, 05ch, 0c7h, 086h, 050h, 0ffh, 056h, 000h, 06ah, 001h, 066h ; 0x19b9
        DB 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 083h, 0ech, 010h, 0c7h, 086h, 050h, 0ffh ; 0x19c7
        DB 05eh, 000h, 016h, 08dh, 046h, 0c2h, 050h, 016h, 08dh, 086h, 002h, 0ffh, 050h, 09ah ; 0x19d5
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 06ah, 000h, 0c7h, 086h, 050h, 0ffh ; 0x19e3 | st3@ (34,0x0fa8) park @0x19e3
        DB 056h, 000h, 0ffh, 0b6h, 06ch, 0ffh, 0ffh, 0b6h, 06ah, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x19f1 | st3@ (52,0x0f1c) park @0x19fc
        DB 000h, 083h, 0c4h, 022h, 066h, 036h, 083h, 02eh, 010h, 000h, 007h, 0c7h, 086h, 050h ; 0x19ff
        DB 0ffh, 04eh, 000h, 08bh, 096h, 06ch, 0ffh, 08bh, 086h, 06ah, 0ffh, 0ebh, 008h, 08bh ; 0x1a0d
        DB 096h, 06ch, 0ffh, 08bh, 086h, 06ah, 0ffh, 089h, 096h, 040h, 0ffh, 089h, 086h, 03eh ; 0x1a1b
        DB 0ffh, 06ah, 001h, 0ffh, 0b6h, 040h, 0ffh, 0ffh, 0b6h, 03eh, 0ffh, 0ffh, 076h, 008h ; 0x1a29
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0aeh, 0f4h, 083h, 0c4h, 00ah, 0ebh, 031h, 06ah, 001h ; 0x1a37
        DB 066h, 06ah, 000h, 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1a45 | st3@ (24,0x0ec1) park @0x1a4e
        DB 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 08bh, 0f4h ; 0x1a53
        DB 083h, 0c4h, 00ah, 066h, 06ah, 000h, 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh ; 0x1a61 | st3@ (5,0x0aa1) park @0x1a6d
        DB 000h, 000h, 083h, 0c4h, 008h, 066h, 083h, 07eh, 0e2h, 000h, 077h, 0c8h, 06ah, 02bh ; 0x1a6f
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 096h, 068h, 0ffh, 089h, 086h ; 0x1a7d | st3@ (1,0x402a) park @0x1a7e
        DB 066h, 0ffh, 00bh, 0c2h, 074h, 05bh, 0c7h, 086h, 050h, 0ffh, 06eh, 000h, 06ah, 003h ; 0x1a8b
        DB 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00eh, 083h, 0ech, 010h, 0c7h, 086h, 050h ; 0x1a99
        DB 0ffh, 076h, 000h, 01eh, 068h, 023h, 02ch, 016h, 08dh, 086h, 002h, 0ffh, 050h, 09ah ; 0x1aa7
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 06ah, 000h, 0c7h, 086h, 050h, 0ffh ; 0x1ab5 | st3@ (34,0x0e42) park @0x1ab5
        DB 06eh, 000h, 0ffh, 0b6h, 068h, 0ffh, 0ffh, 0b6h, 066h, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x1ac3 | st3@ (52,0x0f1c) park @0x1ace
        DB 000h, 083h, 0c4h, 022h, 066h, 036h, 083h, 02eh, 010h, 000h, 007h, 0c7h, 086h, 050h ; 0x1ad1
        DB 0ffh, 066h, 000h, 08bh, 096h, 068h, 0ffh, 08bh, 086h, 066h, 0ffh, 0ebh, 008h, 08bh ; 0x1adf
        DB 096h, 068h, 0ffh, 08bh, 086h, 066h, 0ffh, 089h, 096h, 040h, 0ffh, 089h, 086h, 03eh ; 0x1aed
        DB 0ffh, 06ah, 001h, 0ffh, 0b6h, 040h, 0ffh, 0ffh, 0b6h, 03eh, 0ffh, 0ffh, 076h, 008h ; 0x1afb
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0dch, 0f3h, 083h, 0c4h, 00ah, 06ah, 002h, 016h, 08dh ; 0x1b09
        DB 046h, 0b2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0e9h, 0a2h, 000h ; 0x1b17 | st3@ (34,0x0f3c) park @0x1b1b
        DB 083h, 07eh, 012h, 002h, 00fh, 085h, 09ah, 000h, 06ah, 02bh, 09ah, 0ffh, 0ffh, 000h ; 0x1b25 | st3@ (1,0x402a) park @0x1b30
        DB 000h, 083h, 0c4h, 002h, 089h, 096h, 064h, 0ffh, 089h, 086h, 062h, 0ffh, 00bh, 0c2h ; 0x1b33
        DB 074h, 05dh, 0c7h, 086h, 050h, 0ffh, 086h, 000h, 0ffh, 076h, 012h, 066h, 0ffh, 076h ; 0x1b41
        DB 00eh, 066h, 0ffh, 076h, 00ah, 083h, 0ech, 010h, 0c7h, 086h, 050h, 0ffh, 08eh, 000h ; 0x1b4f
        DB 016h, 08dh, 046h, 0c2h, 050h, 016h, 08dh, 086h, 002h, 0ffh, 050h, 09ah, 0ffh, 0ffh ; 0x1b5d | st3@ (34,0x0fa8) park @0x1b69
        DB 000h, 000h, 083h, 0c4h, 008h, 066h, 06ah, 000h, 0c7h, 086h, 050h, 0ffh, 086h, 000h ; 0x1b6b
        DB 0ffh, 0b6h, 064h, 0ffh, 0ffh, 0b6h, 062h, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1b79 | st3@ (52,0x0f1c) park @0x1b82
        DB 0c4h, 022h, 066h, 036h, 083h, 02eh, 010h, 000h, 007h, 0c7h, 086h, 050h, 0ffh, 07eh ; 0x1b87
        DB 000h, 08bh, 096h, 064h, 0ffh, 08bh, 086h, 062h, 0ffh, 0ebh, 008h, 08bh, 096h, 064h ; 0x1b95
        DB 0ffh, 08bh, 086h, 062h, 0ffh, 089h, 096h, 040h, 0ffh, 089h, 086h, 03eh, 0ffh, 06ah ; 0x1ba3
        DB 001h, 0ffh, 0b6h, 040h, 0ffh, 0ffh, 0b6h, 03eh, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1bb1
        DB 006h, 00eh, 0e8h, 028h, 0f3h, 083h, 0c4h, 00ah, 0ffh, 0b6h, 038h, 0ffh, 0ffh, 0b6h ; 0x1bbf
        DB 036h, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 06ah, 002h, 016h, 08dh ; 0x1bcd | st3@ (1,0x3fa4) park @0x1bd0
        DB 046h, 0c2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 016h ; 0x1bdb | st3@ (34,0x0f3c) park @0x1bdf
        DB 08dh, 046h, 0d2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h ; 0x1be9 | st3@ (48,0x0a42) park @0x1bee
        DB 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah ; 0x1bf7 | st3@ (41,0x0ab5) park @0x1bfd
        DB 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x1c05 | st3@ (34,0x0f3c) park @0x1c0c
        DB 08bh, 086h, 044h, 0ffh, 036h, 0a3h, 014h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x1c13
        DB 05dh, 04dh, 0cbh                                ; 0x1c21

SEG44C  ENDS
        END
