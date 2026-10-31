; O51_0C03.ASM - MAIN16.DLL ord-51 cell [0x0c03,0x0e70) (621 B of 8014; seg 51 gid 0x1190, fn [0x0c03,0x0c51) + fn [0x0c51,0x0cbb) + fn [0x0cbb,0x0d38) + fn [0x0d38,0x0e2d) + fn [0x0e2d,0x0e42) + fn [0x0e42,0x0e70) - BYTE at the odd seam).
; Segment md5 77bea988b5c883a046c51464f2bf1f22. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 17: st2 x6, st3 x11; far-call sites 0.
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
; BYTE SEGDEF (start 0x0c03 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG51C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG51C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah ; 0x0c03 | st2@ (57,0x3660) park @0x0c04
        DB 0ffh, 0ffh, 000h, 000h, 066h, 0c7h, 006h, 066h, 036h, 000h, 000h, 000h, 000h, 0c6h ; 0x0c11 | st3@ (1,0x4106) park @0x0c11
        DB 046h, 0fah, 020h, 0c6h, 046h, 0fbh, 000h, 016h, 08dh, 046h, 0fah, 050h, 068h, 0b6h ; 0x0c1f
        DB 003h, 00eh, 0e8h, 0a7h, 0fbh, 083h, 0c4h, 006h, 016h, 08dh, 046h, 0fah, 050h, 068h ; 0x0c2d
        DB 0b7h, 003h, 00eh, 0e8h, 098h, 0fbh, 083h, 0c4h, 006h, 0c7h, 006h, 064h, 036h, 000h ; 0x0c3b
        DB 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x0c49 | st2@ (57,0x3660) park @0x0c52
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 005h ; 0x0c57 | st3@ (1,0x4106) park @0x0c5f
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 094h, 005h, 083h, 0c4h, 002h, 089h, 046h ; 0x0c65
        DB 0fch, 0c7h, 006h, 062h, 036h, 000h, 000h, 08bh, 046h, 006h, 0a3h, 060h, 036h, 00eh ; 0x0c73
        DB 0e8h, 0c9h, 0feh, 0ffh, 076h, 0fch, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 094h ; 0x0c81
        DB 005h, 083h, 0c4h, 002h, 06ah, 0ffh, 06ah, 0ffh, 0ffh, 076h, 008h, 0c4h, 01eh, 00ch ; 0x0c8f
        DB 04fh, 026h, 0ffh, 09fh, 0e0h, 003h, 083h, 0c4h, 006h, 083h, 03eh, 062h, 036h, 000h ; 0x0c9d
        DB 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0cab
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 038h ; 0x0cb9 | st2@ (57,0x3660) park @0x0cbc
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 005h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x0cc7 | st3@ (1,0x4106) park @0x0cc9
        DB 09fh, 094h, 005h, 083h, 0c4h, 002h, 089h, 046h, 0f8h, 066h, 0ffh, 036h, 066h, 036h ; 0x0cd5
        DB 0ffh, 036h, 060h, 036h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 089h, 056h ; 0x0ce3 | st3@ (51,0x1126) park @0x0ce8
        DB 0fch, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 016h, 08dh, 046h, 0c6h, 050h, 09ah ; 0x0cf1
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 016h, 08dh, 046h, 0c6h, 050h, 06ah, 00ah ; 0x0cff | st3@ (51,0x114d) park @0x0cff
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 000h ; 0x0d0d
        DB 004h, 083h, 0c4h, 00ah, 0ffh, 076h, 0f8h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh ; 0x0d1b
        DB 094h, 005h, 083h, 0c4h, 002h, 0b8h, 001h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0d29
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 040h, 000h ; 0x0d37 | st2@ (57,0x3660) park @0x0d39
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0c6h, 046h, 0fdh, 000h, 083h, 07eh, 00ah, 001h, 00fh ; 0x0d45 | st3@ (1,0x4106) park @0x0d46
        DB 085h, 0d0h, 000h, 066h, 0ffh, 036h, 066h, 036h, 0ffh, 036h, 060h, 036h, 09ah, 0ffh ; 0x0d53 | st3@ (51,0x1126) park @0x0d60
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 089h, 056h, 0fah, 089h, 046h, 0f8h, 06ah, 032h ; 0x0d61
        DB 016h, 08dh, 046h, 0beh, 050h, 06ah, 00bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h ; 0x0d6f
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0f8h, 003h, 083h, 0c4h, 00ch, 016h, 08dh, 046h ; 0x0d7d
        DB 0beh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0f6h, 089h ; 0x0d8b | st3@ (51,0x1215) park @0x0d8e
        DB 046h, 0f4h, 016h, 08dh, 046h, 0f2h, 050h, 066h, 0ffh, 076h, 0f4h, 066h, 0ffh, 076h ; 0x0d99
        DB 0f8h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 00ah, 0c0h, 074h, 02bh, 00eh ; 0x0da7 | st3@ (51,0x1062) park @0x0da9
        DB 0e8h, 03ah, 0fdh, 050h, 068h, 0cch, 007h, 06ah, 013h, 06ah, 006h, 00eh, 0e8h, 0b3h ; 0x0db5
        DB 0fah, 083h, 0c4h, 006h, 05ah, 02bh, 0d0h, 089h, 056h, 0f0h, 083h, 07eh, 0f2h, 000h ; 0x0dc3
        DB 074h, 008h, 08bh, 046h, 0f2h, 03bh, 046h, 0f0h, 072h, 004h, 0c6h, 046h, 0fdh, 001h ; 0x0dd1
        DB 080h, 07eh, 0fdh, 000h, 074h, 029h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh ; 0x0ddf
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 0e4h, 003h, 083h, 0c4h, 004h, 016h, 08dh, 046h, 0beh ; 0x0ded
        DB 050h, 068h, 0b7h, 003h, 00eh, 0e8h, 0d6h, 0f9h, 083h, 0c4h, 006h, 0c7h, 006h, 064h ; 0x0dfb
        DB 036h, 000h, 000h, 0ebh, 018h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch ; 0x0e09
        DB 04fh, 026h, 0ffh, 09fh, 0e4h, 003h, 083h, 0c4h, 004h, 0c7h, 006h, 062h, 036h, 001h ; 0x0e17
        DB 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x0e25 | st2@ (57,0x3660) park @0x0e2e
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 01fh, 05dh, 04dh ; 0x0e33 | st3@ (1,0x4106) park @0x0e3a
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x0e41 | st2@ (57,0x3660) park @0x0e43
        DB 0ffh, 0ffh, 000h, 000h, 0c7h, 006h, 060h, 036h, 000h, 000h, 06ah, 0ffh, 06ah, 0ffh ; 0x0e4f | st3@ (1,0x4106) park @0x0e4f
        DB 068h, 0b8h, 003h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0e0h, 003h, 083h, 0c4h ; 0x0e5d
        DB 006h, 01fh, 05dh, 04dh, 0cbh                    ; 0x0e6b

SEG51C  ENDS
        END
