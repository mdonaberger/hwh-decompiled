; O18_028E.ASM - MAIN16.DLL ord-18 cell [0x028e,0x04c2) (564 B of 7962; seg 18 gid 0x1088, the 11-fn chain [0x028e..0x04c2) (028e/02b5/02e8/0315/036d/03c9/03f2/041b/0444/046a/0499)).
; Segment md5 e4133980c8da009cce8bf5fd64226851. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 37: st2 x11, st2+add x2, st3 x24; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG18C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG18C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x028e even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op18_0315$qnv@0x0315


        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0f0e$qnv:FAR
        EXTRN   @Op5_06cc$qnv:FAR
        EXTRN   @Op5_075a$qnv:FAR
        EXTRN   @Op5_0841$qnv:FAR
        EXTRN   @Op5_090e$qnv:FAR
        EXTRN   @Op5_095b$qnv:FAR
        EXTRN   @Op5_09c9$qnv:FAR
        EXTRN   @Op5_0aa1$qnv:FAR
        EXTRN   @Op5_0c72$qnv:FAR

SEG18C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG18C

        PUBLIC  @Op18_0315$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x028e | st2@ (57,0x087e) park @0x028f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x029a st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                        ; 0x029f
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x02a9 st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x02ae | st2@ (57,0x087e) park @0x02b6
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                                ; 0x02bc
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x02c2 st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 0ffh, 076h; 0x02c7
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x02d5
        CALL   FAR PTR @Op24_0f0e$qnv                                                        ; 0x02d9 st3@ (24,0xf0e) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x02de | st2@ (57,0x087e) park @0x02e9
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x02ec
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x02f4 st3@ (1,0x4106) EMITTED
        DB 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh; 0x02f9
        DB 076h, 006h                                                                        ; 0x0307
        CALL   FAR PTR @Op5_09c9$qnv                                                         ; 0x0309 st3@ (5,0x9c9) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh                                         ; 0x030e
@Op18_0315$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                                         ; 0x0315 | st2@ (57,0x087e) park @0x0316
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x031c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0321 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x0326
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x032f st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 01ch, 0ffh; 0x0334
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x0342
        CALL   FAR PTR @Op5_06cc$qnv                                                         ; 0x0347 st3@ (5,0x6cc) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x034c | st2@ (17,0x26b0) park @0x0356
        DB 007h, 0b8h, 026h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x035a
        DB 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x0368 | st2@ (57,0x087e) park @0x036e
        DB 0d8h, 033h, 0c0h                                                                  ; 0x0376
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0379 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x037e
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0387 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 020h, 066h; 0x038c
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x039a
        CALL   FAR PTR @Op5_075a$qnv                                                         ; 0x03a3 st3@ (5,0x75a) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x03a8 | st2@ (17,0x26b0) park @0x03b2
        DB 007h, 0b8h, 026h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x03b6
        DB 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x03c4 | st2@ (57,0x087e) park @0x03ca
        DB 0d8h, 033h, 0c0h                                                                  ; 0x03d2
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x03d5 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x03da
        CALL   FAR PTR @Op5_0841$qnv                                                         ; 0x03e6 st3@ (5,0x841) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x03eb | st2@ (57,0x087e) park @0x03f3
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x03f9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x03fe st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x0403
        CALL   FAR PTR @Op5_090e$qnv                                                         ; 0x040f st3@ (5,0x90e) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0414 | st2@ (57,0x087e) park @0x041c
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0422
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0427 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x042c
        CALL   FAR PTR @Op5_095b$qnv                                                         ; 0x0438 st3@ (5,0x95b) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x043d | st2@ (57,0x087e) park @0x0445
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x044b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0450 st3@ (1,0x4106) EMITTED
        DB 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x0455
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x045e st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0463 | st2@ (57,0x087e) park @0x046b
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x0471
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0476 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 048h, 066h, 050h, 0ffh, 076h; 0x047b
        DB 008h, 0ffh, 076h, 006h                                                            ; 0x0489
        CALL   FAR PTR @Op5_0aa1$qnv                                                         ; 0x048d st3@ (5,0xaa1) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0492 | st2@ (57,0x087e) park @0x049a
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                                                      ; 0x04a0
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x04a5 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x04aa
        CALL   FAR PTR @Op5_0c72$qnv                                                         ; 0x04b6 st3@ (5,0xc72) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh                                          ; 0x04bb

SEG18C  ENDS
        END
