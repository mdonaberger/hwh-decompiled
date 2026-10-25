; O37_098C.ASM - MAIN16.DLL ord-37 cell [0x098c,0x0bec) (608 B of 8463; seg 37 gid 0x1120, fn [0x098c,0x0a16) + fn [0x0a16,0x0a9f) + fn [0x0a9f,0x0ac8) + fn [0x0ac8,0x0b79) + fn [0x0b79,0x0bec)).
; Segment md5 6adcd4586f0a2a24b5253ec25410c987. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 24: st2 x5, st3 x19; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG37C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG37C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x098c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG37C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG37C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x098c | st3@ (1,0x4106) park @0x0999; st2@ (57,0x26f0) park @0x098d
        DB 0ffh, 000h, 000h, 056h, 057h, 08bh, 07eh, 00ah, 033h, 0f6h, 057h, 0c4h, 05eh, 006h ; 0x099a
        DB 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x09a8 | st3@ (40,0x0c72) park @0x09b1
        DB 0c4h, 004h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0fbh, 0fdh ; 0x09b6
        DB 083h, 0c4h, 00ah, 003h, 0f0h, 057h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 008h, 005h ; 0x09c4
        DB 008h, 000h, 026h, 0ffh, 077h, 00ah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x09d2
        DB 0e8h, 0e2h, 0fch, 083h, 0c4h, 00ah, 003h, 0f0h, 057h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x09e0
        DB 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x09ee | st3@ (40,0x0cad) park @0x09f5
        DB 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 07bh, 003h, 083h ; 0x09fc
        DB 0c4h, 00ah, 003h, 0f0h, 08bh, 0c6h, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x0a0a | st2@ (57,0x26f0) park @0x0a17
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h, 09ah, 0ffh, 0ffh ; 0x0a18 | st3@ (1,0x4106) park @0x0a24
        DB 000h, 000h, 056h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 096h, 000h, 000h, 000h ; 0x0a26
        DB 000h, 000h, 033h, 0f6h, 0ebh, 033h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0f6h ; 0x0a34
        DB 066h, 0ffh, 076h, 0f6h, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h ; 0x0a42
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x0a50 | st3@ (24,0x0ec1) park @0x0a51
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x0a5e | st3@ (11,0x1dad) park @0x0a65
        DB 046h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 01ch, 072h ; 0x0a6c
        DB 0bfh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0aah, 010h, 083h, 0c4h ; 0x0a7a
        DB 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0a88 | st3@ (48,0x1d4a) park @0x0a90
        DB 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x0a96 | st2@ (57,0x26f0) park @0x0aa0
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h ; 0x0aa4 | st3@ (1,0x4106) park @0x0aac
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h ; 0x0ab2 | st3@ (48,0x1d29) park @0x0abd
        DB 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x0ac0 | st2@ (57,0x26f0) park @0x0ac9
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 080h ; 0x0ace | st3@ (1,0x4106) park @0x0ad6
        DB 07eh, 00ah, 000h, 074h, 038h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 09dh, 000h, 000h ; 0x0adc
        DB 075h, 02dh, 08bh, 046h, 006h, 005h, 049h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x0aea | st3@ (21,0x049a) park @0x0af7
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 006h, 005h, 06fh, 000h, 0ffh, 076h ; 0x0af8
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h ; 0x0b06 | st3@ (21,0x049a) park @0x0b09
        DB 0c6h, 087h, 09dh, 000h, 001h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh, 09ch, 000h, 000h ; 0x0b14
        DB 075h, 04dh, 033h, 0f6h, 0ebh, 029h, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0fah ; 0x0b22
        DB 066h, 0ffh, 076h, 0fah, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h ; 0x0b30
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0b3e | st3@ (11,0x1c91) park @0x0b49; st3@ (24,0x0ec1) park @0x0b3f
        DB 000h, 083h, 0c4h, 004h, 046h, 083h, 0feh, 017h, 07ch, 0d2h, 08bh, 046h, 006h, 005h ; 0x0b4c
        DB 03ah, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x0b5a | st3@ (12,0x1e34) park @0x0b61
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 09ch, 000h, 001h, 05eh, 08dh, 066h, 0feh, 01fh ; 0x0b68
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x0b76 | st2@ (57,0x26f0) park @0x0b7a
        DB 004h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 0c4h, 05eh, 006h, 026h, 080h, 0bfh ; 0x0b84 | st3@ (1,0x4106) park @0x0b87
        DB 09ch, 000h, 000h, 074h, 04dh, 033h, 0f6h, 0ebh, 029h, 066h, 00fh, 0bfh, 0c6h, 066h ; 0x0b92
        DB 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh ; 0x0ba0
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 09ah ; 0x0bae | st3@ (24,0x0ec1) park @0x0bb2
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 046h, 083h, 0feh, 017h, 07ch, 0d2h, 08bh ; 0x0bbc | st3@ (11,0x1d14) park @0x0bbc
        DB 046h, 006h, 005h, 03ah, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0bca | st3@ (12,0x1ea6) park @0x0bd4
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 09ch, 000h, 000h, 05eh, 08dh ; 0x0bd8
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh              ; 0x0be6

SEG37C  ENDS
        END
