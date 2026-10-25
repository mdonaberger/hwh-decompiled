; O23_1825.ASM - MAIN16.DLL ord-23 cell [0x1825,0x1998) (371 B of 6552; seg 23 gid 0x10b0, run [0x1825,0x1998)).
; Segment md5 d7e65a301d5ccd202b8fe651ca18ad00. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 13: st3 x13.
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
; BYTE SEGDEF (start 0x1825 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2b, org run 20261023-2328, lane WaveW2b.
; MINTS 004-st3-mint (fn=0, data=7, record-demand asserted):
;   @Op23_1825$qnv@0x1825, @Op23_1839$qnv@0x1839, @Op23_184a$qnv@0x184a
;   @Op23_1862$qnv@0x1862, @Op23_18a2$qnv@0x18a2, @Op23_18f0$qnv@0x18f0
;   @Op23_1948$qnv@0x1948


        .286

        EXTRN   @Op24_0947$qnv:FAR
        EXTRN   @Op24_0b27$qnv:FAR
        EXTRN   @Op5_0685$qnv:FAR
        EXTRN   @Op24_048d$qnv:FAR
        EXTRN   @Op6_1a6f$qnv:FAR
        EXTRN   @Op6_1beb$qnv:FAR

SEG23C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG23C

        PUBLIC  @Op23_1825$qnv, @Op23_1839$qnv, @Op23_184a$qnv, @Op23_1862$qnv
        PUBLIC  @Op23_18a2$qnv, @Op23_18f0$qnv, @Op23_1948$qnv

@Op23_1825$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                                ; 0x1825
        DD     FAR PTR @Op23_18a2$qnv                                                        ; 0x182b st3@ (23,0x18a2) EMITTED
        DB 052h, 065h, 073h, 046h, 069h, 06ch, 065h, 020h, 02ah, 000h                        ; 0x182f
@Op23_1839$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                                ; 0x1839
        DD     FAR PTR @Op23_1862$qnv                                                        ; 0x183f st3@ (23,0x1862) EMITTED
        DB 056h, 069h, 065h, 077h, 020h, 02ah, 000h                                          ; 0x1843
@Op23_184a$qnv:
        DB 004h, 000h, 090h, 020h, 00ah                                                     ; 0x184a
        DB 000h                                                                              ; 0x184f
        DD     FAR PTR @Op5_0685$qnv                                                         ; 0x1850 st3@ (5,0x685) EMITTED
        DB 041h, 062h, 06fh, 075h, 074h, 044h, 069h, 061h, 06ch, 06fh, 067h, 020h, 02ah, 000h; 0x1854
@Op23_1862$qnv:
        DB 0b4h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02ch, 000h, 038h, 000h ; 0x1862
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 004h, 000h; 0x1870
        DB 004h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 03ch, 000h, 056h, 069h, 065h, 077h; 0x187e | st3@ (50,0x079e) park @0x1880
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h; 0x188c | st3@ (4,0x2b4f) park @0x188e
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h                                   ; 0x189a
@Op23_18a2$qnv:
        DB 01eh, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02eh, 000h, 03ah, 000h; 0x18a2
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 00dh, 000h; 0x18b0
        DB 00dh, 000h                                                                        ; 0x18be
        DD     FAR PTR @Op24_048d$qnv                                                        ; 0x18c0 st3@ (24,0x48d) EMITTED
        DB 005h, 000h, 03eh, 000h, 052h, 065h, 073h, 046h, 069h, 06ch, 065h, 000h            ; 0x18c4
        DD     FAR PTR @Op6_1a6f$qnv                                                         ; 0x18d0 st3@ (6,0x1a6f) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h            ; 0x18d4
        DD     FAR PTR @Op23_18f0$qnv                                                        ; 0x18e0 st3@ (23,0x18f0) EMITTED
        DB 006h, 000h                                                                        ; 0x18e4
        DD     FAR PTR @Op23_1948$qnv                                                        ; 0x18e6 st3@ (23,0x1948) EMITTED
        DB 012h, 000h, 000h, 000h, 000h, 000h                                                ; 0x18ea
@Op23_18f0$qnv:
        DB 00ch, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 044h, 000h           ; 0x18f0
        DB 050h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x18fc
        DB 005h, 000h, 005h, 000h                                                            ; 0x190a
        DD     FAR PTR @Op24_0947$qnv                                                        ; 0x190e st3@ (24,0x947) EMITTED
        DB 005h, 000h, 054h, 000h, 041h, 072h, 072h, 061h, 079h, 03ch, 044h, 079h, 06eh, 052h; 0x1912
        DB 065h, 066h, 041h, 072h, 072h, 061h, 079h, 03ch, 052h, 065h, 073h, 050h, 072h, 06fh; 0x1920
        DB 078h, 079h, 03eh, 03eh, 000h, 000h                                                ; 0x192e
        DD     FAR PTR @Op6_1beb$qnv                                                         ; 0x1934 st3@ (6,0x1beb) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1938
        DB 000h, 000h                                                                        ; 0x1946
@Op23_1948$qnv:
        DB 00ch, 000h                                                                       ; 0x1948
        DB 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 03ch, 000h, 048h, 000h, 000h, 000h; 0x194a
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 005h, 000h, 005h, 000h; 0x1958
        DD     FAR PTR @Op24_0b27$qnv                                                        ; 0x1966 st3@ (24,0xb27) EMITTED
        DB 005h, 000h, 04ch, 000h, 041h, 072h, 072h, 061h, 079h, 03ch, 075h, 06eh, 073h, 069h; 0x196a
        DB 067h, 06eh, 065h, 064h, 020h, 06ch, 06fh, 06eh, 067h, 03eh, 000h, 000h            ; 0x1978
        DD     FAR PTR @Op6_1beb$qnv                                                         ; 0x1984 st3@ (6,0x1beb) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1988
        DB 000h, 000h                                                                        ; 0x1996

SEG23C  ENDS
        END
