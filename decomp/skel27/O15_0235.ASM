; O15_0235.ASM - MAIN16.DLL ord-15 cell [0x0235,0x0499) (612 B of 8028; seg 15 gid 0x1070, fn [0x0235,0x028e) + fn [0x028e,0x02b5) + fn [0x02b5,0x02e8) + fn [0x02e8,0x0315) + fn [0x0315,0x036d) + fn [0x036d,0x03c9) + fn [0x03c9,0x03f2) + fn [0x03f2,0x041b) + fn [0x041b,0x0441) + fn [0x0441,0x0470) + fn [0x0470,0x0499) - BYTE at the odd seam).
; Segment md5 aa1aa0490c03dab9228ec23dcaf7a99f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 39: st2 x11, st2+add x3, st3 x25; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG15C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG15C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0235 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG15C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG15C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x0235 | st3@ (1,0x4106) park @0x0242; st2@ (57,0x07b6) park @0x0236
        DB 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h ; 0x0243
        DB 083h, 07eh, 006h, 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h ; 0x0251 | st2@ (14,0x128d) park @0x025e
        DB 000h, 026h, 0c7h, 007h, 095h, 012h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x025f
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh ; 0x026d | st3@ (5,0x07e8) park @0x026e
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x027b | st3@ (1,0x3f8a) park @0x0282
        DB 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0289 | st2@ (57,0x07b6) park @0x028f
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x0297 | st3@ (1,0x4106) park @0x029b
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh ; 0x02a5 | st3@ (5,0x0aa1) park @0x02aa
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x02b3 | st2@ (57,0x07b6) park @0x02b6
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah ; 0x02c1 | st3@ (1,0x4106) park @0x02c3
        DB 066h, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h ; 0x02cf | st3@ (24,0x0f0e) park @0x02da
        DB 000h, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x02dd | st2@ (57,0x07b6) park @0x02e9
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x02eb | st3@ (1,0x4106) park @0x02f5
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x02f9
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh ; 0x0307 | st3@ (5,0x09c9) park @0x030a
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x0315 | st3@ (1,0x4106) park @0x0322; st2@ (57,0x07b6) park @0x0316
        DB 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h, 09ah, 0ffh ; 0x0323 | st3@ (1,0x402a) park @0x0330
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h ; 0x0331
        DB 074h, 01ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x033f | st3@ (5,0x06cc) park @0x0348
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h ; 0x034d | st2@ (14,0x128d) park @0x0356
        DB 095h, 012h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h ; 0x035b
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0369 | st2@ (57,0x07b6) park @0x036e
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 014h ; 0x0377 | st3@ (1,0x4106) park @0x037a
        DB 06ah, 010h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h ; 0x0385 | st3@ (1,0x402a) park @0x0388
        DB 046h, 006h, 00bh, 0c2h, 074h, 020h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x0393
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h ; 0x03a1 | st3@ (5,0x075a) park @0x03a4
        DB 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 095h, 012h, 066h, 036h, 0ffh, 006h ; 0x03af | st2@ (14,0x128d) park @0x03b2
        DB 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x03bd | st2@ (57,0x07b6) park @0x03ca
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x03cb | st3@ (1,0x4106) park @0x03d6
        DB 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x03d9
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x03e7 | st3@ (5,0x0841) park @0x03e7; st2@ (57,0x07b6) park @0x03f3
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x03f5 | st3@ (1,0x4106) park @0x03ff
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x0403 | st3@ (5,0x090e) park @0x0410
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x0411 | st2@ (57,0x07b6) park @0x041c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h ; 0x041f | st3@ (1,0x4106) park @0x0428
        DB 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x042d | st3@ (5,0x0aa1) park @0x0436
        DB 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x043b | st2@ (57,0x07b6) park @0x0442
        DB 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h ; 0x0449 | st3@ (1,0x4106) park @0x044e
        DB 08bh, 047h, 004h, 066h, 048h, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x0457
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x0465 | st3@ (5,0x0aa1) park @0x0465; st2@ (57,0x07b6) park @0x0471
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0473 | st3@ (1,0x4106) park @0x047d
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x0481 | st3@ (5,0x0c72) park @0x048e
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x048f

SEG15C  ENDS
        END
