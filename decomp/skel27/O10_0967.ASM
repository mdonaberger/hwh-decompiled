; O10_0967.ASM - MAIN16.DLL ord-10 cell [0x0967,0x0b9c) (565 B of 5666; seg 10 gid 0x1048, fn [0x0967,0x0a57) + run [0x0a57,0x0adf) + fns [0x0adf,0x0af6)/[0x0af6,0x0b47) + run [0x0b47,0x0b9c)).
; Segment md5 56a9c9d3bca5e6f91792603be698a177. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 54: st2 x4, st2+add x4, st3 x40, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG10C block in
; S27CUT-A/B.RSP directly after the wave-W1B block (after O54_0EA8.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG10C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0967 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2a, org run 20261023-2235, lane WaveW2a.
; MINTS 004-st3-mint (fn=2, data=1, record-demand asserted):
;   @Op10_0adf$qnv@0x0adf, @Op10_0af6$qnv@0x0af6, @Op10_0b47$qnv@0x0b47


        .286

        EXTRN   @Op1_2c65$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op2_1793$qnv:FAR
        EXTRN   @Op2_17d2$qnv:FAR
        EXTRN   @Op2_17f2$qnv:FAR
        EXTRN   @Op2_18ed$qnv:FAR
        EXTRN   @Op2_1954$qnv:FAR
        EXTRN   @Op2_1b92$qnv:FAR
        EXTRN   @Op2_1d86$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op54_0eeb$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   @Op10_02ec$qnv:FAR
        EXTRN   @Op10_0378$qnv:FAR
        EXTRN   @Op10_0440$qnv:FAR
        EXTRN   @Op10_0486$qnv:FAR
        EXTRN   @Op10_06a7$qnv:FAR
        EXTRN   @Op10_078b$qnv:FAR
        EXTRN   @Op10_086b$qnv:FAR
        EXTRN   @Op10_08ad$qnv:FAR
        EXTRN   @Op10_08dd$qnv:FAR
        EXTRN   @Op28_0f96$qnv:FAR
        EXTRN   @Op28_1304$qnv:FAR
        EXTRN   @Op28_131b$qnv:FAR

SEG10C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG10C

        PUBLIC  @Op10_0adf$qnv, @Op10_0af6$qnv, @Op10_0b47$qnv, @Op10_0a73$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h      ; 0x0967 | st2@ (57,0x05ba) park @0x0968
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0974 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 049h                              ; 0x0979
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0982 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 0aeh; 0x0987
        DB 000h, 00eh, 0e8h, 0fbh, 0feh, 066h, 098h, 066h, 050h, 06ah, 007h, 0ffh, 076h, 008h; 0x0995
        DB 0ffh, 076h, 006h                                                                 ; 0x09a3
        CALL   FAR PTR @Op28_0f96$qnv                                                       ; 0x09a6 st3@ (28,0xf96) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x09ab | st2@ (10,0x0a73) park @0x09b5
        DB 007h, 07bh, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h; 0x09b9 | st2@ (10,0x0a73) park @0x09c3
        DB 047h, 018h, 0dbh, 00ah, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 008h, 066h, 089h; 0x09c7
        DB 046h, 0f4h, 016h, 08dh, 046h, 0fah, 050h, 016h, 08dh, 046h, 0f8h, 050h, 01eh, 068h; 0x09d5
        DB 0e1h, 005h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h                                   ; 0x09e3
        CALL   FAR PTR @Op1_2c65$qnv                                                         ; 0x09eb st3@ (1,0x2c65) EMITTED
        DB 083h, 0c4h, 010h, 089h, 046h, 0fch, 083h, 07eh, 0fch, 002h, 074h, 032h, 066h, 06ah; 0x09f0
        DB 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h; 0x09fe | st5@ (8,0x1a05) park @0x0a09; st2@ (8,0x1a05) park @0x0a06
        DB 06ah, 000h, 016h, 08dh, 046h, 0f2h, 050h                                          ; 0x0a0c
        CALL   FAR PTR @Op54_0eeb$qnv                                                        ; 0x0a13 st3@ (54,0xeeb) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 046h, 0f2h, 016h, 050h, 068h, 000h, 000h, 068h, 0d1h, 019h; 0x0a18 | st2@ (8,0x19d1) park @0x0a21
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x0a26 st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 0ffh, 076h, 0fah, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h; 0x0a2b | st3@ (12,0x0641) park @0x0a32
        DB 0c4h, 05eh, 006h, 026h, 089h, 057h, 046h, 026h, 089h, 047h, 044h, 066h, 036h, 0ffh; 0x0a39
        DB 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh; 0x0a47
        DB 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h; 0x0a55 | st3@ (4,0x294a) park @0x0a57
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0e0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h; 0x0a63
        DB 0ffh, 0ffh ; 0x0a71 (T6 mint-split lower @ @Op10_0a73$qnv)
@Op10_0a73$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                       ; 0x0a73 | st5@ (10,0x0a57) park @0x0a71; st3@ (8,0x202b) park @0x0a73
        DD     FAR PTR @Op10_02ec$qnv                                                       ; 0x0a7b st3@ (10,0x2ec) EMITTED
        DD     FAR PTR @Op2_1d86$qnv                                                         ; 0x0a7f st3@ (2,0x1d86) EMITTED
        DB 0ffh, 0ffh, 000h, 000h                                                            ; 0x0a83 | st3@ (51,0x1e72) park @0x0a83
        DD     FAR PTR @Op2_17d2$qnv                                                         ; 0x0a87 st3@ (2,0x17d2) EMITTED
        DD     FAR PTR @Op2_1793$qnv                                                         ; 0x0a8b st3@ (2,0x1793) EMITTED
        DD     FAR PTR @Op2_17f2$qnv                                                         ; 0x0a8f st3@ (2,0x17f2) EMITTED
        DD     FAR PTR @Op28_131b$qnv                                                       ; 0x0a93 st3@ (28,0x131b) EMITTED
        DD     FAR PTR @Op2_18ed$qnv                                                         ; 0x0a97 st3@ (2,0x18ed) EMITTED
        DD     FAR PTR @Op10_0440$qnv                                                       ; 0x0a9b st3@ (10,0x440) EMITTED
        DD     FAR PTR @Op28_1304$qnv                                                       ; 0x0a9f st3@ (28,0x1304) EMITTED
        DD     FAR PTR @Op2_1954$qnv                                                         ; 0x0aa3 st3@ (2,0x1954) EMITTED
        DD     FAR PTR @Op10_0378$qnv                                                       ; 0x0aa7 st3@ (10,0x378) EMITTED
        DD     FAR PTR @Op2_1b92$qnv                                                         ; 0x0aab st3@ (2,0x1b92) EMITTED
        DD     FAR PTR @Op10_0486$qnv                                                       ; 0x0aaf st3@ (10,0x486) EMITTED
        DB 0ffh, 0ffh, 000h, 000h                                                           ; 0x0ab3 | st3@ (51,0x1784) park @0x0ab3; st3@ (51,0x1849) park @0x0abf
        DD     FAR PTR @Op10_08dd$qnv                                                       ; 0x0ab7 st3@ (10,0x8dd) EMITTED
        DD     FAR PTR @Op10_08ad$qnv                                                       ; 0x0abb st3@ (10,0x8ad) EMITTED
        DB 0ffh, 0ffh, 000h, 000h                                                           ; 0x0abf | st3@ (51,0x1849) park @0x0abf
        DD     FAR PTR @Op10_086b$qnv                                                       ; 0x0ac3 st3@ (10,0x86b) EMITTED
        DD     FAR PTR @Op10_0adf$qnv                                                       ; 0x0ac7 st3@ (10,0xadf) EMITTED
        DD     FAR PTR @Op10_078b$qnv                                                       ; 0x0acb st3@ (10,0x78b) EMITTED
        DD     FAR PTR @Op10_06a7$qnv                                                       ; 0x0acf st3@ (10,0x6a7) EMITTED
        DD     FAR PTR @Op10_0af6$qnv                                                       ; 0x0ad3 st3@ (10,0xaf6) EMITTED
        DB 018h, 000h, 060h, 000h                                                           ; 0x0ad7 | st2@ (57,0x05ba) park @0x0ae0
        DD     FAR PTR @Op10_0b47$qnv                                                       ; 0x0adb st3@ (10,0xb47) EMITTED
@Op10_0adf$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh                                   ; 0x0adf
        DB 08eh, 0d8h, 033h, 0c0h                                                            ; 0x0ae7
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0aeb st3@ (1,0x4106) EMITTED
        DB 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh                                               ; 0x0af0
@Op10_0af6$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh                                   ; 0x0af6 | st2@ (57,0x05ba) park @0x0af7
        DB 08eh, 0d8h, 0b8h, 01eh, 000h                                                      ; 0x0afe | st2@ (10,0x0000) park @0x0b09
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b03 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0b08 | st2@ (10,0x0000) park @0x0b09; st5@ (10,0x0a65) park @0x0b0c
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0b0e st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0ech, 006h, 000h, 01eh, 068h, 0e9h, 005h, 0ffh, 076h, 008h, 0ffh, 076h; 0x0b13
        DB 006h                                                                              ; 0x0b21
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0b22 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 083h, 046h, 0fah, 004h, 083h; 0x0b27
        DB 056h, 0fch, 000h, 08bh, 05eh, 0e0h, 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh; 0x0b35
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x0b43
@Op10_0b47$qnv:
        DB 08bh, 0dch, 036h, 083h, 047h, 004h, 0e8h, 090h, 090h, 0e9h                       ; 0x0b47
        DB 099h, 0f7h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h; 0x0b51 | st3@ (4,0x2908) park @0x0b54
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h; 0x0b5f | st3@ (4,0x294a) park @0x0b62
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h; 0x0b6d | st3@ (4,0x294a) park @0x0b70
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h; 0x0b7b
        DB 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h; 0x0b89 | st5@ (10,0x0b62) park @0x0b92; st5@ (10,0x0b54) park @0x0b8a
        DB 000h, 004h, 000h, 0ffh, 0ffh                                                      ; 0x0b97 | st5@ (10,0x0b70) park @0x0b9a

SEG10C  ENDS
        END
