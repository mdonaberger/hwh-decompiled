; O37_06C5.ASM - MAIN16.DLL ord-37 cell [0x06c5,0x098c) (711 B of 8463; seg 37 gid 0x1120, fn [0x06c5,0x07bf) + fn [0x07bf,0x098c) - BYTE at the odd seam).
; Segment md5 6adcd4586f0a2a24b5253ec25410c987. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 12: st2 x2, st3 x10; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG37C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG37C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x06c5 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG37C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG37C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h, 09ah ; 0x06c5 | st2@ (57,0x26f0) park @0x06c6
        DB 0ffh, 0ffh, 000h, 000h, 056h, 057h, 033h, 0ffh, 0c4h, 05eh, 00ah, 066h, 026h, 08bh ; 0x06d3 | st3@ (1,0x4106) park @0x06d3
        DB 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 01ch, 076h, 00ch, 01eh, 068h ; 0x06e1
        DB 00dh, 027h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 033h, 0f6h, 0ebh, 05eh ; 0x06ef | st3@ (29,0x1a6d) park @0x06f2
        DB 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0f6h, 066h, 0ffh, 076h, 0f6h, 08bh, 046h ; 0x06fd
        DB 006h, 005h, 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h ; 0x070b | st3@ (24,0x0ec1) park @0x0714
        DB 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 00fh, 0bfh, 0c6h, 066h, 089h ; 0x0719
        DB 046h, 0eeh, 066h, 0ffh, 076h, 0eeh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 09ah, 0ffh ; 0x0727 | st3@ (24,0x0ec1) park @0x0734
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 0ffh, 076h ; 0x0735
        DB 00eh, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah ; 0x0743
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 003h, 0f8h, 046h, 066h, 00fh, 0bfh, 0c6h ; 0x0751 | st3@ (11,0x098f) park @0x0751
        DB 0c4h, 05eh, 00ah, 066h, 026h, 03bh, 047h, 004h, 072h, 094h, 0ebh, 03bh, 066h, 00fh ; 0x075f
        DB 0bfh, 0c6h, 066h, 089h, 046h, 0f6h, 066h, 0ffh, 076h, 0f6h, 08bh, 046h, 006h, 005h ; 0x076d
        DB 018h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x077b | st3@ (24,0x0ec1) park @0x0782
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h, 00eh, 066h, 06ah, 000h, 0ffh, 076h ; 0x0789
        DB 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 003h, 0f8h ; 0x0797 | st3@ (11,0x098f) park @0x079c
        DB 046h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 01ch, 072h ; 0x07a5
        DB 0b7h, 08bh, 0c7h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh ; 0x07b3 | st2@ (57,0x26f0) park @0x07c0
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h, 09ah, 0ffh, 0ffh ; 0x07c1 | st3@ (1,0x4106) park @0x07cd
        DB 000h, 000h, 056h, 0c7h, 046h, 0fch, 000h, 000h, 066h, 083h, 07eh, 00ah, 000h, 075h ; 0x07cf
        DB 05bh, 0c4h, 05eh, 006h, 026h, 083h, 0bfh, 09ah, 000h, 001h, 074h, 04dh, 06ah, 001h ; 0x07dd
        DB 08bh, 046h, 006h, 005h, 028h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x07eb | st3@ (36,0x0638) park @0x07f6
        DB 000h, 083h, 0c4h, 006h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 03ah, 089h ; 0x07f9
        DB 046h, 0fah, 089h, 056h, 0f8h, 06ah, 001h, 0c4h, 05eh, 0f8h, 026h, 0ffh, 077h, 00ah ; 0x0807
        DB 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h ; 0x0815
        DB 006h, 0c4h, 05eh, 0f8h, 026h, 0c6h, 047h, 00eh, 000h, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x0823
        DB 087h, 09ah, 000h, 001h, 000h, 0e9h, 048h, 001h, 0c4h, 05eh, 006h, 026h, 08bh, 087h ; 0x0831
        DB 09ah, 000h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 006h, 026h, 03bh, 047h, 02ah, 00fh ; 0x083f
        DB 084h, 031h, 001h, 06ah, 000h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 006h, 026h, 0ffh ; 0x084d
        DB 077h, 02ah, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 000h, 001h, 083h, 0c4h, 004h ; 0x085b
        DB 06ah, 000h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 006h, 026h, 0ffh, 077h, 02ch, 0c4h ; 0x0869
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 000h, 001h, 083h, 0c4h, 004h, 06ah, 002h, 0c4h ; 0x0877
        DB 05eh, 006h, 026h, 0ffh, 0b7h, 09ah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh ; 0x0885
        DB 000h, 001h, 083h, 0c4h, 004h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 006h, 026h, 08bh ; 0x0893
        DB 047h, 02ah, 0c4h, 05eh, 006h, 026h, 089h, 087h, 09ah, 000h, 0c4h, 05eh, 006h, 026h ; 0x08a1
        DB 0ffh, 0b7h, 09ah, 000h, 08bh, 046h, 006h, 005h, 028h, 000h, 0ffh, 076h, 008h, 050h ; 0x08af
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 002h, 0c4h, 05eh, 006h, 026h ; 0x08bd | st3@ (36,0x0638) park @0x08be
        DB 0ffh, 077h, 044h, 026h, 0ffh, 077h, 042h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh ; 0x08cb
        DB 078h, 083h, 0c4h, 004h, 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0fch, 000h ; 0x08d9
        DB 083h, 0c4h, 004h, 06ah, 002h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 044h, 026h, 0ffh ; 0x08e7
        DB 077h, 042h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 078h, 083h, 0c4h, 004h, 050h ; 0x08f5
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 000h, 001h, 083h, 0c4h, 004h, 0c4h, 05eh ; 0x0903
        DB 00ah, 026h, 0c4h, 05fh, 006h, 026h, 08bh, 077h, 02ch, 06ah, 000h, 056h, 0c4h, 01eh ; 0x0911
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 0fch, 000h, 083h, 0c4h, 004h, 056h, 0c4h, 01eh, 00ch ; 0x091f
        DB 04fh, 026h, 0ffh, 09fh, 0f0h, 000h, 083h, 0c4h, 002h, 056h, 0c4h, 01eh, 00ch, 04fh ; 0x092d
        DB 026h, 0ffh, 09fh, 0f4h, 000h, 083h, 0c4h, 002h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh ; 0x093b
        DB 006h, 026h, 08bh, 047h, 02ch, 089h, 046h, 0f6h, 08bh, 046h, 008h, 08bh, 056h, 006h ; 0x0949
        DB 083h, 0c2h, 03ah, 089h, 046h, 0f4h, 089h, 056h, 0f2h, 0ffh, 076h, 0f6h, 0c4h, 05eh ; 0x0957
        DB 0f2h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x0965
        DB 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh, 0f2h, 026h, 0c6h, 047h, 00eh, 000h ; 0x0973
        DB 08bh, 046h, 0fch, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0981

SEG37C  ENDS
        END
