; O51_0746.ASM - MAIN16.DLL ord-51 cell [0x0746,0x096c) (550 B of 8014; seg 51 gid 0x1190, fn [0x0746,0x07d9) + fn [0x07d9,0x0854) + fn [0x0854,0x0877) + fn [0x0877,0x096c)).
; Segment md5 77bea988b5c883a046c51464f2bf1f22. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 12: st2 x4, st3 x8; far-call sites 0; import sites 4.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and 5 import records, ALL PARKED RAW
; (G2 debt ledger; zero EMITTED import fixups -- the [KERNEL, USER, WIN87EM]
; modref census is untouched by construction; census reconciled vs
; segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG51C block in
; S27CUT-A.RSP as the wave-W3E group AFTER the wave-W3D group (uniform cost-rank
; order; after the W3A/W3B/W2/W3C/W3D groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG51C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0746 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG51C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG51C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01ch, 000h, 09ah ; 0x0746 | st2@ (57,0x3660) park @0x0747
        DB 0ffh, 0ffh, 000h, 000h, 066h, 0c7h, 046h, 0f8h, 000h, 000h, 000h, 000h, 06ah, 005h ; 0x0754 | st3@ (1,0x4106) park @0x0754
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 094h, 005h, 083h, 0c4h, 002h, 089h, 046h ; 0x0762
        DB 0f6h, 0c4h, 05eh, 008h, 026h, 0c6h, 007h, 000h, 0ffh, 076h, 006h, 01eh, 068h, 04dh ; 0x0770
        DB 037h, 016h, 08dh, 046h, 0e2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah ; 0x077e | st3@ import mr2 ord420 park @0x0785
        DB 01eh, 068h, 052h, 037h, 016h, 08dh, 046h, 0e2h, 050h, 01eh, 068h, 057h, 037h, 0ffh ; 0x078c
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 00ch, 01eh, 068h, 058h, 037h, 09ah, 0ffh ; 0x079a | st3@ import mr1 ord128 park @0x07a7
        DB 0ffh, 000h, 000h, 066h, 098h, 066h, 089h, 046h, 0f8h, 0c7h, 046h, 0fch, 000h, 000h ; 0x07a8
        DB 0c4h, 05eh, 008h, 003h, 05eh, 0f8h, 026h, 0c6h, 007h, 000h, 0ffh, 076h, 0f6h, 0c4h ; 0x07b6
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 094h, 005h, 083h, 0c4h, 002h, 08bh, 046h, 0fch ; 0x07c4
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech ; 0x07d2 | st2@ (57,0x3660) park @0x07da
        DB 01eh, 08eh, 0d8h, 0b8h, 016h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 0beh, 001h ; 0x07e0 | st3@ (1,0x4106) park @0x07e7
        DB 000h, 06ah, 005h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 094h, 005h, 083h, 0c4h ; 0x07ee
        DB 002h, 089h, 046h, 0fch, 0ffh, 076h, 006h, 01eh, 068h, 065h, 037h, 016h, 08dh, 046h ; 0x07fc
        DB 0e8h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ah, 01eh, 068h, 06ah, 037h ; 0x080a | st3@ import mr2 ord420 park @0x080d
        DB 016h, 08dh, 046h, 0e8h, 050h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 01eh, 068h, 06fh ; 0x0818
        DB 037h, 09ah, 0ffh, 0ffh, 000h, 000h, 00bh, 0c0h, 074h, 002h, 033h, 0f6h, 0ffh, 076h ; 0x0826 | st3@ import mr1 ord129 park @0x0828
        DB 0fch, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 094h, 005h, 083h, 0c4h, 002h, 00bh ; 0x0834
        DB 0f6h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 05eh, 08dh, 066h, 0feh ; 0x0842
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0850 | st2@ (57,0x3660) park @0x0855
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 01eh, 068h, 07ch, 037h, 068h, 0b8h, 003h ; 0x085e | st3@ (1,0x4106) park @0x0861
        DB 00eh, 0e8h, 069h, 0ffh, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh ; 0x086c | st2@ (57,0x3660) park @0x0878
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h, 09ah, 0ffh, 0ffh, 000h ; 0x087a | st3@ (1,0x4106) park @0x0885
        DB 000h, 066h, 00fh, 0bfh, 046h, 006h, 066h, 089h, 046h, 0f6h, 066h, 00fh, 0bfh, 046h ; 0x0888
        DB 008h, 066h, 089h, 046h, 0f2h, 066h, 00fh, 0bfh, 046h, 00ah, 066h, 089h, 046h, 0eeh ; 0x0896
        DB 066h, 08bh, 046h, 0f6h, 066h, 083h, 0c0h, 0f2h, 066h, 0bbh, 00ch, 000h, 000h, 000h ; 0x08a4
        DB 066h, 099h, 066h, 0f7h, 0fbh, 066h, 06bh, 0c0h, 00ch, 066h, 050h, 066h, 08bh, 046h ; 0x08b2
        DB 0f6h, 066h, 083h, 0c0h, 0feh, 066h, 05ah, 066h, 02bh, 0c2h, 066h, 069h, 0c0h, 06fh ; 0x08c0
        DB 001h, 000h, 000h, 066h, 0bbh, 00ch, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh ; 0x08ce
        DB 066h, 050h, 066h, 08bh, 046h, 0f6h, 066h, 083h, 0c0h, 0f2h, 066h, 0bbh, 00ch, 000h ; 0x08dc
        DB 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 066h, 003h, 046h, 0eeh, 066h, 069h, 0c0h ; 0x08ea
        DB 0b5h, 005h, 000h, 000h, 066h, 005h, 0c0h, 001h, 06bh, 000h, 066h, 0bbh, 004h, 000h ; 0x08f8
        DB 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 066h, 003h, 046h, 0f2h, 066h, 05ah, 066h ; 0x0906
        DB 003h, 0d0h, 066h, 081h, 0c2h, 0b5h, 082h, 0ffh, 0ffh, 066h, 052h, 066h, 08bh, 046h ; 0x0914
        DB 0f6h, 066h, 083h, 0c0h, 0f2h, 066h, 0bbh, 00ch, 000h, 000h, 000h, 066h, 099h, 066h ; 0x0922
        DB 0f7h, 0fbh, 066h, 003h, 046h, 0eeh, 066h, 005h, 024h, 013h, 000h, 000h, 066h, 0bbh ; 0x0930
        DB 064h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 066h, 06bh, 0c0h, 003h, 066h ; 0x093e
        DB 0bbh, 004h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 066h, 05ah, 066h, 02bh ; 0x094c
        DB 0d0h, 066h, 089h, 056h, 0fah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh ; 0x095a
        DB 01fh, 05dh, 04dh, 0cbh                          ; 0x0968

SEG51C  ENDS
        END
