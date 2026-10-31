; O47_1C97.ASM - MAIN16.DLL ord-47 cell [0x1c97,0x1e55) (446 B of 8698; seg 47 gid 0x1170, fn [0x1c97,0x1d36) + fn [0x1d5a,0x1e31) + run [0x1d36,0x1d5a) + tail run [0x1e31,0x1e55) - BYTE at the odd seam).
; Segment md5 8446d580863f8479a3a6f84490b25b5d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 14: st2 x3, st3 x8, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG47C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG47C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1c97 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG47C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG47C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h, 09ah ; 0x1c97 | st2@ (57,0x2c8c) park @0x1c98
        DB 0ffh, 0ffh, 000h, 000h, 0c6h, 046h, 0fdh, 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x1ca5 | st3@ (1,0x4106) park @0x1ca5
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 082h, 003h, 083h, 0c4h, 006h, 089h, 056h, 0fah ; 0x1cb3
        DB 089h, 046h, 0f8h, 066h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h ; 0x1cc1
        DB 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0f6h ; 0x1ccf | st3@ (42,0x1db5) park @0x1cd3
        DB 089h, 046h, 0f4h, 066h, 083h, 07eh, 0f8h, 000h, 074h, 03bh, 066h, 08bh, 046h, 0f8h ; 0x1cdd
        DB 066h, 089h, 046h, 0eeh, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh, 08bh, 046h, 0f4h, 005h ; 0x1ceb
        DB 054h, 000h, 0ffh, 076h, 0f6h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c1h, 0e0h ; 0x1cf9 | st3@ (5,0x0b5b) park @0x1d00
        DB 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 083h, 0f8h, 0ffh, 074h ; 0x1d07
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0f3h, 0ebh, 004h, 0c6h ; 0x1d15
        DB 046h, 0f3h, 000h, 08ah, 046h, 0f3h, 088h, 046h, 0fdh, 08ah, 046h, 0fdh, 08dh, 066h ; 0x1d23
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h ; 0x1d31 | st3@ (47,0x213e) park @0x1d36
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h ; 0x1d3f
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h ; 0x1d4d | st5@ (47,0x1d36) park @0x1d58
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 022h, 000h, 09ah, 0ffh ; 0x1d5b | st3@ (1,0x4106) park @0x1d68; st2@ (57,0x2c8c) park @0x1d5b
        DB 0ffh, 000h, 000h, 056h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x1d69 | st3@ (55,0x0000) park @0x1d74; st5@ (47,0x1d44) park @0x1d71; st2@ (47,0x0000) park @0x1d6e
        DB 000h, 033h, 0f6h, 0e9h, 09eh, 000h, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 01eh, 08ch ; 0x1d77
        DB 02ch, 003h, 0d8h, 026h, 08bh, 087h, 082h, 000h, 026h, 00bh, 087h, 084h, 000h, 074h ; 0x1d85
        DB 075h, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 01eh, 08ch, 02ch, 003h, 0d8h, 026h, 08bh ; 0x1d93
        DB 087h, 084h, 000h, 026h, 08bh, 097h, 082h, 000h, 089h, 046h, 0fch, 089h, 056h, 0fah ; 0x1da1
        DB 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x1daf
        DB 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h ; 0x1dbd | st3@ (55,0x030b) park @0x1dbf
        DB 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h ; 0x1dcb
        DB 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h ; 0x1dd9
        DB 0c4h, 006h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 0c6h, 0c1h, 0e0h, 002h ; 0x1de7
        DB 0c4h, 01eh, 08ch, 02ch, 003h, 0d8h, 026h, 0c7h, 087h, 084h, 000h, 000h, 000h, 026h ; 0x1df5
        DB 0c7h, 087h, 082h, 000h, 000h, 000h, 056h, 0ffh, 036h, 08eh, 02ch, 0ffh, 036h, 08ch ; 0x1e03
        DB 02ch, 090h, 00eh, 0e8h, 03eh, 000h, 083h, 0c4h, 006h, 046h, 083h, 0feh, 007h, 00fh ; 0x1e11
        DB 08ch, 05bh, 0ffh, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 05eh, 08dh, 066h, 0feh ; 0x1e1f
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h ; 0x1e2d | st3@ (47,0x213e) park @0x1e31
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h ; 0x1e3b
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x1e49 | st5@ (47,0x1e31) park @0x1e53

SEG47C  ENDS
        END
