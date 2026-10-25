; O30_0C3A.ASM - MAIN16.DLL ord-30 cell [0x0c3a,0x0eda) (672 B of 7351; seg 30 gid 0x10e8, fn [0x0c3a,0x0c52) + fn [0x0c52,0x0c99) + fn [0x0c99,0x0db1) + fn [0x0db1,0x0dd6) + fn [0x0dd6,0x0eda)).
; Segment md5 573da7af315231748d5fd070225afaed. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 31: st2 x5, st2+add x4, st3 x21, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG30C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG30C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0c3a even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.
; MINTS 004-recw3b (fn=1, data=0, record-demand asserted):
;   @Op30_0c3a$qnv@0x0c3a


        .286

SEG30C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG30C

        PUBLIC  @Op30_0c3a$qnv

@Op30_0c3a$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x0c3a | st3@ (1,0x4106) park @0x0c47; st2@ (57,0x20b2) park @0x0c3b
        DB 0ffh, 000h, 000h, 0b8h, 002h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x0c48 | st2@ (57,0x20b2) park @0x0c53
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah ; 0x0c56 | st3@ (1,0x4106) park @0x0c5f
        DB 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 09ah, 0ffh ; 0x0c64 | st3@ (12,0x1236) park @0x0c71
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 046h, 006h, 005h, 048h, 000h, 0ffh, 076h ; 0x0c72
        DB 008h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 09ah ; 0x0c80
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x0c8e | st2@ (57,0x20b2) park @0x0c9a; st3@ (12,0x0b27) park @0x0c8e
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h, 09ah, 0ffh, 0ffh, 000h ; 0x0c9c | st3@ (1,0x4106) park @0x0ca7
        DB 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 09ah, 0ffh ; 0x0caa | st3@ (12,0x0b95) park @0x0cb7
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 012h, 0c4h, 05eh, 006h, 026h ; 0x0cb8
        DB 0c4h, 05fh, 044h, 066h, 026h, 08bh, 047h, 039h, 066h, 089h, 046h, 0fah, 0ebh, 07ah ; 0x0cc6
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 09ah, 0ffh, 0ffh ; 0x0cd4 | st3@ (12,0x11df) park @0x0ce0
        DB 000h, 000h, 083h, 0c4h, 004h, 03dh, 002h, 000h, 075h, 025h, 0c4h, 05eh, 006h, 066h ; 0x0ce2
        DB 026h, 08bh, 047h, 044h, 066h, 089h, 046h, 0f6h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x0cf0
        DB 0c4h, 01eh, 04ch, 04fh, 026h, 0ffh, 077h, 01eh, 026h, 0ffh, 077h, 01ch, 09ah, 0ffh ; 0x0cfe | st3@ (37,0x15dc) park @0x0d0b
        DB 0ffh, 000h, 000h, 0ebh, 023h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 044h, 066h ; 0x0d0c
        DB 089h, 046h, 0f2h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0c4h, 01eh, 04ch, 04fh, 026h ; 0x0d1a
        DB 0ffh, 077h, 01eh, 026h, 0ffh, 077h, 01ch, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c1h ; 0x0d28 | st3@ (37,0x165f) park @0x0d30
        DB 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 089h, 046h, 0fah ; 0x0d36
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 048h, 089h, 046h, 0fah, 08bh, 046h, 006h, 005h ; 0x0d44
        DB 048h, 000h, 0ffh, 076h, 008h, 050h, 016h, 08dh, 046h, 0fah, 050h, 0c4h, 05eh, 006h ; 0x0d52
        DB 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h ; 0x0d60
        DB 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 06ah, 001h, 0c4h, 05eh ; 0x0d6e | st3@ (44,0x2bba) park @0x0d71
        DB 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0d7c | st3@ (12,0x1236) park @0x0d86
        DB 083h, 0c4h, 006h, 08bh, 046h, 006h, 005h, 048h, 000h, 0ffh, 076h, 008h, 050h, 0c4h ; 0x0d8a
        DB 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 09ah, 0ffh, 0ffh, 000h ; 0x0d98 | st3@ (12,0x0b27) park @0x0da3
        DB 000h, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x0da6 | st2@ (57,0x20b2) park @0x0db2
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0db4 | st3@ (1,0x4106) park @0x0dbe
        DB 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0dc2 | st3@ (42,0x3502) park @0x0dcb
        DB 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x0dd0 | st2@ (57,0x20b2) park @0x0dd7
        DB 08eh, 0d8h, 0b8h, 00ch, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h ; 0x0dde | st3@ (1,0x4106) park @0x0de4
        DB 000h, 075h, 016h, 06ah, 04ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h ; 0x0dec | st3@ (1,0x402a) park @0x0df2
        DB 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 0c2h, 000h, 00eh, 0e8h, 031h ; 0x0dfa
        DB 0feh, 066h, 098h, 066h, 050h, 06ah, 003h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x0e08
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h ; 0x0e16 | st3@ (9,0x0ab8) park @0x0e16
        DB 000h, 000h, 026h, 0c7h, 007h, 0e2h, 00eh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah ; 0x0e24 | st2@ (30,0x0eda) park @0x0e24
        DB 000h, 000h, 026h, 0c7h, 047h, 018h, 03eh, 00fh, 0c4h, 05eh, 00ah, 066h, 026h, 08bh ; 0x0e32 | st2@ (30,0x0eda) park @0x0e32
        DB 047h, 008h, 066h, 089h, 046h, 0f4h, 08bh, 046h, 006h, 005h, 048h, 000h, 0ffh, 076h ; 0x0e40
        DB 008h, 050h, 08bh, 046h, 006h, 005h, 04ah, 000h, 0ffh, 076h, 008h, 050h, 016h, 08dh ; 0x0e4e
        DB 046h, 0f8h, 050h, 016h, 08dh, 046h, 0fah, 050h, 01eh, 068h, 0cfh, 020h, 0ffh, 076h ; 0x0e5c
        DB 0f6h, 0ffh, 076h, 0f4h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 018h, 089h, 046h ; 0x0e6a | st3@ (1,0x2c65) park @0x0e6f
        DB 0fch, 083h, 07eh, 0fch, 004h, 074h, 032h, 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h ; 0x0e78
        DB 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 016h, 08dh, 046h ; 0x0e86 | st5@ (8,0x1a05) park @0x0e8c; st2@ (8,0x1a05) park @0x0e89
        DB 0f2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08dh, 046h, 0f2h, 016h ; 0x0e94 | st3@ (54,0x0eeb) park @0x0e97
        DB 050h, 068h, 000h, 000h, 068h, 0d1h, 019h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0ea2 | st3@ (55,0x18c9) park @0x0eaa; st2@ (8,0x19d1) park @0x0ea4
        DB 01ah, 0ffh, 076h, 0f8h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 0c4h, 05eh ; 0x0eb0 | st3@ (12,0x0641) park @0x0eb5
        DB 006h, 026h, 089h, 057h, 046h, 026h, 089h, 047h, 044h, 066h, 036h, 0ffh, 006h, 010h ; 0x0ebe
        DB 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0ecc

SEG30C  ENDS
        END
