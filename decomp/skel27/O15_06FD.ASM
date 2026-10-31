; O15_06FD.ASM - MAIN16.DLL ord-15 cell [0x06fd,0x0959) (604 B of 8028; seg 15 gid 0x1070, fn [0x06fd,0x0780) + fn [0x0780,0x0816) + fn [0x0816,0x087e) + fn [0x08a2,0x0959) + run [0x087e,0x08a2) - BYTE at the odd seam).
; Segment md5 aa1aa0490c03dab9228ec23dcaf7a99f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 29: st2 x6, st2+add x4, st3 x16, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG15C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG15C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x06fd ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG15C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG15C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h, 09ah ; 0x06fd | st2@ (57,0x07d4) park @0x06fe
        DB 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh, 000h ; 0x070b | st3@ (55,0x0000) park @0x0716; st5@ (15,0x06e7) park @0x0713; st2@ (15,0x0524) park @0x0710; st3@ (1,0x4106) park @0x070b
        DB 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh ; 0x0719
        DB 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 0ffh ; 0x0727 | st3@ (34,0x0e42) park @0x072b
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 028h ; 0x0735
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh ; 0x0743
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x0751 | st3@ (34,0x0f3c) park @0x075c
        DB 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h ; 0x075f
        DB 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h ; 0x076d
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x077b | st2@ (57,0x07d4) park @0x0781
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00eh, 066h, 083h ; 0x0789 | st3@ (1,0x4106) park @0x078d
        DB 07eh, 006h, 000h, 075h, 014h, 06ah, 04ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0797 | st3@ (1,0x402a) park @0x079f
        DB 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 055h, 056h, 0ffh, 076h ; 0x07a5
        DB 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 098h ; 0x07b3 | st3@ (15,0x0c1e) park @0x07b8
        DB 066h, 050h, 06ah, 001h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x07c1
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00eh, 0c4h, 05eh, 006h, 026h ; 0x07cf | st3@ (9,0x09ac) park @0x07d2
        DB 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 02dh, 00eh, 0c4h, 05eh, 006h, 026h ; 0x07dd | st2@ (15,0x0e25) park @0x07e0
        DB 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h, 047h, 018h, 089h, 00eh, 0c4h, 05eh, 006h ; 0x07eb | st2@ (15,0x0e25) park @0x07ee
        DB 026h, 089h, 077h, 048h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 042h, 001h, 066h, 036h ; 0x07f9
        DB 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 05eh, 01fh, 05dh, 04dh ; 0x0807
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x0815 | st2@ (57,0x07d4) park @0x0817
        DB 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h ; 0x0823 | st3@ (1,0x4106) park @0x0823
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 041h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h ; 0x0831
        DB 000h, 000h, 026h, 0c7h, 007h, 02dh, 00eh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah ; 0x083f | st2@ (15,0x0e25) park @0x083f
        DB 000h, 000h, 026h, 0c7h, 047h, 018h, 089h, 00eh, 06ah, 000h, 0ffh, 076h, 008h, 0ffh ; 0x084d | st2@ (15,0x0e25) park @0x084d
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h ; 0x085b | st3@ (9,0x0a50) park @0x085e
        DB 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x0869 | st3@ (1,0x3f8a) park @0x0872
        DB 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah ; 0x0877 | st3@ (8,0x1a69) park @0x087e
        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h ; 0x0885
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x0893 | st5@ (15,0x087e) park @0x08a0
        DB 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h ; 0x08a1 | st2@ (57,0x07d4) park @0x08a3
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh ; 0x08af | st3@ (55,0x0000) park @0x08bb; st5@ (15,0x088c) park @0x08b8; st2@ (15,0x0524) park @0x08b5; st3@ (1,0x4106) park @0x08b0
        DB 000h, 000h, 066h, 083h, 07eh, 00ah, 000h, 075h, 054h, 06ah, 04ah, 09ah, 0ffh, 0ffh ; 0x08bd | st3@ (1,0x402a) park @0x08c9
        DB 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h ; 0x08cb
        DB 032h, 0c7h, 046h, 0e8h, 00eh, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 048h, 0c4h ; 0x08d9
        DB 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 0ffh, 076h, 0fch, 0ffh ; 0x08e7
        DB 076h, 0fah, 00eh, 0e8h, 085h, 0feh, 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h ; 0x08f5
        DB 000h, 00eh, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h ; 0x0903
        DB 0fah, 089h, 056h, 0dah, 089h, 046h, 0d8h, 0ebh, 008h, 066h, 08bh, 046h, 00ah, 066h ; 0x0911
        DB 089h, 046h, 0d8h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x091f
        DB 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 08bh ; 0x092d | st3@ (9,0x0b32) park @0x092f
        DB 047h, 048h, 0c4h, 05eh, 0d8h, 026h, 089h, 047h, 048h, 08bh, 056h, 0dah, 08bh, 046h ; 0x093b
        DB 0d8h, 08bh, 05eh, 0dch, 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0949
        DB 04dh, 0cbh                                      ; 0x0957

SEG15C  ENDS
        END
