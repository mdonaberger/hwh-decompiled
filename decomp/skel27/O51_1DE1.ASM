; O51_1DE1.ASM - MAIN16.DLL ord-51 cell [0x1de1,0x1f4e) (365 B of 8014; seg 51 gid 0x1190, fn [0x1de1,0x1dfe) + fn [0x1dfe,0x1e1e) + fn [0x1e1e,0x1e3a) + fn [0x1e3a,0x1e56) + fn [0x1e56,0x1e72) + fn [0x1e72,0x1ede) + tail run [0x1ede,0x1f4e) - BYTE at the odd seam, segment total 8014 even).
; Segment md5 77bea988b5c883a046c51464f2bf1f22. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 38: st2 x6, st3 x32; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and 5 import records, ALL PARKED RAW
; (G2 debt ledger; zero EMITTED import fixups -- the [KERNEL, USER, WIN87EM]
; modref census is untouched by construction; census reconciled vs
; segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG51C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG51C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1de1 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.
; MINTS 004-recw3b (fn=1, data=0, record-demand asserted):
;   @Op51_1e72$qnv@0x1e72


        .286

SEG51C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG51C

        PUBLIC  @Op51_1e72$qnv, _O51_1e72

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1de1 | st3@ (1,0x4106) park @0x1dee; st2@ (57,0x3784) park @0x1de2
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 043h, 000h, 01fh, 05dh, 04dh ; 0x1def
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x1dfd | st2@ (57,0x3784) park @0x1dff
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 03fh, 026h, 08bh, 047h ; 0x1e0b | st3@ (1,0x4106) park @0x1e0b
        DB 03dh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1e19 | st2@ (57,0x3784) park @0x1e1f
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 08ah, 047h ; 0x1e27 | st3@ (1,0x4106) park @0x1e2b
        DB 041h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1e35 | st2@ (57,0x3784) park @0x1e3b
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 08ah, 047h ; 0x1e43 | st3@ (1,0x4106) park @0x1e47
        DB 042h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1e51 | st2@ (57,0x3784) park @0x1e57
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 08ah, 047h ; 0x1e5f | st3@ (1,0x4106) park @0x1e63
        DB 043h, 01fh, 05dh, 04dh, 0cbh                                                      ; 0x1e6d
@Op51_1e72$qnv:
_O51_1e72:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh                              ; 0x1e72 | st2@ (57,0x3784) park @0x1e73
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x1e7b | st3@ (1,0x4106) park @0x1e7f
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 03dh, 028h, 000h, 076h, 020h, 0c4h ; 0x1e89 | st3@ (1,0x0f52) park @0x1e8a
        DB 05eh, 00ah, 026h, 0c6h, 047h, 025h, 02eh, 0c4h, 05eh, 00ah, 026h, 0c6h, 047h, 026h ; 0x1e97
        DB 02eh, 0c4h, 05eh, 00ah, 026h, 0c6h, 047h, 027h, 02eh, 0c4h, 05eh, 00ah, 026h, 0c6h ; 0x1ea5
        DB 047h, 028h, 000h, 066h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh ; 0x1eb3
        DB 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x1ec1
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 014h, 01fh, 05dh, 04dh ; 0x1ecf | st3@ (2,0x1632) park @0x1ed3
        DB 0cbh ; pre-split piece
; MINTS T4T5Ledger16 (readout 024/025): @Op51_1ede$qnv - true-split at the
; additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op51_1ede$qnv
@Op51_1ede$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh ; 0x1edd | st3@ (2,0x1d86) park @0x1eea; st3@ (51,0x15da) park @0x1ee6; st3@ (8,0x2394) park @0x1ede

        DB 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x1eeb | st3@ (2,0x1793) park @0x1ef6; st3@ (2,0x17d2) park @0x1ef2; st3@ (51,0x1e72) park @0x1eee
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh ; 0x1ef9 | st3@ (2,0x1902) park @0x1f06; st3@ (2,0x18ed) park @0x1f02; st3@ (2,0x18d8) park @0x1efe; st3@ (2,0x17f2) park @0x1efa
        DB 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x1f07 | st3@ (51,0x167e) park @0x1f12; st3@ (2,0x1954) park @0x1f0e; st3@ (2,0x1919) park @0x1f0a
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh ; 0x1f15 | st3@ (1,0x4862) park @0x1f22; st3@ (51,0x1784) park @0x1f1e; st3@ (1,0x4862) park @0x1f1a; st3@ (2,0x1b92) park @0x1f16
        DB 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x1f23 | st3@ (51,0x1871) park @0x1f2e; st3@ (51,0x1849) park @0x1f2a; st3@ (51,0x1821) park @0x1f26
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 018h, 000h, 058h, 000h, 0ffh ; 0x1f31 | st3@ (51,0x1f42) park @0x1f3e; st3@ (1,0x4862) park @0x1f36; st3@ (10,0x0adf) park @0x1f32
        DB 0ffh, 000h, 000h, 08bh, 0dch, 036h, 083h, 047h, 004h, 0e8h, 0eah, 0ffh, 0ffh, 000h ; 0x1f3f | st3@ (51,0x15da) park @0x1f4a
        DB 000h                                            ; 0x1f4d

SEG51C  ENDS
        END
