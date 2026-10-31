; O19_0928.ASM - MAIN16.DLL ord-19 cell [0x0928,0x0b01) (473 B of 6169; seg 19 gid 0x1090, run [0x0928,0x0970) + fns [0x0970,0x0a06)/[0x0a42,0x0ac5) + runs [0x0a06,0x0a42)/[0x0ac5,0x0b01)).
; Segment md5 42857ce4f08669c7e2bd4d4cc360fb36. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 32: st2 x4, st3 x19, st5 x9; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG19C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG19C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0928 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG19C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG19C

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h; 0x0928 | st3@ (4,0x2908) park @0x0928
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0936 | st3@ (4,0x294a) park @0x0936
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0944 | st3@ (4,0x294a) park @0x0944
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0952 | st5@ (19,0x0928) park @0x095e
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h; 0x0960 | st5@ (19,0x0936) park @0x0966
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh; 0x096e | st2@ (57,0x12fe) park @0x0971; st5@ (19,0x0944) park @0x096e
        DB 000h                                                                              ; 0x097c | st5@ (19,0x0952) park @0x0986; st2@ (19,0x0928) park @0x0983
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x097d st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0982 | st5@ (19,0x0952) park @0x0986; st2@ (19,0x0928) park @0x0983
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0988 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x098d
        DB 0eeh, 050h                                                                        ; 0x099b
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x099d st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x09a2
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x09b0
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x09b5 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x09ba
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x09c5 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x09ca
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x09d8
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x09e1 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x09e6
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x09f4
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0a02 | st3@ (4,0x2908) park @0x0a06
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0a10 | st3@ (4,0x294a) park @0x0a10
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0a1e | st3@ (4,0x294a) park @0x0a1e
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0a2c | st5@ (19,0x0a06) park @0x0a38
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0a3a | st2@ (57,0x12fe) park @0x0a43; st5@ (19,0x0a1e) park @0x0a40
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x0a48 | st2@ (19,0x0928) park @0x0a55
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a4f st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0a54 | st5@ (19,0x0a2c) park @0x0a58; st2@ (19,0x0928) park @0x0a55
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0a5a st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x0a5f
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x0a6d
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0a75 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x0a7a
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x0a88
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x0a96
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0aa0 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0aa5
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0ab3
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0ac1 | st3@ (4,0x2908) park @0x0ac5
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0acf | st3@ (4,0x294a) park @0x0acf
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0add | st3@ (4,0x294a) park @0x0add
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0aeb | st5@ (19,0x0ac5) park @0x0af7
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh                                    ; 0x0af9 | st5@ (19,0x0add) park @0x0aff

SEG19C  ENDS
        END
