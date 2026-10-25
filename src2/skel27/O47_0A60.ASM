; O47_0A60.ASM - MAIN16.DLL ord-47 cell [0x0a60,0x0d16) (694 B of 8698; seg 47 gid 0x1170, fn [0x0a60,0x0a91) + fn [0x0a91,0x0b6c) + fn [0x0b88,0x0d16) + run [0x0b6c,0x0b88)).
; Segment md5 8446d580863f8479a3a6f84490b25b5d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 28: st2 x4, st3 x22, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG47C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG47C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0a60 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG47C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG47C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x0a60 | st3@ (1,0x4106) park @0x0a6d; st2@ (57,0x2c8c) park @0x0a61
        DB 0ffh, 000h, 000h, 08bh, 046h, 00ah, 03dh, 001h, 000h, 074h, 002h, 0ebh, 002h, 0ebh ; 0x0a6e
        DB 010h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 079h, 003h, 083h, 0c4h ; 0x0a7c
        DB 004h, 0ebh, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x0a8a | st2@ (57,0x2c8c) park @0x0a92
        DB 01eh, 08eh, 0d8h, 0b8h, 008h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 06ah, 000h ; 0x0a98 | st3@ (1,0x4106) park @0x0a9f
        DB 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0aa6 | st3@ (42,0x1db5) park @0x0aaf
        DB 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh, 036h, 052h, 04fh, 0ffh, 036h ; 0x0ab4
        DB 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0f8h, 089h ; 0x0ac2 | st3@ (40,0x0cad) park @0x0ac5
        DB 046h, 0f6h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 036h, 006h, 083h ; 0x0ad0
        DB 0c4h, 004h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h ; 0x0ade | st3@ (40,0x0cff) park @0x0ae9
        DB 000h, 083h, 0c4h, 004h, 03bh, 056h, 0fch, 075h, 015h, 03bh, 046h, 0fah, 075h, 010h ; 0x0aec
        DB 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0afa | st3@ (43,0x0994) park @0x0b03
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 02fh, 000h, 075h, 027h, 0ffh, 076h ; 0x0b08
        DB 0f8h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ch, 08bh, 046h, 006h ; 0x0b16
        DB 005h, 01ch, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h ; 0x0b24
        DB 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00eh, 0c4h, 05eh, 006h, 026h, 080h ; 0x0b32 | st3@ (42,0x2023) park @0x0b34
        DB 07fh, 02fh, 000h, 074h, 020h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 038h, 0c4h ; 0x0b40
        DB 05eh, 006h, 066h, 026h, 0ffh, 077h, 034h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h ; 0x0b4e
        DB 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0b5c | st3@ (42,0x3b9d) park @0x0b5e
        DB 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h ; 0x0b6a | st3@ (8,0x2197) park @0x0b6c
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x0b78
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 03ah ; 0x0b86 | st2@ (57,0x2c8c) park @0x0b89; st5@ (47,0x0b6c) park @0x0b86
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh ; 0x0b94 | st3@ (55,0x0000) park @0x0ba1; st5@ (47,0x0b7a) park @0x0b9e; st2@ (47,0x0000) park @0x0b9b; st3@ (1,0x4106) park @0x0b96
        DB 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 016h, 08dh, 046h, 0eeh, 050h, 09ah ; 0x0ba2
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x0bb0 | st3@ (18,0x0315) park @0x0bb0
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 06ah, 000h, 0ffh ; 0x0bbe | st3@ (48,0x1d80) park @0x0bc1
        DB 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0bcc | st3@ (42,0x1db5) park @0x0bd4
        DB 008h, 089h, 056h, 0ceh, 089h, 046h, 0cch, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 014h ; 0x0bda
        DB 03dh, 001h, 000h, 074h, 003h, 0e9h, 007h, 001h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h ; 0x0be8
        DB 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 03bh, 056h, 0ceh, 075h ; 0x0bf6 | st3@ (40,0x0cff) park @0x0bf9
        DB 00dh, 03bh, 046h, 0cch, 075h, 008h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 02fh, 000h ; 0x0c04
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 02fh, 000h, 075h, 019h, 016h, 08dh, 046h, 0eeh ; 0x0c12
        DB 050h, 0ffh, 036h, 006h, 021h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah ; 0x0c20
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 02fh ; 0x0c2e | st3@ (42,0x1e81) park @0x0c2e
        DB 000h, 00fh, 084h, 098h, 000h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah ; 0x0c3c
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 03bh, 056h, 0ceh, 075h, 00dh, 03bh, 046h ; 0x0c4a | st3@ (40,0x0cff) park @0x0c4a
        DB 0cch, 075h, 008h, 066h, 06ah, 000h, 066h, 06ah, 000h, 0ebh, 066h, 08bh, 046h, 006h ; 0x0c58
        DB 005h, 038h, 000h, 0ffh, 076h, 008h, 050h, 08bh, 046h, 006h, 005h, 034h, 000h, 0ffh ; 0x0c66
        DB 076h, 008h, 050h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh ; 0x0c74 | st3@ (42,0x3be5) park @0x0c80
        DB 000h, 000h, 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0c4h, 050h, 016h, 08dh, 046h, 0c8h ; 0x0c82
        DB 050h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0c90 | st3@ (42,0x3be5) park @0x0c9a
        DB 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0c4h, 050h, 066h, 06ah, 012h, 066h, 0ffh, 076h ; 0x0c9e
        DB 0c8h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0cac | st3@ (42,0x3c46) park @0x0cb6
        DB 083h, 0c4h, 010h, 066h, 0ffh, 046h, 0c4h, 066h, 0ffh, 076h, 0c4h, 066h, 0ffh, 076h ; 0x0cba
        DB 0c4h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0cc8 | st3@ (42,0x3b9d) park @0x0cd2
        DB 083h, 0c4h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0a3h, 003h ; 0x0cd6
        DB 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 024h, 000h ; 0x0ce4
        DB 083h, 0c4h, 004h, 0ebh, 002h, 0ebh, 000h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h ; 0x0cf2
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h ; 0x0d00 | st3@ (18,0x0039) park @0x0d01
        DB 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh  ; 0x0d0e

SEG47C  ENDS
        END
