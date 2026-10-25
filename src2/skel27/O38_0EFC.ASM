; O38_0EFC.ASM - MAIN16.DLL ord-38 cell [0x0efc,0x114d) (593 B of 6947; seg 38 gid 0x1128, fn [0x0efc,0x0f25) + fn [0x0f25,0x0f52) + fn [0x0f52,0x0f7b) + fn [0x0f7b,0x0fb0) + fn [0x0ff8,0x108e) + fn [0x10ca,0x114d) + run [0x0fb0,0x0ff8) + run [0x108e,0x10ca)).
; Segment md5 ff3d367806f36c7f49224855847bdc6c. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 39: st2 x8, st3 x24, st5 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG38C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG38C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0efc even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op5_0b5b$qnv:FAR
        EXTRN   @Op5_0c72$qnv:FAR
        EXTRN   @Op5_0cd2$qnv:FAR
        EXTRN   @Op5_0d30$qnv:FAR

SEG38C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG38C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0efc | st2@ (57,0x28ee) park @0x0efd
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f08 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0f0d
        CALL   FAR PTR @Op5_0c72$qnv                                                         ; 0x0f19 st3@ (5,0xc72) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0f1e | st2@ (57,0x28ee) park @0x0f26
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0f2c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f31 st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh; 0x0f36
        DB 076h, 006h                                                                        ; 0x0f44
        CALL   FAR PTR @Op5_0cd2$qnv                                                         ; 0x0f46 st3@ (5,0xcd2) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0f4b | st2@ (57,0x28ee) park @0x0f53
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0f59
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f5e st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0f63
        CALL   FAR PTR @Op5_0d30$qnv                                                         ; 0x0f6f st3@ (5,0xd30) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0f74 | st2@ (57,0x28ee) park @0x0f7c
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                                ; 0x0f82
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f88 st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah; 0x0f8d
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                                ; 0x0f9b
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x0fa1 st3@ (5,0xb5b) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h; 0x0fa6 | st3@ (4,0x2908) park @0x0fb0
        DB 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x0fb4 | st3@ (4,0x294a) park @0x0fbe
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x0fc2 | st3@ (4,0x294a) park @0x0fcc
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0fd0
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0fde | st5@ (38,0x0fb0) park @0x0fe6
        DB 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh; 0x0fec | st5@ (38,0x0fcc) park @0x0ff6; st5@ (38,0x0fbe) park @0x0fee; st2@ (57,0x28ee) park @0x0ff9
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                  ; 0x0ffa
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1005 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x100a | st5@ (38,0x0fda) park @0x100e; st2@ (38,0x0fb0) park @0x100b
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1010 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x1015
        DB 0eeh, 050h                                                                        ; 0x1023
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x1025 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x102a
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x1038
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x103d st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x1042
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x104d st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x1052
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x1060
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1069 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x106e
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x107c
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x108a | st3@ (4,0x2908) park @0x108e
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1098 | st3@ (4,0x294a) park @0x1098
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x10a6 | st3@ (4,0x294a) park @0x10a6
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x10b4 | st5@ (38,0x108e) park @0x10c0
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x10c2 | st5@ (38,0x10a6) park @0x10c8; st2@ (57,0x28ee) park @0x10cb
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x10d0 | st2@ (38,0x0fb0) park @0x10dd
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x10d7 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x10dc | st5@ (38,0x10b4) park @0x10e0; st2@ (38,0x0fb0) park @0x10dd
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x10e2 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x10e7
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x10f5
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x10fd st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x1102
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x1110
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x111e
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1128 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x112d
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x113b
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x1149

SEG38C  ENDS
        END
