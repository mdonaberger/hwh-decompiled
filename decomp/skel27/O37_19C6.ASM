; O37_19C6.ASM - MAIN16.DLL ord-37 cell [0x19c6,0x1c56) (656 B of 8463; seg 37 gid 0x1120, fn [0x19c6,0x1ace) + fn [0x1ace,0x1b30) + fn [0x1b30,0x1ba1) + fn [0x1ba1,0x1c56)).
; Segment md5 6adcd4586f0a2a24b5253ec25410c987. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 24: st2 x4, st3 x20; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG37C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG37C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x19c6 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG37C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG37C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x19c6 | st3@ (1,0x4106) park @0x19d3; st2@ (57,0x26f0) park @0x19c7
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 00ah, 066h, 026h, 083h, 07fh, 004h, 000h, 076h, 06eh ; 0x19d4
        DB 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 08bh, 046h, 006h ; 0x19e2
        DB 005h, 06fh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x19f0 | st3@ (34,0x043f) park @0x19f8
        DB 008h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 08bh, 046h ; 0x19fe
        DB 006h, 005h, 049h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1a0c | st3@ (34,0x043f) park @0x1a15
        DB 0c4h, 008h, 08bh, 046h, 006h, 005h, 06fh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x1a1a | st3@ (21,0x04f4) park @0x1a27
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 049h, 000h, 0ffh, 076h ; 0x1a28
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h ; 0x1a36 | st3@ (21,0x04f4) park @0x1a39
        DB 0c6h, 087h, 09dh, 000h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ebh, 067h, 0c4h, 05eh ; 0x1a44 | st3@ (21,0x060a) park @0x1a4a
        DB 00ah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 08bh, 046h, 006h, 005h, 06fh ; 0x1a52
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h ; 0x1a60 | st3@ (34,0x043f) park @0x1a66
        DB 05eh, 00ah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 08bh, 046h, 006h, 005h ; 0x1a6e
        DB 049h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x1a7c | st3@ (34,0x043f) park @0x1a83
        DB 08bh, 046h, 006h, 005h, 06fh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x1a8a | st3@ (21,0x049a) park @0x1a95
        DB 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 049h, 000h, 0ffh, 076h, 008h, 050h ; 0x1a98
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h ; 0x1aa6 | st3@ (21,0x049a) park @0x1aa7
        DB 09dh, 000h, 001h, 0ffh, 076h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x1ab4
        DB 04bh, 0feh, 083h, 0c4h, 006h, 0b8h, 001h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x1ac2 | st2@ (57,0x26f0) park @0x1acf
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h, 09ah, 0ffh, 0ffh ; 0x1ad0 | st3@ (1,0x4106) park @0x1adc
        DB 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1ade
        DB 00eh, 0e8h, 024h, 0fdh, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h ; 0x1aec
        DB 083h, 07eh, 0fah, 000h, 075h, 00ch, 01eh, 068h, 0a4h, 028h, 09ah, 0ffh, 0ffh, 000h ; 0x1afa | st3@ (29,0x1a6d) park @0x1b05
        DB 000h, 083h, 0c4h, 004h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh ; 0x1b08
        DB 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 089h ; 0x1b16 | st3@ (11,0x0bca) park @0x1b1c
        DB 046h, 0f8h, 08bh, 046h, 0f8h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x1b24 | st2@ (57,0x26f0) park @0x1b31
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh ; 0x1b32 | st3@ (1,0x4106) park @0x1b3e
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 083h, 0bfh, 09ah, 000h, 001h, 074h, 04dh, 06ah ; 0x1b40
        DB 001h, 08bh, 046h, 006h, 005h, 028h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x1b4e | st3@ (36,0x0638) park @0x1b5a
        DB 000h, 000h, 083h, 0c4h, 006h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 03ah ; 0x1b5c
        DB 089h, 046h, 0fch, 089h, 056h, 0fah, 06ah, 001h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h ; 0x1b6a
        DB 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h ; 0x1b78
        DB 0c4h, 006h, 0c4h, 05eh, 0fah, 026h, 0c6h, 047h, 00eh, 000h, 0c4h, 05eh, 006h, 026h ; 0x1b86
        DB 0c7h, 087h, 09ah, 000h, 001h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x1b94
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h, 09ah, 0ffh ; 0x1ba2 | st3@ (1,0x4106) park @0x1baf; st2@ (57,0x26f0) park @0x1ba2
        DB 0ffh, 000h, 000h, 056h, 01eh, 068h, 0ceh, 028h, 08bh, 046h, 006h, 005h, 06fh, 000h ; 0x1bb0
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01eh, 068h ; 0x1bbe | st3@ (34,0x043f) park @0x1bc3
        DB 0cfh, 028h, 08bh, 046h, 006h, 005h, 049h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x1bcc | st3@ (34,0x043f) park @0x1bd9
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1bda
        DB 00eh, 0e8h, 000h, 0f0h, 083h, 0c4h, 006h, 033h, 0f6h, 0ebh, 03fh, 066h, 00fh, 0bfh ; 0x1be8
        DB 0c6h, 066h, 089h, 046h, 0f6h, 066h, 0ffh, 076h, 0f6h, 08bh, 046h, 006h, 005h, 018h ; 0x1bf6
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h ; 0x1c04 | st3@ (24,0x0ec1) park @0x1c0a
        DB 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 0bfh, 095h, 000h ; 0x1c12
        DB 000h, 074h, 00eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1c20 | st3@ (11,0x1ea4) park @0x1c2a
        DB 083h, 0c4h, 004h, 046h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 006h, 066h, 026h, 03bh ; 0x1c2e
        DB 047h, 01ch, 072h, 0b3h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 00bh ; 0x1c3c
        DB 000h, 083h, 0c4h, 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1c4a

SEG37C  ENDS
        END
