; O38_0235.ASM - MAIN16.DLL ord-38 cell [0x0235,0x0466) (561 B of 6947; seg 38 gid 0x1128, fn [0x0235,0x028e) + fn [0x028e,0x02b5) + fn [0x02b5,0x02e2) + fn [0x02e2,0x033a) + fn [0x033a,0x0396) + fn [0x0396,0x03bf) + fn [0x03bf,0x03e8) + fn [0x03e8,0x040e) + fn [0x040e,0x043d) + fn [0x043d,0x0466) - BYTE at the odd seam).
; Segment md5 ff3d367806f36c7f49224855847bdc6c. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 36: st2 x10, st2+add x3, st3 x23; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG38C block in
; S27CUT-A.RSP as the wave-W3A group AFTER the W2A/W2B/W2C/W2D/W2E groups (all
; between the last wave group and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG38C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0235 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w3a, org run 20261024-0109, lane WaveW3a.

        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op5_06cc$qnv:FAR
        EXTRN   @Op5_075a$qnv:FAR
        EXTRN   @Op5_07e8$qnv:FAR
        EXTRN   @Op5_0841$qnv:FAR
        EXTRN   @Op5_090e$qnv:FAR
        EXTRN   @Op5_09c9$qnv:FAR
        EXTRN   @Op5_0aa1$qnv:FAR
        EXTRN   @Op5_0c72$qnv:FAR

SEG38C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG38C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0235 | st2@ (57,0x26f0) park @0x0236
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0241 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0246
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0254 | st2@ (37,0x201b) park @0x025e
        DB 007h, 023h, 020h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0262
        CALL   FAR PTR @Op5_07e8$qnv                                                         ; 0x026d st3@ (5,0x7e8) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x0272
        DB 006h                                                                              ; 0x0280
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0281 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0286 | st2@ (57,0x26f0) park @0x028f
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x0294
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x029a st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                        ; 0x029f
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x02a9 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x02ae | st2@ (57,0x26f0) park @0x02b6
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x02bc
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x02c1 st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh; 0x02c6
        DB 076h, 006h                                                                        ; 0x02d4
        CALL   FAR PTR @Op5_09c9$qnv                                                         ; 0x02d6 st3@ (5,0x9c9) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x02db | st2@ (57,0x26f0) park @0x02e3
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x02e9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x02ee st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x02f3
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x02fc st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 01ch, 0ffh; 0x0301
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x030f
        CALL   FAR PTR @Op5_06cc$qnv                                                         ; 0x0314 st3@ (5,0x6cc) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0319 | st2@ (37,0x201b) park @0x0323
        DB 007h, 023h, 020h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x0327
        DB 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x0335 | st2@ (57,0x26f0) park @0x033b
        DB 0d8h, 033h, 0c0h                                                                  ; 0x0343
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0346 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x034b
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0354 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 020h, 066h; 0x0359
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x0367
        CALL   FAR PTR @Op5_075a$qnv                                                         ; 0x0370 st3@ (5,0x75a) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0375 | st2@ (37,0x201b) park @0x037f
        DB 007h, 023h, 020h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x0383
        DB 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x0391 | st2@ (57,0x26f0) park @0x0397
        DB 0d8h, 033h, 0c0h                                                                  ; 0x039f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x03a2 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x03a7
        CALL   FAR PTR @Op5_0841$qnv                                                         ; 0x03b3 st3@ (5,0x841) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x03b8 | st2@ (57,0x26f0) park @0x03c0
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x03c6
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x03cb st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x03d0
        CALL   FAR PTR @Op5_090e$qnv                                                         ; 0x03dc st3@ (5,0x90e) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x03e1 | st2@ (57,0x26f0) park @0x03e9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x03ef
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x03f4 st3@ (1,0x4106) EMITTED
        DB 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x03f9
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x0402 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0407 | st2@ (57,0x26f0) park @0x040f
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0415
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x041a st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 048h, 066h, 050h, 0ffh, 076h; 0x041f
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x042d
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x0431 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0436 | st2@ (57,0x26f0) park @0x043e
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0444
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0449 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x044e
        CALL   FAR PTR @Op5_0c72$qnv                                                         ; 0x045a st3@ (5,0xc72) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh                                          ; 0x045f

SEG38C  ENDS
        END
