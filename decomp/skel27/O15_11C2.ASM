; O15_11C2.ASM - MAIN16.DLL ord-15 cell [0x11c2,0x14fe) (828 B of 8028; seg 15 gid 0x1070, fn [0x11c2,0x14fe)).
; Segment md5 aa1aa0490c03dab9228ec23dcaf7a99f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 9: st2 x1, st3 x8; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG15C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG15C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x11c2 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG15C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG15C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h, 09ah ; 0x11c2 | st2@ (57,0x07f4) park @0x11c3
        DB 0ffh, 0ffh, 000h, 000h, 056h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah ; 0x11d0 | st3@ (1,0x4106) park @0x11d0
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh ; 0x11de | st3@ (40,0x0cad) park @0x11de
        DB 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h ; 0x11ec | st3@ (12,0x11bc) park @0x11f2
        DB 056h, 0f8h, 089h, 046h, 0f6h, 08bh, 046h, 0fah, 005h, 019h, 000h, 0ffh, 076h, 0fch ; 0x11fa
        DB 050h, 06ah, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1208 | st3@ (7,0x04db) park @0x1212
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h ; 0x1216
        DB 026h, 089h, 047h, 016h, 033h, 0f6h, 0ebh, 03dh, 066h, 00fh, 0bfh, 0c6h, 066h, 089h ; 0x1224
        DB 046h, 0f2h, 066h, 0ffh, 076h, 0f2h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh ; 0x1232 | st3@ (24,0x0ec1) park @0x123f
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 08bh, 046h ; 0x1240
        DB 0eeh, 005h, 02ch, 000h, 0ffh, 076h, 0f0h, 050h, 06ah, 063h, 06ah, 003h, 0ffh, 076h ; 0x124e
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 046h, 0c4h ; 0x125c | st3@ (7,0x0461) park @0x1261
        DB 05eh, 006h, 026h, 039h, 077h, 016h, 07fh, 0bah, 0c4h, 05eh, 006h, 0b8h, 0ffh, 0ffh ; 0x126a
        DB 026h, 089h, 047h, 01ah, 0c4h, 05eh, 006h, 026h, 089h, 047h, 018h, 0c4h, 05eh, 006h ; 0x1278
        DB 0b8h, 0ffh, 0ffh, 026h, 089h, 047h, 01eh, 0c4h, 05eh, 006h, 026h, 089h, 047h, 01ch ; 0x1286
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 020h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x1294
        DB 047h, 022h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 024h, 0ffh, 0ffh, 0ffh ; 0x12a2
        DB 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah ; 0x12b0 | st3@ (12,0x0b95) park @0x12b6
        DB 0c0h, 075h, 01ah, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h ; 0x12be
        DB 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh ; 0x12cc
        DB 002h, 033h, 0c0h, 00ah, 0c0h, 074h, 068h, 01eh, 068h, 0f4h, 007h, 06ah, 063h, 06ah ; 0x12da
        DB 003h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h, 0c4h, 01eh ; 0x12e8
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 024h, 004h, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h ; 0x12f6
        DB 08bh, 047h, 016h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 018h, 0c4h, 05eh, 006h, 026h ; 0x1304
        DB 0ffh, 047h, 016h, 01eh, 068h, 000h, 008h, 06ah, 063h, 06ah, 003h, 0c4h, 05eh, 006h ; 0x1312
        DB 026h, 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x1320
        DB 09fh, 024h, 004h, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 016h, 0c4h ; 0x132e
        DB 05eh, 006h, 026h, 089h, 047h, 01ah, 0c4h, 05eh, 006h, 026h, 0ffh, 047h, 016h, 0ffh ; 0x133c
        DB 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah ; 0x134a | st3@ (12,0x0b95) park @0x1350
        DB 0c0h, 074h, 01ah, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h ; 0x1358
        DB 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh ; 0x1366
        DB 002h, 033h, 0c0h, 00ah, 0c0h, 074h, 068h, 01eh, 068h, 00bh, 008h, 06ah, 063h, 06ah ; 0x1374
        DB 003h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h, 0c4h, 01eh ; 0x1382
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 024h, 004h, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h ; 0x1390
        DB 08bh, 047h, 016h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 01ch, 0c4h, 05eh, 006h, 026h ; 0x139e
        DB 0ffh, 047h, 016h, 01eh, 068h, 016h, 008h, 06ah, 063h, 06ah, 003h, 0c4h, 05eh, 006h ; 0x13ac
        DB 026h, 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x13ba
        DB 09fh, 024h, 004h, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 016h, 0c4h ; 0x13c8
        DB 05eh, 006h, 026h, 089h, 047h, 01eh, 0c4h, 05eh, 006h, 026h, 0ffh, 047h, 016h, 0c4h ; 0x13d6
        DB 05eh, 0fah, 026h, 080h, 07fh, 03dh, 000h, 074h, 01ah, 0c4h, 05eh, 0fah, 026h, 083h ; 0x13e4
        DB 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h ; 0x13f2
        DB 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 01ah, 0c4h ; 0x1400
        DB 05eh, 0fah, 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h ; 0x140e
        DB 033h, 0c0h, 00ah, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah ; 0x141c
        DB 0c0h, 074h, 034h, 01eh, 068h, 020h, 008h, 06ah, 063h, 06ah, 003h, 0c4h, 05eh, 006h ; 0x142a
        DB 026h, 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x1438
        DB 09fh, 024h, 004h, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 016h, 0c4h ; 0x1446
        DB 05eh, 006h, 026h, 089h, 047h, 020h, 0c4h, 05eh, 006h, 026h, 0ffh, 047h, 016h, 0c4h ; 0x1454
        DB 05eh, 0fah, 026h, 080h, 07fh, 03dh, 000h, 074h, 01ah, 0c4h, 05eh, 0fah, 026h, 083h ; 0x1462
        DB 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h ; 0x1470
        DB 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 074h, 034h, 01eh ; 0x147e
        DB 068h, 02fh, 008h, 06ah, 063h, 06ah, 003h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h ; 0x148c
        DB 026h, 0ffh, 077h, 012h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 024h, 004h, 083h ; 0x149a
        DB 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 016h, 0c4h, 05eh, 006h, 026h, 089h ; 0x14a8
        DB 047h, 022h, 0c4h, 05eh, 006h, 026h, 0ffh, 047h, 016h, 01eh, 068h, 040h, 008h, 06ah ; 0x14b6
        DB 063h, 06ah, 003h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h ; 0x14c4
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 024h, 004h, 083h, 0c4h, 00ch, 0c4h, 05eh ; 0x14d2
        DB 006h, 026h, 08bh, 047h, 016h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 024h, 0c4h, 05eh ; 0x14e0
        DB 006h, 026h, 0ffh, 047h, 016h, 0b8h, 001h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x14ee
        DB 04dh, 0cbh                                      ; 0x14fc

SEG15C  ENDS
        END
