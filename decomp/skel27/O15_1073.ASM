; O15_1073.ASM - MAIN16.DLL ord-15 cell [0x1073,0x11c2) (335 B of 8028; seg 15 gid 0x1070, fn [0x1073,0x10f6) + fn [0x10f6,0x1169) + fn [0x1169,0x11c2) - BYTE at the odd seam).
; Segment md5 aa1aa0490c03dab9228ec23dcaf7a99f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 17: st2 x4, st2+add x2, st3 x10, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG15C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG15C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1073 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG15C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG15C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah ; 0x1073 | st2@ (57,0x07f4) park @0x1074
        DB 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x1081 | st3@ (55,0x0000) park @0x108c; st5@ (15,0x105d) park @0x1089; st2@ (15,0x0e9a) park @0x1086; st3@ (1,0x4106) park @0x1081
        DB 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh ; 0x108f
        DB 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh ; 0x109d | st3@ (34,0x0e42) park @0x10a1
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 028h ; 0x10ab
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh ; 0x10b9
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x10c7 | st3@ (34,0x0f3c) park @0x10d2
        DB 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h ; 0x10d5
        DB 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h ; 0x10e3
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x10f1 | st2@ (57,0x07f4) park @0x10f7
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h ; 0x10ff | st3@ (1,0x4106) park @0x1103
        DB 014h, 06ah, 026h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h ; 0x110d | st3@ (1,0x402a) park @0x1111
        DB 089h, 046h, 006h, 00bh, 0c2h, 074h, 037h, 06ah, 0ffh, 06ah, 002h, 06ah, 001h, 0ffh ; 0x111b
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1129 | st3@ (7,0x025c) park @0x1132
        DB 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h ; 0x1137 | st2@ (15,0x1665) park @0x1140
        DB 06dh, 016h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 006h, 094h, 001h, 0c4h, 05eh, 006h ; 0x1145
        DB 026h, 0c7h, 047h, 008h, 00dh, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h ; 0x1153
        DB 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x1161 | st2@ (57,0x07f4) park @0x116a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h ; 0x116f | st3@ (1,0x4106) park @0x1176
        DB 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 074h, 032h ; 0x117d
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 06dh, 016h ; 0x118b | st2@ (15,0x1665) park @0x1192
        DB 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1199 | st3@ (7,0x0303) park @0x11a2
        DB 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x11a7
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x11b5 | st3@ (1,0x3f8a) park @0x11b6

SEG15C  ENDS
        END
