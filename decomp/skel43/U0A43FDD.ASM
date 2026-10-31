; U0A43FDD.ASM - UNLOCK.EXE ord-24 cell [0x0a43,0x0fdd) (1434 B of 8103; seg 24 gid 0x10b8, census).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 8,103; fixup TABLES DIFFER (165/165 records, identical soffset sets; 19 far-call targets shifted per binary: H -> 0x18e5, 0x18e5, 0x18e5, 0x18e5, 0x18e5, 0x18e5, 0x103e, 0x18e5, 0x18e5, 0x0c52, 0x18e5, 0x18e5, 0x18e5, 0x18e5, 0x0cb8, 0x1549, 0x15da, 0x15ad, 0x6b4e, U -> 0x189d, 0x189d, 0x189d, 0x189d, 0x189d, 0x189d, 0x1036, 0x189d, 0x189d, 0x0c0e, 0x189d, 0x189d, 0x189d, 0x189d, 0x0c74, 0x1501, 0x1592, 0x1565, 0x6a5e); data differs at 488 B in 144 clusters of the per-binary DGROUP-immediate class (
;         [0x006e,0x0070) [0x007a,0x0082) [0x008f,0x0091) [0x009d,0x009f)
;         [0x00ad,0x00af) [0x00ce,0x00d0) [0x00dc,0x00de) [0x0109,0x010b)
;         [0x0122,0x0124) [0x014c,0x014e) [0x0161,0x0163) [0x0185,0x0187)
;         [0x0192,0x0194) [0x01a2,0x01a4) [0x01be,0x01c0) [0x01cb,0x01cd)
;         [0x0296,0x0298) [0x02a5,0x02a7) [0x02c0,0x02c2) [0x02d6,0x02d8)
;         [0x02e5,0x02e7) [0x02f5,0x02f7) [0x031c,0x031e) [0x0326,0x0328)
;         [0x03a9,0x03ab) [0x03d9,0x03e9) [0x043b,0x0442) [0x04ae,0x04b4)
;         [0x04f4,0x04f6) [0x0569,0x056b) [0x05b1,0x05b3) [0x05d1,0x05d7)
;         [0x0604,0x060f) [0x061b,0x0628) [0x063e,0x0640) [0x064e,0x0654)
;         [0x0674,0x067a) [0x069e,0x06a0) [0x06b8,0x06be) [0x06d2,0x06d4)
;         [0x06ed,0x06f3) [0x0709,0x0736) [0x074c,0x074e) [0x0765,0x07af)
;         [0x07c0,0x07c6) [0x07da,0x07dc) [0x07f5,0x07fb) [0x080b,0x082a)
;         [0x0849,0x0851) [0x086e,0x0870) [0x087b,0x087d) [0x088a,0x088c)
;         [0x08a0,0x08a2) [0x08cb,0x08cd) [0x08e0,0x08e2) [0x09bf,0x09c1)
;         [0x09e7,0x09e9) [0x0a0d,0x0a18) [0x0a35,0x0a37) [0x0ccd,0x0ccf)
;         [0x0d5e,0x0d60) [0x0e03,0x0e16) [0x0e29,0x0e2b) [0x0e42,0x0e44)
;         [0x0e73,0x0e75) [0x0e8b,0x0e93) [0x0e9d,0x0ece) [0x0ed7,0x0ed9)
;         [0x0f39,0x0f3b) [0x0f45,0x0f60) [0x0f69,0x0f6b) [0x0f78,0x0f7f)
;         [0x0f88,0x0f90) [0x0fcd,0x0fd2) [0x0ff3,0x0ff5) [0x0ffd,0x101d)
;         [0x1025,0x1027) [0x103a,0x1047) [0x1079,0x107b) [0x10c9,0x10cb)
;         [0x10db,0x10e0) [0x1114,0x1116) [0x112e,0x1130) [0x116e,0x1170)
;         [0x11b6,0x11b8) [0x11d2,0x11d4) [0x11eb,0x11ed) [0x11f5,0x11f7)
;         [0x1209,0x1212) [0x1256,0x1265) [0x127c,0x1285) [0x129c,0x129e)
;         [0x12ad,0x12af) [0x12ca,0x12d4) [0x12de,0x12eb) [0x12f6,0x12f8)
;         [0x1339,0x133f) [0x1367,0x1369) [0x1384,0x1386) [0x139d,0x139f)
;         [0x13ee,0x13f0) [0x1402,0x140c) [0x1442,0x1444) [0x1456,0x1460)
;         [0x146a,0x1474) [0x14b4,0x14ba) [0x14d6,0x14ec) [0x1513,0x1521)
;         [0x15ac,0x15bb) [0x15db,0x15dd) [0x15fc,0x1612) [0x161f,0x1621)
;         [0x162c,0x162e) [0x1636,0x1638) [0x1655,0x1657) [0x1664,0x1666)
;         [0x1720,0x1722) [0x172e,0x1730) [0x1743,0x1745) [0x17c9,0x17cb)
;         [0x18f6,0x18fc) [0x190e,0x1910) [0x1960,0x1962) [0x199e,0x19a0)
;         [0x19b8,0x19ba) [0x19d3,0x19d5) [0x19ea,0x19ec) [0x1b8c,0x1b8e)
;         [0x1ba9,0x1bab) [0x1bda,0x1bdc) [0x1bf9,0x1bfb) [0x1c13,0x1c15)
;         [0x1c22,0x1c34) [0x1c4e,0x1c50) [0x1c86,0x1c88) [0x1c9f,0x1ca1)
;         [0x1cde,0x1ce0) [0x1cec,0x1cee) [0x1dba,0x1dbc) [0x1dca,0x1dcc)
;         [0x1e02,0x1e04) [0x1e5e,0x1e60) [0x1f80,0x1f82) [0x1f90,0x1f92)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 36 fns (1E-class) 5,923 B + 7 runs 2,180 B = 8,103 checksum-true (both binaries, identical span tables); 165 fixups by-tgt 1:39 11:12 17:2 19:6 20:13 21:16 22:2 23:1 24:4 25:11 28:8 29:2 31:3 33:1 35:15 36:19 37:6 4:2 5:2 IMP:1; by-stype st2 2 / st3 160 / st5 3; 160 far-call sites.; 1 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 ff410edc0f166328d23c5dc005e765c5 fixups 35 span 1434 B
; DEBT CLASSES: st3 -> (1,*) CRT x39, (11,*) x12, (17,*) x2, (19,*) x6, (20,*) x13, (21,*) x16, (22,*) x2, (23,*) x1, (25,*) x11, (28,*) x8, (29,*) x2, (31,*) x3, (33,*) x1, (35,*) x15, (36,*) x19, (37,*) x6, (4,*) x2, (5,*) x2 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; zero standing @Op scaffolds - no own publics this round); IMP:x1 -> @OpIMP umbrellas (IMPORT#2 band, 1 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x3 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w9): TASM /ml /t; SEG24C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PB2F pad (now SEG23C only; ticket 001-exe-w9, the PB2F tail shrink) and before the SEG25C cells; DEF ordinal 24 by first appearance); BYTE SEGDEF at the 0x0a43 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w9, org run 20261024-1400, lane ExeW9. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op17_0c11$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_1609$qnv:FAR
        EXTRN   @Op21_16a1$qnv:FAR
        EXTRN   @Op21_16cf$qnv:FAR
        EXTRN   @Op21_1725$qnv:FAR
        EXTRN   @Op21_1873$qnv:FAR
        EXTRN   @Op25_158a$qnv:FAR
        EXTRN   @Op25_1ed2$qnv:FAR
        EXTRN   @Op28_0e48$qnv:FAR
        EXTRN   @Op28_0e75$qnv:FAR
        EXTRN   @Op29_0416$qnv:FAR
        EXTRN   @Op29_0599$qnv:FAR
        EXTRN   @Op33_0813$qnv:FAR
        EXTRN   @Op36_0256$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR
        EXTRN   @Op37_147c$qnv:FAR
        EXTRN   @Op4_14d8$qnv:FAR

SEG24C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG24C

FN0a43:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0a43
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a50 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x0a55
        CALL    FAR PTR @Op28_0e48$qnv                 ; 0x0a56 9a +st3 -> (28,0x0e48) EMITTED
        DB 08bh, 0f0h, 00bh, 0f6h, 074h                ; 0x0a5b
        DB 014h, 06ah, 002h                            ; 0x0a60
        CALL    FAR PTR @Op37_147c$qnv                 ; 0x0a63 9a +st3 -> (37,0x147c) EMITTED
        DB 083h, 0c4h, 002h, 0b0h, 001h, 05eh, 08dh, 066h ; 0x0a68
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 066h, 068h, 000h, 0d0h, 007h, 000h ; 0x0a70
        CALL    FAR PTR @Op25_158a$qnv                 ; 0x0a7b 9a +st3 -> (25,0x158a) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 0f0h, 00bh, 0f6h, 074h, 019h, 06ah, 002h ; 0x0a80
        CALL    FAR PTR @Op37_147c$qnv                 ; 0x0a8b 9a +st3 -> (37,0x147c) EMITTED
        DB 083h, 0c4h, 002h                            ; 0x0a90
        CALL    FAR PTR @Op28_0e75$qnv                 ; 0x0a93 9a +st3 -> (28,0x0e75) EMITTED
        DB 0b0h, 001h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0a98
        DB 04dh, 0cbh                                  ; 0x0aa0
        CALL    FAR PTR @Op33_0813$qnv                 ; 0x0aa2 9a +st3 -> (33,0x0813) EMITTED
        DB 089h, 046h, 0fch, 0ffh, 076h, 01eh, 0ffh, 076h, 01ch ; 0x0aa7
        DB 0ffh, 076h, 01ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 0ffh, 076h, 0fch, 0ffh, 076h, 014h, 0ffh ; 0x0ab0
        DB 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x0ac0
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 004h, 005h, 083h, 0c4h, 01ch, 088h, 046h, 0fbh ; 0x0ad0; e8 -> 0x0fdd cross-cell
        CALL    FAR PTR @Op28_0e75$qnv                 ; 0x0adf 9a +st3 -> (28,0x0e75) EMITTED
        CALL    FAR PTR @Op25_1ed2$qnv                 ; 0x0ae4 9a +st3 -> (25,0x1ed2) EMITTED
        DB 08ah, 046h, 0fbh, 05eh, 08dh, 066h, 0feh    ; 0x0ae9
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0af0
FN0af4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h ; 0x0af4
        DB 000h                                        ; 0x0b00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b01 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 06ah, 001h, 0ffh, 076h, 018h, 0ffh, 076h, 016h ; 0x0b06
        CALL    FAR PTR @Op21_1609$qnv                 ; 0x0b0f 9a +st3 -> (21,0x1609) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 0f0h, 083h, 0feh, 0ffh, 074h, 03ah, 0ffh, 076h ; 0x0b14
        DB 018h, 0ffh, 076h, 016h, 0ffh, 076h, 01ch, 0ffh, 076h, 01ah, 056h, 0ffh, 076h, 014h, 0ffh, 076h ; 0x0b20
        DB 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x0b30
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0fch, 0feh, 083h, 0c4h, 01ah, 088h, 046h, 0fdh, 056h ; 0x0b40; e8 -> 0x0a43 intra-cell
        CALL    FAR PTR @Op21_16a1$qnv                 ; 0x0b4e 9a +st3 -> (21,0x16a1) EMITTED
        DB 083h, 0c4h, 002h, 0ebh, 004h, 0c6h, 046h, 0fdh, 000h, 08ah, 046h, 0fdh, 05eh ; 0x0b53
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0b60
FN0b67:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0b67
        DB 0d8h, 0b8h, 00ch, 001h                      ; 0x0b70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b74 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 046h, 0fdh, 000h, 0c7h, 046h, 0f8h    ; 0x0b79
        DB 000h, 000h, 016h, 08dh, 046h, 0fah, 050h, 016h, 08dh, 086h, 0f2h, 0feh, 050h, 0ffh, 076h, 018h ; 0x0b80
        DB 0ffh, 076h, 016h                            ; 0x0b90
        CALL    FAR PTR @Op17_0c11$qnv                 ; 0x0b93 9a +st3 -> (17,0x0c11) EMITTED
        DB 083h, 0c4h, 00ch, 083h, 07eh, 0fah, 0ffh, 074h ; 0x0b98
        DB 044h, 083h, 07eh, 0f8h, 000h, 075h, 03eh, 016h, 08dh, 086h, 0f2h, 0feh, 050h, 0ffh, 076h, 01ch ; 0x0ba0
        DB 0ffh, 076h, 01ah, 0ffh, 076h, 0fah, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh ; 0x0bb0
        DB 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x0bc0; e8 -> 0x0a43 intra-cell
        DB 071h, 0feh, 083h, 0c4h, 01ah, 088h, 046h, 0fdh, 0ffh, 076h, 0fah ; 0x0bd0
        CALL    FAR PTR @Op36_0256$qnv                 ; 0x0bdb 9a +st3 -> (36,0x0256) EMITTED
        DB 083h, 0c4h, 002h, 0ebh, 004h, 0c6h, 046h, 0fdh, 000h, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh ; 0x0be0
        DB 05dh, 04dh, 0cbh                            ; 0x0bf0
FN0bf3:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0bf3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c00 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 066h, 083h ; 0x0c05
        DB 07eh, 0fah, 000h, 00fh, 084h, 08ah, 000h, 0c4h, 05eh, 00eh, 026h, 083h, 03fh, 0ffh, 00fh, 084h ; 0x0c10
        DB 07fh, 000h, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 006h, 0c4h, 076h, 00eh, 026h, 08bh, 004h, 0c1h ; 0x0c20
        DB 0e0h, 003h, 003h, 0d8h, 007h, 026h, 08bh, 057h, 004h, 03bh, 056h, 012h, 075h, 063h, 0c4h, 05eh ; 0x0c30
        DB 00ah, 026h, 089h, 017h, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 006h, 0c4h, 076h, 00eh, 026h, 08bh ; 0x0c40
        DB 004h, 0c1h, 0e0h, 003h, 003h, 0d8h, 007h, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 00ah, 026h, 089h ; 0x0c50
        DB 047h, 002h, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 006h, 0c4h, 076h, 00eh, 026h, 08bh, 004h, 0c1h ; 0x0c60
        DB 0e0h, 003h, 003h, 0d8h, 007h, 066h, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 00ah, 066h, 026h, 089h ; 0x0c70
        DB 047h, 004h, 0c4h, 05eh, 00eh, 026h, 0ffh, 007h, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 08bh ; 0x0c80
        DB 007h, 0c4h, 05eh, 00eh, 026h, 03bh, 007h, 075h, 008h, 0c4h, 05eh, 00eh, 026h, 0c7h, 007h, 0ffh ; 0x0c90
        DB 0ffh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0ca0
FN0ca9:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0ca9
        DB 01eh, 08eh, 0d8h, 0b8h, 006h, 000h          ; 0x0cb0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0cb6 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 066h, 083h, 07eh, 006h                ; 0x0cbb
        DB 000h, 074h, 066h                            ; 0x0cc0
        CALL    FAR PTR @Op21_16cf$qnv                 ; 0x0cc3 9a +st3 -> (21,0x16cf) EMITTED
        DB 089h, 046h, 0f8h, 0ffh, 036h, 062h, 008h    ; 0x0cc8
        CALL    FAR PTR @Op21_1725$qnv                 ; 0x0ccf 9a +st3 -> (21,0x1725) EMITTED
        DB 083h, 0c4h, 002h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 033h ; 0x0cd4
        DB 0f6h, 0ebh, 030h, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 08bh, 0c6h, 0c1h, 0e0h, 003h, 003h, 0d8h ; 0x0ce0
        DB 066h, 026h, 0c7h, 047h, 008h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 08bh ; 0x0cf0
        DB 0c6h, 0c1h, 0e0h, 003h, 003h, 0d8h, 026h, 0ffh, 077h, 006h ; 0x0d00
        CALL    FAR PTR @Op29_0416$qnv                 ; 0x0d0a 9a +st3 -> (29,0x0416) EMITTED
        DB 083h                                        ; 0x0d0f
        DB 0c4h, 002h, 046h, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 039h, 037h, 07fh, 0c5h, 0ffh, 076h ; 0x0d10
        DB 0f8h                                        ; 0x0d20
        CALL    FAR PTR @Op21_1725$qnv                 ; 0x0d21 9a +st3 -> (21,0x1725) EMITTED
        DB 083h, 0c4h, 002h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0d26
        DB 0cbh                                        ; 0x0d30
FN0d31:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x0d31
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d3e 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 080h, 07eh, 00ch, 000h, 074h, 055h, 066h, 083h, 07eh ; 0x0d43
        DB 008h, 000h, 074h, 04eh                      ; 0x0d50
        CALL    FAR PTR @Op21_16cf$qnv                 ; 0x0d54 9a +st3 -> (21,0x16cf) EMITTED
        DB 089h, 046h, 0f8h, 0ffh, 036h, 062h, 008h    ; 0x0d59
        CALL    FAR PTR @Op21_1725$qnv                 ; 0x0d60 9a +st3 -> (21,0x1725) EMITTED
        DB 083h, 0c4h, 002h, 066h, 08bh, 046h, 008h, 066h, 089h, 046h, 0fah ; 0x0d65
        DB 0ebh, 01ah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 08bh, 0c6h, 0c1h, 0e0h, 003h, 003h, 0d8h, 026h ; 0x0d70
        DB 0ffh, 077h, 006h                            ; 0x0d80
        CALL    FAR PTR @Op29_0599$qnv                 ; 0x0d83 9a +st3 -> (29,0x0599) EMITTED
        DB 083h, 0c4h, 002h, 046h, 0c4h, 05eh, 0fah, 026h ; 0x0d88
        DB 0c4h, 01fh, 026h, 039h, 037h, 07fh, 0dbh, 0ffh, 076h, 0f8h ; 0x0d90
        CALL    FAR PTR @Op21_1725$qnv                 ; 0x0d9a 9a +st3 -> (21,0x1725) EMITTED
        DB 083h                                        ; 0x0d9f
        DB 0c4h, 002h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0da0
FN0daa:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x0daa
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h    ; 0x0db0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0db7 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 046h, 0f5h, 000h                      ; 0x0dbc
        DB 066h, 083h, 07eh, 010h, 000h, 074h, 013h, 0c7h, 046h, 0f6h, 0ffh, 0ffh, 016h, 08dh, 046h, 0f6h ; 0x0dc0
        DB 050h, 0ffh, 05eh, 010h, 083h, 0c4h, 004h, 088h, 046h, 0f5h, 08ah, 046h, 0f5h, 08dh, 066h, 0feh ; 0x0dd0
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0de0
FN0de4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch ; 0x0de4
        DB 000h                                        ; 0x0df0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0df1 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h ; 0x0df6
        DB 066h, 0c7h, 006h, 0bah, 068h, 000h, 000h, 000h, 000h, 066h, 0c7h, 006h, 0b4h, 069h, 000h, 000h ; 0x0e00
        DB 000h, 000h, 0c7h, 006h, 0beh, 069h, 000h, 000h, 066h, 083h, 07eh, 00ah, 000h, 00fh, 084h, 0bbh ; 0x0e10
        DB 000h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 01ch, 0a3h, 0bah, 069h, 0c4h, 05eh, 00ah, 026h, 08bh ; 0x0e20
        DB 047h, 01ch, 0c1h, 0e0h, 003h, 0c4h, 05eh, 00ah, 003h, 0d8h, 026h, 08bh, 047h, 01ch, 005h, 0b2h ; 0x0e30
        DB 0ffh, 0a3h, 0aah, 068h, 08bh, 046h, 00ch, 08bh, 056h, 00ah, 083h, 0c2h, 01eh, 089h, 046h, 0f8h ; 0x0e40
        DB 089h, 056h, 0f6h, 066h, 0c7h, 046h, 0f2h, 000h, 000h, 000h, 000h, 033h, 0f6h, 0ebh, 012h, 0c4h ; 0x0e50
        DB 05eh, 0f6h, 066h, 026h, 00fh, 0b6h, 047h, 001h, 066h, 001h, 046h, 0f2h, 083h, 046h, 0f6h, 008h ; 0x0e60
        DB 046h, 03bh, 036h, 0bah, 069h, 07ch, 0e8h, 066h, 08bh, 046h, 0f2h, 066h, 083h, 0c0h, 03bh, 066h ; 0x0e70; e8 -> 0x-6621 cross-cell
        DB 0bbh, 03ch, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 0a3h, 0bch, 069h, 066h, 00fh, 0bfh ; 0x0e80
        DB 006h, 0bah, 069h, 066h, 003h, 046h, 0f2h, 066h, 048h, 066h, 00fh, 0bfh, 01eh, 0bah, 069h, 066h ; 0x0e90
        DB 099h, 066h, 0f7h, 0fbh, 0a3h, 0b8h, 068h, 066h, 083h, 03eh, 0c2h, 069h, 000h, 074h, 011h, 066h ; 0x0ea0
        DB 0c7h, 006h, 0b0h, 069h, 042h, 04dh, 041h, 050h, 0c7h, 006h, 0d8h, 069h, 030h, 075h, 0ebh, 019h ; 0x0eb0
        DB 066h, 0c7h, 006h, 0b0h, 069h, 042h, 04dh, 041h, 041h, 066h, 0ffh, 036h, 0b0h, 069h ; 0x0ec0
        CALL    FAR PTR @Op21_1873$qnv                 ; 0x0ece 9a +st3 -> (21,0x1873) EMITTED
        DB 083h, 0c4h, 004h, 0a3h, 0d8h, 069h, 0e9h, 0f6h, 000h, 0ebh, 020h, 0c4h, 05eh ; 0x0ed3
        DB 006h, 026h, 0ffh, 037h, 066h, 068h, 04dh, 043h, 04fh, 04eh ; 0x0ee0
        CALL    FAR PTR @Op4_14d8$qnv                  ; 0x0eea 9a +st3 -> (4,0x14d8) EMITTED
        DB 083h                                        ; 0x0eef
        DB 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 0ffh, 00fh, 066h, 083h ; 0x0ef0
        DB 07eh, 0fah, 000h, 075h, 009h, 0c4h, 05eh, 006h, 026h, 083h, 03fh, 000h, 075h, 0d0h, 066h, 083h ; 0x0f00
        DB 07eh, 0fah, 000h, 075h, 019h                ; 0x0f10
        CALL    FAR PTR @Op21_16cf$qnv                 ; 0x0f15 9a +st3 -> (21,0x16cf) EMITTED
        DB 050h                                        ; 0x0f1a
        CALL    FAR PTR @Op21_16a1$qnv                 ; 0x0f1b 9a +st3 -> (21,0x16a1) EMITTED
        DB 083h, 0c4h, 002h, 0b0h, 001h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh ; 0x0f20
        DB 0fah, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 004h, 0a3h, 0bah, 069h, 0c4h, 05eh, 0fah, 026h, 0c4h ; 0x0f30
        DB 01fh, 026h, 08bh, 007h, 0a3h, 0bch, 069h, 0a1h, 0bch, 069h, 06bh, 0c0h, 03ch, 099h, 0f7h, 03eh ; 0x0f40
        DB 0bah, 069h, 0a3h, 0b8h, 068h, 0a1h, 0b8h, 068h, 0f7h, 02eh, 0bah, 069h, 08bh, 016h, 0bch, 069h ; 0x0f50
        DB 06bh, 0d2h, 03ch, 02bh, 0c2h, 066h, 098h, 066h, 0a3h, 0bah, 068h, 0c4h, 05eh, 0fah, 026h, 0c4h ; 0x0f60
        DB 01fh, 066h, 026h, 08bh, 047h, 008h, 066h, 0a3h, 0b0h, 069h, 066h, 0ffh, 036h, 0b0h, 069h ; 0x0f70
        CALL    FAR PTR @Op21_1873$qnv                 ; 0x0f7f 9a +st3 -> (21,0x1873) EMITTED
        DB 083h, 0c4h, 004h, 0a3h, 0d8h, 069h, 0a1h, 0d8h, 069h, 0a3h, 0aah, 068h ; 0x0f84
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah          ; 0x0f90
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x0f96 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h                ; 0x0f9b
        DB 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 083h, 0f8h, 010h, 075h, 025h, 0c4h, 05eh, 0fah ; 0x0fa0
        DB 026h, 0c4h, 01fh, 026h, 08bh, 07fh, 00ch, 083h, 0ffh, 0ffh, 074h, 016h, 057h, 066h, 068h, 046h ; 0x0fb0
        DB 054h, 041h, 047h                            ; 0x0fc0
        CALL    FAR PTR @Op4_14d8$qnv                  ; 0x0fc3 9a +st3 -> (4,0x14d8) EMITTED
        DB 083h, 0c4h, 006h, 089h, 016h, 0b6h, 069h, 0a3h ; 0x0fc8
        DB 0b4h, 069h, 0b0h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0fd0

SEG24C  ENDS
        END
