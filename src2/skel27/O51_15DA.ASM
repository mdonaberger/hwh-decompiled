; O51_15DA.ASM - MAIN16.DLL ord-51 cell [0x15da,0x1821) (583 B of 8014; seg 51 gid 0x1190, fn [0x15da,0x167e) + fn [0x167e,0x1760) + fn [0x1784,0x1821) + run [0x1760,0x1784)).
; Segment md5 77bea988b5c883a046c51464f2bf1f22. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 25: st2 x4, st2+add x2, st3 x17, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and 5 import records, ALL PARKED RAW
; (G2 debt ledger; zero EMITTED import fixups -- the [KERNEL, USER, WIN87EM]
; modref census is untouched by construction; census reconciled vs
; segments-manifest.json).
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op51_15da$qnv@0x15da, @Op51_167e$qnv@0x167e.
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
; WORD SEGDEF (start 0x15da even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.
; MINTS 004-recw3b (fn=1, data=0, record-demand asserted):
;   @Op51_1784$qnv@0x1784


        .286

SEG51C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG51C

        PUBLIC  @Op51_15da$qnv
        PUBLIC  @Op51_167e$qnv
        PUBLIC  @Op51_1784$qnv

@Op51_15da$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x15da | st3@ (1,0x4106) park @0x15e7; st2@ (57,0x3784) park @0x15db
        DB 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h ; 0x15e8
        DB 083h, 07eh, 006h, 000h, 074h, 07dh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h ; 0x15f6 | st2@ (51,0x1ede) park @0x1603
        DB 000h, 026h, 0c7h, 007h, 0e6h, 01eh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h ; 0x1604 | st2@ (51,0x1ede) park @0x1611
        DB 000h, 026h, 0c7h, 047h, 018h, 03eh, 01fh, 06ah, 002h, 08bh, 046h, 006h, 005h, 02ch ; 0x1612
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah ; 0x1620 | st3@ (34,0x0f3c) park @0x1626
        DB 002h, 08bh, 046h, 006h, 005h, 01ch, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x162e | st3@ (34,0x0f3c) park @0x163a
        DB 000h, 000h, 083h, 0c4h, 006h, 06ah, 000h, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh ; 0x163c
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 000h, 0ffh ; 0x164a | st3@ (29,0x191a) park @0x164e
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h ; 0x1658 | st3@ (2,0x158f) park @0x165e
        DB 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh ; 0x1666 | st3@ (1,0x3f8a) park @0x1672
        DB 000h, 000h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x1674
@Op51_167e$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h, 09ah ; 0x167e | st2@ (57,0x3784) park @0x167f
        DB 0ffh, 0ffh, 000h, 000h, 066h, 083h, 07eh, 00ah, 000h, 075h, 00eh, 01eh, 068h, 089h ; 0x168c | st3@ (1,0x4106) park @0x168c
        DB 037h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ebh, 008h, 066h, 08bh, 046h ; 0x169a | st3@ (29,0x1963) park @0x169c
        DB 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h ; 0x16a8
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h ; 0x16b6 | st3@ (2,0x19ec) park @0x16ba
        DB 026h, 08ah, 047h, 03ch, 0c4h, 05eh, 0fah, 026h, 088h, 047h, 03ch, 0c4h, 05eh, 006h ; 0x16c4
        DB 066h, 026h, 08bh, 047h, 03dh, 0c4h, 05eh, 0fah, 066h, 026h, 089h, 047h, 03dh, 0c4h ; 0x16d2
        DB 05eh, 006h, 026h, 08ah, 047h, 041h, 0c4h, 05eh, 0fah, 026h, 088h, 047h, 041h, 0c4h ; 0x16e0
        DB 05eh, 006h, 026h, 08ah, 047h, 042h, 0c4h, 05eh, 0fah, 026h, 088h, 047h, 042h, 08bh ; 0x16ee
        DB 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 01ch, 089h, 046h, 0f8h, 089h, 056h, 0f6h ; 0x16fc
        DB 0c4h, 05eh, 0f6h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 08bh, 046h, 0fah ; 0x170a
        DB 005h, 01ch, 000h, 0ffh, 076h, 0fch, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1718 | st3@ (34,0x10a6) park @0x1720
        DB 008h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 02ch, 089h, 046h, 0f4h, 089h ; 0x1726
        DB 056h, 0f2h, 0c4h, 05eh, 0f2h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 08bh ; 0x1734
        DB 046h, 0fah, 005h, 02ch, 000h, 0ffh, 076h, 0fch, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1742 | st3@ (34,0x10a6) park @0x174c
        DB 083h, 0c4h, 008h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh ; 0x1750
        DB 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h ; 0x175e | st3@ (35,0x2171) park @0x1760
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x176c
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh                        ; 0x177a
@Op51_1784$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h                                                            ; 0x1784 | st2@ (57,0x3784) park @0x1785; st5@ (51,0x1760) park @0x1782
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1788 | st3@ (1,0x4106) park @0x1792
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 019h, 09ah ; 0x1796 | st3@ (55,0x0000) park @0x179d; st5@ (51,0x176e) park @0x179a; st2@ (51,0x1282) park @0x1797
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh ; 0x17a4 | st3@ (1,0x402a) park @0x17a4
        DB 0c2h, 074h, 033h, 0c7h, 046h, 0e8h, 00eh, 000h, 066h, 08bh, 046h, 00ah, 066h, 040h ; 0x17b2
        DB 066h, 050h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h ; 0x17c0
        DB 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 066h, 036h ; 0x17ce | st3@ (52,0x13ec) park @0x17d3
        DB 083h, 02eh, 010h, 000h, 003h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h ; 0x17dc
        DB 0fch, 08bh, 046h, 0fah, 089h, 056h, 0dah, 089h, 046h, 0d8h, 066h, 083h, 07eh, 0d8h ; 0x17ea
        DB 000h, 074h, 018h, 06ah, 001h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0ffh, 036h, 052h ; 0x17f8
        DB 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 08bh ; 0x1806 | st3@ (44,0x0eec) park @0x180c
        DB 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1814

SEG51C  ENDS
        END
