; O6_0726.ASM - MAIN16.DLL ord-6 cell [0x0726,0x09cb) (677 B of 7219; seg 6 gid 0x1028, fn [0x0726,0x0748) + run [0x0748,0x07cd) + fn [0x07cd,0x0806) + run [0x0806,0x090a) + fns [0x090a,0x09cb)).
; Segment md5 dcdf50143ece252c80ca3a5d1d84e88d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 31: st2 x5, st2+add x2, st3 x20, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG06C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG06C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0726 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-recw3b (fn=1, data=0, record-demand asserted):
;   @Op6_090a$qnv@0x090a


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op1_47c9$qnv:FAR
        EXTRN   @Op29_1a6d$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   @Op19_04ff$qnv:FAR
        EXTRN   @Op25_0c55$qnv:FAR
        EXTRN   @Op25_0e7f$qnv:FAR
        EXTRN   @Op25_0ff3$qnv:FAR
        EXTRN   @Op32_07bc$qnv:FAR
        EXTRN   @Op32_07d1$qnv:FAR
        EXTRN   @Op32_0d7b$qnv:FAR
        EXTRN   @Op54_0d36$qnv:FAR
        EXTRN   @Op6_1771$qnv:FAR

SEG06C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG06C

        PUBLIC  @Op6_090a$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 044h, 000h      ; 0x0726 | st2@ (57,0x02b4) park @0x0727
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0733 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0738 | st5@ (6,0x0718) park @0x073c; st2@ (6,0x0000) park @0x0739
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x073e st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0cah, 006h, 000h, 06ah, 003h, 06ah, 000h, 016h, 08dh, 046h, 0dch, 050h; 0x0743
        CALL   FAR PTR @Op25_0c55$qnv                                                       ; 0x0751 st3@ (25,0xc55) EMITTED
        DB 083h, 0c4h, 008h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h; 0x0756
        DB 0f6h, 080h, 000h, 000h, 000h, 016h, 08dh, 046h, 0dch, 050h                       ; 0x0764
        CALL   FAR PTR @Op25_0ff3$qnv                                                       ; 0x076e st3@ (25,0xff3) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0bch, 089h, 046h, 0bah, 0ffh, 076h, 0bch, 0ffh, 076h; 0x0773
        DB 0bah                                                                             ; 0x0781
        CALL   FAR PTR @Op19_04ff$qnv                                                       ; 0x0782 st3@ (19,0x4ff) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 056h, 0bch, 08bh, 046h, 0bah, 052h, 050h, 06ah, 002h, 016h; 0x0787
        DB 08dh, 046h, 0dch, 050h                                                           ; 0x0795
        CALL   FAR PTR @Op25_0e7f$qnv                                                       ; 0x0799 st3@ (25,0xe7f) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 046h, 0beh, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h; 0x079e
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                                                     ; 0x07ac
        DD     FAR PTR @Op6_1771$qnv                                                        ; 0x07b1 st3@ (6,0x1771) EMITTED
        DB 004h, 000h, 0dch, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x07b5
        DB 0beh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h; 0x07c3 | st5@ (6,0x07b1) park @0x07cb; st2@ (57,0x02b4) park @0x07ce
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 05ch, 000h                             ; 0x07d1
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x07da st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x07df | st5@ (6,0x07bf) park @0x07e3; st2@ (6,0x0000) park @0x07e0
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x07e5 st3@ (55,0x0) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 006h, 000h, 075h, 00ch, 01eh, 068h, 0b4h; 0x07ea
        DB 002h                                                                              ; 0x07f8
        CALL   FAR PTR @Op29_1a6d$qnv                                                        ; 0x07f9 st3@ (29,0x1a6d) EMITTED
        DB 083h, 0c4h, 004h, 0c7h, 046h, 0cah, 006h, 000h, 06ah, 004h, 06ah, 000h, 016h, 08dh; 0x07fe
        DB 046h, 0dch, 050h                                                                 ; 0x080c
        CALL   FAR PTR @Op25_0c55$qnv                                                       ; 0x080f st3@ (25,0xc55) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h; 0x0814
        DB 019h, 066h, 089h, 046h, 0b6h, 066h, 08bh, 046h, 0b6h, 066h, 089h, 046h, 0fah, 0c4h; 0x0822
        DB 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 01dh, 066h, 089h, 046h; 0x0830
        DB 0b2h, 066h, 08bh, 046h, 0b2h, 066h, 089h, 046h, 0f6h, 016h, 08dh, 046h, 0dch, 050h; 0x083e
        CALL   FAR PTR @Op25_0ff3$qnv                                                       ; 0x084c st3@ (25,0xff3) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0bch, 089h, 046h, 0bah, 06ah, 004h, 06ah, 000h, 0ffh; 0x0851
        DB 076h, 0bch, 0ffh, 076h, 0bah                                                     ; 0x085f
        CALL   FAR PTR @Op32_07d1$qnv                                                       ; 0x0864 st3@ (32,0x7d1) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0b0h, 089h, 046h, 0aeh, 066h, 08bh, 046h, 0bah, 066h; 0x0869
        DB 089h, 046h, 0aah, 0c4h, 05eh, 0aeh, 066h, 08bh, 046h, 0aah, 066h, 026h, 089h, 047h; 0x0877
        DB 016h, 0c4h, 05eh, 0aeh, 026h, 0c7h, 047h, 010h, 000h, 000h, 066h, 08bh, 046h, 0fah; 0x0885
        DB 066h, 089h, 046h, 0a6h, 0c4h, 05eh, 0aeh, 066h, 08bh, 046h, 0a6h, 066h, 026h, 089h; 0x0893
        DB 047h, 01eh, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0a2h, 0c4h, 05eh, 0aeh, 066h; 0x08a1
        DB 08bh, 046h, 0a2h, 066h, 026h, 089h, 047h, 01ah, 0ffh, 076h, 0bch, 0ffh, 076h, 0bah; 0x08af
        CALL   FAR PTR @Op32_07bc$qnv                                                       ; 0x08bd st3@ (32,0x7bc) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0d8h, 00dh; 0x08c2
        DB 083h, 0c4h, 004h, 052h, 050h, 0ffh, 076h, 0bch, 0ffh, 076h, 0bah                 ; 0x08d0
        CALL   FAR PTR @Op32_0d7b$qnv                                                       ; 0x08db st3@ (32,0xd7b) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 0bch, 08bh, 046h, 0bah, 052h, 050h, 06ah, 002h, 016h; 0x08e0
        DB 08dh, 046h, 0dch, 050h                                                           ; 0x08ee
        CALL   FAR PTR @Op25_0e7f$qnv                                                       ; 0x08f2 st3@ (25,0xe7f) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 046h, 0beh, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h; 0x08f7
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                                                     ; 0x0905
@Op6_090a$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh                             ; 0x090a | st2@ (57,0x02b4) park @0x090b
        DB 0d8h, 0b8h, 00ch, 001h                                                           ; 0x0913
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0917 st3@ (1,0x4106) EMITTED
        DB 056h, 0c6h, 046h, 0fdh, 001h, 08bh, 046h, 006h, 005h, 011h, 000h, 0ffh, 076h, 008h; 0x091c
        DB 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0b9h, 006h, 001h                        ; 0x092a
        CALL   FAR PTR @Op1_47c9$qnv                                                         ; 0x0934 st3@ (1,0x47c9) EMITTED
        DB 08bh, 046h, 006h, 005h, 00fh, 000h, 0ffh, 076h, 008h, 050h, 06ah, 003h, 0ffh, 076h; 0x0939
        DB 00ch, 0ffh, 076h, 00ah, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 004h, 005h, 083h; 0x0947
        DB 0c4h, 00ah, 08bh, 0f0h, 00bh, 0f6h, 074h, 020h, 08bh, 046h, 006h, 005h, 00fh, 000h; 0x0955
        DB 0ffh, 076h, 008h, 050h, 06ah, 001h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 01eh; 0x0963
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 004h, 005h, 083h, 0c4h, 00ah, 08bh, 0f0h, 00bh, 0f6h; 0x0971
        DB 074h, 03fh, 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h; 0x097f | st2@ (6,0x17e5) park @0x098b
        DB 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 056h, 08bh, 046h, 006h, 005h, 011h, 000h, 0ffh; 0x098d | st5@ (6,0x17e5) park @0x098e
        DB 076h, 008h, 050h, 016h, 08dh, 086h, 0f2h, 0feh, 050h                             ; 0x099b
        CALL   FAR PTR @Op54_0d36$qnv                                                       ; 0x09a4 st3@ (54,0xd36) EMITTED
        DB 083h, 0c4h, 00ah, 08dh, 086h, 0f2h, 0feh, 016h, 050h, 068h, 000h, 000h, 068h, 0b5h; 0x09a9 | st2@ (6,0x17b5) park @0x09b3
        DB 017h                                                                             ; 0x09b7
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x09b8 st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 08ah, 046h, 0fdh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh; 0x09bd

SEG06C  ENDS
        END
