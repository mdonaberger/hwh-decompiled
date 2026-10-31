; O18_138F.ASM - MAIN16.DLL ord-18 cell [0x138f,0x1721) (914 B of 7962; seg 18 gid 0x1088, run [0x138f,0x13cb) + fn [0x13cb,0x144e) + run [0x144e,0x1490) + fn [0x1490,0x14c7) + run [0x14c7,0x1721)).
; Segment md5 e4133980c8da009cce8bf5fd64226851. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 25: st2 x4, st3 x15, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG18C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG18C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x138f ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op18_18e4$qnv:FAR
        EXTRN   @Op7_035c$qnv:FAR

SEG18C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG18C

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x138f | st3@ (4,0x294a) park @0x1399; st3@ (4,0x2908) park @0x138f
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x139d | st3@ (4,0x294a) park @0x13a7
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x13ab
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x13b9 | st5@ (18,0x138f) park @0x13c1
        DB 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x13c7 | st2@ (57,0x0f42) park @0x13cc; st5@ (18,0x13a7) park @0x13c9
        DB 0b8h, 02eh, 000h                                                                  ; 0x13d5 | st5@ (18,0x13b5) park @0x13e1; st2@ (18,0x11f2) park @0x13de
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x13d8 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x13dd | st5@ (18,0x13b5) park @0x13e1; st2@ (18,0x11f2) park @0x13de
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x13e3 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x13e8
        DB 0eeh, 050h                                                                        ; 0x13f6
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x13f8 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x13fd
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x140b
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x1419
        DB 0eeh, 050h                                                                        ; 0x1427
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1429 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x142e
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x143c
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x144a
        DD     FAR PTR @Op18_18e4$qnv                                                       ; 0x144e st3@ (18,0x18e4) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x1452 | st3@ (4,0x298c) park @0x145c
        DB 08fh, 040h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1460
        DB 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x146e
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h; 0x147c | st5@ (18,0x144e) park @0x147e
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x148a | st5@ (18,0x145c) park @0x148e; st2@ (57,0x0f42) park @0x1491
        DB 08eh, 0d8h, 0b8h, 02eh, 000h                                                     ; 0x1498
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x149d st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                    ; 0x14a2 | st2@ (18,0x11f2) park @0x14a5; st5@ (18,0x146a) park @0x14a8
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x14aa st3@ (55,0x0) EMITTED
        DB 066h, 083h, 03eh, 058h, 04fh, 000h, 074h, 010h, 08bh, 046h, 0d8h, 036h, 0a3h, 014h; 0x14af
        DB 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0ffh, 066h, 0c7h; 0x14bd
        DB 046h, 0d4h, 000h, 000h, 000h, 000h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0d0h; 0x14cb
        DB 0b9h, 014h, 000h, 0bbh, 0a9h, 016h, 066h, 02eh, 08bh, 007h, 066h, 03bh, 046h, 0d0h; 0x14d9
        DB 074h, 008h, 083h, 0c3h, 004h, 0e2h, 0f1h, 0e9h, 0efh, 000h, 003h, 0c9h, 003h, 0d9h; 0x14e7
        DB 02eh, 0ffh, 067h, 028h, 0beh, 0cfh, 000h, 08ch, 05eh, 0d6h, 0c7h, 046h, 0d4h, 042h; 0x14f5
        DB 00fh, 0e9h, 0e6h, 000h, 0beh, 0cfh, 000h, 08ch, 05eh, 0d6h, 0c7h, 046h, 0d4h, 089h; 0x1503
        DB 00fh, 0e9h, 0d8h, 000h, 0beh, 0cfh, 000h, 08ch, 05eh, 0d6h, 0c7h, 046h, 0d4h, 0cfh; 0x1511
        DB 00fh, 0e9h, 0cah, 000h, 0beh, 0ceh, 000h, 0bfh, 03dh, 000h, 0e9h, 0c1h, 000h, 0beh; 0x151f
        DB 0ceh, 000h, 0bfh, 03ch, 000h, 0e9h, 0b8h, 000h, 0beh, 0cfh, 000h, 08ch, 05eh, 0d6h; 0x152d
        DB 0c7h, 046h, 0d4h, 016h, 010h, 0e9h, 0aah, 000h, 0beh, 0cfh, 000h, 08ch, 05eh, 0d6h; 0x153b
        DB 0c7h, 046h, 0d4h, 02eh, 010h, 0e9h, 09ch, 000h, 0beh, 0ceh, 000h, 0bfh, 03eh, 000h; 0x1549
        DB 0e9h, 093h, 000h, 0beh, 0cfh, 000h, 08ch, 05eh, 0d6h, 0c7h, 046h, 0d4h, 0a5h, 010h; 0x1557
        DB 0e9h, 085h, 000h, 0beh, 0cfh, 000h, 08ch, 05eh, 0d6h, 0c7h, 046h, 0d4h, 0c1h, 010h; 0x1565
        DB 0ebh, 078h, 0beh, 0cfh, 000h, 08ch, 05eh, 0d6h, 0c7h, 046h, 0d4h, 0deh, 010h, 0ebh; 0x1573
        DB 06bh, 0beh, 0cfh, 000h, 08ch, 05eh, 0d6h, 0c7h, 046h, 0d4h, 0fch, 010h, 0ebh, 05eh; 0x1581
        DB 0beh, 0cfh, 000h, 08ch, 05eh, 0d6h, 0c7h, 046h, 0d4h, 03ch, 011h, 0ebh, 051h, 0beh; 0x158f
        DB 0cfh, 000h, 08ch, 05eh, 0d6h, 0c7h, 046h, 0d4h, 05ch, 011h, 0ebh, 044h, 0beh, 0cfh; 0x159d
        DB 000h, 08ch, 05eh, 0d6h, 0c7h, 046h, 0d4h, 07ah, 011h, 0ebh, 037h, 0beh, 0ceh, 000h; 0x15ab
        DB 0bfh, 03fh, 000h, 0ebh, 02fh, 0beh, 0ceh, 000h, 0bfh, 040h, 000h, 0ebh, 027h, 0beh; 0x15b9
        DB 0cfh, 000h, 08ch, 05eh, 0d6h, 0c7h, 046h, 0d4h, 09ch, 011h, 0ebh, 01ah, 0beh, 0cfh; 0x15c7
        DB 000h, 08ch, 05eh, 0d6h, 0c7h, 046h, 0d4h, 0b7h, 011h, 0ebh, 00dh, 0beh, 0cfh, 000h; 0x15d5
        DB 08ch, 05eh, 0d6h, 0c7h, 046h, 0d4h, 066h, 012h, 0ebh, 000h, 06ah, 01ch            ; 0x15e3
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x15ef st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 029h, 0c7h; 0x15f4
        DB 046h, 0e4h, 00eh, 000h, 057h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 056h, 0ffh, 076h; 0x1602
        DB 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 066h, 036h; 0x1610 | st3@ (18,0x0f84) park @0x1615
        DB 083h, 02eh, 010h, 000h, 003h, 0c7h, 046h, 0e4h, 006h, 000h, 0ebh, 000h, 08bh, 056h; 0x161e
        DB 0fch, 08bh, 046h, 0fah, 089h, 016h, 05ah, 04fh, 0a3h, 058h, 04fh, 0ffh, 036h, 05ah; 0x162c
        DB 04fh, 0ffh, 036h, 058h, 04fh                                                     ; 0x163a
        CALL   FAR PTR @Op7_035c$qnv                                                        ; 0x163f st3@ (7,0x35c) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0a1h, 058h, 04fh, 066h, 089h, 046h, 0f6h, 066h, 083h, 07eh; 0x1644
        DB 0f6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h           ; 0x1652
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x165e st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x1663
        DB 046h, 0e4h, 01eh, 000h, 06ah, 003h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 05eh; 0x1671
        DB 0f6h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e4h, 016h; 0x167f
        DB 000h, 0ebh, 000h, 066h, 0c7h, 006h, 058h, 04fh, 000h, 000h, 000h, 000h, 08bh, 046h; 0x168d
        DB 0d8h, 036h, 0a3h, 014h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh; 0x169b
        DB 000h, 000h, 000h, 000h, 001h, 000h, 000h, 000h, 002h, 000h, 000h, 000h, 003h, 000h; 0x16a9
        DB 000h, 000h, 004h, 000h, 000h, 000h, 005h, 000h, 000h, 000h, 006h, 000h, 000h, 000h; 0x16b7
        DB 007h, 000h, 000h, 000h, 008h, 000h, 000h, 000h, 009h, 000h, 000h, 000h, 00ah, 000h; 0x16c5
        DB 000h, 000h, 00bh, 000h, 000h, 000h, 00ch, 000h, 000h, 000h, 00dh, 000h, 000h, 000h; 0x16d3
        DB 00eh, 000h, 000h, 000h, 00fh, 000h, 000h, 000h, 010h, 000h, 000h, 000h, 011h, 000h; 0x16e1
        DB 000h, 000h, 012h, 000h, 000h, 000h, 013h, 000h, 000h, 000h, 0f9h, 014h, 0f9h, 014h; 0x16ef
        DB 007h, 015h, 015h, 015h, 023h, 015h, 02ch, 015h, 035h, 015h, 051h, 015h, 043h, 015h; 0x16fd
        DB 05ah, 015h, 068h, 015h, 075h, 015h, 082h, 015h, 08fh, 015h, 09ch, 015h, 0a9h, 015h; 0x170b
        DB 0b6h, 015h, 0beh, 015h, 0c6h, 015h, 0d3h, 015h                                    ; 0x1719

SEG18C  ENDS
        END
