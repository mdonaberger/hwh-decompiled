; O9_0C86.ASM - MAIN16.DLL ord-9 cell [0x0c86,0x0e17) (401 B of 6003; seg 9 gid 0x1040, fn [0x0c86,0x0d1c) + run [0x0d1c,0x0d58) + fn [0x0d58,0x0ddb) + run [0x0ddb,0x0e17)).
; Segment md5 87a46704aaf2d4d7178cd59102bf533e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 26: st2 x4, st3 x16, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG09C block in
; S27CUT-A.RSP as the wave-W2C group AFTER the W2A/W2B groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG09C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0c86 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2c, org run 20261023-2328, lane WaveW2c.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG09C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG09C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x0c86 | st2@ (57,0x054c) park @0x0c87
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0c93 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0c98 | st5@ (9,0x0c68) park @0x0c9c; st2@ (9,0x0c3e) park @0x0c99
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0c9e st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x0ca3
        DB 0eeh, 050h                                                                        ; 0x0cb1
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0cb3 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x0cb8
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x0cc6
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x0ccb st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0cd0
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0cdb st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x0ce0
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x0cee
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0cf7 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0cfc
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0d0a
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0d18 | st3@ (4,0x2908) park @0x0d1c
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0d26 | st3@ (4,0x294a) park @0x0d26
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0d34 | st3@ (4,0x294a) park @0x0d34
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0d42 | st5@ (9,0x0d1c) park @0x0d4e
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0d50 | st5@ (9,0x0d34) park @0x0d56; st2@ (57,0x054c) park @0x0d59
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x0d5e | st2@ (9,0x0c3e) park @0x0d6b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d65 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0d6a | st5@ (9,0x0d42) park @0x0d6e; st2@ (9,0x0c3e) park @0x0d6b
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0d70 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x0d75
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x0d83
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0d8b st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x0d90
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x0d9e
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x0dac
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0db6 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0dbb
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0dc9
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0dd7 | st3@ (4,0x2908) park @0x0ddb
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0de5 | st3@ (4,0x294a) park @0x0de5
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0df3 | st3@ (4,0x294a) park @0x0df3
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0e01 | st5@ (9,0x0ddb) park @0x0e0d
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh                                    ; 0x0e0f | st5@ (9,0x0df3) park @0x0e15

SEG09C  ENDS
        END
