; O13_0DD0.ASM - MAIN16.DLL ord-13 cell [0x0dd0,0x1015) (581 B of 7355; seg 13 gid 0x1060, fn [0x0dd0,0x0e29) + run [0x0e29,0x0ec0) + fn [0x0ec0,0x0f56) + run [0x0f56,0x0f92) + fn [0x0f92,0x1015)).
; Segment md5 60b82c4f479b3c06838d8dfae787a4b1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 36: st2 x5, st2+add x1, st3 x23, st5 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG13C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG13C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0dd0 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=1, data=1, record-demand asserted):
;   @Op13_0dd0$qnv@0x0dd0, @Op13_0e35$qnv@0x0e35


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op22_0a80$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG13C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG13C

        PUBLIC  @Op13_0dd0$qnv, @Op13_0e35$qnv

@Op13_0dd0$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0dd0 | st2@ (57,0x07b6) park @0x0dd1
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ddc st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0de1
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0def | st2@ (13,0x0e29) park @0x0df9
        DB 007h, 031h, 00eh, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0dfd
        CALL   FAR PTR @Op22_0a80$qnv                                                        ; 0x0e08 st3@ (22,0xa80) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x0e0d
        DB 006h                                                                              ; 0x0e1b
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x0e1c st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x0e21
; MINTS TQ2Ledger16 (readout 027): @Op13_0e29$qnv - additive home at
; the standing row start (zero image bytes).
        PUBLIC  @Op13_0e29$qnv
@Op13_0e29$qnv:
        DD     FAR PTR @Op13_0e35$qnv                                                       ; 0x0e29 st3@ (13,0xe35) EMITTED
        DB 000h, 000h, 000h, 000h                                                           ; 0x0e2d
        DD     FAR PTR @Op13_0dd0$qnv                                                       ; 0x0e31 st3@ (13,0xdd0) EMITTED
@Op13_0e35$qnv:
        DB 008h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 02eh, 000h, 03ah, 000h; 0x0e35
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h; 0x0e43
        DB 003h, 000h                                                                       ; 0x0e51
        DD     FAR PTR @Op13_0dd0$qnv                                                       ; 0x0e53 st3@ (13,0xdd0) EMITTED
        DB 005h, 000h, 03eh, 000h, 041h, 06dh, 062h, 069h, 065h, 06eh, 074h, 000h, 0ffh, 0ffh; 0x0e57 | st3@ (4,0x2c21) park @0x0e63
        DB 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0e65
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h; 0x0e73 | st3@ (4,0x2908) park @0x0e78
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h; 0x0e81 | st3@ (4,0x294a) park @0x0e86
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h; 0x0e8f | st3@ (4,0x294a) park @0x0e94
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h; 0x0e9d
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh; 0x0eab | st5@ (13,0x0e78) park @0x0eae; st5@ (13,0x0e86) park @0x0eb6
        DB 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x0eb9 | st2@ (57,0x07b6) park @0x0ec1; st5@ (13,0x0e94) park @0x0ebe
        DB 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                               ; 0x0ec7 | st2@ (13,0x0e78) park @0x0ed3
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ecd st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0ed2 | st5@ (13,0x0ea2) park @0x0ed6; st2@ (13,0x0e78) park @0x0ed3
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0ed8 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x0edd
        DB 0eeh, 050h                                                                        ; 0x0eeb
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0eed st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x0ef2
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x0f00
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x0f05 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0f0a
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0f15 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x0f1a
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x0f28
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0f31 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0f36
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0f44
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0f52 | st3@ (4,0x2908) park @0x0f56
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0f60 | st3@ (4,0x294a) park @0x0f60
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0f6e | st3@ (4,0x294a) park @0x0f6e
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0f7c | st5@ (13,0x0f56) park @0x0f88
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0f8a | st2@ (57,0x07b6) park @0x0f93; st5@ (13,0x0f6e) park @0x0f90
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x0f98 | st2@ (13,0x0e78) park @0x0fa5
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f9f st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0fa4 | st5@ (13,0x0f7c) park @0x0fa8; st2@ (13,0x0e78) park @0x0fa5
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0faa st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x0faf
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x0fbd
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0fc5 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x0fca
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x0fd8
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x0fe6
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0ff0 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0ff5
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x1003
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x1011

SEG13C  ENDS
        END
