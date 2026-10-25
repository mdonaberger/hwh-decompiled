; O9_03FC.ASM - MAIN16.DLL ord-9 cell [0x03fc,0x05ba) (446 B of 6003; seg 9 gid 0x1040, the 10-fn chain [0x03fc..0x0595) + run [0x0595,0x05ba)).
; Segment md5 87a46704aaf2d4d7178cd59102bf533e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 30: st2 x10, st3 x20; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG09C block in
; S27CUT-A.RSP as the wave-W2C group AFTER the W2A/W2B groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG09C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x03fc even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2c, org run 20261023-2328, lane WaveW2c.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op5_0841$qnv:FAR
        EXTRN   @Op5_090e$qnv:FAR
        EXTRN   @Op5_095b$qnv:FAR
        EXTRN   @Op5_0aa1$qnv:FAR
        EXTRN   @Op5_0b5b$qnv:FAR
        EXTRN   @Op5_0c72$qnv:FAR
        EXTRN   @Op5_0cd2$qnv:FAR
        EXTRN   @Op5_0d30$qnv:FAR

SEG09C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG09C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x03fc | st2@ (57,0x04e4) park @0x03fd
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0408 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x040d
        CALL   FAR PTR @Op5_0841$qnv                                                         ; 0x0419 st3@ (5,0x841) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x041e | st2@ (57,0x04e4) park @0x0426
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x042c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0431 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0436
        CALL   FAR PTR @Op5_090e$qnv                                                         ; 0x0442 st3@ (5,0x90e) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0447 | st2@ (57,0x04e4) park @0x044f
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0455
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x045a st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x045f
        CALL   FAR PTR @Op5_095b$qnv                                                         ; 0x046b st3@ (5,0x95b) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0470 | st2@ (57,0x04e4) park @0x0478
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x047e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0483 st3@ (1,0x4106) EMITTED
        DB 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x0488
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x0491 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0496 | st2@ (57,0x04e4) park @0x049e
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x04a4
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x04a9 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 048h, 066h, 050h, 0ffh, 076h; 0x04ae
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x04bc
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x04c0 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x04c5 | st2@ (57,0x04e4) park @0x04cd
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x04d3
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x04d8 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x04dd
        CALL   FAR PTR @Op5_0c72$qnv                                                         ; 0x04e9 st3@ (5,0xc72) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x04ee | st2@ (57,0x04e4) park @0x04f6
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x04fc
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0501 st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh; 0x0506
        DB 076h, 006h                                                                        ; 0x0514
        CALL   FAR PTR @Op5_0cd2$qnv                                                         ; 0x0516 st3@ (5,0xcd2) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x051b | st2@ (57,0x04e4) park @0x0523
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0529
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x052e st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0533
        CALL   FAR PTR @Op5_0d30$qnv                                                         ; 0x053f st3@ (5,0xd30) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0544 | st2@ (57,0x04e4) park @0x054c
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                                ; 0x0552
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0558 st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah; 0x055d
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                                ; 0x056b
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x0571 st3@ (5,0xb5b) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x0576 | st2@ (57,0x0620) park @0x0581
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x0584
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x058c st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h; 0x0591 | st3@ (8,0x1c29) park @0x0595
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h; 0x059f
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 095h, 005h, 000h      ; 0x05ad

SEG09C  ENDS
        END
