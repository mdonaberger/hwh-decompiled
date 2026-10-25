; O49_11E9.ASM - MAIN16.DLL ord-49 cell [0x11e9,0x132a) (321 B of 6810; seg 49 gid 0x1180, run [0x11e9,0x1225) + fns [0x1225,0x12a8)/[0x12a8,0x132a)).
; Segment md5 47b33d019e64e39dc07f58979fa3143f. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 19: st2 x3, st2+add x2, st3 x11, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG49C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27B.ASM's SEG49C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x11e9 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op9_09ac$qnv:FAR

SEG49C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG49C

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x11e9 | st3@ (4,0x294a) park @0x11f3; st3@ (4,0x2908) park @0x11e9
        DB 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h; 0x11f7 | st3@ (4,0x294a) park @0x1201
        DB 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1205
        DB 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x1213 | st5@ (49,0x11e9) park @0x121b
        DB 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x1221 | st2@ (57,0x2e48) park @0x1226; st5@ (49,0x1201) park @0x1223
        DB 0b8h, 02eh, 000h                                                                  ; 0x122f | st5@ (49,0x120f) park @0x123b; st2@ (49,0x104c) park @0x1238
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1232 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1237 | st5@ (49,0x120f) park @0x123b; st2@ (49,0x104c) park @0x1238
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x123d st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 046h; 0x1242
        DB 0eeh, 050h                                                                        ; 0x1250
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x1252 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h; 0x1257
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 028h, 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh; 0x1265
        DB 046h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h; 0x1273
        DB 0eeh, 050h                                                                        ; 0x1281
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1283 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x1288
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x1296
        DB 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h; 0x12a4 | st2@ (57,0x2e48) park @0x12a9
        DB 033h, 0c0h                                                                        ; 0x12b2
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x12b4 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 049h                              ; 0x12b9
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x12c2 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 046h, 09ah; 0x12c7
        DB 0ffh, 0ffh, 000h, 000h, 066h, 098h, 066h, 050h, 06ah, 00eh, 0ffh, 076h, 00ch, 0ffh; 0x12d5 | st3@ (49,0x16f1) park @0x12d5
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                                   ; 0x12e3
        CALL   FAR PTR @Op9_09ac$qnv                                                        ; 0x12eb st3@ (9,0x9ac) EMITTED
        DB 083h, 0c4h, 00eh, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x12f0 | st2@ (49,0x1a26) park @0x12fa
        DB 007h, 02eh, 01ah, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 026h, 0c7h; 0x12fe | st2@ (49,0x1a26) park @0x1308
        DB 047h, 018h, 08ah, 01ah, 0c4h, 05eh, 006h, 08ah, 046h, 00eh, 026h, 088h, 047h, 048h; 0x130c
        DB 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh; 0x131a
        DB 04dh, 0cbh                                                                       ; 0x1328

SEG49C  ENDS
        END
