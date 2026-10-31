; O18_0CC5.ASM - MAIN16.DLL ord-18 cell [0x0cc5,0x0f01) (572 B of 7962; seg 18 gid 0x1088, run [0x0cc5,0x0d70) + fn [0x0d70,0x0e06) + run [0x0e06,0x0e42) + fn [0x0e42,0x0ec5) + run [0x0ec5,0x0f01)).
; Segment md5 e4133980c8da009cce8bf5fd64226851. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 40: st2 x4, st3 x27, st5 x9; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG18C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG18C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0cc5 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=0, data=1, record-demand asserted):
;   @Op18_0ce1$qnv@0x0ce1


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op18_08fe$qnv:FAR
        EXTRN   @Op18_0957$qnv:FAR
        EXTRN   @Op18_0a08$qnv:FAR
        EXTRN   @Op18_0ae8$qnv:FAR
        EXTRN   @Op7_03ae$qnv:FAR

SEG18C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG18C

        PUBLIC  @Op18_0ce1$qnv

; MINTS TQ2Ledger16 (readout 027): @Op18_0cc5$qnv - additive home at
; the standing row start (zero image bytes).
        PUBLIC  @Op18_0cc5$qnv
@Op18_0cc5$qnv:
        DD     FAR PTR @Op18_0ce1$qnv                                                        ; 0x0cc5 st3@ (18,0xce1) EMITTED
        DB 000h, 000h, 000h, 000h                                                            ; 0x0cc9
        DD     FAR PTR @Op18_08fe$qnv                                                        ; 0x0ccd st3@ (18,0x8fe) EMITTED
        DD     FAR PTR @Op18_0957$qnv                                                        ; 0x0cd1 st3@ (18,0x957) EMITTED
        DD     FAR PTR @Op18_0a08$qnv                                                        ; 0x0cd5 st3@ (18,0xa08) EMITTED
        DD     FAR PTR @Op7_03ae$qnv                                                         ; 0x0cd9 st3@ (7,0x3ae) EMITTED
        DD     FAR PTR @Op18_0ae8$qnv                                                        ; 0x0cdd st3@ (18,0xae8) EMITTED
@Op18_0ce1$qnv:
        DB 0e9h, 007h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 032h, 000h, 03eh, 000h; 0x0ce1
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h; 0x0cef
        DB 003h, 000h                                                                        ; 0x0cfd
        DD     FAR PTR @Op18_08fe$qnv                                                        ; 0x0cff st3@ (18,0x8fe) EMITTED
        DB 005h, 000h, 042h, 000h, 049h, 064h, 065h, 061h, 044h, 069h, 061h, 06ch, 06fh, 067h; 0x0d03
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h; 0x0d11 | st3@ (4,0x29a5) park @0x0d13
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h; 0x0d1f | st3@ (4,0x2908) park @0x0d28
        DB 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h; 0x0d2d | st3@ (4,0x294a) park @0x0d36
        DB 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h; 0x0d3b | st3@ (4,0x294a) park @0x0d44
        DB 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h; 0x0d49
        DB 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h; 0x0d57 | st5@ (18,0x0d28) park @0x0d5e
        DB 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh; 0x0d65 | st5@ (18,0x0d36) park @0x0d66; st2@ (57,0x0f3e) park @0x0d71; st5@ (18,0x0d44) park @0x0d6e
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                        ; 0x0d73
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0d7d st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0d82 | st5@ (18,0x0d52) park @0x0d86; st2@ (18,0x0d28) park @0x0d83
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0d88 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x0d8d
        DB 0eeh, 050h                                                                        ; 0x0d9b
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0d9d st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x0da2
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x0db0
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x0db5 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0dba
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0dc5 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x0dca
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x0dd8
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0de1 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0de6
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0df4
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0e02 | st3@ (4,0x2908) park @0x0e06
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0e10 | st3@ (4,0x294a) park @0x0e10
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0e1e | st3@ (4,0x294a) park @0x0e1e
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0e2c | st5@ (18,0x0e06) park @0x0e38
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x0e3a | st2@ (57,0x0f3e) park @0x0e43; st5@ (18,0x0e1e) park @0x0e40
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x0e48 | st2@ (18,0x0d28) park @0x0e55
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0e4f st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x0e54 | st5@ (18,0x0e2c) park @0x0e58; st2@ (18,0x0d28) park @0x0e55
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x0e5a st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x0e5f
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x0e6d
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0e75 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x0e7a
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x0e88
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x0e96
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0ea0 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0ea5
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0eb3
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x0ec1 | st3@ (4,0x2908) park @0x0ec5
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0ecf | st3@ (4,0x294a) park @0x0ecf
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0edd | st3@ (4,0x294a) park @0x0edd
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0eeb | st5@ (18,0x0ec5) park @0x0ef7
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh                                    ; 0x0ef9 | st5@ (18,0x0edd) park @0x0eff

SEG18C  ENDS
        END
