; O51_10C2.ASM - MAIN16.DLL ord-51 cell [0x10c2,0x1360) (670 B of 8014; seg 51 gid 0x1190, fn [0x10c2,0x10e7) + fn [0x1126,0x114d) + fn [0x114d,0x11c2) + fn [0x11c2,0x1215) + fn [0x1215,0x1281) + fn [0x12ca,0x1360) + run [0x10e7,0x1126) + run [0x1281,0x12ca)).
; Segment md5 77bea988b5c883a046c51464f2bf1f22. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 26: st2 x7, st3 x15, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and 5 import records, ALL PARKED RAW
; (G2 debt ledger; zero EMITTED import fixups -- the [KERNEL, USER, WIN87EM]
; modref census is untouched by construction; census reconciled vs
; segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG51C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG51C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x10c2 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG51C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG51C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah ; 0x10c2 | st2@ (57,0x3660) park @0x10c3
        DB 0ffh, 0ffh, 000h, 000h, 066h, 08bh, 046h, 006h, 066h, 0bbh, 014h, 000h, 000h, 000h ; 0x10d0 | st3@ (1,0x4106) park @0x10d0
        DB 066h, 099h, 066h, 0f7h, 0fbh, 08bh, 0cah, 08bh, 0d9h, 0c1h, 0e3h, 003h, 066h, 08bh ; 0x10de
        DB 087h, 074h, 036h, 066h, 00fh, 0afh, 046h, 006h, 08bh, 0d9h, 0c1h, 0e3h, 003h, 066h ; 0x10ec
        DB 099h, 066h, 0f7h, 0bfh, 078h, 036h, 066h, 089h, 046h, 0fah, 066h, 081h, 066h, 0fah ; 0x10fa
        DB 0ffh, 0ffh, 000h, 000h, 066h, 00fh, 0b7h, 046h, 00ah, 066h, 0c1h, 0e0h, 010h, 066h ; 0x1108
        DB 009h, 046h, 0fah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh ; 0x1116
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1124 | st2@ (57,0x3660) park @0x1127
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 08bh, 056h, 006h, 033h, 0c0h, 08bh, 05eh, 00ah, 08bh ; 0x1132 | st3@ (1,0x4106) park @0x1133
        DB 04eh, 008h, 083h, 0e3h, 000h, 00bh, 0c1h, 00bh, 0d3h, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x1140
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh ; 0x114e | st3@ (1,0x4106) park @0x115b; st2@ (57,0x3660) park @0x114e
        DB 0ffh, 000h, 000h, 056h, 033h, 0c9h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah ; 0x115c
        DB 0ebh, 03eh, 066h, 08bh, 046h, 0fah, 066h, 0bbh, 01ah, 000h, 000h, 000h, 066h, 033h ; 0x116a
        DB 0d2h, 066h, 0f7h, 0f3h, 08bh, 0f2h, 066h, 08bh, 046h, 0fah, 066h, 0bbh, 01ah, 000h ; 0x1178
        DB 000h, 000h, 066h, 033h, 0d2h, 066h, 0f7h, 0f3h, 066h, 089h, 046h, 0fah, 08ah, 084h ; 0x1186
        DB 014h, 037h, 0c4h, 05eh, 006h, 026h, 088h, 007h, 041h, 0ffh, 046h, 006h, 0c4h, 05eh ; 0x1194
        DB 006h, 026h, 0c6h, 007h, 020h, 0ffh, 046h, 006h, 066h, 083h, 07eh, 0fah, 000h, 075h ; 0x11a2
        DB 0bbh, 0c4h, 05eh, 006h, 026h, 0c6h, 007h, 000h, 08bh, 0c1h, 05eh, 08dh, 066h, 0feh ; 0x11b0
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x11be | st2@ (57,0x3660) park @0x11c3
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08ah, 046h, 006h, 098h, 08bh, 0d8h ; 0x11cc | st3@ (1,0x4106) park @0x11cf
        DB 0f6h, 087h, 0c5h, 048h, 008h, 074h, 010h, 08ah, 046h, 006h, 098h, 050h, 09ah, 0ffh ; 0x11da | st3@ (1,0x3212) park @0x11e7
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 088h, 046h, 006h, 033h, 0f6h, 0ebh, 00ch, 08ah ; 0x11e8
        DB 084h, 014h, 037h, 03ah, 046h, 006h, 075h, 002h, 0ebh, 006h, 046h, 083h, 0feh, 01ah ; 0x11f6
        DB 07ch, 0efh, 083h, 0feh, 01ah, 07ch, 003h, 0beh, 0ffh, 0ffh, 08bh, 0c6h, 05eh, 01fh ; 0x1204
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x1212 | st2@ (57,0x3660) park @0x1216
        DB 008h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 066h, 0c7h, 046h, 0fah, 000h, 000h ; 0x1220 | st3@ (1,0x4106) park @0x1223
        DB 000h, 000h, 066h, 0c7h, 046h, 0f6h, 001h, 000h, 000h, 000h, 0ebh, 030h, 0c4h, 05eh ; 0x122e
        DB 006h, 026h, 08ah, 007h, 050h, 00eh, 0e8h, 07dh, 0ffh, 083h, 0c4h, 002h, 08bh, 0f0h ; 0x123c
        DB 00bh, 0f6h, 07ch, 019h, 066h, 00fh, 0bfh, 0c6h, 066h, 00fh, 0afh, 046h, 0f6h, 066h ; 0x124a
        DB 001h, 046h, 0fah, 066h, 08bh, 046h, 0f6h, 066h, 06bh, 0c0h, 01ah, 066h, 089h, 046h ; 0x1258
        DB 0f6h, 0ffh, 046h, 006h, 0c4h, 05eh, 006h, 026h, 080h, 03fh, 000h, 075h, 0c7h, 08bh ; 0x1266
        DB 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 000h ; 0x1274
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1282 | st3@ (4,0x2908) park @0x1282
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1290 | st3@ (4,0x294a) park @0x1290
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x129e | st3@ (4,0x294a) park @0x129e
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x12ac | st5@ (51,0x1282) park @0x12b8
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h ; 0x12ba | st5@ (51,0x1290) park @0x12c0
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh ; 0x12c8 | st2@ (57,0x3784) park @0x12cb; st5@ (51,0x129e) park @0x12c8
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh ; 0x12d6 | st3@ (55,0x0000) park @0x12e3; st5@ (51,0x12ac) park @0x12e0; st2@ (51,0x1282) park @0x12dd; st3@ (1,0x4106) park @0x12d8
        DB 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x12e4
        DB 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c7h ; 0x12f2 | st3@ (34,0x0fa8) park @0x12f8
        DB 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0eeh ; 0x1300
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h ; 0x130e | st3@ (34,0x1486) park @0x1310
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 056h, 008h ; 0x131c | st3@ (34,0x0fa8) park @0x1320
        DB 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh ; 0x132a
        DB 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch ; 0x1338 | st3@ (34,0x0f3c) park @0x133c
        DB 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h ; 0x1346
        DB 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1354

SEG51C  ENDS
        END
