; O12_13B0.ASM - MAIN16.DLL ord-12 cell [0x13b0,0x1616) (614 B of 8139; seg 12 gid 0x1058, fn [0x13b0,0x1433) + fn [0x146f,0x14f2) + fn [0x14f2,0x155e) + fn [0x155e,0x15c6) + fn [0x15c6,0x1616) + run [0x1433,0x146f)).
; Segment md5 cb71a503d44326a33c103b3e897d52cc. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 35: st2 x7, st2+add x4, st3 x20, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG12C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG12C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x13b0 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG12C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG12C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah ; 0x13b0 | st2@ (57,0x073e) park @0x13b1
        DB 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x13be | st3@ (55,0x0000) park @0x13c9; st5@ (12,0x139a) park @0x13c6; st2@ (12,0x1296) park @0x13c3; st3@ (1,0x4106) park @0x13be
        DB 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h ; 0x13cc
        DB 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x13da | st3@ (34,0x0e42) park @0x13e4
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h ; 0x13e8
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh ; 0x13f6
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x1404 | st3@ (34,0x0f3c) park @0x140f
        DB 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h ; 0x1412
        DB 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h ; 0x1420
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h ; 0x142e | st3@ (4,0x2908) park @0x1433
        DB 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x143c | st3@ (4,0x294a) park @0x143d
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x144a | st3@ (4,0x294a) park @0x144b
        DB 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x1458 | st5@ (12,0x1433) park @0x1465
        DB 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x1466 | st2@ (57,0x073e) park @0x1470; st5@ (12,0x144b) park @0x146d
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h ; 0x1474 | st3@ (1,0x4106) park @0x147d
        DB 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h ; 0x1482 | st3@ (55,0x0000) park @0x1488; st5@ (12,0x1459) park @0x1485; st2@ (12,0x1296) park @0x1482
        DB 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh ; 0x1490 | st3@ (34,0x0e42) park @0x149d
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x149e
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh ; 0x14ac
        DB 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h ; 0x14ba
        DB 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h ; 0x14c8 | st3@ (34,0x0f3c) park @0x14ce
        DB 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h ; 0x14d6
        DB 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x14e4
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x14f2 | st3@ (1,0x4106) park @0x14ff; st2@ (57,0x073e) park @0x14f3
        DB 0ffh, 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 044h, 09ah, 0ffh ; 0x1500 | st3@ (1,0x402a) park @0x150d
        DB 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h ; 0x150e
        DB 074h, 030h, 066h, 06ah, 003h, 06ah, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah ; 0x151c
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h ; 0x152a | st3@ (51,0x14de) park @0x152a
        DB 000h, 000h, 026h, 0c7h, 007h, 06ch, 017h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah ; 0x1538 | st2@ (12,0x1764) park @0x1538
        DB 000h, 000h, 026h, 0c7h, 047h, 018h, 0c8h, 017h, 066h, 036h, 0ffh, 006h, 010h, 000h ; 0x1546 | st2@ (12,0x1764) park @0x1546
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h ; 0x1554 | st2@ (57,0x073e) park @0x155f
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h ; 0x1562 | st3@ (1,0x4106) park @0x156b
        DB 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h ; 0x1570
        DB 074h, 041h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h ; 0x157e | st2@ (12,0x1764) park @0x1587
        DB 06ch, 017h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h, 047h ; 0x158c | st2@ (12,0x1764) park @0x1595
        DB 018h, 0c8h, 017h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh ; 0x159a | st3@ (51,0x15da) park @0x15a6
        DB 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h ; 0x15a8
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh ; 0x15b6 | st3@ (1,0x3f8a) park @0x15ba
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x15c4 | st2@ (57,0x073e) park @0x15c7
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h, 07eh, 00ah, 000h, 075h, 00eh, 01eh ; 0x15d2 | st3@ (1,0x4106) park @0x15d4
        DB 068h, 03eh, 007h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0ebh, 008h, 066h ; 0x15e0 | st3@ (29,0x1963) park @0x15e4
        DB 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh ; 0x15ee
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh ; 0x15fc | st3@ (51,0x167e) park @0x1602
        DB 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x160a

SEG12C  ENDS
        END
