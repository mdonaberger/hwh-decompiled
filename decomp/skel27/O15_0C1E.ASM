; O15_0C1E.ASM - MAIN16.DLL ord-15 cell [0x0c1e,0x0e25) (519 B of 8028; seg 15 gid 0x1070, fn [0x0c1e,0x0c5e) + fn [0x0c5e,0x0c7c) + fn [0x0c81,0x0ca9) + fn [0x0ca9,0x0d03) + fn [0x0d03,0x0e25) + run [0x0c7c,0x0c81)).
; Segment md5 aa1aa0490c03dab9228ec23dcaf7a99f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 25: st2 x5, st2+add x4, st3 x15, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG15C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG15C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0c1e even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG15C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG15C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah ; 0x0c1e | st2@ (57,0x07d4) park @0x0c1f
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x0c2c | st3@ (1,0x4106) park @0x0c2c
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h ; 0x0c3a | st3@ (12,0x0c1e) park @0x0c3a
        DB 05eh, 0fah, 026h, 08ah, 047h, 03eh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0c48 | st3@ (15,0x0c5e) park @0x0c50
        DB 002h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x0c56 | st2@ (57,0x07d4) park @0x0c5f
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0bah, 002h, 000h ; 0x0c64 | st3@ (1,0x4106) park @0x0c6b
        DB 080h, 07eh, 006h, 000h, 074h, 003h, 083h, 0cah, 001h, 08bh, 0c2h, 01fh, 05dh, 04dh ; 0x0c72
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x0c80 | st2@ (57,0x07d4) park @0x0c82
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h ; 0x0c8e | st3@ (1,0x4106) park @0x0c8e
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 03ch, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x0c9c
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh ; 0x0caa | st3@ (1,0x4106) park @0x0cb7; st2@ (57,0x07d4) park @0x0caa
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 048h, 0c4h, 05eh, 006h, 026h ; 0x0cb8
        DB 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0cc6 | st3@ (12,0x0c1e) park @0x0cce
        DB 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h ; 0x0cd4
        DB 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 0ffh, 036h, 052h, 04fh ; 0x0ce2
        DB 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 08dh, 066h ; 0x0cf0 | st3@ (44,0x2af6) park @0x0cf5
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0cfe | st2@ (57,0x07d4) park @0x0d04
        DB 0d8h, 0b8h, 00ch, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h ; 0x0d0c | st3@ (1,0x4106) park @0x0d11
        DB 075h, 016h, 06ah, 04ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h ; 0x0d1a | st3@ (1,0x402a) park @0x0d1f
        DB 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 0e0h, 000h, 06ah, 000h, 00eh, 0e8h ; 0x0d28
        DB 026h, 0ffh, 083h, 0c4h, 002h, 066h, 098h, 066h, 050h, 06ah, 001h, 0ffh, 076h, 008h ; 0x0d36
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h ; 0x0d44 | st3@ (9,0x0ab8) park @0x0d48
        DB 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 02dh, 00eh, 0c4h, 05eh, 006h ; 0x0d52 | st2@ (15,0x0e25) park @0x0d56
        DB 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h, 047h, 018h, 089h, 00eh, 0c4h, 05eh ; 0x0d60 | st2@ (15,0x0e25) park @0x0d64
        DB 00ah, 066h, 026h, 08bh, 047h, 008h, 066h, 089h, 046h, 0f4h, 08bh, 046h, 006h, 005h ; 0x0d6e
        DB 048h, 000h, 0ffh, 076h, 008h, 050h, 016h, 08dh, 046h, 0f8h, 050h, 016h, 08dh, 046h ; 0x0d7c
        DB 0fah, 050h, 01eh, 068h, 0e8h, 007h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h, 09ah, 0ffh ; 0x0d8a | st3@ (1,0x2c65) park @0x0d97
        DB 0ffh, 000h, 000h, 083h, 0c4h, 014h, 089h, 046h, 0fch, 083h, 07eh, 0fch, 003h, 074h ; 0x0d98
        DB 032h, 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h ; 0x0da6 | st2@ (8,0x1a05) park @0x0db1
        DB 0ffh, 0ffh, 066h, 06ah, 000h, 016h, 08dh, 046h, 0f2h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0db4 | st3@ (54,0x0eeb) park @0x0dbf; st5@ (8,0x1a05) park @0x0db4
        DB 000h, 083h, 0c4h, 004h, 08dh, 046h, 0f2h, 016h, 050h, 068h, 000h, 000h, 068h, 0d1h ; 0x0dc2 | st2@ (8,0x19d1) park @0x0dcc
        DB 019h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ah, 0ffh, 076h, 0f8h, 09ah, 0ffh ; 0x0dd0 | st3@ (12,0x0641) park @0x0ddd; st3@ (55,0x18c9) park @0x0dd2
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 046h, 026h ; 0x0dde
        DB 089h, 047h, 044h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 048h, 0c4h, 05eh, 006h, 026h ; 0x0dec
        DB 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 00eh, 0e8h, 019h, 0feh, 083h, 0c4h, 006h ; 0x0dfa
        DB 066h, 098h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 03dh, 066h, 036h, 0ffh, 006h ; 0x0e08
        DB 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0e16
        DB 0cbh                                            ; 0x0e24

SEG15C  ENDS
        END
