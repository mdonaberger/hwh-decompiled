; O13_1015.ASM - MAIN16.DLL ord-13 cell [0x1015,0x1259) (580 B of 7355; seg 13 gid 0x1060, run [0x1015,0x1051) + the 8-fn chain [0x1051..0x1259) (1051/10d4/112c/1185/11c9/11de/11f9/1225)).
; Segment md5 60b82c4f479b3c06838d8dfae787a4b1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 36: st2 x9, st2+add x2, st3 x22, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG13C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG13C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1015 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=5, data=0, record-demand asserted):
;   @Op13_10d4$qnv@0x10d4, @Op13_112c$qnv@0x112c, @Op13_1185$qnv@0x1185
;   @Op13_11c9$qnv@0x11c9, @Op13_11de$qnv@0x11de


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op24_0727$qnv:FAR
        EXTRN   @Op24_07a5$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op7_0ca8$qnv:FAR
        EXTRN   @Op7_0d36$qnv:FAR
        EXTRN   @Op7_0da3$qnv:FAR
        EXTRN   @Op7_0dcf$qnv:FAR

SEG13C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG13C

        PUBLIC  @Op13_10d4$qnv, @Op13_112c$qnv, @Op13_1185$qnv, @Op13_11c9$qnv
        PUBLIC  @Op13_11de$qnv

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x1015 | st3@ (4,0x294a) park @0x101f; st3@ (4,0x2908) park @0x1015
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x1023 | st3@ (4,0x294a) park @0x102d
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1031
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x103f | st5@ (13,0x1015) park @0x1047
        DB 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x104d | st2@ (57,0x07b6) park @0x1052; st5@ (13,0x102d) park @0x104f
        DB 0b8h, 02eh, 000h                                                                  ; 0x105b | st5@ (13,0x103b) park @0x1067; st2@ (13,0x0e78) park @0x1064
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x105e st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1063 | st5@ (13,0x103b) park @0x1067; st2@ (13,0x0e78) park @0x1064
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1069 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x106e
        DB 0eeh, 050h                                                                        ; 0x107c
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x107e st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x1083
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x1091
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x109f
        DB 0eeh, 050h                                                                        ; 0x10ad
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x10af st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x10b4
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x10c2
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x10d0
@Op13_10d4$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x10d4 | st2@ (57,0x07b6) park @0x10d5
        DB 033h, 0c0h                                                                        ; 0x10de
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x10e0 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 022h                              ; 0x10e5
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x10ee st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 01ch, 0ffh; 0x10f3
        DB 076h, 008h, 0ffh, 076h, 006h                                                     ; 0x1101
        CALL   FAR PTR @Op7_0ca8$qnv                                                        ; 0x1106 st3@ (7,0xca8) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x110b | st2@ (13,0x1378) park @0x1115
        DB 007h, 080h, 013h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h; 0x1119
        DB 006h, 01fh, 05dh, 04dh, 0cbh                                                     ; 0x1127
@Op13_112c$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x112c | st2@ (57,0x07b6) park @0x112d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1138 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x113d
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x114b | st2@ (13,0x1378) park @0x1155
        DB 007h, 080h, 013h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                 ; 0x1159
        CALL   FAR PTR @Op7_0d36$qnv                                                        ; 0x1164 st3@ (7,0xd36) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x1169
        DB 006h                                                                             ; 0x1177
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x1178 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x117d
@Op13_1185$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x1185 | st2@ (57,0x07b6) park @0x1186
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x118b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1191 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 089h, 077h, 008h, 06ah, 000h, 066h; 0x1196
        DB 0ffh, 076h, 00ch, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                       ; 0x11a4
        CALL   FAR PTR @Op7_0dcf$qnv                                                        ; 0x11ae st3@ (7,0xdcf) EMITTED
        DB 083h, 0c4h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h                             ; 0x11b3
        CALL   FAR PTR @Op7_0da3$qnv                                                        ; 0x11bc st3@ (7,0xda3) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x11c1
@Op13_11c9$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h                                                     ; 0x11c9 | st2@ (57,0x07b6) park @0x11ca
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                          ; 0x11ce
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x11d5 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x11da
@Op13_11de$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x11de | st2@ (57,0x07b6) park @0x11df
        DB 033h, 0c0h                                                                        ; 0x11e8
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x11ea st3@ (1,0x4106) EMITTED
        DB 0bah, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h; 0x11ef | st2@ (57,0x07b6) park @0x11fa
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                    ; 0x11fd
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1205 st3@ (1,0x4106) EMITTED
        DB 06ah, 000h, 06ah, 001h, 0ffh, 076h, 006h, 0ffh, 036h, 046h, 04fh, 0ffh, 036h, 044h; 0x120a
        DB 04fh                                                                              ; 0x1218
        CALL   FAR PTR @Op24_07a5$qnv                                                        ; 0x1219 st3@ (24,0x7a5) EMITTED
        DB 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x121e | st2@ (57,0x07b6) park @0x1226
        DB 01eh, 08eh, 0d8h, 0b8h, 002h, 000h                                                ; 0x122c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1232 st3@ (1,0x4106) EMITTED
        DB 066h, 06ah, 000h, 06ah, 001h, 0ffh, 036h, 046h, 04fh, 0ffh, 036h, 044h, 04fh      ; 0x1237
        CALL   FAR PTR @Op24_0727$qnv                                                        ; 0x1244 st3@ (24,0x727) EMITTED
        DB 083h, 0c4h, 00ah, 089h, 046h, 0fch, 08bh, 046h, 0fch, 08dh, 066h, 0feh, 01fh, 05dh; 0x1249
        DB 04dh, 0cbh                                                                        ; 0x1257

SEG13C  ENDS
        END
