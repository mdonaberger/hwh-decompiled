; O13_0940.ASM - MAIN16.DLL ord-13 cell [0x0940,0x0b87) (583 B of 7355; seg 13 gid 0x1060, fn [0x0940,0x09a8) + run [0x09a8,0x09cc) + fn [0x09cc,0x0a93) + run [0x0a93,0x0adb) + fn [0x0adb,0x0b87)).
; Segment md5 60b82c4f479b3c06838d8dfae787a4b1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 30: st2 x5, st2+add x2, st3 x17, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG13C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG13C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0940 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=3, data=0, record-demand asserted):
;   @Op13_0940$qnv@0x0940, @Op13_09cc$qnv@0x09cc, @Op13_0adb$qnv@0x0adb


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   _sprintf:FAR
        EXTRN   @Op13_0c84$qnv:FAR
        EXTRN   @Op28_100c$qnv:FAR
        EXTRN   @Op28_1074$qnv:FAR

SEG13C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG13C

        PUBLIC  @Op13_0940$qnv, @Op13_09cc$qnv, @Op13_0adb$qnv

@Op13_0940$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0940 | st2@ (57,0x0794) park @0x0941
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x094c st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0951
        DB 000h, 074h, 041h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x095f | st2@ (13,0x0ce5) park @0x0969
        DB 007h, 0edh, 00ch, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h; 0x096d | st2@ (13,0x0ce5) park @0x0977
        DB 047h, 018h, 04dh, 00dh, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h           ; 0x097b
        CALL   FAR PTR @Op28_100c$qnv                                                       ; 0x0987 st3@ (28,0x100c) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x098c
        DB 006h                                                                             ; 0x099a
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x099b st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x09a0
        DD     FAR PTR @Op13_0c84$qnv                                                       ; 0x09a8 st3@ (13,0xc84) EMITTED
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x09ac
        DB 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x09ba
        DB 000h, 000h, 0ffh, 0ffh                                                           ; 0x09c8 | st5@ (13,0x09a8) park @0x09ca; st2@ (57,0x0794) park @0x09cd
@Op13_09cc$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 026h           ; 0x09cc
        DB 000h                                                                              ; 0x09d8 | st5@ (13,0x09b6) park @0x09e2; st2@ (13,0x0662) park @0x09df
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x09d9 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x09de | st5@ (13,0x09b6) park @0x09e2; st2@ (13,0x0662) park @0x09df
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x09e4 st3@ (55,0x0) EMITTED
        DB 066h, 083h, 07eh, 00ah, 000h, 075h, 054h, 06ah, 04ah                              ; 0x09e9
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x09f2 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 032h, 0c7h; 0x09f7
        DB 046h, 0e8h, 00eh, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 044h, 0c4h, 05eh, 006h; 0x0a05
        DB 026h, 0ffh, 077h, 048h, 026h, 0ffh, 077h, 046h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah; 0x0a13
        DB 00eh, 0e8h, 099h, 0feh, 083h, 0c4h, 00ah, 066h, 036h, 083h, 02eh, 010h, 000h, 00dh; 0x0a21
        DB 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h; 0x0a2f
        DB 056h, 0dah, 089h, 046h, 0d8h, 0ebh, 008h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h; 0x0a3d
        DB 0d8h, 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h, 0ffh, 076h, 008h, 0ffh, 076h, 006h     ; 0x0a4b
        CALL   FAR PTR @Op28_1074$qnv                                                       ; 0x0a58 st3@ (28,0x1074) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 044h, 0c4h, 05eh, 0d8h, 026h; 0x0a5d
        DB 089h, 047h, 044h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 046h, 0c4h, 05eh, 0d8h; 0x0a6b
        DB 066h, 026h, 089h, 047h, 046h, 08bh, 056h, 0dah, 08bh, 046h, 0d8h, 08bh, 05eh, 0dch; 0x0a79
        DB 036h, 089h, 01eh, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh; 0x0a87 | st3@ (4,0x2908) park @0x0a93
        DB 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0a95 | st3@ (4,0x294a) park @0x0aa1
        DB 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0aa3 | st3@ (4,0x294a) park @0x0aaf
        DB 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0ab1
        DB 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h; 0x0abf | st5@ (13,0x0a93) park @0x0ac9
        DB 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh; 0x0acd | st5@ (13,0x0aa1) park @0x0ad1
@Op13_0adb$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x0adb | st2@ (57,0x0794) park @0x0adc; st5@ (13,0x0aaf) park @0x0ad9
        DB 0b8h, 0aeh, 000h                                                                  ; 0x0ae5 | st5@ (13,0x0abd) park @0x0af1; st2@ (13,0x0662) park @0x0aee
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ae8 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0aed | st5@ (13,0x0abd) park @0x0af1; st2@ (13,0x0662) park @0x0aee
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0af3 st3@ (55,0x0) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 044h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 046h; 0x0af8
        DB 026h, 0ffh, 077h, 004h, 06ah, 006h, 01eh, 068h, 094h, 007h, 016h, 08dh, 086h, 050h; 0x0b06
        DB 0ffh, 050h                                                                        ; 0x0b14
        CALL   FAR PTR _sprintf                                                              ; 0x0b16 st3@ (1,0x2bdf) EMITTED
        DB 083h, 0c4h, 00eh, 0c7h, 046h, 0dch, 006h, 000h, 016h, 08dh, 086h, 050h, 0ffh, 050h; 0x0b1b
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x0b29
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0b2e st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh; 0x0b33
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x0b41
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0b46 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x0b4b
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x0b59
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0b62 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0b67
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0b75
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x0b83

SEG13C  ENDS
        END
