; O25_1730.ASM - MAIN16.DLL ord-25 cell [0x1730,0x1a84) (852 B of 6788; seg 25 gid 0x10c0, fns [0x1730,0x177a) + run [0x177a,0x1a84)).
; Segment md5 fcd1c562a6203fac8df0f62ab6f6d9ad. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 42: st2 x1, st3 x41.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds).
; The segment carries ZERO alg3 WIN87EM sites (manifest census 0) and 0
; import record(s), ALL PARKED (USER names resolved from IMPORT.LIB IMPDEF):
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG25C block in
; S27CUT-A.RSP directly after the wave-W2A block (after O41_140F.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG25C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1730 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2b, org run 20261023-2328, lane WaveW2b.
; MINTS 004-st3-mint (fn=0, data=18, record-demand asserted):
;   @Op25_177a$qnv@0x177a, @Op25_178f$qnv@0x178f, @Op25_17a1$qnv@0x17a1
;   @Op25_17b2$qnv@0x17b2, @Op25_17c4$qnv@0x17c4, @Op25_17d5$qnv@0x17d5
;   @Op25_17eb$qnv@0x17eb, @Op25_1803$qnv@0x1803, @Op25_1819$qnv@0x1819
;   @Op25_182f$qnv@0x182f, @Op25_183f$qnv@0x183f, @Op25_1856$qnv@0x1856
;   @Op25_1894$qnv@0x1894, @Op25_18e4$qnv@0x18e4, @Op25_192e$qnv@0x192e
;   @Op25_198a$qnv@0x198a, @Op25_19ca$qnv@0x19ca, @Op25_1a3a$qnv@0x1a3a


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op13_126e$qnv:FAR
        EXTRN   @Op13_1390$qnv:FAR
        EXTRN   @Op16_00e1$qnv:FAR
        EXTRN   @Op18_1ece$qnv:FAR
        EXTRN   @Op25_02d8$qnv:FAR
        EXTRN   @Op25_03ef$qnv:FAR
        EXTRN   @Op25_0e7f$qnv:FAR
        EXTRN   @Op38_1288$qnv:FAR
        EXTRN   @Op38_166f$qnv:FAR
        EXTRN   @Op46_0bb4$qnv:FAR
        EXTRN   @Op49_0957$qnv:FAR
        EXTRN   @Op6_1771$qnv:FAR
        EXTRN   @Op6_18c3$qnv:FAR
        EXTRN   @Op6_1ab3$qnv:FAR
        EXTRN   @Op7_1036$qnv:FAR

SEG25C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG25C

        PUBLIC  @Op25_177a$qnv, @Op25_178f$qnv, @Op25_17a1$qnv, @Op25_17b2$qnv
        PUBLIC  @Op25_17c4$qnv, @Op25_17d5$qnv, @Op25_17eb$qnv, @Op25_1803$qnv
        PUBLIC  @Op25_1819$qnv, @Op25_182f$qnv, @Op25_183f$qnv, @Op25_1856$qnv
        PUBLIC  @Op25_1894$qnv, @Op25_18e4$qnv, @Op25_192e$qnv, @Op25_198a$qnv
        PUBLIC  @Op25_19ca$qnv, @Op25_1a3a$qnv, @Op25_1a16$qnv, @Op25_1a22$qnv, @Op25_1a2e$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x1730 | st2@ (57,0x1d6a) park @0x1731
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x173c st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 01eh, 0c4h, 05eh, 006h, 066h, 026h, 0ffh; 0x1741
        DB 077h, 01ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 0c4h, 05eh, 006h, 026h, 0ffh; 0x174f
        DB 077h, 012h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 010h, 01eh, 068h, 0abh, 01dh, 0c4h; 0x175d
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 04ch, 005h, 083h, 0c4h, 012h, 01fh, 05dh, 04dh; 0x176b
        DB 0cbh                                                                             ; 0x1779
@Op25_177a$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                                ; 0x177a
        DD     FAR PTR @Op7_1036$qnv                                                         ; 0x1780 st3@ (7,0x1036) EMITTED
        DB 044h, 042h, 04fh, 062h, 06ah, 065h, 063h, 074h, 020h, 02ah, 000h                  ; 0x1784
@Op25_178f$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                               ; 0x178f
        DB 0ffh, 0ffh, 000h, 000h, 041h, 063h, 074h, 06fh, 072h, 020h, 02ah, 000h           ; 0x1795 | st3@ (14,0x13c1) park @0x1795
@Op25_17a1$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                                ; 0x17a1
        DD     FAR PTR @Op25_19ca$qnv                                                        ; 0x17a7 st3@ (25,0x19ca) EMITTED
        DB 052h, 06fh, 06ch, 065h, 020h, 02ah, 000h                                          ; 0x17ab
@Op25_17b2$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                                ; 0x17b2
        DD     FAR PTR @Op18_1ece$qnv                                                        ; 0x17b8 st3@ (18,0x1ece) EMITTED
        DB 048h, 06fh, 062h, 062h, 079h, 020h, 02ah, 000h                                    ; 0x17bc
@Op25_17c4$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                                ; 0x17c4
        DD     FAR PTR @Op25_198a$qnv                                                        ; 0x17ca st3@ (25,0x198a) EMITTED
        DB 04dh, 06fh, 06fh, 064h, 020h, 02ah, 000h                                          ; 0x17ce
@Op25_17d5$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                                ; 0x17d5
        DD     FAR PTR @Op25_192e$qnv                                                        ; 0x17db st3@ (25,0x192e) EMITTED
        DB 056h, 06fh, 069h, 063h, 065h, 044h, 065h, 066h, 06eh, 020h, 02ah, 000h            ; 0x17df
@Op25_17eb$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                                ; 0x17eb
        DD     FAR PTR @Op13_1390$qnv                                                        ; 0x17f1 st3@ (13,0x1390) EMITTED
        DB 041h, 06dh, 062h, 069h, 065h, 06eh, 074h, 044h, 065h, 066h, 06eh, 020h, 02ah, 000h; 0x17f5
@Op25_1803$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                                ; 0x1803
        DD     FAR PTR @Op25_18e4$qnv                                                        ; 0x1809 st3@ (25,0x18e4) EMITTED
        DB 053h, 063h, 065h, 06eh, 065h, 044h, 065h, 066h, 06eh, 020h, 02ah, 000h            ; 0x180d
@Op25_1819$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                                ; 0x1819
        DD     FAR PTR @Op25_1894$qnv                                                        ; 0x181f st3@ (25,0x1894) EMITTED
        DB 053h, 06eh, 064h, 046h, 06fh, 06ch, 064h, 065h, 072h, 020h, 02ah, 000h            ; 0x1823
@Op25_182f$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                                ; 0x182f
        DD     FAR PTR @Op25_1856$qnv                                                        ; 0x1835 st3@ (25,0x1856) EMITTED
        DB 053h, 046h, 058h, 020h, 02ah, 000h                                                ; 0x1839
@Op25_183f$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                                ; 0x183f
        DD     FAR PTR @Op6_1ab3$qnv                                                         ; 0x1845 st3@ (6,0x1ab3) EMITTED
        DB 046h, 069h, 06ch, 065h, 04fh, 062h, 06ah, 065h, 063h, 074h, 020h, 02ah, 000h      ; 0x1849
@Op25_1856$qnv:
        DB 01eh, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02ah, 000h, 036h, 000h; 0x1856
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 007h, 000h; 0x1864
        DB 007h, 000h                                                                        ; 0x1872
        DD     FAR PTR @Op46_0bb4$qnv                                                        ; 0x1874 st3@ (46,0xbb4) EMITTED
        DB 005h, 000h, 03ah, 000h, 053h, 046h, 058h, 000h                                    ; 0x1878
        DD     FAR PTR @Op7_1036$qnv                                                         ; 0x1880 st3@ (7,0x1036) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1884
        DB 000h, 000h                                                                        ; 0x1892
@Op25_1894$qnv:
        DB 040h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 030h, 000h, 03ch, 000h; 0x1894
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 013h, 000h; 0x18a2
        DB 013h, 000h                                                                        ; 0x18b0
        DD     FAR PTR @Op38_1288$qnv                                                        ; 0x18b2 st3@ (38,0x1288) EMITTED
        DB 005h, 000h, 040h, 000h, 053h, 06eh, 064h, 046h, 06fh, 06ch, 064h, 065h, 072h, 000h; 0x18b6
        DD     FAR PTR @Op7_1036$qnv                                                         ; 0x18c4 st3@ (7,0x1036) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x18c8 | st3@ (4,0x2ca3) park @0x18d4
        DB 000h, 000h, 020h, 000h                                                            ; 0x18d6
        DD     FAR PTR @Op25_1a3a$qnv                                                        ; 0x18da st3@ (25,0x1a3a) EMITTED
        DB 030h, 000h, 000h, 000h, 000h, 000h                                                ; 0x18de
@Op25_18e4$qnv:
        DB 046h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 030h, 000h, 03ch, 000h; 0x18e4
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 00bh, 000h; 0x18f2
        DB 00bh, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 040h, 000h, 053h, 063h, 065h, 06eh; 0x1900 | st3@ (48,0x0e04) park @0x1902
        DB 065h, 044h, 065h, 066h, 06eh, 000h                                                ; 0x190e
        DD     FAR PTR @Op7_1036$qnv                                                         ; 0x1914 st3@ (7,0x1036) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x1918 | st3@ (4,0x2908) park @0x1924
        DB 000h, 000h, 02eh, 000h, 000h, 000h, 000h, 000h                                    ; 0x1926
@Op25_192e$qnv:
        DB 0b2h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 030h, 000h, 03ch, 000h; 0x192e
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 017h, 000h; 0x193c
        DB 017h, 000h                                                                        ; 0x194a
        DD     FAR PTR @Op49_0957$qnv                                                        ; 0x194c st3@ (49,0x957) EMITTED
        DB 005h, 000h, 040h, 000h, 056h, 06fh, 069h, 063h, 065h, 044h, 065h, 066h, 06eh, 000h; 0x1950
        DD     FAR PTR @Op7_1036$qnv                                                         ; 0x195e st3@ (7,0x1036) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x1962 | st3@ (4,0x2908) park @0x196e
        DB 000h, 000h, 022h, 000h, 0ffh, 0ffh, 000h, 000h, 046h, 000h, 0ffh, 0ffh, 000h, 000h; 0x1970 | st3@ (4,0x2908) park @0x197a; st3@ (4,0x2908) park @0x1974
        DB 06ah, 000h, 0ffh, 0ffh, 000h, 000h, 08eh, 000h, 000h, 000h, 000h, 000h            ; 0x197e | st3@ (4,0x2908) park @0x1980
@Op25_198a$qnv:
        DB 022h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02ch, 000h, 038h, 000h; 0x198a
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 007h, 000h; 0x1998
        DB 007h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 03ch, 000h, 04dh, 06fh, 06fh, 064h; 0x19a6 | st3@ (30,0x1b26) park @0x19a8
        DB 000h, 000h                                                                        ; 0x19b4
        DD     FAR PTR @Op7_1036$qnv                                                         ; 0x19b6 st3@ (7,0x1036) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x19ba
        DB 000h, 000h                                                                        ; 0x19c8
@Op25_19ca$qnv:
        DB 042h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02ch, 000h, 038h, 000h; 0x19ca
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 00fh, 000h; 0x19d8
        DB 00fh, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 03ch, 000h, 052h, 06fh, 06ch, 065h; 0x19e6 | st3@ (33,0x0970) park @0x19e8
        DB 000h, 000h                                                                        ; 0x19f4
        DD     FAR PTR @Op7_1036$qnv                                                         ; 0x19f6 st3@ (7,0x1036) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x19fa | st3@ (4,0x2908) park @0x1a06
        DB 000h, 000h, 01eh, 000h, 0ffh, 0ffh, 000h, 000h, 02eh, 000h, 000h, 000h, 000h, 000h; 0x1a08 | st3@ (4,0x2908) park @0x1a0c
@Op25_1a16$qnv:
        DD     FAR PTR @Op6_1771$qnv                                                         ; 0x1a16 st3@ (6,0x1771) EMITTED
        DB 000h, 000h, 000h, 000h                                                            ; 0x1a1a
        DD     FAR PTR @Op25_0e7f$qnv                                                        ; 0x1a1e st3@ (25,0xe7f) EMITTED
@Op25_1a22$qnv:
        DD     FAR PTR @Op13_126e$qnv                                                        ; 0x1a22 st3@ (13,0x126e) EMITTED
        DB 000h, 000h, 000h, 000h                                                            ; 0x1a26
        DD     FAR PTR @Op25_03ef$qnv                                                        ; 0x1a2a st3@ (25,0x3ef) EMITTED
@Op25_1a2e$qnv:
        DD     FAR PTR @Op6_18c3$qnv                                                         ; 0x1a2e st3@ (6,0x18c3) EMITTED
        DB 000h, 000h, 000h, 000h                                                            ; 0x1a32
        DD     FAR PTR @Op25_02d8$qnv                                                        ; 0x1a36 st3@ (25,0x2d8) EMITTED
@Op25_1a3a$qnv:
        DB 010h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 036h, 000h, 042h, 000h; 0x1a3a
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 006h, 000h; 0x1a48
        DB 006h, 000h                                                                        ; 0x1a56
        DD     FAR PTR @Op38_166f$qnv                                                        ; 0x1a58 st3@ (38,0x166f) EMITTED
        DB 005h, 000h, 046h, 000h, 044h, 079h, 06eh, 041h, 072h, 072h, 061h, 079h, 03ch, 073h; 0x1a5c
        DB 068h, 06fh, 072h, 074h, 03eh, 000h                                                ; 0x1a6a
        DD     FAR PTR @Op16_00e1$qnv                                                        ; 0x1a70 st3@ (16,0xe1) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1a74
        DB 000h, 000h                                                                        ; 0x1a82

SEG25C  ENDS
        END
