; U00004CE.ASM - UNLOCK.EXE ord-18 cell [0x0000,0x04ce) (1230 B of 6628; seg 18 gid 0x1088, census).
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
; zone md5 dbc669137c10e94756eac4381c756f4c fixups 42 span 1230 B
; DEBT CLASSES: st3 -> (1,*) CRT x73, (10,*) x2, (11,*) x2, (17,*) x8, (19,*) x3, (20,*) x10, (21,*) x6, (22,*) x9, (23,*) x2, (25,*) x4, (29,*) x2, (30,*) x1, (31,*) x2, (33,*) x2, (35,*) x2, (36,*) x7, (37,*) x17, (38,*) x11, (4,*) x4, (40,*) x1, (5,*) x12, (6,*) x1, (IMP,*) x3 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op18_* set); IMP:x5 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; 8 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x4 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG18C group in both EXE RSPs target-offset order (this chain slots between the SEG17C cells and the SEG19C cells; DEF ordinal 18 by first appearance; the S43PB2D pad retires - SEG18C was its only coverage); WORD SEGDEF at the 0x0000 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        PUBLIC  @Op18_04b9$qnv, @Op18_04a4$qnv, @Op18_045d$qnv, @Op18_0448$qnv, @Op18_03fd$qnv, @Op18_01e6$qnv, @Op18_013e$qnv, @Op18_0105$qnv
        PUBLIC  @Op18_0091$qnv
        PUBLIC  @Op18_00b9$qnv
        PUBLIC  @Op18_00f0$qnv

        EXTRN   @Op10_1e29$qnv:FAR
        EXTRN   @Op17_020c$qnv:FAR
        EXTRN   @Op17_0252$qnv:FAR
        EXTRN   @Op17_0298$qnv:FAR
        EXTRN   @Op17_0388$qnv:FAR
        EXTRN   @Op17_065d$qnv:FAR
        EXTRN   @Op17_1bbe$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_0e11$qnv:FAR
        EXTRN   @Op21_0000$qnv:FAR
        EXTRN   @Op21_017a$qnv:FAR
        EXTRN   @Op25_11ff$qnv:FAR
        EXTRN   @Op25_123d$qnv:FAR
        EXTRN   @Op30_03c4$qnv:FAR
        EXTRN   @Op31_615f$qnv:FAR
        EXTRN   @Op33_0649$qnv:FAR
        EXTRN   @Op33_0da1$qnv:FAR
        EXTRN   @Op36_0f10$qnv:FAR
        EXTRN   @Op37_162f$qnv:FAR
        EXTRN   @Op4_1c51$qnv:FAR
        EXTRN   @Op5_0021$qnv:FAR
        EXTRN   @Op5_0048$qnv:FAR
        EXTRN   @Op5_1321$qnv:FAR
        EXTRN   @Op5_29d5$qnv:FAR
        EXTRN   @Op5_2a61$qnv:FAR
        EXTRN   @Op5_2aaf$qnv:FAR

SEG18C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG18C

FN0000:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000d 9a +st3 -> (1,0x41cb) EMITTED
        DB 080h, 07eh, 00ah, 000h, 075h, 04ch, 0c7h, 046h, 0fch, 0e7h, 003h, 0c4h, 01eh, 038h ; 0x0012
        DB 05ah, 066h, 026h, 083h, 07fh, 006h, 000h, 074h, 014h, 0c4h, 01eh, 038h, 05ah, 026h, 0ffh, 077h ; 0x0020
        DB 008h, 026h, 0ffh, 077h, 006h                ; 0x0030
        CALL    FAR PTR @Op37_162f$qnv                 ; 0x0035 9a +st3 -> (37,0x162f) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0fch          ; 0x003a
        CALL    FAR PTR @Op33_0649$qnv                 ; 0x0040 9a +st3 -> (33,0x0649) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 01eh, 038h, 05ah, 026h, 089h, 057h, 008h ; 0x0045
        DB 026h, 089h, 047h, 006h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0050
        CALL    FAR PTR @Op25_123d$qnv                 ; 0x005a 9a +st3 -> (25,0x123d) EMITTED
        DB 083h                                        ; 0x005f
        DB 0c4h, 004h, 0ebh, 026h, 0c4h, 01eh, 038h, 05ah, 066h, 026h, 083h, 07fh, 006h, 000h, 074h, 01ah ; 0x0060
        DB 0c4h, 01eh, 038h, 05ah, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h, 0ffh, 076h, 008h, 0ffh ; 0x0070
        DB 076h, 006h                                  ; 0x0080
        CALL    FAR PTR @Op20_0e11$qnv                 ; 0x0082 9a +st3 -> (20,0x0e11) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0087
        DB 0cbh                                        ; 0x0090
FN0091:
@Op18_0091$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0091
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x009d 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah, 046h, 006h, 050h, 0ffh, 036h, 0bch, 059h, 0ffh, 036h, 0bah, 059h, 00eh, 0e8h ; 0x00a2; e8 -> 0x0000 intra-cell
        DB 04eh, 0ffh, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x00b0
FN00b9:
@Op18_00b9$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x00b9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x00c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00c5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 014h, 0ffh, 076h, 012h          ; 0x00ca
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 06ah, 006h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x00d0
        DB 008h, 0ffh, 076h, 006h                      ; 0x00e0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x00e4 9a ff ff 00 00 - st3 -> (18,0x188d) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 012h, 01fh, 05dh, 04dh, 0cbh    ; 0x00e9
FN00f0:
@Op18_00f0$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x00f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00fc 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0101
FN0105:
@Op18_0105$qnv:                         ; mint @ 0x0105 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h    ; 0x0105 (XL1628)
        DB 0c0h                                        ; 0x0110
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0111 9a +st3 -> (1,0x41cb) EMITTED
        DB 068h, 080h, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 012h ; 0x0116
        DB 026h, 0ffh, 077h, 010h                      ; 0x0120
        CALL    FAR PTR @Op33_0da1$qnv                 ; 0x0124 9a +st3 -> (33,0x0da1) EMITTED
        DB 083h, 0c4h, 006h, 0ffh, 076h, 008h, 0ffh    ; 0x0129
        DB 076h, 006h                                  ; 0x0130
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0132 9a ff ff 00 00 - st3 -> (18,0x18ea) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x0137
FN013e:
@Op18_013e$qnv:                         ; mint @ 0x013e (XL1628 provider round)
        DB 08ch, 0d0h    ; 0x013e (XL1628)
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x0140
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x014b 9a +st3 -> (1,0x41cb) EMITTED
        DB 080h, 03eh, 0d1h, 059h, 000h, 075h, 00ch, 06ah, 005h ; 0x0150
        CALL    FAR PTR @Op10_1e29$qnv                 ; 0x0159 9a +st3 -> (10,0x1e29) EMITTED
        DB 083h, 0c4h                                  ; 0x015e
        DB 002h, 0ebh, 07ch, 0c7h, 046h, 0f2h, 000h, 000h, 066h, 0c7h, 046h, 0f4h, 000h, 000h, 000h, 000h ; 0x0160
        DB 080h, 03eh, 0c4h, 00ch, 000h, 074h, 045h, 080h, 03eh, 0a8h, 059h, 000h, 074h, 014h, 01eh, 068h ; 0x0170
        DB 0a9h, 059h, 066h, 0ffh, 076h, 00ah          ; 0x0180
        CALL    FAR PTR @Op36_0f10$qnv                 ; 0x0186 9a +st3 -> (36,0x0f10) EMITTED
        DB 083h, 0c4h, 008h, 00ah, 0c0h                ; 0x018b
        DB 074h, 02ah, 016h, 08dh, 046h, 0fdh, 050h, 016h, 08dh, 046h, 0f2h, 050h, 066h, 0ffh, 076h, 00ah ; 0x0190
        CALL    FAR PTR @Op5_0048$qnv                  ; 0x01a0 9a +st3 -> (5,0x0048) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 056h, 0fah, 089h, 046h, 0f8h, 080h, 07eh ; 0x01a5
        DB 0fdh, 000h, 074h, 008h, 066h, 08bh, 046h, 0f8h, 066h, 089h, 046h, 0f4h, 0ffh, 076h, 0f6h, 0ffh ; 0x01b0
        DB 076h, 0f4h                                  ; 0x01c0
        CALL    FAR PTR @Op5_1321$qnv                  ; 0x01c2 9a +st3 -> (5,0x1321) EMITTED
        DB 083h, 0c4h, 004h, 083h, 07eh, 0f2h, 000h, 074h, 005h ; 0x01c7
        DB 0ffh, 076h, 0f2h, 0ebh, 002h, 06ah, 002h    ; 0x01d0
        CALL    FAR PTR @Op10_1e29$qnv                 ; 0x01d7 9a +st3 -> (10,0x1e29) EMITTED
        DB 083h, 0c4h, 002h, 08dh                      ; 0x01dc
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x01e0
FN01e6:
@Op18_01e6$qnv:                         ; mint @ 0x01e6 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h    ; 0x01e6 (XL1628)
        DB 0b8h, 01eh, 000h                            ; 0x01f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x01f3 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 012h, 08bh, 07eh, 014h ; 0x01f8
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x0200
        DB 001h, 026h, 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 080h, 03eh, 0d1h, 059h, 000h, 075h, 009h, 05fh ; 0x0210
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 066h, 08bh, 046h, 00ah, 066h, 0a3h, 0d2h, 059h ; 0x0220
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0e0h, 066h, 08bh, 046h, 00eh, 066h, 089h, 046h, 0e4h ; 0x0230
        DB 089h, 076h, 0e8h, 089h, 07eh, 0eah, 083h, 03eh, 0d8h, 059h, 000h, 075h, 015h, 056h, 066h, 0ffh ; 0x0240; e8 -> 0x80ce cross-cell
        DB 076h, 00ah                                  ; 0x0250
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0252 9a ff ff 00 00 - st3 -> (18,0x0bb0) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 006h, 089h, 056h, 0f8h, 089h, 046h, 0f6h ; 0x0257
        DB 0ebh, 008h, 066h, 0c7h, 046h, 0f6h, 000h, 000h, 000h, 000h, 066h, 083h, 07eh, 0f6h, 000h, 074h ; 0x0260
        DB 016h, 0c4h, 05eh, 0f6h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h ; 0x0270
        CALL    FAR PTR @Op17_065d$qnv                 ; 0x027c 9a +st3 -> (17,0x065d) EMITTED
        DB 083h, 0c4h, 004h, 0e9h, 06dh, 001h, 0c6h, 046h, 0f5h, 000h, 080h, 07eh, 0f5h, 000h, 075h ; 0x0281
        DB 072h, 066h, 0ffh, 076h, 00ah                ; 0x0290
        CALL    FAR PTR @Op5_0021$qnv                  ; 0x0295 9a +st3 -> (5,0x0021) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0f2h          ; 0x029a
        DB 089h, 046h, 0f0h, 066h, 083h, 07eh, 0f0h, 000h, 074h, 059h, 080h, 03eh, 0d1h, 059h, 000h, 074h ; 0x02a0
        DB 052h, 016h, 08dh, 046h, 0e0h, 050h, 0ffh, 076h, 0f2h, 0ffh, 076h, 0f0h ; 0x02b0
        CALL    FAR PTR @Op17_020c$qnv                 ; 0x02bc 9a +st3 -> (17,0x020c) EMITTED
        DB 083h, 0c4h, 008h, 088h, 046h, 0f5h, 080h, 07eh, 0f5h, 000h, 075h, 01bh, 057h, 056h, 066h ; 0x02c1
        DB 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 0f2h, 0ffh, 076h, 0f0h ; 0x02d0
        CALL    FAR PTR @Op5_2a61$qnv                  ; 0x02dd 9a +st3 -> (5,0x2a61) EMITTED
        DB 083h, 0c4h, 010h, 088h, 046h, 0f5h, 080h, 07eh, 0f5h, 000h, 075h, 015h, 066h, 0ffh ; 0x02e2
        DB 076h, 00ah, 0ffh, 076h, 0f2h, 0ffh, 076h, 0f0h ; 0x02f0
        CALL    FAR PTR @Op17_1bbe$qnv                 ; 0x02f8 9a +st3 -> (17,0x1bbe) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x02fd
        DB 088h, 046h, 0f5h, 080h, 07eh, 0f5h, 000h, 075h, 005h ; 0x0300
        CALL    FAR PTR @Op5_29d5$qnv                  ; 0x0309 9a +st3 -> (5,0x29d5) EMITTED
        DB 080h, 07eh                                  ; 0x030e
        DB 0f5h, 000h, 075h, 036h, 066h, 0ffh, 076h, 00ah ; 0x0310
        CALL    FAR PTR @Op31_615f$qnv                 ; 0x0318 9a +st3 -> (31,0x615f) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x031d
        DB 089h, 056h, 0eeh, 089h, 046h, 0ech, 066h, 083h, 07eh, 0ech, 000h, 074h, 01dh, 080h, 03eh, 0d1h ; 0x0320
        DB 059h, 000h, 074h, 016h, 016h, 08dh, 046h, 0e0h, 050h, 0ffh, 076h, 0eeh, 0ffh, 076h, 0ech ; 0x0330
        CALL    FAR PTR @Op17_0252$qnv                 ; 0x033f 9a +st3 -> (17,0x0252) EMITTED
        DB 083h, 0c4h, 008h, 088h, 046h, 0f5h, 080h, 07eh, 0f5h, 000h, 00fh, 085h ; 0x0344
        DB 08fh, 000h, 066h, 083h, 03eh, 002h, 05ah, 000h, 00fh, 084h, 085h, 000h, 066h, 0ffh, 076h, 00ah ; 0x0350
        DB 0ffh, 036h, 004h, 05ah, 0ffh, 036h, 002h, 05ah ; 0x0360
        CALL    FAR PTR @Op30_03c4$qnv                 ; 0x0368 9a +st3 -> (30,0x03c4) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x036d
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 064h, 080h, 03eh, 0d1h ; 0x0370
        DB 059h, 000h, 074h, 05dh, 0c4h, 05eh, 0fah, 026h, 08bh, 007h, 0a3h, 0a6h, 059h, 0c6h, 046h, 0f4h ; 0x0380
        DB 000h, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 010h, 000h, 074h, 01dh, 0c4h, 05eh, 0fah, 026h, 083h ; 0x0390
        DB 07fh, 00eh, 000h, 074h, 00fh, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00eh ; 0x03a0
        CALL    FAR PTR @Op4_1c51$qnv                  ; 0x03ac 9a +st3 -> (4,0x1c51) EMITTED
        DB 083h, 0c4h, 002h, 0c6h, 046h, 0f5h, 001h, 080h, 07eh, 0f4h, 000h, 075h, 023h, 080h, 07eh ; 0x03b1
        DB 0f5h, 000h, 075h, 01dh, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 00eh, 000h, 074h, 013h, 0c4h, 05eh ; 0x03c0
        DB 0fah, 026h, 0ffh, 077h, 00eh                ; 0x03d0
        CALL    FAR PTR @Op4_1c51$qnv                  ; 0x03d5 9a +st3 -> (4,0x1c51) EMITTED
        DB 083h, 0c4h, 002h, 0c6h, 046h, 0f5h          ; 0x03da
        DB 001h, 080h, 07eh, 0f5h, 000h, 075h, 00dh, 016h, 08dh, 046h, 0e0h, 050h ; 0x03e0
        CALL    FAR PTR @Op17_0298$qnv                 ; 0x03ec 9a +st3 -> (17,0x0298) EMITTED
        DB 083h, 0c4h, 004h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x03f1
FN03fd:
@Op18_03fd$qnv:                         ; mint @ 0x03fd (XL1628 provider round)
        DB 08ch, 0d0h, 090h    ; 0x03fd (XL1628)
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0400
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x040a 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x040f
        DB 057h, 08bh, 076h, 00ah, 08bh, 07eh, 00ch, 080h, 03eh, 0d1h, 059h, 000h, 074h, 021h, 08ah, 046h ; 0x0410
        DB 00eh, 050h, 057h, 056h                      ; 0x0420
        CALL    FAR PTR @Op17_0388$qnv                 ; 0x0424 9a +st3 -> (17,0x0388) EMITTED
        DB 083h, 0c4h, 006h, 088h, 046h, 0fdh, 080h    ; 0x0429
        DB 07eh, 0fdh, 000h, 075h, 00ah, 057h, 056h    ; 0x0430
        CALL    FAR PTR @Op5_2aaf$qnv                  ; 0x0437 9a +st3 -> (5,0x2aaf) EMITTED
        DB 083h, 0c4h, 004h, 05fh                      ; 0x043c
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0440
FN0448:
@Op18_0448$qnv:                         ; mint @ 0x0448 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh    ; 0x0448 (XL1628)
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x0450
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0454 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0459
FN045d:
@Op18_045d$qnv:                         ; mint @ 0x045d (XL1628 provider round)
        DB 08ch, 0d0h, 090h    ; 0x045d (XL1628)
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0460
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0469 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x046e
        CALL    FAR PTR @Op25_11ff$qnv                 ; 0x046f 9a +st3 -> (25,0x11ff) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah          ; 0x0474
        CALL    FAR PTR @Op21_017a$qnv                 ; 0x047a 9a +st3 -> (21,0x017a) EMITTED
        DB 083h                                        ; 0x047f
        DB 0c4h, 004h, 033h, 0f6h, 0ebh, 013h, 08bh, 0c6h, 0c1h, 0e0h, 003h, 005h, 008h, 05ah, 01eh, 050h ; 0x0480
        CALL    FAR PTR @Op21_0000$qnv                 ; 0x0490 9a +st3 -> (21,0x0000) EMITTED
        DB 083h, 0c4h, 004h, 046h, 03bh, 036h, 006h, 05ah, 07ch, 0e7h, 05eh ; 0x0495
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x04a0
FN04a4:
@Op18_04a4$qnv:                         ; mint @ 0x04a4 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x04a4 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x04b0 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x04b5
FN04b9:
@Op18_04b9$qnv:                         ; mint @ 0x04b9 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x04b9 (XL1628)
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x04c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x04c5 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x04ca

SEG18C  ENDS
        END
