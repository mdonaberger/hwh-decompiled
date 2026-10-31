; O15_0499.ASM - MAIN16.DLL ord-15 cell [0x0499,0x06fd) (612 B of 8028; seg 15 gid 0x1070, fn [0x0499,0x04c6) + fn [0x04c6,0x04ef) + fn [0x04ef,0x0524) + fn [0x056c,0x0602) + fn [0x063e,0x06c1) + run [0x0524,0x056c) + run [0x0602,0x063e) + tail run [0x06c1,0x06fd) - BYTE at the odd seam).
; Segment md5 aa1aa0490c03dab9228ec23dcaf7a99f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 41: st2 x7, st3 x25, st5 x9; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG15C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG15C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0499 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG15C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG15C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x0499 | st3@ (1,0x4106) park @0x04a6; st2@ (57,0x07b6) park @0x049a
        DB 0ffh, 000h, 000h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh ; 0x04a7
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 01fh ; 0x04b5 | st3@ (5,0x0cd2) park @0x04bb
        DB 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x04c3 | st2@ (57,0x07b6) park @0x04c7
        DB 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x04d1 | st3@ (1,0x4106) park @0x04d3
        DB 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh ; 0x04df | st3@ (5,0x0d30) park @0x04e4
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x04ed | st2@ (57,0x07b6) park @0x04f0
        DB 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah ; 0x04fb | st3@ (1,0x4106) park @0x04fd
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x0509 | st3@ (5,0x0b5b) park @0x0516
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh ; 0x0517 | st3@ (4,0x2908) park @0x0524
        DB 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh ; 0x0525 | st3@ (4,0x294a) park @0x0532
        DB 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh ; 0x0533 | st3@ (4,0x294a) park @0x0540
        DB 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0541
        DB 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h ; 0x054f | st5@ (15,0x0524) park @0x055a
        DB 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh ; 0x055d | st5@ (15,0x0540) park @0x056a; st5@ (15,0x0532) park @0x0562
        DB 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h ; 0x056b | st2@ (57,0x07d4) park @0x056d
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh ; 0x0579 | st3@ (55,0x0000) park @0x0585; st5@ (15,0x054e) park @0x0582; st2@ (15,0x0524) park @0x057f; st3@ (1,0x4106) park @0x057a
        DB 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h ; 0x0587
        DB 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c7h, 046h ; 0x0595 | st3@ (34,0x0fa8) park @0x059a
        DB 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0eeh, 050h ; 0x05a3
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh ; 0x05b1 | st3@ (34,0x1486) park @0x05b2
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh ; 0x05bf | st3@ (34,0x0fa8) park @0x05c2
        DB 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h ; 0x05cd
        DB 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh ; 0x05db | st3@ (34,0x0f3c) park @0x05de
        DB 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h ; 0x05e9
        DB 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h ; 0x05f7 | st3@ (4,0x2908) park @0x0602
        DB 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h ; 0x0605 | st3@ (4,0x294a) park @0x060c
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h ; 0x0613 | st3@ (4,0x294a) park @0x061a
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h ; 0x0621
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh ; 0x062f | st5@ (15,0x061a) park @0x063c; st5@ (15,0x0602) park @0x0634
        DB 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h ; 0x063d | st2@ (57,0x07d4) park @0x063f
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh ; 0x064b | st3@ (55,0x0000) park @0x0657; st5@ (15,0x0628) park @0x0654; st2@ (15,0x0524) park @0x0651; st3@ (1,0x4106) park @0x064c
        DB 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh ; 0x0659
        DB 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0667 | st3@ (34,0x0e42) park @0x0672
        DB 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x0675
        DB 0e7h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch ; 0x0683
        DB 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh ; 0x0691 | st3@ (34,0x0f3c) park @0x069d
        DB 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h ; 0x069f
        DB 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh ; 0x06ad
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh ; 0x06bb | st3@ (4,0x2908) park @0x06c1
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h ; 0x06c9 | st3@ (4,0x294a) park @0x06cb
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h ; 0x06d7 | st3@ (4,0x294a) park @0x06d9
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x06e5
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh ; 0x06f3 | st5@ (15,0x06d9) park @0x06fb; st5@ (15,0x06c1) park @0x06f3

SEG15C  ENDS
        END
