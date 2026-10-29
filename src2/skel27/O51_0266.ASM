; O51_0266.ASM - MAIN16.DLL ord-51 cell [0x0266,0x04ca) (612 B of 8014; seg 51 gid 0x1190, fn [0x02a2,0x0325) + fn [0x0361,0x03e4) + fn [0x03e4,0x03fc) + fn [0x03fc,0x041f) + fn [0x041f,0x0442) + fn [0x0442,0x04ae) + fn [0x04ae,0x04ca) + head run [0x0266,0x02a2) + run [0x0325,0x0361)).
; Segment md5 77bea988b5c883a046c51464f2bf1f22. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 35: st2 x9, st3 x20, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and 5 import records, ALL PARKED RAW
; (G2 debt ledger; zero EMITTED import fixups -- the [KERNEL, USER, WIN87EM]
; modref census is untouched by construction; census reconciled vs
; segments-manifest.json).
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op51_04ae$qnv@0x04ae.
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
; WORD SEGDEF (start 0x0266 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.
; MINTS 004-recw3b (fn=3, data=0, record-demand asserted):
;   @Op51_03e4$qnv@0x03e4, @Op51_03fc$qnv@0x03fc, @Op51_041f$qnv@0x041f
; MINTS 092-mintall16 (fn=0, data=1; the 114-name carrier-vacate mint, iso-true):
;   @RecIsEmpty$qnvt1@0x1dc (iso-true 0033:0442)


        .286

SEG51C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG51C

        PUBLIC  @Op51_04ae$qnv
        PUBLIC  @Op51_03e4$qnv, @Op51_03fc$qnv, @Op51_041f$qnv
        PUBLIC  @RecIsEmpty$qnvt1

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0266 | st3@ (4,0x294a) park @0x0270; st3@ (4,0x2908) park @0x0266
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0274 | st3@ (4,0x294a) park @0x027e
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0282
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x0290 | st5@ (51,0x0266) park @0x0298
        DB 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x029e | st2@ (57,0x3644) park @0x02a3; st5@ (51,0x027e) park @0x02a0
        DB 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh ; 0x02ac | st5@ (51,0x028c) park @0x02b8; st2@ (51,0x0188) park @0x02b5; st3@ (1,0x4106) park @0x02b0
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh ; 0x02ba | st3@ (55,0x0000) park @0x02bb
        DB 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h, 09ah ; 0x02c8
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x02d6 | st3@ (34,0x0e42) park @0x02d6
        DB 006h, 00eh, 0e8h, 0e7h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h ; 0x02e4
        DB 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h ; 0x02f2
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h ; 0x0300 | st3@ (34,0x0f3c) park @0x0301
        DB 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h ; 0x030e
        DB 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h ; 0x031c | st3@ (4,0x2908) park @0x0325
        DB 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h ; 0x032a | st3@ (4,0x294a) park @0x032f
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h ; 0x0338 | st3@ (4,0x294a) park @0x033d
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h ; 0x0346
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h ; 0x0354 | st5@ (51,0x033d) park @0x035f; st5@ (51,0x0325) park @0x0357
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh ; 0x0362 | st3@ (1,0x4106) park @0x036f; st2@ (57,0x3644) park @0x0362
        DB 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0370 | st3@ (55,0x0000) park @0x037a; st5@ (51,0x034b) park @0x0377; st2@ (51,0x0188) park @0x0374
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h ; 0x037e
        DB 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h ; 0x038c | st3@ (34,0x0e42) park @0x038f
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh ; 0x039a
        DB 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h ; 0x03a8
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x03b6 | st3@ (34,0x0f3c) park @0x03c0
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h ; 0x03c4
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh ; 0x03d2
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x03e0
@Op51_03e4$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                        ; 0x03e4 | st2@ (57,0x3644) park @0x03e5
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0a0h, 044h, 036h, 01fh, 05dh, 04dh, 0cbh ; 0x03ee | st3@ (1,0x4106) park @0x03f1
@Op51_03fc$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x03fc | st3@ (1,0x4106) park @0x0409; st2@ (57,0x3644) park @0x03fd
        DB 0ffh, 000h, 000h, 0c6h, 006h, 044h, 036h, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x040a
        DB 09fh, 0a4h, 002h, 01fh, 05dh, 04dh, 0cbh                                          ; 0x0418
@Op51_041f$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                                          ; 0x041f | st2@ (57,0x3644) park @0x0420
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 01eh, 00ch, 04fh ; 0x0426 | st3@ (1,0x4106) park @0x042c
        DB 026h, 0ffh, 09fh, 0a0h, 002h, 0c6h, 006h, 044h, 036h, 001h, 01fh, 05dh, 04dh, 0cbh ; 0x0434
@RecIsEmpty$qnvt1:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h, 09ah ; 0x0442 | st2@ (57,0x3644) park @0x0443
        DB 0ffh, 0ffh, 000h, 000h, 056h, 0c6h, 046h, 0fdh, 000h, 033h, 0f6h, 0ebh, 032h, 066h ; 0x0450 | st3@ (1,0x4106) park @0x0450
        DB 00fh, 0bfh, 0c6h, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h ; 0x045e
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h ; 0x046c
        DB 026h, 08ah, 007h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 00ah, 0c0h ; 0x047a | st3@ (10,0x115f) park @0x047f
        DB 074h, 004h, 0c6h, 046h, 0fdh, 001h, 046h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 006h ; 0x0488
        DB 066h, 026h, 03bh, 047h, 004h, 073h, 006h, 080h, 07eh, 0fdh, 000h, 074h, 0bah, 08ah ; 0x0496
        DB 046h, 0fdh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x04a4
@Op51_04ae$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x04ae | st3@ (1,0x4106) park @0x04bb; st2@ (57,0x3644) park @0x04af
        DB 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x04bc

SEG51C  ENDS
        END
