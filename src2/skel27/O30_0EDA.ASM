; O30_0EDA.ASM - MAIN16.DLL ord-30 cell [0x0eda,0x10eb) (529 B of 7351; seg 30 gid 0x10e8, fn [0x0f96,0x102c) + fn [0x1068,0x10eb) + head run [0x0eda,0x0f96) + run [0x102c,0x1068)).
; Segment md5 573da7af315231748d5fd070225afaed. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 52: st2 x4, st3 x41, st5 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG30C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG30C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0eda even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG30C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG30C

; MINTS T1Ledger16 (readout 021): @Op30_0eda$qnv - the seg-30 0x0eda additive (cell start) home
; (zero image bytes: one PUBLIC + one LABEL line, the O8_0000
; cell-start mint precedent).
        PUBLIC  @Op30_0eda$qnv
@Op30_0eda$qnv  LABEL   BYTE

        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x0eda | st3@ (2,0x1d86) park @0x0ee6; st3@ (30,0x087c) park @0x0ee2; st3@ (8,0x1f11) park @0x0eda
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0ee8 | st3@ (2,0x1793) park @0x0ef2; st3@ (2,0x17d2) park @0x0eee; st3@ (51,0x1e72) park @0x0eea
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x0ef6 | st3@ (2,0x1902) park @0x0f02; st3@ (30,0x0db1) park @0x0efe; st3@ (2,0x18d8) park @0x0efa; st3@ (2,0x17f2) park @0x0ef6
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0f04 | st3@ (30,0x0908) park @0x0f0e; st3@ (2,0x1954) park @0x0f0a; st3@ (2,0x1919) park @0x0f06
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x0f12 | st3@ (30,0x0c99) park @0x0f1e; st3@ (51,0x1784) park @0x0f1a; st3@ (21,0x19ce) park @0x0f16; st3@ (2,0x1b92) park @0x0f12
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0f20 | st3@ (9,0x0a26) park @0x0f2a; st3@ (51,0x1849) park @0x0f26; st3@ (30,0x0c52) park @0x0f22
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 018h, 000h ; 0x0f2e | st3@ (30,0x0a1e) park @0x0f36; st3@ (30,0x0b4c) park @0x0f32; st3@ (9,0x0c1a) park @0x0f2e
        DB 05ch, 000h, 0ffh, 0ffh, 000h, 000h, 08bh, 0dch, 036h, 083h, 047h, 004h, 0e8h, 0eah ; 0x0f3c | st3@ (30,0x0f42) park @0x0f3e
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h ; 0x0f4a | st3@ (30,0x087c) park @0x0f4a; st3@ (4,0x2908) park @0x0f4e
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h ; 0x0f58 | st3@ (4,0x294a) park @0x0f5c
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h ; 0x0f66 | st3@ (4,0x294a) park @0x0f6a
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h ; 0x0f74
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h ; 0x0f82 | st5@ (30,0x0f5c) park @0x0f8c; st5@ (30,0x0f4e) park @0x0f84
        DB 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x0f90 | st2@ (57,0x20e0) park @0x0f97; st5@ (30,0x0f6a) park @0x0f94
        DB 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh ; 0x0f9e | st2@ (30,0x0f4e) park @0x0fa9; st3@ (1,0x4106) park @0x0fa4
        DB 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h ; 0x0fac | st3@ (55,0x0000) park @0x0faf; st5@ (30,0x0f78) park @0x0fac
        DB 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0fba | st3@ (34,0x0fa8) park @0x0fc4
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x0fc8
        DB 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h ; 0x0fd6 | st3@ (34,0x1486) park @0x0fdc
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0fe4 | st3@ (34,0x0fa8) park @0x0fec
        DB 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h, 052h, 050h ; 0x0ff2
        DB 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1000 | st3@ (34,0x0f3c) park @0x1008
        DB 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h ; 0x100e
        DB 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh ; 0x101c
        DB 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x102a | st3@ (4,0x294a) park @0x1036; st3@ (4,0x2908) park @0x102c
        DB 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x1038 | st3@ (4,0x294a) park @0x1044
        DB 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1046
        DB 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h ; 0x1054 | st5@ (30,0x102c) park @0x105e
        DB 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x1062 | st2@ (57,0x20e0) park @0x1069; st5@ (30,0x1044) park @0x1066
        DB 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh ; 0x1070 | st2@ (30,0x0f4e) park @0x107b; st3@ (1,0x4106) park @0x1076
        DB 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h ; 0x107e | st3@ (55,0x0000) park @0x1081; st5@ (30,0x1052) park @0x107e
        DB 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh ; 0x108c
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h ; 0x109a | st3@ (34,0x0e42) park @0x109c
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh ; 0x10a8
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h ; 0x10b6
        DB 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h ; 0x10c4 | st3@ (34,0x0f3c) park @0x10c7
        DB 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h ; 0x10d2
        DB 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x10e0

SEG30C  ENDS
        END
