; O18_1162.ASM - MAIN16.DLL ord-18 cell [0x1162,0x138f) (557 B of 7962; seg 18 gid 0x1088, the 2-fn chain [0x1162..0x118c) (1162/1177) + run [0x118c,0x123a) + fn [0x123a,0x12d0) + run [0x12d0,0x130c) + fn [0x130c,0x138f)).
; Segment md5 e4133980c8da009cce8bf5fd64226851. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 39: st2 x6, st3 x26, st5 x7; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG18C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG18C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x1162 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=2, data=1, record-demand asserted):
;   @Op18_1162$qnv@0x1162, @Op18_1177$qnv@0x1177, @Op18_11a8$qnv@0x11a8


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op18_1082$qnv:FAR
        EXTRN   @Op18_10ee$qnv:FAR
        EXTRN   @Op7_03ae$qnv:FAR

SEG18C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG18C

        PUBLIC  @Op18_1162$qnv, @Op18_1177$qnv, @Op18_11a8$qnv

@Op18_1162$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x1162 | st2@ (57,0x0f3e) park @0x1163
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x116e st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1173
@Op18_1177$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h                       ; 0x1177 | st2@ (57,0x0f3e) park @0x1178
        DB 033h, 0c0h                                                                        ; 0x1181
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1183 st3@ (1,0x4106) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                                                           ; 0x1188
; MINTS TQ2Ledger16 (readout 027): @Op18_118c$qnv - additive home at
; the standing row start (zero image bytes).
        PUBLIC  @Op18_118c$qnv
@Op18_118c$qnv:
        DD     FAR PTR @Op18_11a8$qnv                                                       ; 0x118c st3@ (18,0x11a8) EMITTED
        DB 000h, 000h, 000h, 000h                                                           ; 0x1190
        DD     FAR PTR @Op18_1082$qnv                                                       ; 0x1194 st3@ (18,0x1082) EMITTED
        DD     FAR PTR @Op18_10ee$qnv                                                       ; 0x1198 st3@ (18,0x10ee) EMITTED
        DD     FAR PTR @Op18_1162$qnv                                                       ; 0x119c st3@ (18,0x1162) EMITTED
        DD     FAR PTR @Op7_03ae$qnv                                                        ; 0x11a0 st3@ (7,0x3ae) EMITTED
        DD     FAR PTR @Op18_1177$qnv                                                       ; 0x11a4 st3@ (18,0x1177) EMITTED
@Op18_11a8$qnv:
        DB 01ch, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 036h, 000h, 042h, 000h; 0x11a8
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h; 0x11b6
        DB 003h, 000h                                                                       ; 0x11c4
        DD     FAR PTR @Op18_1082$qnv                                                       ; 0x11c6 st3@ (18,0x1082) EMITTED
        DB 005h, 000h, 046h, 000h, 048h, 06fh, 062h, 06fh, 04ch, 069h, 074h, 065h, 044h, 069h; 0x11ca
        DB 061h, 06ch, 06fh, 067h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h; 0x11d8 | st3@ (4,0x29a5) park @0x11de
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x11e6 | st3@ (4,0x2908) park @0x11f2
        DB 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x11f4 | st3@ (4,0x294a) park @0x1200
        DB 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x1202 | st3@ (4,0x294a) park @0x120e
        DB 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x1210
        DB 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h; 0x121e | st5@ (18,0x11f2) park @0x1228
        DB 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh; 0x122c | st5@ (18,0x1200) park @0x1230; st5@ (18,0x120e) park @0x1238
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h     ; 0x123a | st2@ (57,0x0f42) park @0x123b
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1247 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x124c | st2@ (18,0x11f2) park @0x124d; st5@ (18,0x121c) park @0x1250
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1252 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h; 0x1257
        DB 0eeh, 050h                                                                        ; 0x1265
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x1267 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0dch, 00eh, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh; 0x126c
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x127a
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x127f st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x1284
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x128f st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x1294
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x12a2
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x12ab st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x12b0
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x12be
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x12cc | st3@ (4,0x2908) park @0x12d0
        DB 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x12da | st3@ (4,0x294a) park @0x12da
        DB 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x12e8 | st3@ (4,0x294a) park @0x12e8
        DB 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh; 0x12f6 | st5@ (18,0x12d0) park @0x1302
        DB 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh; 0x1304 | st2@ (57,0x0f42) park @0x130d; st5@ (18,0x12e8) park @0x130a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                          ; 0x1312 | st2@ (18,0x11f2) park @0x131f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x1319 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x131e | st2@ (18,0x11f2) park @0x131f; st5@ (18,0x12f6) park @0x1322
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1324 st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch; 0x1329
        DB 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0eeh, 050h                                    ; 0x1337
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x133f st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h; 0x1344
        DB 0feh, 083h, 0c4h, 00ch, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 00eh; 0x1352
        DB 000h, 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x1360
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x136a st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 006h, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x136f
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x137d
        DB 01fh, 05dh, 04dh, 0cbh                                                            ; 0x138b

SEG18C  ENDS
        END
