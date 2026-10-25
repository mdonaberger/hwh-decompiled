; O51_1A8A.ASM - MAIN16.DLL ord-51 cell [0x1a8a,0x1c14) (394 B of 8014; seg 51 gid 0x1190, fn [0x1be4,0x1c14) + head run [0x1a8a,0x1be4)).
; Segment md5 77bea988b5c883a046c51464f2bf1f22. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 6: st2 x1, st3 x5; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and 5 import records, ALL PARKED RAW
; (G2 debt ledger; zero EMITTED import fixups -- the [KERNEL, USER, WIN87EM]
; modref census is untouched by construction; census reconciled vs
; segments-manifest.json).
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op51_1be4$qulnv@0x1be4.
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
; WORD SEGDEF (start 0x1a8a even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG51C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG51C

        PUBLIC  @Op51_1be4$qulnv

        DB 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 0d0h, 037h, 0c6h, 046h, 0f9h, 001h, 066h, 083h ; 0x1a8a
        DB 07eh, 00ah, 000h, 075h, 008h, 066h, 0c7h, 046h, 00ah, 001h, 000h, 000h, 000h, 066h ; 0x1a98
        DB 0ffh, 076h, 00ah, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh ; 0x1aa6 | st3@ (42,0x14a0) park @0x1ab2
        DB 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 05dh, 066h, 083h, 07eh, 00eh, 000h ; 0x1ab4
        DB 075h, 008h, 066h, 0c7h, 046h, 012h, 0ffh, 0ffh, 0ffh, 0ffh, 066h, 083h, 07eh, 012h ; 0x1ac2
        DB 000h, 07ch, 039h, 066h, 08bh, 046h, 00ah, 066h, 048h, 066h, 03bh, 046h, 012h, 075h ; 0x1ad0
        DB 02dh, 0c6h, 046h, 0f9h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0c4h, 05eh, 00eh ; 0x1ade
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 04ch, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 00ah ; 0x1aec
        DB 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 0d2h, 037h, 0ebh, 008h, 08ch, 05eh, 0fch, 0c7h ; 0x1afa
        DB 046h, 0fah, 0d3h, 037h, 080h, 07eh, 0f9h, 000h, 074h, 008h, 08ch, 05eh, 0fch, 0c7h ; 0x1b08
        DB 046h, 0fah, 0d5h, 037h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 08bh, 046h, 006h, 005h ; 0x1b16
        DB 01ch, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x1b24 | st3@ (34,0x10a6) park @0x1b2b
        DB 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 0d7h, 037h, 0c6h, 046h, 0f8h, 001h, 066h, 0ffh ; 0x1b32
        DB 076h, 00ah, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h ; 0x1b40 | st3@ (42,0x15ab) park @0x1b4b
        DB 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 06fh, 066h, 08bh, 046h, 016h, 066h, 03bh ; 0x1b4e
        DB 046h, 006h, 075h, 008h, 066h, 0c7h, 046h, 016h, 000h, 000h, 000h, 000h, 066h, 083h ; 0x1b5c
        DB 07eh, 016h, 000h, 075h, 008h, 066h, 0c7h, 046h, 01ah, 0ffh, 0ffh, 0ffh, 0ffh, 066h ; 0x1b6a
        DB 083h, 07eh, 01ah, 0ffh, 07ch, 039h, 066h, 08bh, 046h, 00ah, 066h, 040h, 066h, 03bh ; 0x1b78
        DB 046h, 01ah, 075h, 02dh, 0c6h, 046h, 0f8h, 000h, 0ffh, 076h, 018h, 0ffh, 076h, 016h ; 0x1b86
        DB 0c4h, 05eh, 016h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 04ch, 083h, 0c4h, 004h, 00ah ; 0x1b94
        DB 0c0h, 074h, 00ah, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 0dbh, 037h, 0ebh, 008h, 08ch ; 0x1ba2
        DB 05eh, 0fch, 0c7h, 046h, 0fah, 0deh, 037h, 080h, 07eh, 0f8h, 000h, 074h, 008h, 08ch ; 0x1bb0
        DB 05eh, 0fch, 0c7h, 046h, 0fah, 0e2h, 037h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 08bh ; 0x1bbe
        DB 046h, 006h, 005h, 02ch, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1bcc | st3@ (34,0x10a6) park @0x1bd6
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1bda
@Op51_1be4$qulnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 014h, 000h, 09ah ; 0x1be4 | st2@ (57,0x3784) park @0x1be5
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h ; 0x1bf2 | st3@ (1,0x4106) park @0x1bf2
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 04ch, 083h, 0c4h, 004h, 00ah, 0c0h, 075h, 007h, 08dh ; 0x1c00
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh              ; 0x1c0e

SEG51C  ENDS
        END
