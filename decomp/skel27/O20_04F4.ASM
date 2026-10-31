; O20_04F4.ASM - MAIN16.DLL ord-20 cell [0x04f4,0x06d4) (480 B of 7893; seg 20 gid 0x1098, the 2-fn chain [0x04f4..0x05b0) (04f4/0553) + run [0x05b0,0x05f2) + fn [0x05f2,0x06d4)).
; Segment md5 2572cb20e4eecb9a41a88fbb48292181. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 19: st2 x4, st3 x12, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG20C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG20C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x04f4 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op1_47c9$qnv:FAR
        EXTRN   @Op20_1c2b$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op7_035c$qnv:FAR
        EXTRN   @Op7_16c8$qnv:FAR

SEG20C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG20C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 001h      ; 0x04f4 | st2@ (57,0x139e) park @0x04f5
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0501 st3@ (1,0x4106) EMITTED
        DB 0c6h, 046h, 0fdh, 000h, 08ch, 05eh, 0fah, 0c7h, 046h, 0f8h, 0f6h, 014h, 016h, 08dh; 0x0506
        DB 086h, 0eeh, 0feh, 050h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 0c4h, 01eh, 00ch, 04fh; 0x0514
        DB 026h, 0ffh, 09fh, 02ch, 005h, 083h, 0c4h, 008h, 080h, 0beh, 0eeh, 0feh, 000h, 074h; 0x0522
        DB 018h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 08dh, 086h, 0efh, 0feh, 016h, 050h, 0b9h; 0x0530
        DB 006h, 001h                                                                        ; 0x053e
        CALL   FAR PTR @Op1_47c9$qnv                                                         ; 0x0540 st3@ (1,0x47c9) EMITTED
        DB 0c6h, 046h, 0fdh, 001h, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh; 0x0545
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 001h      ; 0x0553 | st2@ (57,0x139e) park @0x0554
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0560 st3@ (1,0x4106) EMITTED
        DB 0c6h, 046h, 0fdh, 000h, 016h, 08dh, 086h, 0f2h, 0feh, 050h, 01eh, 068h, 050h, 015h; 0x0565
        DB 01eh, 068h, 042h, 015h, 01eh, 068h, 041h, 015h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh; 0x0573
        DB 09fh, 038h, 005h, 083h, 0c4h, 010h, 080h, 0beh, 0f2h, 0feh, 000h, 074h, 018h, 0ffh; 0x0581
        DB 076h, 008h, 0ffh, 076h, 006h, 08dh, 086h, 0f3h, 0feh, 016h, 050h, 0b9h, 006h, 001h; 0x058f
        CALL   FAR PTR @Op1_47c9$qnv                                                         ; 0x059d st3@ (1,0x47c9) EMITTED
        DB 0c6h, 046h, 0fdh, 001h, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh; 0x05a2
        DD     FAR PTR @Op20_1c2b$qnv                                                        ; 0x05b0 st3@ (20,0x1c2b) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x05b4 | st3@ (4,0x298c) park @0x05be
        DB 08fh, 040h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x05c2
        DB 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x05d0
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h; 0x05de | st5@ (20,0x05b0) park @0x05e0
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x05ec | st2@ (57,0x139e) park @0x05f3; st5@ (20,0x05be) park @0x05f0
        DB 08eh, 0d8h, 0b8h, 026h, 000h                                                      ; 0x05fa | st2@ (20,0x0000) park @0x0606
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x05ff st3@ (1,0x4106) EMITTED
        DB 056h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                          ; 0x0604 | st5@ (20,0x05cc) park @0x0609; st2@ (20,0x0000) park @0x0606
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x060b st3@ (55,0x0) EMITTED
        DB 0beh, 003h, 000h, 06ah, 026h                                                      ; 0x0610
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0615 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 02ah, 0c7h; 0x061a
        DB 046h, 0e4h, 00eh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 068h, 083h, 000h, 0ffh; 0x0628
        DB 076h, 0fch, 0ffh, 076h, 0fah                                                      ; 0x0636
        CALL   FAR PTR @Op7_16c8$qnv                                                         ; 0x063b st3@ (7,0x16c8) EMITTED
        DB 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h, 000h, 007h, 0c7h, 046h, 0e4h, 006h; 0x0640
        DB 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 016h, 05ah, 04fh, 0a3h; 0x064e
        DB 058h, 04fh, 0ffh, 036h, 05ah, 04fh, 0ffh, 036h, 058h, 04fh                        ; 0x065c
        CALL   FAR PTR @Op7_035c$qnv                                                         ; 0x0666 st3@ (7,0x35c) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 0f0h, 066h, 0a1h, 058h, 04fh, 066h, 089h, 046h, 0f6h, 066h; 0x066b
        DB 083h, 07eh, 0f6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h; 0x0679
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x0687 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x068c
        DB 046h, 0e4h, 01eh, 000h, 06ah, 003h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 05eh; 0x069a
        DB 0f6h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e4h, 016h; 0x06a8
        DB 000h, 0ebh, 000h, 066h, 0c7h, 006h, 058h, 04fh, 000h, 000h, 000h, 000h, 08bh, 0c6h; 0x06b6
        DB 08bh, 056h, 0d8h, 036h, 089h, 016h, 014h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh; 0x06c4
        DB 04dh, 0cbh                                                                        ; 0x06d2

SEG20C  ENDS
        END
