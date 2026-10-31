; O47_04F9.ASM - MAIN16.DLL ord-47 cell [0x04f9,0x082c) (819 B of 8698; seg 47 gid 0x1170, fn [0x061a,0x082c) + head run [0x04f9,0x061a) - BYTE at the odd seam).
; Segment md5 8446d580863f8479a3a6f84490b25b5d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 22: st2 x2, st2+add x1, st3 x16, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG47C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG47C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x04f9 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG47C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG47C

        DB 001h, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 0d0h, 000h, 000h, 002h, 0c4h, 05eh, 006h ; 0x04f9
        DB 026h, 0c7h, 087h, 0ceh, 000h, 05fh, 001h, 033h, 0f6h, 0ebh, 011h, 08bh, 0c6h, 0c1h ; 0x0507
        DB 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 087h, 0d2h, 000h, 032h, 046h ; 0x0515
        DB 083h, 0feh, 006h, 07ch, 0eah, 033h, 0f6h, 0ebh, 011h, 08bh, 0c6h, 0c1h, 0e0h, 002h ; 0x0523
        DB 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 087h, 0b6h, 000h, 032h, 046h, 083h, 0feh ; 0x0531
        DB 007h, 07ch, 0eah, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 04bh, 089h, 046h ; 0x053f
        DB 0fch, 089h, 056h, 0fah, 068h, 0b9h, 003h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00ah ; 0x054d
        DB 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h ; 0x055b
        DB 006h, 0c4h, 05eh, 0fah, 026h, 0c6h, 047h, 00eh, 000h, 033h, 0f6h, 0ebh, 019h, 08bh ; 0x0569
        DB 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 087h, 084h, 000h ; 0x0577
        DB 000h, 000h, 026h, 0c7h, 087h, 082h, 000h, 000h, 000h, 046h, 083h, 0feh, 007h, 07ch ; 0x0585
        DB 0e2h, 033h, 0f6h, 0ebh, 019h, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h ; 0x0593
        DB 0d8h, 026h, 0c7h, 087h, 0a0h, 000h, 000h, 000h, 026h, 0c7h, 087h, 09eh, 000h, 000h ; 0x05a1
        DB 000h, 046h, 083h, 0feh, 006h, 07ch, 0e2h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x05af
        DB 00eh, 0e8h, 040h, 008h, 083h, 0c4h, 004h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh ; 0x05bd
        DB 056h, 008h, 08bh, 046h, 006h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh ; 0x05cb | st3@ (47,0x213e) park @0x05d8
        DB 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh ; 0x05d9 | st3@ (47,0x213e) park @0x05e6
        DB 0ffh, 000h, 000h, 08fh, 040h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x05e7
        DB 000h, 000h, 000h, 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h ; 0x05f5
        DB 000h, 005h, 000h, 0ffh, 0ffh, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x0603 | st5@ (47,0x05d8) park @0x0608
        DB 0ffh, 016h, 000h, 005h, 000h, 0ffh, 0ffh, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x0611 | st2@ (57,0x2c8c) park @0x061b; st5@ (47,0x05e6) park @0x0618
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h ; 0x061f | st3@ (1,0x4106) park @0x0628
        DB 057h, 08bh, 076h, 00ah, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x062d | st3@ (55,0x0000) park @0x0638; st5@ (47,0x05f4) park @0x0635; st2@ (47,0x0000) park @0x0632
        DB 000h, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 00fh, 084h ; 0x063b
        DB 0d1h, 001h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h ; 0x0649 | st2@ (47,0x215a) park @0x0652
        DB 062h, 021h, 033h, 0ffh, 0ebh, 072h, 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h ; 0x0657
        DB 003h, 0d8h, 026h, 08bh, 087h, 082h, 000h, 026h, 00bh, 087h, 084h, 000h, 074h, 05bh ; 0x0665
        DB 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 08bh, 087h, 084h ; 0x0673
        DB 000h, 026h, 08bh, 097h, 082h, 000h, 089h, 046h, 0fch, 089h, 056h, 0fah, 066h, 083h ; 0x0681
        DB 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah ; 0x068f
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h ; 0x069d | st3@ (55,0x030b) park @0x069d
        DB 006h, 010h, 000h, 0c7h, 046h, 0e4h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh ; 0x06ab
        DB 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h ; 0x06b9
        DB 0c7h, 046h, 0e4h, 006h, 000h, 0ebh, 000h, 047h, 083h, 0ffh, 007h, 07ch, 089h, 033h ; 0x06c7
        DB 0ffh, 0ebh, 072h, 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h ; 0x06d5
        DB 08bh, 087h, 09eh, 000h, 026h, 00bh, 087h, 0a0h, 000h, 074h, 05bh, 08bh, 0c7h, 0c1h ; 0x06e3
        DB 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 08bh, 087h, 0a0h, 000h, 026h, 08bh ; 0x06f1
        DB 097h, 09eh, 000h, 089h, 046h, 0f8h, 089h, 056h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h ; 0x06ff
        DB 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h ; 0x070d | st3@ (55,0x030b) park @0x0718
        DB 000h, 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h ; 0x071b
        DB 0c7h, 046h, 0e4h, 01eh, 000h, 06ah, 003h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h ; 0x0729
        DB 05eh, 0f6h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e4h ; 0x0737
        DB 016h, 000h, 0ebh, 000h, 047h, 083h, 0ffh, 006h, 07ch, 089h, 066h, 0c7h, 006h, 08ch ; 0x0745
        DB 02ch, 000h, 000h, 000h, 000h, 06ah, 002h, 08bh, 046h, 006h, 005h, 078h, 000h, 0ffh ; 0x0753
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh ; 0x0761 | st3@ (12,0x1916) park @0x0765
        DB 046h, 006h, 005h, 06eh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x076f | st3@ (12,0x1916) park @0x0779
        DB 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 064h, 000h, 0ffh, 076h, 008h ; 0x077d
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h ; 0x078b | st3@ (12,0x1916) park @0x078d
        DB 005h, 05ah, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0799 | st3@ (12,0x1916) park @0x07a1
        DB 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 04bh, 000h, 0ffh, 076h, 008h, 050h, 09ah ; 0x07a7
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 03ch ; 0x07b5 | st3@ (12,0x1d01) park @0x07b5
        DB 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah ; 0x07c3 | st3@ (12,0x1d01) park @0x07c9
        DB 002h, 08bh, 046h, 006h, 005h, 030h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x07d1 | st3@ (48,0x0a42) park @0x07dd
        DB 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 01ch, 000h, 0ffh ; 0x07df
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 000h, 0ffh ; 0x07ed | st3@ (34,0x0f3c) park @0x07f1
        DB 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h ; 0x07fb | st3@ (48,0x1cd0) park @0x0801
        DB 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh ; 0x0809 | st3@ (1,0x3f8a) park @0x0815
        DB 000h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 0d8h, 036h, 0a3h, 014h, 000h, 05fh, 05eh ; 0x0817
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh        ; 0x0825

SEG47C  ENDS
        END
