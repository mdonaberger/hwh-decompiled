; O45_0AAC.ASM - MAIN16.DLL ord-45 cell [0x0aac,0x0d24) (632 B of 6788; seg 45 gid 0x1160, fns [0x0aac,0x0b42)/[0x0b7e,0x0c01)/[0x0c3d,0x0cc0) + runs [0x0b42,0x0b7e)/[0x0c01,0x0c3d)/[0x0cc0,0x0d24)).
; Segment md5 0fd5d0b936a6d5a409c951390d4a2cfa. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 41: st2 x6, st3 x25, st5 x10; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG45C block in
; S27CUT-A.RSP as the wave-W2C group AFTER the W2A/W2B groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27B.ASM's SEG45C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0aac even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2c, org run 20261023-2328, lane WaveW2c.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG45C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG45C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x0aac | st2@ (57,0x2c66) park @0x0aad
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ab9 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0abe | st5@ (45,0x0a8e) park @0x0ac2; st2@ (45,0x0a64) park @0x0abf
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0ac4 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x0ac9
        DB 0eeh, 050h                                                                        ; 0x0ad7
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0ad9 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x0ade
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x0aec
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x0af1 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0af6
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0b01 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x0b06
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x0b14
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0b1d st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0b22
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0b30
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0b3e | st3@ (4,0x2908) park @0x0b42
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0b4c | st3@ (4,0x294a) park @0x0b4c
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0b5a | st3@ (4,0x294a) park @0x0b5a
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0b68 | st5@ (45,0x0b42) park @0x0b74
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0b76 | st5@ (45,0x0b5a) park @0x0b7c; st2@ (57,0x2c66) park @0x0b7f
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x0b84 | st2@ (45,0x0a64) park @0x0b91
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b8b st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0b90 | st5@ (45,0x0b68) park @0x0b94; st2@ (45,0x0a64) park @0x0b91
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0b96 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x0b9b
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x0ba9
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0bb1 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x0bb6
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x0bc4
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x0bd2
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0bdc st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0be1
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0bef
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0bfd | st3@ (4,0x2908) park @0x0c01
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0c0b | st3@ (4,0x294a) park @0x0c0b
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0c19 | st3@ (4,0x294a) park @0x0c19
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0c27 | st5@ (45,0x0c01) park @0x0c33
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0c35 | st2@ (57,0x2c66) park @0x0c3e; st5@ (45,0x0c19) park @0x0c3b
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x0c43 | st2@ (45,0x0a64) park @0x0c50
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0c4a st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0c4f | st5@ (45,0x0c27) park @0x0c53; st2@ (45,0x0a64) park @0x0c50
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0c55 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x0c5a
        DB 0eeh, 050h                                                                        ; 0x0c68
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0c6a st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x0c6f
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x0c7d
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x0c8b
        DB 0eeh, 050h                                                                        ; 0x0c99
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0c9b st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0ca0
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0cae
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0f2h, 0ffh, 000h, 000h; 0x0cbc | st3@ (20,0x1e91) park @0x0cc0
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0e2h, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x0cca | st3@ (4,0x2908) park @0x0cca; st3@ (4,0x2908) park @0x0cd4
        DB 004h, 000h, 0d2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x0cd8 | st3@ (4,0x2908) park @0x0ce2
        DB 004h, 000h, 0c2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x0ce6 | st3@ (8,0x1c0e) park @0x0cf0
        DB 08fh, 040h, 0beh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0cf4
        DB 0a0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0d02 | st5@ (45,0x0cc0) park @0x0d0a
        DB 00ah, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h; 0x0d10 | st5@ (45,0x0ce2) park @0x0d12
        DB 005h, 000h, 00ah, 000h, 0ffh, 0ffh                                                ; 0x0d1e | st5@ (45,0x0cf0) park @0x0d22

SEG45C  ENDS
        END
