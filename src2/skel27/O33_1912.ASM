; O33_1912.ASM - MAIN16.DLL ord-33 cell [0x1912,0x1b5d) (587 B of 7496; seg 33 gid 0x1100, fn [0x1912,0x193b) + run [0x193b,0x198f) + fn [0x198f,0x19b8) + run [0x19b8,0x19f4) + the 5-fn chain [0x19f4..0x1b1e) (19f4/1a3f/1a6d/1abd/1aeb) + run [0x1b1e,0x1b5d)).
; Segment md5 70c9bfd28c5d425107145d9e2e3cddb5. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 21: st2 x7, st3 x14; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG33C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's SEG33C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1912 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.

        .286

        EXTRN   @Op1_0f52$qnv:FAR
        EXTRN   @Op1_0f76$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR

SEG33C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG33C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x1912 | st2@ (57,0x22bc) park @0x1913
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x191e st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00ah, 066h, 026h, 03bh; 0x1923
        DB 047h, 004h, 076h, 006h, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 066h; 0x1931
        DB 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00ah, 066h, 026h, 03bh, 047h, 004h, 073h, 006h; 0x193f
        DB 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 004h, 0c4h; 0x194d
        DB 05eh, 00ah, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h; 0x195b
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h; 0x1969
        DB 008h                                                                              ; 0x1977
        CALL   FAR PTR @Op1_0f76$qnv                                                         ; 0x1978 st3@ (1,0xf76) EMITTED
        DB 083h, 0c4h, 00ah, 00bh, 0c0h, 07ch, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h; 0x197d
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x198b | st2@ (57,0x22bc) park @0x1990
        DB 033h, 0c0h                                                                        ; 0x1999
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x199b st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00ah, 066h, 026h, 03bh; 0x19a0
        DB 047h, 004h, 074h, 006h, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 026h; 0x19ae
        DB 0ffh, 077h, 004h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 077h, 00ah; 0x19bc
        DB 026h, 0ffh, 077h, 008h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 077h; 0x19ca
        DB 00ah, 026h, 0ffh, 077h, 008h                                                      ; 0x19d8
        CALL   FAR PTR @Op1_0f76$qnv                                                         ; 0x19dd st3@ (1,0xf76) EMITTED
        DB 083h, 0c4h, 00ah, 00bh, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h; 0x19e2
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x19f0 | st2@ (57,0x22bc) park @0x19f5
        DB 033h, 0c0h                                                                        ; 0x19fe
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1a00 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 006h, 066h, 026h, 089h; 0x1a05
        DB 047h, 008h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 006h, 066h; 0x1a13
        DB 026h, 089h, 047h, 00ch, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 010h, 0c4h, 05eh; 0x1a21
        DB 006h, 066h, 026h, 089h, 047h, 010h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh; 0x1a2f
        DB 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h; 0x1a3d | st2@ (57,0x22bc) park @0x1a40
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1a4b st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0ffh, 076h, 008h; 0x1a50
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh; 0x1a5e | st3@ (33,0x1a6d) park @0x1a62
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h      ; 0x1a6c | st2@ (57,0x22bc) park @0x1a6e
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1a79 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 004h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h; 0x1a7e
        DB 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 08bh, 047h, 008h, 053h, 006h, 0c4h, 05eh; 0x1a8c
        DB 006h, 026h, 003h, 047h, 00ch, 007h, 05bh, 026h, 0ffh, 077h, 00ah, 050h            ; 0x1a9a
        CALL   FAR PTR @Op1_0f76$qnv                                                         ; 0x1aa6 st3@ (1,0xf76) EMITTED
        DB 083h, 0c4h, 00ah, 00bh, 0c0h, 07ch, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h; 0x1aab
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x1ab9 | st2@ (57,0x22bc) park @0x1abe
        DB 033h, 0c0h                                                                        ; 0x1ac7
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1ac9 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0ffh, 076h, 008h; 0x1ace
        DB 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh; 0x1adc | st3@ (33,0x1aeb) park @0x1ae0
        DB 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h      ; 0x1aea | st2@ (57,0x22bc) park @0x1aec
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1af7 st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah                                                ; 0x1afc
        CALL   FAR PTR @Op1_0f52$qnv                                                         ; 0x1b02 st3@ (1,0xf52) EMITTED
        DB 083h, 0c4h, 004h, 066h, 00fh, 0b7h, 0c0h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h; 0x1b07
        DB 004h, 074h, 006h, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 026h, 0ffh; 0x1b15
        DB 077h, 004h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh; 0x1b23
        DB 008h, 026h, 08bh, 047h, 008h, 053h, 006h, 0c4h, 05eh, 006h, 026h, 003h, 047h, 00ch; 0x1b31
        DB 007h, 05bh, 026h, 0ffh, 077h, 00ah, 050h                                          ; 0x1b3f
        CALL   FAR PTR @Op1_0f76$qnv                                                         ; 0x1b46 st3@ (1,0xf76) EMITTED
        DB 083h, 0c4h, 00ah, 00bh, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h; 0x1b4b
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x1b59

SEG33C  ENDS
        END
