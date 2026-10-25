; O37_10BD.ASM - MAIN16.DLL ord-37 cell [0x10bd,0x131d) (608 B of 8463; seg 37 gid 0x1120, fn [0x10bd,0x1120) + fn [0x1120,0x1137) + fn [0x1137,0x1194) + fn [0x1194,0x11f1) + fn [0x11f1,0x1254) + fn [0x1254,0x12bd) + fn [0x12bd,0x131d) - BYTE at the odd seam).
; Segment md5 6adcd4586f0a2a24b5253ec25410c987. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 26: st2 x7, st3 x19; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG37C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG37C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x10bd ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG37C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG37C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h, 09ah ; 0x10bd | st2@ (57,0x26f0) park @0x10be
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x10cb | st3@ (1,0x4106) park @0x10cb
        DB 076h, 006h, 090h, 00eh, 0e8h, 034h, 007h, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h ; 0x10d9
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 00ch, 01eh, 068h, 09ah, 027h, 09ah ; 0x10e7
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh ; 0x10f5 | st3@ (29,0x1a6d) park @0x10f5
        DB 076h, 00eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1103 | st3@ (11,0x0d78) park @0x110c
        DB 0c4h, 00ah, 089h, 046h, 0f8h, 08bh, 046h, 0f8h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1111
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x111f | st2@ (57,0x26f0) park @0x1121
        DB 0ffh, 0ffh, 000h, 000h, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x112d | st2@ (57,0x26f0) park @0x1138; st3@ (1,0x4106) park @0x112d
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x113b | st3@ (1,0x4106) park @0x1145
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x1149
        DB 0e8h, 0bah, 006h, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h ; 0x1157
        DB 07eh, 0fah, 000h, 075h, 00ch, 01eh, 068h, 0c4h, 027h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1165 | st3@ (29,0x1a6d) park @0x116f
        DB 083h, 0c4h, 004h, 0ffh, 076h, 00eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh ; 0x1173 | st3@ (11,0x161d) park @0x1180
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 089h, 046h, 0f8h, 08bh, 046h, 0f8h, 08dh, 066h ; 0x1181
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x118f | st2@ (57,0x26f0) park @0x1195
        DB 0d8h, 0b8h, 006h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x119d | st3@ (1,0x4106) park @0x11a2
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 05dh, 006h, 083h, 0c4h ; 0x11ab
        DB 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 00ch ; 0x11b9
        DB 01eh, 068h, 0f2h, 027h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ffh, 076h ; 0x11c7 | st3@ (29,0x1a6d) park @0x11cc
        DB 00eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x11d5 | st3@ (11,0x15c0) park @0x11dd
        DB 006h, 089h, 046h, 0f8h, 08bh, 046h, 0f8h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x11e3
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h, 09ah ; 0x11f1 | st2@ (57,0x26f0) park @0x11f2
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x11ff | st3@ (1,0x4106) park @0x11ff
        DB 076h, 006h, 090h, 00eh, 0e8h, 000h, 006h, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h ; 0x120d
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 00ch, 01eh, 068h, 020h, 028h, 09ah ; 0x121b
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh ; 0x1229 | st3@ (29,0x1a6d) park @0x1229
        DB 076h, 00eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1237 | st3@ (11,0x121b) park @0x1240
        DB 0c4h, 00ah, 089h, 046h, 0f8h, 08bh, 046h, 0f8h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1245
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x1253 | st2@ (57,0x26f0) park @0x1255
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x1261 | st3@ (1,0x4106) park @0x1262
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 09dh, 005h, 083h, 0c4h, 008h, 089h, 056h, 0fch ; 0x126f
        DB 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 00ch, 01eh, 068h, 04eh, 028h ; 0x127d
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ffh, 076h, 016h, 0ffh, 076h, 014h ; 0x128b | st3@ (29,0x1a6d) park @0x128c
        DB 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x1299
        DB 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00eh, 089h, 046h, 0f8h, 08bh, 046h ; 0x12a7 | st3@ (11,0x13db) park @0x12a9
        DB 0f8h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x12b5 | st2@ (57,0x26f0) park @0x12be
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h ; 0x12c3 | st3@ (1,0x4106) park @0x12cb
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 034h ; 0x12d1
        DB 005h, 083h, 0c4h, 008h, 089h, 056h, 0fah, 089h, 046h, 0f8h, 066h, 083h, 07eh, 0f8h ; 0x12df
        DB 000h, 075h, 00ch, 01eh, 068h, 079h, 028h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x12ed | st3@ (29,0x1a6d) park @0x12f5
        DB 004h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 09ah ; 0x12fb
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 046h, 0fch, 08bh, 046h, 0fch, 08dh ; 0x1309 | st3@ (11,0x14f3) park @0x1309
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh              ; 0x1317

SEG37C  ENDS
        END
