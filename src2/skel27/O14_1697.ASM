; O14_1697.ASM - MAIN16.DLL ord-14 cell [0x1697,0x1887) (496 B of 7953; seg 14 gid 0x1068, fn [0x1697,0x16f0) + fn [0x16f0,0x1717) + fn [0x1717,0x174a) + fn [0x174a,0x177d) + fn [0x177d,0x17aa) + fn [0x17aa,0x1802) + fn [0x1802,0x185e) + fn [0x185e,0x1887) - BYTE at the odd seam).
; Segment md5 54c773c0c859156a9d09401837326f38. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 30: st2 x8, st2+add x3, st3 x19; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG14C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1697 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG14C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG14C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1697 | st3@ (1,0x4106) park @0x16a4; st2@ (57,0x07b6) park @0x1698
        DB 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h ; 0x16a5
        DB 083h, 07eh, 006h, 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h ; 0x16b3 | st2@ (14,0x134b) park @0x16c0
        DB 000h, 026h, 0c7h, 007h, 053h, 013h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x16c1
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh ; 0x16cf | st3@ (5,0x07e8) park @0x16d0
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h ; 0x16dd | st3@ (1,0x3f8a) park @0x16e4
        DB 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x16eb | st2@ (57,0x07b6) park @0x16f1
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x16f9 | st3@ (1,0x4106) park @0x16fd
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh ; 0x1707 | st3@ (5,0x0aa1) park @0x170c
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x1715 | st2@ (57,0x07b6) park @0x1718
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah ; 0x1723 | st3@ (1,0x4106) park @0x1725
        DB 066h, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h ; 0x1731 | st3@ (24,0x0ec1) park @0x173c
        DB 000h, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x173f | st2@ (57,0x07b6) park @0x174b
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh, 000h ; 0x174d | st3@ (1,0x4106) park @0x1758
        DB 000h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0ffh ; 0x175b
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh ; 0x1769 | st3@ (24,0x0f0e) park @0x176f
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x1777 | st2@ (57,0x07b6) park @0x177e
        DB 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 0ffh, 076h, 00eh, 0ffh ; 0x1785 | st3@ (1,0x4106) park @0x178a
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh ; 0x1793 | st3@ (5,0x09c9) park @0x179f
        DB 000h, 000h, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x17a1 | st2@ (57,0x07b6) park @0x17ab
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h ; 0x17af | st3@ (1,0x4106) park @0x17b7
        DB 07eh, 006h, 000h, 075h, 014h, 06ah, 010h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x17bd | st3@ (1,0x402a) park @0x17c5
        DB 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 01ch, 0ffh, 076h, 008h ; 0x17cb
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h ; 0x17d9 | st3@ (5,0x06cc) park @0x17dd
        DB 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 053h, 013h, 066h, 036h, 0ffh ; 0x17e7 | st2@ (14,0x134b) park @0x17eb
        DB 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h ; 0x17f5
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh ; 0x1803 | st3@ (1,0x4106) park @0x180f; st2@ (57,0x07b6) park @0x1803
        DB 000h, 000h, 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h, 09ah, 0ffh, 0ffh ; 0x1811 | st3@ (1,0x402a) park @0x181d
        DB 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h ; 0x181f
        DB 020h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh ; 0x182d | st3@ (5,0x075a) park @0x1839
        DB 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h ; 0x183b | st2@ (14,0x134b) park @0x1847
        DB 026h, 0c7h, 007h, 053h, 013h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h ; 0x1849
        DB 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x1857 | st2@ (57,0x07b6) park @0x185f
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh ; 0x1865 | st3@ (1,0x4106) park @0x186b
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x1873 | st3@ (5,0x0841) park @0x187c
        DB 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh              ; 0x1881

SEG14C  ENDS
        END
