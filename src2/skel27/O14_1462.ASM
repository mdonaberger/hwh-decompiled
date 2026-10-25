; O14_1462.ASM - MAIN16.DLL ord-14 cell [0x1462,0x1697) (565 B of 7953; seg 14 gid 0x1068, fn [0x1462,0x1477) + fn [0x149b,0x14e6) + fn [0x14e6,0x150f) + fn [0x150f,0x15bf) + fn [0x15bf,0x1697) + run [0x1477,0x149b)).
; Segment md5 54c773c0c859156a9d09401837326f38. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 18: st2 x6, st3 x12; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG14C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1462 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG14C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG14C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1462 | st3@ (1,0x4106) park @0x146f; st2@ (57,0x07b6) park @0x1463
        DB 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah ; 0x1470 | st3@ (14,0x117e) park @0x1477
        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h ; 0x147e
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 077h ; 0x148c
        DB 014h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x149a | st2@ (57,0x07b6) park @0x149c
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh ; 0x14a8 | st3@ (1,0x4106) park @0x14a9
        DB 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh ; 0x14b6 | st3@ (5,0x0b5b) park @0x14c2
        DB 000h, 000h, 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h ; 0x14c4
        DB 066h, 083h, 0f8h, 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh ; 0x14d2
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x14e0 | st2@ (57,0x07b6) park @0x14e7
        DB 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x14ee | st3@ (1,0x4106) park @0x14f3
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x14fc | st3@ (5,0x0b5b) park @0x1504
        DB 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x150a | st2@ (57,0x07b6) park @0x1510
        DB 0d8h, 0b8h, 026h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 085h ; 0x1518 | st2@ (14,0x1462) park @0x1522; st3@ (1,0x4106) park @0x151d
        DB 014h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0c7h, 046h, 0d8h, 000h, 000h, 000h, 000h ; 0x1526 | st3@ (55,0x0000) park @0x1528
        DB 0ebh, 061h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 08bh, 046h, 0d8h, 0c1h, 0e0h ; 0x1534
        DB 002h, 003h, 0d8h, 026h, 08bh, 047h, 002h, 026h, 08bh, 017h, 089h, 046h, 0fch, 089h ; 0x1542
        DB 056h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch ; 0x1550
        DB 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h ; 0x155e | st3@ (55,0x030b) park @0x1562
        DB 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e8h, 00eh, 000h, 06ah, 003h ; 0x156c
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x157a
        DB 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 066h, 0ffh, 046h ; 0x1588
        DB 0d8h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 0d8h, 077h ; 0x1596
        DB 091h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 004h, 000h, 000h, 000h, 000h, 08bh ; 0x15a4
        DB 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x15b2
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh ; 0x15c0 | st3@ (1,0x4106) park @0x15cd; st2@ (57,0x07b6) park @0x15c0
        DB 0ffh, 000h, 000h, 056h, 066h, 08bh, 046h, 00ah, 066h, 03bh, 046h, 006h, 00fh, 084h ; 0x15ce
        DB 0abh, 000h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 006h, 066h ; 0x15dc
        DB 026h, 03bh, 047h, 00ch, 076h, 041h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 00ch ; 0x15ea
        DB 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x15f8
        DB 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h ; 0x1606 | st3@ (1,0x3f8a) park @0x160c
        DB 05eh, 006h, 026h, 08bh, 047h, 00ch, 0c1h, 0e0h, 002h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x1614 | st3@ (1,0x4080) park @0x161f
        DB 000h, 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00ah, 026h, 089h, 047h ; 0x1622
        DB 008h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h ; 0x1630
        DB 089h, 047h, 004h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 030h, 0c4h ; 0x163e
        DB 05eh, 00ah, 026h, 0c4h, 05fh, 008h, 08bh, 046h, 0fah, 0c1h, 0e0h, 002h, 003h, 0d8h ; 0x164c
        DB 026h, 08bh, 047h, 002h, 026h, 08bh, 017h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h ; 0x165a
        DB 08bh, 076h, 0fah, 0c1h, 0e6h, 002h, 003h, 0deh, 026h, 089h, 047h, 002h, 026h, 089h ; 0x1668
        DB 017h, 066h, 0ffh, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h ; 0x1676
        DB 03bh, 046h, 0fah, 077h, 0c2h, 08bh, 056h, 008h, 08bh, 046h, 006h, 05eh, 08dh, 066h ; 0x1684
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                    ; 0x1692

SEG14C  ENDS
        END
