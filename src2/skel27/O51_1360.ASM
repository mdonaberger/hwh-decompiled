; O51_1360.ASM - MAIN16.DLL ord-51 cell [0x1360,0x15da) (634 B of 8014; seg 51 gid 0x1190, fn [0x139c,0x141f) + fn [0x145b,0x14de) + fn [0x14de,0x15da) + head run [0x1360,0x139c) + run [0x141f,0x145b)).
; Segment md5 77bea988b5c883a046c51464f2bf1f22. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 35: st2 x5, st2+add x2, st3 x22, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and 5 import records, ALL PARKED RAW
; (G2 debt ledger; zero EMITTED import fixups -- the [KERNEL, USER, WIN87EM]
; modref census is untouched by construction; census reconciled vs
; segments-manifest.json).
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op51_14de$qnv@0x14de.
; MINT x9 (the landed-EMITTED law; the @Op34_*/O10_14DF/
; O5_0000/@Op14_02d3 precedents): the live EXTRN sweep
; (record-type-checked, exact scaffold spelling) demands:
;   @Op51_00be$qnv  T0878D13.ASM (S27CUT-A.RSP line 25)
;   @Op51_0122$qnv  T0878D13.ASM (line 25)
;   @Op51_04ae$qnv  TF9613C4.ASM (line 41)
;   @Op51_06a4$qnv  T349A64.ASM (line 27) + T011A3B7.ASM
;                   (line 46)
;   @Op51_0f4b$qnv  T0995EB3.ASM (line 47)
;   @Op51_14de$qnv  TF9613C4.ASM (line 41)
;   @Op51_15da$qnv  TF9613C4.ASM (line 41)
;   @Op51_167e$qnv  TF9613C4.ASM (line 41)
;   @Op51_1be4$qulnv  O43_0000.ASM (line 45) + T349A64.ASM
;                   (line 27)
; All nine offsets are census6 fn starts (generator-
; asserted) and all ride booted-landed target fixup
; tables (st3 internal).  The names bind today to inert
; retf scaffold publics; the landing MINTS the real
; offset-pinned PUBLICs and the scaffold trios retire at
; wiring, name-matched, ATOMIC -- duplicate-public fatal
; otherwise: EXT27AV.ASM x7 (PUBLIC/label/DB at lines
; 333-335 00be, 336-338 0122, 342-344 0f4b, 370-372 04ae,
; 373-375 14de, 376-378 15da, 379-381 167e) + EXT27AM.ASM
; x2 (373-375 06a4, 376-378 1be4).  EXT27A carries the
; identical 7 trios but is LINK-B-ONLY -- stays untouched
; (the W3A law); its retirement joins any future link-B
; re-ticket round.  The EMITTED CALL FAR PTR rows in the
; demanding cells re-resolve from the inert scaffold to
; REAL ord-51 code (consuming bytes untouched; only the
; link resolution changes).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG51C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG51C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1360 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG51C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG51C

        PUBLIC  @Op51_14de$qnv

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1360 | st3@ (4,0x294a) park @0x136a; st3@ (4,0x2908) park @0x1360
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x136e | st3@ (4,0x294a) park @0x1378
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x137c
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x138a | st5@ (51,0x1360) park @0x1392
        DB 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1398 | st2@ (57,0x3784) park @0x139d; st5@ (51,0x1378) park @0x139a
        DB 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh ; 0x13a6 | st5@ (51,0x1386) park @0x13b2; st2@ (51,0x1282) park @0x13af; st3@ (1,0x4106) park @0x13aa
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh ; 0x13b4 | st3@ (55,0x0000) park @0x13b5
        DB 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h, 09ah ; 0x13c2
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x13d0 | st3@ (34,0x0e42) park @0x13d0
        DB 006h, 00eh, 0e8h, 0e7h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h ; 0x13de
        DB 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h ; 0x13ec
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h ; 0x13fa | st3@ (34,0x0f3c) park @0x13fb
        DB 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h ; 0x1408
        DB 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h ; 0x1416 | st3@ (4,0x2908) park @0x141f
        DB 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h ; 0x1424 | st3@ (4,0x294a) park @0x1429
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h ; 0x1432 | st3@ (4,0x294a) park @0x1437
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h ; 0x1440
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h ; 0x144e | st5@ (51,0x1437) park @0x1459; st5@ (51,0x141f) park @0x1451
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh ; 0x145c | st3@ (1,0x4106) park @0x1469; st2@ (57,0x3784) park @0x145c
        DB 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x146a | st3@ (55,0x0000) park @0x1474; st5@ (51,0x1445) park @0x1471; st2@ (51,0x1282) park @0x146e
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h ; 0x1478
        DB 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h ; 0x1486 | st3@ (34,0x0e42) park @0x1489
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh ; 0x1494
        DB 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h ; 0x14a2
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x14b0 | st3@ (34,0x0f3c) park @0x14ba
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h ; 0x14be
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh ; 0x14cc
        DB 01fh, 05dh, 04dh, 0cbh                          ; 0x14da
@Op51_14de$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x14de | st3@ (1,0x4106) park @0x14eb; st2@ (57,0x3784) park @0x14df
        DB 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 044h, 09ah, 0ffh ; 0x14ec | st3@ (1,0x402a) park @0x14f9
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h ; 0x14fa
        DB 00fh, 084h, 0beh, 000h, 066h, 00fh, 0bfh, 046h, 00ah, 066h, 050h, 0ffh, 076h, 008h ; 0x1508
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 046h, 006h ; 0x1516 | st3@ (2,0x1509) park @0x151a
        DB 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1524 | st3@ (29,0x18d0) park @0x152c
        DB 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0e6h ; 0x1532 | st2@ (51,0x1ede) park @0x153a
        DB 01eh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h, 047h, 018h ; 0x1540 | st2@ (51,0x1ede) park @0x1548
        DB 03eh, 01fh, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 01ch, 000h, 0ffh, 076h, 008h ; 0x154e
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 06ah, 000h, 08bh, 046h ; 0x155c | st3@ (34,0x0e42) park @0x155e
        DB 006h, 005h, 02ch, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x156a | st3@ (34,0x0e42) park @0x1573
        DB 0c4h, 008h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ch, 066h, 026h, 089h, 047h, 03dh ; 0x1578
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 041h, 001h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h ; 0x1586
        DB 042h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 043h, 000h, 01eh, 068h, 084h, 037h ; 0x1594
        DB 08bh, 046h, 006h, 005h, 01ch, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x15a2 | st3@ (34,0x10a6) park @0x15ad
        DB 000h, 083h, 0c4h, 008h, 01eh, 068h, 086h, 037h, 08bh, 046h, 006h, 005h, 02ch, 000h ; 0x15b0
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 036h ; 0x15be | st3@ (34,0x10a6) park @0x15c3
        DB 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x15cc

SEG51C  ENDS
        END
