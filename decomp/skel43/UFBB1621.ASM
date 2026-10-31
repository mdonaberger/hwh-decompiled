; UFBB1621.ASM - UNLOCK.EXE ord-18 cell [0x0fbb,0x1621) (1638 B of 6628; seg 18 gid 0x1088, census).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 6,628; fixup TABLES DIFFER (223/223 records, identical soffset sets; 12 far-call targets shifted per binary: H -> 0x2939, 0x28ad, 0x624f, 0x2987, 0x0d3d, 0x29c1, 0x29f5, 0x2a27, 0x1784, 0x1800, 0x103e, 0x344c, U -> 0x2a61, 0x29d5, 0x615f, 0x2aaf, 0x0d34, 0x2ae9, 0x2b1d, 0x2b4f, 0x173c, 0x17b8, 0x1036, 0x33b9); data differs at 196 B in 61 clusters of the per-binary DGROUP-immediate class (
;         [0x001f,0x0021) [0x002b,0x002d) [0x004a,0x004c) [0x0066,0x0068)
;         [0x0072,0x0074) [0x00a8,0x00ae) [0x0152,0x0154) [0x0172,0x0182)
;         [0x021a,0x021c) [0x022e,0x0230) [0x0248,0x024a) [0x02ac,0x02ae)
;         [0x032f,0x0331) [0x0355,0x0357) [0x0362,0x0368) [0x037f,0x0381)
;         [0x038b,0x038d) [0x0419,0x041b) [0x048c,0x048e) [0x049b,0x049d)
;         [0x06dd,0x06e7) [0x070d,0x0717) [0x0739,0x073b) [0x074b,0x074d)
;         [0x0756,0x0758) [0x077d,0x077f) [0x07ae,0x07b0) [0x07bb,0x07bd)
;         [0x07d0,0x07d2) [0x0813,0x0821) [0x0868,0x086e) [0x08ce,0x08d4)
;         [0x092a,0x092c) [0x093c,0x0942) [0x0a2e,0x0a34) [0x0a44,0x0a4d)
;         [0x0a71,0x0a73) [0x0bc5,0x0bce) [0x0c34,0x0c36) [0x0c64,0x0c66)
;         [0x0da8,0x0dae) [0x0fd1,0x0fd3) [0x0fe3,0x0fe8) [0x0ff0,0x0fff)
;         [0x1018,0x101a) [0x102c,0x1036) [0x1044,0x1046) [0x10f8,0x10fa)
;         [0x1116,0x1118) [0x1147,0x1149) [0x1177,0x1179) [0x118d,0x11a5)
;         [0x11ad,0x11b7) [0x1298,0x12a1) [0x12c6,0x12cf) [0x141f,0x1421)
;         [0x145c,0x146e) [0x1477,0x147d) [0x14a4,0x14a6) [0x14ae,0x14c0)
;         [0x14db,0x14e7)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 71 fns (1E-class) 5,819 B + 8 runs 809 B = 6,628 checksum-true (both binaries, identical span tables); 223 fixups by-tgt 1:73 10:2 11:2 17:8 18:37 19:3 20:10 21:6 22:9 23:2 25:4 29:2 30:1 31:2 33:2 35:2 36:7 37:17 38:11 4:4 40:1 5:12 6:1 IMP:5; by-stype st2 2 / st3 217 / st5 4; 192 far-call sites.; 5 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 db81be90a6d33a9be3a66371177d0c85 fixups 38 span 1638 B
; DEBT CLASSES: st3 -> (1,*) CRT x73, (10,*) x2, (11,*) x2, (17,*) x8, (19,*) x3, (20,*) x10, (21,*) x6, (22,*) x9, (23,*) x2, (25,*) x4, (29,*) x2, (30,*) x1, (31,*) x2, (33,*) x2, (35,*) x2, (36,*) x7, (37,*) x17, (38,*) x11, (4,*) x4, (40,*) x1, (5,*) x12, (6,*) x1, (IMP,*) x3 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op18_* set); IMP:x5 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; 8 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x4 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG18C group in both EXE RSPs target-offset order (this chain slots between the SEG17C cells and the SEG19C cells; DEF ordinal 18 by first appearance; the S43PB2D pad retires - SEG18C was its only coverage); BYTE SEGDEF at the 0x0fbb start; mints 1 (the EXT43 @Op18_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op18_1936$qnv:FAR
        EXTRN   @Op19_0000$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_0ae1$qnv:FAR
        EXTRN   @Op20_0be7$qnv:FAR
        EXTRN   @Op20_0f74$qnv:FAR
        EXTRN   @Op20_202b$qnv:FAR
        EXTRN   @Op22_054e$qnv:FAR
        EXTRN   @Op36_0cfe$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR
        EXTRN   @Op37_162f$qnv:FAR
        EXTRN   @Op38_0fbb$qnv:FAR
        EXTRN   @Op38_0fdb$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR

        PUBLIC  @Op18_12f7$qnv, @Op18_160c$qnv, @Op18_15f7$qnv, @Op18_15e2$qnv, @Op18_1389$qnv, @Op18_1274$qnv, @Op18_1248$qnv, @Op18_1133$qnv, @Op18_0fbb$qnv
        PUBLIC  @Op18_13ff$qnv
        PUBLIC  @Op18_148b$qnv
        PUBLIC  @Op18_1511$qnv
        PUBLIC  @Op18_155a$qnv
        PUBLIC  @Op18_159b$qnv

SEG18C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG18C

FN0fbb:
@Op18_0fbb$qnv:                         ; mint @ 0x0fbb (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h    ; 0x0000 (XL1628)
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0fc0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0fc8 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 066h, 083h                            ; 0x0fcd
        DB 03eh, 0c6h, 00ch, 000h, 075h, 02fh, 066h, 06ah, 04ah ; 0x0fd0
        CALL    FAR PTR @Op22_054e$qnv                 ; 0x0fd9 9a +st3 -> (22,0x054e) EMITTED
        DB 083h, 0c4h                                  ; 0x0fde
        DB 004h, 089h, 016h, 0c8h, 00ch, 0a3h, 0c6h, 00ch, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 01eh ; 0x0fe0
        DB 0c6h, 00ch, 066h, 0a1h, 0c6h, 00ch, 066h, 026h, 089h, 047h, 004h, 0c4h, 01eh, 0c6h, 00ch, 066h ; 0x0ff0
        DB 026h, 089h, 007h, 0ebh, 04ah, 066h, 06ah, 04ah ; 0x1000
        CALL    FAR PTR @Op22_054e$qnv                 ; 0x1008 9a +st3 -> (22,0x054e) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x100d
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 01eh, 0c6h, 00ch, 066h, 026h, 08bh, 047h, 004h, 0c4h ; 0x1010
        DB 05eh, 0fah, 066h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 0fah, 066h, 0a1h, 0c6h, 00ch, 066h, 026h ; 0x1020
        DB 089h, 007h, 0c4h, 01eh, 0c6h, 00ch, 026h, 0c4h, 05fh, 004h, 066h, 08bh, 046h, 0fah, 066h, 026h ; 0x1030
        DB 089h, 007h, 0c4h, 01eh, 0c6h, 00ch, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 047h, 004h, 0c4h ; 0x1040
        DB 05eh, 0fah, 026h, 0c6h, 047h, 00ch, 001h, 0c4h, 05eh, 0fah, 026h, 0c6h, 047h, 00dh, 001h, 0c4h ; 0x1050
        DB 05eh, 0fah, 066h, 08bh, 046h, 010h, 066h, 026h, 089h, 047h, 008h, 033h, 0f6h, 0ebh, 017h, 08bh ; 0x1060
        DB 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 0fah, 003h, 0d8h, 026h, 0c7h, 047h, 012h, 000h, 000h, 026h ; 0x1070
        DB 0c7h, 047h, 010h, 000h, 000h, 046h, 083h, 0feh, 003h, 07ch, 0e4h, 0ffh, 076h, 00ah, 06ah, 000h ; 0x1080
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0a9h, 0fbh, 083h, 0c4h, 008h, 0ffh, 076h, 00ch ; 0x1090; e8 -> 0x0c43 cross-cell
        DB 06ah, 001h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 097h, 0fbh, 083h, 0c4h, 008h, 0ffh ; 0x10a0; e8 -> 0x0c43 cross-cell
        DB 076h, 00eh, 06ah, 002h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 085h, 0fbh, 083h, 0c4h ; 0x10b0; e8 -> 0x0c43 cross-cell
        DB 008h, 033h, 0f6h, 0ebh, 020h, 0ffh, 076h, 006h, 0ffh, 076h, 008h, 08bh, 0c6h, 0c1h, 0e0h, 003h ; 0x10c0
        DB 08bh, 056h, 0fah, 003h, 0d0h, 083h, 0c2h, 02eh, 0ffh, 076h, 0fch, 052h ; 0x10d0
        CALL    FAR PTR @Op36_0cfe$qnv                 ; 0x10dc 9a +st3 -> (36,0x0cfe) EMITTED
        DB 083h, 0c4h, 008h, 046h, 083h, 0feh, 003h, 07ch, 0dbh, 0c4h, 05eh, 0fah, 066h, 026h, 0c7h ; 0x10e1
        DB 047h, 046h, 000h, 000h, 000h, 000h, 01eh, 068h, 02eh, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x10f0
        DB 00eh, 0e8h, 0a2h, 0feh, 083h, 0c4h, 008h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0cfh ; 0x1100; e8 -> 0x0fa6 cross-cell; e8 -> 0x09e0 cross-cell
        DB 0f8h, 083h, 0c4h, 004h, 01eh, 068h, 038h, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h ; 0x1110; e8 -> 0x0fa6 cross-cell
        DB 084h, 0feh, 083h, 0c4h, 008h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh ; 0x1120
        DB 05dh, 04dh, 0cbh                            ; 0x1130
FN1133:
@Op18_1133$qnv:                         ; mint @ 0x1133 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0178 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x113f 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 01eh, 068h, 042h, 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x1144
        DB 0e8h, 053h, 0feh, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 00dh, 000h, 074h, 015h ; 0x1150; e8 -> 0x0fa6 cross-cell
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 00dh, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x1160; e8 -> 0x09e0 cross-cell
        DB 06eh, 0f8h, 083h, 0c4h, 004h, 01eh, 068h, 050h, 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x1170
        DB 0e8h, 023h, 0feh, 083h, 0c4h, 008h, 066h, 08bh, 046h, 006h, 066h, 03bh, 006h, 0c6h, 00ch, 075h ; 0x1180; e8 -> 0x0fa6 cross-cell
        DB 026h, 0c4h, 01eh, 0c6h, 00ch, 066h, 026h, 08bh, 007h, 066h, 03bh, 006h, 0c6h, 00ch, 075h, 00bh ; 0x1190
        DB 066h, 0c7h, 006h, 0c6h, 00ch, 000h, 000h, 000h, 000h, 0ebh, 00ch, 0c4h, 01eh, 0c6h, 00ch, 066h ; 0x11a0
        DB 026h, 08bh, 007h, 066h, 0a3h, 0c6h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 007h, 0c4h, 05eh ; 0x11b0
        DB 006h, 026h, 0c4h, 05fh, 004h, 066h, 026h, 089h, 007h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 006h ; 0x11c0
        DB 026h, 08bh, 057h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 089h, 047h, 006h, 026h, 089h ; 0x11d0
        DB 057h, 004h, 033h, 0f6h, 0ebh, 02fh, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h ; 0x11e0
        DB 026h, 08bh, 047h, 010h, 026h, 00bh, 047h, 012h, 074h, 01ah, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h ; 0x11f0
        DB 05eh, 006h, 003h, 0d8h, 026h, 0ffh, 077h, 012h, 026h, 0ffh, 077h, 010h ; 0x1200
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x120c 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 046h, 083h, 0feh, 003h, 07ch, 0cch, 0c4h, 05eh, 006h, 066h, 026h, 083h ; 0x1211
        DB 07fh, 046h, 000h, 074h, 010h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 046h ; 0x1220
        CALL    FAR PTR @Op20_202b$qnv                 ; 0x122d 9a +st3 -> (20,0x202b) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1232
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x123b 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x1240
FN1248:
@Op18_1248$qnv:                         ; mint @ 0x1248 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh    ; 0x028d (XL1628)
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x1250
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1254 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 08ah, 046h, 00ah, 026h    ; 0x1259
        DB 088h, 047h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 073h, 0f7h, 083h, 0c4h, 004h ; 0x1260; e8 -> 0x09e0 cross-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1270
FN1274:
@Op18_1274$qnv:                         ; mint @ 0x1274 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x02b9 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1280 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 08ah, 046h, 00ah, 026h, 088h, 047h, 00dh, 080h ; 0x1285
        DB 07eh, 00ah, 000h, 074h, 007h, 08ch, 0dah, 0b8h, 05eh, 00dh, 0ebh, 005h, 08ch, 0dah, 0b8h, 069h ; 0x1290
        DB 00dh, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0f9h, 0fch, 083h, 0c4h, 008h ; 0x12a0; e8 -> 0x0fa6 cross-cell
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 026h, 0f7h, 083h, 0c4h, 004h, 080h, 07eh, 00ah ; 0x12b0; e8 -> 0x09e0 cross-cell
        DB 000h, 074h, 007h, 08ch, 0dah, 0b8h, 074h, 00dh, 0ebh, 005h, 08ch, 0dah, 0b8h, 07fh, 00dh, 052h ; 0x12c0
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0cbh, 0fch, 083h, 0c4h, 008h, 01fh, 05dh ; 0x12d0; e8 -> 0x0fa6 cross-cell
        DB 04dh, 0cbh                                  ; 0x12e0
FN12e2:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x12e2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x12ee 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x12f3
FN12f7:
@Op18_12f7$qnv:                          ; = FN12F7 (the SEG18C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x12f7
        DB 0d8h, 033h, 0c0h                            ; 0x1300
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1303 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 005h, 000h ; 0x1308
        DB 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 006h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h ; 0x1310
        DB 026h, 0c7h, 047h, 00ah, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 08bh, 046h, 00eh, 026h, 089h ; 0x1320
        DB 047h, 00eh, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 010h, 066h, 083h ; 0x1330
        DB 07eh, 00ah, 000h, 074h, 012h, 066h, 0ffh, 076h, 006h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x1340
        CALL    FAR PTR @Op38_0fbb$qnv                 ; 0x134f 9a +st3 -> (38,0x0fbb) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x1354
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x135d 9a ff ff 00 00 - st3 -> (18,0x148b) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 004h, 066h, 083h, 07eh, 00ah, 000h, 074h, 019h, 0ffh, 076h, 00ch, 0ffh ; 0x1362
        DB 076h, 00ah                                  ; 0x1370
        CALL    FAR PTR @Op20_0ae1$qnv                 ; 0x1372 9a +st3 -> (20,0x0ae1) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 057h ; 0x1377
        DB 016h, 026h, 089h, 047h, 014h, 01fh, 05dh, 04dh, 0cbh ; 0x1380
FN1389:
@Op18_1389$qnv:                         ; mint @ 0x1389 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x03ce (XL1628)
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x1390
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1395 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h          ; 0x139a
        DB 07fh, 006h, 000h, 074h, 01fh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x13a0
        CALL    FAR PTR @Op37_162f$qnv                 ; 0x13b0 9a +st3 -> (37,0x162f) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 006h ; 0x13b5
        DB 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; 0x13c0
        CALL    FAR PTR @Op20_0be7$qnv                 ; 0x13cf 9a +st3 -> (20,0x0be7) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x0419 (XL1628)
        DD      FAR PTR @Op18_1936$qnv        ; 0x13db DD +st3 (XL1628 X-plane)
        DB 087h    ; 0x0424 (XL1628)
        DB 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h ; 0x13e0
        DB 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x13f0; st5@0x13fd (18,0x13db) RAW/DEBT
FN13ff:
@Op18_13ff$qnv:
        DB 08ch                                        ; 0x13ff
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 022h, 000h ; 0x1400
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x140c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh          ; 0x1411; st2@0x1412 (18,0x12e2) RAW/DEBT; st5@0x1415 (18,0x13e9) RAW/DEBT
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x1417 9a +st3 -> (40,0x0000) EMITTED
        DB 066h, 0c7h, 006h, 034h                      ; 0x141c
        DB 05ah, 000h, 000h, 000h, 000h, 06ah, 018h    ; 0x1420
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x1427 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h                      ; 0x142c
        DB 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 01bh, 0c7h, 046h, 0e8h, 00eh, 000h, 0c4h, 05eh ; 0x1430; e8 -> 0x144c intra-cell
        DB 0fah, 026h, 0c7h, 047h, 003h, 000h, 000h, 026h, 0c7h, 047h, 001h, 080h, 019h, 0c7h, 046h, 0e8h ; 0x1440; st2@0x1445 (18,0x1978) RAW/DEBT; e8 -> 0x1458 intra-cell
        DB 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 016h, 03eh, 05ah, 0a3h, 03ch ; 0x1450
        DB 05ah, 06ah, 000h, 066h, 06ah, 000h, 0ffh, 036h, 03eh, 05ah, 0ffh, 036h, 03ch, 05ah, 00eh, 0e8h ; 0x1460; e8 -> 0x12f7 intra-cell
        DB 085h, 0feh, 083h, 0c4h, 00ah, 066h, 0a1h, 03ch, 05ah, 066h, 0a3h, 038h, 05ah, 08bh, 046h, 0dch ; 0x1470
        DB 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1480
FN148b:
@Op18_148b$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x148b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1490
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1498 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h                            ; 0x149d
        DB 006h, 066h, 03bh, 006h, 034h, 05ah, 074h, 03fh, 066h, 08bh, 046h, 006h, 066h, 0a3h, 034h, 05ah ; 0x14a0
        DB 066h, 083h, 03eh, 034h, 05ah, 000h, 074h, 027h, 0ffh, 036h, 036h, 05ah, 0ffh, 036h, 034h, 05ah ; 0x14b0
        CALL    FAR PTR @Op38_0fdb$qnv                 ; 0x14c0 9a +st3 -> (38,0x0fdb) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h ; 0x14c5
        DB 07eh, 0fah, 000h, 074h, 008h, 066h, 08bh, 046h, 0fah, 066h, 0a3h, 038h, 05ah, 0ebh, 008h, 066h ; 0x14d0
        DB 0a1h, 03ch, 05ah, 066h, 0a3h, 038h, 05ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x14e0
FN14ee:
        DB 08ch, 0d0h                                  ; 0x14ee
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x14f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x14fa 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh                                        ; 0x14ff
        DB 076h, 008h, 0ffh, 076h, 006h                ; 0x1500
        CALL    FAR PTR @Op38_0fdb$qnv                 ; 0x1505 9a +st3 -> (38,0x0fdb) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh          ; 0x150a
        DB 0cbh                                        ; 0x1510
FN1511:
@Op18_1511$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1511
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x151e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c1h, 0ffh, 083h, 0c4h, 004h ; 0x1523; e8 -> 0x14ee intra-cell
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 012h, 0c4h, 05eh, 0fah ; 0x1530
        DB 026h, 08bh, 057h, 016h, 026h, 08bh, 047h, 014h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h ; 0x1540
        DB 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1550
FN155a:
@Op18_155a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x155a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h    ; 0x1560
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1567 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh                      ; 0x156c
        DB 076h, 006h, 00eh, 0e8h, 09bh, 0ffh, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h ; 0x1570; e8 -> 0x1511 intra-cell
        DB 083h, 07eh, 0fah, 000h, 074h, 00eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x1580
        CALL    FAR PTR @Op20_0f74$qnv                 ; 0x158c 9a +st3 -> (20,0x0f74) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1591
FN159b:
@Op18_159b$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x159b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x15a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x15a8 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch                            ; 0x15ad
        DB 0ffh, 076h, 00ah, 00eh, 0e8h, 05ah, 0ffh, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x15b0; e8 -> 0x1511 intra-cell
        DB 066h, 083h, 07eh, 0fah, 000h, 074h, 014h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h ; 0x15c0
        DB 0ffh, 076h, 006h                            ; 0x15d0
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x15d3 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x15d8
        DB 04dh, 0cbh                                  ; 0x15e0
FN15e2:
@Op18_15e2$qnv:                         ; mint @ 0x15e2 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0627 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x15ee 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x15f3
FN15f7:
@Op18_15f7$qnv:                         ; mint @ 0x15f7 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh    ; 0x063c (XL1628)
        DB 0d8h, 033h, 0c0h                            ; 0x1600
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1603 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1608
FN160c:
@Op18_160c$qnv:                         ; mint @ 0x160c (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h    ; 0x0651 (XL1628)
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1610
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1618 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh                            ; 0x161d
        DB 0cbh                                        ; 0x1620

; DEBT rows:
;   0x13db st3 -> (18,0x1936)
;   0x13fd st5 -> (18,0x13db)
;   0x1412 st2 -> (18,0x12e2)
;   0x1415 st5 -> (18,0x13e9)
;   0x1445 st2 -> (18,0x1978)

SEG18C  ENDS
        END
