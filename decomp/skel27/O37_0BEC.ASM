; O37_0BEC.ASM - MAIN16.DLL ord-37 cell [0x0bec,0x0e42) (598 B of 8463; seg 37 gid 0x1120, fn [0x0bec,0x0c34) + fn [0x0c34,0x0d84) + fn [0x0d84,0x0e42)).
; Segment md5 6adcd4586f0a2a24b5253ec25410c987. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 16: st2 x3, st3 x13; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG37C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG37C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0bec even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG37C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG37C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x0bec | st3@ (1,0x4106) park @0x0bf9; st2@ (57,0x26f0) park @0x0bed
        DB 0ffh, 000h, 000h, 080h, 07eh, 00ah, 000h, 074h, 02dh, 08bh, 046h, 006h, 005h, 049h ; 0x0bfa
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh ; 0x0c08 | st3@ (21,0x049a) park @0x0c0e
        DB 046h, 006h, 005h, 06fh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0c16 | st3@ (21,0x049a) park @0x0c20
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 09dh, 000h, 001h, 01fh, 05dh ; 0x0c24
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01ch ; 0x0c32 | st2@ (57,0x26f0) park @0x0c35
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h, 08bh, 07eh, 00ah, 08bh, 046h, 00ch ; 0x0c40 | st3@ (1,0x4106) park @0x0c42
        DB 089h, 046h, 0fch, 089h, 07eh, 0fah, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h ; 0x0c4e
        DB 028h, 089h, 046h, 0f8h, 089h, 056h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 00ch ; 0x0c5c
        DB 003h, 046h, 0fch, 050h, 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 00eh, 003h, 046h, 0fah ; 0x0c6a
        DB 050h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0c78 | st3@ (36,0x0691) park @0x0c80
        DB 008h, 08bh, 046h, 00ch, 089h, 046h, 0f4h, 089h, 07eh, 0f2h, 0ffh, 076h, 0f4h, 0ffh ; 0x0c86
        DB 076h, 0f2h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 044h, 026h, 0ffh, 077h, 042h, 0c4h ; 0x0c94
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 040h, 083h, 0c4h, 008h, 0ffh, 076h, 00ch, 057h ; 0x0ca2
        DB 08bh, 046h, 006h, 005h, 06fh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0cb0 | st3@ (34,0x0b3f) park @0x0cbb
        DB 000h, 083h, 0c4h, 008h, 0ffh, 076h, 00ch, 057h, 08bh, 046h, 006h, 005h, 049h, 000h ; 0x0cbe
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh ; 0x0ccc | st3@ (34,0x0b3f) park @0x0cd1
        DB 006h, 026h, 001h, 07fh, 010h, 0c4h, 05eh, 006h, 08bh, 046h, 00ch, 026h, 001h, 047h ; 0x0cda
        DB 012h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 012h, 089h, 046h, 0eah, 0c4h, 05eh, 006h ; 0x0ce8
        DB 026h, 08bh, 047h, 012h, 0c4h, 05eh, 006h, 026h, 003h, 047h, 00eh, 089h, 046h, 0eeh ; 0x0cf6
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 010h, 089h, 046h, 0ech, 0c4h, 05eh, 006h, 026h ; 0x0d04
        DB 08bh, 047h, 010h, 0c4h, 05eh, 006h, 026h, 003h, 047h, 00ch, 089h, 046h, 0f0h, 033h ; 0x0d12
        DB 0f6h, 0ebh, 04ah, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0e2h, 066h, 0ffh, 076h ; 0x0d20
        DB 0e2h, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x0d2e | st3@ (24,0x0ec1) park @0x0d3a
        DB 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0e8h, 089h, 046h, 0e6h, 0ffh, 076h, 00ch ; 0x0d3c
        DB 057h, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0d4a | st3@ (11,0x0aeb) park @0x0d52
        DB 008h, 016h, 08dh, 046h, 0eah, 050h, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h, 09ah, 0ffh ; 0x0d58 | st3@ (11,0x2567) park @0x0d65
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 046h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 006h ; 0x0d66
        DB 066h, 026h, 03bh, 047h, 01ch, 072h, 0a8h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0d74
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x0d82 | st2@ (57,0x26f0) park @0x0d85
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h, 08bh, 07eh, 00eh, 033h, 0f6h, 0ffh ; 0x0d90 | st3@ (1,0x4106) park @0x0d92
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h ; 0x0d9e
        DB 066h, 00ah, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 006h ; 0x0dac
        DB 066h, 026h, 08bh, 087h, 096h, 000h, 066h, 03bh, 046h, 0fah, 074h, 05bh, 0c4h, 05eh ; 0x0dba
        DB 006h, 066h, 026h, 083h, 0bfh, 096h, 000h, 000h, 074h, 021h, 0c4h, 05eh, 006h, 026h ; 0x0dc8
        DB 08ah, 087h, 095h, 000h, 050h, 057h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 098h, 000h ; 0x0dd6
        DB 026h, 0ffh, 0b7h, 096h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 003h ; 0x0de4 | st3@ (11,0x1127) park @0x0dea
        DB 0f0h, 066h, 083h, 07eh, 0fah, 000h, 074h, 01ah, 0c4h, 05eh, 006h, 026h, 08ah, 087h ; 0x0df2
        DB 095h, 000h, 050h, 057h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h ; 0x0e00 | st3@ (11,0x0f68) park @0x0e0b
        DB 000h, 083h, 0c4h, 008h, 003h, 0f0h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0fah, 066h ; 0x0e0e
        DB 026h, 089h, 087h, 096h, 000h, 00bh, 0f6h, 075h, 012h, 057h, 0ffh, 076h, 008h, 0ffh ; 0x0e1c
        DB 076h, 006h, 090h, 00eh, 0e8h, 0deh, 00ah, 083h, 0c4h, 006h, 0beh, 001h, 000h, 08bh ; 0x0e2a
        DB 0c6h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0e38

SEG37C  ENDS
        END
