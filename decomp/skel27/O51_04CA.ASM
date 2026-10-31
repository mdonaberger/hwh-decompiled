; O51_04CA.ASM - MAIN16.DLL ord-51 cell [0x04ca,0x0746) (636 B of 8014; seg 51 gid 0x1190, fn [0x05a0,0x06a0) + fn [0x06a4,0x06b9) + fn [0x06ba,0x0746) + head run [0x04ca,0x05a0) + run [0x06a0,0x06a4) + run [0x06b9,0x06ba)).
; Segment md5 77bea988b5c883a046c51464f2bf1f22. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 9: st2 x3, st3 x6; far-call sites 0; import sites 1.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and 5 import records, ALL PARKED RAW
; (G2 debt ledger; zero EMITTED import fixups -- the [KERNEL, USER, WIN87EM]
; modref census is untouched by construction; census reconciled vs
; segments-manifest.json).
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op51_06a4$qnv@0x06a4.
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
; WORD SEGDEF (start 0x04ca even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG51C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG51C

        PUBLIC  @Op51_06a4$qnv

        DB 0c4h, 05eh, 006h, 026h, 0c7h, 007h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x04ca
        DB 002h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 004h, 000h, 000h, 0c4h, 05eh ; 0x04d8
        DB 006h, 026h, 0c7h, 047h, 006h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 008h ; 0x04e6
        DB 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 00ah, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x04f4
        DB 026h, 0c7h, 047h, 00ch, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 00eh, 009h ; 0x0502
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 010h, 000h, 000h, 0c4h, 05eh, 006h, 026h ; 0x0510
        DB 0c7h, 047h, 012h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 014h, 000h, 000h ; 0x051e
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 016h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x052c
        DB 047h, 01ch, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 020h, 001h, 000h, 0c4h ; 0x053a
        DB 05eh, 006h, 026h, 0c7h, 047h, 01ah, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x0548
        DB 01eh, 001h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 018h, 000h, 000h, 01eh, 068h ; 0x0556
        DB 045h, 036h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x0564
        DB 09fh, 038h, 001h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 018h, 000h ; 0x0572
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 00eh, 00eh, 000h, 0c4h, 05eh, 006h, 026h ; 0x0580
        DB 0c7h, 047h, 012h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 014h, 000h, 000h ; 0x058e
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x059c | st2@ (57,0x3644) park @0x05a1
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 007h, 000h ; 0x05aa | st3@ (1,0x4106) park @0x05ad
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 0c4h, 05eh, 006h, 026h ; 0x05b8
        DB 0c7h, 047h, 004h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 006h, 0ffh, 0ffh ; 0x05c6
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 008h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x05d4
        DB 047h, 00ah, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 00ch, 000h, 000h, 0c4h ; 0x05e2
        DB 05eh, 006h, 026h, 0c7h, 047h, 00eh, 009h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x05f0
        DB 010h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 012h, 000h, 000h, 0c4h, 05eh ; 0x05fe
        DB 006h, 026h, 0c7h, 047h, 014h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 016h ; 0x060c
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ch, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x061a
        DB 026h, 0c7h, 047h, 020h, 001h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 0ffh ; 0x0628
        DB 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01eh, 001h, 000h, 0c4h, 05eh, 006h, 026h ; 0x0636
        DB 0c7h, 047h, 018h, 000h, 000h, 01eh, 068h, 04bh, 036h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0644
        DB 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 038h, 001h, 083h, 0c4h, 008h, 0c4h ; 0x0652
        DB 05eh, 006h, 026h, 0c7h, 047h, 00eh, 024h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x0660
        DB 012h, 02dh, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 014h, 001h, 000h, 0c4h, 05eh ; 0x066e
        DB 006h, 026h, 083h, 04fh, 018h, 010h, 0c4h, 05eh, 006h, 026h, 0c7h, 007h, 0ffh, 0ffh ; 0x067c
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 0e6h, 0e6h, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x068a
        DB 047h, 004h, 03fh, 03eh, 01fh, 05dh, 04dh, 0cbh, 01fh, 05dh, 04dh, 0cbh ; 0x0698
@Op51_06a4$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x06a4 | st3@ (1,0x4106) park @0x06b1; st2@ (57,0x3644) park @0x06a5
        DB 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x06b2 | st2@ (57,0x3660) park @0x06bb
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 094h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c6h, 046h ; 0x06c0 | st3@ (1,0x4106) park @0x06c8
        DB 0fdh, 000h, 06ah, 005h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 094h, 005h, 083h ; 0x06ce
        DB 0c4h, 002h, 089h, 046h, 0fah, 01eh, 068h, 02fh, 037h, 01eh, 068h, 03ah, 037h, 01eh ; 0x06dc
        DB 068h, 03eh, 037h, 016h, 08dh, 086h, 06ah, 0ffh, 050h, 068h, 090h, 000h, 01eh, 068h ; 0x06ea
        DB 03fh, 037h, 09ah, 0ffh, 0ffh, 000h, 000h, 016h, 08dh, 086h, 06ah, 0ffh, 050h, 09ah ; 0x06f8 | st3@ import mr1 ord128 park @0x06fb
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 01eh, 068h, 047h, 037h, 016h, 08dh, 086h ; 0x0706 | st3@ (1,0x3244) park @0x0706
        DB 06ah, 0ffh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00bh, 0c2h, 074h ; 0x0714 | st3@ (1,0x0fe4) park @0x0718
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0fdh, 0ffh, 076h, 0fah ; 0x0722
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 094h, 005h, 083h, 0c4h, 002h, 08ah, 046h ; 0x0730
        DB 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh  ; 0x073e

SEG51C  ENDS
        END
