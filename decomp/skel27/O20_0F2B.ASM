; O20_0F2B.ASM - MAIN16.DLL ord-20 cell [0x0f2b,0x1170) (581 B of 7893; seg 20 gid 0x1098, the 2-fn chain [0x0f2b..0x1170) (0f2b/10ad)).
; Segment md5 2572cb20e4eecb9a41a88fbb48292181. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 19: st2 x3, st3 x15, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG20C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG20C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0f2b ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op1_47c9$qnv:FAR
        EXTRN   @Op32_06e2$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op6_090a$qnv:FAR
        EXTRN   @Op6_0b7c$qnv:FAR
        EXTRN   @Op6_14fa$qnv:FAR
        EXTRN   @Op6_1626$qnv:FAR

SEG20C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG20C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 038h, 000h      ; 0x0f2b | st2@ (57,0x139e) park @0x0f2c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f38 st3@ (1,0x4106) EMITTED
        DB 056h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                          ; 0x0f3d | st5@ (20,0x0efd) park @0x0f42; st2@ (20,0x0000) park @0x0f3f
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0f44 st3@ (55,0x0) EMITTED
        DB 0c6h, 046h, 0c7h, 001h, 066h, 083h, 03eh, 048h, 04fh, 000h, 00fh, 084h, 043h, 001h; 0x0f49
        DB 0c4h, 01eh, 048h, 04fh, 026h, 0ffh, 077h, 00ch, 026h, 0ffh, 077h, 00ah            ; 0x0f57
        CALL   FAR PTR @Op32_06e2$qnv                                                        ; 0x0f63 st3@ (32,0x6e2) EMITTED
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 04fh, 0c7h, 046h, 0d4h, 006h, 000h, 01eh, 068h; 0x0f68
        DB 08eh, 015h, 016h, 08dh, 046h, 0eeh, 050h                                          ; 0x0f76
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0f7d st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 046h, 0eeh, 016h, 050h, 00eh, 0e8h, 064h, 0f6h, 083h, 0c4h; 0x0f82
        DB 004h, 08bh, 0f0h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x0f90
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0f9a st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 083h, 0feh, 001h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h; 0x0f9f
        DB 0c0h, 088h, 046h, 0c7h, 083h, 0feh, 002h, 075h, 008h, 090h, 00eh, 0e8h, 0f2h, 000h; 0x0fad
        DB 088h, 046h, 0c7h, 080h, 07eh, 0c7h, 000h, 00fh, 084h, 0d4h, 000h, 0c4h, 01eh, 00ch; 0x0fbb
        DB 04fh, 026h, 0ffh, 09fh, 094h, 002h, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh; 0x0fc9
        CALL   FAR PTR @Op6_0b7c$qnv                                                         ; 0x0fd7 st3@ (6,0xb7c) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0a1h, 048h, 04fh, 066h, 089h, 046h, 0eah, 066h, 083h, 07eh; 0x0fdc
        DB 0eah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah            ; 0x0fea
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x0ff6 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x0ffb
        DB 046h, 0d4h, 016h, 000h, 06ah, 003h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah, 0c4h, 05eh; 0x1009
        DB 0eah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d4h, 00eh; 0x1017
        DB 000h, 0ebh, 000h, 066h, 0c7h, 006h, 048h, 04fh, 000h, 000h, 000h, 000h, 0ffh, 036h; 0x1025
        DB 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 0c4h, 01eh, 04ch, 04fh, 026h, 0c4h, 01fh, 026h; 0x1033
        DB 0ffh, 05fh, 024h, 083h, 0c4h, 004h, 066h, 0a1h, 050h, 04fh, 066h, 089h, 046h, 0e6h; 0x1041
        DB 066h, 083h, 07eh, 0e6h, 000h, 074h, 03bh, 06ah, 000h, 0ffh, 076h, 0e8h, 0ffh, 076h; 0x104f
        DB 0e6h                                                                              ; 0x105d
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x105e st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x1063
        DB 046h, 0d4h, 026h, 000h, 06ah, 003h, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h, 0c4h, 05eh; 0x1071
        DB 0e6h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 014h, 083h, 0c4h, 006h, 0c7h, 046h, 0d4h; 0x107f
        DB 01eh, 000h, 0ebh, 000h, 066h, 0c7h, 006h, 050h, 04fh, 000h, 000h, 000h, 000h, 08ah; 0x108d
        DB 046h, 0c7h, 08bh, 056h, 0c8h, 036h, 089h, 016h, 014h, 000h, 05eh, 08dh, 066h, 0feh; 0x109b
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x10a9 | st2@ (57,0x139e) park @0x10ae
        DB 0b8h, 008h, 001h                                                                  ; 0x10b7
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x10ba st3@ (1,0x4106) EMITTED
        DB 0c6h, 046h, 0fdh, 001h, 066h, 083h, 03eh, 048h, 04fh, 000h, 00fh, 084h, 099h, 000h; 0x10bf
        DB 0c4h, 01eh, 048h, 04fh, 026h, 0ffh, 077h, 00ch, 026h, 0ffh, 077h, 00ah            ; 0x10cd
        CALL   FAR PTR @Op32_06e2$qnv                                                        ; 0x10d9 st3@ (32,0x6e2) EMITTED
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 00fh, 084h, 07fh, 000h, 0ffh, 036h, 04ah, 04fh, 0ffh; 0x10de
        DB 036h, 048h, 04fh                                                                  ; 0x10ec
        CALL   FAR PTR @Op6_1626$qnv                                                         ; 0x10ef st3@ (6,0x1626) EMITTED
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 075h, 00ah, 090h, 00eh, 0e8h, 070h, 000h, 088h, 046h; 0x10f4
        DB 0fdh, 0ebh, 061h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 094h, 002h, 016h, 08dh; 0x1102
        DB 086h, 0f6h, 0feh, 016h, 050h, 0a1h, 048h, 04fh, 005h, 011h, 000h, 0ffh, 036h, 04ah; 0x1110
        DB 04fh, 050h, 0b9h, 006h, 001h                                                      ; 0x111e
        CALL   FAR PTR @Op1_47c9$qnv                                                         ; 0x1123 st3@ (1,0x47c9) EMITTED
        DB 08dh, 086h, 0f6h, 0feh, 050h, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh      ; 0x1128
        CALL   FAR PTR @Op6_090a$qnv                                                         ; 0x1135 st3@ (6,0x90a) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh; 0x113a | st3@ (40,0x111d) park @0x1146
        DB 000h, 000h, 083h, 0c4h, 004h, 0ffh, 036h, 04ah, 04fh, 0ffh, 036h, 048h, 04fh      ; 0x1148
        CALL   FAR PTR @Op6_14fa$qnv                                                         ; 0x1155 st3@ (6,0x14fa) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 090h, 002h, 08ah, 046h; 0x115a
        DB 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                    ; 0x1168

SEG20C  ENDS
        END
