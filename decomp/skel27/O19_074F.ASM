; O19_074F.ASM - MAIN16.DLL ord-19 cell [0x074f,0x0928) (473 B of 6169; seg 19 gid 0x1090, the 7-fn chain [0x074f..0x0928) (074f/0780/07da/07ef/085b/089c + runs)).
; Segment md5 42857ce4f08669c7e2bd4d4cc360fb36. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 34: st2 x6, st2+add x2, st3 x26; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG19C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG19C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x074f ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op19_07ef$qnv@0x07ef, @Op19_085b$qnv@0x085b


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_3fa4$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op29_1a6d$qnv:FAR
        EXTRN   @Op51_00be$qnv:FAR
        EXTRN   @Op51_0122$qnv:FAR
        EXTRN   @Op19_0322$qnv:FAR
        EXTRN   @Op19_038f$qnv:FAR
        EXTRN   @Op19_05c3$qnv:FAR
        EXTRN   @Op19_162a$qnv:FAR
        EXTRN   @Op19_167c$qnv:FAR
        EXTRN   @Op19_1777$qnv:FAR
        EXTRN   @Op19_1795$qnv:FAR
        EXTRN   @Op6_0602$qnv:FAR
        EXTRN   @Op6_06c4$qnv:FAR
        EXTRN   @Op6_19d7$qnv:FAR
        EXTRN   @Op6_1aff$qnv:FAR

SEG19C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG19C

        PUBLIC  @Op19_07ef$qnv, @Op19_085b$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h      ; 0x074f | st2@ (57,0x127c) park @0x0750
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x075c st3@ (1,0x4106) EMITTED
        DB 06ah, 003h, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh                       ; 0x0761
        CALL   FAR PTR @Op6_0602$qnv                                                        ; 0x076b st3@ (6,0x602) EMITTED
        DB 083h, 0c4h, 006h, 089h, 046h, 0fch, 08bh, 046h, 0fch, 08dh, 066h, 0feh, 01fh, 05dh; 0x0770
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h; 0x077e | st2@ (57,0x127c) park @0x0781
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x078c st3@ (1,0x4106) EMITTED
        DB 06ah, 003h, 0ffh, 076h, 006h, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh     ; 0x0791
        CALL   FAR PTR @Op6_06c4$qnv                                                        ; 0x079e st3@ (6,0x6c4) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh                                         ; 0x07a3
; MINTS TQ1 (readout 026): @Op19_07aa$qnv (additive home at the standing row start; zero image bytes)
        PUBLIC  @Op19_07aa$qnv
@Op19_07aa$qnv  LABEL   BYTE
        DD     FAR PTR @Op6_1aff$qnv                                                        ; 0x07aa st3@ (6,0x1aff) EMITTED
        DB 000h, 000h, 000h, 000h                                                           ; 0x07ae
        DD     FAR PTR @Op19_07ef$qnv                                                       ; 0x07b2 st3@ (19,0x7ef) EMITTED
; MINTS TQ1 (readout 026): @Op19_07b6$qnv (additive home at the standing row start; zero image bytes)
        PUBLIC  @Op19_07b6$qnv
@Op19_07b6$qnv  LABEL   BYTE
        DD     FAR PTR @Op6_19d7$qnv                                                        ; 0x07b6 st3@ (6,0x19d7) EMITTED
        DB 000h, 000h, 000h, 000h                                                           ; 0x07ba
        DD     FAR PTR @Op19_0322$qnv                                                       ; 0x07be st3@ (19,0x322) EMITTED
        DD     FAR PTR @Op19_162a$qnv                                                       ; 0x07c2 st3@ (19,0x162a) EMITTED
        DD     FAR PTR @Op19_167c$qnv                                                       ; 0x07c6 st3@ (19,0x167c) EMITTED
        DD     FAR PTR @Op19_1777$qnv                                                       ; 0x07ca st3@ (19,0x1777) EMITTED
        DD     FAR PTR @Op19_1795$qnv                                                       ; 0x07ce st3@ (19,0x1795) EMITTED
        DD     FAR PTR @Op19_05c3$qnv                                                       ; 0x07d2 st3@ (19,0x5c3) EMITTED
        DD     FAR PTR @Op19_038f$qnv                                                       ; 0x07d6 st3@ (19,0x38f) EMITTED
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x07da | st2@ (57,0x127c) park @0x07db
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x07e6 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x07eb
@Op19_07ef$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x07ef | st2@ (57,0x127c) park @0x07f0
        DB 033h, 0c0h                                                                        ; 0x07f9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x07fb st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0800
        DB 000h, 074h, 045h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x080e | st2@ (19,0x07aa) park @0x0818
        DB 007h, 0b2h, 007h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h; 0x081c
        CALL   FAR PTR @Op1_3fa4$qnv                                                         ; 0x082a st3@ (1,0x3fa4) EMITTED
        DB 083h, 0c4h, 004h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x082f
        CALL   FAR PTR @Op51_0122$qnv                                                        ; 0x083a st3@ (51,0x122) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x083f
        DB 006h                                                                              ; 0x084d
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x084e st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x0853
@Op19_085b$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x085b | st2@ (57,0x127c) park @0x085c
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x0861
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0867 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 00ah, 077h, 00ch; 0x086c
        DB 01eh, 068h, 0d5h, 012h                                                            ; 0x087a
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x087e st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 00ah, 026h, 08bh, 047h, 008h; 0x0883
        DB 08bh, 05eh, 00ah, 003h, 0dbh, 003h, 0c3h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh; 0x0891 | st2@ (57,0x127c) park @0x089d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                              ; 0x089f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x08a8 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 00ch                              ; 0x08ad
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x08b6 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 050h, 066h; 0x08bb
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x08c9
        CALL   FAR PTR @Op51_00be$qnv                                                        ; 0x08d2 st3@ (51,0xbe) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x08d7 | st2@ (19,0x07aa) park @0x08e1
        DB 007h, 0b2h, 007h, 08bh, 046h, 00ah, 003h, 0c0h, 050h                              ; 0x08e5
        CALL   FAR PTR @Op1_4080$qnv                                                         ; 0x08ee st3@ (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h; 0x08f3
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 008h, 000h, 075h, 00ch, 01eh, 068h, 0c6h; 0x0901
        DB 012h                                                                              ; 0x090f
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x0910 st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x0915
        DB 006h, 01fh, 05dh, 04dh, 0cbh                                                      ; 0x0923

SEG19C  ENDS
        END
