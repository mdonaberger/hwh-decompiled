; O51_1C14.ASM - MAIN16.DLL ord-51 cell [0x1c14,0x1de1) (461 B of 8014; seg 51 gid 0x1190, run [0x1c14,0x1de1)).
; Segment md5 77bea988b5c883a046c51464f2bf1f22. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 7: st3 x7; far-call sites 0.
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
; WORD SEGDEF (start 0x1c14 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3e, org run 20261024-0252, lane WaveW3e.

        .286

SEG51C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG51C

        DB 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 0e6h, 037h, 0c6h, 046h, 0f5h, 001h, 066h, 083h ; 0x1c14
        DB 07eh, 00ah, 0ffh, 075h, 01ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 052h ; 0x1c22
        DB 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 089h ; 0x1c30 | st3@ (42,0x11e1) park @0x1c36
        DB 056h, 00ch, 089h, 046h, 00ah, 066h, 083h, 07eh, 00ah, 000h, 075h, 008h, 066h, 0c7h ; 0x1c3e
        DB 046h, 00ah, 001h, 000h, 000h, 000h, 066h, 0ffh, 076h, 00ah, 0ffh, 036h, 052h, 04fh ; 0x1c4c
        DB 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h ; 0x1c5a | st3@ (42,0x14a0) park @0x1c5f
        DB 00fh, 085h, 083h, 000h, 016h, 08dh, 046h, 0fah, 050h, 066h, 06ah, 0ffh, 066h, 08bh ; 0x1c68
        DB 046h, 00ah, 066h, 048h, 066h, 050h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh ; 0x1c76
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 089h, 056h, 0ech, 089h, 046h, 0eah ; 0x1c84 | st3@ (42,0x3c46) park @0x1c85
        DB 066h, 083h, 07eh, 0eah, 000h, 075h, 008h, 066h, 0c7h, 046h, 0fah, 0ffh, 0ffh, 0ffh ; 0x1c92
        DB 0ffh, 066h, 083h, 07eh, 0fah, 000h, 07ch, 039h, 066h, 08bh, 046h, 00ah, 066h, 048h ; 0x1ca0
        DB 066h, 03bh, 046h, 0fah, 075h, 02dh, 0c6h, 046h, 0f5h, 000h, 0ffh, 076h, 0ech, 0ffh ; 0x1cae
        DB 076h, 0eah, 0c4h, 05eh, 0eah, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 04ch, 083h, 0c4h ; 0x1cbc
        DB 004h, 00ah, 0c0h, 074h, 00ah, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 0e8h, 037h, 0ebh ; 0x1cca
        DB 008h, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 0e9h, 037h, 080h, 07eh, 0f5h, 000h, 074h ; 0x1cd8
        DB 008h, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 0ebh, 037h, 0ffh, 076h, 0f8h, 0ffh, 076h ; 0x1ce6
        DB 0f6h, 08bh, 046h, 006h, 005h, 01ch, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh ; 0x1cf4 | st3@ (34,0x10a6) park @0x1d00
        DB 000h, 000h, 083h, 0c4h, 008h, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 0edh, 037h, 0c6h ; 0x1d02
        DB 046h, 0efh, 001h, 066h, 0ffh, 076h, 00ah, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h ; 0x1d10
        DB 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 00ah, 0c0h, 00fh, 085h, 095h ; 0x1d1e | st3@ (42,0x15ab) park @0x1d20
        DB 000h, 016h, 08dh, 046h, 0f0h, 050h, 066h, 06ah, 0ffh, 066h, 08bh, 046h, 00ah, 066h ; 0x1d2c
        DB 040h, 066h, 050h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh ; 0x1d3a | st3@ (42,0x3c46) park @0x1d46
        DB 000h, 000h, 083h, 0c4h, 010h, 089h, 056h, 0ech, 089h, 046h, 0eah, 066h, 08bh, 046h ; 0x1d48
        DB 0eah, 066h, 03bh, 046h, 006h, 075h, 008h, 066h, 0c7h, 046h, 0eah, 000h, 000h, 000h ; 0x1d56
        DB 000h, 066h, 083h, 07eh, 0eah, 000h, 075h, 008h, 066h, 0c7h, 046h, 0f0h, 0ffh, 0ffh ; 0x1d64
        DB 0ffh, 0ffh, 066h, 083h, 07eh, 0f0h, 0ffh, 07ch, 039h, 066h, 08bh, 046h, 00ah, 066h ; 0x1d72
        DB 040h, 066h, 03bh, 046h, 0f0h, 075h, 02dh, 0c6h, 046h, 0efh, 000h, 0ffh, 076h, 0ech ; 0x1d80
        DB 0ffh, 076h, 0eah, 0c4h, 05eh, 0eah, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 04ch, 083h ; 0x1d8e
        DB 0c4h, 004h, 00ah, 0c0h, 074h, 00ah, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 0f1h, 037h ; 0x1d9c
        DB 0ebh, 008h, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 0f4h, 037h, 080h, 07eh, 0efh, 000h ; 0x1daa
        DB 074h, 008h, 08ch, 05eh, 0f8h, 0c7h, 046h, 0f6h, 0f8h, 037h, 0ffh, 076h, 0f8h, 0ffh ; 0x1db8
        DB 076h, 0f6h, 08bh, 046h, 006h, 005h, 02ch, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh ; 0x1dc6 | st3@ (34,0x10a6) park @0x1dd3
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1dd4

SEG51C  ENDS
        END
