; O40_111D.ASM - MAIN16.DLL ord-40 cell [0x111d,0x1542) (1061 B of 9975; seg 40 gid 0x1138, fn [0x111d,0x11d9) + fn [0x1213,0x12f3) + fn [0x1395,0x1542) + run [0x11d9,0x1213) + run [0x12f3,0x1395) - BYTE at the odd seam).
; Segment md5 09a5f3af5d93dc450cddc5279a3bcbd5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 41: st2 x4, st3 x34, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op40_ rows in any
; skel27 cell; the landed inbound demand is 79
; records from 13 LANDED sources (by-st st2 12 / st3 67;
; distinct target offsets 30; top 0x0cad x21, 0x0c72 x5, 0x204a x4, 0x0cff x4) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O40_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes; lane WireW4c owns
; the wire files): TASM /ml /t; the SEG40C block then the SEG42C
; block as the wave-W4D group AFTER the wave-W4C group (uniform
; cost-rank order: ord 40 rank 43, then ord 42 rank 45; after the
; W1/W2/W3A/W3B/W3C/W3D/W3E/W4A/W4B/W4C groups - all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ in
; S27CUT-A.RSP); LINK A ONLY; SEG27B.ASM's SEG40C stub byte (lines
; 100-102) AND SEG42C stub byte (lines 111-113) retire (empty
; SEGDEFs retained - the stub-byte retirement law; the SEG41C/
; SEG43C blocks in the same file are the in-file precedent).  The
; pre-flight found NO PQ0E6E-class partial carrier for either
; segment - zero -zCSEG40C/-zCSEG42C tokens exist; nothing else
; to pull from any RSP tail.  See src2/target/w4d-manifest.md for
; the full choreography, the per-ord DD-flags note, census
; reconciliation, and the hub verdicts.
; BYTE SEGDEF (start 0x111d ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

SEG40C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG40C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h, 09ah ; 0x111d | st2@ (57,0x2958) park @0x111e
        DB 0ffh, 0ffh, 000h, 000h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 066h, 0c7h ; 0x112b | st3@ (1,0x4106) park @0x112b
        DB 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 02ch, 066h, 08bh, 046h, 0fah, 066h, 089h ; 0x1139
        DB 046h, 0f6h, 066h, 0ffh, 076h, 0f6h, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h ; 0x1147
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 09ah, 0ffh ; 0x1155 | st3@ (12,0x1148) park @0x1162; st3@ (24,0x0ec1) park @0x1158
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 066h, 0ffh, 046h, 0fah, 0c4h, 05eh, 006h, 066h ; 0x1163
        DB 026h, 08bh, 047h, 00ch, 066h, 03bh, 046h, 0fah, 077h, 0c6h, 0c4h, 05eh, 006h, 026h ; 0x1171
        DB 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x117f | st3@ (8,0x1998) park @0x1187
        DB 004h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 02ch, 066h, 08bh, 046h ; 0x118d
        DB 0fah, 066h, 089h, 046h, 0f2h, 066h, 0ffh, 076h, 0f2h, 08bh, 046h, 006h, 005h, 050h ; 0x119b
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h ; 0x11a9 | st3@ (24,0x0ec1) park @0x11af
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 066h, 0ffh, 046h, 0fah, 0c4h ; 0x11b7 | st3@ (8,0x190f) park @0x11b9
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 054h, 066h, 03bh, 046h, 0fah, 077h, 0c6h, 08dh ; 0x11c5
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh ; 0x11d3 | st3@ (8,0x2197) park @0x11d9
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0eah, 0ffh ; 0x11e1 | st3@ (40,0x2648) park @0x11e7
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0cch, 0ffh, 000h, 000h ; 0x11ef
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x11fd | st5@ (40,0x11e7) park @0x1209
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x120b | st2@ (57,0x2958) park @0x1214; st5@ (40,0x11d9) park @0x1211
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 042h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h ; 0x1219 | st3@ (1,0x4106) park @0x1221
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 09ah, 0ffh, 0ffh ; 0x1227 | st3@ (12,0x066b) park @0x1233; st3@ (55,0x0000) park @0x122e; st5@ (40,0x11f5) park @0x122b; st2@ (40,0x0000) park @0x1228
        DB 000h, 000h, 08bh, 0f8h, 033h, 0f6h, 0e9h, 089h, 000h, 056h, 09ah, 0ffh, 0ffh, 000h ; 0x1235 | st3@ (12,0x0641) park @0x1240
        DB 000h, 083h, 0c4h, 002h, 089h, 056h, 0c6h, 089h, 046h, 0c4h, 0ffh, 076h, 0c6h, 0ffh ; 0x1243
        DB 076h, 0c4h, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x1251 | st3@ (5,0x095b) park @0x125e
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 06ah, 036h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x125f | st3@ (1,0x402a) park @0x1268
        DB 0c4h, 002h, 089h, 056h, 0ech, 089h, 046h, 0eah, 00bh, 0c2h, 074h, 021h, 0c7h, 046h ; 0x126d
        DB 0d8h, 00eh, 000h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x127b | st3@ (33,0x049e) park @0x1285
        DB 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 002h, 0c7h, 046h, 0d8h, 006h ; 0x1289
        DB 000h, 0ebh, 000h, 08bh, 056h, 0ech, 08bh, 046h, 0eah, 089h, 056h, 0c2h, 089h, 046h ; 0x1297
        DB 0c0h, 066h, 08bh, 046h, 0c0h, 066h, 089h, 046h, 0bch, 0ffh, 076h, 0beh, 0ffh, 076h ; 0x12a5
        DB 0bch, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x12b3 | st3@ (5,0x095b) park @0x12bf
        DB 000h, 000h, 083h, 0c4h, 008h, 046h, 03bh, 0f7h, 00fh, 08ch, 071h, 0ffh, 06ah, 000h ; 0x12c1
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h ; 0x12cf | st3@ (8,0x196e) park @0x12d0
        DB 062h, 026h, 089h, 047h, 060h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 060h, 066h ; 0x12dd
        DB 089h, 046h, 0c8h, 0ffh, 076h, 0cah, 0ffh, 076h, 0c8h, 08bh, 046h, 006h, 005h, 050h ; 0x12eb
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c7h ; 0x12f9 | st3@ (5,0x095b) park @0x12ff
        DB 046h, 0d8h, 016h, 000h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1307 | st3@ (18,0x0315) park @0x1311
        DB 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1315 | st3@ (43,0x091e) park @0x131f
        DB 083h, 0c4h, 004h, 06ah, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 0c4h ; 0x1323 | st3@ (12,0x0641) park @0x1329
        DB 05eh, 006h, 026h, 089h, 057h, 032h, 026h, 089h, 047h, 030h, 0c4h, 05eh, 006h, 066h ; 0x1331
        DB 026h, 083h, 07fh, 030h, 000h, 075h, 00ch, 01eh, 068h, 0dfh, 029h, 09ah, 0ffh, 0ffh ; 0x133f | st3@ (29,0x1963) park @0x134b
        DB 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 091h, 000h, 000h ; 0x134d
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 0bbh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h ; 0x135b
        DB 087h, 092h, 000h, 001h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 091h, 000h, 000h, 06ah ; 0x1369
        DB 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h ; 0x1377 | st3@ (18,0x0039) park @0x137e
        DB 08bh, 046h, 0cch, 036h, 0a3h, 014h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x1385
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 0ach ; 0x1393 | st2@ (57,0x2958) park @0x1396
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h, 0c7h, 046h, 0fch, 000h, 000h, 0c7h ; 0x13a1 | st3@ (1,0x4106) park @0x13a3
        DB 046h, 0f8h, 000h, 000h, 0c7h, 046h, 0f6h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x13af
        DB 05fh, 028h, 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h ; 0x13bd
        DB 033h, 0c0h, 00ah, 0c0h, 075h, 023h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 028h ; 0x13cb
        DB 066h, 089h, 046h, 0f2h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0ffh, 076h, 00ch, 0ffh ; 0x13d9
        DB 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ffh, 046h, 0fch, 033h ; 0x13e7 | st3@ (5,0x095b) park @0x13ea
        DB 0ffh, 0e9h, 079h, 001h, 066h, 00fh, 0bfh, 0c7h, 066h, 089h, 046h, 0eeh, 066h, 0ffh ; 0x13f5
        DB 076h, 0eeh, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x1403 | st3@ (24,0x0ec1) park @0x1410
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1411 | st3@ (12,0x0b95) park @0x141a
        DB 0c4h, 004h, 00ah, 0c0h, 00fh, 084h, 08eh, 000h, 066h, 00fh, 0bfh, 0c7h, 066h, 089h ; 0x141f
        DB 046h, 0eah, 066h, 0ffh, 076h, 0eah, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh, 076h ; 0x142d
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0e8h, 089h ; 0x143b | st3@ (24,0x0ec1) park @0x143e
        DB 046h, 0e6h, 0c4h, 05eh, 0e6h, 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h ; 0x1449
        DB 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 055h, 066h, 00fh, 0bfh, 0c7h, 066h ; 0x1457
        DB 089h, 046h, 0e2h, 066h, 0ffh, 076h, 0e2h, 08bh, 046h, 006h, 005h, 008h, 000h, 0ffh ; 0x1465
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0e0h ; 0x1473 | st3@ (24,0x0ec1) park @0x1477
        DB 089h, 046h, 0deh, 0ffh, 076h, 0e0h, 0ffh, 076h, 0deh, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x1481
        DB 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h ; 0x148f | st3@ (5,0x0b5b) park @0x1491
        DB 010h, 083h, 0c4h, 008h, 066h, 083h, 0f8h, 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh ; 0x149d
        DB 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 003h, 0ffh, 046h, 0f8h, 066h, 00fh, 0bfh, 0c7h ; 0x14ab
        DB 066h, 089h, 046h, 0dah, 066h, 0ffh, 076h, 0dah, 08bh, 046h, 006h, 005h, 008h, 000h ; 0x14b9
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h ; 0x14c7 | st3@ (24,0x0ec1) park @0x14cc
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 00fh, 085h, 08eh, 000h ; 0x14d5 | st3@ (12,0x0b95) park @0x14d6
        DB 066h, 00fh, 0bfh, 0c7h, 066h, 089h, 046h, 0d6h, 066h, 0ffh, 076h, 0d6h, 08bh, 046h ; 0x14e3
        DB 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x14f1 | st3@ (24,0x0ec1) park @0x14fa
        DB 0c4h, 008h, 089h, 056h, 0d4h, 089h, 046h, 0d2h, 0c4h, 05eh, 0d2h, 026h, 083h, 07fh ; 0x14ff
        DB 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h ; 0x150d
        DB 055h, 066h, 00fh, 0bfh, 0c7h, 066h, 089h, 046h, 0ceh, 066h, 0ffh, 076h, 0ceh, 08bh ; 0x151b
        DB 046h, 006h, 005h, 008h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1529 | st3@ (24,0x0ec1) park @0x1533
        DB 083h, 0c4h, 008h, 089h, 056h, 0cch, 089h, 046h, 0cah, 0ffh, 076h ; 0x1537

SEG40C  ENDS
        END
