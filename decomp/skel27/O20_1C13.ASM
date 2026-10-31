; O20_1C13.ASM - MAIN16.DLL ord-20 cell [0x1c13,0x1ed5) (706 B of 7893; seg 20 gid 0x1098, the 706-B tail run [0x1c13,0x1ed5)).
; Segment md5 2572cb20e4eecb9a41a88fbb48292181. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 30: st3 x30; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG20C block in
; S27CUT-A.RSP as the wave-W3B group AFTER the wave-W3A group (uniform cost-rank
; order; both after the W2 groups - all between the wave-W1B block at O54_0EA8.OBJ+
; and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG20C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1c13 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3b, org run 20261024-0109, lane WaveW3b.
; MINTS 004-recw3b (fn=0, data=16, record-demand asserted):
;   @Op20_1c13$qnv@0x1c13, @Op20_1c2b$qnv@0x1c2b, @Op20_1c45$qnv@0x1c45
;   @Op20_1c5a$qnv@0x1c5a, @Op20_1c6b$qnv@0x1c6b, @Op20_1c80$qnv@0x1c80
;   @Op20_1c96$qnv@0x1c96, @Op20_1ca8$qnv@0x1ca8, @Op20_1cba$qnv@0x1cba
;   @Op20_1cd0$qnv@0x1cd0, @Op20_1ce5$qnv@0x1ce5, @Op20_1d19$qnv@0x1d19
;   @Op20_1d91$qnv@0x1d91, @Op20_1deb$qnv@0x1deb, @Op20_1e39$qnv@0x1e39
;   @Op20_1e91$qnv@0x1e91


        .286

        EXTRN   @Op7_185e$qnv:FAR
        EXTRN   @Op14_09de$qnv:FAR
        EXTRN   @Op2_1d1a$qnv:FAR
        EXTRN   @Op41_0039$qnv:FAR
        EXTRN   @Op41_0591$qnv:FAR
        EXTRN   @Op41_0ab5$qnv:FAR
        EXTRN   @Op6_17b5$qnv:FAR
        EXTRN   @Op6_182a$qnv:FAR
        EXTRN   @Op6_189f$qnv:FAR
        EXTRN   @Op6_1a2b$qnv:FAR
        EXTRN   @Op7_0fb1$qnv:FAR

SEG20C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG20C

        PUBLIC  @Op20_1c13$qnv, @Op20_1c2b$qnv, @Op20_1c45$qnv, @Op20_1c5a$qnv
        PUBLIC  @Op20_1c6b$qnv, @Op20_1c80$qnv, @Op20_1c96$qnv, @Op20_1ca8$qnv
        PUBLIC  @Op20_1cba$qnv, @Op20_1cd0$qnv, @Op20_1ce5$qnv, @Op20_1d19$qnv
        PUBLIC  @Op20_1d91$qnv, @Op20_1deb$qnv, @Op20_1e39$qnv, @Op20_1e91$qnv

@Op20_1c13$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                                ; 0x1c13
        DD     FAR PTR @Op14_09de$qnv                                                        ; 0x1c19 st3@ (14,0x9de) EMITTED
        DB 041h, 06ch, 065h, 072h, 074h, 044h, 069h, 061h, 06ch, 06fh, 067h, 020h, 02ah, 000h; 0x1c1d
@Op20_1c2b$qnv:
        DB 004h, 000h, 090h, 020h                                                            ; 0x1c2b
        DB 00ah, 000h ; 0x1c2f
        DD     FAR PTR @Op7_185e$qnv ; 0x1c31 st3@ (7,0x185e) EMITTED
        DB 043h, 06fh, 06eh, 066h, 069h, 072h, 06dh, 044h ; 0x1c35
        DB 069h, 061h, 06ch, 06fh, 067h, 020h, 02ah, 000h                                    ; 0x1c3d
@Op20_1c45$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                                ; 0x1c45
        DD     FAR PTR @Op6_1a2b$qnv                                                         ; 0x1c4b st3@ (6,0x1a2b) EMITTED
        DB 044h, 06fh, 063h, 075h, 06dh, 065h, 06eh, 074h, 020h, 02ah, 000h                  ; 0x1c4f
@Op20_1c5a$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h                                                ; 0x1c5a
        DD     FAR PTR @Op20_1d19$qnv                                                        ; 0x1c60 st3@ (20,0x1d19) EMITTED
        DB 053h, 068h, 06fh, 077h, 020h, 02ah, 000h                                          ; 0x1c64
@Op20_1c6b$qnv:
        DB 004h, 000h, 0a0h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h                        ; 0x1c6b | st3@ (8,0x19d1) park @0x1c71
        DB 058h, 050h, 061h, 072h, 073h, 065h, 049h, 06eh, 020h, 026h, 000h                  ; 0x1c75
@Op20_1c80$qnv:
        DB 004h, 000h, 0a0h                                                                  ; 0x1c80
        DB 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 058h, 050h, 061h, 072h, 073h, 065h, 04fh ; 0x1c83 | st3@ (8,0x1bbf) park @0x1c86
        DB 075h, 074h, 020h, 026h, 000h                                                      ; 0x1c91
@Op20_1c96$qnv:
        DB 004h, 000h, 0a0h, 020h, 00ah, 000h                                                ; 0x1c96
        DD     FAR PTR @Op6_17b5$qnv                                                         ; 0x1c9c st3@ (6,0x17b5) EMITTED
        DB 058h, 04ch, 06fh, 061h, 064h, 020h, 026h, 000h                                    ; 0x1ca0
@Op20_1ca8$qnv:
        DB 004h, 000h, 0a0h, 020h, 00ah, 000h                                                ; 0x1ca8
        DD     FAR PTR @Op6_182a$qnv                                                         ; 0x1cae st3@ (6,0x182a) EMITTED
        DB 058h, 053h, 061h, 076h, 065h, 020h, 026h, 000h                                    ; 0x1cb2
@Op20_1cba$qnv:
        DB 004h, 000h, 0a0h, 020h, 00ah, 000h                                                ; 0x1cba
        DD     FAR PTR @Op20_1ce5$qnv                                                        ; 0x1cc0 st3@ (20,0x1ce5) EMITTED
        DB 058h, 04ch, 06fh, 063h, 06bh, 046h, 061h, 069h, 06ch, 020h, 026h, 000h            ; 0x1cc4
@Op20_1cd0$qnv:
        DB 004h, 000h, 0a0h, 020h, 00ah, 000h                                                ; 0x1cd0
        DD     FAR PTR @Op7_0fb1$qnv                                                         ; 0x1cd6 st3@ (7,0xfb1) EMITTED
        DB 058h, 04ch, 06fh, 061h, 064h, 052h, 065h, 073h, 020h, 026h, 000h                  ; 0x1cda
@Op20_1ce5$qnv:
        DB 003h, 000h, 003h, 000h, 01ah, 000h, 0ffh, 0ffh, 005h, 000h, 024h, 000h, 030h, 000h; 0x1ce5
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 058h, 04ch; 0x1cf3
        DB 06fh, 063h, 06bh, 046h, 061h, 069h, 06ch, 000h                                    ; 0x1d01
        DD     FAR PTR @Op6_189f$qnv                                                         ; 0x1d09 st3@ (6,0x189f) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h            ; 0x1d0d
@Op20_1d19$qnv:
        DB 0bdh, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02ch, 000h, 040h, 000h; 0x1d19
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 026h, 000h; 0x1d27
        DB 026h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 044h, 000h, 053h, 068h, 06fh, 077h; 0x1d35 | st3@ (40,0x07bf) park @0x1d37
        DB 000h, 000h                                                                        ; 0x1d43
        DD     FAR PTR @Op2_1d1a$qnv                                                         ; 0x1d45 st3@ (2,0x1d1a) EMITTED
        DB 000h, 000h, 003h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 001h, 000h, 000h, 000h; 0x1d49 | st3@ (4,0x2c69) park @0x1d4d
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 008h, 000h            ; 0x1d57 | st3@ (8,0x2197) park @0x1d5d
        DD     FAR PTR @Op20_1d91$qnv                                                        ; 0x1d63 st3@ (20,0x1d91) EMITTED
        DB 018h, 000h, 0ffh, 0ffh, 000h, 000h, 038h, 000h                                    ; 0x1d67 | st3@ (8,0x2197) park @0x1d69
        DD     FAR PTR @Op20_1deb$qnv                                                        ; 0x1d6f st3@ (20,0x1deb) EMITTED
        DB 050h, 000h                                                                        ; 0x1d73
        DD     FAR PTR @Op20_1e39$qnv                                                        ; 0x1d75 st3@ (20,0x1e39) EMITTED
        DB 06eh, 000h                                                                        ; 0x1d79
        DD     FAR PTR @Op20_1e91$qnv                                                        ; 0x1d7b st3@ (20,0x1e91) EMITTED
        DB 096h, 000h                                                                        ; 0x1d7f
        DD     FAR PTR @Op20_1e91$qnv                                                        ; 0x1d81 st3@ (20,0x1e91) EMITTED
        DB 0a2h, 000h                                                                        ; 0x1d85
        DD     FAR PTR @Op20_1e91$qnv                                                        ; 0x1d87 st3@ (20,0x1e91) EMITTED
        DB 0aeh, 000h, 000h, 000h, 000h, 000h                                                ; 0x1d8b
@Op20_1d91$qnv:
        DB 010h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 046h, 000h, 052h, 000h; 0x1d91
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 006h, 000h; 0x1d9f
        DB 006h, 000h                                                                        ; 0x1dad
        DD     FAR PTR @Op41_0039$qnv                                                        ; 0x1daf st3@ (41,0x39) EMITTED
        DB 005h, 000h, 056h, 000h, 044h, 079h, 06eh, 052h, 065h, 066h, 041h, 072h, 072h, 061h; 0x1db3
        DB 079h, 03ch, 04dh, 061h, 069h, 06eh, 074h, 065h, 06eh, 061h, 06eh, 063h, 065h, 052h; 0x1dc1
        DB 065h, 063h, 06fh, 072h, 064h, 03eh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h; 0x1dcf | st3@ (4,0x2d35) park @0x1dd7
        DB 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1ddd
@Op20_1deb$qnv:
        DB 010h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 03ah, 000h, 046h, 000h; 0x1deb
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 006h, 000h; 0x1df9
        DB 006h, 000h                                                                        ; 0x1e07
        DD     FAR PTR @Op41_0591$qnv                                                        ; 0x1e09 st3@ (41,0x591) EMITTED
        DB 005h, 000h, 04ah, 000h, 044h, 079h, 06eh, 052h, 065h, 066h, 041h, 072h, 072h, 061h; 0x1e0d
        DB 079h, 03ch, 043h, 068h, 075h, 06eh, 06bh, 03eh, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x1e1b | st3@ (4,0x2d35) park @0x1e25
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1e29
        DB 000h, 000h                                                                        ; 0x1e37
@Op20_1e39$qnv:
        DB 010h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 044h, 000h, 050h, 000h; 0x1e39
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 006h, 000h; 0x1e47
        DB 006h, 000h                                                                        ; 0x1e55
        DD     FAR PTR @Op41_0ab5$qnv                                                        ; 0x1e57 st3@ (41,0xab5) EMITTED
        DB 005h, 000h, 054h, 000h, 044h, 079h, 06eh, 052h, 065h, 066h, 041h, 072h, 072h, 061h; 0x1e5b
        DB 079h, 03ch, 054h, 06fh, 06bh, 065h, 06eh, 049h, 06eh, 073h, 074h, 072h, 075h, 063h; 0x1e69
        DB 074h, 069h, 06fh, 06eh, 03eh, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h; 0x1e77 | st3@ (4,0x2d35) park @0x1e7d
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h            ; 0x1e85
@Op20_1e91$qnv:
        DB 00ch, 000h, 003h, 000h, 026h, 000h                                                ; 0x1e91
        DB 000h, 000h, 077h, 010h, 030h, 000h, 03ch, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1e97
        DB 000h, 000h, 000h, 000h, 000h, 000h, 002h, 000h, 002h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x1ea5 | st3@ (48,0x0a42) park @0x1eaf
        DB 005h, 000h, 040h, 000h, 053h, 065h, 06ch, 065h, 063h, 074h, 069h, 06fh, 06eh, 000h ; 0x1eb3
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1ec1 | st3@ (4,0x2c69) park @0x1ec1
        DB 000h, 000h, 000h, 000h, 000h, 000h              ; 0x1ecf

SEG20C  ENDS
        END
