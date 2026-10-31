; O13_0B87.ASM - MAIN16.DLL ord-13 cell [0x0b87,0x0dd0) (585 B of 7355; seg 13 gid 0x1060, run [0x0b87,0x0bcf) + the 2-fn chain [0x0bcf..0x0c68) (0bcf/0c53) + run [0x0c68,0x0d51) + fn [0x0d51,0x0d66) + run [0x0d66,0x0d72) + fn [0x0d72,0x0dd0)).
; Segment md5 60b82c4f479b3c06838d8dfae787a4b1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 54: st2 x5, st2+add x1, st3 x43, st5 x5; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG13C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG13C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0b87 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=3, data=3, record-demand asserted):
;   @Op13_0bcf$qnv@0x0bcf, @Op13_0c53$qnv@0x0c53, @Op13_0c84$qnv@0x0c84
;   @Op13_0c9d$qnv@0x0c9d, @Op13_0d51$qnv@0x0d51, @Op13_0d66$qnv@0x0d66


        .286

        EXTRN   @Op10_0adf$qnv:FAR
        EXTRN   @Op10_0af6$qnv:FAR
        EXTRN   @Op13_0940$qnv:FAR
        EXTRN   @Op13_09cc$qnv:FAR
        EXTRN   @Op13_0adb$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op22_0a1c$qnv:FAR
        EXTRN   @Op28_1100$qnv:FAR
        EXTRN   @Op28_1304$qnv:FAR
        EXTRN   @Op28_131b$qnv:FAR
        EXTRN   @Op2_1793$qnv:FAR
        EXTRN   @Op2_17d2$qnv:FAR
        EXTRN   @Op2_17f2$qnv:FAR
        EXTRN   @Op2_18ed$qnv:FAR
        EXTRN   @Op2_1902$qnv:FAR
        EXTRN   @Op2_1954$qnv:FAR
        EXTRN   @Op2_1b92$qnv:FAR
        EXTRN   @Op2_1d86$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG13C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG13C

        PUBLIC  @Op13_0bcf$qnv, @Op13_0c53$qnv, @Op13_0c84$qnv, @Op13_0c9d$qnv
        PUBLIC  @Op13_0d51$qnv, @Op13_0d66$qnv

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0b87 | st3@ (4,0x2908) park @0x0b87
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0b95 | st3@ (4,0x294a) park @0x0b95
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0ba3 | st3@ (4,0x294a) park @0x0ba3
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0bb1 | st5@ (13,0x0b87) park @0x0bbd
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h ; 0x0bbf | st5@ (13,0x0b95) park @0x0bc5
        DB 0ffh, 0ffh                                                                        ; 0x0bcd
@Op13_0bcf$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h      ; 0x0bcf | st2@ (57,0x0794) park @0x0bd0
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0bdc st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0be1 | st5@ (13,0x0bb1) park @0x0be5; st2@ (13,0x0662) park @0x0be2
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0be7 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 01eh, 068h, 0a3h, 007h, 016h, 08dh, 046h, 0eeh, 050h; 0x0bec
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0bfa st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh; 0x0bff
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x0c0d
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0c12 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x0c17
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x0c25
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0c2e st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0c33
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0c41
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0c4f
@Op13_0c53$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0c53 | st2@ (57,0x0794) park @0x0c54
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0c5f st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h; 0x0c64 | st3@ (4,0x294a) park @0x0c68
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0e0h, 0ffh, 000h, 000h, 005h, 000h; 0x0c72
        DB 000h, 000h, 0ffh, 0ffh                                                            ; 0x0c80 | st5@ (13,0x0c68) park @0x0c82
@Op13_0c84$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                                ; 0x0c84
        DD     FAR PTR @Op13_0c9d$qnv                                                        ; 0x0c8a st3@ (13,0xc9d) EMITTED
        DB 041h, 06dh, 062h, 069h, 065h, 06eh, 074h, 054h, 06fh, 06bh, 065h, 06eh, 020h, 02ah; 0x0c8e
        DB 000h                                                                              ; 0x0c9c
@Op13_0c9d$qnv:
        DB 04ah, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 034h, 000h, 040h, 000h; 0x0c9d
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 00dh, 000h; 0x0cab
        DB 00dh, 000h                                                                        ; 0x0cb9
        DD     FAR PTR @Op13_0940$qnv                                                        ; 0x0cbb st3@ (13,0x940) EMITTED
        DB 005h, 000h, 044h, 000h, 041h, 06dh, 062h, 069h, 065h, 06eh, 074h, 054h, 06fh, 06bh; 0x0cbf
        DB 065h, 06eh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h; 0x0ccd | st3@ (8,0x2153) park @0x0cd1
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x0cdb
; MINTS TQ2Ledger16 (readout 027): @Op13_0ce5$qnv - additive home at
; the standing row start (zero image bytes).
        PUBLIC  @Op13_0ce5$qnv
@Op13_0ce5$qnv:
        DD     FAR PTR @Op13_0c9d$qnv                                                        ; 0x0ce5 st3@ (13,0xc9d) EMITTED
        DB 000h, 000h, 000h, 000h                                                            ; 0x0ce9 | st3@ (51,0x1e72) park @0x0cf5
        DD     FAR PTR @Op13_0940$qnv                                                        ; 0x0ced st3@ (13,0x940) EMITTED
        DD     FAR PTR @Op2_1d86$qnv                                                         ; 0x0cf1 st3@ (2,0x1d86) EMITTED
        DB 0ffh, 0ffh, 000h, 000h                                                            ; 0x0cf5 | st3@ (51,0x1e72) park @0x0cf5
        DD     FAR PTR @Op2_17d2$qnv                                                         ; 0x0cf9 st3@ (2,0x17d2) EMITTED
        DD     FAR PTR @Op2_1793$qnv                                                         ; 0x0cfd st3@ (2,0x1793) EMITTED
        DD     FAR PTR @Op2_17f2$qnv                                                         ; 0x0d01 st3@ (2,0x17f2) EMITTED
        DD     FAR PTR @Op28_131b$qnv                                                        ; 0x0d05 st3@ (28,0x131b) EMITTED
        DD     FAR PTR @Op2_18ed$qnv                                                         ; 0x0d09 st3@ (2,0x18ed) EMITTED
        DD     FAR PTR @Op2_1902$qnv                                                         ; 0x0d0d st3@ (2,0x1902) EMITTED
        DD     FAR PTR @Op28_1304$qnv                                                        ; 0x0d11 st3@ (28,0x1304) EMITTED
        DD     FAR PTR @Op2_1954$qnv                                                         ; 0x0d15 st3@ (2,0x1954) EMITTED
        DD     FAR PTR @Op13_09cc$qnv                                                        ; 0x0d19 st3@ (13,0x9cc) EMITTED
        DD     FAR PTR @Op2_1b92$qnv                                                         ; 0x0d1d st3@ (2,0x1b92) EMITTED
        DD     FAR PTR @Op28_1100$qnv                                                        ; 0x0d21 st3@ (28,0x1100) EMITTED
        DD     FAR PTR @Op13_0d51$qnv                                                        ; 0x0d25 st3@ (13,0xd51) EMITTED
        DD     FAR PTR @Op13_0c53$qnv                                                        ; 0x0d29 st3@ (13,0xc53) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h            ; 0x0d2d | st3@ (51,0x1871) park @0x0d35; st3@ (51,0x1849) park @0x0d31; st3@ (51,0x1821) park @0x0d2d
        DD     FAR PTR @Op10_0adf$qnv                                                        ; 0x0d39 st3@ (10,0xadf) EMITTED
        DD     FAR PTR @Op13_0adb$qnv                                                        ; 0x0d3d st3@ (13,0xadb) EMITTED
        DD     FAR PTR @Op13_0bcf$qnv                                                        ; 0x0d41 st3@ (13,0xbcf) EMITTED
        DD     FAR PTR @Op10_0af6$qnv                                                        ; 0x0d45 st3@ (10,0xaf6) EMITTED
        DB 018h, 000h, 060h, 000h                                                            ; 0x0d49 | st2@ (57,0x0794) park @0x0d52
        DD     FAR PTR @Op13_0d66$qnv                                                        ; 0x0d4d st3@ (13,0xd66) EMITTED
@Op13_0d51$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0d51
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d5d st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0d62
@Op13_0d66$qnv:
        DB 08bh, 0dch, 036h, 083h, 047h, 004h, 0e8h, 0eah, 0ffh, 0ffh, 000h, 000h, 0b8h, 0ffh; 0x0d66 | st3@ (13,0x0940) park @0x0d6e; st2@ (57,0x07b6) park @0x0d73
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                        ; 0x0d74
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d7e st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 008h                              ; 0x0d83
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0d8c st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 022h, 0ffh; 0x0d91
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0d9f
        CALL   FAR PTR @Op22_0a1c$qnv                                                        ; 0x0daa st3@ (22,0xa1c) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0daf | st2@ (13,0x0e29) park @0x0db9
        DB 007h, 031h, 00eh, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x0dbd
        DB 006h, 01fh, 05dh, 04dh, 0cbh                                                      ; 0x0dcb

SEG13C  ENDS
        END
