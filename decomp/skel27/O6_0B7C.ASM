; O6_0B7C.ASM - MAIN16.DLL ord-6 cell [0x0b7c,0x0dcb) (591 B of 7219; seg 6 gid 0x1028, fn [0x0b7c,0x0c7a) + run [0x0c7a,0x0cbc) + fn [0x0cbc,0x0dcb)).
; Segment md5 dcdf50143ece252c80ca3a5d1d84e88d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 21: st2 x4, st3 x13, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG06C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG06C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0b7c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-recw3b (fn=2, data=0, record-demand asserted):
;   @Op6_0b7c$qnv@0x0b7c, @Op6_0cbc$qnv@0x0cbc


        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op19_025c$qnv:FAR
        EXTRN   @Op32_025c$qnv:FAR
        EXTRN   @Op32_0a4d$qnv:FAR
        EXTRN   @Op6_1726$qnv:FAR
        EXTRN   @Op6_1739$qnv:FAR

SEG06C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG06C

        PUBLIC  @Op6_0b7c$qnv, @Op6_0cbc$qnv

@Op6_0b7c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h, 000h     ; 0x0b7c | st2@ (57,0x02b4) park @0x0b7d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b89 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0b8e | st5@ (6,0x0b56) park @0x0b92; st2@ (6,0x0000) park @0x0b8f
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0b94 st3@ (55,0x0) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 006h, 066h, 089h, 046h, 0fah, 066h, 083h; 0x0b99
        DB 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah      ; 0x0ba7
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x0bb4 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x0bb9
        DB 046h, 0e4h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh; 0x0bc7
        DB 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e4h, 006h; 0x0bd5
        DB 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 006h, 000h, 000h, 000h; 0x0be3
        DB 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00ah, 066h, 089h, 046h, 0f6h, 066h; 0x0bf1
        DB 083h, 07eh, 0f6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h; 0x0bff
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x0c0d st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x0c12
        DB 046h, 0e4h, 01eh, 000h, 06ah, 003h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 05eh; 0x0c20
        DB 0f6h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e4h, 016h; 0x0c2e
        DB 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 00ah, 000h, 000h, 000h; 0x0c3c
        DB 000h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 00eh, 000h, 074h, 017h, 06ah, 001h, 0ffh; 0x0c4a
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 06ah, 0fdh, 083h, 0c4h, 006h, 0c4h, 05eh; 0x0c58
        DB 006h, 026h, 0c6h, 047h, 00eh, 000h, 08bh, 046h, 0d8h, 036h, 0a3h, 014h, 000h, 08dh; 0x0c66
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                               ; 0x0c74
        DD     FAR PTR @Op6_1726$qnv                                                        ; 0x0c7a st3@ (6,0x1726) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                       ; 0x0c7e
        DD     FAR PTR @Op6_1739$qnv                                                        ; 0x0c88 st3@ (6,0x1739) EMITTED
        DB 087h, 020h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0c8c
        DB 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0c9a
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h; 0x0ca8 | st5@ (6,0x0c7a) park @0x0caa
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh                                               ; 0x0cb6
@Op6_0cbc$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh                                   ; 0x0cbc | st2@ (57,0x02b4) park @0x0cbd; st5@ (6,0x0c88) park @0x0cba
        DB 08eh, 0d8h, 0b8h, 028h, 000h                                                     ; 0x0cc4 | st2@ (6,0x0000) park @0x0ccf
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0cc9 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0cce | st5@ (6,0x0c96) park @0x0cd2; st2@ (6,0x0000) park @0x0ccf
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0cd4 st3@ (55,0x0) EMITTED
        DB 06ah, 02dh                                                                        ; 0x0cd9
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0cdb st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 021h, 0c7h; 0x0ce0
        DB 046h, 0e4h, 00eh, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah                       ; 0x0cee
        CALL   FAR PTR @Op19_025c$qnv                                                       ; 0x0cf8 st3@ (19,0x25c) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 00ch, 0c7h, 046h, 0e4h, 006h; 0x0cfd
        DB 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 089h; 0x0d0b
        DB 057h, 008h, 026h, 089h, 047h, 006h, 06ah, 037h                                   ; 0x0d19
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0d21 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h, 074h, 021h, 0c7h; 0x0d26
        DB 046h, 0e4h, 01eh, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h                       ; 0x0d34
        CALL   FAR PTR @Op32_025c$qnv                                                       ; 0x0d3e st3@ (32,0x25c) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 012h, 0c7h, 046h, 0e4h, 016h; 0x0d43
        DB 000h, 0ebh, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 0c4h, 05eh, 006h, 026h, 089h; 0x0d51
        DB 057h, 00ch, 026h, 089h, 047h, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h, 087h, 017h, 001h; 0x0d5f
        DB 06eh, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 087h, 017h, 001h, 089h, 046h, 0d6h, 0c4h; 0x0d6d
        DB 05eh, 006h, 026h, 0c4h, 05fh, 006h, 08bh, 046h, 0d6h, 026h, 089h, 047h, 017h, 06ah; 0x0d7b
        DB 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ch, 026h, 0ffh, 077h, 00ah, 0c4h, 05eh; 0x0d89
        DB 006h, 026h, 0ffh, 077h, 00ch, 026h, 0ffh, 077h, 00ah                             ; 0x0d97
        CALL   FAR PTR @Op32_0a4d$qnv                                                       ; 0x0da0 st3@ (32,0xa4d) EMITTED
        DB 083h, 0c4h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e6h, 0f6h, 083h; 0x0da5
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 00eh, 000h, 08bh, 046h, 0d8h, 036h; 0x0db3
        DB 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                       ; 0x0dc1

SEG06C  ENDS
        END
