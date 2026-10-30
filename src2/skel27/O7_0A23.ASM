; O7_0A23.ASM - MAIN16.DLL ord-7 cell [0x0a23,0x0be9) (454 B of 6316; seg 7 gid 0x1030, run [0x0a23,0x0a94) + fn [0x0a94,0x0b2a) + run [0x0b2a,0x0b66) + fn [0x0b66,0x0be9)).
; Segment md5 481e9c5ec6e1e05b08a1bfacbe2032eb. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 36: st2 x4, st3 x25, st5 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG07C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG07C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0a23 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op7_0876$qnv:FAR
        EXTRN   @Op7_08cf$qnv:FAR
        EXTRN   @Op7_08f2$qnv:FAR
        EXTRN   @Op7_0977$qnv:FAR
        EXTRN   @Op7_099a$qnv:FAR
        EXTRN   @Op7_09bb$qnv:FAR
        EXTRN   @Op7_09dc$qnv:FAR
        EXTRN   @Op7_09ff$qnv:FAR

SEG07C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG07C

; MINTS TQ2Ledger16 (readout 027): @Op7_0a23$qnv - additive home at
; the standing row start (zero image bytes).
        PUBLIC  @Op7_0a23$qnv
@Op7_0a23$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h                                   ; 0x0a23 | st3@ (4,0x2cf1) park @0x0a23
        DD     FAR PTR @Op7_0876$qnv                                                        ; 0x0a2b st3@ (7,0x876) EMITTED
        DD     FAR PTR @Op7_08cf$qnv                                                        ; 0x0a2f st3@ (7,0x8cf) EMITTED
        DD     FAR PTR @Op7_09ff$qnv                                                        ; 0x0a33 st3@ (7,0x9ff) EMITTED
        DD     FAR PTR @Op7_08f2$qnv                                                        ; 0x0a37 st3@ (7,0x8f2) EMITTED
        DD     FAR PTR @Op7_0977$qnv                                                        ; 0x0a3b st3@ (7,0x977) EMITTED
        DD     FAR PTR @Op7_099a$qnv                                                        ; 0x0a3f st3@ (7,0x99a) EMITTED
        DD     FAR PTR @Op7_09bb$qnv                                                        ; 0x0a43 st3@ (7,0x9bb) EMITTED
        DD     FAR PTR @Op7_09dc$qnv                                                        ; 0x0a47 st3@ (7,0x9dc) EMITTED
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h; 0x0a4b | st3@ (4,0x2908) park @0x0a4c
        DB 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0a59 | st3@ (4,0x294a) park @0x0a5a
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0a67 | st3@ (4,0x294a) park @0x0a68
        DB 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh; 0x0a75 | st5@ (7,0x0a4c) park @0x0a82
        DB 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h; 0x0a83 | st5@ (7,0x0a5a) park @0x0a8a
        DB 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h; 0x0a91 | st5@ (7,0x0a68) park @0x0a92; st2@ (57,0x04e4) park @0x0a95
        DB 02eh, 000h                                                                       ; 0x0a9f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0aa1 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0aa6 | st5@ (7,0x0a76) park @0x0aaa; st2@ (7,0x0a4c) park @0x0aa7
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0aac st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x0ab1
        DB 0eeh, 050h                                                                        ; 0x0abf
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0ac1 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x0ac6
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x0ad4
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x0ad9 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0ade
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0ae9 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x0aee
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x0afc
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0b05 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0b0a
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0b18
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0b26 | st3@ (4,0x2908) park @0x0b2a
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0b34 | st3@ (4,0x294a) park @0x0b34
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0b42 | st3@ (4,0x294a) park @0x0b42
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0b50 | st5@ (7,0x0b2a) park @0x0b5c
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0b5e | st5@ (7,0x0b42) park @0x0b64; st2@ (57,0x04e4) park @0x0b67
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x0b6c | st2@ (7,0x0a4c) park @0x0b79
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0b73 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0b78 | st5@ (7,0x0b50) park @0x0b7c; st2@ (7,0x0a4c) park @0x0b79
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0b7e st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x0b83
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x0b91
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0b99 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x0b9e
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x0bac
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x0bba
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0bc4 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0bc9
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0bd7
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0be5

SEG07C  ENDS
        END
