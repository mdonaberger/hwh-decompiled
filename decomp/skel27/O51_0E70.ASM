; O51_0E70.ASM - MAIN16.DLL ord-51 cell [0x0e70,0x10c2) (594 B of 8014; seg 51 gid 0x1190, fn [0x0e70,0x0e88) + fn [0x0e88,0x0f36) + fn [0x0f36,0x0f4b) + fn [0x0f4b,0x1062) + fn [0x1062,0x10b9) + tail run [0x10b9,0x10c2)).
; Segment md5 77bea988b5c883a046c51464f2bf1f22. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 18: st2 x5, st3 x13; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and 5 import records, ALL PARKED RAW
; (G2 debt ledger; zero EMITTED import fixups -- the [KERNEL, USER, WIN87EM]
; modref census is untouched by construction; census reconciled vs
; segments-manifest.json).
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op51_0f4b$qnv@0x0f4b.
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
; WORD SEGDEF (start 0x0e70 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG51C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG51C

        PUBLIC  @Op51_0f4b$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x0e70 | st3@ (1,0x4106) park @0x0e7d; st2@ (57,0x3660) park @0x0e71
        DB 0ffh, 000h, 000h, 0b8h, 001h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x0e7e | st2@ (57,0x3660) park @0x0e89
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 03ah, 000h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0e8c | st3@ (1,0x4106) park @0x0e96
        DB 056h, 08bh, 076h, 00ah, 083h, 0feh, 001h, 075h, 06eh, 06ah, 032h, 016h, 08dh, 046h ; 0x0e9a
        DB 0c4h, 050h, 06ah, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh ; 0x0ea8
        DB 026h, 0ffh, 09fh, 0f8h, 003h, 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0c4h, 050h, 09ah ; 0x0eb6
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 06ah ; 0x0ec4 | st3@ (51,0x1215) park @0x0ec4
        DB 000h, 066h, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 089h ; 0x0ed2 | st3@ (51,0x10c2) park @0x0ed8
        DB 056h, 0f8h, 089h, 046h, 0f6h, 066h, 0ffh, 076h, 0f6h, 016h, 08dh, 046h, 0c4h, 050h ; 0x0ee0
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 016h, 08dh, 046h, 0c4h, 050h, 06ah ; 0x0eee | st3@ (51,0x114d) park @0x0eef
        DB 00bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh ; 0x0efc
        DB 000h, 004h, 083h, 0c4h, 00ah, 0ebh, 01dh, 083h, 0feh, 00ah, 075h, 018h, 01eh, 068h ; 0x0f0a
        DB 081h, 037h, 06ah, 00bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh ; 0x0f18
        DB 026h, 0ffh, 09fh, 000h, 004h, 083h, 0c4h, 00ah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0f26
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0f34 | st2@ (57,0x3660) park @0x0f37
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x0f42 | st3@ (1,0x4106) park @0x0f43
@Op51_0f4b$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 040h, 000h, 09ah ; 0x0f4b | st2@ (57,0x3660) park @0x0f4c
        DB 0ffh, 0ffh, 000h, 000h, 066h, 0c7h, 046h, 0f4h, 000h, 000h, 000h, 000h, 0c7h, 006h ; 0x0f59 | st3@ (1,0x4106) park @0x0f59
        DB 060h, 036h, 001h, 000h, 066h, 08bh, 046h, 006h, 066h, 069h, 0c0h, 0b7h, 003h, 000h ; 0x0f67
        DB 000h, 066h, 0bbh, 00bh, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 066h, 083h ; 0x0f75
        DB 0c0h, 0e9h, 066h, 089h, 046h, 0fah, 083h, 03eh, 064h, 036h, 000h, 075h, 056h, 066h ; 0x0f83
        DB 0c7h, 006h, 06ah, 036h, 000h, 000h, 000h, 000h, 00eh, 0e8h, 0b0h, 0fbh, 06ah, 032h ; 0x0f91
        DB 016h, 08dh, 046h, 0beh, 050h, 068h, 0b7h, 003h, 00eh, 0e8h, 09bh, 0f7h, 083h, 0c4h ; 0x0f9f
        DB 008h, 089h, 046h, 0f8h, 016h, 08dh, 046h, 0beh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0fad | st3@ (1,0x0f52) park @0x0fb7
        DB 083h, 0c4h, 004h, 066h, 00fh, 0b7h, 0c0h, 066h, 089h, 046h, 0f4h, 083h, 07eh, 0f8h ; 0x0fbb
        DB 000h, 075h, 014h, 016h, 08dh, 046h, 0beh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0fc9 | st3@ (51,0x1215) park @0x0fd2
        DB 0c4h, 004h, 089h, 016h, 06ch, 036h, 0a3h, 06ah, 036h, 0c7h, 006h, 064h, 036h, 001h ; 0x0fd7
        DB 000h, 066h, 083h, 03eh, 06ah, 036h, 000h, 074h, 01ch, 066h, 083h, 046h, 0fah, 009h ; 0x0fe5
        DB 066h, 0ffh, 036h, 066h, 036h, 0ffh, 036h, 060h, 036h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0ff3 | st3@ (51,0x1126) park @0x0ffd
        DB 083h, 0c4h, 006h, 089h, 056h, 0f6h, 089h, 046h, 0f4h, 016h, 08dh, 046h, 0f2h, 050h ; 0x1001
        DB 066h, 0ffh, 036h, 06ah, 036h, 066h, 0ffh, 076h, 0f4h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x100f | st3@ (51,0x1062) park @0x1019
        DB 083h, 0c4h, 00ch, 00ah, 0c0h, 074h, 031h, 066h, 083h, 046h, 0fah, 008h, 00eh, 0e8h ; 0x101d
        DB 0c5h, 0fah, 050h, 068h, 0cch, 007h, 06ah, 013h, 06ah, 006h, 00eh, 0e8h, 03eh, 0f8h ; 0x102b
        DB 083h, 0c4h, 006h, 05ah, 02bh, 0d0h, 089h, 056h, 0f0h, 083h, 07eh, 0f2h, 000h, 074h ; 0x1039
        DB 008h, 08bh, 046h, 0f2h, 03bh, 046h, 0f0h, 072h, 005h, 066h, 083h, 046h, 0fah, 006h ; 0x1047
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x1055
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh ; 0x1063 | st3@ (1,0x4106) park @0x1070; st2@ (57,0x3660) park @0x1063
        DB 0ffh, 000h, 000h, 06ah, 000h, 066h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1071 | st3@ (51,0x10c2) park @0x107b
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 08bh, 046h, 00ah, 066h ; 0x107f
        DB 0c1h, 0f8h, 010h, 0c4h, 05eh, 00eh, 026h, 089h, 007h, 066h, 08bh, 046h, 0fah, 066h ; 0x108d
        DB 025h, 0ffh, 0ffh, 000h, 000h, 066h, 08bh, 056h, 00ah, 066h, 081h, 0e2h, 0ffh, 0ffh ; 0x109b
        DB 000h, 000h, 066h, 03bh, 0c2h, 075h, 009h, 0b0h, 001h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x10a9
        DB 04dh, 0cbh, 0b0h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x10b7

SEG51C  ENDS
        END
