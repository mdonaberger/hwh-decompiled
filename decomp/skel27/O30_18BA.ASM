; O30_18BA.ASM - MAIN16.DLL ord-30 cell [0x18ba,0x1a4b) (401 B of 7351; seg 30 gid 0x10e8, fn [0x18ba,0x1950) + fn [0x198c,0x1a0f) + run [0x1950,0x198c) + tail run [0x1a0f,0x1a4b)).
; Segment md5 573da7af315231748d5fd070225afaed. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 26: st2 x4, st3 x16, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG30C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG30C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x18ba even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG30C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG30C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah ; 0x18ba | st2@ (57,0x2106) park @0x18bb
        DB 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x18c8 | st3@ (55,0x0000) park @0x18d3; st5@ (30,0x189c) park @0x18d0; st2@ (30,0x1872) park @0x18cd; st3@ (1,0x4106) park @0x18c8
        DB 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh ; 0x18d6
        DB 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c7h, 046h, 0dch ; 0x18e4 | st3@ (34,0x0fa8) park @0x18e8
        DB 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0eeh, 050h, 09ah ; 0x18f2
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1900 | st3@ (34,0x1486) park @0x1900
        DB 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h ; 0x190e | st3@ (34,0x0fa8) park @0x1910
        DB 006h, 0c7h, 046h, 0dch, 016h, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh ; 0x191c
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h ; 0x192a | st3@ (34,0x0f3c) park @0x192c
        DB 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h ; 0x1938
        DB 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h ; 0x1946 | st3@ (4,0x2908) park @0x1950
        DB 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h ; 0x1954 | st3@ (4,0x294a) park @0x195a
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h ; 0x1962 | st3@ (4,0x294a) park @0x1968
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h ; 0x1970
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh ; 0x197e | st5@ (30,0x1968) park @0x198a; st5@ (30,0x1950) park @0x1982
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah ; 0x198c | st2@ (57,0x2106) park @0x198d
        DB 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x199a | st3@ (55,0x0000) park @0x19a5; st5@ (30,0x1976) park @0x19a2; st2@ (30,0x1872) park @0x199f; st3@ (1,0x4106) park @0x199a
        DB 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h ; 0x19a8
        DB 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x19b6 | st3@ (34,0x0e42) park @0x19c0
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h ; 0x19c4
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh ; 0x19d2
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x19e0 | st3@ (34,0x0f3c) park @0x19eb
        DB 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h ; 0x19ee
        DB 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h ; 0x19fc
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h ; 0x1a0a | st3@ (4,0x2908) park @0x1a0f
        DB 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1a18 | st3@ (4,0x294a) park @0x1a19
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1a26 | st3@ (4,0x294a) park @0x1a27
        DB 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x1a34 | st5@ (30,0x1a0f) park @0x1a41
        DB 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh ; 0x1a42 | st5@ (30,0x1a27) park @0x1a49

SEG30C  ENDS
        END
