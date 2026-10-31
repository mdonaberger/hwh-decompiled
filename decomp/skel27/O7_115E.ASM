; O7_115E.ASM - MAIN16.DLL ord-7 cell [0x115e,0x12dc) (382 B of 6316; seg 7 gid 0x1030, run [0x115e,0x119a) + fn [0x119a,0x121d) + run [0x121d,0x1259) + fn [0x1259,0x12dc)).
; Segment md5 481e9c5ec6e1e05b08a1bfacbe2032eb. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 24: st2 x4, st3 x14, st5 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG07C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG07C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x115e even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.

        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR

SEG07C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG07C

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x115e | st3@ (4,0x294a) park @0x1168; st3@ (4,0x2908) park @0x115e
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x116c | st3@ (4,0x294a) park @0x1176
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x117a
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x1188 | st5@ (7,0x115e) park @0x1190
        DB 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x1196 | st2@ (57,0x04e4) park @0x119b; st5@ (7,0x1176) park @0x1198
        DB 0b8h, 02eh, 000h                                                                  ; 0x11a4 | st5@ (7,0x1184) park @0x11b0; st2@ (7,0x1080) park @0x11ad
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x11a7 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x11ac | st5@ (7,0x1184) park @0x11b0; st2@ (7,0x1080) park @0x11ad
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x11b2 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x11b7
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x11c5
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x11cd st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x11d2
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x11e0
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x11ee
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x11f8 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x11fd
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x120b
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x1219 | st3@ (4,0x2908) park @0x121d
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1227 | st3@ (4,0x294a) park @0x1227
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1235 | st3@ (4,0x294a) park @0x1235
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x1243 | st5@ (7,0x121d) park @0x124f
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x1251 | st5@ (7,0x1235) park @0x1257; st2@ (57,0x04e4) park @0x125a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x125f | st2@ (7,0x1080) park @0x126c
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1266 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x126b | st5@ (7,0x1243) park @0x126f; st2@ (7,0x1080) park @0x126c
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1271 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x1276
        DB 0eeh, 050h                                                                        ; 0x1284
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x1286 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x128b
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x1299
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x12a7
        DB 0eeh, 050h                                                                        ; 0x12b5
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x12b7 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x12bc
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x12ca
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x12d8

SEG07C  ENDS
        END
