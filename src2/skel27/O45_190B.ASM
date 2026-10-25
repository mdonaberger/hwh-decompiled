; O45_190B.ASM - MAIN16.DLL ord-45 cell [0x190b,0x1a84) (377 B of 6788; seg 45 gid 0x1160, run [0x190b,0x1927) + the 5-fn chain [0x1927..0x1a84) - BYTE tail, segment total 6788 even).
; Segment md5 0fd5d0b936a6d5a409c951390d4a2cfa. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 24: st2 x6, st3 x16, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG45C block in
; S27CUT-A.RSP as the wave-W2C group AFTER the W2A/W2B groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27B.ASM's SEG45C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x190b ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2c, org run 20261023-2328, lane WaveW2c.
; MINTS 004-st3-mint (fn=5, data=0, record-demand asserted):
;   @Op45_1927$qnv@0x1927, @Op45_19de$qnv@0x19de, @Op45_1a06$qnv@0x1a06
;   @Op45_1a2e$qnv@0x1a2e, @Op45_1a5c$qnv@0x1a5c


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op2_0b88$qnv:FAR
        EXTRN   @Op2_0ec1$qnv:FAR
        EXTRN   @Op2_126f$qnv:FAR
        EXTRN   @Op2_138c$qnv:FAR
        EXTRN   @Op2_13b8$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG45C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG45C

        PUBLIC  @Op45_1927$qnv, @Op45_19de$qnv, @Op45_1a06$qnv, @Op45_1a2e$qnv
        PUBLIC  @Op45_1a5c$qnv

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0f2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h; 0x190b | st3@ (20,0x1e91) park @0x190b
        DB 000h, 000h, 000h, 000h, 0d4h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x1919 | st5@ (45,0x190b) park @0x1925
@Op45_1927$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02ah, 000h     ; 0x1927 | st2@ (57,0x2c66) park @0x1928
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1934 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1939 | st5@ (45,0x1919) park @0x193d; st2@ (45,0x0a64) park @0x193a
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x193f st3@ (55,0x0) EMITTED
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 094h, 002h, 0c7h, 046h, 0e0h, 006h, 000h; 0x1944
        DB 016h, 08dh, 046h, 0f2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h; 0x1952 | st3@ (48,0x09d2) park @0x1958
        DB 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h                        ; 0x1960
        CALL   FAR PTR @Op2_0b88$qnv                                                         ; 0x196a st3@ (2,0xb88) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x196f
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0fah, 050h, 016h; 0x197d | st3@ (42,0x3b9d) park @0x197e
        DB 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h; 0x198b | st3@ (42,0x3be5) park @0x1996
        DB 000h, 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 0fah, 066h, 0ffh, 076h, 0f6h, 0ffh, 076h; 0x1999
        DB 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 00ch; 0x19a7
        DB 083h, 0c4h, 00ch, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 090h, 002h, 06ah, 002h; 0x19b5
        DB 016h, 08dh, 046h, 0f2h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 08bh; 0x19c3 | st3@ (48,0x0a42) park @0x19c9
        DB 046h, 0d4h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh     ; 0x19d1
@Op45_19de$qnv:
        DB 0b8h                                                                             ; 0x19de
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x19df | st2@ (57,0x2c66) park @0x19df
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x19ea st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h                  ; 0x19ef
        CALL   FAR PTR @Op2_138c$qnv                                                         ; 0x19fa st3@ (2,0x138c) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x19ff
@Op45_1a06$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                                         ; 0x1a06 | st2@ (57,0x2c66) park @0x1a07
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x1a0d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1a12 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h                  ; 0x1a17
        CALL   FAR PTR @Op2_13b8$qnv                                                         ; 0x1a22 st3@ (2,0x13b8) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x1a27
@Op45_1a2e$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                                         ; 0x1a2e | st2@ (57,0x2c66) park @0x1a2f
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x1a35
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1a3a st3@ (1,0x4106) EMITTED
        DB 066h, 06ah, 000h, 066h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h; 0x1a3f
        DB 0ffh, 077h, 066h                                                                  ; 0x1a4d
        CALL   FAR PTR @Op2_0ec1$qnv                                                         ; 0x1a50 st3@ (2,0xec1) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh                                         ; 0x1a55
@Op45_1a5c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                                         ; 0x1a5c | st2@ (57,0x2c66) park @0x1a5d
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x1a63
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1a68 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh, 077h, 066h                 ; 0x1a6d
        CALL   FAR PTR @Op2_126f$qnv                                                        ; 0x1a78 st3@ (2,0x126f) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x1a7d

SEG45C  ENDS
        END
