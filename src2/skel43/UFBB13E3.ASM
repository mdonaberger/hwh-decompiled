; UFBB13E3.ASM - UNLOCK.EXE ord-25 cell [0x0fbb,0x13e3) (1064 B of 7999; seg 25 gid 0x10c0, census).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 7,999; fixup TABLES DIFFER (228/228 records, identical soffset sets; 7 far-call targets shifted per binary: H -> 0x0bc6, 0x0974, 0x07ed, 0x3837, 0x18e5, 0x18e5, 0x18e5, U -> 0x0bbd, 0x092c, 0x07a5, 0x376f, 0x189d, 0x189d, 0x189d); data differs at 304 B in 101 clusters of the per-binary DGROUP-immediate class (
;         [0x01c5,0x01cb) [0x0218,0x021a) [0x0316,0x0318) [0x0349,0x034b)
;         [0x0363,0x0365) [0x03d9,0x03db) [0x043c,0x043e) [0x08c6,0x08c8)
;         [0x0910,0x0916) [0x0995,0x0997) [0x09ae,0x09b7) [0x09ef,0x09f1)
;         [0x0a2c,0x0a2e) [0x0a60,0x0a62) [0x0a97,0x0a99) [0x0ac1,0x0ac3)
;         [0x0aee,0x0af0) [0x0b25,0x0b2b) [0x0b59,0x0b5f) [0x0b84,0x0b8a)
;         [0x0bd2,0x0bd4) [0x0f46,0x0f58) [0x0f79,0x0f7b) [0x1037,0x1039)
;         [0x105a,0x1067) [0x108d,0x109c) [0x10a6,0x10ac) [0x10ca,0x10d0)
;         [0x10ee,0x10f4) [0x10fe,0x1104) [0x110e,0x1114) [0x111e,0x1124)
;         [0x1167,0x1174) [0x117f,0x1195) [0x11a0,0x11a2) [0x1212,0x1218)
;         [0x1277,0x1279) [0x128e,0x1290) [0x12b9,0x12bb) [0x1315,0x1317)
;         [0x135f,0x1361) [0x13a9,0x13ab) [0x13f6,0x13f8) [0x1488,0x148a)
;         [0x150a,0x150c) [0x151e,0x1520) [0x1533,0x153f) [0x156c,0x156e)
;         [0x159e,0x15b9) [0x15cb,0x15d0) [0x15eb,0x15f0) [0x1603,0x1608)
;         [0x1635,0x163a) [0x1648,0x1655) [0x1660,0x1676) [0x1681,0x168c)
;         [0x169d,0x16a3) [0x16ad,0x16b3) [0x16dc,0x16de) [0x16f0,0x16f2)
;         [0x170f,0x1711) [0x1733,0x1735) [0x1747,0x1749) [0x1768,0x176a)
;         [0x1784,0x1786) [0x1809,0x180b) [0x181e,0x1820) [0x1836,0x1838)
;         [0x184f,0x1851) [0x1879,0x187b) [0x1893,0x1895) [0x18ac,0x18ae)
;         [0x18c1,0x18c3) [0x18d9,0x18db) [0x18f2,0x18f4) [0x190c,0x190e)
;         [0x193f,0x1941) [0x195b,0x195d) [0x197c,0x1982) [0x19c7,0x19c9)
;         [0x1a01,0x1a03) [0x1bc7,0x1bc9) [0x1be4,0x1be6) [0x1bfd,0x1bff)
;         [0x1c25,0x1c27) [0x1c79,0x1c7b) [0x1caa,0x1cac) [0x1cc7,0x1cc9)
;         [0x1cee,0x1cf0) [0x1d3c,0x1d3e) [0x1d60,0x1d62) [0x1d93,0x1d95)
;         [0x1da9,0x1dab) [0x1dcc,0x1dce) [0x1ddf,0x1de1) [0x1df6,0x1df8)
;         [0x1e1a,0x1e1c) [0x1ee6,0x1ef3) [0x1efd,0x1f03) [0x1f0e,0x1f1b)
;         [0x1f26,0x1f33)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 74 fns (1E-class) 6,562 B + 20 runs 1,437 B = 7,999 checksum-true (both binaries, identical span tables); 228 fixups by-tgt 1:96 11:13 19:4 20:17 21:22 22:5 23:1 25:10 31:1 35:5 36:3 37:29 4:1 IMP:21; by-stype st2 1 / st3 223 / st5 4; 223 far-call sites.; 21 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 a241f3f56d2ca5f942e6bedcfeaa0958 fixups 49 span 1064 B
; DEBT CLASSES: st3 -> (1,*) CRT x96, (11,*) x13, (19,*) x4, (20,*) x17, (21,*) x22, (22,*) x5, (23,*) x1, (31,*) x1, (35,*) x5, (36,*) x3, (37,*) x29, (4,*) x1, (IMP,*) x18 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op25_* set); IMP:x21 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; 8 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x4 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG25C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PB2F pad (now SEG23C..SEG24C; ticket 001-exe-w8, the PB2F tail shrink) and before the SEG26C cells; DEF ordinal 25 by first appearance); BYTE SEGDEF at the 0x0fbb start; mints 1 (the EXT43 @Op25_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op19_0000$qnv:FAR
        EXTRN   @Op19_003a$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_4831$qnv:FAR
        EXTRN   @Op20_03ad$qnv:FAR
        EXTRN   @Op20_047d$qnv:FAR
        EXTRN   @Op20_0499$qnv:FAR
        EXTRN   @Op20_04c9$qnv:FAR
        EXTRN   @Op20_0b82$qnv:FAR
        EXTRN   @Op20_0be7$qnv:FAR
        EXTRN   @Op20_0d9f$qnv:FAR
        EXTRN   @Op20_0e39$qnv:FAR
        EXTRN   @Op20_1798$qnv:FAR
        EXTRN   @Op20_17ad$qnv:FAR
        EXTRN   @Op20_19ce$qnv:FAR
        EXTRN   @Op21_1a82$qnv:FAR
        EXTRN   @Op21_1ab9$qnv:FAR
        EXTRN   @Op21_1b2a$qnv:FAR
        EXTRN   @Op21_1d2d$qnv:FAR
        EXTRN   @Op31_376f$qnv:FAR
        EXTRN   @Op35_07a5$qnv:FAR
        EXTRN   @Op37_0404$qnv:FAR

        PUBLIC  @Op25_1302$qnv
        PUBLIC  @Op25_0fbb$qnv
        PUBLIC  @Op25_11ff$qnv
        PUBLIC  @Op25_1224$qnv
        PUBLIC  @Op25_123d$qnv
        PUBLIC  @Op25_134c$qnv

SEG25C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG25C

FN0fbb:
@Op25_0fbb$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x0fbb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0fc0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0fc7 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 00eh, 0e8h                      ; 0x0fcc; e8 -> 0x0f96 cross-cell
        DB 0c4h, 0ffh, 083h, 0c4h, 002h                ; 0x0fd0
        CALL    FAR PTR @Op35_07a5$qnv                 ; 0x0fd5 9a +st3 -> (35,0x07a5) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0fda
FN0fde:
        DB 08ch, 0d0h                                  ; 0x0fde
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0fe0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0fea 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h                                        ; 0x0fef
        DB 0ffh, 076h, 006h                            ; 0x0ff0
        CALL    FAR PTR @Op37_0404$qnv                 ; 0x0ff3 9a +st3 -> (37,0x0404) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0ffh, 076h, 006h    ; 0x0ff8
        CALL    FAR PTR @Op31_376f$qnv                 ; 0x0fff 9a +st3 -> (31,0x376f) EMITTED
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 00ah, 08bh, 056h, 008h, 08bh, 046h ; 0x1004
        DB 006h, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh, 000h ; 0x1010
FN101e:
        DB 08ch, 0d0h                                  ; 0x101e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x1020
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x102b 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00eh, 066h, 083h, 03eh, 0fah, 059h, 000h, 075h, 058h, 0ffh, 076h, 012h, 0ffh ; 0x1030
        DB 076h, 010h, 056h, 08dh, 046h, 006h, 08ch, 0d2h, 0b9h, 008h, 000h ; 0x1040
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x104b 9a +st3 -> (1,0x4831) EMITTED
        CALL    FAR PTR @Op20_0b82$qnv                 ; 0x1050 9a +st3 -> (20,0x0b82) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 016h, 000h, 05ah, 0a3h, 0feh, 059h, 0ffh ; 0x1055
        DB 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h    ; 0x1060
        CALL    FAR PTR @Op20_1798$qnv                 ; 0x1067 9a +st3 -> (20,0x1798) EMITTED
        DB 083h, 0c4h, 004h, 0ffh                      ; 0x106c
        DB 076h, 012h, 0ffh, 076h, 010h, 056h, 08dh, 046h, 006h, 08ch, 0d2h, 0b9h, 008h, 000h ; 0x1070
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x107e 9a +st3 -> (1,0x4831) EMITTED
        CALL    FAR PTR @Op20_0b82$qnv                 ; 0x1083 9a +st3 -> (20,0x0b82) EMITTED
        DB 083h, 0c4h, 00eh, 089h, 016h, 0fch, 059h, 0a3h ; 0x1088
        DB 0fah, 059h, 0ebh, 078h, 0ffh, 036h, 0fch, 059h, 0ffh, 036h, 0fah, 059h ; 0x1090
        CALL    FAR PTR @Op20_17ad$qnv                 ; 0x109c 9a +st3 -> (20,0x17ad) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h ; 0x10a1
        CALL    FAR PTR @Op20_17ad$qnv                 ; 0x10ac 9a +st3 -> (20,0x17ad) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 056h, 08dh, 046h, 006h, 08ch, 0d2h ; 0x10b1
        DB 0b9h, 008h, 000h                            ; 0x10c0
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x10c3 9a +st3 -> (1,0x4831) EMITTED
        DB 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h ; 0x10c8
        CALL    FAR PTR @Op20_0d9f$qnv                 ; 0x10d0 9a +st3 -> (20,0x0d9f) EMITTED
        DB 083h, 0c4h, 012h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 056h, 08dh ; 0x10d5
        DB 046h, 006h, 08ch, 0d2h, 0b9h, 008h, 000h    ; 0x10e0
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x10e7 9a +st3 -> (1,0x4831) EMITTED
        DB 0ffh, 036h, 0fch, 059h                      ; 0x10ec
        DB 0ffh, 036h, 0fah, 059h                      ; 0x10f0
        CALL    FAR PTR @Op20_0d9f$qnv                 ; 0x10f4 9a +st3 -> (20,0x0d9f) EMITTED
        DB 083h, 0c4h, 012h, 0ffh, 036h, 000h, 05ah    ; 0x10f9
        DB 0ffh, 036h, 0feh, 059h                      ; 0x1100
        CALL    FAR PTR @Op20_1798$qnv                 ; 0x1104 9a +st3 -> (20,0x1798) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 036h, 0fch, 059h    ; 0x1109
        DB 0ffh, 036h, 0fah, 059h                      ; 0x1110
        CALL    FAR PTR @Op20_1798$qnv                 ; 0x1114 9a +st3 -> (20,0x1798) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 036h, 000h, 05ah    ; 0x1119
        DB 0ffh, 036h, 0feh, 059h, 016h, 08dh, 046h, 0f8h, 050h ; 0x1120
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x1129 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h                                  ; 0x112e
        DB 008h, 016h, 08dh, 046h, 006h, 050h          ; 0x1130
        CALL    FAR PTR @Op20_19ce$qnv                 ; 0x1136 9a +st3 -> (20,0x19ce) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh                ; 0x113b
        DB 046h, 0f8h, 050h                            ; 0x1140
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x1143 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 08dh, 066h, 0feh, 01fh ; 0x1148
        DB 05dh, 04dh, 0cbh                            ; 0x1150
FN1153:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1153
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x115f 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 0feh, 059h, 000h, 074h, 019h, 0ffh, 036h, 000h, 05ah ; 0x1164
        DB 0ffh, 036h, 0feh, 059h                      ; 0x1170
        CALL    FAR PTR @Op20_0be7$qnv                 ; 0x1174 9a +st3 -> (20,0x0be7) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0c7h, 006h, 0feh    ; 0x1179
        DB 059h, 000h, 000h, 000h, 000h, 066h, 083h, 03eh, 0fah, 059h, 000h, 074h, 019h, 0ffh, 036h, 0fch ; 0x1180
        DB 059h, 0ffh, 036h, 0fah, 059h                ; 0x1190
        CALL    FAR PTR @Op20_0be7$qnv                 ; 0x1195 9a +st3 -> (20,0x0be7) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0c7h, 006h          ; 0x119a
        DB 0fah, 059h, 000h, 000h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x11a0
FN11aa:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x11aa
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x11b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x11b6 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h                ; 0x11bb
        DB 074h, 007h, 066h, 083h, 07eh, 00ah, 000h, 075h, 015h, 066h, 08bh, 046h, 006h, 066h, 03bh, 046h ; 0x11c0
        DB 00ah, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh ; 0x11d0
        DB 006h, 026h, 0c4h, 01fh, 066h, 026h, 08bh, 007h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 066h, 026h ; 0x11e0
        DB 03bh, 007h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x11f0
FN11ff:
@Op25_11ff$qnv:
        DB 08ch                                        ; 0x11ff
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1200
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x120b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 036h, 0bch, 059h, 0ffh, 036h, 0bah, 059h ; 0x1210
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x1218 9a ff ff 00 00 - st3 -> (25,0x123d) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 004h                            ; 0x121d
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1220
FN1224:
@Op25_1224$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1224
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1230 9a +st3 -> (1,0x41cb) EMITTED
        DB 00eh, 0e8h, 01ah, 0ffh, 01fh, 05dh, 04dh, 0cbh ; 0x1235; e8 -> 0x1153 intra-cell
FN123d:
@Op25_123d$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x123d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x1240
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x124a 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x124f
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x1250
        CALL    FAR PTR @Op20_04c9$qnv                 ; 0x1256 9a +st3 -> (20,0x04c9) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 0f0h                ; 0x125b
        DB 083h, 0feh, 008h, 07fh, 009h                ; 0x1260
        CALL    FAR PTR @Op20_0499$qnv                 ; 0x1265 9a +st3 -> (20,0x0499) EMITTED
        DB 03bh, 0c6h, 075h, 01eh                      ; 0x126a
        CALL    FAR PTR @Op20_047d$qnv                 ; 0x126e 9a +st3 -> (20,0x047d) EMITTED
        DB 052h, 050h, 0c4h, 01eh, 038h, 05ah, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h ; 0x1273
        DB 006h, 00eh, 0e8h, 025h, 0ffh, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 056h, 0c4h, 01eh, 038h, 05ah ; 0x1280; e8 -> 0x11aa intra-cell
        DB 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h, 056h, 066h, 06ah, 000h ; 0x1290
        CALL    FAR PTR @Op20_03ad$qnv                 ; 0x129c 9a +st3 -> (20,0x03ad) EMITTED
        DB 083h, 0c4h, 00ah, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x12a1
        CALL    FAR PTR @Op20_0e39$qnv                 ; 0x12af 9a +st3 -> (20,0x0e39) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 01eh, 038h, 05ah, 026h, 0ffh, 077h, 008h, 026h ; 0x12b4
        DB 0ffh, 077h, 006h, 056h, 08dh, 046h, 0f6h, 08ch, 0d2h, 0b9h, 008h, 000h ; 0x12c0
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x12cc 9a +st3 -> (1,0x4831) EMITTED
        DB 00eh, 0e8h, 049h, 0fdh, 083h, 0c4h, 00eh, 0b0h, 001h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x12d1; e8 -> 0x101e intra-cell
        DB 04dh, 0cbh, 0b0h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x12e0
FN12ec:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x12ec
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x12f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x12f8 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh                            ; 0x12fd
        DB 0cbh, 000h                                  ; 0x1300
FN1302:
@Op25_1302$qnv:                          ; = FN1302 (the SEG25C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1302
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x130f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a0h, 0a0h, 017h, 050h                      ; 0x1314
        CALL    FAR PTR @Op21_1d2d$qnv                 ; 0x1318 9a +st3 -> (21,0x1d2d) EMITTED
        DB 083h, 0c4h, 002h                            ; 0x131d
        DB 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 006h    ; 0x1320
        CALL    FAR PTR @Op21_1a82$qnv                 ; 0x1327 9a +st3 -> (21,0x1a82) EMITTED
        DB 083h, 0c4h, 006h, 089h                      ; 0x132c
        DB 056h, 0fch, 089h, 046h, 0fah, 06ah, 001h    ; 0x1330
        CALL    FAR PTR @Op21_1d2d$qnv                 ; 0x1337 9a +st3 -> (21,0x1d2d) EMITTED
        DB 083h, 0c4h, 002h, 08bh                      ; 0x133c
        DB 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1340
FN134c:
@Op25_134c$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x134c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1350
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1359 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a0h, 0a0h                                  ; 0x135e
        DB 017h, 050h                                  ; 0x1360
        CALL    FAR PTR @Op21_1d2d$qnv                 ; 0x1362 9a +st3 -> (21,0x1d2d) EMITTED
        DB 083h, 0c4h, 002h, 0ffh, 076h, 00ah, 066h, 0ffh, 076h ; 0x1367
        DB 006h                                        ; 0x1370
        CALL    FAR PTR @Op21_1ab9$qnv                 ; 0x1371 9a +st3 -> (21,0x1ab9) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 06ah ; 0x1376
        DB 001h                                        ; 0x1380
        CALL    FAR PTR @Op21_1d2d$qnv                 ; 0x1381 9a +st3 -> (21,0x1d2d) EMITTED
        DB 083h, 0c4h, 002h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh ; 0x1386
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x1390
FN1396:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1396
        DB 0b8h, 004h, 000h                            ; 0x13a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x13a3 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a0h, 0a0h, 017h, 050h                      ; 0x13a8
        CALL    FAR PTR @Op21_1d2d$qnv                 ; 0x13ac 9a +st3 -> (21,0x1d2d) EMITTED
        DB 083h, 0c4h, 002h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 006h ; 0x13b1
        CALL    FAR PTR @Op21_1b2a$qnv                 ; 0x13be 9a +st3 -> (21,0x1b2a) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 06ah, 001h ; 0x13c3
        CALL    FAR PTR @Op21_1d2d$qnv                 ; 0x13ce 9a +st3 -> (21,0x1d2d) EMITTED
        DB 083h, 0c4h, 002h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh ; 0x13d3
        DB 05dh, 04dh, 0cbh                            ; 0x13e0

SEG25C  ENDS
        END
