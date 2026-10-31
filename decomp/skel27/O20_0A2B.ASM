; O20_0A2B.ASM - MAIN16.DLL ord-20 cell [0x0a2b,0x0d44) (793 B of 7893; seg 20 gid 0x1098, the 727-B fn [0x0a2b,0x0d02) + run [0x0d02,0x0d44)).
; Segment md5 2572cb20e4eecb9a41a88fbb48292181. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 27: st2 x2, st3 x22, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG20C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG20C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0a2b ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op20_1c45$qnv:FAR
        EXTRN   @Op20_1c5a$qnv:FAR
        EXTRN   @Op32_06e2$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op51_03e4$qnv:FAR
        EXTRN   @Op51_03fc$qnv:FAR
        EXTRN   @Op51_041f$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op6_025c$qnv:FAR
        EXTRN   @Op6_09cb$qnv:FAR
        EXTRN   @Op6_0b7c$qnv:FAR
        EXTRN   @Op6_0dcb$qnv:FAR

SEG20C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG20C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 046h, 002h      ; 0x0a2b | st2@ (57,0x139e) park @0x0a2c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0a38 st3@ (1,0x4106) EMITTED
        DB 056h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                          ; 0x0a3d | st5@ (20,0x09dd) park @0x0a42; st2@ (20,0x0000) park @0x0a3f
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0a44 st3@ (55,0x0) EMITTED
        DB 0c6h, 046h, 0bfh, 001h                                                            ; 0x0a49
        CALL   FAR PTR @Op51_03e4$qnv                                                        ; 0x0a4d st3@ (51,0x3e4) EMITTED
        DB 088h, 046h, 0beh                                                                  ; 0x0a52
        CALL   FAR PTR @Op51_03fc$qnv                                                        ; 0x0a55 st3@ (51,0x3fc) EMITTED
        DB 066h, 083h, 03eh, 050h, 04fh, 000h, 074h, 06fh, 066h, 083h, 03eh, 048h, 04fh, 000h; 0x0a5a
        DB 074h, 067h, 0c4h, 01eh, 048h, 04fh, 026h, 0ffh, 077h, 00ch, 026h, 0ffh, 077h, 00ah; 0x0a68
        CALL   FAR PTR @Op32_06e2$qnv                                                        ; 0x0a76 st3@ (32,0x6e2) EMITTED
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 04fh, 0c7h, 046h, 0cch, 006h, 000h, 01eh, 068h; 0x0a7b
        DB 05dh, 015h, 016h, 08dh, 046h, 0eeh, 050h                                          ; 0x0a89
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0a90 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 046h, 0eeh, 016h, 050h, 00eh, 0e8h, 051h, 0fbh, 083h, 0c4h; 0x0a95
        DB 004h, 08bh, 0f0h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x0aa3
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0aad st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 083h, 0feh, 001h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h; 0x0ab2
        DB 0c0h, 088h, 046h, 0bfh, 083h, 0feh, 002h, 075h, 008h, 090h, 00eh, 0e8h, 0dfh, 005h; 0x0ac0
        DB 088h, 046h, 0bfh, 080h, 07eh, 0bfh, 000h, 00fh, 084h, 00bh, 002h, 016h, 08dh, 086h; 0x0ace
        DB 0b8h, 0feh, 050h, 00eh, 0e8h, 011h, 0fah, 083h, 0c4h, 004h, 088h, 046h, 0bfh, 080h; 0x0adc
        DB 07eh, 0bfh, 000h, 00fh, 084h, 0f3h, 001h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh; 0x0aea
        DB 094h, 002h, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh                        ; 0x0af8
        CALL   FAR PTR @Op6_0b7c$qnv                                                         ; 0x0b02 st3@ (6,0xb7c) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0a1h, 048h, 04fh, 066h, 089h, 046h, 0eah, 066h, 083h, 07eh; 0x0b07
        DB 0eah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah            ; 0x0b15
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x0b21 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x0b26
        DB 046h, 0cch, 016h, 000h, 06ah, 003h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah, 0c4h, 05eh; 0x0b34
        DB 0eah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0cch, 00eh; 0x0b42
        DB 000h, 0ebh, 000h, 066h, 0c7h, 006h, 048h, 04fh, 000h, 000h, 000h, 000h, 0ffh, 036h; 0x0b50
        DB 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 0c4h, 01eh, 04ch, 04fh, 026h, 0c4h, 01fh, 026h; 0x0b5e
        DB 0ffh, 05fh, 024h, 083h, 0c4h, 004h, 066h, 0a1h, 050h, 04fh, 066h, 089h, 046h, 0e6h; 0x0b6c
        DB 066h, 083h, 07eh, 0e6h, 000h, 074h, 03bh, 06ah, 000h, 0ffh, 076h, 0e8h, 0ffh, 076h; 0x0b7a
        DB 0e6h                                                                              ; 0x0b88
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x0b89 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x0b8e
        DB 046h, 0cch, 026h, 000h, 06ah, 003h, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h, 0c4h, 05eh; 0x0b9c
        DB 0e6h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 014h, 083h, 0c4h, 006h, 0c7h, 046h, 0cch; 0x0baa
        DB 01eh, 000h, 0ebh, 000h, 066h, 0c7h, 006h, 050h, 04fh, 000h, 000h, 000h, 000h, 068h; 0x0bb8
        DB 019h, 001h                                                                        ; 0x0bc6
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0bc8 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0e4h, 089h, 046h, 0e2h, 00bh, 0c2h, 074h, 021h, 0c7h; 0x0bcd
        DB 046h, 0cch, 036h, 000h, 0ffh, 076h, 0e4h, 0ffh, 076h, 0e2h                        ; 0x0bdb
        CALL   FAR PTR @Op6_025c$qnv                                                         ; 0x0be5 st3@ (6,0x25c) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 003h, 0c7h, 046h, 0cch, 02eh; 0x0bea
        DB 000h, 0ebh, 000h, 08bh, 056h, 0e4h, 08bh, 046h, 0e2h, 089h, 016h, 04ah, 04fh, 0a3h; 0x0bf8
        DB 048h, 04fh, 016h, 08dh, 086h, 0b8h, 0feh, 050h, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h; 0x0c06
        DB 048h, 04fh                                                                        ; 0x0c14
        CALL   FAR PTR @Op6_0dcb$qnv                                                         ; 0x0c16 st3@ (6,0xdcb) EMITTED
        DB 083h, 0c4h, 008h, 068h, 0bdh, 000h                                                ; 0x0c1b
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0c21 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0e0h, 089h, 046h, 0deh, 00bh, 0c2h, 074h, 021h, 0c7h; 0x0c26
        DB 046h, 0cch, 046h, 000h, 0ffh, 076h, 0e0h, 0ffh, 076h, 0deh, 09ah, 0ffh, 0ffh, 000h; 0x0c34 | st3@ (40,0x02d2) park @0x0c3f
        DB 000h, 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 026h, 0c7h, 046h, 0cch; 0x0c42
        DB 03eh, 000h, 0ebh, 000h, 08bh, 056h, 0e0h, 08bh, 046h, 0deh, 089h, 016h, 052h, 04fh; 0x0c50
        DB 0a3h, 050h, 04fh, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh; 0x0c5e | st3@ (40,0x0db2) park @0x0c6a
        DB 000h, 000h, 083h, 0c4h, 004h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 0ffh; 0x0c6c
        DB 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 0c4h, 01eh, 04ch, 04fh, 026h, 0c4h, 01fh; 0x0c7a
        DB 026h, 0ffh, 05fh, 020h, 083h, 0c4h, 008h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h; 0x0c88
        DB 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 06ah, 002h, 0ffh, 036h, 04eh; 0x0c96 | st3@ (42,0x3502) park @0x0c98
        DB 04fh, 0ffh, 036h, 04ch, 04fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 006h, 06ah; 0x0ca4 | st3@ (50,0x0e6e) park @0x0caa
        DB 001h, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh                              ; 0x0cb2
        CALL   FAR PTR @Op6_09cb$qnv                                                         ; 0x0cbb st3@ (6,0x9cb) EMITTED
        DB 083h, 0c4h, 006h, 016h, 08dh, 086h, 0b8h, 0fdh, 050h, 016h, 08dh, 086h, 0beh, 0feh; 0x0cc0
        DB 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 060h, 005h, 083h, 0c4h, 008h, 052h; 0x0cce
        DB 050h, 00eh, 0e8h, 0a1h, 0f5h, 083h, 0c4h, 004h, 080h, 07eh, 0beh, 000h, 074h, 005h; 0x0cdc
        CALL   FAR PTR @Op51_041f$qnv                                                        ; 0x0cea st3@ (51,0x41f) EMITTED
        DB 08ah, 046h, 0bfh, 08bh, 056h, 0c0h, 036h, 089h, 016h, 014h, 000h, 05eh, 08dh, 066h; 0x0cef
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                                                      ; 0x0cfd
        DD     FAR PTR @Op20_1c45$qnv                                                        ; 0x0d02 st3@ (20,0x1c45) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x0d06
        DD     FAR PTR @Op20_1c5a$qnv                                                        ; 0x0d10 st3@ (20,0x1c5a) EMITTED
        DB 087h, 020h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0d14
        DB 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x0d22
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h; 0x0d30 | st5@ (20,0x0d02) park @0x0d32
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh                                                ; 0x0d3e | st5@ (20,0x0d10) park @0x0d42

SEG20C  ENDS
        END
