; O15_1E33.ASM - MAIN16.DLL ord-15 cell [0x1e33,0x1f5c) (297 B of 8028; seg 15 gid 0x1070, fn [0x1e33,0x1f1a) + fn [0x1f1a,0x1f5c) - BYTE at the odd seam, segment total 8028 even).
; Segment md5 aa1aa0490c03dab9228ec23dcaf7a99f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 15: st2 x3, st2+add x2, st3 x9, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG15C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG15C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1e33 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG15C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG15C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 022h, 000h, 09ah ; 0x1e33 | st2@ (57,0x0846) park @0x1e34
        DB 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 057h, 01dh, 09ah, 0ffh, 0ffh, 000h ; 0x1e41 | st3@ (55,0x0000) park @0x1e4c; st2@ (15,0x1d34) park @0x1e46; st3@ (1,0x4106) park @0x1e41
        DB 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 00ch, 09ah, 0ffh, 0ffh, 000h ; 0x1e4f | st3@ (1,0x402a) park @0x1e5a
        DB 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h ; 0x1e5d
        DB 093h, 000h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x1e6b | st3@ (51,0x00be) park @0x1e78
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h ; 0x1e79 | st2@ (15,0x1cc9) park @0x1e86
        DB 000h, 026h, 0c7h, 007h, 0d1h, 01ch, 08bh, 046h, 00ah, 0c1h, 0e0h, 003h, 005h, 004h ; 0x1e87
        DB 000h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h ; 0x1e95 | st3@ (1,0x4080) park @0x1e98
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 02ch, 0c7h, 046h, 0e8h, 00eh, 000h ; 0x1ea3
        DB 068h, 000h, 000h, 068h, 0ffh, 0ffh, 068h, 015h, 002h, 066h, 00fh, 0b7h, 046h, 00ah ; 0x1eb1 | st5@ (16,0x0ce0) park @0x1eb5; st2@ (16,0x0ce0) park @0x1eb2
        DB 066h, 050h, 06ah, 008h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h ; 0x1ebf | st3@ (1,0x3cc8) park @0x1eca
        DB 000h, 083h, 0c4h, 010h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 006h, 08bh, 056h, 0fch ; 0x1ecd
        DB 08bh, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h ; 0x1edb
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 008h, 000h, 075h, 00ch, 01eh, 068h, 046h ; 0x1ee9
        DB 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 066h, 036h, 0ffh, 006h, 010h ; 0x1ef7 | st3@ (29,0x1a6d) park @0x1ef9
        DB 000h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h ; 0x1f05
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x1f13 | st2@ (57,0x0846) park @0x1f1b
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 066h ; 0x1f21 | st3@ (1,0x4106) park @0x1f27
        DB 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 00ah, 077h, 00ch, 01eh, 068h, 055h, 008h ; 0x1f2f
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 08bh, 057h ; 0x1f3d | st3@ (29,0x1a6d) park @0x1f3e
        DB 00ah, 026h, 08bh, 047h, 008h, 08bh, 05eh, 00ah, 0c1h, 0e3h, 003h, 003h, 0c3h, 01fh ; 0x1f4b
        DB 05dh, 04dh, 0cbh                                ; 0x1f59

SEG15C  ENDS
        END
