; O32_18C0.ASM - MAIN16.DLL ord-32 cell [0x18c0,0x1a09) (329 B of 7124; seg 32 gid 0x10f8, run [0x18c0,0x19ac) + fn [0x19ac,0x19c1) + run [0x19c1,0x1a09)).
; Segment md5 82698bdc39420a84cf068d6ae0824ade. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 24: st2 x1, st3 x23; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG32C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG32C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x18c0 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=0, data=4, record-demand asserted):
;   @Op32_18c0$qnv@0x18c0, @Op32_18d1$qnv@0x18d1, @Op32_18f9$qnv@0x18f9
;   @Op32_1920$qnv@0x1920
; MINTS 002-s2bconv (fn=0, data=1, record-demand asserted; probe s2b boot-3 EMITTABLE):
;   @Op32_1960$qnv@0x1960

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op19_162a$qnv:FAR
        EXTRN   @Op19_167c$qnv:FAR
        EXTRN   @Op19_1777$qnv:FAR
        EXTRN   @Op19_1795$qnv:FAR
        EXTRN   @Op32_02f0$qnv:FAR
        EXTRN   @Op32_044d$qnv:FAR
        EXTRN   @Op32_0be7$qnv:FAR
        EXTRN   @Op32_183e$qnv:FAR
        EXTRN   @Op32_1a09$qnv:FAR
        EXTRN   @Op6_198d$qnv:FAR
        EXTRN   @Op6_1b47$qnv:FAR
        EXTRN   @Op6_1b9f$qnv:FAR

SEG32C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG32C
; MINTS T7 (boot-32 tranche, lane Tq7): @Op32_1970$qnv, @Op32_197c$qnv, @Op32_1988$qnv
; (zero image bytes; header-list PUBLIC - the 028 sec-1 law).
        PUBLIC  @Op32_1970$qnv, @Op32_197c$qnv, @Op32_1988$qnv

        PUBLIC  @Op32_18c0$qnv, @Op32_18d1$qnv, @Op32_18f9$qnv, @Op32_1920$qnv, @Op32_1960$qnv

@Op32_18c0$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                                ; 0x18c0
        DD     FAR PTR @Op32_1920$qnv                                                        ; 0x18c6 st3@ (32,0x1920) EMITTED
        DB 053h, 06ch, 06fh, 074h, 020h, 02ah, 000h                                          ; 0x18ca
@Op32_18d1$qnv:
        DB 004h, 000h, 010h, 020h, 00ah, 000h                                                ; 0x18d1
        DD     FAR PTR @Op32_18f9$qnv                                                        ; 0x18d7 st3@ (32,0x18f9) EMITTED
        DB 044h, 079h, 06eh, 052h, 065h, 066h, 041h, 072h, 072h, 061h, 079h, 03ch, 046h, 069h; 0x18db
        DB 06ch, 065h, 050h, 072h, 06fh, 078h, 079h, 03eh, 020h, 028h, 020h, 02ah, 029h, 05bh; 0x18e9
        DB 05dh, 000h                                                                        ; 0x18f7
@Op32_18f9$qnv:
        DB 000h, 000h, 000h, 004h, 00eh, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h     ; 0x18f9 | st3@ (8,0x20dd) park @0x18ff
        DB 000h, 044h, 079h, 06eh, 052h, 065h, 066h, 041h, 072h, 072h, 061h, 079h, 03ch, 046h; 0x1906
        DB 069h, 06ch, 065h, 050h, 072h, 06fh, 078h, 079h, 03eh, 05bh, 05dh, 000h           ; 0x1914
@Op32_1920$qnv:
        DB 00ch, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02ch, 000h, 038h, 000h; 0x1920
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 002h, 000h; 0x192e
        DB 002h, 000h                                                                        ; 0x193c
        DD     FAR PTR @Op32_183e$qnv                                                        ; 0x193e st3@ (32,0x183e) EMITTED
        DB 005h, 000h, 03ch, 000h, 053h, 06ch, 06fh, 074h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x1942 | st3@ (4,0x2c69) park @0x194c
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1950
        DB 000h, 000h                                                                        ; 0x195e | st3@ (33,0x0039) park @0x1968
@Op32_1960$qnv:
        DD     FAR PTR @Op6_1b9f$qnv                                                         ; 0x1960 st3@ (6,0x1b9f) EMITTED
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h            ; 0x1964 | st3@ (33,0x0106) park @0x196c; st3@ (33,0x0039) park @0x1968
@Op32_1970$qnv  LABEL   BYTE
        DD     FAR PTR @Op6_1b47$qnv                                                         ; 0x1970 st3@ (6,0x1b47) EMITTED
        DB 000h, 000h, 000h, 000h                                                            ; 0x1974
        DD     FAR PTR @Op32_1a09$qnv                                                        ; 0x1978 st3@ (32,0x1a09) EMITTED
@Op32_197c$qnv  LABEL   BYTE
        DD     FAR PTR @Op32_1920$qnv                                                        ; 0x197c st3@ (32,0x1920) EMITTED
        DB 000h, 000h, 000h, 000h                                                            ; 0x1980
        DD     FAR PTR @Op32_183e$qnv                                                        ; 0x1984 st3@ (32,0x183e) EMITTED
@Op32_1988$qnv  LABEL   BYTE
        DD     FAR PTR @Op6_198d$qnv                                                         ; 0x1988 st3@ (6,0x198d) EMITTED
        DB 000h, 000h, 000h, 000h                                                            ; 0x198c
        DD     FAR PTR @Op32_02f0$qnv                                                        ; 0x1990 st3@ (32,0x2f0) EMITTED
        DD     FAR PTR @Op19_162a$qnv                                                        ; 0x1994 st3@ (19,0x162a) EMITTED
        DD     FAR PTR @Op19_167c$qnv                                                        ; 0x1998 st3@ (19,0x167c) EMITTED
        DD     FAR PTR @Op19_1777$qnv                                                        ; 0x199c st3@ (19,0x1777) EMITTED
        DD     FAR PTR @Op19_1795$qnv                                                        ; 0x19a0 st3@ (19,0x1795) EMITTED
        DD     FAR PTR @Op32_0be7$qnv                                                        ; 0x19a4 st3@ (32,0xbe7) EMITTED
        DD     FAR PTR @Op32_044d$qnv                                                        ; 0x19a8 st3@ (32,0x44d) EMITTED
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x19ac | st2@ (57,0x2200) park @0x19ad
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x19b8 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x19bd
        DD     FAR PTR @Op32_18d1$qnv                                                        ; 0x19c1 st3@ (32,0x18d1) EMITTED
        DB 0c7h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x19c5
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x19d3
        DB 004h, 000h, 0c1h, 019h                                                            ; 0x19e1
        DD     FAR PTR @Op32_18d1$qnv                                                        ; 0x19e5 st3@ (32,0x18d1) EMITTED
        DB 0cfh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x19e9
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x19f7
        DB 0ffh, 0ffh, 0e5h, 019h                                                            ; 0x1a05

SEG32C  ENDS
        END
