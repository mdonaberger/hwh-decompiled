; O19_025C.ASM - MAIN16.DLL ord-19 cell [0x025c,0x04ff) (675 B of 6169; seg 19 gid 0x1090, the 4-fn chain [0x025c..0x04ff) (025c/0322/038f/04d1)).
; Segment md5 42857ce4f08669c7e2bd4d4cc360fb36. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 34: st2 x4, st2+add x6, st3 x22, st5 x2; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG19C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG19C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x025c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=3, data=0, record-demand asserted):
;   @Op19_025c$qnv@0x025c, @Op19_0322$qnv@0x0322, @Op19_038f$qnv@0x038f


        .286

        EXTRN   @Op1_2c65$qnv:FAR
        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op54_0eeb$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   @Op6_0e3e$qnv:FAR

SEG19C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG19C

        PUBLIC  @Op19_025c$qnv, @Op19_0322$qnv, @Op19_038f$qnv

@Op19_025c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x025c | st2@ (57,0x127c) park @0x025d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0268 st3@ (1,0x4106) EMITTED
        DB 056h, 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 02dh                        ; 0x026d
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0277 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 086h; 0x027c
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x028a | st3@ (19,0x1518) park @0x0292
        DB 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 0beh; 0x0298 | st2@ (19,0x07b6) park @0x02a0
        DB 007h, 066h, 06ah, 005h, 08bh, 046h, 006h, 005h, 021h, 000h, 0ffh, 076h, 008h, 050h; 0x02a6
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h; 0x02b4 | st3@ (19,0x089c) park @0x02b5
        DB 017h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 019h, 0ffh, 0ffh, 0ffh; 0x02c2
        DB 0ffh, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 01dh, 0ffh, 0ffh, 0ffh, 0ffh, 0c4h; 0x02d0
        DB 05eh, 006h, 026h, 0c7h, 047h, 015h, 000h, 000h, 033h, 0f6h, 0ebh, 022h, 066h, 00fh; 0x02de
        DB 0bfh, 0c6h, 066h, 050h, 08bh, 046h, 006h, 005h, 021h, 000h, 0ffh, 076h, 008h, 050h; 0x02ec
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh, 0c2h, 026h, 0c7h; 0x02fa | st3@ (19,0x085b) park @0x02fb
        DB 007h, 000h, 000h, 046h, 083h, 0feh, 005h, 07ch, 0d9h, 066h, 036h, 0ffh, 006h, 010h; 0x0308
        DB 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 05eh, 01fh, 05dh, 04dh, 0cbh           ; 0x0316
@Op19_0322$qnv:
        DB 0b8h, 0ffh                                                                       ; 0x0322 | st2@ (57,0x127c) park @0x0323
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                        ; 0x0324
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x032e st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0333
        DB 000h, 074h, 046h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0341 | st2@ (19,0x07b6) park @0x034b
        DB 007h, 0beh, 007h, 06ah, 002h, 08bh, 046h, 006h, 005h, 021h, 000h, 0ffh, 076h, 008h; 0x034f
        DB 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah, 000h, 0ffh, 076h, 008h; 0x035d | st3@ (19,0x07ef) park @0x035f
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 0f7h, 0c6h, 001h; 0x036b | st3@ (19,0x1596) park @0x036f
        DB 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x0379
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0382 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x0387
@Op19_038f$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x038f | st2@ (57,0x127c) park @0x0390
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h                                          ; 0x0395
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x039c st3@ (1,0x4106) EMITTED
        DB 066h, 06ah, 004h, 08bh, 046h, 006h, 005h, 021h, 000h, 0ffh, 076h, 008h, 050h, 09ah; 0x03a1
        DB 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 066h, 06ah, 003h, 08bh, 046h; 0x03af | st3@ (19,0x085b) park @0x03af
        DB 006h, 005h, 021h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x03bd | st3@ (19,0x085b) park @0x03c6
        DB 0c4h, 008h, 052h, 050h, 066h, 06ah, 002h, 08bh, 046h, 006h, 005h, 021h, 000h, 0ffh; 0x03cb
        DB 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 066h; 0x03d9 | st3@ (19,0x085b) park @0x03dd
        DB 06ah, 001h, 08bh, 046h, 006h, 005h, 021h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh; 0x03e7 | st3@ (19,0x085b) park @0x03f4
        DB 0ffh, 000h, 000h, 083h, 0c4h, 008h, 052h, 050h, 066h, 06ah, 000h, 08bh, 046h, 006h; 0x03f5
        DB 005h, 021h, 000h, 0ffh, 076h, 008h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h; 0x0403 | st3@ (19,0x085b) park @0x040b
        DB 008h, 052h, 050h, 016h, 08dh, 046h, 0fch, 050h, 08bh, 046h, 006h, 005h, 01dh, 000h; 0x0411
        DB 0ffh, 076h, 008h, 050h, 08bh, 046h, 006h, 005h, 019h, 000h, 0ffh, 076h, 008h, 050h; 0x041f
        DB 08bh, 046h, 006h, 005h, 017h, 000h, 0ffh, 076h, 008h, 050h, 01eh, 068h, 07ch, 012h; 0x042d
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00eh, 026h, 0ffh, 077h, 00ch                  ; 0x043b
        CALL   FAR PTR @Op1_2c65$qnv                                                         ; 0x0446 st3@ (1,0x2c65) EMITTED
        DB 083h, 0c4h, 02ch, 089h, 046h, 0fah, 083h, 07eh, 0fah, 009h, 074h, 032h, 066h, 06ah; 0x044b
        DB 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h; 0x0459 | st2@ (8,0x1a05) park @0x0461; st5@ (8,0x1a05) park @0x0464
        DB 06ah, 000h, 016h, 08dh, 046h, 0f8h, 050h                                          ; 0x0467
        CALL   FAR PTR @Op54_0eeb$qnv                                                        ; 0x046e st3@ (54,0xeeb) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 046h, 0f8h, 016h, 050h, 068h, 000h, 000h, 068h, 0d1h, 019h; 0x0473 | st2@ (8,0x19d1) park @0x047c
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x0481 st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 066h, 00fh, 0bfh, 046h, 0fch, 0c4h, 05eh, 006h, 066h, 026h, 03bh; 0x0486
        DB 047h, 025h, 074h, 032h, 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h; 0x0494
        DB 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 016h, 08dh, 046h, 0f6h, 050h      ; 0x04a2 | st5@ (8,0x1a05) park @0x04a5; st2@ (8,0x1a05) park @0x04a2
        CALL   FAR PTR @Op54_0eeb$qnv                                                        ; 0x04af st3@ (54,0xeeb) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 046h, 0f6h, 016h, 050h, 068h, 000h, 000h, 068h, 0d1h, 019h; 0x04b4 | st2@ (8,0x19d1) park @0x04bd
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x04c2 st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x04c7 | st2@ (57,0x127c) park @0x04d2
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x04d5
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x04dd st3@ (1,0x4106) EMITTED
        DB 06ah, 003h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 015h, 0ffh, 036h, 04ah, 04fh, 0ffh; 0x04e2
        DB 036h, 048h, 04fh                                                                 ; 0x04f0
        CALL   FAR PTR @Op6_0e3e$qnv                                                        ; 0x04f3 st3@ (6,0xe3e) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x04f8

SEG19C  ENDS
        END
