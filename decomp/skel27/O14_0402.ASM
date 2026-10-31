; O14_0402.ASM - MAIN16.DLL ord-14 cell [0x0402,0x05e7) (485 B of 7953; seg 14 gid 0x1068, fn [0x0402,0x0428) + fn [0x0428,0x0457) + fn [0x0457,0x0480) + fn [0x0480,0x04ad) + fn [0x04ad,0x04d6) + fn [0x04d6,0x050b) + fn [0x050c,0x0521) + fn [0x0522,0x0537) + fn [0x0538,0x054d) + fn [0x054e,0x0563) + fn [0x0564,0x0579) + fn [0x057a,0x058f) + fn [0x0590,0x05a5) + fn [0x05a6,0x05bb) + fn [0x05bc,0x05d1) + fn [0x05d2,0x05e7) + run [0x050b,0x050c) + run [0x0521,0x0522) + run [0x0537,0x0538) + run [0x054d,0x054e) + run [0x0563,0x0564) + run [0x0579,0x057a) + run [0x058f,0x0590) + run [0x05a5,0x05a6) + run [0x05bb,0x05bc) + run [0x05d1,0x05d2)).
; Segment md5 54c773c0c859156a9d09401837326f38. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 38: st2 x16, st3 x22; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG14C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0402 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG14C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG14C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x0402 | st3@ (1,0x4106) park @0x040f; st2@ (57,0x07b6) park @0x0403
        DB 0ffh, 000h, 000h, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x0410 | st3@ (5,0x0aa1) park @0x041d
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x041e | st2@ (57,0x07b6) park @0x0429
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h ; 0x042c | st3@ (1,0x4106) park @0x0435
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 048h, 066h, 050h, 0ffh, 076h, 008h ; 0x043a
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh ; 0x0448 | st3@ (5,0x0aa1) park @0x044c
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x0456 | st2@ (57,0x07b6) park @0x0458
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x0464 | st3@ (1,0x4106) park @0x0464
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x0472 | st3@ (5,0x0c72) park @0x0475
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x0480 | st3@ (1,0x4106) park @0x048d; st2@ (57,0x07b6) park @0x0481
        DB 0ffh, 000h, 000h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh ; 0x048e
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 01fh ; 0x049c | st3@ (5,0x0cd2) park @0x04a2
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x04aa | st2@ (57,0x07b6) park @0x04ae
        DB 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x04b8 | st3@ (1,0x4106) park @0x04ba
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh ; 0x04c6 | st3@ (5,0x0d30) park @0x04cb
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x04d4 | st2@ (57,0x07b6) park @0x04d7
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah ; 0x04e2 | st3@ (1,0x4106) park @0x04e4
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x04f0 | st3@ (5,0x0b5b) park @0x04fd
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 000h ; 0x04fe
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x050c | st3@ (1,0x4106) park @0x0519; st2@ (57,0x087e) park @0x050d
        DB 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x051a | st2@ (57,0x1bae) park @0x0523
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 01fh, 05dh, 04dh ; 0x0528 | st3@ (1,0x4106) park @0x052f
        DB 0cbh, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0536 | st2@ (57,0x2106) park @0x0539
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 000h, 0b8h, 0ffh, 0ffh, 045h ; 0x0544 | st3@ (1,0x4106) park @0x0545; st2@ (57,0x2106) park @0x054f
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 01fh ; 0x0552 | st3@ (1,0x4106) park @0x055b
        DB 05dh, 04dh, 0cbh, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0560 | st2@ (57,0x28ee) park @0x0565
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 000h, 0b8h, 0ffh ; 0x056e | st3@ (1,0x4106) park @0x0571; st2@ (57,0x28ee) park @0x057b
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x057c | st3@ (1,0x4106) park @0x0587
        DB 000h, 01fh, 05dh, 04dh, 0cbh, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x058a | st2@ (57,0x2958) park @0x0591
        DB 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 000h ; 0x0598 | st3@ (1,0x4106) park @0x059d
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x05a6 | st3@ (1,0x4106) park @0x05b3; st2@ (57,0x2c14) park @0x05a7
        DB 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x05b4 | st2@ (57,0x2c88) park @0x05bd
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 01fh, 05dh, 04dh ; 0x05c2 | st3@ (1,0x4106) park @0x05c9
        DB 0cbh, 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x05d0 | st2@ (57,0x2c8c) park @0x05d3
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x05de | st3@ (1,0x4106) park @0x05df

SEG14C  ENDS
        END
