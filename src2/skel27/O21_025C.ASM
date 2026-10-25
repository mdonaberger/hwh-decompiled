; O21_025C.ASM - MAIN16.DLL ord-21 cell [0x025c,0x04f4) (664 B of 7044; seg 21 gid 0x10a0, the 7-fn chain [0x025c..0x04f4) (025c/02f7/035f/0393/03dd/0417/049a)).
; Segment md5 7d2b556a3c592d1a538cb05751481ec6. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 27: st2 x8, st2+add x4, st3 x14, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG21C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG21C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x025c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.
; MINTS 004-recw3b (fn=1, data=0, record-demand asserted):
;   @Op21_02f7$qnv@0x02f7


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op21_077c$qnv:FAR
        EXTRN   @Op2_11d5$qnv:FAR
        EXTRN   @Op2_1ba7$qnv:FAR
        EXTRN   @Op34_025c$qnv:FAR
        EXTRN   @Op34_0356$qnv:FAR
        EXTRN   @Op34_05b9$qnv:FAR

SEG21C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG21C

        PUBLIC  @Op21_02f7$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x025c | st2@ (57,0x1ace) park @0x025d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0268 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 026h                              ; 0x026d
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0276 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 05fh, 08ah; 0x027b
        DB 046h, 016h, 050h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h; 0x0289
        DB 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h      ; 0x0297
        CALL   FAR PTR @Op34_025c$qnv                                                        ; 0x02a4 st3@ (34,0x25c) EMITTED
        DB 083h, 0c4h, 012h, 08bh, 046h, 006h, 005h, 01eh, 000h, 0ffh, 076h, 008h, 050h      ; 0x02a9
        CALL   FAR PTR @Op2_1ba7$qnv                                                         ; 0x02b6 st3@ (2,0x1ba7) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h                                                ; 0x02bb
        MOV    WORD PTR ES:[BX+2], SEG @Op21_077c$qnv                                        ; 0x02c1 st2@ (21,0x77c) EMITTED
        DB 026h, 0c7h                                                                        ; 0x02c7
        DB 007h, 084h, 007h, 0c4h, 05eh, 006h                                                ; 0x02c9
        MOV    WORD PTR ES:[BX+20h], SEG @Op21_077c$qnv                                      ; 0x02cf st2@ (21,0x77c) EMITTED
        DB 026h, 0c7h                                                                        ; 0x02d5
        DB 047h, 01eh, 090h, 007h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 022h, 0ffh, 0ffh; 0x02d7
        DB 0ffh, 0ffh, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h; 0x02e5
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x02f3
@Op21_02f7$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x02f7 | st2@ (57,0x1ace) park @0x02f8
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0303 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0308
        DB 000h, 074h, 041h, 0c4h, 05eh, 006h                                                ; 0x0316
        MOV    WORD PTR ES:[BX+2], SEG @Op21_077c$qnv                                        ; 0x031c st2@ (21,0x77c) EMITTED
        DB 026h, 0c7h                                                                        ; 0x0322
        DB 007h, 084h, 007h, 0c4h, 05eh, 006h                                                ; 0x0324
        MOV    WORD PTR ES:[BX+20h], SEG @Op21_077c$qnv                                      ; 0x032a st2@ (21,0x77c) EMITTED
        DB 026h, 0c7h                                                                        ; 0x0330
        DB 047h, 01eh, 090h, 007h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0332
        CALL   FAR PTR @Op34_0356$qnv                                                        ; 0x033e st3@ (34,0x356) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x0343
        DB 006h                                                                              ; 0x0351
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0352 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0357 | st2@ (57,0x1ace) park @0x0360
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x0365
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x036b st3@ (1,0x4106) EMITTED
        DB 06ah, 000h, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h; 0x0370 | st2@ (21,0x0000) park @0x0373; st5@ (21,0x0393) park @0x0376
        DB 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 09ch, 001h; 0x037e
        DB 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x038c | st2@ (57,0x1ace) park @0x0394
        DB 01eh, 08eh, 0d8h, 0b8h, 016h, 000h                                                ; 0x039a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x03a0 st3@ (1,0x4106) EMITTED
        DB 016h, 08dh, 046h, 0e8h, 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0b0h, 002h; 0x03a5
        DB 083h, 0c4h, 004h, 066h, 08bh, 046h, 0eeh, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh; 0x03b3
        DB 0fah, 000h, 074h, 011h, 0ffh, 076h, 006h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 090h; 0x03c1
        DB 00eh, 0e8h, 00ah, 000h, 083h, 0c4h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh; 0x03cf
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x03dd | st2@ (57,0x1ace) park @0x03de
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x03e9 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh; 0x03ee
        DB 077h, 006h, 026h, 0ffh, 077h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 004h, 026h; 0x03fc
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 00ch, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh, 0b8h; 0x040a
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x0418 | st2@ (57,0x1ace) park @0x0418
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0423 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 022h, 0c4h, 05eh; 0x0428
        DB 006h, 066h, 026h, 083h, 07fh, 019h, 000h, 074h, 057h, 066h, 083h, 07eh, 00ah, 000h; 0x0436
        DB 07ch, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h; 0x0444
        DB 00bh, 0c2h, 074h, 018h, 066h, 083h, 07eh, 00ah, 000h, 07ch, 008h, 08bh, 056h, 008h; 0x0452
        DB 08bh, 046h, 006h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 005h, 01eh, 000h, 0ebh, 013h; 0x0460
        DB 066h, 083h, 07eh, 00ah, 000h, 07ch, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0ebh; 0x046e
        DB 004h, 033h, 0d2h, 033h, 0c0h, 052h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01bh; 0x047c
        DB 026h, 0ffh, 077h, 019h                                                            ; 0x048a
        CALL   FAR PTR @Op2_11d5$qnv                                                         ; 0x048e st3@ (2,0x11d5) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0493 | st2@ (57,0x1ace) park @0x049b
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x04a1
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x04a6 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 01dh, 000h, 075h, 03bh, 06ah, 000h, 066h, 06ah; 0x04ab
        DB 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh; 0x04b9
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 09ch, 001h, 083h, 0c4h, 00ah, 0c4h, 01eh, 00ch, 04fh; 0x04c7
        DB 026h, 0ffh, 09fh, 0a0h, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x04d5
        CALL   FAR PTR @Op34_05b9$qnv                                                        ; 0x04e0 st3@ (34,0x5b9) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 01dh, 001h, 01fh, 05dh, 04dh; 0x04e5
        DB 0cbh                                                                              ; 0x04f3

SEG21C  ENDS
        END
