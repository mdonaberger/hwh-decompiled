; O41_0FFC.ASM - MAIN16.DLL ord-41 cell [0x0ffc,0x124f) (595 B of 5595; seg 41 gid 0x1140, run [0x0ffc,0x1036) + fns [0x1036,0x104b)/[0x104b,0x10a4)/[0x10a4,0x10ef)/[0x10ef,0x1118)/[0x1118,0x1177)/[0x1177,0x124f) - replica band 4).
; Segment md5 e0f850b1988be2ea0e1375c36cf59af1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 23: st2 x7, st2+add x1, st3 x15; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG41C block in
; S27CUT-A/B.RSP directly after the wave-W1B block (after O54_0EA8.OBJ+, before
; T50TRIO.OBJ); SEG27B.ASM's SEG41C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0ffc even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2a, org run 20261023-2235, lane WaveW2a.

        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_4080$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op5_07e8$qnv:FAR
        EXTRN   @Op5_0b5b$qnv:FAR

SEG41C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG41C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0ffc | st2@ (57,0x2c14) park @0x0ffd
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1008 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 08fh, 040h, 0fah, 0ffh, 000h, 000h; 0x100d | st3@ (40,0x2666) park @0x1011
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h; 0x101b
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 011h, 010h, 000h, 0b8h; 0x1029
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                  ; 0x1037 | st2@ (57,0x2958) park @0x1037
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1042 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x1047 | st2@ (57,0x2958) park @0x104c
        DB 033h, 0c0h                                                                        ; 0x1055
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1057 st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x105c
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x106a | st2@ (40,0x2683) park @0x1074
        DB 007h, 08bh, 026h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x1078
        CALL   FAR PTR @Op5_07e8$qnv                                                         ; 0x1083 st3@ (5,0x7e8) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x1088
        DB 006h                                                                              ; 0x1096
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x1097 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x109c | st2@ (57,0x2958) park @0x10a5
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                          ; 0x10aa
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x10b1 st3@ (1,0x4106) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah; 0x10b6
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h                                                ; 0x10c4
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x10ca st3@ (5,0xb5b) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 008h, 066h, 083h; 0x10cf
        DB 0f8h, 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh; 0x10dd
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x10eb | st2@ (57,0x2958) park @0x10f0
        DB 033h, 0c0h                                                                        ; 0x10f9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x10fb st3@ (1,0x4106) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h            ; 0x1100
        CALL   FAR PTR @Op5_0b5b$qnv                                                         ; 0x110c st3@ (5,0xb5b) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech; 0x1111 | st2@ (57,0x2958) park @0x1119
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                                                ; 0x111f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1125 st3@ (1,0x4106) EMITTED
        DB 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 022h, 0c4h, 05eh, 006h, 026h; 0x112a
        DB 0c4h, 05fh, 008h, 08bh, 046h, 0fah, 0c1h, 0e0h, 002h, 003h, 0d8h, 026h, 0ffh, 077h; 0x1138
        DB 002h, 026h, 0ffh, 037h                                                            ; 0x1146
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x114a st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0ffh, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h; 0x114f
        DB 004h, 066h, 03bh, 046h, 0fah, 077h, 0d0h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h; 0x115d
        DB 004h, 000h, 000h, 000h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh; 0x116b | st2@ (57,0x2958) park @0x1178
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h                  ; 0x1179
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1184 st3@ (1,0x4106) EMITTED
        DB 056h, 066h, 08bh, 046h, 00ah, 066h, 03bh, 046h, 006h, 00fh, 084h, 0abh, 000h, 0c4h; 0x1189
        DB 05eh, 00ah, 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h; 0x1197
        DB 00ch, 076h, 041h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 006h; 0x11a5
        DB 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh; 0x11b3
        DB 077h, 008h                                                                        ; 0x11c1
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x11c3 st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00ch, 0c1h, 0e0h, 002h, 050h; 0x11c8
        CALL   FAR PTR @Op1_4080$qnv                                                         ; 0x11d6 st3@ (1,0x4080) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h; 0x11db
        DB 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 089h; 0x11e9
        DB 047h, 004h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 030h, 0c4h, 05eh; 0x11f7
        DB 00ah, 026h, 0c4h, 05fh, 008h, 08bh, 046h, 0fah, 0c1h, 0e0h, 002h, 003h, 0d8h, 026h; 0x1205
        DB 08bh, 047h, 002h, 026h, 08bh, 017h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 08bh; 0x1213
        DB 076h, 0fah, 0c1h, 0e6h, 002h, 003h, 0deh, 026h, 089h, 047h, 002h, 026h, 089h, 017h; 0x1221
        DB 066h, 0ffh, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh; 0x122f
        DB 046h, 0fah, 077h, 0c2h, 08bh, 056h, 008h, 08bh, 046h, 006h, 05eh, 08dh, 066h, 0feh; 0x123d
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x124b

SEG41C  ENDS
        END
