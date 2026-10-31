; HF5A1241.ASM - HH16.EXE ord-21 cell [0x0f5a,0x1241) (743 B of 7537; seg 21 gid 0x10a0, census).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 7,537; fixup TABLES DIFFER (314/314 records, identical soffset sets; 2 far-call targets shifted per binary: H -> 0x5f30, 0x0d8b, U -> 0x5e40, 0x0d82); data differs at 436 B in 93 clusters of the per-binary DGROUP-immediate class (
;         [0x0108,0x010e) [0x013e,0x0144) [0x0153,0x0159) [0x0168,0x016e)
;         [0x018d,0x018f) [0x019d,0x019f) [0x01a7,0x01a9) [0x01b5,0x01b7)
;         [0x01e2,0x01e4) [0x01f4,0x01f6) [0x0238,0x0245) [0x02b6,0x02b8)
;         [0x02ee,0x02f0) [0x0308,0x030a) [0x0322,0x0324) [0x0343,0x0345)
;         [0x0353,0x0355) [0x0366,0x0368) [0x038b,0x039c) [0x0419,0x0427)
;         [0x0518,0x051a) [0x0541,0x0547) [0x0592,0x0594) [0x05bc,0x05be)
;         [0x0622,0x0624) [0x063e,0x0640) [0x06d1,0x06d7) [0x06f0,0x06fa)
;         [0x0745,0x075a) [0x0764,0x076e) [0x077b,0x0785) [0x0792,0x079c)
;         [0x07a9,0x07b4) [0x07d6,0x07e7) [0x0834,0x0836) [0x0f94,0x0fa2)
;         [0x0feb,0x0ff1) [0x100b,0x1011) [0x1020,0x1022) [0x1098,0x10a4)
;         [0x10ed,0x10ef) [0x113c,0x1141) [0x11a6,0x11ac) [0x11c0,0x11c2)
;         [0x11cc,0x11d6) [0x1219,0x122a) [0x1237,0x1239) [0x1254,0x125d)
;         [0x1266,0x126b) [0x1540,0x1545) [0x154d,0x1557) [0x1567,0x1569)
;         [0x1575,0x157d) [0x1588,0x158a) [0x1596,0x159e) [0x15c3,0x15cd)
;         [0x15f1,0x15fb) [0x1626,0x1630) [0x165b,0x1665) [0x1689,0x1693)
;         [0x16b7,0x16c1) [0x16e2,0x16ec) [0x170d,0x1717) [0x1761,0x1763)
;         [0x1770,0x177a) [0x179f,0x17a9) [0x17d0,0x17da) [0x1801,0x180b)
;         [0x182c,0x1836) [0x185b,0x1865) [0x188a,0x1894) [0x18cd,0x18d7)
;         [0x18fe,0x1908) [0x1932,0x193c) [0x1963,0x196d) [0x19a1,0x19ab)
;         [0x19d3,0x19dd) [0x1a05,0x1a0f) [0x1a37,0x1a41) [0x1a69,0x1a73)
;         [0x1aa1,0x1aab) [0x1ad8,0x1ae2) [0x1b12,0x1b1c) [0x1b4c,0x1b56)
;         [0x1b83,0x1b8d) [0x1bba,0x1bc4) [0x1c64,0x1c6e) [0x1c96,0x1ca0)
;         [0x1cc8,0x1cd2) [0x1cf5,0x1d06) [0x1d12,0x1d18) [0x1d23,0x1d25)
;         [0x1d44,0x1d4e)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 97 fns (1E-class) 6,633 B + 9 runs 904 B = 7,537 checksum-true (both binaries, identical span tables); 314 fixups by-tgt 1:102 10:4 11:3 16:2 17:4 18:71 19:4 20:10 21:33 23:4 25:5 26:2 29:10 31:3 33:2 36:7 37:1 38:6 4:5 40:3 5:1 IMP:32; by-stype st2 9 / st3 268 / st5 37; 191 far-call sites.; 32 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 60f50c53fb8b03f06e35fd5f6725253d fixups 55 span 743 B
; DEBT CLASSES: st3 -> (1,*) CRT x102, (10,*) x3, (11,*) x3, (16,*) x2, (17,*) x4, (18,*) x3, (19,*) x4, (20,*) x10, (23,*) x4, (25,*) x5, (29,*) x10, (31,*) x3, (33,*) x2, (36,*) x7, (37,*) x1, (38,*) x6, (4,*) x5, (40,*) x3, (5,*) x1, (IMP,*) x2 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op21_* set); IMP:x32 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; 11 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x37 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w9): TASM /ml /t; SEG21C group in both EXE RSPs target-offset order (this chain slots exactly where the S43PB2E pad was - between the SEG20C cells and the SEG22C cells; ticket 001-exe-w9, the S43PB2E retirement - SEG21C was its only coverage; DEF ordinal 21 by first appearance); WORD SEGDEF at the 0x0f5a start; mints 2 (the EXT43 @Op21_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w9, org run 20261024-1400, lane ExeW9. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op10_1cce$qnv:FAR
        EXTRN   @Op10_1ced$qnv:FAR
        EXTRN   @Op11_19cf$qnv:FAR
        EXTRN   @Op11_1a11$qnv:FAR
        EXTRN   @Op16_0000$qnv:FAR
        EXTRN   @Op16_0079$qnv:FAR
        EXTRN   @Op18_00b9$qnv:FAR
        EXTRN   @Op18_13ff$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_0000$qnv:FAR
        EXTRN   @Op20_001f$qnv:FAR
        EXTRN   @Op20_0f74$qnv:FAR
        EXTRN   @Op21_126f$qnv:FAR
        EXTRN   @Op23_0000$qnv:FAR
        EXTRN   @Op23_0110$qnv:FAR
        EXTRN   @Op23_07b5$qnv:FAR
        EXTRN   @Op23_0d8b$qnv:FAR
        EXTRN   @Op25_099b$qnv:FAR
        EXTRN   @Op25_11ff$qnv:FAR
        EXTRN   @Op25_1224$qnv:FAR
        EXTRN   @Op25_148e$qnv:FAR
        EXTRN   @Op31_0000$qnv:FAR
        EXTRN   @Op31_008b$qnv:FAR
        EXTRN   @Op31_5f30$qnv:FAR
        EXTRN   @Op33_0d1c$qnv:FAR
        EXTRN   @Op37_103c$qnv:FAR
        EXTRN   @Op38_0d24$qnv:FAR
        EXTRN   @Op38_0f01$qnv:FAR
        EXTRN   @Op38_107b$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op4_1648$qnv:FAR
        EXTRN   @Op4_165d$qnv:FAR
        EXTRN   @Op4_1b5d$qnv:FAR
        EXTRN   @Op4_1b99$qnv:FAR
        EXTRN   SETACTIVEWINDOW:FAR

        PUBLIC  @Op21_0f5a$qnv
        PUBLIC  @Op21_102a$qnv, @Op21_1205$qnv, @Op21_10ce$qnv, @Op21_1085$qnv
        PUBLIC  @Op21_10aa$qnv, @Op21_10b8$qnv

SEG21C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG21C

FN0f5a:
@Op21_0f5a$qnv:                          ; = FN0F5A (the SEG21C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x0f5a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h    ; 0x0f60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f67 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op4_1648$qnv                  ; 0x0f6c 9a +st3 -> (4,0x1648) EMITTED
        CALL    FAR PTR @Op11_19cf$qnv                 ; 0x0f71 9a +st3 -> (11,0x19cf) EMITTED
        CALL    FAR PTR @Op23_0000$qnv                 ; 0x0f76 9a +st3 -> (23,0x0000) EMITTED
        CALL    FAR PTR @Op18_13ff$qnv                 ; 0x0f7b 9a +st3 -> (18,0x13ff) EMITTED
        CALL    FAR PTR @Op10_1cce$qnv                 ; 0x0f80 9a +st3 -> (10,0x1cce) EMITTED
        DB 06ah, 002h                                  ; 0x0f85
        CALL    FAR PTR @Op25_148e$qnv                 ; 0x0f87 9a +st3 -> (25,0x148e) EMITTED
        DB 083h, 0c4h, 002h, 00ah                      ; 0x0f8c
        DB 0c0h, 074h, 01fh, 0a1h, 06ah, 015h, 089h, 046h, 0f6h, 0a1h, 06ch, 015h, 089h, 046h, 0f8h, 0a1h ; 0x0f90
        DB 06eh, 015h, 089h, 046h, 0fah, 016h, 08dh, 046h, 0f6h, 050h ; 0x0fa0
        CALL    FAR PTR @Op23_0110$qnv                 ; 0x0faa 9a +st3 -> (23,0x0110) EMITTED
        DB 083h                                        ; 0x0faf
        DB 0c4h, 004h                                  ; 0x0fb0
        CALL    FAR PTR @Op16_0000$qnv                 ; 0x0fb2 9a +st3 -> (16,0x0000) EMITTED
        CALL    FAR PTR @Op20_0000$qnv                 ; 0x0fb7 9a +st3 -> (20,0x0000) EMITTED
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0fbc 9a ff ff 00 00 - st3 -> (21,0x1085) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0fc1 9a ff ff 00 00 - st3 -> (21,0x16cf) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 089h, 046h, 0fch                            ; 0x0fc6
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0fc9 9a ff ff 00 00 - st3 -> (21,0x13ae) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0fce 9a ff ff 00 00 - st3 -> (21,0x10ce) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        CALL    FAR PTR @Op31_0000$qnv                 ; 0x0fd3 9a +st3 -> (31,0x0000) EMITTED
        CALL    FAR PTR @Op31_5f30$qnv                 ; 0x0fd8 9a +st3 -> (31,0x5f30) EMITTED
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0fdd 9a ff ff 00 00 - st3 -> (21,0x05a0) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 06ah, 001h, 06ah, 000h, 068h, 080h, 000h, 0ffh, 036h, 0d0h, 062h, 0ffh, 036h, 0ceh ; 0x0fe2
        DB 062h                                        ; 0x0ff0
        CALL    FAR PTR @Op33_0d1c$qnv                 ; 0x0ff1 9a +st3 -> (33,0x0d1c) EMITTED
        DB 083h, 0c4h, 00ah, 0ffh, 076h, 0fch          ; 0x0ff6
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0ffc 9a ff ff 00 00 - st3 -> (21,0x1745) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 002h                            ; 0x1001
        CALL    FAR PTR @Op25_11ff$qnv                 ; 0x1004 9a +st3 -> (25,0x11ff) EMITTED
        DB 0ffh, 036h, 0d0h, 062h, 0ffh, 036h, 0ceh    ; 0x1009
        DB 062h                                        ; 0x1010
        CALL    FAR PTR @Op38_107b$qnv                 ; 0x1011 9a +st3 -> (38,0x107b) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x1016
        CALL    FAR PTR @Op4_1b5d$qnv                  ; 0x1019 9a +st3 -> (4,0x1b5d) EMITTED
        DB 0c6h, 006h                                  ; 0x101e
        DB 0e2h, 062h, 002h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1020
FN102a:
@Op21_102a$qnv:                          ; = FN102A (the SEG21C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x102a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1030
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1036 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h                                  ; 0x103b
        CALL    FAR PTR @Op23_07b5$qnv                 ; 0x103d 9a +st3 -> (23,0x07b5) EMITTED
        DB 083h, 0c4h, 002h                            ; 0x1042
        CALL    FAR PTR @Op23_0d8b$qnv                 ; 0x1045 9a +st3 -> (23,0x0d8b) EMITTED
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x104a 9a ff ff 00 00 - st3 -> (21,0x1205) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        CALL    FAR PTR @Op4_1b99$qnv                  ; 0x104f 9a +st3 -> (4,0x1b99) EMITTED
        CALL    FAR PTR @Op10_1ced$qnv                 ; 0x1054 9a +st3 -> (10,0x1ced) EMITTED
        CALL    FAR PTR @Op16_0079$qnv                 ; 0x1059 9a +st3 -> (16,0x0079) EMITTED
        CALL    FAR PTR @Op31_008b$qnv                 ; 0x105e 9a +st3 -> (31,0x008b) EMITTED
        CALL    FAR PTR @Op11_1a11$qnv                 ; 0x1063 9a +st3 -> (11,0x1a11) EMITTED
        CALL    FAR PTR @Op25_1224$qnv                 ; 0x1068 9a +st3 -> (25,0x1224) EMITTED
        CALL    FAR PTR @Op4_165d$qnv                  ; 0x106d 9a +st3 -> (4,0x165d) EMITTED
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x1072 9a ff ff 00 00 - st3 -> (21,0x13c3) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        CALL    FAR PTR @Op25_099b$qnv                 ; 0x1077 9a +st3 -> (25,0x099b) EMITTED
        CALL    FAR PTR @Op20_001f$qnv                 ; 0x107c 9a +st3 -> (20,0x001f) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1081
FN1085:
@Op21_1085$qnv:                         ; mint @ 0x1085 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h    ; 0x012b (XL1628)
        DB 0c0h                                        ; 0x1090
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1091 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 006h, 0e4h, 062h, 001h, 0c6h, 006h, 0e3h, 062h, 001h ; 0x1096
        DB 0c7h, 006h, 048h, 063h, 006h, 000h, 01fh, 05dh, 04dh, 0cbh    ; 0x0146 (XL1628)
@Op21_10aa$qnv:                         ; mint @ 0x10aa (U-C pubdef re-pin)
        DD      FAR PTR @Op21_126f$qnv        ; 0x10aa DD +st3 (XL1628 X-plane)
        DB 087h, 020h    ; 0x0154 (XL1628)
        DB 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x10b0
@Op21_10b8$qnv:                         ; mint @ 0x10b8 (U-C pubdef re-pin)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h ; 0x10b8
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x10c0; st5@0x10cc (21,0x10aa) RAW/DEBT
FN10ce:
@Op21_10ce$qnv:                         ; mint @ 0x10ce (XL1628 provider round)
        DB 08ch, 0d0h    ; 0x0174 (XL1628)
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02ah, 001h ; 0x10d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x10db 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh          ; 0x10e0; st2@0x10e1 (21,0x10aa) RAW/DEBT; st5@0x10e4 (21,0x10b8) RAW/DEBT
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x10e6 9a +st3 -> (40,0x0000) EMITTED
        DB 0c6h, 006h, 0e8h, 062h, 000h                ; 0x10eb; e8 -> 0x1152 intra-cell
        DB 068h, 081h, 000h                            ; 0x10f0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x10f3 9a ff ff 00 00 - st3 -> (21,0x1bd2) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 002h, 089h, 056h, 0dah, 089h, 046h ; 0x10f8
        DB 0d8h, 0c4h, 05eh, 0d8h, 026h, 0c4h, 01fh, 026h, 08ah, 007h, 0b4h, 000h, 040h, 066h, 098h, 066h ; 0x1100
        DB 050h, 016h, 08dh, 086h, 0d4h, 0feh, 050h, 0c4h, 05eh, 0d8h, 026h, 0ffh, 077h, 002h, 026h, 0ffh ; 0x1110
        DB 037h                                        ; 0x1120
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x1121 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 066h, 06ah, 0ffh, 066h, 06ah, 000h, 068h ; 0x1126
        DB 0c9h, 000h                                  ; 0x1130
        CALL    FAR PTR @Op38_0d24$qnv                 ; 0x1132 9a +st3 -> (38,0x0d24) EMITTED
        DB 083h, 0c4h, 00ah, 089h, 016h, 0d0h, 062h, 0a3h, 0ceh ; 0x1137
        DB 062h, 06ah, 018h                            ; 0x1140
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x1143 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h ; 0x1148
        DB 0fah, 00bh, 0c2h, 074h, 039h, 0c7h, 046h, 0e8h, 00eh, 000h, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h ; 0x1150; e8 -> 0x1168 intra-cell
        DB 003h, 000h, 000h, 026h, 0c7h, 047h, 001h, 080h, 019h, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 003h ; 0x1160; st2@0x1161 (18,0x1978) RAW/DEBT
        DB 000h, 000h, 026h, 0c7h, 047h, 001h, 0c1h, 012h, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 003h, 000h ; 0x1170; st2@0x1170 (21,0x12b9) RAW/DEBT; st2@0x117f (21,0x1349) RAW/DEBT
        DB 000h, 026h, 0c7h, 047h, 001h, 051h, 013h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h ; 0x1180; e8 -> 0x1192 intra-cell
        DB 0fch, 08bh, 046h, 0fah, 089h, 056h, 0d6h, 089h, 046h, 0d4h, 06ah, 000h, 06ah, 000h, 016h, 08dh ; 0x1190
        DB 086h, 0d4h, 0feh, 050h, 0ffh, 036h, 0d0h, 062h, 0ffh, 036h, 0ceh, 062h, 0ffh, 076h, 0d6h, 0ffh ; 0x11a0
        DB 076h, 0d4h                                  ; 0x11b0
        CALL    FAR PTR @Op18_00b9$qnv                 ; 0x11b2 9a +st3 -> (18,0x00b9) EMITTED
        DB 083h, 0c4h, 010h, 066h, 08bh, 046h, 0d4h, 066h, 0a3h ; 0x11b7
        DB 0d6h, 062h, 0c4h, 05eh, 0d4h, 066h, 026h, 08bh, 047h, 014h, 066h, 0a3h, 0d2h, 062h, 0ffh, 036h ; 0x11c0
        DB 0d4h, 062h, 0ffh, 036h, 0d2h, 062h          ; 0x11d0
        CALL    FAR PTR @Op20_0f74$qnv                 ; 0x11d6 9a +st3 -> (20,0x0f74) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh                ; 0x11db
        DB 0d4h, 026h, 0ffh, 077h, 012h, 026h, 0ffh, 077h, 010h ; 0x11e0
        CALL    FAR PTR @Op38_0f01$qnv                 ; 0x11e9 9a +st3 -> (38,0x0f01) EMITTED
        DB 083h, 0c4h                                  ; 0x11ee
        DB 004h, 050h                                  ; 0x11f0
        CALL    FAR PTR SETACTIVEWINDOW                ; 0x11f2 9a +st3 -> IMPORT#3:59 EMITTED
        DB 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h ; 0x11f7
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x1200
FN1205:
@Op21_1205$qnv:                         ; mint @ 0x1205 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h    ; 0x02ab (XL1628)
        DB 0c0h                                        ; 0x1210
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1211 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 0d6h, 062h, 000h, 074h, 01fh, 0ffh, 036h ; 0x1216
        DB 0d8h, 062h, 0ffh, 036h, 0d6h, 062h, 0c4h, 01eh, 0d6h, 062h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh ; 0x1220
        DB 01fh, 083h, 0c4h, 004h, 066h, 0c7h, 006h, 0d6h, 062h, 000h, 000h, 000h, 000h, 01fh, 05dh, 04dh ; 0x1230
        DB 0cbh                                        ; 0x1240

; DEBT rows:
;   0x10aa st3 -> (21,0x126f)
;   0x10cc st5 -> (21,0x10aa)
;   0x10e1 st2 -> (21,0x10aa)
;   0x10e4 st5 -> (21,0x10b8)
;   0x1161 st2 -> (18,0x1978)
;   0x1170 st2 -> (21,0x12b9)
;   0x117f st2 -> (21,0x1349)

SEG21C  ENDS
        END
