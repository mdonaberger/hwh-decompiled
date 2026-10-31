; O14_1A67.ASM - MAIN16.DLL ord-14 cell [0x1a67,0x1c48) (481 B of 7953; seg 14 gid 0x1068, fn [0x1a67,0x1b17) + fn [0x1b17,0x1bef) + fn [0x1bef,0x1c48) - BYTE at the odd seam).
; Segment md5 54c773c0c859156a9d09401837326f38. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 14: st2 x4, st2+add x1, st3 x9; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG14C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1a67 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG14C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG14C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h, 09ah ; 0x1a67 | st2@ (57,0x07b6) park @0x1a68
        DB 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ddh, 019h, 09ah, 0ffh, 0ffh, 000h ; 0x1a75 | st3@ (55,0x0000) park @0x1a80; st2@ (14,0x19ba) park @0x1a7a; st3@ (1,0x4106) park @0x1a75
        DB 000h, 066h, 0c7h, 046h, 0d8h, 000h, 000h, 000h, 000h, 0ebh, 061h, 0c4h, 05eh, 006h ; 0x1a83
        DB 026h, 0c4h, 05fh, 008h, 08bh, 046h, 0d8h, 0c1h, 0e0h, 002h, 003h, 0d8h, 026h, 08bh ; 0x1a91
        DB 047h, 002h, 026h, 08bh, 017h, 089h, 046h, 0fch, 089h, 056h, 0fah, 066h, 083h, 07eh ; 0x1a9f
        DB 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh ; 0x1aad | st3@ (55,0x030b) park @0x1aba
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h ; 0x1abb
        DB 010h, 000h, 0c7h, 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x1ac9
        DB 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h ; 0x1ad7
        DB 046h, 0e8h, 006h, 000h, 0ebh, 000h, 066h, 0ffh, 046h, 0d8h, 0c4h, 05eh, 006h, 066h ; 0x1ae5
        DB 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 0d8h, 077h, 091h, 0c4h, 05eh, 006h, 066h ; 0x1af3
        DB 026h, 0c7h, 047h, 004h, 000h, 000h, 000h, 000h, 08bh, 046h, 0dch, 036h, 0a3h, 014h ; 0x1b01
        DB 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x1b0f | st2@ (57,0x07b6) park @0x1b18
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 066h ; 0x1b1d | st3@ (1,0x4106) park @0x1b25
        DB 08bh, 046h, 00ah, 066h, 03bh, 046h, 006h, 00fh, 084h, 0abh, 000h, 0c4h, 05eh, 00ah ; 0x1b2b
        DB 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 00ch, 076h ; 0x1b39
        DB 041h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 006h, 066h, 026h ; 0x1b47
        DB 089h, 047h, 00ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h ; 0x1b55
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 08bh, 047h ; 0x1b63 | st3@ (1,0x3f8a) park @0x1b64
        DB 00ch, 0c1h, 0e0h, 002h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 0c4h ; 0x1b71 | st3@ (1,0x4080) park @0x1b77
        DB 05eh, 006h, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h, 0c4h, 05eh, 00ah, 066h ; 0x1b7f
        DB 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 004h, 066h, 0c7h ; 0x1b8d
        DB 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 030h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh ; 0x1b9b
        DB 008h, 08bh, 046h, 0fah, 0c1h, 0e0h, 002h, 003h, 0d8h, 026h, 08bh, 047h, 002h, 026h ; 0x1ba9
        DB 08bh, 017h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 08bh, 076h, 0fah, 0c1h, 0e6h ; 0x1bb7
        DB 002h, 003h, 0deh, 026h, 089h, 047h, 002h, 026h, 089h, 017h, 066h, 0ffh, 046h, 0fah ; 0x1bc5
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 0fah, 077h, 0c2h ; 0x1bd3
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1be1
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1bef | st3@ (1,0x4106) park @0x1bfc; st2@ (57,0x07b6) park @0x1bf0
        DB 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h ; 0x1bfd
        DB 083h, 07eh, 006h, 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h ; 0x1c0b | st2@ (14,0x12ef) park @0x1c18
        DB 000h, 026h, 0c7h, 007h, 0f7h, 012h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1c19
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh ; 0x1c27 | st3@ (5,0x07e8) park @0x1c28
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x1c35 | st3@ (1,0x3f8a) park @0x1c3c
        DB 05eh, 01fh, 05dh, 04dh, 0cbh                    ; 0x1c43

SEG14C  ENDS
        END
