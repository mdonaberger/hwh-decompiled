; O37_0E42.ASM - MAIN16.DLL ord-37 cell [0x0e42,0x10bd) (635 B of 8463; seg 37 gid 0x1120, fn [0x0e42,0x0ea5) + fn [0x0ea5,0x0efa) + fn [0x0efa,0x0f22) + fn [0x0f22,0x0f8c) + fn [0x0f8c,0x1058) + fn [0x1058,0x10bd)).
; Segment md5 6adcd4586f0a2a24b5253ec25410c987. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 24: st2 x6, st3 x18; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG37C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG37C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0e42 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG37C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG37C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h, 09ah ; 0x0e42 | st2@ (57,0x26f0) park @0x0e43
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x0e50 | st3@ (1,0x4106) park @0x0e50
        DB 076h, 006h, 090h, 00eh, 0e8h, 0afh, 009h, 083h, 0c4h, 008h, 089h, 056h, 0fah, 089h ; 0x0e5e
        DB 046h, 0f8h, 066h, 083h, 07eh, 0f8h, 000h, 075h, 00ch, 01eh, 068h, 03fh, 027h, 09ah ; 0x0e6c
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh ; 0x0e7a | st3@ (29,0x1a6d) park @0x0e7a
        DB 076h, 00eh, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0e88 | st3@ (11,0x0eb8) park @0x0e91
        DB 0c4h, 00ah, 089h, 046h, 0fch, 08bh, 046h, 0fch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0e96
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x0ea4 | st2@ (57,0x26f0) park @0x0ea6
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 014h, 001h, 075h, 01dh ; 0x0eb2 | st3@ (1,0x4106) park @0x0eb2
        DB 06ah, 001h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x0ec0
        DB 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0ebh ; 0x0ece | st3@ (43,0x0362) park @0x0ed4
        DB 019h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah ; 0x0edc
        DB 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh ; 0x0eea | st3@ (40,0x1c09) park @0x0eef
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0ef8 | st2@ (57,0x26f0) park @0x0efb
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh ; 0x0f06 | st3@ (1,0x4106) park @0x0f07
        DB 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x0f14 | st3@ (40,0x0cad) park @0x0f17
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x0f22 | st3@ (1,0x4106) park @0x0f2f; st2@ (57,0x26f0) park @0x0f23
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 014h, 001h, 075h, 02ch, 0ffh ; 0x0f30
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 058h ; 0x0f3e
        DB 0ffh, 083h, 0c4h, 008h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh ; 0x0f4c
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 025h, 000h, 0ebh ; 0x0f5a
        DB 01ch, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h ; 0x0f68
        DB 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h ; 0x0f76 | st3@ (40,0x1bb0) park @0x0f81
        DB 000h, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x0f84 | st2@ (57,0x26f0) park @0x0f8d
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh ; 0x0f92 | st3@ (1,0x4106) park @0x0f9a
        DB 006h, 026h, 083h, 07fh, 014h, 001h, 00fh, 085h, 088h, 000h, 0ffh, 076h, 00ch, 0ffh ; 0x0fa0
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0b7h, 004h, 083h ; 0x0fae
        DB 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0fbc
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 055h, 005h, 083h, 0c4h, 008h ; 0x0fca
        DB 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 002h, 03bh ; 0x0fd8
        DB 046h, 0f8h, 07dh, 00ch, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 002h, 03bh, 046h, 0fch ; 0x0fe6
        DB 07fh, 01bh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x0ff4
        DB 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ebh ; 0x1002 | st3@ (43,0x071a) park @0x1008
        DB 01fh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h ; 0x1010
        DB 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h ; 0x101e | st3@ (43,0x03c4) park @0x1029
        DB 000h, 083h, 0c4h, 00ch, 0ebh, 01fh, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h ; 0x102c
        DB 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h ; 0x103a
        DB 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 08dh, 066h, 0feh, 01fh, 05dh ; 0x1048 | st3@ (40,0x1c34) park @0x104a
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x1056 | st2@ (57,0x26f0) park @0x1059
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x1064 | st3@ (1,0x4106) park @0x1066
        DB 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x1072 | st3@ (12,0x1217) park @0x1074
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 088h, 007h, 083h, 0c4h ; 0x1080
        DB 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 00ch ; 0x108e
        DB 01eh, 068h, 069h, 027h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ffh, 076h ; 0x109c | st3@ (29,0x1a6d) park @0x10a1
        DB 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08dh, 066h ; 0x10aa | st3@ (11,0x2248) park @0x10af
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                    ; 0x10b8

SEG37C  ENDS
        END
