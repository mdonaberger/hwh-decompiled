; U9661F3F.ASM - UNLOCK.EXE ord-25 cell [0x1966,0x1f3f) (1497 B of 7999; seg 25 gid 0x10c0, census).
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
; zone md5 058f5b76577a1b1d6a1ac75759f56bc8 fixups 32 span 1497 B
; DEBT CLASSES: st3 -> (1,*) CRT x96, (11,*) x13, (19,*) x4, (20,*) x17, (21,*) x22, (22,*) x5, (23,*) x1, (31,*) x1, (35,*) x5, (36,*) x3, (37,*) x29, (4,*) x1, (IMP,*) x18 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op25_* set); IMP:x21 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; 8 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x4 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w8): TASM /ml /t; SEG25C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PB2F pad (now SEG23C..SEG24C; ticket 001-exe-w8, the PB2F tail shrink) and before the SEG26C cells; DEF ordinal 25 by first appearance); WORD SEGDEF at the 0x1966 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w8, org run 20261024-1200, lane ExeW8. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_1ac5$qnv:FAR
        EXTRN   @Op1_3a24$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_15b0$qnv:FAR
        EXTRN   @Op35_189d$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR
        EXTRN   @Op37_0fe6$qnv:FAR
        EXTRN   @Op37_103c$qnv:FAR
        EXTRN   @Op4_14d8$qnv:FAR

        PUBLIC  @Op25_1a62$qnv
        PUBLIC  @Op25_1b8a$qnv
        PUBLIC  @Op25_1c44$qnv
        PUBLIC  @Op25_1ed2$qnv

SEG25C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG25C

FN1966:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1966
        DB 0b8h, 00ch, 000h                            ; 0x1970
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1973 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0ffh, 036h, 050h, 06ch, 0ffh, 036h ; 0x1978
        DB 04eh, 06ch                                  ; 0x1980
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x1982 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h ; 0x1987
        DB 083h, 0c4h, 004h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 0fah, 066h, 0bbh, 000h, 008h, 000h ; 0x1990
        DB 000h, 066h, 099h, 066h, 0f7h, 0fbh, 089h, 046h, 0f8h, 066h, 08bh, 046h, 006h, 066h, 0bbh, 000h ; 0x19a0
        DB 008h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 040h, 089h, 046h, 0f6h, 0c7h, 046h, 0f2h, 000h ; 0x19b0
        DB 000h, 033h, 0ffh, 0ebh, 06bh, 0c4h, 01eh, 056h, 06ch, 026h, 0c4h, 01fh, 08bh, 0c7h, 003h, 0c0h ; 0x19c0
        DB 003h, 0d8h, 026h, 083h, 03fh, 0ffh, 075h, 052h, 08bh, 0c7h, 0bbh, 020h, 000h, 099h, 0f7h, 0fbh ; 0x19d0
        DB 00bh, 0d2h, 074h, 046h, 0ffh, 046h, 0f2h, 08bh, 046h, 0f2h, 03bh, 046h, 0f6h, 075h, 039h, 08bh ; 0x19e0
        DB 046h, 0f6h, 048h, 08bh, 0d7h, 02bh, 0d0h, 089h, 056h, 0f4h, 08bh, 076h, 0f4h, 0ebh, 013h, 0c4h ; 0x19f0
        DB 01eh, 056h, 06ch, 026h, 0c4h, 01fh, 08bh, 0c6h, 003h, 0c0h, 003h, 0d8h, 026h, 0c7h, 007h, 001h ; 0x1a00
        DB 000h, 046h, 08bh, 046h, 0f4h, 003h, 046h, 0f6h, 03bh, 0c6h, 07fh, 0e3h, 08bh, 046h, 0f4h, 05fh ; 0x1a10
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ebh, 005h, 0c7h, 046h, 0f2h, 000h, 000h, 047h ; 0x1a20
        DB 03bh, 07eh, 0f8h, 07ch, 090h, 080h, 07eh, 00ah, 000h, 075h, 002h, 0ebh, 019h, 0c7h, 046h, 0f2h ; 0x1a30
        DB 000h, 000h, 0ffh, 076h, 0f6h, 00eh, 0e8h, 09ah, 0fdh, 083h, 0c4h, 002h, 03dh, 0ffh, 0ffh, 075h ; 0x1a40; e8 -> 0x17e3 cross-cell
        DB 002h, 0ebh, 003h, 0e9h, 06bh, 0ffh, 0b8h, 0ffh, 0ffh, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x1a50
        DB 04dh, 0cbh                                  ; 0x1a60
FN1a62:
@Op25_1a62$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x1a62
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1a6f 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 0c4h, 05eh, 00ch, 066h, 026h, 0c7h, 007h, 000h ; 0x1a74
        DB 000h, 000h, 000h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 056h, 066h, 0ffh, 076h, 006h ; 0x1a80
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x1a8e 9a ff ff 00 00 - st3 -> (25,0x1b8a) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 00ah, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah ; 0x1a93
        DB 000h, 00fh, 085h, 0d7h, 000h, 056h, 066h, 0ffh, 076h, 006h ; 0x1aa0
        CALL    FAR PTR @Op4_14d8$qnv                  ; 0x1aaa 9a +st3 -> (4,0x14d8) EMITTED
        DB 083h                                        ; 0x1aaf
        DB 0c4h, 006h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 009h ; 0x1ab0
        CALL    FAR PTR @Op21_15b0$qnv                 ; 0x1abf 9a +st3 -> (21,0x15b0) EMITTED
        DB 00bh, 0c0h, 074h, 016h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h ; 0x1ac4
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 076h ; 0x1ad0
        DB 0f8h, 0ffh, 076h, 0f6h                      ; 0x1ae0
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x1ae4 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach    ; 0x1ae9
        DB 0d0h, 010h, 083h, 0c4h, 004h, 066h, 089h, 046h, 0f2h, 08ah, 046h, 010h, 050h, 066h, 0ffh, 076h ; 0x1af0
        DB 0f2h, 056h, 066h, 0ffh, 076h, 006h          ; 0x1b00
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x1b06 9a ff ff 00 00 - st3 -> (25,0x1c44) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 00ch, 089h, 056h                ; 0x1b0b
        DB 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 002h, 0ebh, 05fh, 0ffh, 076h, 0f8h ; 0x1b10
        DB 0ffh, 076h, 0f6h                            ; 0x1b20
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x1b23 9a ff ff 00 00 - st3 -> (25,0x142d) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0f8h, 0ffh, 076h ; 0x1b28
        DB 0f6h                                        ; 0x1b30
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x1b31 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0ffh, 076h, 0f2h, 0ffh, 076h, 0fch ; 0x1b36
        DB 0ffh, 076h, 0fah, 0c4h, 05eh, 0f6h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h ; 0x1b40
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x1b4d 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x1b52
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x1b5b 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x1b60
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x1b69 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h                                  ; 0x1b6e
        DB 004h, 0c4h, 05eh, 00ch, 066h, 08bh, 046h, 0f2h, 066h, 026h, 089h, 007h, 08bh, 056h, 0fch, 08bh ; 0x1b70
        DB 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1b80
FN1b8a:
@Op25_1b8a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x1b8a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h    ; 0x1b90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b97 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0ffh, 076h, 00ah                      ; 0x1b9c
        DB 066h, 0ffh, 076h, 006h, 00eh, 0e8h, 01ah, 0fbh, 083h, 0c4h, 006h, 08bh, 0f0h, 0c4h, 05eh, 00ch ; 0x1ba0; e8 -> 0x16c2 cross-cell
        DB 066h, 026h, 0c7h, 007h, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h ; 0x1bb0
        DB 083h, 0feh, 0ffh, 074h, 071h, 0c4h, 01eh, 052h, 06ch, 026h, 0c4h, 01fh, 08bh, 0c6h, 06bh, 0c0h ; 0x1bc0
        DB 012h, 003h, 0d8h, 026h, 08bh, 057h, 00ch, 026h, 08bh, 047h, 00ah, 0b1h, 00bh ; 0x1bd0
        CALL    FAR PTR @Op1_3a24$qnv                  ; 0x1bdd 9a +st3 -> (1,0x3a24) EMITTED
        DB 0c4h, 01eh, 04eh, 06ch, 026h, 003h, 007h, 083h, 0d2h, 000h, 0b9h, 0ffh, 0ffh, 0d3h ; 0x1be2; st5@0x1bed IMPORT#2:113 RAW/DEBT
        DB 0e2h, 026h, 003h, 057h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 01eh, 052h, 06ch, 026h ; 0x1bf0
        DB 0c4h, 01fh, 08bh, 0c6h, 06bh, 0c0h, 012h, 003h, 0d8h, 066h, 026h, 08bh, 047h, 00eh, 0c4h, 05eh ; 0x1c00
        DB 00ch, 066h, 026h, 089h, 007h                ; 0x1c10
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x1c15 9a +st3 -> (35,0x189d) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh          ; 0x1c1a
        DB 0ach, 0d0h, 010h, 0c4h, 01eh, 052h, 06ch, 026h, 0c4h, 01fh, 08bh, 0d6h, 06bh, 0d2h, 012h, 003h ; 0x1c20
        DB 0dah, 066h, 026h, 089h, 047h, 006h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh ; 0x1c30
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1c40
FN1c44:
@Op25_1c44$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00eh ; 0x1c44
        DB 000h                                        ; 0x1c50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c51 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h ; 0x1c56
        DB 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 006h, 00eh, 0e8h, 057h, 0fah, 083h, 0c4h, 006h, 08bh, 0f8h ; 0x1c60; e8 -> 0x16c2 cross-cell
        DB 083h, 0ffh, 0ffh, 00fh, 084h, 088h, 000h, 0c4h, 01eh, 052h, 06ch, 026h, 0c4h, 01fh, 08bh, 0c7h ; 0x1c70
        DB 06bh, 0c0h, 012h, 003h, 0d8h, 066h, 026h, 08bh, 047h, 00eh, 066h, 089h, 046h, 0f6h, 066h, 08bh ; 0x1c80
        DB 046h, 0f6h, 066h, 03bh, 046h, 00ch, 074h, 010h, 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 006h, 00eh ; 0x1c90
        DB 0e8h, 00ch, 0fbh, 083h, 0c4h, 006h, 0ebh, 057h, 0c4h, 01eh, 052h, 06ch, 026h, 0c4h, 01fh, 08bh ; 0x1ca0; e8 -> 0x17af cross-cell
        DB 0c7h, 06bh, 0c0h, 012h, 003h, 0d8h, 026h, 08bh, 057h, 00ch, 026h, 08bh, 047h, 00ah, 0b1h, 00bh ; 0x1cb0
        CALL    FAR PTR @Op1_3a24$qnv                  ; 0x1cc0 9a +st3 -> (1,0x3a24) EMITTED
        DB 0c4h, 01eh, 04eh, 06ch, 026h, 003h, 007h, 083h, 0d2h, 000h, 0b9h ; 0x1cc5
        DB 0ffh, 0ffh, 0d3h, 0e2h, 026h, 003h, 057h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x1cd0; st5@0x1cd0 IMPORT#2:113 RAW/DEBT
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x1cde 9a +st3 -> (35,0x189d) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 0c4h, 01eh, 052h, 06ch ; 0x1ce3
        DB 026h, 0c4h, 01fh, 08bh, 0d7h, 06bh, 0d2h, 012h, 003h, 0dah, 066h, 026h, 089h, 047h, 006h, 066h ; 0x1cf0
        DB 083h, 07eh, 0fah, 000h, 00fh, 085h, 029h, 001h, 08ah, 046h, 010h, 050h, 066h, 0ffh, 076h, 00ch ; 0x1d00
        DB 00eh, 0e8h, 052h, 0fch, 083h, 0c4h, 006h, 066h, 098h, 066h, 089h, 046h, 0f2h, 066h, 083h, 07eh ; 0x1d10; e8 -> 0x1966 intra-cell
        DB 0f2h, 0ffh, 075h, 00bh, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0e9h, 002h, 001h, 00eh ; 0x1d20
        DB 0e8h, 0f5h, 0fbh, 08bh, 0f0h, 083h, 0feh, 0ffh, 075h, 057h, 01eh, 068h, 0a2h, 017h ; 0x1d30; e8 -> 0x1928 cross-cell
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x1d3e 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 066h, 08bh, 046h, 00ch, 066h, 0bbh, 000h, 008h, 000h, 000h ; 0x1d43
        DB 066h, 099h, 066h, 0f7h, 0fbh, 040h, 089h, 046h, 0f0h, 08bh, 076h, 0f2h, 0ebh, 013h, 0c4h, 01eh ; 0x1d50
        DB 056h, 06ch, 026h, 0c4h, 01fh, 08bh, 0c6h, 003h, 0c0h, 003h, 0d8h, 026h, 0c7h, 007h, 0ffh, 0ffh ; 0x1d60
        DB 046h, 066h, 00fh, 0bfh, 0c6h, 066h, 00fh, 0bfh, 056h, 0f0h, 066h, 003h, 056h, 0f2h, 066h, 03bh ; 0x1d70
        DB 0c2h, 07ch, 0dbh, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0e9h, 0a3h, 000h, 0e9h, 0a0h ; 0x1d80
        DB 000h, 0c4h, 01eh, 052h, 06ch, 026h, 0c4h, 01fh, 08bh, 0c6h, 06bh, 0c0h, 012h, 003h, 0d8h, 066h ; 0x1d90
        DB 08bh, 046h, 006h, 066h, 026h, 089h, 007h, 0c4h, 01eh, 052h, 06ch, 026h, 0c4h, 01fh, 08bh, 0c6h ; 0x1da0
        DB 06bh, 0c0h, 012h, 003h, 0d8h, 08bh, 046h, 00ah, 026h, 089h, 047h, 004h ; 0x1db0
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x1dbc 9a +st3 -> (35,0x189d) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 0c4h, 01eh, 052h, 06ch, 026h, 0c4h ; 0x1dc1
        DB 01fh, 08bh, 0d6h, 06bh, 0d2h, 012h, 003h, 0dah, 066h, 026h, 089h, 047h, 006h, 0c4h, 01eh, 052h ; 0x1dd0
        DB 06ch, 026h, 0c4h, 01fh, 08bh, 0c6h, 06bh, 0c0h, 012h, 003h, 0d8h, 066h, 08bh, 046h, 0f2h, 066h ; 0x1de0
        DB 026h, 089h, 047h, 00ah, 0c4h, 01eh, 052h, 06ch, 026h, 0c4h, 01fh, 08bh, 0c6h, 06bh, 0c0h, 012h ; 0x1df0
        DB 003h, 0d8h, 066h, 08bh, 046h, 00ch, 066h, 026h, 089h, 047h, 00eh, 08bh, 056h, 0f4h, 08bh, 046h ; 0x1e00
        DB 0f2h, 0b1h, 00bh                            ; 0x1e10
        CALL    FAR PTR @Op1_3a24$qnv                  ; 0x1e13 9a +st3 -> (1,0x3a24) EMITTED
        DB 0c4h, 01eh, 04eh, 06ch, 026h, 003h, 007h, 083h ; 0x1e18
        DB 0d2h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e2h, 026h, 003h, 057h, 002h, 089h, 056h, 0fch, 089h, 046h ; 0x1e20; st5@0x1e23 IMPORT#2:113 RAW/DEBT
        DB 0fah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1e30
FN1e40:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x1e40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1e4d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 066h, 083h, 07eh, 006h, 000h, 075h, 008h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x1e52
        DB 04dh, 0cbh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1e60
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x1e68 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h                            ; 0x1e6d
        DB 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 0bbh, 006h, 000h, 000h, 000h, 066h ; 0x1e70
        DB 033h, 0d2h, 066h, 0f7h, 0f3h, 066h, 040h, 066h, 089h, 046h, 0fah, 033h, 0f6h, 0ebh, 031h, 06ah ; 0x1e80
        DB 000h, 016h, 08dh, 046h, 0f6h, 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 08bh, 0c6h, 06bh, 0c0h ; 0x1e90
        DB 006h, 003h, 0d8h, 026h, 0ffh, 077h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 08bh, 0c6h, 06bh ; 0x1ea0
        DB 0c0h, 006h, 003h, 0d8h, 066h, 026h, 0ffh, 037h, 00eh, 0e8h, 0a6h, 0fbh, 083h, 0c4h, 00ch, 046h ; 0x1eb0; e8 -> 0x1a62 intra-cell
        DB 066h, 00fh, 0bfh, 0c6h, 066h, 03bh, 046h, 0fah, 07ch, 0c5h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x1ec0
        DB 04dh, 0cbh                                  ; 0x1ed0
FN1ed2:
@Op25_1ed2$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1ed2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1ede 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 04eh, 06ch, 000h, 074h, 020h, 0ffh, 036h, 050h, 06ch, 0ffh ; 0x1ee3
        DB 036h, 04eh, 06ch                            ; 0x1ef0
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x1ef3 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 036h, 050h, 06ch, 0ffh ; 0x1ef8
        DB 036h, 04eh, 06ch                            ; 0x1f00
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x1f03 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 066h, 083h, 03eh, 052h, 06ch ; 0x1f08
        DB 000h, 074h, 010h, 0ffh, 036h, 054h, 06ch, 0ffh, 036h, 052h, 06ch ; 0x1f10
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x1f1b 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 066h, 083h, 03eh, 056h, 06ch, 000h, 074h, 010h, 0ffh, 036h, 058h, 06ch, 0ffh ; 0x1f20
        DB 036h, 056h, 06ch                            ; 0x1f30
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x1f33 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x1f38

; DEBT rows:
;   0x1bed st5 -> IMPORT#2:113
;   0x1cd0 st5 -> IMPORT#2:113
;   0x1e23 st5 -> IMPORT#2:113

SEG25C  ENDS
        END
