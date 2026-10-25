; O47_0F0B.ASM - MAIN16.DLL ord-47 cell [0x0f0b,0x10ee) (483 B of 8698; seg 47 gid 0x1170, fn [0x0f0b,0x0f34) + fn [0x0f34,0x0f4b) + fn [0x0f4b,0x0f78) + fn [0x0f78,0x0f8f) + fn [0x0f8f,0x0fea) + fn [0x0ff6,0x1021) + fn [0x1021,0x105f) + fn [0x105f,0x1087) + fn [0x1087,0x10ee) + run [0x0fea,0x0ff6) - BYTE at the odd seam).
; Segment md5 8446d580863f8479a3a6f84490b25b5d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 25: st2 x9, st2+add x1, st3 x14, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG47C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG47C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0f0b ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG47C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG47C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x0f0b | st3@ (1,0x4106) park @0x0f18; st2@ (57,0x2c8c) park @0x0f0c
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 001h, 047h, 010h, 0c4h ; 0x0f19
        DB 05eh, 006h, 08bh, 046h, 00ch, 026h, 001h, 047h, 012h, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x0f27
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x0f35 | st3@ (1,0x4106) park @0x0f41; st2@ (57,0x2c8c) park @0x0f35
        DB 000h, 000h, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x0f43 | st2@ (57,0x2c8c) park @0x0f4c
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h ; 0x0f51 | st3@ (1,0x4106) park @0x0f58
        DB 026h, 083h, 07fh, 014h, 001h, 075h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah ; 0x0f5f
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x0f6d | st2@ (57,0x2c8c) park @0x0f79; st3@ (21,0x035f) park @0x0f6d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0f7b | st3@ (1,0x4106) park @0x0f85
        DB 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x0f89 | st2@ (57,0x2c8c) park @0x0f90
        DB 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h, 08bh, 07eh, 00ah ; 0x0f97 | st3@ (1,0x4106) park @0x0f9c
        DB 033h, 0f6h, 057h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h ; 0x0fa5
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0fb3 | st3@ (44,0x2a1c) park @0x0fb4
        DB 006h, 090h, 00eh, 0e8h, 098h, 000h, 083h, 0c4h, 008h, 003h, 0f0h, 057h, 0ffh, 076h ; 0x0fc1
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0dbh, 008h, 083h, 0c4h, 006h, 003h, 0f0h ; 0x0fcf
        DB 057h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0cah, 008h, 083h, 0c4h ; 0x0fdd
        DB 006h, 003h, 0f0h, 08bh, 0c6h, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x0feb | st2@ (57,0x2c8c) park @0x0ff7
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0ff9 | st3@ (1,0x4106) park @0x1003
        DB 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h ; 0x1007
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x1015 | st2@ (57,0x2c8c) park @0x1022; st3@ (50,0x1388) park @0x1016
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h, 09ah, 0ffh, 0ffh ; 0x1023 | st3@ (1,0x4106) park @0x102f
        DB 000h, 000h, 08bh, 046h, 00ah, 089h, 046h, 0fch, 0ffh, 076h, 0fch, 068h, 000h, 000h ; 0x1031 | st2@ (12,0x1dab) park @0x103d
        DB 068h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h ; 0x103f | st5@ (12,0x1dab) park @0x1040
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 02ch, 083h, 0c4h, 00ah, 08dh, 066h, 0feh ; 0x104d
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x105b | st2@ (57,0x2c8c) park @0x1060
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 008h, 0ffh ; 0x1069 | st3@ (1,0x4106) park @0x106c
        DB 076h, 006h, 00eh, 0e8h, 0a4h, 0ffh, 083h, 0c4h, 006h, 0b8h, 001h, 000h, 01fh, 05dh ; 0x1077
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x1085 | st2@ (57,0x2c8c) park @0x1088
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 018h, 000h ; 0x1093 | st3@ (1,0x4106) park @0x1095
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 066h, 06ah, 000h, 0c4h ; 0x10a1
        DB 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h ; 0x10af | st3@ (42,0x1db5) park @0x10ba
        DB 000h, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 01eh, 068h, 0c6h, 02ch ; 0x10bd
        DB 08bh, 046h, 006h, 005h, 01ch, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x10cb | st3@ (34,0x10a6) park @0x10d6
        DB 000h, 083h, 0c4h, 008h, 090h, 00eh, 0e8h, 078h, 00ch, 090h, 00eh, 0e8h, 068h, 004h ; 0x10d9
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh        ; 0x10e7

SEG47C  ENDS
        END
