; O49_047B.ASM - MAIN16.DLL ord-49 cell [0x047b,0x0608) (397 B of 6810; seg 49 gid 0x1180, fns [0x047b,0x04e6) (047b/04e6)/[0x04e6,0x052a) + run [0x052a,0x0572) + fn [0x0572,0x0608)).
; Segment md5 47b33d019e64e39dc07f58979fa3143f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 19: st2 x4, st3 x11, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG49C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27B.ASM's SEG49C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x047b ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG49C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG49C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 06ah, 000h      ; 0x047b | st2@ (57,0x2e24) park @0x047c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0488 st3@ (1,0x4106) EMITTED
        DB 016h, 08dh, 046h, 0fah, 050h, 066h, 06ah, 004h, 016h, 08dh, 046h, 094h, 050h, 068h; 0x048d
        DB 0c8h, 000h, 01eh, 068h, 03eh, 02eh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 030h; 0x049b
        DB 004h, 083h, 0c4h, 012h, 08ah, 046h, 094h, 098h, 03dh, 001h, 000h, 075h, 029h, 08ah; 0x04a9
        DB 046h, 095h, 098h, 03dh, 002h, 000h, 075h, 020h, 08ah, 046h, 096h, 098h, 03dh, 003h; 0x04b7
        DB 000h, 075h, 017h, 08ah, 046h, 097h, 098h, 03dh, 004h, 000h, 075h, 00eh, 06ah, 001h; 0x04c5
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 090h, 005h, 083h, 0c4h, 002h, 08dh, 066h; 0x04d3
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x04e1 | st2@ (57,0x2e24) park @0x04e7
        DB 0d8h, 0b8h, 066h, 000h                                                            ; 0x04ef
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x04f3 st3@ (1,0x4106) EMITTED
        DB 0c6h, 046h, 098h, 001h, 0c6h, 046h, 099h, 002h, 0c6h, 046h, 09ah, 003h, 0c6h, 046h; 0x04f8
        DB 09bh, 004h, 066h, 06ah, 004h, 016h, 08dh, 046h, 098h, 050h, 068h, 0c8h, 000h, 01eh; 0x0506
        DB 068h, 043h, 02eh, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 038h, 004h, 083h, 0c4h; 0x0514
        DB 00eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h; 0x0522 | st3@ (4,0x2908) park @0x052a
        DB 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h; 0x0530 | st3@ (4,0x294a) park @0x0538
        DB 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h; 0x053e | st3@ (4,0x294a) park @0x0546
        DB 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh; 0x054c
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h; 0x055a | st5@ (49,0x052a) park @0x0560
        DB 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h; 0x0568 | st5@ (49,0x0538) park @0x0568; st2@ (57,0x2e48) park @0x0573; st5@ (49,0x0546) park @0x0570
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                              ; 0x0576
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x057f st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0584 | st5@ (49,0x0554) park @0x0588; st2@ (49,0x052a) park @0x0585
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x058a st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x058f
        DB 0eeh, 050h                                                                        ; 0x059d
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x059f st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x05a4
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x05b2
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x05b7 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x05bc
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x05c7 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x05cc
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x05da
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x05e3 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x05e8
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x05f6
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0604

SEG49C  ENDS
        END
