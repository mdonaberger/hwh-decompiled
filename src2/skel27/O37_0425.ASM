; O37_0425.ASM - MAIN16.DLL ord-37 cell [0x0425,0x06c5) (672 B of 8463; seg 37 gid 0x1120, fn [0x05ee,0x06c5) + head run [0x0425,0x05ee) - BYTE at the odd seam).
; Segment md5 6adcd4586f0a2a24b5253ec25410c987. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 14: st2 x1, st2+add x1, st3 x12; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG37C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG37C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0425 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG37C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG37C

        DB 01eh, 068h, 0f8h, 026h, 016h, 08dh, 046h, 0b2h, 050h, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x0425
        DB 0ffh, 09fh, 038h, 001h, 083h, 0c4h, 008h, 0c7h, 046h, 0c0h, 024h, 000h, 0c7h, 046h ; 0x0433
        DB 0c4h, 02dh, 000h, 0c7h, 046h, 0c6h, 001h, 000h, 083h, 04eh, 0cah, 010h, 068h, 0ffh ; 0x0441
        DB 0f3h, 016h, 08dh, 046h, 0b2h, 050h, 08bh, 046h, 006h, 005h, 049h, 000h, 0ffh, 076h ; 0x044f
        DB 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 0c7h, 046h, 0b2h, 000h ; 0x045d | st3@ (34,0x0964) park @0x0460
        DB 0d9h, 0c7h, 046h, 0b4h, 000h, 0e7h, 0c7h, 046h, 0b6h, 000h, 041h, 016h, 08dh, 046h ; 0x046b
        DB 0b2h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 010h, 015h, 083h ; 0x0479
        DB 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 012h, 0c4h, 05eh, 006h, 026h, 089h ; 0x0487
        DB 087h, 09eh, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 012h, 0c4h, 05eh, 006h, 026h ; 0x0495
        DB 003h, 047h, 00eh, 0c4h, 05eh, 006h, 026h, 089h, 087h, 0a2h, 000h, 0c4h, 05eh, 006h ; 0x04a3
        DB 026h, 08bh, 047h, 010h, 0c4h, 05eh, 006h, 026h, 089h, 087h, 0a0h, 000h, 0c4h, 05eh ; 0x04b1
        DB 006h, 026h, 08bh, 047h, 010h, 0c4h, 05eh, 006h, 026h, 003h, 047h, 00ch, 0c4h, 05eh ; 0x04bf
        DB 006h, 026h, 089h, 087h, 0a4h, 000h, 033h, 0f6h, 0ebh, 073h, 068h, 0a6h, 000h, 09ah ; 0x04cd
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh ; 0x04db | st3@ (1,0x402a) park @0x04db
        DB 0c2h, 074h, 031h, 0c7h, 046h, 0e8h, 00eh, 000h, 08bh, 046h, 006h, 005h, 09eh, 000h ; 0x04e9
        DB 0ffh, 076h, 008h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 0fch, 0ffh ; 0x04f7
        DB 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 066h, 036h, 083h, 02eh ; 0x0505 | st3@ (11,0x025c) park @0x0508
        DB 010h, 000h, 019h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh ; 0x0513
        DB 046h, 0fah, 089h, 056h, 0dah, 089h, 046h, 0d8h, 066h, 08bh, 046h, 0d8h, 066h, 089h ; 0x0521
        DB 046h, 0d4h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h, 08bh, 046h, 006h, 005h, 018h, 000h ; 0x052f
        DB 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 046h, 083h ; 0x053d | st3@ (5,0x095b) park @0x0542
        DB 0feh, 017h, 07ch, 088h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 044h, 026h, 0ffh, 077h ; 0x054b
        DB 042h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 068h, 083h, 0c4h, 004h, 0c4h, 05eh ; 0x0559
        DB 006h, 026h, 0ffh, 077h, 053h, 026h, 0ffh, 077h, 051h, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x0567
        DB 0ffh, 05fh, 068h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 079h, 026h ; 0x0575
        DB 0ffh, 077h, 077h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 068h, 083h, 0c4h, 004h ; 0x0583
        DB 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 087h, 096h, 000h, 000h, 000h, 000h, 000h, 0c4h ; 0x0591
        DB 05eh, 006h, 026h, 0c7h, 087h, 09ah, 000h, 001h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h ; 0x059f
        DB 087h, 095h, 000h, 001h, 0c4h, 05eh, 006h, 026h, 0c6h, 087h, 09ch, 000h, 000h, 0c4h ; 0x05ad
        DB 05eh, 006h, 026h, 0c6h, 087h, 09dh, 000h, 000h, 06ah, 001h, 0ffh, 076h, 008h, 0ffh ; 0x05bb
        DB 076h, 006h, 090h, 00eh, 0e8h, 0f8h, 004h, 083h, 0c4h, 006h, 066h, 036h, 0ffh, 006h ; 0x05c9
        DB 010h, 000h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08bh, 056h, 008h, 08bh, 046h ; 0x05d7
        DB 006h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x05e5 | st2@ (57,0x26f0) park @0x05ef
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh ; 0x05f3 | st3@ (1,0x4106) park @0x05fb
        DB 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h, 000h, 00fh ; 0x0601
        DB 084h, 0aeh, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h ; 0x060f | st2@ (37,0x2081) park @0x0619
        DB 007h, 089h, 020h, 08bh, 046h, 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 0c4h ; 0x061d
        DB 05eh, 006h, 026h, 0c4h, 05fh, 018h, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 06ah ; 0x062b
        DB 002h, 08bh, 046h, 006h, 005h, 06fh, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x0639 | st3@ (21,0x02f7) park @0x0645
        DB 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 049h, 000h, 0ffh ; 0x0647
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh ; 0x0655 | st3@ (21,0x02f7) park @0x0659
        DB 046h, 006h, 005h, 03ah, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x0663 | st3@ (12,0x1d01) park @0x066d
        DB 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h, 005h, 028h, 000h, 0ffh, 076h, 008h ; 0x0671
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 08bh, 046h, 006h ; 0x067f | st3@ (36,0x05bd) park @0x0681
        DB 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x068d | st3@ (38,0x0235) park @0x0695
        DB 006h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x069b | st3@ (48,0x1cd0) park @0x06a5
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h ; 0x06a9
        DB 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x06b7 | st3@ (1,0x3f8a) park @0x06b9

SEG37C  ENDS
        END
