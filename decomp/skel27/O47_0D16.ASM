; O47_0D16.ASM - MAIN16.DLL ord-47 cell [0x0d16,0x0f0b) (501 B of 8698; seg 47 gid 0x1170, fn [0x0d16,0x0e01) + fn [0x0e01,0x0f0b)).
; Segment md5 8446d580863f8479a3a6f84490b25b5d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 16: st2 x2, st3 x14; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG47C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG47C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0d16 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG47C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG47C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah ; 0x0d16 | st2@ (57,0x2c8c) park @0x0d17
        DB 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 04bh ; 0x0d24 | st3@ (1,0x4106) park @0x0d24
        DB 089h, 046h, 0fch, 089h, 056h, 0fah, 068h, 0b9h, 003h, 0c4h, 05eh, 0fah, 026h, 0ffh ; 0x0d32
        DB 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h ; 0x0d40
        DB 083h, 0c4h, 006h, 0c4h, 05eh, 0fah, 026h, 0c6h, 047h, 00eh, 000h, 06ah, 001h, 08bh ; 0x0d4e
        DB 046h, 006h, 005h, 05ah, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0d5c | st3@ (12,0x1a58) park @0x0d66
        DB 083h, 0c4h, 006h, 06ah, 001h, 08bh, 046h, 006h, 005h, 064h, 000h, 0ffh, 076h, 008h ; 0x0d6a
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 001h, 08bh, 046h, 006h ; 0x0d78 | st3@ (12,0x1a58) park @0x0d7a
        DB 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0d86 | st3@ (12,0x1a58) park @0x0d8e
        DB 006h, 06ah, 001h, 08bh, 046h, 006h, 005h, 078h, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x0d94
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 033h, 0f6h, 0ebh, 01fh, 06ah, 001h, 08bh ; 0x0da2 | st3@ (12,0x1a58) park @0x0da2
        DB 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0ffh, 0b7h, 0a0h, 000h ; 0x0db0
        DB 026h, 0ffh, 0b7h, 09eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 046h ; 0x0dbe | st3@ (13,0x0315) park @0x0dc4
        DB 083h, 0feh, 006h, 07ch, 0dch, 033h, 0f6h, 0ebh, 01fh, 06ah, 001h, 08bh, 0c6h, 0c1h ; 0x0dcc
        DB 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0ffh, 0b7h, 084h, 000h, 026h, 0ffh ; 0x0dda
        DB 0b7h, 082h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 046h, 083h, 0feh ; 0x0de8 | st3@ (13,0x0315) park @0x0dec
        DB 007h, 07ch, 0dch, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x0df6 | st2@ (57,0x2c8c) park @0x0e02
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh, 000h ; 0x0e04 | st3@ (1,0x4106) park @0x0e0f
        DB 000h, 056h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 04bh, 089h, 046h, 0fch ; 0x0e12
        DB 089h, 056h, 0fah, 06ah, 001h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh ; 0x0e20
        DB 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h ; 0x0e2e
        DB 05eh, 0fah, 026h, 0c6h, 047h, 00eh, 000h, 08bh, 046h, 006h, 005h, 05ah, 000h, 0ffh ; 0x0e3c
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h ; 0x0e4a | st3@ (12,0x1b29) park @0x0e4e
        DB 005h, 064h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0e58 | st3@ (12,0x1b29) park @0x0e60
        DB 004h, 08bh, 046h, 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x0e66 | st3@ (12,0x1b29) park @0x0e72
        DB 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 078h, 000h, 0ffh, 076h, 008h ; 0x0e74
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 033h, 0f6h, 0ebh, 033h, 08bh ; 0x0e82 | st3@ (12,0x1b29) park @0x0e84
        DB 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 08bh, 087h, 09eh, 000h ; 0x0e90
        DB 026h, 00bh, 087h, 0a0h, 000h, 074h, 01ch, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh ; 0x0e9e
        DB 006h, 003h, 0d8h, 026h, 0ffh, 0b7h, 0a0h, 000h, 026h, 0ffh, 0b7h, 09eh, 000h, 09ah ; 0x0eac
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 046h, 083h, 0feh, 006h, 07ch, 0c8h, 033h ; 0x0eba | st3@ (13,0x040f) park @0x0eba
        DB 0f6h, 0ebh, 033h, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h ; 0x0ec8
        DB 08bh, 087h, 082h, 000h, 026h, 00bh, 087h, 084h, 000h, 074h, 01ch, 08bh, 0c6h, 0c1h ; 0x0ed6
        DB 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0ffh, 0b7h, 084h, 000h, 026h, 0ffh ; 0x0ee4
        DB 0b7h, 082h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 046h, 083h, 0feh ; 0x0ef2 | st3@ (13,0x040f) park @0x0ef6
        DB 007h, 07ch, 0c8h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0f00

SEG47C  ENDS
        END
