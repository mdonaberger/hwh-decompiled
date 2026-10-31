; O29_14F2.ASM - MAIN16.DLL ord-29 cell [0x14f2,0x198e) (1180 B of 6892; seg 29 gid 0x10e0, 7 fns [0x14f2..0x198e] + 1 inter-fn runs).
; Segment md5 82cf222ac3d6b440c9afd31f38195e2e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 71: st2 x8, st2+add x2, st3 x60, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op29_1963$qnv@0x1963.
; MINT x2 (the landed-EMITTED law; the w3e ord-51 nine-mint
; precedent): the live EXTRN sweep (record-type-checked,
; exact scaffold spelling) demands:
;   @Op29_1963$qnv  x9: O23_0442, O32_0D39, O34_1BEB,
;                   O45_05E8, O52_1662, O6_1005, O7_0876,
;                   O9_0B32, TF9613C4
;   @Op29_1a6d$qnv  x18: O19_074F, O19_1603, O23_025C,
;                   O23_129C, O25_09F3, O32_1A09, O34_0F3C,
;                   O34_14FA, O38_1786, O38_1901, O5_0000,
;                   O6_0726, O6_09CB, O6_0DCB, O6_1207,
;                   T0575878, T0878D13, T0D13F6B
; All demanding rows are EMITTED CALL FAR PTR st3 records
; ((29,0x1963) / (29,0x1a6d)) from the record-parity mint
; program in wired cells.  Both offsets are census6 fn
; starts (generator-asserted).  The names bind today to
; inert retf scaffold publics; the landing MINTS the real
; offset-pinned PUBLICs and the EXT27AV trios retire at
; wiring, name-matched, ATOMIC -- duplicate-public fatal
; otherwise: EXT27AV.ASM x2 (PUBLIC/label/DB at lines
; 331-333 1a6d, 368-370 1963).  EXT27A carries the
; identical 2 trios but is LINK-B-ONLY -- stays untouched
; (the W3A law); its retirement joins any future link-B
; re-ticket round.  The demanding EMITTED rows re-resolve
; from the inert scaffold to REAL ord-29 code (consuming
; bytes untouched; only the provider side re-binds).
; WIRING (documented, NOT applied - CEO routes; lane WireW4 owns
; the wire files): TASM /ml /t; the SEG29C block then the SEG50C
; block as the wave-W4C group AFTER the wave-W4B group (uniform
; cost-rank order: ord 29 rank 24, then ord 50 rank 38; after the
; W1/W2/W3A/W3B/W3C/W3D/W3E/W4A/W4B groups - all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ in
; S27CUT-A.RSP); LINK A ONLY; SEG27B.ASM's SEG29C stub byte
; retires (empty SEGDEF retained - the stub-byte retirement law)
; and PQ0E6E.OBJ retires from the link-A RSP TAIL (its 5,011-B
; -zCSEG50C partial landing is absorbed by the O50 cells).  See
; src2/target/w4c-manifest.md for the full choreography, the
; per-ord DD-flags note, census reconciliation, and the hub
; verdicts.
; WORD SEGDEF (start 0x14f2 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4c, org run 20261024-0705, lane W4c.
; MINTS 092-mintall16 (fn=0, data=2; the 114-name carrier-vacate mint, iso-true):
;   @Warn29$qnv@0x471 (iso-true 001d:1963)
;   @Warn29$qnvt1@0x471 (iso-true 001d:1963)

        .286

        EXTRN   @Op18_0ce1$qnv:FAR

        PUBLIC  @Op29_16ef$qnv
SEG29C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG29C

        PUBLIC  @Op29_1963$qnv
        PUBLIC  @BaseInit$qnv
        PUBLIC  @Warn29$qnv
        PUBLIC  @Warn29$qnvt1

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h, 09ah ; 0x14f2 | st2@ (57,0x2046) park @0x14f3
        DB 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x1500 | st3@ (55,0x0000) park @0x150b; st5@ (29,0x14cc) park @0x1508; st2@ (29,0x0000) park @0x1505; st3@ (1,0x4106) park @0x1500
        DB 000h, 06ah, 016h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch ; 0x150e | st3@ (1,0x402a) park @0x1512
        DB 089h, 046h, 0fah, 00bh, 0c2h, 074h, 024h, 0c7h, 046h, 0e4h, 00eh, 000h, 068h, 0d0h ; 0x151c
        DB 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x152a | st3@ (53,0x1946) park @0x1532
        DB 006h, 066h, 036h, 083h, 02eh, 010h, 000h, 003h, 0c7h, 046h, 0e4h, 006h, 000h, 0ebh ; 0x1538
        DB 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 016h, 05ah, 04fh, 0a3h, 058h, 04fh ; 0x1546
        DB 0ffh, 036h, 05ah, 04fh, 0ffh, 036h, 058h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1554 | st3@ (7,0x035c) park @0x155d
        DB 0c4h, 004h, 066h, 083h, 03eh, 058h, 04fh, 000h, 074h, 052h, 066h, 0a1h, 058h, 04fh ; 0x1562
        DB 066h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh ; 0x1570
        DB 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h ; 0x157e | st3@ (55,0x030b) park @0x1584
        DB 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e4h, 01eh, 000h ; 0x158c
        DB 06ah, 003h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 0c4h, 01fh ; 0x159a
        DB 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e4h, 016h, 000h, 0ebh, 000h, 066h ; 0x15a8
        DB 0c7h, 006h, 058h, 04fh, 000h, 000h, 000h, 000h, 08bh, 046h, 0d8h, 036h, 0a3h, 014h ; 0x15b6
        DB 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x15c4 | st2@ (57,0x2046) park @0x15cd
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h, 03eh ; 0x15d2 | st3@ (1,0x4106) park @0x15d9
        DB 08ch, 02ch, 000h, 074h, 012h, 06ah, 001h, 0ffh, 036h, 08eh, 02ch, 0ffh, 036h, 08ch ; 0x15e0
        DB 02ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 001h, 0ffh, 036h, 04eh ; 0x15ee | st3@ (47,0x1aa7) park @0x15f0
        DB 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 01fh ; 0x15fc | st3@ (50,0x0e6e) park @0x1602
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x160a | st2@ (57,0x2046) park @0x160e
        DB 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h, 03eh, 08ch, 02ch, 000h, 074h, 012h ; 0x1618 | st3@ (1,0x4106) park @0x161a
        DB 06ah, 000h, 0ffh, 036h, 08eh, 02ch, 0ffh, 036h, 08ch, 02ch, 09ah, 0ffh, 0ffh, 000h ; 0x1626 | st3@ (47,0x1aa7) park @0x1631
        DB 000h, 083h, 0c4h, 006h, 06ah, 001h, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh ; 0x1634
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x1642 | st2@ (57,0x2046) park @0x164f; st3@ (50,0x0e6e) park @0x1643
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x1650 | st3@ (1,0x4106) park @0x165b
        DB 000h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x165e | st3@ (44,0x0d01) park @0x1668
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh ; 0x166c | st3@ (29,0x1779) park @0x1679
        DB 0ffh, 000h, 000h, 04eh, 061h, 072h, 072h, 061h, 074h, 06fh, 072h, 044h, 069h, 061h ; 0x167a
        DB 06ch, 06fh, 067h, 020h, 02ah, 000h, 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh ; 0x1688 | st3@ (9,0x1723) park @0x1694
        DB 000h, 000h, 043h, 068h, 061h, 072h, 061h, 063h, 074h, 065h, 072h, 044h, 069h, 061h ; 0x1696
        DB 06ch, 06fh, 067h, 020h, 02ah, 000h, 004h, 000h, 090h, 020h, 00ah, 000h             ; 0x16a4
        DD     FAR PTR @Op18_0ce1$qnv                                                         ; 0x16b0 st3@ (18,0xce1) EMITTED
        DB 049h, 064h, 065h, 061h, 044h, 069h, 061h, 06ch, 06fh, 067h, 020h, 02ah, 000h, 004h ; 0x16b4
        DB 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 053h, 06eh, 064h, 044h, 069h ; 0x16c2 | st3@ (29,0x1735) park @0x16c7
        DB 061h, 06ch, 06fh, 067h, 020h, 02ah, 000h, 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh ; 0x16d0 | st3@ (29,0x16ef) park @0x16dd
        DB 0ffh, 000h, 000h, 054h, 069h, 074h, 06ch, 065h, 044h, 069h, 061h, 06ch, 06fh, 067h ; 0x16de
        DB      020h, 02Ah, 000h  ; 0x16ec | 0x16ec
        PUBLIC  _O29_16ef                   ; T32MINT T2 re-home mint (readout 102): iso-true 29:0x16ef = base 0x14f2 + idx 0x1fd (iso demand records x2: 29:0x16dd, 53:0x1cab)
_O29_16ef:
@Op29_16ef$qnv:
        DB      016h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 032h  ; 0x16ef
        DB 000h, 03eh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x16fa
        DB 000h, 003h, 000h, 003h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 042h, 000h, 054h ; 0x1708 | st3@ (53,0x19b9) park @0x170d
        DB 069h, 074h, 06ch, 065h, 044h, 069h, 061h, 06ch, 06fh, 067h, 000h, 0ffh, 0ffh, 000h ; 0x1716 | st3@ (4,0x29a5) park @0x1721
        DB 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1724
        DB 000h, 000h, 000h, 01ch, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 030h ; 0x1732
        DB 000h, 03ch, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1740
        DB 000h, 003h, 000h, 003h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 040h, 000h, 053h ; 0x174e | st3@ (39,0x0307) park @0x1753
        DB 06eh, 064h, 044h, 069h, 061h, 06ch, 06fh, 067h, 000h, 0ffh, 0ffh, 000h, 000h, 000h ; 0x175c | st3@ (4,0x29a5) park @0x1765
        DB 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x176a
        DB 000h, 01eh, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 036h, 000h, 042h ; 0x1778
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h ; 0x1786
        DB 000h, 003h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 046h, 000h, 04eh, 061h, 072h ; 0x1794 | st3@ (30,0x02d8) park @0x1797
        DB 072h, 061h, 074h, 06fh, 072h, 044h, 069h, 061h, 06ch, 06fh, 067h, 000h, 000h, 0ffh ; 0x17a2 | st3@ (4,0x29a5) park @0x17af
        DB 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x17b0
        DB 000h, 000h, 000h, 000h, 000h ; pre-split piece
; MINTS T4T5Ledger16 (readout 024/025): @Op29_17c3$qnv - true-split at the
; additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op29_17c3$qnv
@Op29_17c3$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh ; 0x17be | st3@ (29,0x17f3) park @0x17c3

        DB 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x17cc | st3@ (7,0x08f2) park @0x17d7; st3@ (7,0x09ff) park @0x17d3; st3@ (7,0x08cf) park @0x17cf
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh ; 0x17da | st3@ (7,0x09bb) park @0x17e3; st3@ (29,0x1089) park @0x17df; st3@ (7,0x0977) park @0x17db
        DB 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0cbh, 000h, 003h ; 0x17e8 | st3@ (29,0x06e3) park @0x17ef; st3@ (29,0x06ba) park @0x17eb
        DB 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02ch, 000h, 038h, 000h, 000h, 000h, 000h ; 0x17f6
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 026h, 000h, 026h, 000h, 0ffh ; 0x1804 | st3@ (29,0x0533) park @0x1811
        DB 0ffh, 000h, 000h, 005h, 000h, 03ch, 000h, 050h, 061h, 06eh, 065h, 06ch, 000h, 0ffh ; 0x1812 | st3@ (4,0x2b4f) park @0x181f
        DB 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1820
        DB 000h, 0ffh, 0ffh, 000h, 000h, 018h, 000h, 0ffh, 0ffh, 000h, 000h, 027h, 000h, 0ffh ; 0x182e | st3@ (29,0x188d) park @0x1835; st3@ (4,0x2a35) park @0x182f
        DB 0ffh, 000h, 000h, 039h, 000h, 0ffh, 0ffh, 000h, 000h, 04bh, 000h, 0ffh, 0ffh, 000h ; 0x183c | st3@ (12,0x1c0f) park @0x1847; st3@ (29,0x188d) park @0x1841
        DB 000h, 05dh, 000h, 0ffh, 0ffh, 000h, 000h, 067h, 000h, 0ffh, 0ffh, 000h, 000h, 071h ; 0x184a | st3@ (12,0x1c0f) park @0x1853; st3@ (12,0x1c0f) park @0x184d
        DB 000h, 0ffh, 0ffh, 000h, 000h, 07bh, 000h, 0ffh, 0ffh, 000h, 000h, 085h, 000h, 0ffh ; 0x1858 | st3@ (12,0x1c0f) park @0x185f; st3@ (12,0x1c0f) park @0x1859; st3@ (12,0x1c0f) park @0x1865
        DB 0ffh, 000h, 000h, 08fh, 000h, 0ffh, 0ffh, 000h, 000h, 099h, 000h, 0ffh, 0ffh, 000h ; 0x1866 | st3@ (12,0x1c0f) park @0x1871; st3@ (12,0x1c0f) park @0x186b
        DB 000h, 0a3h, 000h, 0ffh, 0ffh, 000h, 000h, 0adh, 000h, 0ffh, 0ffh, 000h, 000h, 0b7h ; 0x1874 | st3@ (12,0x1c0f) park @0x187d; st3@ (12,0x1c0f) park @0x1877
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0c1h, 000h, 000h, 000h, 000h, 000h, 012h, 000h, 003h ; 0x1882 | st3@ (12,0x1c0f) park @0x1883
        DB 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02eh, 000h, 03ah, 000h, 000h, 000h, 000h ; 0x1890
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h, 003h, 000h, 0ffh ; 0x189e | st3@ (36,0x05bd) park @0x18ab
        DB 0ffh, 000h, 000h, 005h, 000h, 03eh, 000h, 053h, 074h, 061h, 074h, 069h, 063h, 000h ; 0x18ac
        DB 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x18ba | st3@ (4,0x2c21) park @0x18bb
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x18c8 | the fn 0x18d0 seam park run
@BaseInit$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x18d0 | st2@ (57,0x2046) park @0x18d1
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h, 07eh ; 0x18d6 | st3@ (1,0x4106) park @0x18dd
        DB 006h, 000h, 075h, 014h, 06ah, 004h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h ; 0x18e4 | st3@ (1,0x402a) park @0x18eb
        DB 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 00eh, 0c4h, 05eh, 006h, 026h ; 0x18f2
        DB 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0e8h, 01ah, 066h, 036h, 0ffh, 006h ; 0x1900 | st2@ (29,0x1ae0) park @0x1903
        DB 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x190e | st2@ (57,0x2046) park @0x191b
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x191c | st3@ (1,0x4106) park @0x1927
        DB 000h, 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh ; 0x192a
        DB 006h, 000h, 074h, 022h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h ; 0x1938 | st2@ (29,0x1ae0) park @0x1943
        DB 0c7h, 007h, 0e8h, 01ah, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh ; 0x1946
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh ; 0x1954 | st3@ (1,0x3f8a) park @0x1957
        DB 0cbh                                                                               ; 0x1962
@Op29_1963$qnv:
@Warn29$qnvt1:
@Warn29$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1963 | st3@ (1,0x4106) park @0x1970; st2@ (57,0x2046) park @0x1964
        DB 0ffh, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 01eh, 068h, 046h, 020h, 0c4h ; 0x1971
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 04ch, 005h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh ; 0x197f
        DB 0cbh                                            ; 0x198d

SEG29C  ENDS
        END
