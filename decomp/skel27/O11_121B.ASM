; O11_121B.ASM - MAIN16.DLL ord-11 cell [0x121b,0x15c0) (933 B of 10840; seg 11 gid 0x1050, fn [0x121b,0x13db) + fn [0x13db,0x14f3) + fn [0x14f3,0x15c0) - BYTE at the odd seam).
; Segment md5 a77fbb1e18e28511befce8f6fac653e1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 15: st2 x3, st2+add x1, st3 x10, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op11_ rows in any
; skel27 cell; the landed inbound demand is 47
; records from 3 LANDED sources (by-st st3 47;
; distinct target offsets 28; top 0x2855 x6, 0x2882 x6, 0x098f x5, 0x2933 x4) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O11_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; the
; SEG17C block then the SEG11C block as the wave-W4B group AFTER
; the wave-W4A group (uniform cost-rank order: ord 17 rank 39,
; then ord 11 rank 41; after the W1/W2/W3A/W3B/W3C/W3D/W3E/W4A
; groups - all between the wave-W1B block at O54_0EA8.OBJ+ and
; T50TRIO.OBJ in S27CUT-A.RSP); LINK A ONLY; SEG27A.ASM's
; SEG17C/SEG11C stub bytes retire (empty SEGDEFs retained - the
; stub-byte retirement law).  See src2/target/w4b-manifest.md for
; the full choreography, census reconciliation, and the hub
; verdicts.
; BYTE SEGDEF (start 0x121b ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

SEG11C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG11C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01ah, 000h, 09ah ; 0x121b | st2@ (57,0x05ea) park @0x121c
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 097h, 000h, 026h, 0ffh ; 0x1229 | st3@ (1,0x4106) park @0x1229
        DB 0b7h, 095h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 092h, 00dh ; 0x1237
        DB 083h, 0c4h, 008h, 00bh, 0c0h, 07eh, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h ; 0x1245
        DB 088h, 046h, 0fdh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 095h, 000h, 066h, 089h ; 0x1253
        DB 046h, 0f8h, 0c4h, 05eh, 0f8h, 026h, 080h, 07fh, 03dh, 000h, 074h, 02ch, 0ffh, 076h ; 0x1261
        DB 0fah, 0ffh, 076h, 0f8h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h ; 0x126f | st3@ (12,0x0b95) park @0x1274
        DB 074h, 01ah, 0c4h, 05eh, 0f8h, 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h ; 0x127d
        DB 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h ; 0x128b
        DB 033h, 0c0h, 00ah, 0c0h, 00fh, 084h, 09bh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1299
        DB 090h, 00eh, 0e8h, 02eh, 004h, 083h, 0c4h, 004h, 08ah, 046h, 0fdh, 088h, 046h, 0f7h ; 0x12a7
        DB 080h, 07eh, 0f7h, 000h, 074h, 005h, 0b8h, 004h, 000h, 0ebh, 003h, 0b8h, 003h, 000h ; 0x12b5
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 095h, 000h, 026h, 0c4h, 05fh, 041h, 026h, 08bh ; 0x12c3
        DB 057h, 008h, 069h, 0d2h, 0e8h, 003h, 003h, 0c2h, 089h, 046h, 0f4h, 08bh, 046h, 008h ; 0x12d1
        DB 08bh, 056h, 006h, 083h, 0c2h, 008h, 089h, 046h, 0f2h, 089h, 056h, 0f0h, 0ffh, 076h ; 0x12df
        DB 0f4h, 0c4h, 05eh, 0f0h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh ; 0x12ed
        DB 00ch, 04fh, 026h, 0ffh, 05fh, 00ch, 083h, 0c4h, 006h, 0c4h, 05eh, 0f0h, 026h, 0c6h ; 0x12fb
        DB 047h, 00eh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0bfh, 006h ; 0x1309
        DB 083h, 0c4h, 004h, 089h, 056h, 0eeh, 089h, 046h, 0ech, 0ffh, 076h, 0ech, 0ffh, 076h ; 0x1317
        DB 0eeh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 012h, 026h, 0ffh, 077h, 010h, 0c4h, 01eh ; 0x1325
        DB 00ch, 04fh, 026h, 0ffh, 05fh, 044h, 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1333
        DB 006h, 090h, 00eh, 0e8h, 08fh, 006h, 083h, 0c4h, 004h, 089h, 056h, 0eah, 089h, 046h ; 0x1341
        DB 0e8h, 0ffh, 076h, 0e8h, 0ffh, 076h, 0eah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 021h ; 0x134f
        DB 026h, 0ffh, 077h, 01fh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 044h, 083h, 0c4h ; 0x135d
        DB 008h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 095h, 000h, 066h, 089h, 046h, 0e4h ; 0x136b
        DB 0c4h, 05eh, 0e4h, 026h, 080h, 07fh, 03dh, 000h, 074h, 02ch, 0ffh, 076h, 0e6h, 0ffh ; 0x1379
        DB 076h, 0e4h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 01ah ; 0x1387 | st3@ (12,0x0b95) park @0x138a
        DB 0c4h, 05eh, 0e4h, 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh ; 0x1395
        DB 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h ; 0x13a3
        DB 050h, 0ffh, 076h, 00eh, 08ah, 046h, 0fdh, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x13b1
        DB 08bh, 046h, 006h, 005h, 017h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x13bf | st3@ (48,0x05bf) park @0x13ca
        DB 000h, 083h, 0c4h, 00eh, 0b8h, 001h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x13cd
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h, 09ah ; 0x13db | st2@ (57,0x05ea) park @0x13dc
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 095h, 000h, 066h ; 0x13e9 | st3@ (1,0x4106) park @0x13e9
        DB 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 03dh, 000h, 074h, 02ch, 0ffh ; 0x13f7
        DB 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah ; 0x1405 | st3@ (12,0x0b95) park @0x140b
        DB 0c0h, 074h, 01ah, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h ; 0x1413
        DB 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh ; 0x1421
        DB 002h, 033h, 0c0h, 00ah, 0c0h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x142f
        DB 00eh, 0e8h, 099h, 002h, 083h, 0c4h, 004h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 002h ; 0x143d
        DB 0c4h, 05eh, 006h, 026h, 003h, 087h, 093h, 000h, 089h, 046h, 0f8h, 0c4h, 05eh, 006h ; 0x144b
        DB 026h, 08bh, 087h, 091h, 000h, 0c4h, 05eh, 00ah, 026h, 003h, 007h, 089h, 046h, 0f6h ; 0x1459
        DB 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 002h, 0c4h, 05eh, 006h, 026h, 003h, 087h, 093h ; 0x1467
        DB 000h, 089h, 046h, 0f4h, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 091h, 000h, 0c4h, 05eh ; 0x1475
        DB 00eh, 026h, 003h, 007h, 089h, 046h, 0f2h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h ; 0x1483
        DB 095h, 000h, 066h, 089h, 046h, 0eeh, 0c4h, 05eh, 0eeh, 026h, 080h, 07fh, 03dh, 000h ; 0x1491
        DB 074h, 01ah, 0c4h, 05eh, 0eeh, 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h ; 0x149f
        DB 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h ; 0x14ad
        DB 033h, 0c0h, 050h, 0ffh, 076h, 012h, 016h, 08dh, 046h, 0f2h, 050h, 016h, 08dh, 046h ; 0x14bb
        DB 0f6h, 050h, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 09bh, 000h, 005h, 002h, 000h, 050h ; 0x14c9
        DB 08bh, 046h, 006h, 005h, 017h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x14d7 | st3@ (48,0x0624) park @0x14e2
        DB 000h, 083h, 0c4h, 012h, 0b8h, 001h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x14e5
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h, 09ah ; 0x14f3 | st2@ (57,0x05ea) park @0x14f4
        DB 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 095h, 000h, 000h ; 0x1501 | st3@ (1,0x4106) park @0x1501
        DB 074h, 07eh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 087h, 095h, 000h, 066h, 089h, 046h ; 0x150f
        DB 0fah, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 03dh, 000h, 074h, 02ch, 0ffh, 076h, 0fch ; 0x151d
        DB 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h ; 0x152b | st3@ (12,0x0b95) park @0x152f
        DB 01ah, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h ; 0x1539
        DB 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h ; 0x1547
        DB 0c0h, 00ah, 0c0h, 074h, 027h, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 097h, 000h, 026h ; 0x1555
        DB 0ffh, 0b7h, 095h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h ; 0x1563 | st3@ (12,0x0764) park @0x1568
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0dah, 00ah, 083h, 0c4h, 008h ; 0x1571
        DB 0ebh, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0bch, 00ch, 083h ; 0x157f
        DB 0c4h, 004h, 08bh, 046h, 00ch, 089h, 046h, 0f8h, 0ffh, 076h, 0f8h, 068h, 000h, 000h ; 0x158d | st2@ (12,0x1dab) park @0x1599
        DB 068h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 0b7h, 08ch, 000h, 026h, 0ffh, 0b7h ; 0x159b | st5@ (12,0x1dab) park @0x159c
        DB 08ah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 02ch, 083h, 0c4h, 00ah, 0b8h ; 0x15a9
        DB 001h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x15b7

SEG11C  ENDS
        END
