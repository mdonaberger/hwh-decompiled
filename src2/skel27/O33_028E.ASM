; O33_028E.ASM - MAIN16.DLL ord-33 cell [0x028e,0x049d) (527 B of 7496; seg 33 gid 0x1100, the 10-fn chain [0x028e..0x049d) (028e/02e6/0342/036b/0394/03ba/03e9/0412/043f/0468)).
; Segment md5 70c9bfd28c5d425107145d9e2e3cddb5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 34: st2 x10, st2+add x2, st3 x22; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG33C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's SEG33C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x028e even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op32_1960$qnv:FAR
        EXTRN   @Op5_06cc$qnv:FAR
        EXTRN   @Op5_075a$qnv:FAR
        EXTRN   @Op5_0841$qnv:FAR
        EXTRN   @Op5_090e$qnv:FAR
        EXTRN   @Op5_0aa1$qnv:FAR
        EXTRN   @Op5_0b5b$qnv:FAR
        EXTRN   @Op5_0c72$qnv:FAR
        EXTRN   @Op5_0cd2$qnv:FAR
        EXTRN   @Op5_0d30$qnv:FAR

SEG33C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG33C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x028e | st2@ (57,0x2200) park @0x028f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x029a st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x029f
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x02a8 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 01ch, 0ffh; 0x02ad
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x02bb
        CALL   FAR PTR @Op5_06cc$qnv                                                         ; 0x02c0 st3@ (5,0x6cc) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h                                                ; 0x02c5
        MOV    WORD PTR ES:[BX+2], SEG @Op32_1960$qnv                                        ; 0x02cb st2@ (32,0x1960) EMITTED
        DB 026h, 0c7h                                                                        ; 0x02d1
        DB 007h, 068h, 019h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x02d3
        DB 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x02e1 | st2@ (57,0x2200) park @0x02e7
        DB 0d8h, 033h, 0c0h                                                                  ; 0x02ef
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x02f2 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x02f7
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0300 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 020h, 066h; 0x0305
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x0313
        CALL   FAR PTR @Op5_075a$qnv                                                         ; 0x031c st3@ (5,0x75a) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h                                                ; 0x0321
        MOV    WORD PTR ES:[BX+2], SEG @Op32_1960$qnv                                        ; 0x0327 st2@ (32,0x1960) EMITTED
        DB 026h, 0c7h                                                                        ; 0x032d
        DB 007h, 068h, 019h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x032f
        DB 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x033d | st2@ (57,0x2200) park @0x0343
        DB 0d8h, 033h, 0c0h                                                                  ; 0x034b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x034e st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0353
        CALL   FAR PTR @Op5_0841$qnv                                                         ; 0x035f st3@ (5,0x841) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0364 | st2@ (57,0x2200) park @0x036c
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0372
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0377 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x037c
        CALL   FAR PTR @Op5_090e$qnv                                                         ; 0x0388 st3@ (5,0x90e) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x038d | st2@ (57,0x2200) park @0x0395
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x039b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x03a0 st3@ (1,0x4106) EMITTED
        DB 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x03a5
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x03ae st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x03b3 | st2@ (57,0x2200) park @0x03bb
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x03c1
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x03c6 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 048h, 066h, 050h, 0ffh, 076h; 0x03cb
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x03d9
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x03dd st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x03e2 | st2@ (57,0x2200) park @0x03ea
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x03f0
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x03f5 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x03fa
        CALL   FAR PTR @Op5_0c72$qnv                                                         ; 0x0406 st3@ (5,0xc72) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x040b | st2@ (57,0x2200) park @0x0413
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0419
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x041e st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh; 0x0423
        DB 076h, 006h                                                                        ; 0x0431
        CALL   FAR PTR @Op5_0cd2$qnv                                                         ; 0x0433 st3@ (5,0xcd2) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0438 | st2@ (57,0x2200) park @0x0440
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0446
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x044b st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0450
        CALL   FAR PTR @Op5_0d30$qnv                                                         ; 0x045c st3@ (5,0xd30) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0461 | st2@ (57,0x2200) park @0x0469
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                                ; 0x046f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0475 st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah; 0x047a
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                                ; 0x0488
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x048e st3@ (5,0xb5b) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                        ; 0x0493

SEG33C  ENDS
        END
