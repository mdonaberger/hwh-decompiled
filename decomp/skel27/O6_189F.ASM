; O6_189F.ASM - MAIN16.DLL ord-6 cell [0x189f,0x1c33) (916 B of 7219; seg 6 gid 0x1028, the 916-B tail run [0x189f,0x1c33) - BYTE, no end pad (segment total 7219 odd)).
; Segment md5 dcdf50143ece252c80ca3a5d1d84e88d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 31: st3 x31; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG06C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG06C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x189f ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=0, data=13, record-demand asserted):
;   @Op6_189f$qnv@0x189f, @Op6_18c3$qnv@0x18c3, @Op6_1903$qnv@0x1903
;   @Op6_1943$qnv@0x1943, @Op6_198d$qnv@0x198d, @Op6_19d7$qnv@0x19d7
;   @Op6_1a2b$qnv@0x1a2b, @Op6_1a6f$qnv@0x1a6f, @Op6_1ab3$qnv@0x1ab3
;   @Op6_1aff$qnv@0x1aff, @Op6_1b47$qnv@0x1b47, @Op6_1b9f$qnv@0x1b9f
;   @Op6_1beb$qnv@0x1beb


        .286

        EXTRN   @Op51_0122$qnv:FAR
        EXTRN   @Op7_1334$qnv:FAR
        EXTRN   @Op19_0322$qnv:FAR
        EXTRN   @Op19_07ef$qnv:FAR
        EXTRN   @Op19_1596$qnv:FAR
        EXTRN   @Op25_02d8$qnv:FAR
        EXTRN   @Op32_02f0$qnv:FAR
        EXTRN   @Op32_1a09$qnv:FAR
        EXTRN   @Op6_0317$qnv:FAR

SEG06C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG06C
; MINTS T7 (boot-32 tranche, lane Tq7): @Op6_1a1f$qnv
; (zero image bytes; header-list PUBLIC - the 028 sec-1 law).
        PUBLIC  @Op6_1a1f$qnv

        PUBLIC  @Op6_189f$qnv, @Op6_18c3$qnv, @Op6_1903$qnv, @Op6_1943$qnv
        PUBLIC  @Op6_198d$qnv, @Op6_19d7$qnv, @Op6_1a2b$qnv, @Op6_1a6f$qnv
        PUBLIC  @Op6_1ab3$qnv, @Op6_1aff$qnv, @Op6_1b47$qnv, @Op6_1b9f$qnv
        PUBLIC  @Op6_1beb$qnv

@Op6_189f$qnv:
        DB 001h, 000h, 003h, 000h, 01ah, 000h, 0ffh, 0ffh, 001h, 000h, 01ch, 000h, 020h, 000h ; 0x189f
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 058h, 000h; 0x18ad
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h                                   ; 0x18bb
@Op6_18c3$qnv:
        DB 014h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02ch, 000h, 038h, 000h; 0x18c3
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 002h, 000h; 0x18d1
        DB 002h, 000h                                                                        ; 0x18df
        DD     FAR PTR @Op25_02d8$qnv                                                        ; 0x18e1 st3@ (25,0x2d8) EMITTED
        DB 005h, 000h, 03ch, 000h, 050h, 072h, 06fh, 078h, 079h, 000h, 0ffh, 0ffh, 000h, 000h; 0x18e5 | st3@ (4,0x2c69) park @0x18ef
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x18f3
        DB 000h, 000h                                                                        ; 0x1901
@Op6_1903$qnv:
        DB 017h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02ch, 000h, 038h, 000h; 0x1903
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 007h, 000h; 0x1911
        DB 007h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 03ch, 000h, 043h, 068h, 075h, 06eh; 0x191f | st3@ (8,0x02b4) park @0x1921
        DB 06bh, 000h                                                                        ; 0x192d
        DD     FAR PTR @Op6_1ab3$qnv                                                         ; 0x192f st3@ (6,0x1ab3) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1933
        DB 000h, 000h                                                                        ; 0x1941
@Op6_1943$qnv:
        DB 059h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 030h, 000h, 03ch, 000h; 0x1943
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 00bh, 000h; 0x1951
        DB 00bh, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 040h, 000h, 043h, 068h, 061h, 072h; 0x195f | st3@ (12,0x05d4) park @0x1961
        DB 061h, 063h, 074h, 065h, 072h, 000h                                                ; 0x196d
        DD     FAR PTR @Op6_1ab3$qnv                                                         ; 0x1973 st3@ (6,0x1ab3) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x1977 | st3@ (4,0x2908) park @0x1983
        DB 000h, 000h, 019h, 000h, 000h, 000h, 000h, 000h                                    ; 0x1985
@Op6_198d$qnv:
        DB 037h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02ah, 000h, 036h, 000h; 0x198d
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 012h, 000h; 0x199b
        DB 012h, 000h                                                                        ; 0x19a9
        DD     FAR PTR @Op32_02f0$qnv                                                        ; 0x19ab st3@ (32,0x2f0) EMITTED
        DB 005h, 000h, 03ah, 000h, 04dh, 061h, 070h, 000h                                    ; 0x19af
        DD     FAR PTR @Op6_1ab3$qnv                                                         ; 0x19b7 st3@ (6,0x1ab3) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h            ; 0x19bb
        DD     FAR PTR @Op6_1b47$qnv                                                         ; 0x19c7 st3@ (6,0x1b47) EMITTED
        DB 017h, 000h                                                                        ; 0x19cb
        DD     FAR PTR @Op6_1b9f$qnv                                                         ; 0x19cd st3@ (6,0x1b9f) EMITTED
        DB 027h, 000h, 000h, 000h, 000h, 000h                                                ; 0x19d1
@Op6_19d7$qnv:
        DB 02dh, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02eh, 000h, 03ah, 000h; 0x19d7
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 00ch, 000h; 0x19e5
        DB 00ch, 000h                                                                        ; 0x19f3
        DD     FAR PTR @Op19_0322$qnv                                                        ; 0x19f5 st3@ (19,0x322) EMITTED
        DB 005h, 000h, 03eh, 000h, 048h, 065h, 061h, 064h, 065h, 072h, 000h, 000h            ; 0x19f9
        DD     FAR PTR @Op6_1ab3$qnv                                                         ; 0x1a05 st3@ (6,0x1ab3) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h            ; 0x1a09
        DD     FAR PTR @Op6_1aff$qnv                                                         ; 0x1a15 st3@ (6,0x1aff) EMITTED
        DB 021h, 000h, 000h, 000h, 000h, 000h                                                ; 0x1a19
@Op6_1a1f$qnv  LABEL   BYTE
        DD     FAR PTR @Op6_1a2b$qnv                                                         ; 0x1a1f st3@ (6,0x1a2b) EMITTED
        DB 000h, 000h, 000h, 000h                                                            ; 0x1a23
        DD     FAR PTR @Op6_0317$qnv                                                         ; 0x1a27 st3@ (6,0x317) EMITTED
@Op6_1a2b$qnv:
        DB 019h, 001h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 030h, 000h, 03ch, 000h; 0x1a2b
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h; 0x1a39
        DB 003h, 000h                                                                        ; 0x1a47
        DD     FAR PTR @Op6_0317$qnv                                                         ; 0x1a49 st3@ (6,0x317) EMITTED
        DB 005h, 000h, 040h, 000h, 044h, 06fh, 063h, 075h, 06dh, 065h, 06eh, 074h, 000h, 000h; 0x1a4d
        DD     FAR PTR @Op6_1a6f$qnv                                                         ; 0x1a5b st3@ (6,0x1a6f) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1a5f
        DB 000h, 000h                                                                        ; 0x1a6d
@Op6_1a6f$qnv:
        DB 006h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 030h, 000h           ; 0x1a6f
        DB 03ch, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1a7b
        DB 002h, 000h, 002h, 000h                                                            ; 0x1a89
        DD     FAR PTR @Op7_1334$qnv                                                         ; 0x1a8d st3@ (7,0x1334) EMITTED
        DB 005h, 000h, 040h, 000h, 044h, 061h, 074h, 061h, 062h, 061h, 073h, 065h, 000h, 000h; 0x1a91
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1a9f | st3@ (4,0x2c69) park @0x1a9f
        DB 000h, 000h, 000h, 000h, 000h, 000h                                               ; 0x1aad
@Op6_1ab3$qnv:
        DB 017h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 032h, 000h, 03eh, 000h; 0x1ab3
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 006h, 000h; 0x1ac1
        DB 006h, 000h                                                                        ; 0x1acf
        DD     FAR PTR @Op19_1596$qnv                                                        ; 0x1ad1 st3@ (19,0x1596) EMITTED
        DB 005h, 000h, 042h, 000h, 046h, 069h, 06ch, 065h, 04fh, 062h, 06ah, 065h, 063h, 074h; 0x1ad5
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h; 0x1ae3 | st3@ (4,0x2c69) park @0x1ae5
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 000h, 000h, 000h, 000h; 0x1af1 | st3@ (4,0x2908) park @0x1af5
@Op6_1aff$qnv:
        DB 00ch, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 034h, 000h, 040h, 000h; 0x1aff
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 005h, 000h; 0x1b0d
        DB 005h, 000h                                                                        ; 0x1b1b
        DD     FAR PTR @Op19_07ef$qnv                                                        ; 0x1b1d st3@ (19,0x7ef) EMITTED
        DB 005h, 000h, 044h, 000h, 041h, 072h, 072h, 061h, 079h, 03ch, 073h, 068h, 06fh, 072h; 0x1b21
        DB 074h, 03eh, 000h, 000h                                                            ; 0x1b2f
        DD     FAR PTR @Op6_1beb$qnv                                                         ; 0x1b33 st3@ (6,0x1beb) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1b37
        DB 000h, 000h                                                                        ; 0x1b45
@Op6_1b47$qnv:
        DB 00ch, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 044h, 000h, 050h, 000h; 0x1b47
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 005h, 000h; 0x1b55
        DB 005h, 000h                                                                        ; 0x1b63
        DD     FAR PTR @Op32_1a09$qnv                                                        ; 0x1b65 st3@ (32,0x1a09) EMITTED
        DB 005h, 000h, 054h, 000h, 041h, 072h, 072h, 061h, 079h, 03ch, 044h, 079h, 06eh, 052h; 0x1b69
        DB 065h, 066h, 041h, 072h, 072h, 061h, 079h, 03ch, 046h, 069h, 06ch, 065h, 050h, 072h; 0x1b77
        DB 06fh, 078h, 079h, 03eh, 03eh, 000h                                                ; 0x1b85
        DD     FAR PTR @Op6_1beb$qnv                                                         ; 0x1b8b st3@ (6,0x1beb) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1b8f
        DB 000h, 000h                                                                        ; 0x1b9d
@Op6_1b9f$qnv:
        DB 010h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h                       ; 0x1b9f
        DB 038h, 000h, 044h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1ba9
        DB 000h, 000h, 006h, 000h, 006h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 048h, 000h; 0x1bb7 | st3@ (33,0x0039) park @0x1bbd
        DB 044h, 079h, 06eh, 052h, 065h, 066h, 041h, 072h, 072h, 061h, 079h, 03ch, 053h, 06ch; 0x1bc5
        DB 06fh, 074h, 03eh, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h; 0x1bd3 | st3@ (4,0x2d35) park @0x1bd7
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h                       ; 0x1be1
@Op6_1beb$qnv:
        DB 008h, 000h, 003h, 000h                                                           ; 0x1beb
        DB 026h, 000h, 000h, 000h, 077h, 010h, 034h, 000h, 040h, 000h, 000h, 000h, 000h, 000h; 0x1bef
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 004h, 000h, 004h, 000h            ; 0x1bfd
        DD     FAR PTR @Op51_0122$qnv                                                        ; 0x1c09 st3@ (51,0x122) EMITTED
        DB 005h, 000h, 044h, 000h, 056h, 061h, 06ch, 041h, 072h, 072h, 061h, 079h, 042h, 061h; 0x1c0d
        DB 073h, 065h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h; 0x1c1b | st3@ (4,0x2a79) park @0x1c1f
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h                        ; 0x1c29

SEG06C  ENDS
        END
