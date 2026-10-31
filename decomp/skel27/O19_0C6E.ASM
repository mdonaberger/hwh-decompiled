; O19_0C6E.ASM - MAIN16.DLL ord-19 cell [0x0c6e,0x0e56) (488 B of 6169; seg 19 gid 0x1090, run [0x0c6e,0x0ce2) + fn [0x0ce2,0x0e1f) + run [0x0e1f,0x0e56)).
; Segment md5 42857ce4f08669c7e2bd4d4cc360fb36. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 26: st2 x2, st3 x17, st5 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG19C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG19C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0c6e even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op19_0ce2$qnv@0x0ce2


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG19C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG19C

        PUBLIC  @Op19_0ce2$qnv

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h; 0x0c6e | st3@ (4,0x2908) park @0x0c6e
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0deh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h; 0x0c7c | st3@ (4,0x2908) park @0x0c7c
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0ceh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h; 0x0c8a | st3@ (4,0x2908) park @0x0c8a
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0c98 | st3@ (4,0x294a) park @0x0c98
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0ca6 | st3@ (4,0x294a) park @0x0ca6
        DB 000h, 000h, 000h, 000h, 0b0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0cb4 | st5@ (19,0x0c6e) park @0x0cc0
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h; 0x0cc2 | st5@ (19,0x0c7c) park @0x0cc8
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 01eh, 000h, 005h, 000h; 0x0cd0 | st5@ (19,0x0c98) park @0x0cd8; st5@ (19,0x0c8a) park @0x0cd0
        DB 004h, 000h, 0ffh, 0ffh                                                           ; 0x0cde
@Op19_0ce2$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x0ce2 | st2@ (57,0x12fe) park @0x0ce3; st5@ (19,0x0ca6) park @0x0ce0
        DB 0b8h, 05eh, 000h                                                                  ; 0x0cec | st5@ (19,0x0cb4) park @0x0cf8; st2@ (19,0x0928) park @0x0cf5
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0cef st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0cf4 | st5@ (19,0x0cb4) park @0x0cf8; st2@ (19,0x0928) park @0x0cf5
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0cfa st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0bch, 006h, 000h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 044h, 005h, 019h; 0x0cff
        DB 000h, 026h, 0ffh, 077h, 046h, 050h, 08bh, 046h, 00ah, 005h, 01ch, 000h, 0ffh, 076h; 0x0d0d
        DB 00ch, 050h, 016h, 08dh, 046h, 0eeh, 050h, 00eh, 0e8h, 04ah, 0fch, 083h, 0c4h, 00ch; 0x0d1b
        DB 0c7h, 046h, 0bch, 00eh, 000h, 01eh, 068h, 0feh, 012h, 016h, 08dh, 046h, 0deh, 050h; 0x0d29
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0d37 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0aeh, 089h, 046h, 0ach, 0ffh, 076h, 0aeh, 0ffh, 076h; 0x0d3c
        DB 0ach, 016h, 08dh, 046h, 0eeh, 050h                                                ; 0x0d4a
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x0d50 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h, 0deh, 050h                        ; 0x0d55
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0d5f st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c4h, 05eh, 00ah, 026h, 083h, 07fh, 048h, 002h, 075h, 005h, 0b8h; 0x0d64
        DB 005h, 013h, 0ebh, 003h, 0b8h, 00ch, 013h, 08ch, 05eh, 0aah, 089h, 046h, 0a8h, 0c7h; 0x0d72
        DB 046h, 0bch, 016h, 000h, 0ffh, 076h, 0aah, 0ffh, 076h, 0a8h, 016h, 08dh, 046h, 0ceh; 0x0d80
        DB 050h                                                                              ; 0x0d8e
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0d8f st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0a6h, 089h, 046h, 0a4h, 0ffh, 076h, 0a6h, 0ffh, 076h; 0x0d94
        DB 0a4h, 016h, 08dh, 046h, 0eeh, 050h                                                ; 0x0da2
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x0da8 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h, 0ceh, 050h                        ; 0x0dad
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0db7 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 046h, 00ch, 08bh, 056h, 00ah, 083h, 0c2h, 02ch, 089h, 046h; 0x0dbc
        DB 0a2h, 089h, 056h, 0a0h, 0ffh, 076h, 0a2h, 0ffh, 076h, 0a0h, 016h, 08dh, 046h, 0eeh; 0x0dca
        DB 050h                                                                              ; 0x0dd8
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x0dd9 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0bch, 01eh, 000h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh; 0x0dde
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x0dec
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0df1 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0bch, 026h, 000h; 0x0df6
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x0e04
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0e0d st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0bch, 01eh, 000h, 083h, 046h, 0cah, 004h, 083h, 056h; 0x0e12
        DB 0cch, 000h, 08bh, 046h, 0b0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0e20
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0fah, 0ffh, 000h, 000h; 0x0e2e | st3@ (8,0x1ac3) park @0x0e32
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h; 0x0e3c
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh            ; 0x0e4a | st5@ (19,0x0e32) park @0x0e54

SEG19C  ENDS
        END
