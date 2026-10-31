; O20_06D4.ASM - MAIN16.DLL ord-20 cell [0x06d4,0x0830) (348 B of 7893; seg 20 gid 0x1098, run [0x06d4,0x0716) + fn [0x0716,0x07ee) + run [0x07ee,0x0830)).
; Segment md5 2572cb20e4eecb9a41a88fbb48292181. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 17: st2 x2, st3 x10, st5 x5; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG20C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG20C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x06d4 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.

        .286

        EXTRN   @Op14_085a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op20_1c13$qnv:FAR
        EXTRN   @Op20_1c45$qnv:FAR
        EXTRN   @Op20_1c5a$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op7_035c$qnv:FAR

SEG20C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG20C

        DD     FAR PTR @Op20_1c13$qnv                                                        ; 0x06d4 st3@ (20,0x1c13) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x06d8 | st3@ (4,0x298c) park @0x06e2
        DB 08fh, 040h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x06e6
        DB 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x06f4
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h; 0x0702 | st5@ (20,0x06d4) park @0x0704
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x0710 | st2@ (57,0x139e) park @0x0717; st5@ (20,0x06e2) park @0x0714
        DB 08eh, 0d8h, 0b8h, 026h, 000h                                                      ; 0x071e | st2@ (20,0x0000) park @0x0729
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0723 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0728 | st5@ (20,0x06f0) park @0x072c; st2@ (20,0x0000) park @0x0729
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x072e st3@ (55,0x0) EMITTED
        DB 06ah, 026h                                                                        ; 0x0733
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0735 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 02ah, 0c7h; 0x073a
        DB 046h, 0e4h, 00eh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 068h, 082h, 000h, 0ffh; 0x0748
        DB 076h, 0fch, 0ffh, 076h, 0fah                                                      ; 0x0756
        CALL   FAR PTR @Op14_085a$qnv                                                        ; 0x075b st3@ (14,0x85a) EMITTED
        DB 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h, 000h, 007h, 0c7h, 046h, 0e4h, 006h; 0x0760
        DB 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 016h, 05ah, 04fh, 0a3h; 0x076e
        DB 058h, 04fh, 0ffh, 036h, 05ah, 04fh, 0ffh, 036h, 058h, 04fh                        ; 0x077c
        CALL   FAR PTR @Op7_035c$qnv                                                         ; 0x0786 st3@ (7,0x35c) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0a1h, 058h, 04fh, 066h, 089h, 046h, 0f6h, 066h, 083h, 07eh; 0x078b
        DB 0f6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h            ; 0x0799
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x07a5 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x07aa
        DB 046h, 0e4h, 01eh, 000h, 06ah, 003h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 05eh; 0x07b8
        DB 0f6h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e4h, 016h; 0x07c6
        DB 000h, 0ebh, 000h, 066h, 0c7h, 006h, 058h, 04fh, 000h, 000h, 000h, 000h, 08bh, 046h; 0x07d4
        DB 0d8h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh            ; 0x07e2
        DD     FAR PTR @Op20_1c45$qnv                                                        ; 0x07ee st3@ (20,0x1c45) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x07f2
        DD     FAR PTR @Op20_1c5a$qnv                                                        ; 0x07fc st3@ (20,0x1c5a) EMITTED
        DB 087h, 020h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0800
        DB 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x080e
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h; 0x081c | st5@ (20,0x07ee) park @0x081e
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh                                                ; 0x082a | st5@ (20,0x07fc) park @0x082e

SEG20C  ENDS
        END
