; O25_0FF3.ASM - MAIN16.DLL ord-25 cell [0x0ff3,0x1365) (882 B of 6788; seg 25 gid 0x10c0, fns [0x0ff3,0x1365)).
; Segment md5 fcd1c562a6203fac8df0f62ab6f6d9ad. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 25: st2 x2, st2+add x2, st3 x19, st5 x2.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds).
; The segment carries ZERO alg3 WIN87EM sites (manifest census 0) and 0
; import record(s), ALL PARKED (USER names resolved from IMPORT.LIB IMPDEF):
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG25C block in
; S27CUT-A.RSP directly after the wave-W2A block (after O41_140F.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG25C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0ff3 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2b, org run 20261023-2328, lane WaveW2b.
; MINTS 004-st3-mint (fn=1, data=3, record-demand asserted):
;   @Op25_0ff3$qnv@0x0ff3, @Op25_11df$qnv@0x11df, @Op25_1245$qnv@0x1245
;   @Op25_12ab$qnv@0x12ab


        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op54_0eeb$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   @Op19_025c$qnv:FAR
        EXTRN   @Op32_025c$qnv:FAR
        EXTRN   @Op55_1921$qnv:FAR
        EXTRN   @Op55_20b2$qnv:FAR

SEG25C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG25C

        PUBLIC  @Op25_0ff3$qnv, @Op25_11df$qnv, @Op25_1245$qnv, @Op25_12ab$qnv

@Op25_0ff3$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 040h, 000h     ; 0x0ff3 | st2@ (57,0x1d6a) park @0x0ff4
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1000 st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                    ; 0x1005 | st5@ (25,0x0f71) park @0x100b; st2@ (25,0x0000) park @0x1008
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x100d st3@ (55,0x0) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh, 010h, 000h, 00fh, 084h, 02bh, 003h, 0c4h, 05eh; 0x1012
        DB 006h, 026h, 08bh, 05fh, 014h, 04bh, 083h, 0fbh, 003h, 00fh, 087h, 02ah, 001h, 003h; 0x1020
        DB 0dbh, 02eh, 0ffh, 0a7h, 065h, 013h, 06ah, 059h                                    ; 0x102e
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x1036 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h, 074h, 021h, 0c7h; 0x103b
        DB 046h, 0cch, 00eh, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 09ah, 0ffh, 0ffh, 000h; 0x1049 | st3@ (12,0x054d) park @0x1054
        DB 000h, 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 00bh, 0c7h, 046h, 0cch; 0x1057
        DB 006h, 000h, 0ebh, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 0c4h, 05eh, 006h, 026h; 0x1065
        DB 089h, 057h, 018h, 026h, 089h, 047h, 016h, 0e9h, 01ah, 001h, 06ah, 017h            ; 0x1073
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x107f st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 00bh, 0c2h, 074h, 021h, 0c7h; 0x1084
        DB 046h, 0cch, 01eh, 000h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 09ah, 0ffh, 0ffh, 000h; 0x1092 | st3@ (8,0x025c) park @0x109d
        DB 000h, 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 007h, 0c7h, 046h, 0cch; 0x10a0
        DB 016h, 000h, 0ebh, 000h, 08bh, 056h, 0f4h, 08bh, 046h, 0f2h, 0c4h, 05eh, 006h, 026h; 0x10ae
        DB 089h, 057h, 018h, 026h, 089h, 047h, 016h, 0e9h, 0d1h, 000h, 06ah, 02dh            ; 0x10bc
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x10c8 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 00bh, 0c2h, 074h, 021h, 0c7h; 0x10cd
        DB 046h, 0cch, 02eh, 000h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0eeh                        ; 0x10db
        CALL   FAR PTR @Op19_025c$qnv                                                        ; 0x10e5 st3@ (19,0x25c) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 00ch, 0c7h, 046h, 0cch, 026h; 0x10ea
        DB 000h, 0ebh, 000h, 08bh, 056h, 0f0h, 08bh, 046h, 0eeh, 0c4h, 05eh, 006h, 026h, 089h; 0x10f8
        DB 057h, 018h, 026h, 089h, 047h, 016h, 0e9h, 088h, 000h, 06ah, 037h                  ; 0x1106
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x1111 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0ech, 089h, 046h, 0eah, 00bh, 0c2h, 074h, 021h, 0c7h; 0x1116
        DB 046h, 0cch, 03eh, 000h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah                        ; 0x1124
        CALL   FAR PTR @Op32_025c$qnv                                                        ; 0x112e st3@ (32,0x25c) EMITTED
        DB 083h, 0c4h, 004h, 066h, 036h, 083h, 02eh, 010h, 000h, 012h, 0c7h, 046h, 0cch, 036h; 0x1133
        DB 000h, 0ebh, 000h, 08bh, 056h, 0ech, 08bh, 046h, 0eah, 0c4h, 05eh, 006h, 026h, 089h; 0x1141
        DB 057h, 018h, 026h, 089h, 047h, 016h, 0ebh, 040h, 066h, 06ah, 000h, 06ah, 000h, 06ah; 0x114f
        DB 000h, 06ah, 005h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 066h, 06ah, 000h, 016h, 08dh; 0x115d | st5@ (8,0x1a05) park @0x1164; st2@ (8,0x1a05) park @0x1161
        DB 046h, 0beh, 050h                                                                  ; 0x116b
        CALL   FAR PTR @Op54_0eeb$qnv                                                        ; 0x116e st3@ (54,0xeeb) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 046h, 0beh, 016h, 050h, 068h, 000h, 000h, 068h, 0d1h, 019h; 0x1173 | st2@ (8,0x19d1) park @0x117c
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x1181 st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 016h, 000h, 000h, 000h; 0x1186
        DB 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 016h, 000h, 00fh, 084h; 0x1194
        DB 0a5h, 001h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 010h, 001h, 00fh, 085h, 06dh, 001h; 0x11a2
        DB 0c7h, 046h, 0cch, 046h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h; 0x11b0
        DB 026h, 0ffh, 077h, 018h, 026h, 0ffh, 077h, 016h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh; 0x11be
        DB 016h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 0c7h, 046h, 0cch; 0x11cc
        DB 000h, 000h, 0e9h, 03ch, 001h                                                     ; 0x11da
@Op25_11df$qnv:
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 016h, 066h                             ; 0x11df
        DB 089h, 046h, 0e6h, 066h, 083h, 07eh, 0e6h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h; 0x11e8
        DB 0e8h, 0ffh, 076h, 0e6h                                                            ; 0x11f6
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x11fa st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x11ff
        DB 046h, 0cch, 05ah, 000h, 06ah, 003h, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h, 0c4h, 05eh; 0x120d
        DB 0e6h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0cch, 052h; 0x121b
        DB 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 016h, 000h, 000h, 000h; 0x1229
        DB 000h, 066h, 06ah, 000h, 06ah, 000h                                                ; 0x1237
        CALL   FAR PTR @Op55_1921$qnv                                                        ; 0x123d st3@ (55,0x1921) EMITTED
        DB 083h, 0c4h, 006h                                                                  ; 0x1242
@Op25_1245$qnv:
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 016h, 066h, 089h, 046h, 0e2h, 066h, 083h ; 0x1245
        DB 07eh, 0e2h, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0e4h, 0ffh, 076h, 0e2h      ; 0x1253
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x1260 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x1265
        DB 046h, 0cch, 06ah, 000h, 06ah, 003h, 0ffh, 076h, 0e4h, 0ffh, 076h, 0e2h, 0c4h, 05eh; 0x1273
        DB 0e2h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0cch, 062h; 0x1281
        DB 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 016h, 000h, 000h, 000h; 0x128f
        DB 000h, 066h, 06ah, 000h, 06ah, 000h                                                ; 0x129d
        CALL   FAR PTR @Op55_1921$qnv                                                        ; 0x12a3 st3@ (55,0x1921) EMITTED
        DB 083h, 0c4h, 006h                                                                  ; 0x12a8
@Op25_12ab$qnv:
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 016h, 066h, 089h, 046h, 0deh, 066h, 083h ; 0x12ab
        DB 07eh, 0deh, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0e0h, 0ffh, 076h, 0deh      ; 0x12b9
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x12c6 st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x12cb
        DB 046h, 0cch, 07ah, 000h, 06ah, 003h, 0ffh, 076h, 0e0h, 0ffh, 076h, 0deh, 0c4h, 05eh; 0x12d9
        DB 0deh, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0cch, 072h; 0x12e7
        DB 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 016h, 000h, 000h, 000h; 0x12f5
        DB 000h, 066h, 06ah, 000h, 06ah, 000h                                                ; 0x1303
        CALL   FAR PTR @Op55_1921$qnv                                                        ; 0x1309 st3@ (55,0x1921) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0cch, 04eh, 000h                                    ; 0x130e
        CALL   FAR PTR @Op55_20b2$qnv                                                        ; 0x1316 st3@ (55,0x20b2) EMITTED
        DB 0ebh, 02ch, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 010h, 002h, 075h, 022h, 0ffh, 076h; 0x131b
        DB 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 018h, 026h, 0ffh, 077h; 0x1329
        DB 016h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 016h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh; 0x1337
        DB 00ch, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 018h, 026h, 08bh, 047h; 0x1345
        DB 016h, 08bh, 05eh, 0c0h, 036h, 089h, 01eh, 014h, 000h, 05fh, 05eh, 08dh, 066h, 0feh; 0x1353
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x1361

SEG25C  ENDS
        END
