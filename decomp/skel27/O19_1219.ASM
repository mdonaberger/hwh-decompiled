; O19_1219.ASM - MAIN16.DLL ord-19 cell [0x1219,0x139a) (385 B of 6169; seg 19 gid 0x1090, fn [0x1219,0x1247) + run [0x1247,0x1304) + fn [0x1304,0x139a)).
; Segment md5 42857ce4f08669c7e2bd4d4cc360fb36. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 42: st2 x3, st3 x35, st5 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites (manifest: alg3+st5=0 across all 46;
; census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG19C block in
; S27CUT-A.RSP as the wave-W2E group AFTER the W2A/W2B/W2C/W2D groups (all between
; the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); SEG27A.ASM's SEG19C stub
; byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x1219 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w2e, org run 20261024-0025, lane WaveW2e.
; MINTS 004-st3-mint (fn=0, data=1, record-demand asserted):
;   @Op19_12af$qnv@0x12af


        .286

        EXTRN   @Op19_0c06$qnv:FAR
        EXTRN   @Op19_0ce2$qnv:FAR
        EXTRN   @Op19_0e56$qnv:FAR
        EXTRN   @Op19_0f55$qnv:FAR
        EXTRN   @Op19_103c$qnv:FAR
        EXTRN   @Op19_1073$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op2_1793$qnv:FAR
        EXTRN   @Op2_17d2$qnv:FAR
        EXTRN   @Op2_17f2$qnv:FAR
        EXTRN   @Op2_18d8$qnv:FAR
        EXTRN   @Op2_18ed$qnv:FAR
        EXTRN   @Op2_1902$qnv:FAR
        EXTRN   @Op2_1919$qnv:FAR
        EXTRN   @Op2_1954$qnv:FAR
        EXTRN   @Op2_1b92$qnv:FAR
        EXTRN   @Op2_1d86$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op9_0a26$qnv:FAR
        EXTRN   @Op9_0c1a$qnv:FAR

SEG19C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG19C

        PUBLIC  @Op19_12af$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x1219 | st2@ (57,0x12fe) park @0x121a
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1225 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh, 048h, 002h, 075h, 005h, 0b8h, 001h, 000h, 0ebh; 0x122a
        DB 003h, 0b8h, 002h, 000h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 048h, 01fh, 05dh, 04dh; 0x1238
; MINTS TQ1 (readout 026): @Op19_1247$qnv (additive home at the standing row start; zero image bytes)
; FMWave boot-33: home CORRECTED to the iso additive target 0x1247 (the
; row-start placement rendered 0x1246, one low - the 6 fm rows of the
; ledger F2 class); label rides after the 1-byte 0xcbh row. Zero image bytes.
        PUBLIC  @Op19_1247$qnv
        DB 0cbh ; 0x1246 | st3@ (8,0x1e89) park @0x1247
@Op19_1247$qnv:
        DB 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1247 (fm home)
        DD     FAR PTR @Op19_0c06$qnv                                                        ; 0x124f st3@ (19,0xc06) EMITTED
        DD     FAR PTR @Op2_1d86$qnv                                                         ; 0x1253 st3@ (2,0x1d86) EMITTED
        DB 0ffh, 0ffh, 000h, 000h                                                            ; 0x1257 | st3@ (51,0x1e72) park @0x1257
        DD     FAR PTR @Op2_17d2$qnv                                                         ; 0x125b st3@ (2,0x17d2) EMITTED
        DD     FAR PTR @Op2_1793$qnv                                                         ; 0x125f st3@ (2,0x1793) EMITTED
        DD     FAR PTR @Op2_17f2$qnv                                                         ; 0x1263 st3@ (2,0x17f2) EMITTED
        DD     FAR PTR @Op2_18d8$qnv                                                         ; 0x1267 st3@ (2,0x18d8) EMITTED
        DD     FAR PTR @Op2_18ed$qnv                                                         ; 0x126b st3@ (2,0x18ed) EMITTED
        DD     FAR PTR @Op2_1902$qnv                                                         ; 0x126f st3@ (2,0x1902) EMITTED
        DD     FAR PTR @Op2_1919$qnv                                                         ; 0x1273 st3@ (2,0x1919) EMITTED
        DD     FAR PTR @Op2_1954$qnv                                                         ; 0x1277 st3@ (2,0x1954) EMITTED
        DD     FAR PTR @Op19_0e56$qnv                                                        ; 0x127b st3@ (19,0xe56) EMITTED
        DD     FAR PTR @Op2_1b92$qnv                                                         ; 0x127f st3@ (2,0x1b92) EMITTED
        DB 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h                                    ; 0x1283 | st3@ (51,0x1784) park @0x1287; st3@ (21,0x19ce) park @0x1283
        DD     FAR PTR @Op19_1073$qnv                                                        ; 0x128b st3@ (19,0x1073) EMITTED
        DD     FAR PTR @Op19_103c$qnv                                                        ; 0x128f st3@ (19,0x103c) EMITTED
        DB 0ffh, 0ffh, 000h, 000h                                                            ; 0x1293 | st3@ (51,0x1849) park @0x1293
        DD     FAR PTR @Op9_0a26$qnv                                                         ; 0x1297 st3@ (9,0xa26) EMITTED
        DD     FAR PTR @Op9_0c1a$qnv                                                         ; 0x129b st3@ (9,0xc1a) EMITTED
        DD     FAR PTR @Op19_0f55$qnv                                                        ; 0x129f st3@ (19,0xf55) EMITTED
        DD     FAR PTR @Op19_0ce2$qnv                                                        ; 0x12a3 st3@ (19,0xce2) EMITTED
        DB 018h, 000h, 05ch, 000h                                                            ; 0x12a7
        DD     FAR PTR @Op19_12af$qnv                                                        ; 0x12ab st3@ (19,0x12af) EMITTED
@Op19_12af$qnv:
        DB 08bh, 0dch, 036h, 083h, 047h, 004h, 0e8h, 0eah, 0ffh, 0ffh, 000h, 000h, 000h, 0ffh; 0x12af | st3@ (19,0x0c06) park @0x12b7; st3@ (4,0x2908) park @0x12bc
        DB 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh; 0x12bd | st3@ (4,0x294a) park @0x12ca
        DB 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh; 0x12cb | st3@ (4,0x294a) park @0x12d8
        DB 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x12d9
        DB 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h; 0x12e7 | st5@ (19,0x12bc) park @0x12f2
        DB 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh; 0x12f5 | st5@ (19,0x12d8) park @0x1302; st5@ (19,0x12ca) park @0x12fa
        DB 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h; 0x1303 | st2@ (57,0x1330) park @0x1305
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1311 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x1316 | st5@ (19,0x12e6) park @0x131a; st2@ (19,0x12bc) park @0x1317
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x131c st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x1321
        DB 0eeh, 050h                                                                        ; 0x132f
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x1331 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x1336
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x1344
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x1349 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x134e
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x1359 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x135e
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x136c
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1375 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x137a
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x1388
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x1396

SEG19C  ENDS
        END
