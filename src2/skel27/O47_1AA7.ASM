; O47_1AA7.ASM - MAIN16.DLL ord-47 cell [0x1aa7,0x1c97) (496 B of 8698; seg 47 gid 0x1170, fn [0x1aa7,0x1b03) + fn [0x1b03,0x1bd5) + fn [0x1bd5,0x1bfa) + fn [0x1bfa,0x1c36) + fn [0x1c36,0x1c5b) + fn [0x1c5b,0x1c97) - BYTE at the odd seam).
; Segment md5 8446d580863f8479a3a6f84490b25b5d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 27: st2 x10, st3 x13, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG47C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG47C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1aa7 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG47C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG47C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1aa7 | st3@ (1,0x4106) park @0x1ab4; st2@ (57,0x2c8c) park @0x1aa8
        DB 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 08ah, 046h, 00ah, 026h, 088h, 047h, 02fh, 066h ; 0x1ab5
        DB 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah ; 0x1ac3
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 050h, 052h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x1ad1 | st3@ (42,0x1db5) park @0x1ad1
        DB 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x1adf | st3@ (40,0x0cff) park @0x1ae6
        DB 05bh, 03bh, 0dah, 05ah, 075h, 00ch, 03bh, 0d0h, 075h, 008h, 0c4h, 05eh, 006h, 026h ; 0x1aed
        DB 0c6h, 047h, 02fh, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x1afb | st2@ (57,0x2c8c) park @0x1b04
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh ; 0x1b09 | st3@ (1,0x4106) park @0x1b11
        DB 076h, 00ah, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 018h, 005h ; 0x1b17
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h ; 0x1b25
        DB 00fh, 084h, 096h, 000h, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h ; 0x1b33
        DB 026h, 0ffh, 0b7h, 084h, 000h, 026h, 0ffh, 0b7h, 082h, 000h, 09ah, 0ffh, 0ffh, 000h ; 0x1b41 | st3@ (13,0x05f0) park @0x1b4c
        DB 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 03fh, 080h, 07eh, 00ch, 000h, 074h, 037h ; 0x1b4f
        DB 06ah, 000h, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0ffh ; 0x1b5d
        DB 0b7h, 084h, 000h, 026h, 0ffh, 0b7h, 082h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1b6b | st3@ (13,0x0563) park @0x1b74
        DB 0c4h, 006h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x1b79
        DB 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ebh ; 0x1b87 | st3@ (43,0x071a) park @0x1b8d
        DB 037h, 06ah, 001h, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h ; 0x1b95
        DB 0ffh, 0b7h, 084h, 000h, 026h, 0ffh, 0b7h, 082h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1ba3 | st3@ (13,0x0563) park @0x1bad
        DB 083h, 0c4h, 006h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x1bb1
        DB 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x1bbf | st3@ (43,0x07bc) park @0x1bc6
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x1bcd | st2@ (57,0x2c8c) park @0x1bd6
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 036h, 08eh ; 0x1bdb | st3@ (1,0x4106) park @0x1be2
        DB 02ch, 0ffh, 036h, 08ch, 02ch, 090h, 00eh, 0e8h, 007h, 000h, 083h, 0c4h, 004h, 01fh ; 0x1be9
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x1bf7 | st2@ (57,0x2c8c) park @0x1bfb
        DB 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 068h, 0ffh ; 0x1c05 | st2@ (47,0x0000) park @0x1c12; st5@ (47,0x1d5a) park @0x1c0f; st2@ (47,0x0000) park @0x1c0c; st3@ (1,0x4106) park @0x1c07
        DB 0ffh, 068h, 0ffh, 0ffh, 06ah, 007h, 06ah, 000h, 08bh, 046h, 006h, 005h, 018h, 000h ; 0x1c13 | st5@ (47,0x2101) park @0x1c15
        DB 0ffh, 076h, 008h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 026h, 0f7h ; 0x1c21
        DB 083h, 0c4h, 014h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x1c2f | st2@ (57,0x2c8c) park @0x1c37
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 036h, 08eh, 02ch ; 0x1c3d | st3@ (1,0x4106) park @0x1c43
        DB 0ffh, 036h, 08ch, 02ch, 090h, 00eh, 0e8h, 007h, 000h, 083h, 0c4h, 004h, 01fh, 05dh ; 0x1c4b
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1c59 | st2@ (57,0x2c8c) park @0x1c5c
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh ; 0x1c67 | st2@ (47,0x0000) park @0x1c73; st5@ (47,0x1d5a) park @0x1c70; st2@ (47,0x0000) park @0x1c6d; st3@ (1,0x4106) park @0x1c68
        DB 068h, 0ffh, 0ffh, 06ah, 007h, 06ah, 001h, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh ; 0x1c75 | st5@ (47,0x2101) park @0x1c76
        DB 076h, 008h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c5h, 0f6h, 083h ; 0x1c83
        DB 0c4h, 014h, 01fh, 05dh, 04dh, 0cbh              ; 0x1c91

SEG47C  ENDS
        END
