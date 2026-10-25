; O48_10FF.ASM - MAIN16.DLL ord-48 cell [0x10ff,0x156c) (1133 B of 7666; seg 48 gid 0x1178, vt [0x10ff,0x1160) + trio-3 (fns 25-27+29) + fn28 dtor (0x77-class) + fn30 CHK stub + run [0x1512,0x156c)).
; SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 76: st2 x10, st2+add x2, st3 x47, st5 x17; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; alg3 WIN87EM sites ride shape-true 9b / 90 9b bytes; they become REAL records only
; via the BCC -f cutover kit (O48F3N.C / O48TW9N.C, hints only from BCC - the
; emission law; probe 20261023-1136 + the live 123-record chain).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG48C group slot in
; S27CUT-A/B.RSP between the ord-39 block (T7907AC) and T50TRIO; SEG27B.ASM's
; SEG48C stub byte retires (empty SEGDEF retained). BYTE SEGDEF (start 0x10ff ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-ord48, org run 20261023-1902, lane Ord48.

        .286

SEG48C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG48C

        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x10ff | st3@ (48,0x0e71) park @0x110b; st3@ (48,0x0e04) park @0x1107; st3@ (25,0x18e4) park @0x10ff
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 0ffh, 0ffh, 000h ; 0x110d | st3@ (48,0x1044) park @0x1113; st3@ (48,0x102f) park @0x110f; st3@ (4,0x2908) park @0x1118
        DB 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h ; 0x111b | st3@ (4,0x294a) park @0x1126
        DB 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h ; 0x1129 | st3@ (4,0x294a) park @0x1134
        DB 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1137
        DB 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h ; 0x1145 | st5@ (48,0x1118) park @0x114e
        DB 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h ; 0x1153 | st5@ (48,0x1134) park @0x115e; st5@ (48,0x1126) park @0x1156
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh ; 0x1161 | st3@ (1,0x4106) park @0x116e; st2@ (57,0x2cfa) park @0x1161
        DB 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x116f | st3@ (55,0x0000) park @0x1179; st5@ (48,0x1142) park @0x1176; st2@ (48,0x1118) park @0x1173
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h ; 0x117d
        DB 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh ; 0x118b | st3@ (34,0x0fa8) park @0x118e
        DB 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh ; 0x1199 | st3@ (34,0x1486) park @0x11a6
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x11a7
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h ; 0x11b5 | st3@ (34,0x0fa8) park @0x11b6
        DB 0c7h, 046h, 0dch, 016h, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h ; 0x11c3
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h ; 0x11d1 | st3@ (34,0x0f3c) park @0x11d2
        DB 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h ; 0x11df
        DB 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h ; 0x11ed | st3@ (4,0x2908) park @0x11f6
        DB 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h ; 0x11fb | st3@ (4,0x294a) park @0x1200
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h ; 0x1209 | st3@ (4,0x294a) park @0x120e
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h ; 0x1217
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h ; 0x1225 | st5@ (48,0x120e) park @0x1230; st5@ (48,0x11f6) park @0x1228
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh ; 0x1233 | st3@ (1,0x4106) park @0x1240; st2@ (57,0x2cfa) park @0x1233
        DB 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1241 | st3@ (55,0x0000) park @0x124b; st5@ (48,0x121c) park @0x1248; st2@ (48,0x1118) park @0x1245
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x124f
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x125d | st3@ (34,0x0e42) park @0x1266
        DB 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h, 0feh ; 0x126b
        DB 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h ; 0x1279
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1287 | st3@ (34,0x0f3c) park @0x1291
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h ; 0x1295
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh ; 0x12a3
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h ; 0x12b1 | st3@ (4,0x2908) park @0x12b5
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x12bf | st3@ (4,0x294a) park @0x12bf
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x12cd | st3@ (4,0x294a) park @0x12cd
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x12db | st5@ (48,0x12b5) park @0x12e7
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x12e9 | st2@ (57,0x2cfa) park @0x12f2; st5@ (48,0x12cd) park @0x12ef
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh ; 0x12f7 | st2@ (48,0x1118) park @0x1304; st3@ (1,0x4106) park @0x12ff
        DB 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h ; 0x1305 | st3@ (55,0x0000) park @0x130a; st5@ (48,0x12db) park @0x1307
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh ; 0x1313 | st3@ (34,0x0e42) park @0x131f
        DB 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh ; 0x1321
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h ; 0x132f
        DB 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h ; 0x133d
        DB 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h ; 0x134b | st3@ (34,0x0f3c) park @0x1350
        DB 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h ; 0x1359
        DB 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x1367
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x1375 | st3@ (1,0x4106) park @0x1381; st2@ (57,0x2cfa) park @0x1375
        DB 000h, 000h, 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h ; 0x1383
        DB 07eh, 006h, 000h, 00fh, 084h, 095h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h ; 0x1391
        DB 000h, 000h, 026h, 0c7h, 007h, 0c8h, 01bh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah ; 0x139f | st2@ (48,0x1bc0) park @0x139f
        DB 000h, 000h, 026h, 0c7h, 047h, 018h, 028h, 01ch, 08bh, 046h, 006h, 005h, 067h, 000h ; 0x13ad | st2@ (48,0x1bc0) park @0x13ad
        DB 0ffh, 076h, 008h, 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 067h, 026h, 0ffh, 05fh ; 0x13bb
        DB 004h, 083h, 0c4h, 004h, 06ah, 002h, 08bh, 046h, 006h, 005h, 067h, 000h, 0ffh, 076h ; 0x13c9
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h ; 0x13d7 | st3@ (41,0x104b) park @0x13da
        DB 006h, 005h, 057h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x13e5 | st3@ (18,0x0039) park @0x13ee
        DB 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 047h, 000h, 0ffh, 076h, 008h, 050h ; 0x13f3
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh ; 0x1401 | st3@ (34,0x0f3c) park @0x1402
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h ; 0x140f | st3@ (28,0x100c) park @0x1412
        DB 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x141d | st3@ (1,0x3f8a) park @0x1426
        DB 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh ; 0x142b | st3@ (4,0x2908) park @0x1432
        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h ; 0x1439 | st3@ (4,0x294a) park @0x1440
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h ; 0x1447 | st3@ (4,0x294a) park @0x144e
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h ; 0x1455
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh ; 0x1463 | st5@ (48,0x1440) park @0x1470; st5@ (48,0x1432) park @0x1468
        DB 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x1471 | st2@ (57,0x2cfa) park @0x147b; st5@ (48,0x144e) park @0x1478
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h ; 0x147f | st3@ (1,0x4106) park @0x1488
        DB 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h ; 0x148d | st3@ (55,0x0000) park @0x1493; st5@ (48,0x145c) park @0x1490; st2@ (48,0x1118) park @0x148d
        DB 000h, 066h, 06ah, 000h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x149b | st3@ (34,0x0e42) park @0x14a5
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh ; 0x14a9
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh ; 0x14b7 | st3@ (34,0x0fa8) park @0x14bd
        DB 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h, 052h, 050h, 06ah, 002h ; 0x14c5
        DB 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h ; 0x14d3 | st3@ (34,0x0f3c) park @0x14d9
        DB 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h ; 0x14e1
        DB 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x14ef
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x14fd | st3@ (1,0x4106) park @0x150a; st2@ (57,0x2cfa) park @0x14fe
        DB 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh ; 0x150b | st3@ (8,0x21e9) park @0x1512
        DB 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0deh, 0ffh, 000h, 000h, 000h ; 0x1519 | st3@ (8,0x2197) park @0x151c
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0ceh, 0ffh, 000h, 000h, 000h ; 0x1527 | st3@ (4,0x2908) park @0x152a
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0cah, 0ffh, 000h, 000h, 000h ; 0x1535 | st3@ (4,0x294a) park @0x1538
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ach, 0ffh, 000h, 000h, 005h, 000h, 01ch ; 0x1543
        DB 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h ; 0x1551 | st5@ (48,0x152a) park @0x1552
        DB 000h, 01ch, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 01ch, 000h, 0ffh, 0ffh ; 0x155f | st5@ (48,0x1512) park @0x156a; st5@ (48,0x1538) park @0x1562

SEG48C  ENDS
        END
