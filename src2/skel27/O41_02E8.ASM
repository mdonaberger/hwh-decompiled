; O41_02E8.ASM - MAIN16.DLL ord-41 cell [0x02e8,0x0522) (570 B of 5595; seg 41 gid 0x1140, fns [0x02e8..0x0522) - replica band 1 tail (10 fns)).
; Segment md5 e0f850b1988be2ea0e1375c36cf59af1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 37: st2 x11, st2+add x2, st3 x24; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG41C block in
; S27CUT-A/B.RSP directly after the wave-W1B block (after O54_0EA8.OBJ+, before
; T50TRIO.OBJ); SEG27B.ASM's SEG41C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x02e8 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2a, org run 20261023-2235, lane WaveW2a.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0f0e$qnv:FAR
        EXTRN   @Op5_06cc$qnv:FAR
        EXTRN   @Op5_075a$qnv:FAR
        EXTRN   @Op5_0841$qnv:FAR
        EXTRN   @Op5_090e$qnv:FAR
        EXTRN   @Op5_09c9$qnv:FAR
        EXTRN   @Op5_0aa1$qnv:FAR
        EXTRN   @Op5_0c72$qnv:FAR
        EXTRN   @Op5_0cd2$qnv:FAR
        EXTRN   @Op5_0d30$qnv:FAR

SEG41C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG41C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h      ; 0x02e8 | st2@ (57,0x2958) park @0x02e9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x02f5 st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0ffh, 076h; 0x02fa
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x0308
        CALL   FAR PTR @Op24_0f0e$qnv                                                        ; 0x030c st3@ (24,0xf0e) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x0311 | st2@ (57,0x2958) park @0x031c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x031f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0327 st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh; 0x032c
        DB 076h, 006h                                                                        ; 0x033a
        CALL   FAR PTR @Op5_09c9$qnv                                                         ; 0x033c st3@ (5,0x9c9) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0341 | st2@ (57,0x2958) park @0x0349
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x034f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0354 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x0359
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0362 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 01ch, 0ffh; 0x0367
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x0375
        CALL   FAR PTR @Op5_06cc$qnv                                                         ; 0x037a st3@ (5,0x6cc) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x037f | st2@ (40,0x26b3) park @0x0389
        DB 007h, 0bbh, 026h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x038d
        DB 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x039b | st2@ (57,0x2958) park @0x03a1
        DB 0d8h, 033h, 0c0h                                                                  ; 0x03a9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x03ac st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x03b1
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x03ba st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 020h, 066h; 0x03bf
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x03cd
        CALL   FAR PTR @Op5_075a$qnv                                                         ; 0x03d6 st3@ (5,0x75a) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x03db | st2@ (40,0x26b3) park @0x03e5
        DB 007h, 0bbh, 026h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x03e9
        DB 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x03f7 | st2@ (57,0x2958) park @0x03fd
        DB 0d8h, 033h, 0c0h                                                                  ; 0x0405
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0408 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x040d
        CALL   FAR PTR @Op5_0841$qnv                                                         ; 0x0419 st3@ (5,0x841) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x041e | st2@ (57,0x2958) park @0x0426
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x042c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0431 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0436
        CALL   FAR PTR @Op5_090e$qnv                                                         ; 0x0442 st3@ (5,0x90e) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0447 | st2@ (57,0x2958) park @0x044f
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0455
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x045a st3@ (1,0x4106) EMITTED
        DB 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x045f
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x0468 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x046d | st2@ (57,0x2958) park @0x0475
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x047b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0480 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 048h, 066h, 050h, 0ffh, 076h; 0x0485
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x0493
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x0497 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x049c | st2@ (57,0x2958) park @0x04a4
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x04aa
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x04af st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x04b4
        CALL   FAR PTR @Op5_0c72$qnv                                                         ; 0x04c0 st3@ (5,0xc72) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x04c5 | st2@ (57,0x2958) park @0x04cd
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x04d3
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x04d8 st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh; 0x04dd
        DB 076h, 006h                                                                        ; 0x04eb
        CALL   FAR PTR @Op5_0cd2$qnv                                                         ; 0x04ed st3@ (5,0xcd2) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x04f2 | st2@ (57,0x2958) park @0x04fa
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0500
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0505 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x050a
        CALL   FAR PTR @Op5_0d30$qnv                                                         ; 0x0516 st3@ (5,0xd30) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh                                          ; 0x051b

SEG41C  ENDS
        END
