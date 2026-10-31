; O47_10EE.ASM - MAIN16.DLL ord-47 cell [0x10ee,0x12e0) (498 B of 8698; seg 47 gid 0x1170, fn [0x10ee,0x1113) + fn [0x1113,0x114c) + fn [0x114c,0x1175) + fn [0x1175,0x119e) + fn [0x119e,0x11c7) + fn [0x11c7,0x11f0) + fn [0x11f0,0x1219) + fn [0x1219,0x1242) + fn [0x1242,0x126b) + fn [0x126b,0x1292) + fn [0x1292,0x12b9) + fn [0x12b9,0x12e0)).
; Segment md5 8446d580863f8479a3a6f84490b25b5d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 25: st2 x12, st3 x13; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG47C block in
; S27CUT-A.RSP as the wave-W3D group AFTER the wave-W3C group (uniform cost-rank
; order; both after the W3A/W3B/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's
; SEG47C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x10ee even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w3c, org run 20261024-0207, lane WaveW3c.

        .286

        PUBLIC  @Op47_114c$qnv
        PUBLIC  @Op47_1175$qnv
        PUBLIC  @Op47_119e$qnv
        PUBLIC  @Op47_11c7$qnv
        PUBLIC  @Op47_11f0$qnv
        PUBLIC  @Op47_1219$qnv
        PUBLIC  @Op47_1242$qnv
        PUBLIC  @Op47_126b$qnv
        PUBLIC  @Op47_1292$qnv
        PUBLIC  @Op47_12b9$qnv
SEG47C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG47C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x10ee | st3@ (1,0x4106) park @0x10fb; st2@ (57,0x2c8c) park @0x10ef
        DB 0ffh, 000h, 000h, 0ffh, 076h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x10fc
        DB 0eah, 0feh, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h ; 0x110a | st2@ (57,0x2c8c) park @0x1114
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh ; 0x1118 | st3@ (1,0x4106) park @0x1120
        DB 006h, 026h, 0ffh, 077h, 02ch, 08bh, 046h, 006h, 005h, 01ch, 000h, 0ffh, 076h, 008h ; 0x1126
        DB 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 09ah, 0ffh ; 0x1134 | st3@ (43,0x08ce) park @0x1141
        DB      0FFh, 000h, 000h, 083h, 0C4h, 00Ah, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x1142
@Op47_114c$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h  ; 0x114c | 0x1142 | st2@ (57,0x2c8c) park @0x114d
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah ; 0x1150 | st3@ (1,0x4106) park @0x1159
        DB 001h, 06ah, 000h, 0ffh, 036h, 08eh, 02ch, 0ffh, 036h, 08ch, 02ch, 090h, 00eh, 0e8h ; 0x115e
        DB      095h, 009h, 083h, 0C4h, 008h, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x116c
@Op47_1175$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h  ; 0x1175 | 0x116c | st2@ (57,0x2c8c) park @0x1176
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 001h ; 0x117a | st3@ (1,0x4106) park @0x1182
        DB 06ah, 001h, 0ffh, 036h, 08eh, 02ch, 0ffh, 036h, 08ch, 02ch, 090h, 00eh, 0e8h, 06ch ; 0x1188
        DB      009h, 083h, 0C4h, 008h, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x1196
@Op47_119e$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh  ; 0x119e | 0x1196 | st2@ (57,0x2c8c) park @0x119f
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 001h, 06ah ; 0x11a4 | st3@ (1,0x4106) park @0x11ab
        DB 002h, 0ffh, 036h, 08eh, 02ch, 0ffh, 036h, 08ch, 02ch, 090h, 00eh, 0e8h, 043h, 009h ; 0x11b2
        DB      083h, 0C4h, 008h, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x11c0
@Op47_11c7$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh  ; 0x11c7 | 0x11c0 | st2@ (57,0x2c8c) park @0x11c8
        DB 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 001h, 06ah, 003h ; 0x11ce | st3@ (1,0x4106) park @0x11d4
        DB 0ffh, 036h, 08eh, 02ch, 0ffh, 036h, 08ch, 02ch, 090h, 00eh, 0e8h, 01ah, 009h, 083h ; 0x11dc
        DB      0C4h, 008h, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x11ea
@Op47_11f0$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh  ; 0x11f0 | 0x11ea | st2@ (57,0x2c8c) park @0x11f1
        DB 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 001h, 06ah, 004h, 0ffh ; 0x11f8 | st3@ (1,0x4106) park @0x11fd
        DB 036h, 08eh, 02ch, 0ffh, 036h, 08ch, 02ch, 090h, 00eh, 0e8h, 0f1h, 008h, 083h, 0c4h ; 0x1206
        DB      008h, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x1214
@Op47_1219$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh  ; 0x1219 | 0x1214 | st2@ (57,0x2c8c) park @0x121a
        DB 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 001h, 06ah, 005h, 0ffh, 036h ; 0x1222 | st3@ (1,0x4106) park @0x1226
        DB 08eh, 02ch, 0ffh, 036h, 08ch, 02ch, 090h, 00eh, 0e8h, 0c8h, 008h, 083h, 0c4h, 008h ; 0x1230
        DB      01Fh, 05Dh, 04Dh, 0CBh  ; 0x123e
@Op47_1242$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h  ; 0x1242 | 0x123e | st2@ (57,0x2c8c) park @0x1243
        DB 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 001h, 06ah, 006h, 0ffh, 036h, 08eh ; 0x124c | st3@ (1,0x4106) park @0x124f
        DB 02ch, 0ffh, 036h, 08ch, 02ch, 090h, 00eh, 0e8h, 09fh, 008h, 083h, 0c4h, 008h, 01fh ; 0x125a
        DB      05Dh, 04Dh, 0CBh  ; 0x1268
@Op47_126b$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h  ; 0x126b | 0x1268 | st2@ (57,0x2c8c) park @0x126c
        DB 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h, 06ah, 000h, 0ffh, 036h, 08eh, 02ch, 0ffh, 036h ; 0x1276 | st3@ (1,0x4106) park @0x1278
        DB 08ch, 02ch, 090h, 00eh, 0e8h, 02ah, 001h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x1284
@Op47_1292$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah, 0FFh  ; 0x1292 | 0x1292 | st3@ (1,0x4106) park @0x129f; st2@ (57,0x2c8c) park @0x1293
        DB 0ffh, 000h, 000h, 06ah, 001h, 0ffh, 036h, 08eh, 02ch, 0ffh, 036h, 08ch, 02ch, 090h ; 0x12a0
        DB      00Eh, 0E8h, 003h, 001h, 083h, 0C4h, 006h, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x12ae
@Op47_12b9$qnv:
        DB      0B8h, 0FFh, 0FFh  ; 0x12b9 | 0x12ae | st2@ (57,0x2c8c) park @0x12ba
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh, 0ffh, 000h, 000h ; 0x12bc | st3@ (1,0x4106) park @0x12c6
        DB 06ah, 002h, 0ffh, 036h, 08eh, 02ch, 0ffh, 036h, 08ch, 02ch, 090h, 00eh, 0e8h, 0dch ; 0x12ca
        DB 000h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh  ; 0x12d8

SEG47C  ENDS
        END
