; O30_10EB.ASM - MAIN16.DLL ord-30 cell [0x10eb,0x136f) (644 B of 7351; seg 30 gid 0x10e8, fn [0x1127,0x11aa) + fn [0x11aa,0x122c) + fn [0x122c,0x1294) + fn [0x12b8,0x136f) + head run [0x10eb,0x1127) + run [0x1294,0x12b8) - BYTE at the odd seam).
; Segment md5 573da7af315231748d5fd070225afaed. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 34: st2 x6, st2+add x4, st3 x19, st5 x5; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG30C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG30C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x10eb ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG30C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG30C

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x10eb | st3@ (4,0x294a) park @0x10f5; st3@ (4,0x2908) park @0x10eb
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x10f9 | st3@ (4,0x294a) park @0x1103
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1107
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x1115 | st5@ (30,0x10eb) park @0x111d
        DB 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1123 | st2@ (57,0x20e0) park @0x1128; st5@ (30,0x1103) park @0x1125
        DB 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh ; 0x1131 | st5@ (30,0x1111) park @0x113d; st2@ (30,0x0f4e) park @0x113a; st3@ (1,0x4106) park @0x1135
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh ; 0x113f | st3@ (55,0x0000) park @0x1140
        DB 076h, 00eh, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x114d | st3@ (34,0x0e42) park @0x1155
        DB 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x115b
        DB 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h ; 0x1169
        DB 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h ; 0x1177
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h ; 0x1185 | st3@ (34,0x0f3c) park @0x1186
        DB 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h ; 0x1193
        DB 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x11a1 | st2@ (57,0x20e0) park @0x11ab
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h ; 0x11af | st3@ (1,0x4106) park @0x11b7
        DB 07eh, 006h, 000h, 075h, 014h, 06ah, 04ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x11bd | st3@ (1,0x402a) park @0x11c5
        DB 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 046h, 09ah, 0ffh, 0ffh ; 0x11cb | st3@ (30,0x16ec) park @0x11d7
        DB 000h, 000h, 066h, 098h, 066h, 050h, 06ah, 002h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x11d9
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00eh ; 0x11e7 | st3@ (9,0x09ac) park @0x11ee
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 006h, 018h ; 0x11f5 | st2@ (30,0x17fe) park @0x11fc
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h, 047h, 018h, 062h ; 0x1203 | st2@ (30,0x17fe) park @0x120a
        DB 018h, 0c4h, 05eh, 006h, 08bh, 046h, 00eh, 026h, 089h, 047h, 048h, 066h, 036h, 0ffh ; 0x1211
        DB 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x121f
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x122d | st3@ (1,0x4106) park @0x1239; st2@ (57,0x20e0) park @0x122d
        DB 000h, 000h, 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h ; 0x123b
        DB 07eh, 006h, 000h, 074h, 041h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h ; 0x1249 | st2@ (30,0x17fe) park @0x1255
        DB 026h, 0c7h, 007h, 006h, 018h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h ; 0x1257 | st2@ (30,0x17fe) park @0x1263
        DB 026h, 0c7h, 047h, 018h, 062h, 018h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1265
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh ; 0x1273 | st3@ (9,0x0a50) park @0x1274
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x1281 | st3@ (1,0x3f8a) park @0x1288
        DB 05eh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h ; 0x128f | st3@ (8,0x1a81) park @0x1294
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h ; 0x129d
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h ; 0x12ab | st5@ (30,0x1294) park @0x12b6
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h, 09ah, 0ffh ; 0x12b9 | st3@ (1,0x4106) park @0x12c6; st2@ (57,0x20e0) park @0x12b9
        DB 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x12c7 | st3@ (55,0x0000) park @0x12d1; st5@ (30,0x12a2) park @0x12ce; st2@ (30,0x0f4e) park @0x12cb
        DB 066h, 083h, 07eh, 00ah, 000h, 075h, 054h, 06ah, 04ah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x12d5 | st3@ (1,0x402a) park @0x12df
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 032h, 0c7h ; 0x12e3
        DB 046h, 0e8h, 00eh, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 048h, 0c4h, 05eh, 006h ; 0x12f1
        DB 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x12ff
        DB 00eh, 0e8h, 099h, 0feh, 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h, 000h, 00eh ; 0x130d
        DB 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h ; 0x131b
        DB 056h, 0dah, 089h, 046h, 0d8h, 0ebh, 008h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h ; 0x1329
        DB 0d8h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x1337
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 048h ; 0x1345 | st3@ (9,0x0b32) park @0x1345
        DB 0c4h, 05eh, 0d8h, 026h, 089h, 047h, 048h, 08bh, 056h, 0dah, 08bh, 046h, 0d8h, 08bh ; 0x1353
        DB 05eh, 0dch, 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1361

SEG30C  ENDS
        END
