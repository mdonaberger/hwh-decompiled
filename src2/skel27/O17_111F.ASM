; O17_111F.ASM - MAIN16.DLL ord-17 cell [0x111f,0x145a) (827 B of 10040; seg 17 gid 0x1080, fn [0x111f,0x1150) + fn [0x1150,0x145a) - BYTE at the odd seam).
; Segment md5 7be16c8d3e812eb33d21622076f3683b. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 14: st2 x2, st3 x12; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op17_ rows in any
; skel27 cell; the landed inbound demand is 4
; records from 2 LANDED sources (by-st st2 3 / st3 1;
; distinct target offsets 2; top 0x26b0 x3, 0x0c51 x1) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O17_ cells take the provider PUBLICs at that round).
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
; BYTE SEGDEF (start 0x111f ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 005-w4b, org run 20261024-0401, lane WaveW4b.

        .286

SEG17C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG17C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x111f | st3@ (1,0x4106) park @0x112c; st2@ (57,0x087e) park @0x1120
        DB 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x112d | st3@ (10,0x0f50) park @0x1137
        DB 083h, 0c4h, 004h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x113b | st3@ (10,0x0ece) park @0x1145
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x1149 | st2@ (57,0x087e) park @0x1151
        DB 01eh, 08eh, 0d8h, 0b8h, 076h, 001h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 057h, 0c7h ; 0x1157 | st3@ (1,0x4106) park @0x115e
        DB 046h, 0fah, 000h, 000h, 033h, 0ffh, 0c7h, 046h, 0f8h, 000h, 000h, 0c4h, 05eh, 006h ; 0x1165
        DB 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1173 | st3@ (40,0x0c72) park @0x117c
        DB 0c4h, 004h, 089h, 056h, 0ech, 089h, 046h, 0eah, 0c4h, 05eh, 0eah, 026h, 0c4h, 05fh ; 0x1181
        DB 006h, 026h, 08bh, 047h, 026h, 06bh, 0c0h, 00ah, 089h, 046h, 0e8h, 0c4h, 05eh, 00eh ; 0x118f
        DB 066h, 026h, 08bh, 047h, 004h, 089h, 046h, 0fch, 08bh, 046h, 0fch, 048h, 066h, 098h ; 0x119d
        DB 066h, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0c4h, 05eh, 00eh, 026h, 0c4h, 01fh ; 0x11ab
        DB 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h ; 0x11b9
        DB 098h, 03dh, 0d7h, 0ffh, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h ; 0x11c7
        DB 046h, 0f7h, 08bh, 046h, 0fch, 048h, 066h, 098h, 066h, 050h, 0ffh, 076h, 010h, 0ffh ; 0x11d5
        DB 076h, 00eh, 0c4h, 05eh, 00eh, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h ; 0x11e3
        DB 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h, 098h, 03dh, 0c2h, 0ffh, 074h, 028h ; 0x11f1
        DB 08bh, 046h, 0fch, 048h, 066h, 098h, 066h, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x11ff
        DB 0c4h, 05eh, 00eh, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh ; 0x120d
        DB 0d8h, 08eh, 0c2h, 026h, 08ah, 007h, 098h, 03dh, 0ach, 0ffh, 075h, 005h, 0b8h, 001h ; 0x121b
        DB 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0f6h, 08bh, 046h, 0fch, 048h, 08bh, 0f0h ; 0x1229
        DB 0ebh, 004h, 0ffh, 046h, 0fah, 04eh, 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 0ffh, 076h ; 0x1237
        DB 010h, 0ffh, 076h, 00eh, 0c4h, 05eh, 00eh, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h ; 0x1245
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h, 050h, 09ah, 0ffh, 0ffh ; 0x1253 | st3@ (10,0x11e8) park @0x125f
        DB 000h, 000h, 083h, 0c4h, 002h, 00ah, 0c0h, 075h, 0cfh, 066h, 00fh, 0bfh, 0c6h, 066h ; 0x1261
        DB 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0c4h, 05eh, 00eh, 026h, 0c4h, 01fh, 026h ; 0x126f
        DB 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h, 098h ; 0x127d
        DB 03dh, 0d7h, 0ffh, 074h, 0a9h, 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 0ffh, 076h, 010h ; 0x128b
        DB 0ffh, 076h, 00eh, 0c4h, 05eh, 00eh, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h ; 0x1299
        DB 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h, 098h, 03dh, 0c2h, 0ffh, 074h ; 0x12a7
        DB 083h, 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0c4h ; 0x12b5
        DB 05eh, 00eh, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h ; 0x12c3
        DB 08eh, 0c2h, 026h, 08ah, 007h, 098h, 03dh, 0ach, 0ffh, 00fh, 084h, 05bh, 0ffh, 08bh ; 0x12d1
        DB 076h, 0fah, 0e9h, 0aeh, 000h, 08bh, 046h, 0fch, 02bh, 0c6h, 066h, 098h, 066h, 050h ; 0x12df
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0c4h, 05eh, 00eh, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x12ed
        DB 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h, 098h, 03dh ; 0x12fb
        DB 0d7h, 0ffh, 00fh, 084h, 082h, 000h, 08bh, 046h, 0fch, 02bh, 0c6h, 066h, 098h, 066h ; 0x1309
        DB 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0c4h, 05eh, 00eh, 026h, 0c4h, 01fh, 026h ; 0x1317
        DB 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h, 098h ; 0x1325
        DB 03dh, 0c2h, 0ffh, 074h, 059h, 08bh, 046h, 0fch, 02bh, 0c6h, 066h, 098h, 066h, 050h ; 0x1333
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0c4h, 05eh, 00eh, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x1341
        DB 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 007h, 098h, 03dh ; 0x134f
        DB 0ach, 0ffh, 074h, 030h, 0b8h, 00ah, 000h, 0f7h, 0efh, 08bh, 0f8h, 08bh, 046h, 0fch ; 0x135d
        DB 02bh, 0c6h, 066h, 098h, 066h, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0c4h, 05eh ; 0x136b
        DB 00eh, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh ; 0x1379
        DB 0c2h, 026h, 08ah, 007h, 098h, 005h, 0d0h, 0ffh, 003h, 0f8h, 04eh, 083h, 0feh, 001h ; 0x1387
        DB 00fh, 08dh, 04bh, 0ffh, 08bh, 046h, 0fah, 0f7h, 0d8h, 066h, 098h, 066h, 050h, 0ffh ; 0x1395
        DB 076h, 010h, 0ffh, 076h, 00eh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 04fh ; 0x13a3 | st3@ (33,0x1b5d) park @0x13a9
        DB 083h, 0ffh, 0ffh, 075h, 002h, 033h, 0ffh, 039h, 07eh, 016h, 07dh, 005h, 08bh, 046h ; 0x13b1
        DB 016h, 0ebh, 002h, 08bh, 0c7h, 08bh, 0f8h, 066h, 00fh, 0bfh, 0c7h, 066h, 089h, 046h ; 0x13bf
        DB 0e2h, 066h, 0ffh, 076h, 0e2h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 09ah, 0ffh, 0ffh ; 0x13cd | st3@ (24,0x0ec1) park @0x13d9
        DB 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0e0h, 089h, 046h, 0deh, 0c4h, 05eh, 0deh ; 0x13db
        DB 026h, 08bh, 047h, 029h, 089h, 046h, 0e6h, 066h, 00fh, 0bfh, 0c7h, 066h, 089h, 046h ; 0x13e9
        DB 0d6h, 066h, 0ffh, 076h, 0d6h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 09ah, 0ffh, 0ffh ; 0x13f7 | st3@ (24,0x0ec1) park @0x1403
        DB 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x1405 | st3@ (12,0x071c) park @0x140d
        DB 004h, 089h, 056h, 0dch, 089h, 046h, 0dah, 0c4h, 05eh, 0dah, 026h, 08bh, 047h, 020h ; 0x1413
        DB 089h, 046h, 0d4h, 066h, 00fh, 0bfh, 0c7h, 066h, 089h, 046h, 0cch, 066h, 0ffh, 076h ; 0x1421
        DB 0cch, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x142f | st3@ (24,0x0ec1) park @0x1437
        DB 008h, 052h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0d2h ; 0x143d | st3@ (12,0x069c) park @0x1441
        DB 089h, 046h, 0d0h, 0c4h, 05eh, 0d0h, 026h, 08bh, 047h, 03eh, 089h, 046h, 0cah, 066h ; 0x144b
        DB 00fh                                            ; 0x1459

SEG17C  ENDS
        END
