; U62119E4.ASM - UNLOCK.EXE ord-18 cell [0x1621,0x19e4) (963 B of 6628; seg 18 gid 0x1088, census).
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
; zone md5 4bd9b8175c6744641563734412b0bcbb fixups 60 span 963 B
; DEBT CLASSES: st3 -> (1,*) CRT x73, (10,*) x2, (11,*) x2, (17,*) x8, (19,*) x3, (20,*) x10, (21,*) x6, (22,*) x9, (23,*) x2, (25,*) x4, (29,*) x2, (30,*) x1, (31,*) x2, (33,*) x2, (35,*) x2, (36,*) x7, (37,*) x17, (38,*) x11, (4,*) x4, (40,*) x1, (5,*) x12, (6,*) x1, (IMP,*) x3 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op18_* set); IMP:x5 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; 8 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x4 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG18C group in both EXE RSPs target-offset order (this chain slots between the SEG17C cells and the SEG19C cells; DEF ordinal 18 by first appearance; the S43PB2D pad retires - SEG18C was its only coverage); BYTE SEGDEF at the 0x1621 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        PUBLIC  @Op18_19d4$qnv, @Op18_1978$qnv, @Op18_1948$qnv, @Op18_1936$qnv, @Op18_18ea$qnv, @Op18_188d$qnv, @Op18_186c$qnv, @Op18_184b$qnv, @Op18_1828$qnv, @Op18_1808$qnv, @Op18_17cf$qnv, @Op18_1796$qnv, @Op18_1750$qnv, @Op18_1728$qnv, @Op18_1700$qnv, @Op18_16d8$qnv, @Op18_16a1$qnv, @Op18_168c$qnv, @Op18_1675$qnv, @Op18_1660$qnv, @Op18_164b$qnv, @Op18_1636$qnv, @Op18_1621$qnv

        EXTRN   @Op18_1389$qnv:FAR
        EXTRN   @Op18_15e2$qnv:FAR
        EXTRN   @Op18_15f7$qnv:FAR
        EXTRN   @Op18_160c$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_08b6$qnv:FAR
        EXTRN   @Op22_08df$qnv:FAR
        EXTRN   @Op22_0944$qnv:FAR
        EXTRN   @Op25_0ede$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR
        EXTRN   @Op37_153d$qnv:FAR
        EXTRN   @Op38_0f01$qnv:FAR
        EXTRN   @Op38_0ffa$qnv:FAR
        EXTRN   @Op38_1050$qnv:FAR
        EXTRN   @Op38_107b$qnv:FAR
        EXTRN   @Op38_10a6$qnv:FAR
        EXTRN   ENABLEWINDOW:FAR
        EXTRN   UPDATEWINDOW:FAR

SEG18C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG18C

FN1621:
@Op18_1621$qnv:                         ; mint @ 0x1621 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0000 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x162d 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1632
FN1636:
@Op18_1636$qnv:                         ; mint @ 0x1636 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h    ; 0x0015 (XL1628)
        DB 033h, 0c0h                                  ; 0x1640
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1642 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1647
FN164b:
@Op18_164b$qnv:                         ; mint @ 0x164b (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h    ; 0x002a (XL1628)
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1650
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1657 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x165c
FN1660:
@Op18_1660$qnv:                         ; mint @ 0x1660 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x003f (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x166c 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1671
FN1675:
@Op18_1675$qnv:                         ; mint @ 0x1675 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h    ; 0x0054 (XL1628)
        DB 0c0h                                        ; 0x1680
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1681 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh          ; 0x1686
FN168c:
@Op18_168c$qnv:                         ; mint @ 0x168c (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h    ; 0x006b (XL1628)
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1690
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1698 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh                            ; 0x169d
        DB 0cbh                                        ; 0x16a0
FN16a1:
@Op18_16a1$qnv:                         ; mint @ 0x16a1 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h    ; 0x0080 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x16ae 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 012h, 026h, 0ffh, 077h, 010h ; 0x16b3
        CALL    FAR PTR @Op38_0f01$qnv                 ; 0x16be 9a +st3 -> (38,0x0f01) EMITTED
        DB 083h, 0c4h, 004h, 089h, 046h, 0fch, 0ffh, 076h, 0fch ; 0x16c3
        CALL    FAR PTR UPDATEWINDOW                ; 0x16cc 9a +st3 -> IMPORT#3:124 EMITTED
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x16d1
FN16d8:
@Op18_16d8$qnv:                         ; mint @ 0x16d8 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh    ; 0x00b7 (XL1628)
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x16e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x16e4 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 012h    ; 0x16e9
        DB 026h, 0ffh, 077h, 010h                      ; 0x16f0
        CALL    FAR PTR @Op38_107b$qnv                 ; 0x16f4 9a +st3 -> (38,0x107b) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x16f9
FN1700:
@Op18_1700$qnv:                         ; mint @ 0x1700 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x00df (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x170c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 012h, 026h, 0ffh, 077h, 010h ; 0x1711
        CALL    FAR PTR @Op38_1050$qnv                 ; 0x171c 9a +st3 -> (38,0x1050) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x1721
FN1728:
@Op18_1728$qnv:                         ; mint @ 0x1728 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh    ; 0x0107 (XL1628)
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x1730
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1734 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 012h    ; 0x1739
        DB 026h, 0ffh, 077h, 010h                      ; 0x1740
        CALL    FAR PTR @Op38_10a6$qnv                 ; 0x1744 9a +st3 -> (38,0x10a6) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x1749
FN1750:
@Op18_1750$qnv:                         ; mint @ 0x1750 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 000h, 001h    ; 0x012f (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x175d 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 086h, 0feh, 0feh, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x1762
        CALL    FAR PTR @Op25_0ede$qnv                 ; 0x176e 9a +st3 -> (25,0x0ede) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 086h, 0feh, 0feh, 050h, 0c4h, 05eh, 006h, 026h ; 0x1773
        DB 0ffh, 077h, 012h, 026h, 0ffh, 077h, 010h    ; 0x1780
        CALL    FAR PTR @Op38_0ffa$qnv                 ; 0x1787 9a +st3 -> (38,0x0ffa) EMITTED
        DB 083h, 0c4h, 008h, 08dh                      ; 0x178c
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x1790
FN1796:
@Op18_1796$qnv:                         ; mint @ 0x1796 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h    ; 0x0175 (XL1628)
        DB 0b8h, 002h, 000h                            ; 0x17a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x17a3 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 012h, 026h ; 0x17a8
        DB 0ffh, 077h, 010h                            ; 0x17b0
        CALL    FAR PTR @Op38_0f01$qnv                 ; 0x17b3 9a +st3 -> (38,0x0f01) EMITTED
        DB 083h, 0c4h, 004h, 089h, 046h, 0fch, 0ffh, 076h ; 0x17b8
        DB 0fch, 06ah, 001h                            ; 0x17c0
        CALL    FAR PTR ENABLEWINDOW                ; 0x17c3 9a +st3 -> IMPORT#3:34 EMITTED
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x17c8
FN17cf:
@Op18_17cf$qnv:                         ; mint @ 0x17cf (XL1628 provider round)
        DB 08ch    ; 0x01ae (XL1628)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x17d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x17dc 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 012h, 026h, 0ffh, 077h, 010h ; 0x17e1
        CALL    FAR PTR @Op38_0f01$qnv                 ; 0x17ec 9a +st3 -> (38,0x0f01) EMITTED
        DB 083h, 0c4h, 004h, 089h, 046h, 0fch, 0ffh, 076h, 0fch, 06ah, 000h ; 0x17f1
        CALL    FAR PTR ENABLEWINDOW                ; 0x17fc 9a +st3 -> IMPORT#3:34 EMITTED
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x1801
FN1808:
@Op18_1808$qnv:                         ; mint @ 0x1808 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh    ; 0x01e7 (XL1628)
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x1810
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1814 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 010h    ; 0x1819
        DB 026h, 08ah, 047h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x1820
FN1828:
@Op18_1828$qnv:                         ; mint @ 0x1828 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh    ; 0x0207 (XL1628)
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x1830
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1834 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah          ; 0x1839
        CALL    FAR PTR @Op22_08b6$qnv                 ; 0x183f 9a +st3 -> (22,0x08b6) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x1844
FN184b:
@Op18_184b$qnv:                         ; mint @ 0x184b (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h    ; 0x022a (XL1628)
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1850
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1857 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 00ah                      ; 0x185c
        CALL    FAR PTR @Op22_08df$qnv                 ; 0x1860 9a +st3 -> (22,0x08df) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x1865
FN186c:
@Op18_186c$qnv:                         ; mint @ 0x186c (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h    ; 0x024b (XL1628)
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1870
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1878 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h                            ; 0x187d
        DB 00ah                                        ; 0x1880
        CALL    FAR PTR @Op22_0944$qnv                 ; 0x1881 9a +st3 -> (22,0x0944) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x1886
FN188d:
@Op18_188d$qnv:                         ; mint @ 0x188d (XL1628 provider round)
        DB 08ch, 0d0h, 090h    ; 0x026c (XL1628)
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1890
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1899 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h                                  ; 0x189e
        DB 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 046h ; 0x18a0; e8 -> 0x12f7 cross-cell
        DB 0fah, 083h, 0c4h, 00ah, 0ffh, 076h, 012h, 0ffh, 076h, 010h ; 0x18b0
        CALL    FAR PTR @Op37_153d$qnv                 ; 0x18ba 9a +st3 -> (37,0x153d) EMITTED
        DB 083h                                        ; 0x18bf
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 00ch, 026h, 089h, 047h, 00ah, 0ffh, 076h, 012h ; 0x18c0
        DB 0ffh, 076h, 010h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 012h, 026h, 0ffh, 077h, 010h ; 0x18d0
        CALL    FAR PTR @Op38_0ffa$qnv                 ; 0x18de 9a +st3 -> (38,0x0ffa) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x18e3
FN18ea:
@Op18_18ea$qnv:                         ; mint @ 0x18ea (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh    ; 0x02c9 (XL1628)
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x18f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x18f6 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h                ; 0x18fb
        DB 083h, 07fh, 00ah, 000h, 074h, 01fh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ch, 026h, 0ffh, 077h ; 0x1900
        DB 00ah                                        ; 0x1910
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x1911 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h ; 0x1916
        DB 00ah, 000h, 000h, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 05ah, 0fah, 083h ; 0x1920; e8 -> 0x1389 cross-cell
        DB 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x030f (XL1628)
@Op18_1936$qnv:                         ; mint @ 0x1936 (XL1628 provider round)
        DB 004h, 000h, 090h, 020h, 00ah, 000h    ; 0x0315 (XL1628)
        DD      FAR PTR @Op18_1948$qnv        ; 0x193c DD +st3 (XL1628 X-plane)
        DB 043h, 057h, 069h, 06eh, 064h, 020h, 02ah, 000h    ; 0x031f (XL1628)
@Op18_1948$qnv:                         ; mint @ 0x1948 (XL1628 provider round)
        DB 018h, 000h, 003h, 000h, 01ah, 000h, 001h, 000h    ; 0x0327 (XL1628)
        DB 055h, 010h, 020h, 000h, 02ch, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1950
        DB 000h, 000h, 043h, 057h, 069h, 06eh, 064h, 000h    ; 0x033f (XL1628)
        DD      FAR PTR @Op18_19d4$qnv        ; 0x1968 DD +st3 (XL1628 X-plane)
        DB 000h, 000h, 001h, 000h    ; 0x034b (XL1628)
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h    ; 0x034f (XL1628)
@Op18_1978$qnv:                         ; mint @ 0x1978 (XL1628 provider round)
        DD      FAR PTR @Op18_1948$qnv        ; 0x1978 DD +st3 (XL1628 X-plane)
        DB 000h, 000h, 000h, 000h    ; 0x035b (XL1628)
        DD      FAR PTR @Op18_1389$qnv        ; 0x1980 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_15e2$qnv        ; 0x1984 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_15f7$qnv        ; 0x1988 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_160c$qnv        ; 0x198c DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1621$qnv        ; 0x1990 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1636$qnv        ; 0x1994 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_164b$qnv        ; 0x1998 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1660$qnv        ; 0x199c DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1675$qnv        ; 0x19a0 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_168c$qnv        ; 0x19a4 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_16a1$qnv        ; 0x19a8 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_16d8$qnv        ; 0x19ac DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1700$qnv        ; 0x19b0 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1728$qnv        ; 0x19b4 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1750$qnv        ; 0x19b8 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1796$qnv        ; 0x19bc DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_17cf$qnv        ; 0x19c0 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1808$qnv        ; 0x19c4 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1828$qnv        ; 0x19c8 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_184b$qnv        ; 0x19cc DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_186c$qnv        ; 0x19d0 DD +st3 (XL1628 X-plane)
@Op18_19d4$qnv:                         ; mint @ 0x19d4 (XL1628 provider round)
        DB 001h, 000h, 001h, 000h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 043h, 04fh    ; 0x03b3 (XL1628)
        DB 062h, 06ah, 000h, 000h                      ; 0x19e0

; DEBT rows:
;   0x193c st3 -> (18,0x1948)
;   0x1968 st3 -> (18,0x19d4)
;   0x1978 st3 -> (18,0x1948)
;   0x1980 st3 -> (18,0x1389)
;   0x1984 st3 -> (18,0x15e2)
;   0x1988 st3 -> (18,0x15f7)
;   0x198c st3 -> (18,0x160c)
;   0x1990 st3 -> (18,0x1621)
;   0x1994 st3 -> (18,0x1636)
;   0x1998 st3 -> (18,0x164b)
;   0x199c st3 -> (18,0x1660)
;   0x19a0 st3 -> (18,0x1675)
;   0x19a4 st3 -> (18,0x168c)
;   0x19a8 st3 -> (18,0x16a1)
;   0x19ac st3 -> (18,0x16d8)
;   0x19b0 st3 -> (18,0x1700)
;   0x19b4 st3 -> (18,0x1728)
;   0x19b8 st3 -> (18,0x1750)
;   0x19bc st3 -> (18,0x1796)
;   0x19c0 st3 -> (18,0x17cf)
;   0x19c4 st3 -> (18,0x1808)
;   0x19c8 st3 -> (18,0x1828)
;   0x19cc st3 -> (18,0x184b)
;   0x19d0 st3 -> (18,0x186c)

SEG18C  ENDS
        END
