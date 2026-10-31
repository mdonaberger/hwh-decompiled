; O30_0739.ASM - MAIN16.DLL ord-30 cell [0x0739,0x09c2) (649 B of 7351; seg 30 gid 0x10e8, fn [0x0775,0x07f8) + fn [0x07f8,0x087c) + fn [0x087c,0x08e4) + fn [0x0908,0x09c2) + head run [0x0739,0x0775) + run [0x08e4,0x0908) - BYTE at the odd seam).
; Segment md5 573da7af315231748d5fd070225afaed. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 34: st2 x6, st2+add x4, st3 x19, st5 x5; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG30C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG30C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0739 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

SEG30C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG30C

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0739 | st3@ (4,0x294a) park @0x0743; st3@ (4,0x2908) park @0x0739
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0747 | st3@ (4,0x294a) park @0x0751
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0755
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x0763 | st5@ (30,0x0739) park @0x076b
        DB 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0771 | st2@ (57,0x20b2) park @0x0776; st5@ (30,0x0751) park @0x0773
        DB 0b8h, 02eh, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh ; 0x077f | st5@ (30,0x075f) park @0x078b; st2@ (30,0x059c) park @0x0788; st3@ (1,0x4106) park @0x0783
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh ; 0x078d | st3@ (55,0x0000) park @0x078e
        DB 076h, 00eh, 016h, 08dh, 046h, 0eeh, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x079b | st3@ (34,0x0e42) park @0x07a3
        DB 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x07a9
        DB 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h ; 0x07b7
        DB 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h ; 0x07c5
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h ; 0x07d3 | st3@ (34,0x0f3c) park @0x07d4
        DB 046h, 0eah, 004h, 083h, 056h, 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h ; 0x07e1
        DB 058h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x07ef | st2@ (57,0x20b2) park @0x07f9
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 083h ; 0x07fd | st3@ (1,0x4106) park @0x0805
        DB 07eh, 006h, 000h, 075h, 014h, 06ah, 04ch, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x080b | st3@ (1,0x402a) park @0x0813
        DB 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 048h, 09ah, 0ffh, 0ffh ; 0x0819 | st3@ (30,0x0c3a) park @0x0825
        DB 000h, 000h, 066h, 098h, 066h, 050h, 06ah, 003h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0827
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00eh ; 0x0835 | st3@ (9,0x09ac) park @0x083c
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0e2h, 00eh ; 0x0843 | st2@ (30,0x0eda) park @0x084a
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h, 047h, 018h, 03eh ; 0x0851 | st2@ (30,0x0eda) park @0x0858
        DB 00fh, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00eh, 066h, 026h, 089h, 047h, 048h, 066h ; 0x085f
        DB 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh ; 0x086d
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah ; 0x087b | st2@ (57,0x20b2) park @0x087d
        DB 0ffh, 0ffh, 000h, 000h, 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h ; 0x0889 | st3@ (1,0x4106) park @0x0889
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 041h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h ; 0x0897
        DB 000h, 000h, 026h, 0c7h, 007h, 0e2h, 00eh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah ; 0x08a5 | st2@ (30,0x0eda) park @0x08a5
        DB 000h, 000h, 026h, 0c7h, 047h, 018h, 03eh, 00fh, 06ah, 000h, 0ffh, 076h, 008h, 0ffh ; 0x08b3 | st2@ (30,0x0eda) park @0x08b3
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h ; 0x08c1 | st3@ (9,0x0a50) park @0x08c4
        DB 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x08cf | st3@ (1,0x3f8a) park @0x08d8
        DB 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah ; 0x08dd | st3@ (8,0x1a97) park @0x08e4
        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h ; 0x08eb
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x08f9 | st5@ (30,0x08e4) park @0x0906
        DB 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h ; 0x0907 | st2@ (57,0x20b2) park @0x0909
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh, 09ah, 0ffh, 0ffh ; 0x0915 | st3@ (55,0x0000) park @0x0921; st5@ (30,0x08f2) park @0x091e; st2@ (30,0x059c) park @0x091b; st3@ (1,0x4106) park @0x0916
        DB 000h, 000h, 066h, 083h, 07eh, 00ah, 000h, 075h, 055h, 06ah, 04ch, 09ah, 0ffh, 0ffh ; 0x0923 | st3@ (1,0x402a) park @0x092f
        DB 000h, 000h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h ; 0x0931
        DB 033h, 0c7h, 046h, 0e8h, 00eh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 048h ; 0x093f
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 046h, 026h, 0ffh, 077h, 044h, 0ffh, 076h, 0fch ; 0x094d
        DB 0ffh, 076h, 0fah, 00eh, 0e8h, 096h, 0feh, 083h, 0c4h, 00ch, 066h, 036h, 083h, 02eh ; 0x095b
        DB 010h, 000h, 00eh, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh ; 0x0969
        DB 046h, 0fah, 089h, 056h, 0dah, 089h, 046h, 0d8h, 0ebh, 008h, 066h, 08bh, 046h, 00ah ; 0x0977
        DB 066h, 089h, 046h, 0d8h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h, 0ffh ; 0x0985
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 066h ; 0x0993 | st3@ (9,0x0b32) park @0x0996
        DB 026h, 08bh, 047h, 048h, 0c4h, 05eh, 0d8h, 066h, 026h, 089h, 047h, 048h, 08bh, 056h ; 0x09a1
        DB 0dah, 08bh, 046h, 0d8h, 08bh, 05eh, 0dch, 036h, 089h, 01eh, 014h, 000h, 08dh, 066h ; 0x09af
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                    ; 0x09bd

SEG30C  ENDS
        END
