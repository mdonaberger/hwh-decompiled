; O49_1919.ASM - MAIN16.DLL ord-49 cell [0x1919,0x1a9a) (385 B of 6810; seg 49 gid 0x1180, fn [0x1919,0x1947) + the 339-B tail run [0x1947,0x1a9a) - BYTE tail, segment total 6810 even).
; Segment md5 47b33d019e64e39dc07f58979fa3143f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 38: st2 x1, st2+add x4, st3 x32, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG49C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27B.ASM's SEG49C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1919 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=0, data=1, record-demand asserted):
;   @Op49_1a8e$qnv@0x1a8e


        .286

        EXTRN   @Op1_2c65$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op2_1793$qnv:FAR
        EXTRN   @Op2_17d2$qnv:FAR
        EXTRN   @Op2_17f2$qnv:FAR
        EXTRN   @Op2_18d8$qnv:FAR
        EXTRN   @Op2_18ed$qnv:FAR
        EXTRN   @Op2_1902$qnv:FAR
        EXTRN   @Op2_1919$qnv:FAR
        EXTRN   @Op2_1954$qnv:FAR
        EXTRN   @Op2_1b92$qnv:FAR
        EXTRN   @Op2_1d86$qnv:FAR
        EXTRN   @Op49_132a$qnv:FAR
        EXTRN   @Op49_13b6$qnv:FAR
        EXTRN   @Op49_150a$qnv:FAR
        EXTRN   @Op49_1751$qnv:FAR
        EXTRN   @Op49_183b$qnv:FAR
        EXTRN   @Op49_188f$qnv:FAR
        EXTRN   @Op54_0eeb$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   @Op9_0a26$qnv:FAR
        EXTRN   @Op9_0ab8$qnv:FAR
        EXTRN   @Op9_0c1a$qnv:FAR

SEG49C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG49C

        PUBLIC  @Op49_1a8e$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00eh, 000h      ; 0x1919 | st2@ (57,0x2e48) park @0x191a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1926 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 049h                              ; 0x192b
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x1934 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 0cbh; 0x1939
        DB 000h, 00eh, 0e8h, 0a5h, 0fdh, 066h, 098h, 066h, 050h, 06ah, 00eh, 0ffh, 076h, 008h; 0x1947
        DB 0ffh, 076h, 006h                                                                  ; 0x1955
        CALL   FAR PTR @Op9_0ab8$qnv                                                         ; 0x1958 st3@ (9,0xab8) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x195d | st2@ (49,0x1a26) park @0x1967
        DB 007h, 02eh, 01ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h; 0x196b | st2@ (49,0x1a26) park @0x1975
        DB 047h, 018h, 08ah, 01ah, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 008h, 066h, 089h; 0x1979
        DB 046h, 0f2h, 016h, 08dh, 046h, 0f6h, 050h, 016h, 08dh, 046h, 0f8h, 050h, 016h, 08dh; 0x1987
        DB 046h, 0fah, 050h, 01eh, 068h, 080h, 02eh, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h      ; 0x1995
        CALL   FAR PTR @Op1_2c65$qnv                                                         ; 0x19a2 st3@ (1,0x2c65) EMITTED
        DB 083h, 0c4h, 014h, 089h, 046h, 0fch, 083h, 07eh, 0fch, 003h, 074h, 032h, 066h, 06ah; 0x19a7
        DB 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h; 0x19b5 | st5@ (8,0x1a05) park @0x19c0; st2@ (8,0x1a05) park @0x19bd
        DB 06ah, 000h, 016h, 08dh, 046h, 0f0h, 050h                                          ; 0x19c3
        CALL   FAR PTR @Op54_0eeb$qnv                                                        ; 0x19ca st3@ (54,0xeeb) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 046h, 0f0h, 016h, 050h, 068h, 000h, 000h, 068h, 0d1h, 019h; 0x19cf | st2@ (8,0x19d1) park @0x19d8
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x19dd st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 0c4h, 05eh, 006h, 006h, 053h, 083h, 07eh, 0f6h, 001h, 075h, 005h; 0x19e2
        DB 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 05bh, 007h, 026h, 088h, 047h, 048h, 0ffh; 0x19f0
        DB 076h, 0f8h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h; 0x19fe | st3@ (12,0x0641) park @0x1a01
        DB 089h, 057h, 046h, 026h, 089h, 047h, 044h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh; 0x1a0c
        DB 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh           ; 0x1a1a | st3@ (8,0x1d71) park @0x1a26
; MINTS TQ5B (readout 028): @Op49_1a26$qnv @0x1a26 (true-split home;
; zero image bytes - the tail word stays DB-verbatim).
        PUBLIC  @Op49_1a26$qnv
@Op49_1a26$qnv  LABEL   BYTE
        DB 0ffh, 0ffh                                                                       ; 0x1a26 (split tail)
        DB 000h, 000h, 000h, 000h, 000h, 000h                                                ; 0x1a28
        DD     FAR PTR @Op49_132a$qnv                                                        ; 0x1a2e st3@ (49,0x132a) EMITTED
        DD     FAR PTR @Op2_1d86$qnv                                                         ; 0x1a32 st3@ (2,0x1d86) EMITTED
        DB 0ffh, 0ffh, 000h, 000h                                                            ; 0x1a36 | st3@ (51,0x1e72) park @0x1a36
        DD     FAR PTR @Op2_17d2$qnv                                                         ; 0x1a3a st3@ (2,0x17d2) EMITTED
        DD     FAR PTR @Op2_1793$qnv                                                         ; 0x1a3e st3@ (2,0x1793) EMITTED
        DD     FAR PTR @Op2_17f2$qnv                                                         ; 0x1a42 st3@ (2,0x17f2) EMITTED
        DD     FAR PTR @Op2_18d8$qnv                                                         ; 0x1a46 st3@ (2,0x18d8) EMITTED
        DD     FAR PTR @Op2_18ed$qnv                                                         ; 0x1a4a st3@ (2,0x18ed) EMITTED
        DD     FAR PTR @Op2_1902$qnv                                                         ; 0x1a4e st3@ (2,0x1902) EMITTED
        DD     FAR PTR @Op2_1919$qnv                                                         ; 0x1a52 st3@ (2,0x1919) EMITTED
        DD     FAR PTR @Op2_1954$qnv                                                         ; 0x1a56 st3@ (2,0x1954) EMITTED
        DD     FAR PTR @Op49_13b6$qnv                                                        ; 0x1a5a st3@ (49,0x13b6) EMITTED
        DD     FAR PTR @Op2_1b92$qnv                                                         ; 0x1a5e st3@ (2,0x1b92) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h                                    ; 0x1a62 | st3@ (51,0x1784) park @0x1a66; st3@ (21,0x19ce) park @0x1a62
        DD     FAR PTR @Op49_188f$qnv                                                        ; 0x1a6a st3@ (49,0x188f) EMITTED
        DD     FAR PTR @Op49_183b$qnv                                                        ; 0x1a6e st3@ (49,0x183b) EMITTED
        DB 0ffh, 0ffh, 000h, 000h                                                            ; 0x1a72 | st3@ (51,0x1849) park @0x1a72
        DD     FAR PTR @Op9_0a26$qnv                                                         ; 0x1a76 st3@ (9,0xa26) EMITTED
        DD     FAR PTR @Op9_0c1a$qnv                                                         ; 0x1a7a st3@ (9,0xc1a) EMITTED
        DD     FAR PTR @Op49_1751$qnv                                                        ; 0x1a7e st3@ (49,0x1751) EMITTED
        DD     FAR PTR @Op49_150a$qnv                                                        ; 0x1a82 st3@ (49,0x150a) EMITTED
        DB 018h, 000h, 05ch, 000h                                                            ; 0x1a86
        DD     FAR PTR @Op49_1a8e$qnv                                                        ; 0x1a8a st3@ (49,0x1a8e) EMITTED
@Op49_1a8e$qnv:
        DB 08bh, 0dch, 036h, 083h, 047h                                                      ; 0x1a8e
        DB 004h, 0e8h, 0eah, 0ffh, 0ffh, 000h, 000h        ; 0x1a93 | st3@ (49,0x132a) park @0x1a96

SEG49C  ENDS
        END
