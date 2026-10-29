; U0A16FBB.ASM - UNLOCK.EXE ord-18 cell [0x0a16,0x0fbb) (1445 B of 6628; seg 18 gid 0x1088, census).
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
; zone md5 cea570fd66fd40944761ee559543c74d fixups 40 span 1445 B
; DEBT CLASSES: st3 -> (1,*) CRT x73, (10,*) x2, (11,*) x2, (17,*) x8, (19,*) x3, (20,*) x10, (21,*) x6, (22,*) x9, (23,*) x2, (25,*) x4, (29,*) x2, (30,*) x1, (31,*) x2, (33,*) x2, (35,*) x2, (36,*) x7, (37,*) x17, (38,*) x11, (4,*) x4, (40,*) x1, (5,*) x12, (6,*) x1, (IMP,*) x3 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op18_* set); IMP:x5 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; 8 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x4 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG18C group in both EXE RSPs target-offset order (this chain slots between the SEG17C cells and the SEG19C cells; DEF ordinal 18 by first appearance; the S43PB2D pad retires - SEG18C was its only coverage); WORD SEGDEF at the 0x0a16 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        PUBLIC  @Op18_0bb0$qnv
        PUBLIC  @Op18_0a8a$qnv
        PUBLIC  @Op18_0aa8$qnv
        PUBLIC  @Op18_0ac6$qnv

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op19_0000$qnv:FAR
        EXTRN   @Op19_003a$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_03ab$qnv:FAR
        EXTRN   @Op21_16cf$qnv:FAR
        EXTRN   @Op21_1745$qnv:FAR
        EXTRN   @Op22_03b1$qnv:FAR
        EXTRN   @Op22_03dd$qnv:FAR
        EXTRN   @Op22_06fa$qnv:FAR
        EXTRN   @Op23_1036$qnv:FAR
        EXTRN   @Op25_1450$qnv:FAR
        EXTRN   @Op31_33b9$qnv:FAR
        EXTRN   @Op35_173c$qnv:FAR
        EXTRN   @Op35_17b8$qnv:FAR
        EXTRN   @Op36_0c32$qnv:FAR
        EXTRN   @Op36_0f10$qnv:FAR
        EXTRN   @Op37_0284$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR
        EXTRN   @Op37_0fe6$qnv:FAR

SEG18C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG18C

FN0a16:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0a16
        DB 0b8h, 00ah, 000h                            ; 0x0a20
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a23 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 0ffh, 036h, 0fch, 059h ; 0x0a28
        DB 0ffh, 036h, 0fah, 059h, 016h, 08dh, 046h, 0f4h, 050h ; 0x0a30
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x0a39 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h                                  ; 0x0a3e
        DB 008h, 066h, 083h, 03eh, 0c6h, 00ch, 000h, 074h, 02ch, 066h, 0a1h, 0c6h, 00ch, 066h, 089h, 046h ; 0x0a40
        DB 0fah, 056h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 04bh, 0ffh, 083h, 0c4h, 006h, 0c4h ; 0x0a50; e8 -> 0x09a7 cross-cell
        DB 05eh, 0fah, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 0fah, 066h, 03bh ; 0x0a60
        DB 006h, 0c6h, 00ch, 075h, 0dch, 016h, 08dh, 046h, 0f4h, 050h ; 0x0a70
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x0a7a 9a +st3 -> (19,0x003a) EMITTED
        DB 083h                                        ; 0x0a7f
        DB 0c4h, 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0a80
FN0a8a:
@Op18_0a8a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x0a8a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0a90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a96 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 00eh, 00eh, 0e8h, 075h                ; 0x0a9b; e8 -> 0x0a16 intra-cell
        DB 0ffh, 083h, 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh ; 0x0aa0
FN0aa8:
@Op18_0aa8$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0aa8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x0ab0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ab4 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 003h, 00eh, 0e8h, 057h, 0ffh, 083h    ; 0x0ab9; e8 -> 0x0a16 intra-cell
        DB 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh          ; 0x0ac0
FN0ac6:
@Op18_0ac6$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0ac6
        DB 033h, 0c0h                                  ; 0x0ad0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ad2 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 002h, 00eh, 0e8h, 039h, 0ffh, 083h, 0c4h, 002h ; 0x0ad7; e8 -> 0x0a16 intra-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0ae0
FN0ae4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h ; 0x0ae4
        DB 000h                                        ; 0x0af0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0af1 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 02eh ; 0x0af6
        DB 089h, 046h, 0fah, 089h, 056h, 0f8h, 0b0h, 001h, 088h, 046h, 0fdh, 088h, 046h, 0fch, 06ah, 018h ; 0x0b00
        DB 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0bdh, 0fch, 083h, 0c4h, 008h, 0ebh ; 0x0b10; e8 -> 0x07d9 cross-cell
        DB 04fh, 016h, 08dh, 046h, 00ah, 050h          ; 0x0b20
        CALL    FAR PTR @Op35_173c$qnv                 ; 0x0b26 9a +st3 -> (35,0x173c) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h                ; 0x0b2b
        DB 0fah, 0ffh, 076h, 0f8h, 066h, 0ffh, 076h, 00ah ; 0x0b30
        CALL    FAR PTR @Op36_0f10$qnv                 ; 0x0b38 9a +st3 -> (36,0x0f10) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x0b3d
        DB 088h, 046h, 0fdh, 08ah, 046h, 0fch, 03ah, 046h, 0fdh, 074h, 025h, 080h, 07eh, 0fdh, 000h, 074h ; 0x0b40
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08bh, 0f0h, 06ah, 018h, 056h, 0ffh, 076h, 008h ; 0x0b50
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 072h, 0fch, 083h, 0c4h, 008h, 08ah, 046h, 0fdh, 088h, 046h, 0fch ; 0x0b60; e8 -> 0x07d9 cross-cell
        CALL    FAR PTR @Op35_17b8$qnv                 ; 0x0b70 9a +st3 -> (35,0x17b8) EMITTED
        DB 00ah, 0c0h, 075h, 0a8h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 066h ; 0x0b75
        DB 0ffh, 076h, 00ah                            ; 0x0b80
        CALL    FAR PTR @Op36_0f10$qnv                 ; 0x0b83 9a +st3 -> (36,0x0f10) EMITTED
        DB 083h, 0c4h, 008h, 088h, 046h, 0fch, 080h, 07eh ; 0x0b88
        DB 0fch, 000h, 074h, 011h, 06ah, 018h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x0b90; e8 -> 0x07d9 cross-cell
        DB 037h, 0fch, 083h, 0c4h, 008h, 08ah, 046h, 0fch, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0ba0
FN0bb0:
@Op18_0bb0$qnv:                         ; mint @ 0x0bb0 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h    ; 0x019a (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0bbd 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 0c6h, 00ch, 000h, 074h, 06eh, 066h, 0a1h, 0c6h, 00ch, 066h, 089h ; 0x0bc2
        DB 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 00ch, 000h, 074h, 046h, 0c4h, 05eh, 0fah, 026h ; 0x0bd0
        DB 080h, 07fh, 00dh, 000h, 074h, 03ch, 08bh, 046h, 0fah, 005h, 02eh, 000h, 0ffh, 076h, 0fch, 050h ; 0x0be0
        DB 066h, 0ffh, 076h, 006h                      ; 0x0bf0
        CALL    FAR PTR @Op36_0f10$qnv                 ; 0x0bf4 9a +st3 -> (36,0x0f10) EMITTED
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 022h    ; 0x0bf9
        DB 066h, 0ffh, 076h, 006h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0d6h, 0feh, 083h, 0c4h ; 0x0c00; e8 -> 0x0ae4 intra-cell
        DB 008h, 00ah, 0c0h, 074h, 00dh, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0c10
        DB 04dh, 0cbh, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h ; 0x0c20
        DB 0fah, 066h, 03bh, 006h, 0c6h, 00ch, 075h, 09ah, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh ; 0x0c30
        DB 05dh, 04dh, 0cbh                            ; 0x0c40
FN0c43:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 032h, 000h ; 0x0c43
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c50 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 00ah                ; 0x0c55
        CALL    FAR PTR @Op21_16cf$qnv                 ; 0x0c5a 9a +st3 -> (21,0x16cf) EMITTED
        DB 089h                                        ; 0x0c5f
        DB 046h, 0fch, 0ffh, 036h, 062h, 008h          ; 0x0c60
        CALL    FAR PTR @Op21_1745$qnv                 ; 0x0c66 9a +st3 -> (21,0x1745) EMITTED
        DB 083h, 0c4h, 002h, 083h, 07eh                ; 0x0c6b
        DB 00ch, 001h, 074h, 019h, 08bh, 046h, 00ch, 089h, 046h, 0fah, 0ffh, 076h, 0fah ; 0x0c70
        CALL    FAR PTR @Op21_03ab$qnv                 ; 0x0c7d 9a +st3 -> (21,0x03ab) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0f2h, 089h, 046h, 0f0h, 0ebh, 008h, 066h, 0c7h, 046h ; 0x0c82
        DB 0f0h, 000h, 000h, 000h, 000h, 066h, 083h, 07eh, 0f0h, 000h, 00fh, 084h, 048h, 002h, 0c4h, 05eh ; 0x0c90
        DB 0f0h, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 006h, 0c1h, 0e0h, 003h, 005h, 01fh, 000h, 0bbh, 020h ; 0x0ca0
        DB 000h, 099h, 0f7h, 0fbh, 0c1h, 0e0h, 002h, 089h, 046h, 0f8h, 08bh, 0d7h, 003h, 0d2h, 0c4h, 05eh ; 0x0cb0
        DB 006h, 003h, 0dah, 026h, 089h, 047h, 028h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 01fh, 066h, 026h, 08bh ; 0x0cc0
        DB 047h, 004h, 08bh, 0d7h, 0c1h, 0e2h, 002h, 0c4h, 05eh, 006h, 003h, 0dah, 066h, 026h, 089h, 047h ; 0x0cd0
        DB 01ch, 0c4h, 05eh, 0f0h, 026h, 0c4h, 01fh, 026h, 0ffh, 077h, 004h, 0c4h, 05eh, 0f0h, 026h, 0c4h ; 0x0ce0
        DB 01fh, 026h, 0ffh, 077h, 006h, 06ah, 000h, 06ah, 000h, 08bh, 0c7h, 0c1h, 0e0h, 003h, 08bh, 056h ; 0x0cf0
        DB 006h, 003h, 0d0h, 083h, 0c2h, 02eh, 0ffh, 076h, 008h, 052h ; 0x0d00
        CALL    FAR PTR @Op36_0c32$qnv                 ; 0x0d0a 9a +st3 -> (36,0x0c32) EMITTED
        DB 083h                                        ; 0x0d0f
        DB 0c4h, 00ch, 066h, 00fh, 0bfh, 046h, 0f8h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 01fh, 066h, 026h, 00fh ; 0x0d10
        DB 0bfh, 057h, 004h, 066h, 00fh, 0afh, 0c2h, 066h, 089h, 046h, 0f4h, 08bh, 0c7h, 0c1h, 0e0h, 002h ; 0x0d20
        DB 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 08bh, 047h, 012h, 026h, 08bh, 057h, 010h, 089h, 046h, 0eeh ; 0x0d30
        DB 089h, 056h, 0ech, 066h, 083h, 07eh, 0ech, 000h, 074h, 022h, 0ffh, 076h, 0eeh, 0ffh, 076h, 0ech ; 0x0d40
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x0d50 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0eeh, 0ffh ; 0x0d55
        DB 076h, 0ech                                  ; 0x0d60
        CALL    FAR PTR @Op22_03b1$qnv                 ; 0x0d62 9a +st3 -> (22,0x03b1) EMITTED
        DB 083h, 0c4h, 008h, 0ebh, 024h, 066h, 0ffh, 076h, 0f4h ; 0x0d67
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x0d70 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 0dfh, 0c1h, 0e3h, 002h, 0c4h, 076h, 006h ; 0x0d75
        DB 003h, 0f3h, 026h, 089h, 054h, 012h, 026h, 089h, 044h, 010h, 089h, 056h, 0eeh, 089h, 046h, 0ech ; 0x0d80
        DB 066h, 083h, 07eh, 0ech, 000h, 074h, 009h    ; 0x0d90
        CALL    FAR PTR @Op37_0284$qnv                 ; 0x0d97 9a +st3 -> (37,0x0284) EMITTED
        DB 00bh, 0c0h, 074h, 016h                      ; 0x0d9c
        CALL    FAR PTR @Op37_0284$qnv                 ; 0x0da0 9a +st3 -> (37,0x0284) EMITTED
        DB 050h, 01eh, 068h, 018h, 00dh, 01eh, 068h, 00ah, 00dh ; 0x0da5
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x0dae 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 0ffh, 076h, 0f2h, 0ffh, 076h, 0f0h ; 0x0db3
        CALL    FAR PTR @Op22_06fa$qnv                 ; 0x0dbc 9a +st3 -> (22,0x06fa) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0eeh, 0ffh, 076h, 0ech ; 0x0dc1
        CALL    FAR PTR @Op22_06fa$qnv                 ; 0x0dca 9a +st3 -> (22,0x06fa) EMITTED
        DB 083h                                        ; 0x0dcf
        DB 0c4h, 004h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 01fh, 026h, 080h, 07fh, 00ah, 000h, 075h, 00fh, 0c4h ; 0x0dd0
        DB 05eh, 0f0h, 026h, 08bh, 057h, 002h, 026h, 08bh, 007h, 005h, 00ch, 000h, 0ebh, 014h, 0c4h, 05eh ; 0x0de0
        DB 0f0h, 026h, 08bh, 057h, 002h, 026h, 08bh, 007h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 01fh, 026h, 003h ; 0x0df0
        DB 047h, 01ch, 089h, 056h, 0d6h, 089h, 046h, 0d4h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 01fh, 026h, 080h ; 0x0e00
        DB 07fh, 00ah, 000h, 075h, 016h, 0ffh, 076h, 0f2h, 0ffh, 076h, 0f0h ; 0x0e10
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x0e1b 9a +st3 -> (37,0x0e33) EMITTED
        DB 083h, 0c4h, 004h, 02dh, 00ch, 000h, 083h, 0dah, 000h, 0ebh, 00eh, 0c4h, 05eh, 0f0h, 026h, 0c4h ; 0x0e20
        DB 01fh, 026h, 08bh, 057h, 022h, 026h, 08bh, 047h, 020h, 003h, 046h, 0d4h, 083h, 0d2h, 000h, 0b9h ; 0x0e30
        DB 0ffh, 0ffh, 0d3h, 0e2h, 003h, 056h, 0d6h, 089h, 056h, 0dah, 089h, 046h, 0d8h, 0c4h, 05eh, 0ech ; 0x0e40; st5@0x0e40 IMPORT#2:113 RAW/DEBT
        DB 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0dch, 0ffh, 076h, 0eeh, 0ffh, 076h, 0ech ; 0x0e50
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x0e5e 9a +st3 -> (37,0x0e33) EMITTED
        DB 083h, 0c4h, 004h, 003h, 046h, 0dch, 083h, 0d2h, 000h, 0b9h, 0ffh, 0ffh, 0d3h ; 0x0e63; st5@0x0e6d IMPORT#2:113 RAW/DEBT
        DB 0e2h, 003h, 056h, 0deh, 089h, 056h, 0e2h, 089h, 046h, 0e0h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 01fh ; 0x0e70
        DB 066h, 026h, 00fh, 0beh, 047h, 00bh, 066h, 089h, 046h, 0e4h, 0c4h, 05eh, 0f0h, 026h, 0c4h, 01fh ; 0x0e80
        DB 026h, 08bh, 047h, 004h, 089h, 046h, 0e8h, 08bh, 046h, 0f8h, 089h, 046h, 0eah, 016h, 08dh, 046h ; 0x0e90; e8 -> 0x5524 cross-cell
        DB 0cch, 050h                                  ; 0x0ea0
        CALL    FAR PTR @Op23_1036$qnv                 ; 0x0ea2 9a +st3 -> (23,0x1036) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0f2h, 0ffh, 076h, 0f0h ; 0x0ea7
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x0eb0 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0eeh, 0ffh, 076h, 0ech ; 0x0eb5
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x0ebe 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 00ch          ; 0x0ec3
        CALL    FAR PTR @Op31_33b9$qnv                 ; 0x0ec9 9a +st3 -> (31,0x33b9) EMITTED
        DB 083h, 0c4h                                  ; 0x0ece
        DB 002h, 00ah, 0c0h, 075h, 00eh, 0ffh, 076h, 0f2h, 0ffh, 076h, 0f0h ; 0x0ed0
        CALL    FAR PTR @Op25_1450$qnv                 ; 0x0edb 9a +st3 -> (25,0x1450) EMITTED
        DB 083h, 0c4h, 004h, 0e9h, 0ach, 000h, 08bh, 0c7h, 003h, 0c0h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h ; 0x0ee0
        DB 0c7h, 047h, 028h, 000h, 000h, 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 033h ; 0x0ef0
        DB 0c0h, 026h, 089h, 047h, 01eh, 08bh, 0d7h, 0c1h, 0e2h, 002h, 0c4h, 05eh, 006h, 003h, 0dah, 026h ; 0x0f00
        DB 089h, 047h, 01ch, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 08bh, 0c7h, 0c1h, 0e0h, 003h ; 0x0f10
        DB 08bh, 056h, 006h, 003h, 0d0h, 083h, 0c2h, 02eh, 0ffh, 076h, 008h, 052h ; 0x0f20
        CALL    FAR PTR @Op36_0c32$qnv                 ; 0x0f2c 9a +st3 -> (36,0x0c32) EMITTED
        DB 083h, 0c4h, 00ch, 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 08bh ; 0x0f31
        DB 047h, 010h, 026h, 00bh, 047h, 012h, 074h, 04ah, 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h ; 0x0f40
        DB 003h, 0d8h, 026h, 0ffh, 077h, 012h, 026h, 0ffh, 077h, 010h ; 0x0f50
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x0f5a 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h                                        ; 0x0f5f
        DB 0c4h, 004h, 08bh, 0c7h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0ffh, 077h, 012h ; 0x0f60
        DB 026h, 0ffh, 077h, 010h                      ; 0x0f70
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x0f74 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 0c7h, 0c1h, 0e0h    ; 0x0f79
        DB 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h, 012h, 000h, 000h, 026h, 0c7h, 047h, 010h ; 0x0f80
        DB 000h, 000h, 0ffh, 076h, 0fch                ; 0x0f90
        CALL    FAR PTR @Op21_1745$qnv                 ; 0x0f95 9a +st3 -> (21,0x1745) EMITTED
        DB 083h, 0c4h, 002h, 05fh, 05eh, 08dh          ; 0x0f9a
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x0fa0
FN0fa6:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0fa6
        DB 033h, 0c0h                                  ; 0x0fb0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0fb2 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0fb7

; DEBT rows:
;   0x0e40 st5 -> IMPORT#2:113
;   0x0e6d st5 -> IMPORT#2:113

SEG18C  ENDS
        END
