; O14_1C48.ASM - MAIN16.DLL ord-14 cell [0x1c48,0x1e5d) (533 B of 7953; seg 14 gid 0x1068, fn [0x1c48,0x1c6f) + fn [0x1c6f,0x1ca2) + fn [0x1ca2,0x1cd5) + fn [0x1cd5,0x1d02) + fn [0x1d02,0x1d5a) + fn [0x1d5a,0x1db6) + fn [0x1db6,0x1ddf) + fn [0x1ddf,0x1e08) + fn [0x1e08,0x1e2e) + fn [0x1e2e,0x1e5d)).
; Segment md5 54c773c0c859156a9d09401837326f38. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 34: st2 x10, st2+add x2, st3 x22; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG14C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1c48 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG14C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG14C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1c48 | st3@ (1,0x4106) park @0x1c55; st2@ (57,0x07b6) park @0x1c49
        DB 0ffh, 000h, 000h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x1c56
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x1c64 | st3@ (5,0x0aa1) park @0x1c64; st2@ (57,0x07b6) park @0x1c70
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh, 000h ; 0x1c72 | st3@ (1,0x4106) park @0x1c7d
        DB 000h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0ffh ; 0x1c80
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh ; 0x1c8e | st3@ (24,0x0ec1) park @0x1c94
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x1c9c | st2@ (57,0x07b6) park @0x1ca3
        DB 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 08bh, 046h, 00ah ; 0x1caa | st3@ (1,0x4106) park @0x1cb0
        DB 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1cb8
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1cc6 | st3@ (24,0x0f0e) park @0x1cc7
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x1cd4 | st2@ (57,0x07b6) park @0x1cd6
        DB 0ffh, 0ffh, 000h, 000h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x1ce2 | st3@ (1,0x4106) park @0x1ce2
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch ; 0x1cf0 | st3@ (5,0x09c9) park @0x1cf7
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1cfe | st2@ (57,0x07b6) park @0x1d03
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 014h ; 0x1d0c | st3@ (1,0x4106) park @0x1d0f
        DB 06ah, 010h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h ; 0x1d1a | st3@ (1,0x402a) park @0x1d1d
        DB 046h, 006h, 00bh, 0c2h, 074h, 01ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x1d28 | st3@ (5,0x06cc) park @0x1d35
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h ; 0x1d36 | st2@ (14,0x12ef) park @0x1d43
        DB 000h, 026h, 0c7h, 007h, 0f7h, 012h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h ; 0x1d44
        DB 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x1d52 | st2@ (57,0x07b6) park @0x1d5b
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h, 07eh ; 0x1d60 | st3@ (1,0x4106) park @0x1d67
        DB 006h, 000h, 075h, 014h, 06ah, 010h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h ; 0x1d6e | st3@ (1,0x402a) park @0x1d75
        DB 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 020h, 066h, 0ffh, 076h, 00ah ; 0x1d7c
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x1d8a | st3@ (5,0x075a) park @0x1d91
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0f7h, 012h ; 0x1d98 | st2@ (14,0x12ef) park @0x1d9f
        DB 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh ; 0x1da6
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1db4 | st2@ (57,0x07b6) park @0x1db7
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x1dc2 | st3@ (1,0x4106) park @0x1dc3
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh ; 0x1dd0 | st3@ (5,0x0841) park @0x1dd4
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x1dde | st2@ (57,0x07b6) park @0x1de0
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x1dec | st3@ (1,0x4106) park @0x1dec
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x1dfa | st3@ (5,0x090e) park @0x1dfd
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1e08 | st3@ (1,0x4106) park @0x1e15; st2@ (57,0x07b6) park @0x1e09
        DB 0ffh, 000h, 000h, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x1e16 | st3@ (5,0x0aa1) park @0x1e23
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x1e24 | st2@ (57,0x07b6) park @0x1e2f
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h ; 0x1e32 | st3@ (1,0x4106) park @0x1e3b
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 048h, 066h, 050h, 0ffh, 076h, 008h ; 0x1e40
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh ; 0x1e4e | st3@ (5,0x0aa1) park @0x1e52
        DB 0cbh                                            ; 0x1e5c

SEG14C  ENDS
        END
