; O30_09C2.ASM - MAIN16.DLL ord-30 cell [0x09c2,0x0c3a) (632 B of 7351; seg 30 gid 0x10e8, fn [0x0a1e,0x0af1) + fn [0x0b4c,0x0c3a) + head run [0x09c2,0x0a1e) + run [0x0af1,0x0b4c)).
; Segment md5 573da7af315231748d5fd070225afaed. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 37: st2 x4, st2+add x2, st3 x22, st5 x9; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG30C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG30C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x09c2 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG30C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG30C

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x09c2 | st3@ (4,0x2908) park @0x09cc; st3@ (4,0x2908) park @0x09c2
        DB 004h, 000h, 0deh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0ceh, 0ffh ; 0x09d0 | st3@ (4,0x2908) park @0x09d6
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h ; 0x09de | st3@ (4,0x294a) park @0x09e4
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h ; 0x09ec | st3@ (4,0x294a) park @0x09f2
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0b0h, 0ffh, 000h, 000h ; 0x09fa
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 00ch, 000h, 0ffh, 0ffh ; 0x0a08 | st5@ (30,0x09e4) park @0x0a14; st5@ (30,0x09c2) park @0x0a0c
        DB 00eh, 000h, 005h, 000h, 00ch, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x0a16 | st2@ (57,0x20b2) park @0x0a1f; st5@ (30,0x09f2) park @0x0a1c
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 04eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh ; 0x0a24 | st2@ (30,0x059c) park @0x0a31; st3@ (1,0x4106) park @0x0a2c
        DB 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0bch, 006h, 000h ; 0x0a32 | st3@ (55,0x0000) park @0x0a37; st5@ (30,0x0a00) park @0x0a34
        DB 08bh, 046h, 00ah, 005h, 02ch, 000h, 0ffh, 076h, 00ch, 050h, 016h, 01eh, 068h, 0b2h ; 0x0a40
        DB 020h, 016h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 044h, 005h, 019h, 000h, 026h, 0ffh ; 0x0a4e
        DB 077h, 046h, 050h, 08bh, 046h, 00ah, 005h, 01ch, 000h, 0ffh, 076h, 00ch, 050h, 016h ; 0x0a5c
        DB 08dh, 046h, 0eeh, 050h, 00eh, 0e8h, 072h, 0fbh, 083h, 0c4h, 00ch, 08dh, 046h, 0eeh ; 0x0a6a
        DB 050h, 016h, 08dh, 046h, 0deh, 050h, 00eh, 0e8h, 0f3h, 0fch, 083h, 0c4h, 00ch, 08dh ; 0x0a78
        DB 046h, 0deh, 050h, 016h, 08dh, 046h, 0ceh, 050h, 00eh, 0e8h, 052h, 0fbh, 083h, 0c4h ; 0x0a86
        DB 00ch, 06ah, 002h, 016h, 08dh, 046h, 0deh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0a94 | st3@ (34,0x0f3c) park @0x0a9d
        DB 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0aa2 | st3@ (34,0x0f3c) park @0x0aac
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0bch, 00eh, 000h, 016h, 08dh, 046h, 0ceh, 050h, 0ffh ; 0x0ab0
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh ; 0x0abe | st3@ (34,0x0fa8) park @0x0ac4
        DB 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0bch, 016h, 000h, 052h, 050h, 06ah, 002h ; 0x0acc
        DB 016h, 08dh, 046h, 0ceh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h ; 0x0ada | st3@ (34,0x0f3c) park @0x0ae0
        DB 046h, 0bch, 00eh, 000h, 083h, 046h, 0cah, 004h, 083h, 056h, 0cch, 000h, 08bh, 046h ; 0x0ae8
        DB 0b0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0af6
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0b04 | st3@ (4,0x2908) park @0x0b04
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0b12 | st3@ (4,0x294a) park @0x0b12
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0b20 | st3@ (4,0x294a) park @0x0b20
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0b2e | st5@ (30,0x0b04) park @0x0b3a
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h ; 0x0b3c | st5@ (30,0x0b12) park @0x0b42
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 0b2h ; 0x0b4a | st2@ (57,0x20b2) park @0x0b4d; st5@ (30,0x0b20) park @0x0b4a
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh ; 0x0b58 | st3@ (55,0x0000) park @0x0b65; st5@ (30,0x0b2e) park @0x0b62; st2@ (30,0x059c) park @0x0b5f; st3@ (1,0x4106) park @0x0b5a
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 048h, 0c4h, 05eh, 00ah, 026h ; 0x0b66
        DB 0ffh, 077h, 04ah, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 044h, 026h, 0ffh, 077h, 015h ; 0x0b74
        DB 06ah, 003h, 01eh, 068h, 0b9h, 020h, 016h, 08dh, 086h, 04ch, 0ffh, 050h, 09ah, 0ffh ; 0x0b82 | st3@ (1,0x2bdf) park @0x0b8f
        DB 0ffh, 000h, 000h, 083h, 0c4h, 010h, 089h, 046h, 0ceh, 083h, 07eh, 0ceh, 0ffh, 075h ; 0x0b90
        DB 032h, 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h ; 0x0b9e | st2@ (8,0x1bf3) park @0x0ba9
        DB 0ffh, 0ffh, 066h, 06ah, 000h, 016h, 08dh, 046h, 0cch, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0bac | st3@ (54,0x0f2e) park @0x0bb7; st5@ (8,0x1bf3) park @0x0bac
        DB 000h, 083h, 0c4h, 004h, 08dh, 046h, 0cch, 016h, 050h, 068h, 000h, 000h, 068h, 0bfh ; 0x0bba | st2@ (8,0x1bbf) park @0x0bc4
        DB 01bh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ah, 0c7h, 046h, 0dch, 006h, 000h ; 0x0bc8 | st3@ (55,0x18c9) park @0x0bca
        DB 016h, 08dh, 086h, 04ch, 0ffh, 050h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh ; 0x0bd6 | st3@ (34,0x0e42) park @0x0be2
        DB 000h, 000h, 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 016h, 08dh, 046h, 0eeh ; 0x0be4
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0bf2 | st3@ (34,0x0fa8) park @0x0bfa
        DB 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h, 052h, 050h ; 0x0c00
        DB 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0c0e | st3@ (34,0x0f3c) park @0x0c16
        DB 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h ; 0x0c1c
        DB 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0c2a
        DB 04dh, 0cbh                                      ; 0x0c38

SEG30C  ENDS
        END
