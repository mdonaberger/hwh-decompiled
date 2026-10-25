; O14_0BC7.ASM - MAIN16.DLL ord-14 cell [0x0bc7,0x0dfc) (565 B of 7953; seg 14 gid 0x1068, fn [0x0c03,0x0c86) + fn [0x0c86,0x0d67) + fn [0x0d67,0x0dfc) + head run [0x0bc7,0x0c03) - BYTE at the odd seam).
; Segment md5 54c773c0c859156a9d09401837326f38. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 28: st2 x4, st2+add x2, st3 x19, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG14C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0bc7 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG14C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG14C

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0bc7 | st3@ (4,0x294a) park @0x0bd1; st3@ (4,0x2908) park @0x0bc7
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0bd5 | st3@ (4,0x294a) park @0x0bdf
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0be3
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x0bf1 | st5@ (14,0x0bc7) park @0x0bf9
        DB 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0bff | st2@ (57,0x07b6) park @0x0c04; st5@ (14,0x0bdf) park @0x0c01
        DB 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh ; 0x0c0d | st5@ (14,0x0bed) park @0x0c19; st2@ (14,0x0a2a) park @0x0c16; st3@ (1,0x4106) park @0x0c11
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh ; 0x0c1b | st3@ (55,0x0000) park @0x0c1c
        DB 076h, 00eh, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0c29 | st3@ (34,0x0e42) park @0x0c31
        DB 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0c37
        DB 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h ; 0x0c45
        DB 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h ; 0x0c53
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h ; 0x0c61 | st3@ (34,0x0f3c) park @0x0c62
        DB 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h ; 0x0c6f
        DB 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x0c7d | st2@ (57,0x07b6) park @0x0c87
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h ; 0x0c8b | st3@ (1,0x4106) park @0x0c93
        DB 07eh, 006h, 000h, 075h, 016h, 06ah, 060h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0c99 | st3@ (1,0x402a) park @0x0ca1
        DB 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 0a3h, 000h, 0ffh ; 0x0ca7
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h ; 0x0cb5 | st3@ (7,0x0ca8) park @0x0cbb
        DB 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0b1h, 013h, 066h ; 0x0cc3 | st2@ (14,0x13a9) park @0x0cc9
        DB 06ah, 00fh, 08bh, 046h, 006h, 005h, 030h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x0cd1 | st3@ (14,0x1802) park @0x0cde
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h, 06ah, 004h, 08bh, 046h, 006h, 005h, 040h ; 0x0cdf
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 066h ; 0x0ced | st3@ (14,0x1d5a) park @0x0cf3
        DB 06ah, 009h, 08bh, 046h, 006h, 005h, 050h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x0cfb | st3@ (15,0x036d) park @0x0d08
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 020h, 000h ; 0x0d09
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 022h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h ; 0x0d17
        DB 0c7h, 047h, 024h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 026h, 0ffh, 0ffh ; 0x0d25
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 028h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x0d33
        DB 047h, 02ah, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 02ch, 0ffh, 0ffh, 0c4h ; 0x0d41
        DB 05eh, 006h, 026h, 0c7h, 047h, 02eh, 0ffh, 0ffh, 066h, 036h, 0ffh, 006h, 010h, 000h ; 0x0d4f
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x0d5d | st2@ (57,0x07b6) park @0x0d68
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h ; 0x0d6b | st3@ (1,0x4106) park @0x0d74
        DB 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h ; 0x0d79
        DB 074h, 06eh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h ; 0x0d87 | st2@ (14,0x13a9) park @0x0d90
        DB 0b1h, 013h, 06ah, 002h, 08bh, 046h, 006h, 005h, 050h, 000h, 0ffh, 076h, 008h, 050h ; 0x0d95
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h ; 0x0da3 | st3@ (15,0x0235) park @0x0da4
        DB 040h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x0db1 | st3@ (14,0x1bef) park @0x0db8
        DB 06ah, 002h, 08bh, 046h, 006h, 005h, 030h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x0dbf | st3@ (14,0x1697) park @0x0dcc
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0dcd
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh ; 0x0ddb | st3@ (7,0x0d36) park @0x0ddc
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x0de9 | st3@ (1,0x3f8a) park @0x0df0
        DB 05eh, 01fh, 05dh, 04dh, 0cbh                    ; 0x0df7

SEG14C  ENDS
        END
