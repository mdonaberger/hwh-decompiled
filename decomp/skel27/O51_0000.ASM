; O51_0000.ASM - MAIN16.DLL ord-51 cell [0x0000,0x0266) (614 B of 8014; seg 51 gid 0x1190, fn [0x0000,0x0058) + fn [0x0058,0x00b1) + fn [0x00be,0x0122) + fn [0x0122,0x017b) + fn [0x01d0,0x0266) + run [0x00b1,0x00be) + run [0x017b,0x01d0)).
; Segment md5 77bea988b5c883a046c51464f2bf1f22. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 37: st2 x6, st2+add x4, st3 x23, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and 5 import records, ALL PARKED RAW
; (G2 debt ledger; zero EMITTED import fixups -- the [KERNEL, USER, WIN87EM]
; modref census is untouched by construction; census reconciled vs
; segments-manifest.json).
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op51_00be$qnv@0x00be, @Op51_0122$qnv@0x0122.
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
; WORD SEGDEF (start 0x0000 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.
; MINTS 004-recw3b (fn=2, data=0, record-demand asserted):
;   @Op51_0000$qnv@0x0000, @Op51_0058$qnv@0x0058


        .286

        EXTRN   @Op6_1beb$qnv:FAR

SEG51C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG51C

        PUBLIC  @Op51_00be$qnv
        PUBLIC  @Op51_0122$qnv
        PUBLIC  @Op51_0000$qnv, @Op51_0058$qnv

@Op51_0000$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x0000 | st3@ (1,0x4106) park @0x000d; st2@ (57,0x3644) park @0x0001
        DB 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 008h, 09ah, 0ffh ; 0x000e | st3@ (1,0x402a) park @0x001b
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h ; 0x001c
        DB 074h, 01ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x002a | st3@ (7,0x13ae) park @0x0033
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h ; 0x0038 | st2@ (51,0x00b1) park @0x0041
        DB 0b9h, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h ; 0x0046
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0054
@Op51_0058$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                        ; 0x0058 | st2@ (57,0x3644) park @0x0059
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh ; 0x0062 | st3@ (1,0x4106) park @0x0065
        DB 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h ; 0x0070
        DB 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0b9h, 000h, 06ah, 000h, 0ffh, 076h ; 0x007e | st2@ (51,0x00b1) park @0x0081
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h ; 0x008c | st3@ (7,0x1406) park @0x0091
        DB 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h ; 0x009a | st3@ (1,0x3f8a) park @0x00a5
        DB 000h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh ; pre-split piece
; MINTS T4T5Ledger16 (readout 024/025): @Op51_00b1$qnv - true-split at the
; additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op51_00b1$qnv
@Op51_00b1$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h ; 0x00a8 | st3@ (4,0x2a79) park @0x00b1

        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h  ; 0x00b6 | st3@ (51,0x0058) park @0x00b9
@Op51_00be$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x00be | st3@ (1,0x4106) park @0x00cb; st2@ (57,0x3644) park @0x00bf
        DB 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 008h, 09ah, 0ffh ; 0x00cc | st3@ (1,0x402a) park @0x00d9
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h ; 0x00da
        DB 074h, 028h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 00bh, 0ffh, 083h ; 0x00e8
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h ; 0x00f6 | st2@ (51,0x017b) park @0x00ff
        DB 083h, 001h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 004h ; 0x0104
        DB 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh ; 0x0112
        DB 04dh, 0cbh                                      ; 0x0120
@Op51_0122$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x0122 | st3@ (1,0x4106) park @0x012f; st2@ (57,0x3644) park @0x0123
        DB 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h ; 0x0130
        DB 083h, 07eh, 006h, 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h ; 0x013e | st2@ (51,0x017b) park @0x014b
        DB 000h, 026h, 0c7h, 007h, 083h, 001h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x014c
        DB 090h, 00eh, 0e8h, 0f9h, 0feh, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh ; 0x015a
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x0168 | st3@ (1,0x3f8a) park @0x016f
        DB 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0176
; MINTS T4T5Ledger16 (readout 024/025): @Op51_017b$qnv - additive home at
; the standing row start (zero image bytes).
        PUBLIC  @Op51_017b$qnv
@Op51_017b$qnv:
        DD     FAR PTR @Op6_1beb$qnv ; 0x017b st3@ (6,0x1beb) EMITTED
        DB 000h, 000h, 000h, 000h, 0ffh ; 0x017f | st3@ (51,0x0122) park @0x0183
        DB 0ffh, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h ; 0x0184 | st3@ (4,0x2908) park @0x0188
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h ; 0x0192 | st3@ (4,0x294a) park @0x0196
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h ; 0x01a0 | st3@ (4,0x294a) park @0x01a4
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h ; 0x01ae
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h ; 0x01bc | st5@ (51,0x0196) park @0x01c6; st5@ (51,0x0188) park @0x01be
        DB 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x01ca | st2@ (57,0x3644) park @0x01d1; st5@ (51,0x01a4) park @0x01ce
        DB 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh ; 0x01d8 | st2@ (51,0x0188) park @0x01e3; st3@ (1,0x4106) park @0x01de
        DB 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h ; 0x01e6 | st3@ (55,0x0000) park @0x01e9; st5@ (51,0x01b2) park @0x01e6
        DB 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x01f4 | st3@ (34,0x0fa8) park @0x01fe
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x0202
        DB 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h ; 0x0210 | st3@ (34,0x1486) park @0x0216
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x021e | st3@ (34,0x0fa8) park @0x0226
        DB 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h, 052h, 050h ; 0x022c
        DB 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x023a | st3@ (34,0x0f3c) park @0x0242
        DB 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h ; 0x0248
        DB 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0256
        DB 04dh, 0cbh                                      ; 0x0264

SEG51C  ENDS
        END
