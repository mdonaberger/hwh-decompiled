; O20_025C.ASM - MAIN16.DLL ord-20 cell [0x025c,0x04f4) (664 B of 7893; seg 20 gid 0x1098, run [0x025c,0x0282) + fn [0x0282,0x0307) + run [0x0307,0x0387) + fn [0x0387,0x04f4)).
; Segment md5 2572cb20e4eecb9a41a88fbb48292181. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 35: st2 x4, st3 x24, st5 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG20C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG20C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x025c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.

        .286

        EXTRN   @Op14_085a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op20_1c13$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op7_035c$qnv:FAR

SEG20C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG20C

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x025c | st3@ (4,0x2908) park @0x0266; st3@ (4,0x2908) park @0x025c
        DB 004h, 000h, 0deh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x026a
        DB 0c0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h; 0x0278 | st2@ (57,0x139e) park @0x0283; st5@ (20,0x025c) park @0x0280
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 03eh, 000h                              ; 0x0286
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x028f st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0294 | st5@ (20,0x0274) park @0x0298; st2@ (20,0x0000) park @0x0295
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x029a st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0cch, 006h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 01eh, 068h, 09eh; 0x029f
        DB 013h, 016h, 08dh, 046h, 0eeh, 050h                                                ; 0x02ad
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x02b3 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 016h, 08dh, 046h, 0deh, 050h, 00eh, 0e8h, 013h, 0ffh; 0x02b8
        DB 083h, 0c4h, 00ch, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x02c6
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x02d0 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h, 0c4h, 01eh, 00ch, 04fh, 026h; 0x02d5
        DB 0ffh, 09fh, 080h, 002h, 083h, 0c4h, 004h, 06ah, 002h, 016h, 08dh, 046h, 0deh, 050h; 0x02e3
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x02f1 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 046h, 0c0h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh; 0x02f6
        DB 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh; 0x0304 | st3@ (4,0x2908) park @0x0311; st3@ (4,0x2908) park @0x0307
        DB 0ffh, 000h, 000h, 004h, 000h, 0deh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h      ; 0x0312
        DD     FAR PTR @Op20_1c13$qnv                                                        ; 0x031f st3@ (20,0x1c13) EMITTED
        DB 087h, 020h, 0dah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x0323
        DD     FAR PTR @Op20_1c13$qnv                                                        ; 0x032d st3@ (20,0x1c13) EMITTED
        DB 087h, 020h, 0d6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x0331 | st3@ (4,0x298c) park @0x033b
        DB 08fh, 040h, 0d2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x033f
        DB 0b4h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x034d | st5@ (20,0x0307) park @0x0355
        DB 000h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 008h, 000h, 0ffh, 0ffh, 006h, 000h; 0x035b | st5@ (20,0x031f) park @0x0365
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 01eh, 000h, 005h, 000h, 008h, 000h, 0ffh, 0ffh; 0x0369 | st5@ (20,0x032d) park @0x0375
        DB 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 02eh, 000h, 005h, 000h, 008h, 000h; 0x0377
        DB 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 04ah; 0x0385 | st2@ (57,0x139e) park @0x0388; st5@ (20,0x033b) park @0x0385
        DB 000h                                                                              ; 0x0393 | st5@ (20,0x0349) park @0x039d; st2@ (20,0x0000) park @0x039a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0394 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0399 | st5@ (20,0x0349) park @0x039d; st2@ (20,0x0000) park @0x039a
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x039f st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0c0h, 006h, 000h, 01eh, 068h, 0b0h, 013h, 016h, 08dh, 046h, 0eeh, 050h; 0x03a4
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x03b2 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 01eh, 068h, 05bh, 014h, 016h, 08dh, 046h, 0deh, 050h            ; 0x03b7
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x03c3 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 01eh, 048h, 04fh, 026h, 083h, 0bfh, 017h, 001h, 064h, 075h; 0x03c8
        DB 045h, 06ah, 026h                                                                  ; 0x03d6
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x03d9 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0dch, 089h, 046h, 0dah, 00bh, 0c2h, 074h, 029h, 0c7h; 0x03de
        DB 046h, 0c0h, 016h, 000h, 016h, 08dh, 046h, 0deh, 050h, 068h, 0d3h, 000h, 0ffh, 076h; 0x03ec
        DB 0dch, 0ffh, 076h, 0dah                                                            ; 0x03fa
        CALL   FAR PTR @Op14_085a$qnv                                                        ; 0x03fe st3@ (14,0x85a) EMITTED
        DB 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h, 000h, 007h, 0c7h, 046h, 0c0h, 00eh; 0x0403
        DB 000h, 0ebh, 000h, 08bh, 056h, 0dch, 08bh, 046h, 0dah, 0ebh, 043h, 06ah, 026h      ; 0x0411
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x041e st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0d8h, 089h, 046h, 0d6h, 00bh, 0c2h, 074h, 029h, 0c7h; 0x0423
        DB 046h, 0c0h, 026h, 000h, 016h, 08dh, 046h, 0eeh, 050h, 068h, 0d3h, 000h, 0ffh, 076h; 0x0431
        DB 0d8h, 0ffh, 076h, 0d6h                                                            ; 0x043f
        CALL   FAR PTR @Op14_085a$qnv                                                        ; 0x0443 st3@ (14,0x85a) EMITTED
        DB 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h, 000h, 007h, 0c7h, 046h, 0c0h, 01eh; 0x0448
        DB 000h, 0ebh, 000h, 08bh, 056h, 0d8h, 08bh, 046h, 0d6h, 089h, 016h, 05ah, 04fh, 0a3h; 0x0456
        DB 058h, 04fh, 0ffh, 036h, 05ah, 04fh, 0ffh, 036h, 058h, 04fh                        ; 0x0464
        CALL   FAR PTR @Op7_035c$qnv                                                         ; 0x046e st3@ (7,0x35c) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0a1h, 058h, 04fh, 066h, 089h, 046h, 0d2h, 066h, 083h, 07eh; 0x0473
        DB 0d2h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0d4h, 0ffh, 076h, 0d2h            ; 0x0481
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x048d st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x0492
        DB 046h, 0c0h, 036h, 000h, 06ah, 003h, 0ffh, 076h, 0d4h, 0ffh, 076h, 0d2h, 0c4h, 05eh; 0x04a0
        DB 0d2h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0c0h, 02eh; 0x04ae
        DB 000h, 0ebh, 000h, 066h, 0c7h, 006h, 058h, 04fh, 000h, 000h, 000h, 000h, 06ah, 002h; 0x04bc
        DB 016h, 08dh, 046h, 0deh, 050h                                                      ; 0x04ca
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x04cf st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x04d4
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x04de st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 046h, 0b4h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh; 0x04e3
        DB 05dh, 04dh, 0cbh                                                                  ; 0x04f1

SEG20C  ENDS
        END
