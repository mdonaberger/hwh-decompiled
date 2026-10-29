; U04CEA16.ASM - UNLOCK.EXE ord-18 cell [0x04ce,0x0a16) (1352 B of 6628; seg 18 gid 0x1088, census).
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
; zone md5 cbf14fab9ce3625016450134658faa25 fixups 43 span 1352 B
; DEBT CLASSES: st3 -> (1,*) CRT x73, (10,*) x2, (11,*) x2, (17,*) x8, (19,*) x3, (20,*) x10, (21,*) x6, (22,*) x9, (23,*) x2, (25,*) x4, (29,*) x2, (30,*) x1, (31,*) x2, (33,*) x2, (35,*) x2, (36,*) x7, (37,*) x17, (38,*) x11, (4,*) x4, (40,*) x1, (5,*) x12, (6,*) x1, (IMP,*) x3 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op18_* set); IMP:x5 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; 8 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x4 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG18C group in both EXE RSPs target-offset order (this chain slots between the SEG17C cells and the SEG19C cells; DEF ordinal 18 by first appearance; the S43PB2D pad retires - SEG18C was its only coverage); WORD SEGDEF at the 0x04ce start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        PUBLIC  @Op18_0726$qnv, @Op18_06f6$qnv, @Op18_06c4$qnv, @Op18_069d$qnv, @Op18_060c$qnv, @Op18_05d5$qnv, @Op18_0574$qnv, @Op18_0533$qnv, @Op18_051e$qnv, @Op18_04ce$qnv
        PUBLIC  @Op18_076a$qnv
        PUBLIC  @Op18_0784$qnv
        PUBLIC  @Op18_0799$qnv

        EXTRN   @Op11_1ac5$qnv:FAR
        EXTRN   @Op17_0415$qnv:FAR
        EXTRN   @Op17_044f$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op20_1eca$qnv:FAR
        EXTRN   @Op20_1fa3$qnv:FAR
        EXTRN   @Op20_1fdc$qnv:FAR
        EXTRN   @Op20_202b$qnv:FAR
        EXTRN   @Op20_2302$qnv:FAR
        EXTRN   @Op23_0d34$qnv:FAR
        EXTRN   @Op29_0bd2$qnv:FAR
        EXTRN   @Op29_0cc1$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR
        EXTRN   @Op37_0fe6$qnv:FAR
        EXTRN   @Op4_03df$qnv:FAR
        EXTRN   @Op4_1888$qnv:FAR
        EXTRN   @Op5_0c15$qnv:FAR
        EXTRN   @Op5_1412$qnv:FAR
        EXTRN   @Op5_2ae9$qnv:FAR
        EXTRN   @Op5_2b1d$qnv:FAR
        EXTRN   @Op5_2b4f$qnv:FAR
        EXTRN   @Op6_0000$qnv:FAR

SEG18C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG18C

FN04ce:
@Op18_04ce$qnv:                         ; mint @ 0x04ce (XL1628 provider round)
        DB 08ch, 0d0h    ; 0x0000 (XL1628)
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x04d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x04db 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 00bh, 0f6h, 075h, 007h ; 0x04e0
        CALL    FAR PTR @Op29_0bd2$qnv                 ; 0x04e8 9a +st3 -> (29,0x0bd2) EMITTED
        DB 0ebh, 005h                                  ; 0x04ed
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x04ef 9a +st3 -> (29,0x0cc1) EMITTED
        CALL    FAR PTR @Op23_0d34$qnv                 ; 0x04f4 9a +st3 -> (23,0x0d34) EMITTED
        DB 056h                                        ; 0x04f9
        CALL    FAR PTR @Op5_1412$qnv                  ; 0x04fa 9a +st3 -> (5,0x1412) EMITTED
        DB 083h                                        ; 0x04ff
        DB 0c4h, 002h, 088h, 046h, 0fdh, 00bh, 0f6h, 075h, 00ah ; 0x0500
        CALL    FAR PTR @Op5_2ae9$qnv                  ; 0x0509 9a +st3 -> (5,0x2ae9) EMITTED
        CALL    FAR PTR @Op4_1888$qnv                  ; 0x050e 9a +st3 -> (4,0x1888) EMITTED
        DB 08ah, 046h, 0fdh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0513
FN051e:
@Op18_051e$qnv:                         ; mint @ 0x051e (XL1628 provider round)
        DB 08ch, 0d0h    ; 0x0050 (XL1628)
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0520
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x052a 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh                                        ; 0x052f
        DB 05dh, 04dh, 0cbh                            ; 0x0530
FN0533:
@Op18_0533$qnv:                         ; mint @ 0x0533 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0065 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x053f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah          ; 0x0544
        CALL    FAR PTR @Op17_0415$qnv                 ; 0x054a 9a +st3 -> (17,0x0415) EMITTED
        DB 083h                                        ; 0x054f
        DB 0c4h, 004h, 00ah, 0c0h, 075h, 01ah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x0550
        DB 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 054h, 083h, 0c4h, 008h ; 0x0560
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0570
FN0574:
@Op18_0574$qnv:                         ; mint @ 0x0574 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x00a6 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0580 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h ; 0x0585
        DB 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 050h, 083h, 0c4h, 008h, 00ah, 0c0h, 074h ; 0x0590
        DB 002h, 0ebh, 010h, 066h, 0ffh, 076h, 00ah    ; 0x05a0
        CALL    FAR PTR @Op17_044f$qnv                 ; 0x05a7 9a +st3 -> (17,0x044f) EMITTED
        DB 083h, 0c4h, 004h, 00ah                      ; 0x05ac
        DB 0c0h, 074h, 006h, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x05b0
        DB 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 058h, 083h, 0c4h ; 0x05c0
        DB 008h, 01fh, 05dh, 04dh, 0cbh                ; 0x05d0
FN05d5:
@Op18_05d5$qnv:                         ; mint @ 0x05d5 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h    ; 0x0107 (XL1628)
        DB 0c0h                                        ; 0x05e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x05e1 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x05e6
        DB 076h, 006h                                  ; 0x05f0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x05f2 9a ff ff 00 00 - st3 -> (18,0x1828) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x05f7
        CALL    FAR PTR @Op5_2b1d$qnv                  ; 0x0600 9a +st3 -> (5,0x2b1d) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x0605
FN060c:
@Op18_060c$qnv:                         ; mint @ 0x060c (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h    ; 0x013e (XL1628)
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0610
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0619 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh                                  ; 0x061e
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0620
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0628 9a ff ff 00 00 - st3 -> (18,0x184b) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 008h                            ; 0x062d
        DB 00ah, 0c0h, 074h, 002h, 0ebh, 03fh, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0b9h, 002h ; 0x0630
        DB 000h, 0bbh, 091h, 006h, 066h, 02eh, 08bh, 007h, 066h, 03bh, 046h, 0fah, 074h, 007h, 083h, 0c3h ; 0x0640
        DB 004h, 0e2h, 0f1h, 0ebh, 029h, 003h, 0c9h, 003h, 0d9h, 02eh, 0ffh, 067h, 004h ; 0x0650
        CALL    FAR PTR @Op4_03df$qnv                  ; 0x065d 9a +st3 -> (4,0x03df) EMITTED
        DB 0b0h, 001h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 06ah, 003h ; 0x0662
        CALL    FAR PTR @Op6_0000$qnv                  ; 0x066d 9a +st3 -> (6,0x0000) EMITTED
        DB 083h, 0c4h, 002h, 0b0h, 001h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 066h, 0ffh ; 0x0672
        DB 076h, 00ah                                  ; 0x0680
        CALL    FAR PTR @Op5_2b4f$qnv                  ; 0x0682 9a +st3 -> (5,0x2b4f) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0687
        DB 0cbh, 06ch, 032h, 000h, 000h, 06dh, 032h, 000h, 000h, 05dh, 006h, 06bh, 006h ; 0x0690
FN069d:
@Op18_069d$qnv:                         ; mint @ 0x069d (XL1628 provider round)
        DB 08ch, 0d0h, 090h    ; 0x01cf (XL1628)
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x06a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x06a9 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh                                  ; 0x06ae
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x06b0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x06b8 9a ff ff 00 00 - st3 -> (18,0x186c) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 008h                            ; 0x06bd
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x06c0
FN06c4:
@Op18_06c4$qnv:                         ; mint @ 0x06c4 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x01f6 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x06d0 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 03ah, 05ah, 0ffh ; 0x06d5
        DB 036h, 038h, 05ah, 0c4h, 01eh, 038h, 05ah, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 054h, 083h ; 0x06e0
        DB 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh          ; 0x06f0
FN06f6:
@Op18_06f6$qnv:                         ; mint @ 0x06f6 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h    ; 0x0228 (XL1628)
        DB 033h, 0c0h                                  ; 0x0700
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0702 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 006h, 0ffh, 036h, 03ah, 05ah, 0ffh ; 0x0707
        DB 036h, 038h, 05ah, 0c4h, 01eh, 038h, 05ah, 026h, 0c4h, 05fh, 001h, 026h, 0ffh, 05fh, 058h, 083h ; 0x0710
        DB 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh          ; 0x0720
FN0726:
@Op18_0726$qnv:                         ; mint @ 0x0726 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h    ; 0x0258 (XL1628)
        DB 033h, 0c0h                                  ; 0x0730
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0732 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 006h, 0c4h, 00ch, 001h, 066h, 083h, 07eh, 006h ; 0x0737
        DB 000h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 0a2h, 0a8h, 059h, 066h, 083h, 07eh ; 0x0740
        DB 006h, 000h, 074h, 012h, 01eh, 068h, 0a9h, 059h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0b9h, 008h ; 0x0750
        DB 000h                                        ; 0x0760
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0761 9a +st3 -> (1,0x480f) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0766
FN076a:
@Op18_076a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x076a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0770
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0776 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 006h, 0c4h, 00ch, 000h                ; 0x077b
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0780
FN0784:
@Op18_0784$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0784
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0790 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0795
FN0799:
@Op18_0799$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0799
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x07a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x07a5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ebh, 021h, 0c4h, 01eh, 0c6h, 00ch          ; 0x07aa
        DB 026h, 0c4h, 05fh, 004h, 026h, 0c6h, 047h, 00dh, 000h, 0c4h, 01eh, 0c6h, 00ch, 026h, 0ffh, 077h ; 0x07b0
        DB 006h, 026h, 0ffh, 077h, 004h                ; 0x07c0
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x07c5 9a ff ff 00 00 - st3 -> (18,0x1133) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 004h, 066h, 083h, 03eh          ; 0x07ca
        DB 0c6h, 00ch, 000h, 075h, 0d7h, 01fh, 05dh, 04dh, 0cbh ; 0x07d0
FN07d9:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x07d9
        DB 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h          ; 0x07e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x07e6 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 00ah                ; 0x07eb
        DB 08bh, 076h, 00ch, 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 08bh, 047h ; 0x07f0
        DB 012h, 026h, 08bh, 057h, 010h, 089h, 046h, 0f8h, 089h, 056h, 0f6h, 0f7h, 0c6h, 010h, 000h, 074h ; 0x0800
        DB 009h, 08bh, 016h, 0bch, 059h, 0a1h, 0bah, 059h, 0ebh, 007h, 08bh, 016h, 0fch, 059h, 0a1h, 0fah ; 0x0810
        DB 059h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 00eh, 0ffh, 076h ; 0x0820
        DB 0f8h, 0ffh, 076h, 0f6h                      ; 0x0830
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x0834 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 083h, 0feh, 018h, 075h    ; 0x0839
        DB 046h, 00bh, 0ffh, 075h, 042h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 036h, 089h, 046h ; 0x0840
        DB 0fch, 089h, 056h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0850
        DB 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0ffh, 036h, 0fch, 059h, 0ffh, 036h, 0fah, 059h ; 0x0860
        CALL    FAR PTR @Op20_1eca$qnv                 ; 0x086e 9a +st3 -> (20,0x1eca) EMITTED
        DB 083h, 0c4h, 010h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0873
        CALL    FAR PTR @Op5_0c15$qnv                  ; 0x087c 9a +st3 -> (5,0x0c15) EMITTED
        DB 083h, 0c4h, 004h, 0e9h, 002h, 001h, 08bh, 0c7h, 0c1h, 0e0h, 003h, 08bh, 056h, 008h, 08bh ; 0x0881
        DB 05eh, 006h, 003h, 0d8h, 083h, 0c3h, 02eh, 089h, 056h, 0fch, 089h, 05eh, 0fah, 0c4h, 05eh, 006h ; 0x0890
        DB 066h, 026h, 083h, 07fh, 046h, 000h, 074h, 056h, 0f7h, 0c6h, 001h, 000h, 074h, 02eh, 0c4h, 05eh ; 0x08a0
        DB 006h, 066h, 026h, 0ffh, 077h, 046h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00eh, 0c1h, 0e0h, 003h ; 0x08b0
        DB 08bh, 056h, 006h, 003h, 0d0h, 083h, 0c2h, 02eh, 0ffh, 076h, 008h, 052h, 0ffh, 036h, 0fch, 059h ; 0x08c0
        DB 0ffh, 036h, 0fah, 059h                      ; 0x08d0
        CALL    FAR PTR @Op20_1fdc$qnv                 ; 0x08d4 9a +st3 -> (20,0x1fdc) EMITTED
        DB 083h, 0c4h, 00ch, 0f7h, 0c6h, 002h, 000h    ; 0x08d9
        DB 074h, 01ch, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 046h ; 0x08e0
        CALL    FAR PTR @Op20_202b$qnv                 ; 0x08ea 9a +st3 -> (20,0x202b) EMITTED
        DB 083h                                        ; 0x08ef
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 046h, 000h, 000h, 000h, 000h, 066h, 083h ; 0x08f0
        DB 07eh, 0f6h, 000h, 00fh, 084h, 082h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 00dh, 000h, 074h ; 0x0900
        DB 078h, 0f7h, 0c6h, 008h, 000h, 074h, 072h, 0f7h, 0c6h, 004h, 000h, 074h, 03fh, 0c4h, 05eh, 006h ; 0x0910
        DB 066h, 026h, 083h, 07fh, 046h, 000h, 074h, 00ch, 01eh, 068h, 0cah, 00ch ; 0x0920
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x092c 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 036h, 0fch, 059h, 0ffh, 036h ; 0x0931
        DB 0fah, 059h                                  ; 0x0940
        CALL    FAR PTR @Op20_1fa3$qnv                 ; 0x0942 9a +st3 -> (20,0x1fa3) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 089h, 057h ; 0x0947
        DB 048h, 026h, 089h, 047h, 046h, 0c4h, 05eh, 006h, 026h, 089h, 07fh, 00eh, 0ffh, 076h, 0fch, 0ffh ; 0x0950
        DB 076h, 0fah, 06ah, 001h, 08bh, 0c7h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0ffh, 077h ; 0x0960
        DB 028h, 0c4h, 05eh, 0f6h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 0ffh, 076h, 0f4h, 0ffh, 076h ; 0x0970
        DB 0f2h                                        ; 0x0980
        CALL    FAR PTR @Op20_2302$qnv                 ; 0x0981 9a +st3 -> (20,0x2302) EMITTED
        DB 083h, 0c4h, 010h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 00eh ; 0x0986
        DB 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h          ; 0x0990
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x0996 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 05fh, 05eh                ; 0x099b
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x09a0
FN09a7:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x09a7
        DB 0d8h, 033h, 0c0h                            ; 0x09b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x09b3 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 0c4h, 05eh, 006h, 026h ; 0x09b8
        DB 080h, 07fh, 00ch, 000h, 074h, 005h, 056h, 06ah, 000h, 0ebh, 003h, 056h, 06ah, 002h, 0ffh, 076h ; 0x09c0
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 001h, 0feh, 083h, 0c4h, 008h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x09d0; e8 -> 0x07d9 intra-cell
FN09e0:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x09e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x09ec 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 00fh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0aah, 0ffh, 083h, 0c4h, 006h ; 0x09f1; e8 -> 0x09a7 intra-cell
        DB 08bh, 046h, 006h, 005h, 02eh, 000h, 0ffh, 076h, 008h, 050h ; 0x0a00
        CALL    FAR PTR @Op5_0c15$qnv                  ; 0x0a0a 9a +st3 -> (5,0x0c15) EMITTED
        DB 083h                                        ; 0x0a0f
        DB 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh          ; 0x0a10

SEG18C  ENDS
        END
