; O14_05E7.ASM - MAIN16.DLL ord-14 cell [0x05e7,0x07d7) (496 B of 7953; seg 14 gid 0x1068, fn [0x05e8,0x05fd) + fn [0x0646,0x06dc) + fn [0x0718,0x079b) + head run [0x05e7,0x05e8) + run [0x05fd,0x0646) + run [0x06dc,0x0718) + tail run [0x079b,0x07d7) - BYTE at the odd seam).
; Segment md5 54c773c0c859156a9d09401837326f38. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 34: st2 x5, st3 x20, st5 x9; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG14C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG14C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x05e7 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG14C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG14C

        DB 000h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x05e7 | st2@ (57,0x2e48) park @0x05e9
        DB 0ffh, 0ffh, 000h, 000h, 01fh, 05dh, 04dh, 0cbh, 000h, 0ffh, 0ffh, 000h, 000h, 004h ; 0x05f5 | st3@ (4,0x2908) park @0x05fe; st3@ (1,0x4106) park @0x05f5
        DB 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h ; 0x0603 | st3@ (4,0x294a) park @0x060c
        DB 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h ; 0x0611 | st3@ (4,0x294a) park @0x061a
        DB 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h ; 0x061f
        DB 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h ; 0x062d | st5@ (14,0x05fe) park @0x0634
        DB 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh ; 0x063b | st2@ (57,0x07b6) park @0x0647; st5@ (14,0x061a) park @0x0644; st5@ (14,0x060c) park @0x063c
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h ; 0x0649 | st3@ (1,0x4106) park @0x0654
        DB 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h ; 0x0657 | st3@ (55,0x0000) park @0x065f; st5@ (14,0x0628) park @0x065c; st2@ (14,0x05fe) park @0x0659
        DB 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h ; 0x0665
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh ; 0x0673 | st3@ (34,0x0fa8) park @0x0674
        DB 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0681 | st3@ (34,0x1486) park @0x068c
        DB 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh ; 0x068f | st3@ (34,0x0fa8) park @0x069c
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h ; 0x069d
        DB 0dch, 016h, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh ; 0x06ab | st3@ (34,0x0f3c) park @0x06b8
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah ; 0x06b9
        DB 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah ; 0x06c7
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh ; 0x06d5 | st3@ (4,0x2908) park @0x06dc
        DB 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h ; 0x06e3 | st3@ (4,0x294a) park @0x06e6
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h ; 0x06f1 | st3@ (4,0x294a) park @0x06f4
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h ; 0x06ff
        DB 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh ; 0x070d | st2@ (57,0x07b6) park @0x0719; st5@ (14,0x06f4) park @0x0716; st5@ (14,0x06dc) park @0x070e
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h ; 0x071b | st3@ (1,0x4106) park @0x0726
        DB 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h ; 0x0729 | st3@ (55,0x0000) park @0x0731; st5@ (14,0x0702) park @0x072e; st2@ (14,0x05fe) park @0x072b
        DB 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x0737
        DB 00ah, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x0745 | st3@ (34,0x0e42) park @0x074c
        DB 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h, 0feh, 083h, 0c4h ; 0x0753
        DB 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h ; 0x0761
        DB 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x076f | st3@ (34,0x0f3c) park @0x0777
        DB 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h, 0ech, 000h ; 0x077d
        DB 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh ; 0x078b
        DB 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x0799 | st3@ (4,0x294a) park @0x07a5; st3@ (4,0x2908) park @0x079b
        DB 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x07a7 | st3@ (4,0x294a) park @0x07b3
        DB 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x07b5
        DB 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h ; 0x07c3 | st5@ (14,0x079b) park @0x07cd
        DB 005h, 000h, 004h, 000h, 0ffh, 0ffh              ; 0x07d1 | st5@ (14,0x07b3) park @0x07d5

SEG14C  ENDS
        END
