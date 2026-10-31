; O6_0498.ASM - MAIN16.DLL ord-6 cell [0x0498,0x0726) (654 B of 7219; seg 6 gid 0x1028, the 6-fn chain [0x0498..0x070a) (0498/05a0/0602/063c/06c4) + run [0x070a,0x0726)).
; Segment md5 dcdf50143ece252c80ca3a5d1d84e88d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 30: st2 x6, st3 x22, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG06C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG06C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0498 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op6_0602$qnv@0x0602, @Op6_06c4$qnv@0x06c4


        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0ec1$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op19_085b$qnv:FAR
        EXTRN   @Op25_0ff3$qnv:FAR
        EXTRN   @Op32_07d1$qnv:FAR
        EXTRN   @Op32_0a4d$qnv:FAR
        EXTRN   @Op32_1aab$qnv:FAR
        EXTRN   @Op6_1771$qnv:FAR

SEG06C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG06C

        PUBLIC  @Op6_0602$qnv, @Op6_06c4$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x0498 | st2@ (57,0x02b4) park @0x0499
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x04a5 st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                    ; 0x04aa | st5@ (6,0x0462) park @0x04b0; st2@ (6,0x0000) park @0x04ad
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x04b2 st3@ (55,0x0) EMITTED
        DB 06ah, 059h                                                                        ; 0x04b7
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x04b9 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 023h, 0c7h; 0x04be
        DB 046h, 0e0h, 00eh, 000h, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 09ah, 0ffh; 0x04cc | st3@ (12,0x025c) park @0x04d9
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 036h, 083h, 02eh, 010h, 000h, 00bh, 0c7h; 0x04da
        DB 046h, 0e0h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h; 0x04e8
        DB 0d2h, 089h, 046h, 0d0h, 09ah, 0ffh, 0ffh, 000h, 000h, 08bh, 0f8h, 0beh, 001h, 000h; 0x04f6 | st3@ (14,0x0e28) park @0x04fb
        DB 0ebh, 043h, 06ah, 059h                                                            ; 0x0504
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0508 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h, 074h, 022h, 0c7h; 0x050d
        DB 046h, 0e0h, 01eh, 000h, 056h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh; 0x051b | st3@ (12,0x025c) park @0x0527
        DB 000h, 000h, 083h, 0c4h, 006h, 066h, 036h, 083h, 02eh, 010h, 000h, 00bh, 0c7h, 046h; 0x0529
        DB 0e0h, 016h, 000h, 0ebh, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 089h, 056h, 0d2h; 0x0537
        DB 089h, 046h, 0d0h, 046h, 03bh, 0f7h, 07ch, 0b9h, 06ah, 017h                        ; 0x0545
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x054f st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 00bh, 0c2h, 074h, 023h, 0c7h; 0x0554
        DB 046h, 0e0h, 02eh, 000h, 06ah, 000h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 09ah, 0ffh; 0x0562 | st3@ (8,0x1550) park @0x056f
        DB 0ffh, 000h, 000h, 083h, 0c4h, 006h, 066h, 036h, 083h, 02eh, 010h, 000h, 007h, 0c7h; 0x0570
        DB 046h, 0e0h, 026h, 000h, 0ebh, 000h, 08bh, 056h, 0f4h, 08bh, 046h, 0f2h, 089h, 056h; 0x057e
        DB 0d2h, 089h, 046h, 0d0h, 08bh, 046h, 0d4h, 036h, 0a3h, 014h, 000h, 05fh, 05eh, 08dh; 0x058c
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x059a | st2@ (57,0x02b4) park @0x05a1
        DB 08eh, 0d8h, 0b8h, 002h, 000h                                                      ; 0x05a8
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x05ad st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00eh, 056h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h; 0x05b2
        DB 026h, 0ffh, 077h, 00ch, 026h, 0ffh, 077h, 00ah                                   ; 0x05c0
        CALL   FAR PTR @Op32_0a4d$qnv                                                       ; 0x05c8 st3@ (32,0xa4d) EMITTED
        DB 083h, 0c4h, 00ah, 089h, 046h, 0fch, 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 0c4h, 05eh; 0x05cd
        DB 006h, 026h, 08bh, 047h, 006h, 005h, 021h, 000h, 026h, 0ffh, 077h, 008h, 050h     ; 0x05db
        CALL   FAR PTR @Op19_085b$qnv                                                       ; 0x05e8 st3@ (19,0x85b) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 0ffh, 007h, 08bh, 046h, 0fch, 05eh; 0x05ed
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                         ; 0x05fb
@Op6_0602$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h                                                           ; 0x0602 | st2@ (57,0x02b4) park @0x0603
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x0606
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x060e st3@ (1,0x4106) EMITTED
        DB 066h, 00fh, 0bfh, 046h, 00ah, 066h, 050h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 006h; 0x0613
        DB 005h, 021h, 000h, 026h, 0ffh, 077h, 008h, 050h                                   ; 0x0621
        CALL   FAR PTR @Op19_085b$qnv                                                       ; 0x0629 st3@ (19,0x85b) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08bh, 007h, 01fh, 05dh, 04dh, 0cbh; 0x062e
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h     ; 0x063c | st2@ (57,0x02b4) park @0x063d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0649 st3@ (1,0x4106) EMITTED
        DB 056h, 066h, 06ah, 001h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00ah, 005h, 017h, 000h; 0x064e
        DB 026h, 0ffh, 077h, 00ch, 050h                                                     ; 0x065c
        CALL   FAR PTR @Op32_1aab$qnv                                                       ; 0x0661 st3@ (32,0x1aab) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 033h, 0f6h, 0ebh, 036h, 066h; 0x0666
        DB 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0f2h, 066h, 0ffh, 076h, 0f2h, 0ffh, 076h, 0fch; 0x0674
        DB 0ffh, 076h, 0fah                                                                 ; 0x0682
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x0685 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h; 0x068a
        DB 074h, 00eh, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h                                   ; 0x0698
        CALL   FAR PTR @Op25_0ff3$qnv                                                       ; 0x06a0 st3@ (25,0xff3) EMITTED
        DB 083h, 0c4h, 004h, 046h, 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h; 0x06a5
        DB 04dh, 0ffh, 083h, 0c4h, 006h, 03bh, 0c6h, 07fh, 0b7h, 05eh, 08dh, 066h, 0feh, 01fh; 0x06b3
        DB 05dh, 04dh, 0cbh                                                                 ; 0x06c1
@Op6_06c4$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h           ; 0x06c4 | st2@ (57,0x02b4) park @0x06c5
        DB 000h                                                                              ; 0x06d0
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x06d1 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ch, 026h; 0x06d6
        DB 0ffh, 077h, 00ah                                                                 ; 0x06e4
        CALL   FAR PTR @Op32_07d1$qnv                                                       ; 0x06e7 st3@ (32,0x7d1) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h; 0x06ec
        DB 0fah                                                                             ; 0x06fa
        CALL   FAR PTR @Op25_0ff3$qnv                                                       ; 0x06fb st3@ (25,0xff3) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                       ; 0x0700
        DD     FAR PTR @Op6_1771$qnv                                                        ; 0x070a st3@ (6,0x1771) EMITTED
        DB 004h, 000h, 0dch, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x070e
        DB 0beh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh                       ; 0x071c | st5@ (6,0x070a) park @0x0724

SEG06C  ENDS
        END
