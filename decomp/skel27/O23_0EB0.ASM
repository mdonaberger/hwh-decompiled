; O23_0EB0.ASM - MAIN16.DLL ord-23 cell [0x0eb0,0x129c) (1004 B of 6552; seg 23 gid 0x10b0, run [0x0eb0,0x129c)).
; Segment md5 d7e65a301d5ccd202b8fe651ca18ad00. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 24: st3 x21, st5 x3.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds).
; The segment carries ZERO alg3 WIN87EM sites (manifest census 0) and 4
; import record(s), ALL PARKED (USER names resolved from IMPORT.LIB IMPDEF):
;   0x03a9 USER.160 (mr2) park
;   0x039e USER.60 (mr2) park
;   0x14fa USER.171 (mr2) park
;   0x14eb USER.60 (mr2) park
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG23C block in
; S27CUT-A.RSP directly after the wave-W2A block (after O41_140F.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG23C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0eb0 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2b, org run 20261023-2328, lane WaveW2b.
; MINTS 004-st3-mint (fn=0, data=1, record-demand asserted):
;   @Op23_11c0$qnv@0x11c0


        .286

        EXTRN   @Op23_155b$qnv:FAR
        EXTRN   @Op23_156a$qnv:FAR
        EXTRN   @Op23_1579$qnv:FAR
        EXTRN   @Op23_1588$qnv:FAR
        EXTRN   @Op23_1597$qnv:FAR
        EXTRN   @Op23_15b2$qnv:FAR
        EXTRN   @Op23_15c1$qnv:FAR
        EXTRN   @Op23_184a$qnv:FAR
        EXTRN   @Op32_06e2$qnv:FAR
        EXTRN   @Op45_1a06$qnv:FAR
        EXTRN   @Op45_1a2e$qnv:FAR
        EXTRN   @Op45_1a5c$qnv:FAR

SEG23C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG23C

        PUBLIC  @Op23_11c0$qnv

        DB 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h; 0x0eb0
        DB 0ffh, 09fh, 070h, 002h, 083h, 0c4h, 008h, 066h, 068h, 0cch, 032h, 000h, 000h, 0ffh; 0x0ebe
        DB 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 070h, 002h; 0x0ecc
        DB 083h, 0c4h, 008h, 066h, 068h, 0ceh, 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h; 0x0eda
        DB 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 070h, 002h, 083h, 0c4h, 008h, 066h; 0x0ee8
        DB 068h, 0cdh, 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch; 0x0ef6
        DB 04fh, 026h, 0ffh, 09fh, 070h, 002h, 083h, 0c4h, 008h, 066h, 068h, 06fh, 032h, 000h; 0x0f04
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh; 0x0f12
        DB 070h, 002h, 083h, 0c4h, 008h, 066h, 083h, 03eh, 0bch, 01bh, 000h, 074h, 017h, 066h; 0x0f20
        DB 0ffh, 036h, 0bch, 01bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh; 0x0f2e
        DB 026h, 0ffh, 09fh, 070h, 002h, 083h, 0c4h, 008h, 066h, 083h, 03eh, 0aeh, 01bh, 000h; 0x0f3c
        DB 074h, 017h, 066h, 0ffh, 036h, 0aeh, 01bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h; 0x0f4a
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 070h, 002h, 083h, 0c4h, 008h, 066h, 083h, 03eh; 0x0f58
        DB 0b2h, 01bh, 000h, 074h, 017h, 066h, 0ffh, 036h, 0b2h, 01bh, 0ffh, 076h, 008h, 0ffh; 0x0f66
        DB 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 070h, 002h, 083h, 0c4h, 008h; 0x0f74
        DB 0e9h, 037h, 002h, 066h, 068h, 065h, 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h; 0x0f82
        DB 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 06ch, 002h, 083h, 0c4h, 008h, 066h; 0x0f90
        DB 068h, 066h, 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch; 0x0f9e
        DB 04fh, 026h, 0ffh, 09fh, 06ch, 002h, 083h, 0c4h, 008h, 066h, 068h, 001h, 032h, 000h; 0x0fac
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh; 0x0fba
        DB 06ch, 002h, 083h, 0c4h, 008h, 066h, 083h, 03eh, 0bch, 01bh, 000h, 074h, 017h, 066h; 0x0fc8
        DB 0ffh, 036h, 0bch, 01bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh; 0x0fd6
        DB 026h, 0ffh, 09fh, 06ch, 002h, 083h, 0c4h, 008h, 066h, 083h, 03eh, 0aeh, 01bh, 000h; 0x0fe4
        DB 074h, 017h, 066h, 0ffh, 036h, 0aeh, 01bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h; 0x0ff2
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 06ch, 002h, 083h, 0c4h, 008h, 066h, 083h, 03eh; 0x1000
        DB 0b2h, 01bh, 000h, 074h, 017h, 066h, 0ffh, 036h, 0b2h, 01bh, 0ffh, 076h, 008h, 0ffh; 0x100e
        DB 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 06ch, 002h, 083h, 0c4h, 008h; 0x101c
        DB 066h, 083h, 03eh, 050h, 04fh, 000h, 00fh, 084h, 088h, 001h, 066h, 068h, 067h, 032h; 0x102a
        DB 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh; 0x1038
        DB 09fh, 06ch, 002h, 083h, 0c4h, 008h, 0c4h, 01eh, 04ch, 04fh, 026h, 083h, 07fh, 014h; 0x1046
        DB 002h, 00fh, 085h, 063h, 001h, 066h, 083h, 03eh, 048h, 04fh, 000h, 074h, 047h, 0c4h; 0x1054
        DB 01eh, 048h, 04fh, 026h, 0ffh, 077h, 00ch, 026h, 0ffh, 077h, 00ah                  ; 0x1062
        CALL   FAR PTR @Op32_06e2$qnv                                                        ; 0x106d st3@ (32,0x6e2) EMITTED
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 017h, 066h, 068h, 069h, 032h, 000h, 000h, 0ffh; 0x1072
        DB 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 06ch, 002h; 0x1080
        DB 0ebh, 015h, 066h, 068h, 069h, 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h; 0x108e
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 070h, 002h, 083h, 0c4h, 008h, 066h, 068h; 0x109c
        DB 06ah, 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh; 0x10aa
        DB 026h, 0ffh, 09fh, 06ch, 002h, 083h, 0c4h, 008h, 066h, 068h, 06ch, 032h, 000h, 000h; 0x10b8
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 06ch; 0x10c6
        DB 002h, 083h, 0c4h, 008h, 066h, 068h, 06dh, 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh; 0x10d4
        DB 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 06ch, 002h, 083h, 0c4h, 008h; 0x10e2
        DB 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh                                    ; 0x10f0
        CALL   FAR PTR @Op45_1a06$qnv                                                        ; 0x10f8 st3@ (45,0x1a06) EMITTED
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 018h, 066h, 068h, 0c9h, 032h, 000h, 000h, 0ffh; 0x10fd
        DB 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 06ch, 002h; 0x110b
        DB 083h, 0c4h, 008h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh                  ; 0x1119
        CALL   FAR PTR @Op45_1a2e$qnv                                                        ; 0x1124 st3@ (45,0x1a2e) EMITTED
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 048h, 066h, 068h, 0cbh, 032h, 000h, 000h, 0ffh; 0x1129
        DB 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 06ch, 002h; 0x1137
        DB 083h, 0c4h, 008h, 066h, 068h, 0cch, 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h; 0x1145
        DB 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 06ch, 002h, 083h, 0c4h, 008h, 066h; 0x1153
        DB 068h, 0ceh, 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch; 0x1161
        DB 04fh, 026h, 0ffh, 09fh, 06ch, 002h, 083h, 0c4h, 008h, 0ffh, 036h, 052h, 04fh, 0ffh; 0x116f
        DB 036h, 050h, 04fh                                                                  ; 0x117d
        CALL   FAR PTR @Op45_1a5c$qnv                                                        ; 0x1180 st3@ (45,0x1a5c) EMITTED
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 018h, 066h, 068h, 0cdh, 032h, 000h, 000h, 0ffh; 0x1185
        DB 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 06ch, 002h; 0x1193
        DB 083h, 0c4h, 008h, 066h, 068h, 0d0h, 032h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h; 0x11a1
        DB 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 06ch, 002h, 083h, 0c4h, 008h, 01fh; 0x11af
        DB 05dh, 04dh, 0cbh                                                                  ; 0x11bd
@Op23_11c0$qnv:
        DB 0fah, 0ffh, 004h, 000h                                                            ; 0x11c0 | st3@ (20,0x1c6b) park @0x11c8
        DD     FAR PTR @Op23_155b$qnv                                                        ; 0x11c4 st3@ (23,0x155b) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h            ; 0x11c8 | st3@ (20,0x1c6b) park @0x11c8
        DD     FAR PTR @Op23_156a$qnv                                                        ; 0x11d4 st3@ (23,0x156a) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h            ; 0x11d8 | st3@ (20,0x1c80) park @0x11d8
        DD     FAR PTR @Op23_1579$qnv                                                        ; 0x11e4 st3@ (23,0x1579) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h            ; 0x11e8 | st3@ (20,0x1c96) park @0x11e8
        DD     FAR PTR @Op23_1588$qnv                                                        ; 0x11f4 st3@ (23,0x1588) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h            ; 0x11f8 | st3@ (20,0x1ca8) park @0x11f8
        DD     FAR PTR @Op23_1597$qnv                                                        ; 0x1204 st3@ (23,0x1597) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h            ; 0x1208 | st3@ (20,0x1cba) park @0x1208
        DD     FAR PTR @Op23_15b2$qnv                                                        ; 0x1214 st3@ (23,0x15b2) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h            ; 0x1218 | st3@ (20,0x1cd0) park @0x1218
        DD     FAR PTR @Op23_15c1$qnv                                                        ; 0x1224 st3@ (23,0x15c1) EMITTED
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1228
        DB 000h, 000h                                                                        ; 0x1236
        DD     FAR PTR @Op23_184a$qnv                                                        ; 0x1238 st3@ (23,0x184a) EMITTED
        DB 087h, 020h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x123c | st3@ (4,0x298c) park @0x1246
        DB 08fh, 040h, 0f2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x124a | st3@ (4,0x2908) park @0x1254
        DB 004h, 000h, 0e2h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1258
        DB 0c4h, 0ffh, 000h, 000h, 003h, 000h                                                ; 0x1266
        DD     FAR PTR @Op23_11c0$qnv                                                        ; 0x126c st3@ (23,0x11c0) EMITTED
        DB 000h, 000h, 004h, 000h, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 012h, 000h; 0x1270
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x127e | st5@ (23,0x1238) park @0x1282
        DB 022h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h; 0x128c | st5@ (23,0x1246) park @0x1292
        DB 0ffh, 0ffh                                                                        ; 0x129a | st5@ (23,0x1254) park @0x129a

SEG23C  ENDS
        END
