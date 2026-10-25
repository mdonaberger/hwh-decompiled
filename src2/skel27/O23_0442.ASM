; O23_0442.ASM - MAIN16.DLL ord-23 cell [0x0442,0x0711) (719 B of 6552; seg 23 gid 0x10b0, fns [0x0442,0x0637)/[0x0637,0x069a)/[0x069a,0x06bb)/[0x06bb,0x06fc)/[0x06fc,0x0711)).
; Segment md5 d7e65a301d5ccd202b8fe651ca18ad00. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 29: st2 x7, st3 x20, st5 x2.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds).
; The segment carries ZERO alg3 WIN87EM sites (manifest census 0) and 4
; import record(s), ALL PARKED (USER names resolved from IMPORT.LIB IMPDEF):
;   0x03a9 USER.160 (mr2) park
;   0x039e USER.60 (mr2) park
;   0x14fa USER.171 (mr2) park
;   0x14eb USER.60 (mr2) park
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG23C block in
; S27CUT-A.RSP directly after the wave-W2A block (after O41_140F.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG23C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0442 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2b, org run 20261023-2328, lane WaveW2b.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_025c$qnv:FAR
        EXTRN   @Op24_080c$qnv:FAR
        EXTRN   @Op29_1963$qnv:FAR
        EXTRN   @Op3_0187$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op31_0995$qnv:FAR

SEG23C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG23C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 028h, 000h      ; 0x0442 | st2@ (57,0x1bae) park @0x0443
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x044f st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0454 | st5@ (23,0x041c) park @0x0458; st2@ (23,0x0000) park @0x0455
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x045a st3@ (55,0x0) EMITTED
        DB 06ah, 001h, 06ah, 001h, 06ah, 000h, 066h, 06ah, 000h, 068h, 06fh, 002h, 0c4h, 01eh; 0x045f
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 0bch, 002h, 083h, 0c4h, 00ch, 06ah, 000h, 06ah, 001h; 0x046d
        DB 06ah, 000h, 066h, 06ah, 000h, 068h, 070h, 002h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh; 0x047b
        DB 09fh, 0bch, 002h, 083h, 0c4h, 00ch, 06ah, 000h, 06ah, 001h, 06ah, 000h, 066h, 06ah; 0x0489
        DB 000h, 068h, 071h, 002h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0bch, 002h, 083h; 0x0497
        DB 0c4h, 00ch, 06ah, 000h, 06ah, 001h, 06ah, 000h, 066h, 06ah, 000h, 068h, 072h, 002h; 0x04a5
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0bch, 002h, 083h, 0c4h, 00ch, 06ah, 000h; 0x04b3
        DB 06ah, 001h, 06ah, 000h, 066h, 06ah, 000h, 068h, 073h, 002h, 0c4h, 01eh, 00ch, 04fh; 0x04c1
        DB 026h, 0ffh, 09fh, 0bch, 002h, 083h, 0c4h, 00ch, 06ah, 000h, 06ah, 001h, 06ah, 000h; 0x04cf
        DB 066h, 06ah, 000h, 068h, 074h, 002h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0bch; 0x04dd
        DB 002h, 083h, 0c4h, 00ch, 06ah, 000h, 06ah, 001h, 06ah, 000h, 066h, 06ah, 000h, 068h; 0x04eb
        DB 075h, 002h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0bch, 002h, 083h, 0c4h, 00ch; 0x04f9
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 066h, 06ah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh; 0x0507 | st3@ (51,0x03fc) park @0x0508
        DB 09fh, 0d4h, 003h, 083h, 0c4h, 004h, 00bh, 0c2h, 075h, 005h, 0b8h, 001h, 000h, 0ebh; 0x0515
        DB 002h, 033h, 0c0h, 066h, 098h, 066h, 050h, 066h, 06ah, 000h, 0c4h, 01eh, 00ch, 04fh; 0x0523
        DB 026h, 0ffh, 09fh, 0d8h, 003h, 083h, 0c4h, 008h, 00eh, 0e8h, 01fh, 0fdh, 0c4h, 01eh; 0x0531
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 018h, 003h, 0a2h, 05ch, 04fh, 080h, 03eh, 05ch, 04fh; 0x053f
        DB 000h, 074h, 01bh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 01ch, 003h, 089h, 046h; 0x054d
        DB 0d6h, 01eh, 068h, 0e0h, 01bh, 0ffh, 076h, 0d6h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x055b | st3@ (29,0x1a98) park @0x0564
        DB 0c4h, 006h, 06ah, 000h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0a4h, 000h, 083h; 0x0569
        DB 0c4h, 002h, 06ah, 01eh                                                            ; 0x0577
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x057b st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 021h, 0c7h; 0x0580
        DB 046h, 0e4h, 00eh, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah                        ; 0x058e
        CALL   FAR PTR @Op24_025c$qnv                                                        ; 0x0598 st3@ (24,0x25c) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 00dh, 0c7h, 046h, 0e4h, 006h; 0x059d
        DB 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 016h, 046h, 04fh, 0a3h; 0x05ab
        DB 044h, 04fh, 0ffh, 036h, 046h, 04fh, 0ffh, 036h, 044h, 04fh                        ; 0x05b9
        CALL   FAR PTR @Op24_080c$qnv                                                        ; 0x05c3 st3@ (24,0x80c) EMITTED
        DB 083h, 0c4h, 004h, 068h, 0b4h, 000h                                                ; 0x05c8
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x05ce st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h, 074h, 021h, 0c7h; 0x05d3
        DB 046h, 0e4h, 01eh, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h; 0x05e1 | st3@ (50,0x0334) park @0x05ec
        DB 000h, 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 004h, 0c7h, 046h, 0e4h; 0x05ef
        DB 016h, 000h, 0ebh, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 089h, 016h, 04eh, 04fh; 0x05fd
        DB 0a3h, 04ch, 04fh, 06ah, 004h, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 0ffh, 036h, 066h; 0x060b | st5@ (23,0x0301) park @0x0614; st2@ (23,0x0000) park @0x0611
        DB 050h, 0ffh, 036h, 064h, 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 02ch, 083h; 0x0619
        DB 0c4h, 00ah, 08bh, 046h, 0d8h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh; 0x0627
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h; 0x0635 | st2@ (57,0x1bae) park @0x0638
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0643 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 03eh, 0b6h, 01bh, 000h, 07dh, 00eh, 01eh, 068h, 0fah, 01bh            ; 0x0648
        CALL   FAR PTR @Op29_1963$qnv                                                        ; 0x0654 st3@ (29,0x1963) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 020h, 066h, 083h, 03eh, 0b6h, 01bh, 000h, 075h, 007h, 09ah; 0x0659
        DB 0ffh, 0ffh, 000h, 000h, 0ebh, 011h, 066h, 0ffh, 036h, 0b6h, 01bh, 01eh, 068h, 05dh; 0x0667 | st3@ (20,0x0830) park @0x0667
        DB 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ffh, 036h, 066h, 050h, 0ffh; 0x0675 | st3@ (20,0x12c9) park @0x0677
        DB 036h, 064h, 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 004h; 0x0683
        DB 0c6h, 006h, 0bah, 01bh, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h; 0x0691 | st2@ (57,0x1bae) park @0x069b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                          ; 0x069f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x06a6 st3@ (1,0x4106) EMITTED
        CALL   FAR PTR @Op3_0187$qnv                                                         ; 0x06ab st3@ (3,0x187) EMITTED
        CALL   FAR PTR @Op31_0995$qnv                                                       ; 0x06b0 st3@ (31,0x995) EMITTED
        DB 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x06b5 | st2@ (57,0x1bae) park @0x06bc
        DB 08eh, 0d8h, 033h, 0c0h                                                           ; 0x06c3
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x06c7 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 03eh, 050h, 04fh, 000h, 074h, 024h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h; 0x06cc
        DB 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 010h; 0x06da | st3@ (44,0x2a1c) park @0x06dd
        DB 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x06e8 | st3@ (44,0x2046) park @0x06f1
        DB 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x06f6 | st2@ (57,0x1bae) park @0x06fd
        DB 08eh, 0d8h, 033h, 0c0h                                                            ; 0x0704
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0708 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x070d

SEG23C  ENDS
        END
