; O49_025C.ASM - MAIN16.DLL ord-49 cell [0x025c,0x047b) (543 B of 6810; seg 49 gid 0x1180, run [0x025c,0x0280) + the 335-B fn [0x0280,0x03cf) + run [0x03cf,0x041c) + fns [0x041c,0x0446)/[0x0446,0x047b)).
; Segment md5 47b33d019e64e39dc07f58979fa3143f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 18: st2 x5, st3 x10, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG49C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27B.ASM's SEG49C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x025c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op2_03c3$qnv:FAR
        EXTRN   @Op2_0d71$qnv:FAR
        EXTRN   @Op2_0ef8$qnvulul:FAR
        EXTRN   @Op2_1c54$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG49C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG49C

        DD     FAR PTR @Op2_1c54$qnv                                                         ; 0x025c st3@ (2,0x1c54) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0260
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x026e
        DB 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x027c | st2@ (57,0x2e24) park @0x0281; st5@ (49,0x025c) park @0x027e
        DB 0b8h, 04eh, 000h                                                                  ; 0x028a | st5@ (49,0x026a) park @0x0297; st2@ (49,0x0000) park @0x0294
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x028d st3@ (1,0x4106) EMITTED
        DB 056h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                          ; 0x0292 | st5@ (49,0x026a) park @0x0297; st2@ (49,0x0000) park @0x0294
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0299 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0d6h, 064h, 000h, 0c7h, 046h, 0d4h, 014h, 000h, 0c7h, 046h, 0d2h, 00bh; 0x029e
        DB 000h, 0ffh, 076h, 0d2h, 0ffh, 076h, 0d4h, 0ffh, 076h, 0d6h, 066h, 06ah, 000h, 01eh; 0x02ac
        DB 068h, 024h, 02eh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 048h, 001h, 083h, 0c4h; 0x02ba
        DB 00eh, 08bh, 0f0h, 06ah, 014h, 06ah, 014h, 056h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh; 0x02c8
        DB 05fh, 004h, 083h, 0c4h, 006h, 089h, 056h, 0dah, 089h, 046h, 0d8h, 06ah, 014h      ; 0x02d6
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x02e3 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 026h, 0c7h; 0x02e8
        DB 046h, 0e8h, 00eh, 000h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h, 0fch, 0ffh; 0x02f6
        DB 076h, 0fah                                                                        ; 0x0304
        CALL   FAR PTR @Op2_03c3$qnv                                                         ; 0x0306 st3@ (2,0x3c3) EMITTED
        DB 083h, 0c4h, 008h, 066h, 036h, 0ffh, 00eh, 010h, 000h, 0c7h, 046h, 0e8h, 006h, 000h; 0x030b
        DB 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 016h, 08eh, 050h, 0a3h, 08ch; 0x0319
        DB 050h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 0ffh, 066h; 0x0327
        DB 06ah, 000h, 01eh, 068h, 025h, 02eh, 0ffh, 036h, 08eh, 050h, 0ffh, 036h, 08ch, 050h; 0x0335
        CALL   FAR PTR @Op2_0d71$qnv                                                         ; 0x0343 st3@ (2,0xd71) EMITTED
        DB 083h, 0c4h, 01ch, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah; 0x0348
        DB 006h, 066h, 06ah, 006h, 01eh, 068h, 031h, 02eh, 0ffh, 036h, 08eh, 050h, 0ffh, 036h; 0x0356
        DB 08ch, 050h                                                                        ; 0x0364
        CALL   FAR PTR @Op2_0d71$qnv                                                         ; 0x0366 st3@ (2,0xd71) EMITTED
        DB 083h, 0c4h, 01ch, 066h, 06ah, 005h, 066h, 06ah, 003h, 0ffh, 036h, 08eh, 050h, 0ffh; 0x036b
        DB 036h, 08ch, 050h                                                                  ; 0x0379
        CALL   FAR PTR @Op2_0ef8$qnvulul                                                     ; 0x037c st3@ (2,0xef8) EMITTED
        DB 083h, 0c4h, 00ch, 0c7h, 046h, 0b0h, 000h, 000h, 0c7h, 046h, 0b2h, 000h, 000h, 0c7h; 0x0381
        DB 046h, 0b4h, 000h, 000h, 0c7h, 046h, 0b6h, 0ffh, 0ffh, 0c7h, 046h, 0b8h, 0ffh, 0ffh; 0x038f
        DB 0c7h, 046h, 0bah, 0ffh, 0ffh, 0c7h, 046h, 0bch, 000h, 000h, 0c7h, 046h, 0beh, 009h; 0x039d
        DB 000h, 0c7h, 046h, 0c0h, 000h, 000h, 0c7h, 046h, 0c2h, 000h, 000h, 0c7h, 046h, 0c4h; 0x03ab
        DB 000h, 000h, 0c7h, 046h, 0c6h, 000h, 000h, 0c7h, 046h, 0cch, 0ffh, 0ffh, 0c7h, 046h; 0x03b9
        DB 0d0h, 001h, 000h, 0c7h, 046h, 0cah, 0ffh, 0ffh, 0c7h, 046h, 0ceh, 001h, 000h, 0c7h; 0x03c7
        DB 046h, 0c8h, 000h, 000h, 01eh, 068h, 038h, 02eh, 016h, 08dh, 046h, 0b0h, 050h, 0c4h; 0x03d5
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 038h, 001h, 083h, 0c4h, 008h, 0c7h, 046h, 0beh; 0x03e3
        DB 00ah, 000h, 0c7h, 046h, 0c4h, 001h, 000h, 068h, 0ffh, 0f3h, 016h, 08dh, 046h, 0b0h; 0x03f1
        DB 050h, 056h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 050h, 001h, 083h, 0c4h, 008h; 0x03ff
        DB 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh; 0x040d
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 012h, 000h; 0x041b | st2@ (57,0x2e24) park @0x041d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0429 st3@ (1,0x4106) EMITTED
        DB 016h, 08dh, 046h, 0ech, 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0b0h, 002h; 0x042e
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x043c | st2@ (57,0x2e24) park @0x0447
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x044a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0452 st3@ (1,0x4106) EMITTED
        DB 06ah, 000h, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 0c4h, 01eh, 08ch, 050h, 026h, 0ffh; 0x0457 | st5@ (49,0x041c) park @0x045d; st2@ (49,0x0000) park @0x045a
        DB 077h, 006h, 026h, 0ffh, 077h, 004h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 09ch; 0x0465
        DB 001h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh                                    ; 0x0473

SEG49C  ENDS
        END
