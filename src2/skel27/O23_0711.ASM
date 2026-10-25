; O23_0711.ASM - MAIN16.DLL ord-23 cell [0x0711,0x0903) (498 B of 6552; seg 23 gid 0x10b0, fns [0x0753,0x0851)/[0x0851,0x0872)/[0x0872,0x08dd)/[0x08dd,0x0903) + run [0x0711,0x0753)).
; Segment md5 d7e65a301d5ccd202b8fe651ca18ad00. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 25: st2 x6, st3 x15, st5 x4.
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
; BYTE SEGDEF (start 0x0711 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2b, org run 20261023-2328, lane WaveW2b.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op1_47c9$qnv:FAR
        EXTRN   @Op3_01e9$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op23_1825$qnv:FAR
        EXTRN   @Op23_1839$qnv:FAR
        EXTRN   @Op31_05f9$qnv:FAR

SEG23C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG23C

        DD     FAR PTR @Op23_1825$qnv                                                       ; 0x0711 st3@ (23,0x1825) EMITTED
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                       ; 0x0715
        DD     FAR PTR @Op23_1839$qnv                                                       ; 0x071f st3@ (23,0x1839) EMITTED
        DB 08fh, 040h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0723
        DB 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0731
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h; 0x073f | st5@ (23,0x0711) park @0x0741
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x074d | st2@ (57,0x1bae) park @0x0754; st5@ (23,0x071f) park @0x0751
        DB 08eh, 0d8h, 0b8h, 028h, 000h                                                     ; 0x075b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0760 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0765 | st5@ (23,0x072d) park @0x0769; st2@ (23,0x0000) park @0x0766
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x076b st3@ (55,0x0) EMITTED
        DB 0c6h, 046h, 0d7h, 001h, 066h, 083h, 03eh, 048h, 04fh, 000h, 074h, 012h, 09ah, 0ffh; 0x0770 | st3@ (20,0x0f2b) park @0x077d
        DB 0ffh, 000h, 000h, 088h, 046h, 0d6h, 080h, 07eh, 0d6h, 000h, 075h, 004h, 0c6h, 046h; 0x077e
        DB 0d7h, 000h, 080h, 07eh, 0d7h, 000h, 00fh, 084h, 0a9h, 000h, 09ah, 0ffh, 0ffh, 000h; 0x078c | st3@ (51,0x03fc) park @0x0797
        DB 000h, 066h, 0a1h, 044h, 04fh, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h; 0x079a
        DB 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah                        ; 0x07a8
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x07b2 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x07b7
        DB 046h, 0e4h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh; 0x07c5
        DB 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e4h, 006h; 0x07d3
        DB 000h, 0ebh, 000h, 066h, 0c7h, 006h, 044h, 04fh, 000h, 000h, 000h, 000h, 066h, 0a1h; 0x07e1
        DB 04ch, 04fh, 066h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 03ah, 06ah; 0x07ef
        DB 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h                                          ; 0x07fd
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x0804 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x0809
        DB 046h, 0e4h, 01eh, 000h, 06ah, 003h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 05eh; 0x0817
        DB 0f6h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e4h, 016h; 0x0825
        DB 000h, 0ebh, 000h, 066h, 0c7h, 006h, 04ch, 04fh, 000h, 000h, 000h, 000h, 08ah, 046h; 0x0833
        DB 0d7h, 08bh, 056h, 0d8h, 036h, 089h, 016h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh; 0x0841
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h; 0x084f | st2@ (57,0x1bae) park @0x0852
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x085d st3@ (1,0x4106) EMITTED
        CALL   FAR PTR @Op3_01e9$qnv                                                         ; 0x0862 st3@ (3,0x1e9) EMITTED
        CALL   FAR PTR @Op31_05f9$qnv                                                       ; 0x0867 st3@ (31,0x5f9) EMITTED
        DB 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x086c | st2@ (57,0x1bae) park @0x0873
        DB 08eh, 0d8h, 033h, 0c0h                                                           ; 0x087a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x087e st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 0a3h, 0b6h, 01bh, 066h, 083h, 07eh, 006h, 000h, 074h; 0x0883
        DB 012h, 01eh, 068h, 05dh, 04fh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0b9h, 006h, 001h; 0x0891
        CALL   FAR PTR @Op1_47c9$qnv                                                         ; 0x089f st3@ (1,0x47c9) EMITTED
        DB 080h, 03eh, 0bah, 01bh, 000h, 075h, 013h, 066h, 0ffh, 036h, 0b6h, 01bh, 01eh, 068h; 0x08a4
        DB 05dh, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 0ebh, 01bh, 06ah, 002h; 0x08b2 | st3@ (20,0x12c9) park @0x08b5
        DB 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 0ffh, 036h, 066h, 050h, 0ffh, 036h, 064h, 050h; 0x08c0 | st2@ (23,0x0000) park @0x08c1; st5@ (23,0x0301) park @0x08c4
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 02ch, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh; 0x08ce
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h; 0x08dc | st2@ (57,0x1bae) park @0x08de
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x08ea st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 03bh, 006h, 064h, 050h, 075h, 009h, 0b0h, 001h, 08dh; 0x08ef
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                                ; 0x08fd

SEG23C  ENDS
        END
