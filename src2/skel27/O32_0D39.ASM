; O32_0D39.ASM - MAIN16.DLL ord-32 cell [0x0d39,0x1249) (1296 B of 7124; seg 32 gid 0x10f8, run [0x0d39,0x0d7b) + the 1230-B fn [0x0d7b,0x1249) - BYTE at the odd seam).
; Segment md5 82698bdc39420a84cf068d6ae0824ade. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 26: st2 x2, st3 x21, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG32C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG32C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0d39 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op32_0d7b$qnv@0x0d7b


        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0ec1$qnv:FAR
        EXTRN   @Op29_1963$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op5_095b$qnv:FAR
        EXTRN   @Op5_09c9$qnv:FAR
        EXTRN   @Op5_0aa1$qnv:FAR
        EXTRN   @Op32_18c0$qnv:FAR

SEG32C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG32C

        PUBLIC  @Op32_0d7b$qnv

        DD     FAR PTR @Op32_18c0$qnv                                                       ; 0x0d39 st3@ (32,0x18c0) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                       ; 0x0d3d
        DD     FAR PTR @Op32_18c0$qnv                                                       ; 0x0d47 st3@ (32,0x18c0) EMITTED
        DB 087h, 020h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0d4b
        DB 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0d59
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h; 0x0d67 | st5@ (32,0x0d39) park @0x0d69
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh                                               ; 0x0d75
@Op32_0d7b$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h                                                           ; 0x0d7b | st2@ (57,0x2200) park @0x0d7c; st5@ (32,0x0d47) park @0x0d79
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 07ch, 000h                              ; 0x0d7f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d88 st3@ (1,0x4106) EMITTED
        DB 056h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                          ; 0x0d8d | st5@ (32,0x0d55) park @0x0d92; st2@ (32,0x0000) park @0x0d8f
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0d94 st3@ (55,0x0) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 023h, 08bh, 046h; 0x0d99
        DB 006h, 005h, 027h, 000h, 0ffh, 076h, 008h, 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh; 0x0da7
        DB 027h, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 004h, 06ah, 00ch                        ; 0x0db5
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0dbf st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 035h, 0c7h; 0x0dc4
        DB 046h, 0e4h, 00eh, 000h, 066h, 068h, 080h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h; 0x0dd2
        DB 026h, 08bh, 047h, 023h, 066h, 083h, 0c0h, 080h, 066h, 050h, 0ffh, 076h, 0fch, 0ffh; 0x0de0
        DB 076h, 0fah, 090h, 00eh, 0e8h, 0d9h, 009h, 083h, 0c4h, 00ch, 066h, 036h, 083h, 02eh; 0x0dee
        DB 010h, 000h, 002h, 0c7h, 046h, 0e4h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh; 0x0dfc
        DB 046h, 0fah, 089h, 056h, 0d6h, 089h, 046h, 0d4h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h; 0x0e0a
        DB 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh, 076h, 008h, 050h                        ; 0x0e18
        CALL   FAR PTR @Op5_095b$qnv                                                         ; 0x0e22 st3@ (5,0x95b) EMITTED
        DB 083h, 0c4h, 008h, 033h, 0f6h, 0e9h, 007h, 003h, 066h, 00fh, 0bfh, 0c6h, 066h, 050h; 0x0e27
        DB 08bh, 046h, 006h, 005h, 017h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h; 0x0e35 | st3@ (32,0x1aab) park @0x0e40
        DB 000h, 083h, 0c4h, 008h, 089h, 056h, 0c2h, 089h, 046h, 0c0h, 066h, 0c7h, 046h, 0d0h; 0x0e43
        DB 000h, 000h, 000h, 000h, 0e9h, 0cdh, 002h, 066h, 08bh, 046h, 0d0h, 066h, 089h, 046h; 0x0e51
        DB 0b8h, 066h, 0ffh, 076h, 0b8h, 0ffh, 076h, 0c2h, 0ffh, 076h, 0c0h                  ; 0x0e5f
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x0e6a st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0beh, 089h, 046h, 0bch, 066h, 083h, 07eh, 0bch, 000h; 0x0e6f
        DB 00fh, 084h, 0a0h, 002h, 0c4h, 05eh, 0bch, 026h, 083h, 07fh, 010h, 000h, 075h, 005h; 0x0e7d
        DB 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 074h, 00fh, 0c4h, 05eh, 0bch; 0x0e8b
        DB 066h, 026h, 0c7h, 047h, 01eh, 0ffh, 0ffh, 0ffh, 0ffh, 0e9h, 07ch, 002h, 066h, 0c7h; 0x0e99
        DB 046h, 0b4h, 000h, 000h, 000h, 000h, 0c6h, 046h, 0b3h, 000h, 066h, 0c7h, 046h, 0cch; 0x0ea7
        DB 000h, 000h, 000h, 000h, 0e9h, 086h, 001h, 066h, 08bh, 046h, 0cch, 066h, 089h, 046h; 0x0eb5
        DB 09ah, 066h, 0ffh, 076h, 09ah, 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh, 076h, 008h; 0x0ec3
        DB 050h                                                                              ; 0x0ed1
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x0ed2 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0a0h, 089h, 046h, 09eh, 0c4h, 05eh, 09eh, 066h, 026h; 0x0ed7
        DB 08bh, 047h, 008h, 066h, 089h, 046h, 096h, 0c4h, 05eh, 0bch, 066h, 026h, 08bh, 047h; 0x0ee5
        DB 01eh, 066h, 089h, 046h, 092h, 0c4h, 05eh, 09eh, 066h, 026h, 08bh, 047h, 008h, 0c4h; 0x0ef3
        DB 05eh, 09eh, 066h, 026h, 003h, 047h, 004h, 066h, 048h, 066h, 089h, 046h, 08eh, 0c4h; 0x0f01
        DB 05eh, 0bch, 066h, 026h, 08bh, 047h, 01eh, 0c4h, 05eh, 0bch, 066h, 026h, 003h, 047h; 0x0f0f
        DB 01ah, 066h, 048h, 066h, 089h, 046h, 08ah, 066h, 08bh, 046h, 092h, 066h, 03bh, 046h; 0x0f1d
        DB 096h, 00fh, 08ch, 00eh, 001h, 066h, 08bh, 046h, 08ah, 066h, 03bh, 046h, 08eh, 00fh; 0x0f2b
        DB 08fh, 002h, 001h, 066h, 08bh, 046h, 092h, 066h, 03bh, 046h, 096h, 075h, 073h, 066h; 0x0f39
        DB 08bh, 046h, 08ah, 066h, 03bh, 046h, 08eh, 075h, 020h, 066h, 08bh, 046h, 0cch, 066h; 0x0f47
        DB 089h, 046h, 086h, 066h, 0ffh, 076h, 086h, 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh; 0x0f55
        DB 076h, 008h, 050h                                                                  ; 0x0f63
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x0f66 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 0ebh, 046h, 0c4h, 05eh, 0bch, 066h, 026h, 08bh, 047h, 01ah, 0c4h; 0x0f6b
        DB 05eh, 09eh, 066h, 026h, 029h, 047h, 004h, 0c4h, 05eh, 0bch, 066h, 026h, 08bh, 047h; 0x0f79
        DB 01ah, 0c4h, 05eh, 09eh, 066h, 026h, 001h, 047h, 008h, 066h, 08bh, 046h, 0cch, 066h; 0x0f87
        DB 089h, 046h, 082h, 066h, 0ffh, 076h, 082h, 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh; 0x0f95
        DB 076h, 008h, 050h                                                                  ; 0x0fa3
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x0fa6 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 066h, 08bh, 046h, 09eh, 066h, 089h, 046h, 0b4h, 0e9h, 07fh, 000h; 0x0fab
        DB 066h, 08bh, 046h, 08ah, 066h, 03bh, 046h, 08eh, 075h, 012h, 0c4h, 05eh, 0bch, 066h; 0x0fb9
        DB 026h, 08bh, 047h, 01ah, 0c4h, 05eh, 09eh, 066h, 026h, 029h, 047h, 004h, 0ebh, 063h; 0x0fc7
        DB 066h, 08bh, 046h, 092h, 066h, 02bh, 046h, 096h, 0c4h, 05eh, 09eh, 066h, 026h, 089h; 0x0fd5
        DB 047h, 004h, 06ah, 00ch                                                            ; 0x0fe3
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0fe7 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h, 074h, 033h, 0c7h; 0x0fec
        DB 046h, 0e4h, 01eh, 000h, 066h, 08bh, 046h, 08ah, 066h, 040h, 066h, 050h, 066h, 08bh; 0x0ffa
        DB 046h, 08eh, 066h, 02bh, 046h, 08ah, 066h, 050h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h; 0x1008
        DB 090h, 00eh, 0e8h, 0b3h, 007h, 083h, 0c4h, 00ch, 066h, 036h, 083h, 02eh, 010h, 000h; 0x1016
        DB 002h, 0c7h, 046h, 0e4h, 016h, 000h, 0ebh, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h; 0x1024
        DB 089h, 056h, 0b6h, 089h, 046h, 0b4h, 0c6h, 046h, 0b3h, 001h, 0ebh, 014h, 066h, 0ffh; 0x1032
        DB 046h, 0cch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 02bh, 066h, 03bh, 046h, 0cch; 0x1040
        DB 00fh, 087h, 06ah, 0feh, 080h, 07eh, 0b3h, 000h, 075h, 00fh, 01eh, 068h, 063h, 022h; 0x104e
        CALL   FAR PTR @Op29_1963$qnv                                                        ; 0x105c st3@ (29,0x1963) EMITTED
        DB 083h, 0c4h, 004h, 0e9h, 0bah, 000h, 066h, 083h, 07eh, 0b4h, 000h, 00fh, 084h, 0b1h; 0x1061
        DB 000h, 066h, 0c7h, 046h, 0cch, 000h, 000h, 000h, 000h, 0ebh, 063h, 066h, 08bh, 046h; 0x106f
        DB 0cch, 066h, 089h, 046h, 0aeh, 066h, 0ffh, 076h, 0aeh, 08bh, 046h, 006h, 005h, 027h; 0x107d
        DB 000h, 0ffh, 076h, 008h, 050h                                                      ; 0x108b
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x1090 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 066h, 026h, 08bh, 047h, 008h, 0c4h, 05eh; 0x1095
        DB 0b4h, 066h, 026h, 03bh, 047h, 008h, 07eh, 02eh, 066h, 08bh, 046h, 0cch, 066h, 089h; 0x10a3
        DB 046h, 0aah, 066h, 08bh, 046h, 0b4h, 066h, 089h, 046h, 0a6h, 066h, 0ffh, 076h, 0aah; 0x10b1
        DB 0ffh, 076h, 0a8h, 0ffh, 076h, 0a6h, 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh, 076h; 0x10bf
        DB 008h, 050h                                                                        ; 0x10cd
        CALL   FAR PTR @Op5_09c9$qnv                                                         ; 0x10cf st3@ (5,0x9c9) EMITTED
        DB 083h, 0c4h, 00ch, 0ebh, 012h, 066h, 0ffh, 046h, 0cch, 0c4h, 05eh, 006h, 066h, 026h; 0x10d4
        DB 08bh, 047h, 02bh, 066h, 03bh, 046h, 0cch, 077h, 08fh, 0c4h, 05eh, 006h, 066h, 026h; 0x10e2
        DB 08bh, 047h, 02bh, 066h, 03bh, 046h, 0cch, 077h, 020h, 066h, 08bh, 046h, 0b4h, 066h; 0x10f0
        DB 089h, 046h, 0a2h, 0ffh, 076h, 0a4h, 0ffh, 076h, 0a2h, 08bh, 046h, 006h, 005h, 027h; 0x10fe
        DB 000h, 0ffh, 076h, 008h, 050h                                                      ; 0x110c
        CALL   FAR PTR @Op5_095b$qnv                                                         ; 0x1111 st3@ (5,0x95b) EMITTED
        DB 083h, 0c4h, 008h, 066h, 0c7h, 046h, 0b4h, 000h, 000h, 000h, 000h, 066h, 0ffh, 046h; 0x1116
        DB 0d0h, 0c4h, 05eh, 0c0h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 0d0h, 00fh; 0x1124
        DB 087h, 023h, 0fdh, 046h, 083h, 0feh, 005h, 00fh, 08ch, 0f2h, 0fch, 066h, 0c7h, 046h; 0x1132
        DB 0d0h, 000h, 000h, 000h, 000h, 0e9h, 0e0h, 000h, 066h, 08bh, 046h, 0d0h, 066h, 089h; 0x1140
        DB 046h, 0c8h, 066h, 0ffh, 076h, 0c8h, 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh, 076h; 0x114e
        DB 008h, 050h                                                                        ; 0x115c
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x115e st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 066h, 026h, 08bh, 047h, 004h, 066h, 08bh; 0x1163
        DB 056h, 0d0h, 066h, 042h, 066h, 089h, 056h, 0c4h, 066h, 050h, 066h, 0ffh, 076h, 0c4h; 0x1171
        DB 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh, 076h, 008h, 050h                        ; 0x117f
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x1189 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 066h, 058h, 066h, 026h, 03bh, 047h, 004h; 0x118e
        DB 00fh, 08eh, 084h, 000h, 066h, 08bh, 046h, 0d0h, 066h, 089h, 046h, 0bch, 066h, 0ffh; 0x119c
        DB 076h, 0bch, 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh, 076h, 008h, 050h            ; 0x11aa
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x11b6 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0c2h, 089h, 046h, 0c0h, 066h, 08bh, 046h, 0d0h, 066h; 0x11bb
        DB 040h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 02bh, 072h, 022h, 066h, 08bh, 046h; 0x11c9
        DB 0c0h, 066h, 089h, 046h, 0b8h, 0ffh, 076h, 0bah, 0ffh, 076h, 0b8h, 08bh, 046h, 006h; 0x11d7
        DB 005h, 027h, 000h, 0ffh, 076h, 008h, 050h                                          ; 0x11e5
        CALL   FAR PTR @Op5_095b$qnv                                                         ; 0x11ec st3@ (5,0x95b) EMITTED
        DB 083h, 0c4h, 008h, 0ebh, 02eh, 066h, 08bh, 046h, 0d0h, 066h, 040h, 066h, 089h, 046h; 0x11f1
        DB 0b4h, 066h, 08bh, 046h, 0c0h, 066h, 089h, 046h, 0b0h, 066h, 0ffh, 076h, 0b4h, 0ffh; 0x11ff
        DB 076h, 0b2h, 0ffh, 076h, 0b0h, 08bh, 046h, 006h, 005h, 027h, 000h, 0ffh, 076h, 008h; 0x120d
        DB 050h                                                                              ; 0x121b
        CALL   FAR PTR @Op5_09c9$qnv                                                         ; 0x121c st3@ (5,0x9c9) EMITTED
        DB 083h, 0c4h, 00ch, 066h, 0ffh, 046h, 0d0h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h; 0x1221
        DB 02bh, 066h, 048h, 066h, 03bh, 046h, 0d0h, 00fh, 087h, 00eh, 0ffh, 08bh, 046h, 0d8h; 0x122f
        DB 036h, 0a3h, 014h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh            ; 0x123d

SEG32C  ENDS
        END
