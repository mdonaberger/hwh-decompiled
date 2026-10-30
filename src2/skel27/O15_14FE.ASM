; O15_14FE.ASM - MAIN16.DLL ord-15 cell [0x14fe,0x1760) (610 B of 8028; seg 15 gid 0x1070, fn [0x14fe,0x1513) + fn [0x1513,0x1665) + fn [0x16ca,0x1760) + run [0x1665,0x16ca)).
; Segment md5 aa1aa0490c03dab9228ec23dcaf7a99f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 35: st2 x4, st3 x27, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG15C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG15C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x14fe even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG15C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG15C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x14fe | st3@ (1,0x4106) park @0x150b; st2@ (57,0x07f4) park @0x14ff
        DB 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x150c | st2@ (57,0x07f4) park @0x1514
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 06ah, 001h ; 0x151a | st3@ (1,0x4106) park @0x1521
        DB 06ah, 003h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1528 | st3@ (7,0x06ab) park @0x1531
        DB 0c4h, 008h, 048h, 08bh, 0f0h, 00bh, 0f6h, 00fh, 08ch, 01ch, 001h, 0c4h, 05eh, 006h ; 0x1536
        DB 026h, 039h, 077h, 018h, 074h, 009h, 0c4h, 05eh, 006h, 026h, 039h, 077h, 01ah, 075h ; 0x1544
        DB 04eh, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x1552 | st3@ (40,0x0c72) park @0x155c
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 039h ; 0x1560
        DB 077h, 018h, 075h, 006h, 06ah, 000h, 06ah, 000h, 0ebh, 004h, 06ah, 000h, 06ah, 001h ; 0x156e
        DB 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x157c | st3@ (40,0x0cad) park @0x1585
        DB 0c4h, 004h, 052h, 050h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh ; 0x158a | st3@ (42,0x27d6) park @0x1597
        DB 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 0e9h, 0bch, 000h, 0c4h, 05eh, 006h, 026h, 039h ; 0x1598
        DB 077h, 01ch, 074h, 009h, 0c4h, 05eh, 006h, 026h, 039h, 077h, 01eh, 075h, 035h, 0c4h ; 0x15a6
        DB 05eh, 006h, 026h, 039h, 077h, 01eh, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h ; 0x15b4
        DB 0c0h, 050h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h ; 0x15c2 | st3@ (40,0x0cad) park @0x15cd
        DB 000h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh ; 0x15d0
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0ebh, 075h, 0c4h, 05eh, 006h, 026h ; 0x15de | st3@ (42,0x2944) park @0x15df
        DB 039h, 077h, 020h, 074h, 009h, 0c4h, 05eh, 006h, 026h, 039h, 077h, 022h, 075h, 035h ; 0x15ec
        DB 0c4h, 05eh, 006h, 026h, 039h, 077h, 020h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h ; 0x15fa
        DB 033h, 0c0h, 050h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh ; 0x1608 | st3@ (40,0x0cad) park @0x1614
        DB 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h ; 0x1616
        DB 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0ebh, 02eh, 0c4h, 05eh, 006h ; 0x1624 | st3@ (42,0x2f70) park @0x1626
        DB 026h, 039h, 077h, 024h, 075h, 011h, 06ah, 001h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h ; 0x1632
        DB 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 0ebh, 011h, 08dh, 044h, 001h, 050h, 0ffh ; 0x1640 | st3@ (42,0x312b) park @0x1643
        DB 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x164e | st3@ (42,0x2a4a) park @0x1656
        DB 006h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; pre-split piece
; MINTS T3Ledger16 (readout 023): @Op15_1665$qnv - true-split at the
; additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op15_1665$qnv
@Op15_1665$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h ; 0x165c | st3@ (4,0x29ed) park @0x1665

        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h ; 0x166a | st3@ (15,0x14fe) park @0x1675; st3@ (15,0x11c2) park @0x1671; st3@ (15,0x1169) park @0x166d
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1678 | st3@ (15,0x1513) park @0x167d; st3@ (7,0x03ae) park @0x1679; st3@ (4,0x2908) park @0x1682
        DB 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1686 | st3@ (4,0x294a) park @0x1690
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1694 | st3@ (4,0x294a) park @0x169e
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x16a2
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x16b0 | st5@ (15,0x1682) park @0x16b8
        DB 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh ; 0x16be | st2@ (57,0x0846) park @0x16cb; st5@ (15,0x169e) park @0x16c8; st5@ (15,0x1690) park @0x16c0
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh ; 0x16cc | st3@ (1,0x4106) park @0x16d8
        DB 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h ; 0x16da | st3@ (55,0x0000) park @0x16e3; st5@ (15,0x16ac) park @0x16e0; st2@ (15,0x1682) park @0x16dd
        DB 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh ; 0x16e8
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h ; 0x16f6 | st3@ (34,0x0fa8) park @0x16f8
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh ; 0x1704 | st3@ (34,0x1486) park @0x1710
        DB 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x1712
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h ; 0x1720 | st3@ (34,0x0fa8) park @0x1720
        DB 046h, 0dch, 016h, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah ; 0x172e
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h ; 0x173c | st3@ (34,0x0f3c) park @0x173c
        DB 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h ; 0x174a
        DB 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh  ; 0x1758

SEG15C  ENDS
        END
