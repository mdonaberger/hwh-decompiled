; O9_0235.ASM - MAIN16.DLL ord-9 cell [0x0235,0x03fc) (455 B of 6003; seg 9 gid 0x1040, the 7-fn chain [0x0235..0x03fc) (035..03a0 x6 + tail)).
; Segment md5 87a46704aaf2d4d7178cd59102bf533e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 27: st2 x7, st2+add x3, st3 x17; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG09C block in
; S27CUT-A.RSP as the wave-W2C group AFTER the W2A/W2B groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG09C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0235 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2c, org run 20261023-2328, lane WaveW2c.

        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0ec1$qnv:FAR
        EXTRN   @Op24_0f0e$qnv:FAR
        EXTRN   @Op5_06cc$qnv:FAR
        EXTRN   @Op5_075a$qnv:FAR
        EXTRN   @Op5_07e8$qnv:FAR
        EXTRN   @Op5_09c9$qnv:FAR
        EXTRN   @Op5_0aa1$qnv:FAR

SEG09C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG09C
; MINTS T7 (boot-32 tranche, lane Tq7): @Op9_0235$qnv, @Op9_0348$qnv
; (zero image bytes; header-list PUBLIC - the 028 sec-1 law).
        PUBLIC  @Op9_0235$qnv, @Op9_0348$qnv

@Op9_0235$qnv  LABEL   BYTE
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0235 | st2@ (57,0x04e4) park @0x0236
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0241 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0246
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0254 | st2@ (8,0x20cd) park @0x025e
        DB 007h, 0d5h, 020h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0262
        CALL   FAR PTR @Op5_07e8$qnv                                                         ; 0x026d st3@ (5,0x7e8) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x0272
        DB 006h                                                                              ; 0x0280
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0281 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0286 | st2@ (57,0x04e4) park @0x028f
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x0294
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x029a st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                        ; 0x029f
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x02a9 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x02ae | st2@ (57,0x04e4) park @0x02b6
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                                ; 0x02bc
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x02c2 st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0ffh, 076h; 0x02c7
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x02d5
        CALL   FAR PTR @Op24_0ec1$qnv                                                        ; 0x02d9 st3@ (24,0xec1) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x02de | st2@ (57,0x04e4) park @0x02e9
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                              ; 0x02ec
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x02f5 st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0ffh, 076h; 0x02fa
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x0308
        CALL   FAR PTR @Op24_0f0e$qnv                                                        ; 0x030c st3@ (24,0xf0e) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x0311 | st2@ (57,0x04e4) park @0x031c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x031f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0327 st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh; 0x032c
        DB 076h, 006h                                                                        ; 0x033a
        CALL   FAR PTR @Op5_09c9$qnv                                                         ; 0x033c st3@ (5,0x9c9) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh                         ; 0x0341 | st2@ (57,0x04e4) park @0x0349
@Op9_0348$qnv  LABEL   BYTE
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                         ; 0x0348 (split tail)
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x034f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0354 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x0359
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0362 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 01ch, 0ffh; 0x0367
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x0375
        CALL   FAR PTR @Op5_06cc$qnv                                                         ; 0x037a st3@ (5,0x6cc) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x037f | st2@ (8,0x20cd) park @0x0389
        DB 007h, 0d5h, 020h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x038d
        DB 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x039b | st2@ (57,0x04e4) park @0x03a1
        DB 0d8h, 033h, 0c0h                                                                  ; 0x03a9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x03ac st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x03b1
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x03ba st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 020h, 066h; 0x03bf
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x03cd
        CALL   FAR PTR @Op5_075a$qnv                                                         ; 0x03d6 st3@ (5,0x75a) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x03db | st2@ (8,0x20cd) park @0x03e5
        DB 007h, 0d5h, 020h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x03e9
        DB 006h, 01fh, 05dh, 04dh, 0cbh                                                      ; 0x03f7

SEG09C  ENDS
        END
