; O47_1838.ASM - MAIN16.DLL ord-47 cell [0x1838,0x1aa7) (623 B of 8698; seg 47 gid 0x1170, fn [0x1838,0x1876) + fn [0x1876,0x1897) + fn [0x1897,0x18b3) + fn [0x18b3,0x18f3) + fn [0x18f9,0x19cb) + run [0x18f3,0x18f9) + tail run [0x19cb,0x1aa7)).
; Segment md5 8446d580863f8479a3a6f84490b25b5d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 16: st2 x5, st3 x11; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG47C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG47C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1838 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG47C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG47C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x1838 | st3@ (1,0x4106) park @0x1845; st2@ (57,0x2c8c) park @0x1839
        DB 0ffh, 000h, 000h, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 042h ; 0x1846
        DB 000h, 083h, 0c4h, 004h, 003h, 046h, 00ah, 005h, 00bh, 000h, 08bh, 0f0h, 090h, 00eh ; 0x1854
        DB 0e8h, 011h, 000h, 005h, 00bh, 000h, 03bh, 0c6h, 07fh, 003h, 0beh, 0ffh, 0ffh, 08bh ; 0x1862
        DB 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh ; 0x1870 | st2@ (57,0x2c8c) park @0x1877
        DB 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 09ah, 0ffh, 0ffh, 000h ; 0x187e | st3@ (48,0x108d) park @0x1889; st3@ (1,0x4106) park @0x1883
        DB 000h, 08bh, 0f0h, 04eh, 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x188c | st2@ (57,0x2c8c) park @0x1898
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x189a | st3@ (1,0x4106) park @0x18a4
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 01ah, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x18a8 | st2@ (57,0x2c8c) park @0x18b4
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x18b6 | st3@ (1,0x4106) park @0x18c0
        DB 066h, 083h, 03eh, 04ch, 04fh, 000h, 074h, 027h, 0c4h, 01eh, 04ch, 04fh, 026h, 083h ; 0x18c4
        DB 07fh, 014h, 001h, 075h, 01ch, 090h, 00eh, 0e8h, 07eh, 004h, 0ffh, 076h, 00ah, 0ffh ; 0x18d2
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 038h, 0f7h, 083h, 0c4h, 006h, 0b8h, 001h ; 0x18e0
        DB 000h, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x18ee | st2@ (57,0x2c8c) park @0x18fa
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h, 09ah, 0ffh, 0ffh, 000h ; 0x18fc | st3@ (1,0x4106) park @0x1907
        DB 000h, 056h, 057h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 017h, 089h, 046h, 0fch, 0bfh ; 0x190a
        DB 0ffh, 0ffh, 0c6h, 046h, 0fbh, 000h, 066h, 0c7h, 046h, 0f6h, 000h, 000h, 000h, 000h ; 0x1918
        DB 033h, 0f6h, 033h, 0ffh, 0c6h, 046h, 0fbh, 000h, 0ebh, 019h, 057h, 0ffh, 076h, 008h ; 0x1926
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0d4h, 006h, 083h, 0c4h, 006h, 03bh, 046h, 0fch ; 0x1934
        DB 075h, 004h, 0c6h, 046h, 0fbh, 001h, 047h, 083h, 0ffh, 007h, 07dh, 006h, 080h, 07eh ; 0x1942
        DB 0fbh, 000h, 074h, 0dch, 0c4h, 05eh, 00ah, 026h, 083h, 07fh, 017h, 000h, 075h, 005h ; 0x1950
        DB 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 074h, 009h, 0c6h, 046h, 0fbh ; 0x195e
        DB 001h, 0c7h, 046h, 0fch, 000h, 000h, 080h, 07eh, 0fbh, 000h, 075h, 053h, 0ebh, 00eh ; 0x196c
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 075h, 002h, 083h, 0c4h, 004h ; 0x197a
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh, 018h, 000h, 07fh, 0e8h, 033h, 0f6h, 0ebh, 016h ; 0x1988
        DB 046h, 083h, 0feh, 007h, 07ch, 010h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x1996
        DB 0e8h, 0b4h, 002h, 083h, 0c4h, 004h, 033h, 0f6h, 056h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x19a4
        DB 006h, 090h, 00eh, 0e8h, 085h, 006h, 083h, 0c4h, 006h, 089h, 056h, 0f8h, 089h, 046h ; 0x19b2
        DB 0f6h, 066h, 08bh, 046h, 0f6h, 066h, 03bh, 046h, 00ah, 075h, 0cbh, 080h, 07eh, 0fbh ; 0x19c0
        DB 000h, 00fh, 084h, 055h, 0ffh, 0c4h, 05eh, 00ah, 026h, 083h, 07fh, 017h, 000h, 075h ; 0x19ce
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 074h, 079h, 0c4h, 05eh ; 0x19dc
        DB 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x19ea | st3@ (40,0x0cad) park @0x19f4
        DB 083h, 0c4h, 004h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 0c4h, 05eh, 0f2h, 026h, 083h ; 0x19f8
        DB 07fh, 017h, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h ; 0x1a06
        DB 075h, 028h, 08ah, 046h, 00eh, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h ; 0x1a14
        DB 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 0ffh ; 0x1a22 | st3@ (40,0x0cad) park @0x1a26
        DB 036h, 08eh, 02ch, 0ffh, 036h, 08ch, 02ch, 00eh, 0e8h, 0beh, 0feh, 083h, 0c4h, 00ah ; 0x1a30
        DB 06ah, 001h, 06ah, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 052h, 050h ; 0x1a3e | st3@ (12,0x0641) park @0x1a43
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh ; 0x1a4c | st3@ (43,0x0362) park @0x1a58
        DB 000h, 000h, 083h, 0c4h, 00ah, 0ebh, 03dh, 080h, 07eh, 0fbh, 000h, 074h, 016h, 08ah ; 0x1a5a
        DB 046h, 00eh, 050h, 08dh, 045h, 0ffh, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x1a68
        DB 00eh, 0e8h, 089h, 000h, 083h, 0c4h, 008h, 080h, 07eh, 00eh, 000h, 075h, 01bh, 06ah ; 0x1a76
        DB 001h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah ; 0x1a84
        DB 026h, 0ffh, 077h, 008h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 05fh, 05eh ; 0x1a92 | st3@ (43,0x0362) park @0x1a97
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh        ; 0x1aa0

SEG47C  ENDS
        END
