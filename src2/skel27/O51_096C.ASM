; O51_096C.ASM - MAIN16.DLL ord-51 cell [0x096c,0x0c03) (663 B of 8014; seg 51 gid 0x1190, fn [0x096c,0x0a88) + fn [0x0a88,0x0acb) + fn [0x0acb,0x0af2) + fn [0x0af2,0x0b4d) + fn [0x0b4d,0x0b70) + tail run [0x0b70,0x0c03)).
; Segment md5 77bea988b5c883a046c51464f2bf1f22. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 14: st2 x5, st3 x9; far-call sites 0.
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
; WORD SEGDEF (start 0x096c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG51C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG51C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h, 09ah ; 0x096c | st2@ (57,0x3660) park @0x096d
        DB 0ffh, 0ffh, 000h, 000h, 066h, 08bh, 046h, 006h, 066h, 005h, 0d9h, 00bh, 001h, 000h ; 0x097a | st3@ (1,0x4106) park @0x097a
        DB 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 0fah, 066h, 0c1h, 0e0h, 002h, 066h, 0bbh ; 0x0988
        DB 0b1h, 03ah, 002h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 066h, 089h, 046h, 0f6h, 066h ; 0x0996
        DB 08bh, 046h, 0f6h, 066h, 069h, 0c0h, 0b1h, 03ah, 002h, 000h, 066h, 083h, 0c0h, 003h ; 0x09a4
        DB 066h, 0bbh, 004h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 066h, 08bh, 056h ; 0x09b2
        DB 0fah, 066h, 02bh, 0d0h, 066h, 089h, 056h, 0fah, 066h, 08bh, 046h, 0fah, 066h, 069h ; 0x09c0
        DB 0c0h, 0a0h, 00fh, 000h, 000h, 066h, 005h, 0a0h, 00fh, 000h, 000h, 066h, 0bbh, 009h ; 0x09ce
        DB 04bh, 016h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 066h, 089h, 046h, 0f2h, 066h, 08bh ; 0x09dc
        DB 046h, 0f2h, 066h, 069h, 0c0h, 0b5h, 005h, 000h, 000h, 066h, 0bbh, 004h, 000h, 000h ; 0x09ea
        DB 000h, 066h, 099h, 066h, 0f7h, 0fbh, 066h, 08bh, 056h, 0fah, 066h, 02bh, 0d0h, 066h ; 0x09f8
        DB 083h, 0c2h, 01fh, 066h, 089h, 056h, 0fah, 066h, 08bh, 046h, 0fah, 066h, 06bh, 0c0h ; 0x0a06
        DB 050h, 066h, 0bbh, 08fh, 009h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 066h, 089h ; 0x0a14
        DB 046h, 0eeh, 066h, 08bh, 046h, 0eeh, 066h, 069h, 0c0h, 08fh, 009h, 000h, 000h, 066h ; 0x0a22
        DB 0bbh, 050h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 08bh, 056h, 0fah, 02bh ; 0x0a30
        DB 0d0h, 0c4h, 05eh, 00eh, 026h, 089h, 017h, 066h, 08bh, 046h, 0eeh, 066h, 0bbh, 00bh ; 0x0a3e
        DB 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 066h, 089h, 046h, 0fah, 08bh, 046h ; 0x0a4c
        DB 0fah, 06bh, 0c0h, 00ch, 08bh, 056h, 0eeh, 083h, 0c2h, 002h, 02bh, 0d0h, 0c4h, 05eh ; 0x0a5a
        DB 00ah, 026h, 089h, 017h, 08bh, 046h, 0f6h, 06bh, 0c0h, 064h, 003h, 046h, 0f2h, 003h ; 0x0a68
        DB 046h, 0fah, 005h, 0dch, 0ech, 0c4h, 05eh, 012h, 026h, 089h, 007h, 08dh, 066h, 0feh ; 0x0a76
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0a84 | st2@ (57,0x3660) park @0x0a89
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 08bh, 04eh, 006h, 08bh, 0c1h, 0bbh, 004h ; 0x0a92 | st3@ (1,0x4106) park @0x0a95
        DB 000h, 099h, 0f7h, 0fbh, 00bh, 0d2h, 075h, 01dh, 08bh, 0c1h, 0bbh, 064h, 000h, 099h ; 0x0aa0
        DB 0f7h, 0fbh, 00bh, 0d2h, 075h, 00ch, 08bh, 0c1h, 0bbh, 090h, 001h, 099h, 0f7h, 0fbh ; 0x0aae
        DB 00bh, 0d2h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh ; 0x0abc
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x0aca | st2@ (57,0x3660) park @0x0acc
        DB 0ffh, 0ffh, 000h, 000h, 066h, 08bh, 046h, 006h, 066h, 0bbh, 007h, 000h, 000h, 000h ; 0x0ad8 | st3@ (1,0x4106) park @0x0ad8
        DB 066h, 099h, 066h, 0f7h, 0fbh, 066h, 08bh, 0c2h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x0ae6 | st2@ (57,0x3660) park @0x0af3
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h, 09ah, 0ffh, 0ffh ; 0x0af4 | st3@ (1,0x4106) park @0x0b00
        DB 000h, 000h, 016h, 08dh, 046h, 0fah, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0b02 | st3@ (1,0x5462) park @0x0b0a
        DB 004h, 016h, 08dh, 046h, 0fah, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x0b10 | st3@ (1,0x573f) park @0x0b17
        DB 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 00ah, 005h ; 0x0b1e
        DB 06ch, 007h, 050h, 0c4h, 05eh, 0f6h, 026h, 0ffh, 077h, 006h, 0c4h, 05eh, 0f6h, 026h ; 0x0b2c
        DB 08bh, 047h, 008h, 040h, 050h, 00eh, 0e8h, 034h, 0fdh, 083h, 0c4h, 006h, 08dh, 066h ; 0x0b3a
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0b48 | st2@ (57,0x3660) park @0x0b4e
        DB 0d8h, 0b8h, 034h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c7h, 006h, 066h, 036h ; 0x0b56 | st3@ (1,0x4106) park @0x0b5b
        DB 000h, 000h, 000h, 000h, 06ah, 032h, 016h, 08dh, 046h, 0cah, 050h, 068h, 0b6h, 003h ; 0x0b64
        DB 00eh, 0e8h, 0d0h, 0fbh, 083h, 0c4h, 008h, 089h, 046h, 0fch, 083h, 07eh, 0fch, 000h ; 0x0b72
        DB 075h, 014h, 016h, 08dh, 046h, 0cah, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0b80 | st3@ (51,0x1215) park @0x0b88
        DB 004h, 089h, 016h, 068h, 036h, 0a3h, 066h, 036h, 066h, 083h, 03eh, 066h, 036h, 000h ; 0x0b8e
        DB 075h, 01ch, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 080h, 005h, 066h, 0c1h, 0e0h ; 0x0b9c
        DB 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 025h, 0ffh, 07fh, 000h, 000h, 066h, 0a3h ; 0x0baa
        DB 066h, 036h, 066h, 081h, 026h, 066h, 036h, 0ffh, 07fh, 000h, 000h, 066h, 083h, 03eh ; 0x0bb8
        DB 066h, 036h, 000h, 075h, 009h, 066h, 0c7h, 006h, 066h, 036h, 034h, 07dh, 000h, 000h ; 0x0bc6
        DB 066h, 0ffh, 036h, 066h, 036h, 016h, 08dh, 046h, 0cah, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0bd4 | st3@ (51,0x114d) park @0x0bdf
        DB 000h, 083h, 0c4h, 008h, 016h, 08dh, 046h, 0cah, 050h, 068h, 0b6h, 003h, 00eh, 0e8h ; 0x0be2
        DB 0e7h, 0fbh, 083h, 0c4h, 006h, 08bh, 016h, 068h, 036h, 0a1h, 066h, 036h, 08dh, 066h ; 0x0bf0
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                    ; 0x0bfe

SEG51C  ENDS
        END
