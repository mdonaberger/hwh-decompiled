; O9_0F8F.ASM - MAIN16.DLL ord-9 cell [0x0f8f,0x1218) (649 B of 6003; seg 9 gid 0x1040, fn [0x0f8f,0x10fc) + the 284-B run [0x10fc,0x1218)).
; Segment md5 87a46704aaf2d4d7178cd59102bf533e. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 30: st2 x1, st3 x26, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG09C block in
; S27CUT-A.RSP as the wave-W2C group AFTER the W2A/W2B groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG09C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0f8f ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2c, org run 20261023-2328, lane WaveW2c.
; MINTS 004-st3-mint (fn=1, data=0, record-demand asserted):
;   @Op9_0f8f$qnv@0x0f8f


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   _sprintf:FAR
        EXTRN   @Op18_1d63$qnv:FAR
        EXTRN   @Op18_1d8f$qnv:FAR
        EXTRN   @Op18_1e42$qnv:FAR
        EXTRN   @Op34_10a6$qnv:FAR
        EXTRN   @Op49_0f9c$qnv:FAR
        EXTRN   @Op49_0fc8$qnv:FAR
        EXTRN   @Op7_0461$qnv:FAR
        EXTRN   @Op7_04db$qnv:FAR
        EXTRN   @Op7_0520$qnv:FAR

SEG09C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG09C

        PUBLIC  @Op9_0f8f$qnv

@Op9_0f8f$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h     ; 0x0f8f | st2@ (57,0x054c) park @0x0f90
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f9c st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh, 09ah, 0ffh, 0ffh, 000h; 0x0fa1 | st3@ (40,0x0cad) park @0x0fac
        DB 000h, 083h, 0c4h, 004h, 089h, 056h, 0e6h, 089h, 046h, 0e4h, 0ffh, 076h, 0e6h, 0ffh; 0x0faf
        DB 076h, 0e4h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0e2h, 089h; 0x0fbd | st3@ (12,0x069c) park @0x0fc0
        DB 046h, 0e0h, 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h; 0x0fcb | st3@ (12,0x06dc) park @0x0fd4
        DB 0c4h, 004h, 089h, 056h, 0deh, 089h, 046h, 0dch, 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h; 0x0fd9
        DB 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 089h, 056h, 0dah, 089h, 046h, 0d8h; 0x0fe7 | st3@ (12,0x07c7) park @0x0fe8
        DB 08bh, 046h, 0e6h, 08bh, 056h, 0e4h, 083h, 0c2h, 019h, 089h, 046h, 0d6h, 089h, 056h; 0x0ff5
        DB 0d4h, 0c4h, 05eh, 0d4h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 08bh, 046h; 0x1003
        DB 006h, 005h, 01ch, 000h, 0ffh, 076h, 008h, 050h                                   ; 0x1011
        CALL   FAR PTR @Op34_10a6$qnv                                                       ; 0x1019 st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 0e0h, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 006h, 026h; 0x101e
        DB 089h, 047h, 02ch, 0c4h, 05eh, 0dch, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 006h, 026h; 0x102c
        DB 089h, 047h, 02eh, 0c4h, 05eh, 0d8h, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 006h, 026h; 0x103a
        DB 089h, 047h, 030h, 0c4h, 05eh, 0e4h, 026h, 08bh, 047h, 017h, 069h, 0c0h, 0e8h, 003h; 0x1048
        DB 005h, 002h, 000h, 089h, 046h, 0fch, 0ffh, 076h, 0fch, 01eh, 068h, 04ch, 005h, 016h; 0x1056
        DB 08dh, 046h, 0f4h, 050h                                                           ; 0x1064
        CALL   FAR PTR _sprintf                                                              ; 0x1068 st3@ (1,0x2bdf) EMITTED
        DB 083h, 0c4h, 00ah, 016h, 08dh, 046h, 0f4h, 050h, 06ah, 009h, 0c4h, 05eh, 006h, 026h; 0x106d
        DB 0ffh, 077h, 014h, 026h, 0ffh, 077h, 012h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh; 0x107b
        DB 000h, 004h, 083h, 0c4h, 00ah, 08bh, 046h, 0e4h, 005h, 019h, 000h, 0ffh, 076h, 0e6h; 0x1089
        DB 050h, 06ah, 007h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                             ; 0x1097
        CALL   FAR PTR @Op7_04db$qnv                                                        ; 0x10a0 st3@ (7,0x4db) EMITTED
        DB 083h, 0c4h, 00ah, 09ah, 0ffh, 0ffh, 000h, 000h, 08bh, 0f8h                       ; 0x10a5 | st3@ (33,0x0b21) park @0x10a9
        CALL   FAR PTR @Op18_1d8f$qnv                                                       ; 0x10af st3@ (18,0x1d8f) EMITTED
        DB 089h, 046h, 0d2h                                                                 ; 0x10b4
        CALL   FAR PTR @Op49_0fc8$qnv                                                       ; 0x10b7 st3@ (49,0xfc8) EMITTED
        DB 089h, 046h, 0d0h, 0beh, 001h, 000h, 0ebh, 032h, 056h, 09ah, 0ffh, 0ffh, 000h, 000h; 0x10bc | st3@ (33,0x0af5) park @0x10c6
        DB 083h, 0c4h, 002h, 089h, 056h, 0f2h, 089h, 046h, 0f0h, 0ffh, 076h, 0f2h, 0ffh, 076h; 0x10ca
        DB 0f0h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 052h, 050h, 06ah, 063h, 06ah; 0x10d8 | st3@ (33,0x0b98) park @0x10da
        DB 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                                         ; 0x10e6
        CALL   FAR PTR @Op7_0461$qnv                                                        ; 0x10ed st3@ (7,0x461) EMITTED
        DB 083h, 0c4h, 00ch, 046h, 03bh, 0f7h, 07eh, 0cah, 0beh, 001h, 000h, 0ebh, 032h, 056h; 0x10f2
        CALL   FAR PTR @Op18_1d63$qnv                                                       ; 0x1100 st3@ (18,0x1d63) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0eeh, 089h, 046h, 0ech, 0ffh, 076h, 0eeh, 0ffh, 076h; 0x1105
        DB 0ech                                                                             ; 0x1113
        CALL   FAR PTR @Op18_1e42$qnv                                                       ; 0x1114 st3@ (18,0x1e42) EMITTED
        DB 083h, 0c4h, 004h, 052h, 050h, 06ah, 063h, 06ah, 005h, 0ffh, 076h, 008h, 0ffh, 076h; 0x1119
        DB 006h                                                                             ; 0x1127
        CALL   FAR PTR @Op7_0461$qnv                                                        ; 0x1128 st3@ (7,0x461) EMITTED
        DB 083h, 0c4h, 00ch, 046h, 03bh, 076h, 0d2h, 07eh, 0c9h, 033h, 0f6h, 0ebh, 02ch, 056h; 0x112d
        CALL   FAR PTR @Op49_0f9c$qnv                                                       ; 0x113b st3@ (49,0xf9c) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0eah, 089h, 046h, 0e8h, 08bh, 046h, 0e8h, 005h, 00eh; 0x1140
        DB 000h, 0ffh, 076h, 0eah, 050h, 06ah, 063h, 06ah, 006h, 0ffh, 076h, 008h, 0ffh, 076h; 0x114e
        DB 006h                                                                             ; 0x115c
        CALL   FAR PTR @Op7_0461$qnv                                                        ; 0x115d st3@ (7,0x461) EMITTED
        DB 083h, 0c4h, 00ch, 046h, 03bh, 076h, 0d0h, 07ch, 0cfh, 06ah, 0ffh, 06ah, 007h, 0ffh; 0x1162
        DB 076h, 008h, 0ffh, 076h, 006h                                                     ; 0x1170
        CALL   FAR PTR @Op7_0520$qnv                                                        ; 0x1175 st3@ (7,0x520) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02ch, 06ah, 004h, 0ffh, 076h; 0x117a
        DB 008h, 0ffh, 076h, 006h                                                           ; 0x1188
        CALL   FAR PTR @Op7_0520$qnv                                                        ; 0x118c st3@ (7,0x520) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 02eh, 06ah, 005h, 0ffh, 076h; 0x1191
        DB 008h, 0ffh, 076h, 006h                                                           ; 0x119f
        CALL   FAR PTR @Op7_0520$qnv                                                        ; 0x11a3 st3@ (7,0x520) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 030h, 040h, 050h, 06ah, 006h; 0x11a8
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                               ; 0x11b6
        CALL   FAR PTR @Op7_0520$qnv                                                        ; 0x11bc st3@ (7,0x520) EMITTED
        DB 083h, 0c4h, 008h, 0b8h, 001h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh; 0x11c1
        DB 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h; 0x11cf | st3@ (4,0x2908) park @0x11d0
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0deh, 0ffh, 000h, 000h, 000h, 000h, 000h; 0x11dd | st3@ (4,0x2908) park @0x11de
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0ceh, 0ffh, 000h, 000h, 000h, 000h, 000h; 0x11eb | st3@ (4,0x2908) park @0x11ec
        DB 000h, 000h, 000h, 000h, 000h, 0b0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh; 0x11f9 | st5@ (9,0x11d0) park @0x1206
        DB 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h; 0x1207 | st5@ (9,0x11de) park @0x120e
        DB 000h, 0ffh, 0ffh                                                                 ; 0x1215 | st5@ (9,0x11ec) park @0x1216

SEG09C  ENDS
        END
