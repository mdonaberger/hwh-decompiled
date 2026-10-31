; U0ACFFBB.ASM - UNLOCK.EXE ord-25 cell [0x0acf,0x0fbb) (1260 B of 7999; seg 25 gid 0x10c0, census).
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
; zone md5 46d4cda11cb629bfff2bcd0eeed752b5 fixups 38 span 1260 B
; DEBT CLASSES: st3 -> (1,*) CRT x96, (11,*) x13, (19,*) x4, (20,*) x17, (21,*) x22, (22,*) x5, (23,*) x1, (31,*) x1, (35,*) x5, (36,*) x3, (37,*) x29, (4,*) x1, (IMP,*) x18 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op25_* set); IMP:x21 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; 8 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x4 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG25C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PB2F pad (now SEG23C..SEG24C; ticket 001-exe-w8, the PB2F tail shrink) and before the SEG26C cells; DEF ordinal 25 by first appearance); BYTE SEGDEF at the 0x0acf start; mints 6 (the EXT43 @Op25_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_18ec$qnv:FAR
        EXTRN   @Op11_1929$qnv:FAR
        EXTRN   @Op11_198a$qnv:FAR
        EXTRN   @Op1_12cc$qnv:FAR
        EXTRN   @Op1_153a$qnv:FAR
        EXTRN   @Op1_15dc$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_0f5a$qnv:FAR
        EXTRN   @Op21_102a$qnv:FAR
        EXTRN   @Op22_0e38$qnv:FAR
        EXTRN   @Op23_0bbd$qnv:FAR
        EXTRN   @Op35_092c$qnv:FAR
        EXTRN   @Op37_0419$qnv:FAR
        EXTRN   @Op37_103c$qnv:FAR

        PUBLIC  @Op25_0b96$qnv
        PUBLIC  @Op25_0cbc$qnv
        PUBLIC  @Op25_0d2e$qnv
        PUBLIC  @Op25_0d6a$qnv
        PUBLIC  @Op25_0e35$qnv
        PUBLIC  @Op25_0ede$qnv, @Op25_0f96$qnv, @Op25_0c59$qnv, @Op25_0b6b$qnv, @Op25_0b3a$qnv, @Op25_0acf$qnv
        PUBLIC  @Op25_0afc$qnv
        PUBLIC  @Op25_0e81$qnv
        PUBLIC  @Op25_0f32$qnv

SEG25C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG25C

FN0acf:
@Op25_0acf$qnv:                         ; mint @ 0x0acf (XL1628 provider round)
        DB 08ch    ; 0x0000 (XL1628)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0ad0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0adb 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 052h, 016h ; 0x0ae0
        CALL    FAR PTR @Op11_198a$qnv                 ; 0x0af0 9a +st3 -> (11,0x198a) EMITTED
        DB 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh    ; 0x0af5
FN0afc:
@Op25_0afc$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x0afc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0b00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b09 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh                                  ; 0x0b0e
        DB 046h, 0fah, 050h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x0b10
        DB 0ffh, 076h, 006h, 01eh, 068h, 08bh, 016h, 0ffh, 036h, 052h, 016h ; 0x0b20
        CALL    FAR PTR @Op11_18ec$qnv                 ; 0x0b2b 9a +st3 -> (11,0x18ec) EMITTED
        DB 083h, 0c4h, 016h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0b30
FN0b3a:
@Op25_0b3a$qnv:                         ; mint @ 0x0b3a (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh    ; 0x006b (XL1628)
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0b40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b46 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h                ; 0x0b4b
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 01eh, 068h, 099h, 016h, 0ffh, 036h, 052h, 016h ; 0x0b50
        CALL    FAR PTR @Op11_1929$qnv                 ; 0x0b5f 9a +st3 -> (11,0x1929) EMITTED
        DB 083h, 0c4h, 00eh, 01fh, 05dh, 04dh, 0cbh    ; 0x0b64
FN0b6b:
@Op25_0b6b$qnv:                         ; mint @ 0x0b6b (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h    ; 0x009c (XL1628)
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0b70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b77 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh                      ; 0x0b7c
        DB 076h, 006h, 01eh, 068h, 0a7h, 016h, 0ffh, 036h, 052h, 016h ; 0x0b80
        CALL    FAR PTR @Op11_198a$qnv                 ; 0x0b8a 9a +st3 -> (11,0x198a) EMITTED
        DB 083h                                        ; 0x0b8f
        DB 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh          ; 0x0b90
FN0b96:
@Op25_0b96$qnv:                          ; = FN0B96 (the SEG25C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0b96
        DB 0b8h, 008h, 000h                            ; 0x0ba0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ba3 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 00ah, 066h, 0ffh, 076h ; 0x0ba8
        DB 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 03bh ; 0x0bb0; e8 -> 0x0afc intra-cell
        DB 0ffh, 083h, 0c4h, 00ch, 08bh, 0f8h, 00bh, 0ffh, 00fh, 085h, 082h, 000h, 08ch, 05eh, 0fch, 0c7h ; 0x0bc0
        DB 046h, 0fah, 0b5h, 016h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x0bd0
        CALL    FAR PTR @Op1_12cc$qnv                  ; 0x0be0 9a +st3 -> (1,0x12cc) EMITTED
        DB 083h, 0c4h, 008h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0bfh, 0d9h ; 0x0be5
        DB 0ffh, 0ebh, 054h, 083h, 0feh, 001h, 075h, 037h, 066h, 08bh, 046h, 0f6h, 066h, 03bh, 046h, 00ch ; 0x0bf0
        DB 074h, 029h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x0c00
        CALL    FAR PTR @Op1_15dc$qnv                  ; 0x0c08 9a +st3 -> (1,0x15dc) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x0c0d
        DB 040h, 066h, 00fh, 0b7h, 0c0h, 066h, 050h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 0f8h ; 0x0c10
        DB 0ffh, 076h, 0f6h                            ; 0x0c20
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x0c23 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 033h, 0ffh, 0ebh, 01fh, 0ffh ; 0x0c28
        DB 076h, 0fch, 0ffh, 076h, 0fah, 066h, 06ah, 000h ; 0x0c30
        CALL    FAR PTR @Op1_12cc$qnv                  ; 0x0c38 9a +st3 -> (1,0x12cc) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x0c3d
        DB 089h, 056h, 0f8h, 089h, 046h, 0f6h, 04eh, 066h, 083h, 07eh, 0f6h, 000h, 075h, 0a5h, 08bh, 0c7h ; 0x0c40
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0c50
FN0c59:
@Op25_0c59$qnv:                         ; mint @ 0x0c59 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x018a (XL1628)
        DB 01eh, 08eh, 0d8h, 0b8h, 000h, 001h          ; 0x0c60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c66 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0beh, 001h, 000h, 0ebh                ; 0x0c6b
        DB 023h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 086h, 0feh, 0feh, 050h ; 0x0c70
        CALL    FAR PTR @Op1_153a$qnv                  ; 0x0c7d 9a +st3 -> (1,0x153a) EMITTED
        DB 083h, 0c4h, 008h, 00bh, 0c0h, 075h, 00ah, 0b0h, 001h, 05eh, 08dh, 066h, 0feh, 01fh ; 0x0c82
        DB 05dh, 04dh, 0cbh, 046h, 066h, 068h, 000h, 001h, 000h, 000h, 016h, 08dh, 086h, 0feh, 0feh, 050h ; 0x0c90
        DB 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0ebh, 0feh, 083h, 0c4h, 00eh, 00bh, 0c0h ; 0x0ca0; e8 -> 0x0b96 intra-cell
        DB 074h, 0bfh, 0b0h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0cb0
FN0cbc:
@Op25_0cbc$qnv:                          ; = FN0CBC (the SEG25C wiring public)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x0cbc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0cc0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0cc9 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh                                  ; 0x0cce
        DB 006h, 026h, 08ah, 007h, 0b4h, 000h, 0c4h, 05eh, 00ah, 026h, 08ah, 017h, 0b6h, 000h, 003h, 0c2h ; 0x0cd0
        DB 089h, 046h, 0fch, 081h, 07eh, 0fch, 0ffh, 000h, 07eh, 005h, 0c7h, 046h, 0fch, 0ffh, 000h, 066h ; 0x0ce0
        DB 00fh, 0bfh, 046h, 0fch, 066h, 050h, 0c4h, 05eh, 006h, 026h, 08ah, 007h, 0b4h, 000h, 08bh, 056h ; 0x0cf0
        DB 006h, 003h, 0d0h, 042h, 0ffh, 076h, 008h, 052h, 08bh, 046h, 00ah, 040h, 0ffh, 076h, 00ch, 050h ; 0x0d00
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x0d10 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 08ah, 046h, 0fch, 026h, 088h ; 0x0d15
        DB 007h, 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0d20
FN0d2e:
@Op25_0d2e$qnv:                          ; = FN0D2E (the SEG25C wiring public)
        DB 08ch, 0d0h                                  ; 0x0d2e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0d30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d3a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h                                        ; 0x0d3f
        DB 05eh, 00ah, 026h, 08ah, 007h, 0b4h, 000h, 040h, 066h, 098h, 066h, 050h, 0ffh, 076h, 008h, 0ffh ; 0x0d40
        DB 076h, 006h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0d50
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x0d58 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x0d5d
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x0d60
FN0d6a:
@Op25_0d6a$qnv:                          ; = FN0D6A (the SEG25C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x0d6a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0d70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d76 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08ah                ; 0x0d7b
        DB 007h, 0b4h, 000h, 08bh, 0d0h, 0c4h, 05eh, 00ah, 026h, 08ah, 007h, 0b4h, 000h, 03bh, 0c2h, 074h ; 0x0d80
        DB 002h, 0ebh, 016h, 0ebh, 01ah, 0ffh, 046h, 006h, 0c4h, 05eh, 006h, 026h, 08ah, 007h, 0ffh, 046h ; 0x0d90
        DB 00ah, 0c4h, 05eh, 00ah, 026h, 03ah, 007h, 074h, 006h, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh, 08bh ; 0x0da0
        DB 0c2h, 04ah, 00bh, 0c0h, 07fh, 0dfh, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh ; 0x0db0
FN0dbc:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x0dbc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0dc0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0dc8 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh                            ; 0x0dcd
        DB 006h, 026h, 08ah, 007h, 0b4h, 000h, 08bh, 0c8h, 0c4h, 05eh, 00ah, 026h, 08ah, 007h, 0b4h, 000h ; 0x0dd0
        DB 08bh, 0f0h, 0ebh, 008h, 0ffh, 046h, 006h, 0ffh, 046h, 00ah, 049h, 04eh, 00bh, 0c9h, 07ch, 012h ; 0x0de0
        DB 00bh, 0f6h, 07ch, 00eh, 0c4h, 05eh, 006h, 026h, 08ah, 007h, 0c4h, 05eh, 00ah, 026h, 03ah, 007h ; 0x0df0
        DB 074h, 0e2h, 03bh, 0ceh, 075h, 026h, 00bh, 0c9h, 07dh, 009h, 033h, 0c0h, 05eh, 01fh, 05dh, 04dh ; 0x0e00
        DB 0cbh, 0ebh, 017h, 0c4h, 05eh, 006h, 026h, 08ah, 007h, 0b4h, 000h, 0c4h, 05eh, 00ah, 026h, 08ah ; 0x0e10
        DB 017h, 0b6h, 000h, 02bh, 0c2h, 05eh, 01fh, 05dh, 04dh, 0cbh, 0ebh, 004h, 08bh, 0c1h, 02bh, 0c6h ; 0x0e20
        DB 05eh, 01fh, 05dh, 04dh, 0cbh                ; 0x0e30
FN0e35:
@Op25_0e35$qnv:                          ; = FN0E35 (the SEG25C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0e35
        DB 0c0h                                        ; 0x0e40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e41 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 006h, 026h, 08ah, 007h, 0b4h, 000h, 08bh ; 0x0e46
        DB 0f0h, 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 08bh, 046h, 006h ; 0x0e50
        DB 040h, 0ffh, 076h, 008h, 050h                ; 0x0e60
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x0e65 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 00ah          ; 0x0e6a
        DB 003h, 0deh, 026h, 0c6h, 007h, 000h, 08bh, 056h, 00ch, 08bh, 046h, 00ah, 05eh, 01fh, 05dh, 04dh ; 0x0e70
        DB 0cbh                                        ; 0x0e80
FN0e81:
@Op25_0e81$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0e81
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e8d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 00eh, 0c4h, 05eh, 006h, 026h, 08ah, 007h, 0b4h, 000h, 08bh ; 0x0e92
        DB 0f0h, 08dh, 045h, 0ffh, 03bh, 0c6h, 07dh, 005h, 08dh, 045h, 0ffh, 08bh, 0f0h, 066h, 00fh, 0bfh ; 0x0ea0
        DB 0c6h, 066h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 08bh, 046h, 006h, 040h, 0ffh, 076h, 008h ; 0x0eb0
        DB 050h                                        ; 0x0ec0
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x0ec1 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 00ah, 003h, 0deh, 026h, 0c6h ; 0x0ec6
        DB 007h, 000h, 08bh, 056h, 00ch, 08bh, 046h, 00ah, 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0ed0
FN0ede:
@Op25_0ede$qnv:                          ; = FN0EDE (the SEG25C wiring public)
        DB 08ch, 0d0h                                  ; 0x0ede
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x0ee0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0eeb 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0f8h, 033h, 0c9h, 0ebh, 00dh, 0ffh, 046h, 0f8h, 0c4h ; 0x0ef0
        DB 05eh, 0f8h, 08ah, 046h, 0fdh, 026h, 088h, 007h, 041h, 081h, 0f9h, 0ffh, 000h, 07dh, 010h, 0c4h ; 0x0f00
        DB 05eh, 006h, 0ffh, 046h, 006h, 026h, 08ah, 007h, 088h, 046h, 0fdh, 00ah, 0c0h, 075h, 0ddh, 0c4h ; 0x0f10
        DB 05eh, 00ah, 026h, 088h, 00fh, 08bh, 056h, 00ch, 08bh, 046h, 00ah, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0f20
        DB 04dh, 0cbh                                  ; 0x0f30
FN0f32:
@Op25_0f32$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0f32
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f3e 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c7h, 006h, 04ah, 06ch, 0ffh, 0ffh, 0c7h, 006h, 048h, 06ch, 0ffh, 0ffh ; 0x0f43; st2@0x0f48 (25,0x0f32) RAW/DEBT; st5@0x0f4e (25,0x0fde) RAW/DEBT
        DB 0ffh, 036h, 04ah, 06ch, 0ffh, 036h, 048h, 06ch ; 0x0f50
        CALL    FAR PTR @Op37_0419$qnv                 ; 0x0f58 9a +st3 -> (37,0x0419) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x0f5d
        CALL    FAR PTR @Op21_0f5a$qnv                 ; 0x0f60 9a +st3 -> (21,0x0f5a) EMITTED
        CALL    FAR PTR @Op23_0bbd$qnv                 ; 0x0f65 9a +st3 -> (23,0x0bbd) EMITTED
        DB 00bh, 0c2h, 074h, 009h                      ; 0x0f6a
        CALL    FAR PTR @Op35_092c$qnv                 ; 0x0f6e 9a +st3 -> (35,0x092c) EMITTED
        DB 08bh, 0f0h, 0ebh, 00eh, 01eh, 068h, 0b8h, 016h ; 0x0f73
        CALL    FAR PTR @Op22_0e38$qnv                 ; 0x0f7b 9a +st3 -> (22,0x0e38) EMITTED
        DB 083h, 0c4h, 004h, 033h, 0f6h, 06ah, 001h    ; 0x0f80
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x0f87 9a ff ff 00 00 - st3 -> (25,0x0f96) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 002h, 08bh                      ; 0x0f8c
        DB 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh          ; 0x0f90
FN0f96:
@Op25_0f96$qnv:                         ; mint @ 0x0f96 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h    ; 0x04c7 (XL1628)
        DB 033h, 0c0h                                  ; 0x0fa0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0fa2 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op21_102a$qnv                 ; 0x0fa7 9a +st3 -> (21,0x102a) EMITTED
        DB 066h, 06ah, 000h                            ; 0x0fac
        CALL    FAR PTR @Op37_0419$qnv                 ; 0x0faf 9a +st3 -> (37,0x0419) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x0fb4

; DEBT rows:
;   0x0f48 st2 -> (25,0x0f32)
;   0x0f4e st5 -> (25,0x0fde)

SEG25C  ENDS
        END
