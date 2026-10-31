; O50_108C.ASM - MAIN16.DLL ord-50 cell [0x108c,0x14c8) (1084 B of 9128; seg 50 gid 0x1188, 9 fns [0x108c..0x14c8] + 0 inter-fn runs).
; Segment md5 35eedf7f54f01520dca4ac134fb05eaa. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 43: st2 x9, st3 x34; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op50_ rows in any
; skel27 cell; the landed inbound demand is 27
; records from 8 LANDED sources (by-st st3 27;
; distinct target offsets 20; top 0x0e6e x4, 0x1388 x3, 0x0c38 x2, 0x1419 x2) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O50_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes; lane WireW4 owns
; the wire files): TASM /ml /t; the SEG29C block then the SEG50C
; block as the wave-W4C group AFTER the wave-W4B group (uniform
; cost-rank order: ord 29 rank 24, then ord 50 rank 38; after the
; W1/W2/W3A/W3B/W3C/W3D/W3E/W4A/W4B groups - all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ in
; S27CUT-A.RSP); LINK A ONLY; SEG27B.ASM's SEG29C stub byte
; retires (empty SEGDEF retained - the stub-byte retirement law)
; and PQ0E6E.OBJ retires from the link-A RSP TAIL (its 5,011-B
; -zCSEG50C partial landing is absorbed by the O50 cells).  See
; src2/target/w4c-manifest.md for the full choreography, the
; per-ord DD-flags note, census reconciliation, and the hub
; verdicts.
; WORD SEGDEF (start 0x108c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4c, org run 20261024-0705, lane W4c.

        .286

        PUBLIC  @Op50_11e5$qnv
        PUBLIC  @Op50_1220$qnv
        PUBLIC  @Op50_125b$qnv
        PUBLIC  @Op50_12a0$qnv
        PUBLIC  @Op50_1419$qnv
        PUBLIC  @O50_11e5$qususus
        PUBLIC  @O50_1220$qususus
        PUBLIC  @O50_125b$qususus
        PUBLIC  @O50_12a0$qususus
        PUBLIC  @O50_1419$qususnv
SEG50C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG50C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x108c | st3@ (1,0x4106) park @0x1099; st2@ (57,0x2e8c) park @0x108d
        DB 0ffh, 000h, 000h, 08bh, 046h, 00ah, 00bh, 0c0h, 074h, 00ch, 03dh, 001h, 000h, 074h ; 0x109a
        DB 022h, 03dh, 002h, 000h, 074h, 038h, 0ebh, 051h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x10a8
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 026h, 026h, 0ffh, 077h, 024h, 09ah, 0ffh, 0ffh ; 0x10b6 | st3@ (17,0x0785) park @0x10c2
        DB 000h, 000h, 083h, 0c4h, 008h, 0ebh, 036h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0c4h ; 0x10c4
        DB 05eh, 006h, 026h, 0ffh, 077h, 026h, 026h, 0ffh, 077h, 024h, 09ah, 0ffh, 0ffh, 000h ; 0x10d2 | st3@ (17,0x08af) park @0x10dd
        DB 000h, 083h, 0c4h, 008h, 0ebh, 01bh, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0c4h, 05eh ; 0x10e0
        DB 006h, 026h, 0ffh, 077h, 026h, 026h, 0ffh, 077h, 024h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x10ee | st3@ (17,0x09d3) park @0x10f8
        DB 083h, 0c4h, 008h, 0ebh, 000h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 09ah, 0ffh, 0ffh ; 0x10fc | st3@ (10,0x12cd) park @0x1108
        DB 000h, 000h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x110a | st2@ (57,0x2e8c) park @0x1114
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh ; 0x1118 | st3@ (1,0x4106) park @0x1120
        DB 076h, 012h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh ; 0x1126
        DB 034h, 000h, 074h, 01bh, 01eh, 068h, 06ah, 02fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1134 | st3@ (29,0x1963) park @0x113d
        DB 0c4h, 004h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h ; 0x1142
        DB 034h, 000h, 000h, 056h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh ; 0x1150
        DB 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01eh, 026h, 0ffh, 077h, 01ch, 09ah ; 0x115e
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00eh, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h ; 0x116c | st3@ (37,0x10bd) park @0x116c
        DB 003h, 0dah, 026h, 001h, 047h, 034h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h ; 0x117a
        DB 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 03bh, 056h, 00ch ; 0x1188 | st3@ (40,0x0cad) park @0x118c
        DB 075h, 02ch, 03bh, 046h, 00ah, 075h, 027h, 056h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x1196
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h, 09ah, 0ffh, 0ffh ; 0x11a4 | st3@ (4,0x130d) park @0x11b0
        DB 000h, 000h, 083h, 0c4h, 00ah, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah ; 0x11b2
        DB 026h, 001h, 047h, 034h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h ; 0x11c0
        DB 083h, 07fh, 034h, 000h, 075h, 00ch, 01eh, 068h, 097h, 02fh, 09ah, 0ffh, 0ffh, 000h ; 0x11ce | st3@ (29,0x1963) park @0x11d9
        DB      000h, 083h, 0C4h, 004h, 05Eh, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x11dc
@Op50_11e5$qnv:
@O50_11e5$qususus:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h  ; 0x11e5 | 0x11e5 | 0x11dc | st2@ (57,0x2e8c) park @0x11e6
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh ; 0x11ea | st3@ (1,0x4106) park @0x11f2
        DB 076h, 00ah, 056h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01eh, 026h, 0ffh, 077h, 01ch ; 0x11f8
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh ; 0x1206 | st3@ (37,0x1348) park @0x1207
        DB      006h, 003h, 0DAh, 026h, 001h, 047h, 034h, 05Eh, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x1214
@Op50_1220$qnv:
@O50_1220$qususus:
        DB      0B8h, 0FFh  ; 0x1220 | 0x1220 | 0x1214 | st2@ (57,0x2e8c) park @0x1221
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h ; 0x1222 | st3@ (1,0x4106) park @0x122d
        DB 000h, 056h, 08bh, 076h, 00ah, 056h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01eh, 026h ; 0x1230
        DB 0ffh, 077h, 01ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 0d6h, 003h ; 0x123e | st3@ (37,0x13a1) park @0x1242
        DB 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h, 034h, 05eh, 01fh, 05dh, 04dh ; 0x124c
        DB      0CBh  ; 0x125a
@Op50_125b$qnv:
@O50_125b$qususus:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah  ; 0x125b | 0x125b | 0x125a | st2@ (57,0x2e8c) park @0x125c
        DB 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1268 | st3@ (51,0x03fc) park @0x1271; st3@ (1,0x4106) park @0x1268
        DB 0feh, 0ffh, 074h, 021h, 056h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01eh, 026h, 0ffh ; 0x1276
        DB 077h, 01ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 0d6h, 003h, 0d2h ; 0x1284 | st3@ (37,0x13fa) park @0x1287
        DB 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h, 034h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x1292
@Op50_12a0$qnv:
@O50_12a0$qususus:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah, 0FFh  ; 0x12a0 | 0x12a0 | 0x12a0 | st3@ (1,0x4106) park @0x12ad; st2@ (57,0x2e8c) park @0x12a1
        DB 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0feh ; 0x12ae | st3@ (51,0x041f) park @0x12b6
        DB 0ffh, 074h, 021h, 056h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01eh, 026h, 0ffh, 077h ; 0x12bc
        DB 01ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh, 0d6h, 003h, 0d2h, 0c4h ; 0x12ca | st3@ (37,0x1436) park @0x12cc
        DB 05eh, 006h, 003h, 0dah, 026h, 001h, 047h, 034h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x12d8
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x12e6 | st3@ (1,0x4106) park @0x12f2; st2@ (57,0x2e8c) park @0x12e6
        DB 000h, 000h, 056h, 08bh, 076h, 00eh, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h ; 0x12f4
        DB 0d8h, 026h, 083h, 07fh, 034h, 000h, 074h, 01bh, 01eh, 068h, 0b4h, 02fh, 09ah, 0ffh ; 0x1302 | st3@ (29,0x1963) park @0x130f
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h ; 0x1310
        DB 0d8h, 026h, 0c7h, 047h, 034h, 000h, 000h, 056h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x131e
        DB 01eh, 026h, 0ffh, 077h, 01ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh ; 0x132c | st3@ (37,0x098c) park @0x1332
        DB 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h, 034h, 056h, 0c4h ; 0x133a
        DB 05eh, 006h, 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h, 09ah, 0ffh, 0ffh, 000h ; 0x1348 | st3@ (4,0x0daa) park @0x1353
        DB 000h, 083h, 0c4h, 006h, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h ; 0x1356
        DB 001h, 047h, 034h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h ; 0x1364
        DB 07fh, 034h, 000h, 075h, 00ch, 01eh, 068h, 0e1h, 02fh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1372 | st3@ (29,0x1963) park @0x137c
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh ; 0x1380 | st2@ (57,0x2e8c) park @0x1389
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h ; 0x138e | st3@ (1,0x4106) park @0x1395
        DB 00ah, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0ffh, 04fh, 034h ; 0x139c
        DB 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h, 000h ; 0x13aa
        DB 07fh, 05ah, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh ; 0x13b8
        DB 034h, 000h, 07dh, 026h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 008h, 000h, 074h ; 0x13c6
        DB 00ch, 01eh, 068h, 0feh, 02fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh ; 0x13d4 | st3@ (29,0x1963) park @0x13da
        DB 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h, 034h, 000h, 000h ; 0x13e2
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 019h, 066h, 00fh, 0bfh ; 0x13f0
        DB 0c6h, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h ; 0x13fe
        DB      09Ah, 0FFh, 0FFh, 000h, 000h, 083h, 0C4h, 008h, 05Eh, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x140c | 0x140c | st3@ (40,0x1e2a) park @0x140d
@Op50_1419$qnv:
@O50_1419$qususnv:
        DB      0B8h  ; 0x1419 | 0x1419
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x141a | st3@ (1,0x4106) park @0x1426; st2@ (57,0x2e8c) park @0x141a
        DB 000h, 000h, 056h, 08bh, 076h, 00eh, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h ; 0x1428
        DB 0d8h, 026h, 083h, 07fh, 034h, 000h, 074h, 01bh, 01eh, 068h, 02dh, 030h, 09ah, 0ffh ; 0x1436 | st3@ (29,0x1963) park @0x1443
        DB 0ffh, 000h, 000h, 083h, 0c4h, 004h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h ; 0x1444
        DB 0d8h, 026h, 0c7h, 047h, 034h, 000h, 000h, 056h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x1452
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01eh, 026h, 0ffh, 077h, 01ch, 09ah, 0ffh, 0ffh ; 0x1460 | st3@ (37,0x0d84) park @0x146c
        DB 000h, 000h, 083h, 0c4h, 00ah, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah ; 0x146e
        DB 026h, 001h, 047h, 034h, 056h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h ; 0x147c
        DB 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x148a | st3@ (4,0x0f2b) park @0x1493
        DB 0c4h, 00ah, 08bh, 0d6h, 003h, 0d2h, 0c4h, 05eh, 006h, 003h, 0dah, 026h, 001h, 047h ; 0x1498
        DB 034h, 08bh, 0c6h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 034h ; 0x14a6
        DB 000h, 075h, 00ch, 01eh, 068h, 05ah, 030h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x14b4 | st3@ (29,0x1963) park @0x14bc
        DB 004h, 05eh, 01fh, 05dh, 04dh, 0cbh              ; 0x14c2

SEG50C  ENDS
        END
