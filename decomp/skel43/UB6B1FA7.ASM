; UB6B1FA7.ASM - UNLOCK.EXE ord-24 cell [0x1b6b,0x1fa7) (1084 B of 8103; seg 24 gid 0x10b8, census).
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
; zone md5 f3048860964646436ecb1fc6d15ca0a5 fixups 16 span 1084 B
; DEBT CLASSES: st3 -> (1,*) CRT x39, (11,*) x12, (17,*) x2, (19,*) x6, (20,*) x13, (21,*) x16, (22,*) x2, (23,*) x1, (25,*) x11, (28,*) x8, (29,*) x2, (31,*) x3, (33,*) x1, (35,*) x15, (36,*) x19, (37,*) x6, (4,*) x2, (5,*) x2 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; zero standing @Op scaffolds - no own publics this round); IMP:x1 -> @OpIMP umbrellas (IMPORT#2 band, 1 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x3 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w9): TASM /ml /t; SEG24C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PB2F pad (now SEG23C only; ticket 001-exe-w9, the PB2F tail shrink) and before the SEG25C cells; DEF ordinal 24 by first appearance); BYTE SEGDEF at the 0x1b6b start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w9, org run 20261024-1400, lane ExeW9. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_1ac5$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op25_1c44$qnv:FAR
        EXTRN   @Op28_0e8f$qnv:FAR
        EXTRN   @Op28_0f7d$qnv:FAR
        EXTRN   @Op36_0312$qnv:FAR
        EXTRN   @Op36_03f2$qnv:FAR

SEG24C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG24C

FN1b6b:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x1b6b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x1b70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b78 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh                            ; 0x1b7d
        DB 00ah, 066h, 026h, 0c7h, 007h, 000h, 000h, 000h, 000h, 066h, 083h, 03eh, 0c6h, 069h, 000h, 00fh ; 0x1b80
        DB 084h, 0b9h, 000h, 066h, 08bh, 046h, 006h, 066h, 083h, 0c0h, 010h, 066h, 089h, 046h, 0fah, 08ah ; 0x1b90
        DB 046h, 00eh, 050h, 066h, 0ffh, 076h, 0fah, 0ffh, 036h, 0d4h, 069h, 066h, 068h, 057h, 041h, 056h ; 0x1ba0
        DB 045h                                        ; 0x1bb0
        CALL    FAR PTR @Op25_1c44$qnv                 ; 0x1bb1 9a +st3 -> (25,0x1c44) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h ; 0x1bb6
        DB 083h, 07eh, 0f6h, 000h, 00fh, 084h, 082h, 000h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x1bc0
        CALL    FAR PTR @Op28_0e8f$qnv                 ; 0x1bce 9a +st3 -> (28,0x0e8f) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0f6h, 0a1h, 0d4h, 069h, 026h, 089h, 047h, 002h ; 0x1bd3
        DB 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 08bh, 046h, 0f6h, 005h, 010h, 000h, 0ffh, 076h ; 0x1be0
        DB 0f8h, 050h, 016h, 08dh, 046h, 0fah, 050h, 0ffh, 036h, 0cah, 069h ; 0x1bf0
        CALL    FAR PTR @Op36_03f2$qnv                 ; 0x1bfb 9a +st3 -> (36,0x03f2) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 0f0h, 0c4h, 05eh, 0f6h, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 047h ; 0x1c00
        DB 004h, 0ffh, 006h, 0d4h, 069h, 0c4h, 05eh, 00ah, 066h, 08bh, 046h, 0f6h, 066h, 026h, 089h, 007h ; 0x1c10
        DB 080h, 03eh, 01eh, 06ah, 000h, 075h, 023h, 0c4h, 01eh, 0c6h, 069h, 066h, 026h, 0ffh, 077h, 018h ; 0x1c20
        DB 0c4h, 01eh, 0c6h, 069h, 026h, 0ffh, 077h, 016h, 066h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 0ffh ; 0x1c30
        DB 076h, 0f6h                                  ; 0x1c40
        CALL    FAR PTR @Op28_0f7d$qnv                 ; 0x1c42 9a +st3 -> (28,0x0f7d) EMITTED
        DB 083h, 0c4h, 00eh, 0ebh, 00fh, 01eh, 068h, 0eah, 015h ; 0x1c47
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x1c50 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 0beh, 0ffh, 0ffh, 08bh, 0c6h, 05eh, 08dh, 066h ; 0x1c55
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x1c60
FN1c65:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x1c65
        DB 004h, 000h                                  ; 0x1c70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c72 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 00ah, 066h, 026h, 0c7h, 007h, 000h ; 0x1c77
        DB 000h, 000h, 000h, 066h, 083h, 03eh, 0c6h, 069h, 000h, 00fh, 084h, 03bh, 001h, 066h, 08bh, 046h ; 0x1c80
        DB 006h, 066h, 089h, 046h, 0fah, 08ah, 046h, 00eh, 050h, 066h, 0ffh, 076h, 0fah, 0ffh, 036h, 0d6h ; 0x1c90
        DB 069h, 066h, 068h, 042h, 04dh, 041h, 050h    ; 0x1ca0
        CALL    FAR PTR @Op25_1c44$qnv                 ; 0x1ca7 9a +st3 -> (25,0x1c44) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h                      ; 0x1cac
        DB 05eh, 00ah, 026h, 089h, 057h, 002h, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 066h, 026h, 083h, 03fh ; 0x1cb0
        DB 000h, 00fh, 084h, 0ebh, 000h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 00ah ; 0x1cc0
        DB 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 016h, 08dh, 046h, 0fah, 050h, 0ffh, 036h, 0cah, 069h ; 0x1cd0
        CALL    FAR PTR @Op36_03f2$qnv                 ; 0x1ce0 9a +st3 -> (36,0x03f2) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 0f0h, 0ffh, 006h, 0d6h, 069h, 0c4h, 05eh ; 0x1ce5
        DB 00ah, 026h, 0c4h, 01fh, 026h, 08bh, 007h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 00ah ; 0x1cf0
        DB 026h, 0c4h, 01fh, 026h, 08bh, 017h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h ; 0x1d00
        DB 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 08bh ; 0x1d10
        DB 047h, 002h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 08bh ; 0x1d20
        DB 057h, 002h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 00ah, 026h, 0c4h ; 0x1d30
        DB 01fh, 026h, 089h, 047h, 002h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 004h, 025h ; 0x1d40
        DB 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 08bh, 057h, 004h, 0c1h ; 0x1d50
        DB 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 089h ; 0x1d60
        DB 047h, 004h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 006h, 025h, 0ffh, 000h, 0c1h ; 0x1d70
        DB 0e0h, 008h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 08bh, 057h, 006h, 0c1h, 0fah, 008h, 081h ; 0x1d80
        DB 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 089h, 047h, 006h, 0c4h ; 0x1d90
        DB 05eh, 00ah, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 00eh, 0e8h, 053h, 0e2h, 083h, 0c4h, 004h ; 0x1da0; e8 -> 0x0000 cross-cell
        DB 0ebh, 014h, 066h, 0ffh, 076h, 0fah, 06ah, 003h, 0ffh, 036h, 0cah, 069h ; 0x1db0
        CALL    FAR PTR @Op36_0312$qnv                 ; 0x1dbc 9a +st3 -> (36,0x0312) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0f0h, 0ebh, 00fh, 01eh, 068h, 006h, 016h ; 0x1dc1
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x1dcc 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 0beh, 0ffh, 0ffh, 08bh, 0c6h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1dd1
        DB 0cbh                                        ; 0x1de0
FN1de1:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1de1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1dee 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 00ah, 066h, 026h, 0c7h, 007h, 000h, 000h, 000h, 000h, 066h ; 0x1df3
        DB 083h, 03eh, 0c6h, 069h, 000h, 00fh, 084h, 085h, 001h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h ; 0x1e00
        DB 0fah, 080h, 07eh, 00eh, 000h, 00fh, 084h, 05fh, 001h, 06ah, 001h, 066h, 0ffh, 076h, 0fah, 06ah ; 0x1e10
        DB 001h, 066h, 068h, 04bh, 045h, 059h, 046h    ; 0x1e20
        CALL    FAR PTR @Op25_1c44$qnv                 ; 0x1e27 9a +st3 -> (25,0x1c44) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h                      ; 0x1e2c
        DB 05eh, 00ah, 026h, 089h, 057h, 002h, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 066h, 026h, 083h, 03fh ; 0x1e30
        DB 000h, 00fh, 084h, 031h, 001h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 00ah ; 0x1e40
        DB 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 016h, 08dh, 046h, 0fah, 050h, 0ffh, 036h, 0cah, 069h ; 0x1e50
        CALL    FAR PTR @Op36_03f2$qnv                 ; 0x1e60 9a +st3 -> (36,0x03f2) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 0f0h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh ; 0x1e65
        DB 026h, 08bh, 007h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h ; 0x1e70
        DB 08bh, 017h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 00ah, 026h, 0c4h ; 0x1e80
        DB 01fh, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 004h, 025h, 0ffh ; 0x1e90
        DB 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 08bh, 057h, 004h, 0c1h, 0fah ; 0x1ea0
        DB 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 089h, 047h ; 0x1eb0
        DB 004h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 006h, 025h, 0ffh, 000h, 0c1h, 0e0h ; 0x1ec0
        DB 008h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 08bh, 057h, 006h, 0c1h, 0fah, 008h, 081h, 0e2h ; 0x1ed0
        DB 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 089h, 047h, 006h, 0c4h, 05eh ; 0x1ee0
        DB 00ah, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 008h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh ; 0x1ef0
        DB 00ah, 026h, 0c4h, 01fh, 026h, 08bh, 057h, 008h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh ; 0x1f00
        DB 0c2h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 089h, 047h, 008h, 0c4h, 05eh, 00ah, 026h, 0c4h ; 0x1f10
        DB 01fh, 026h, 08bh, 047h, 00ah, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 00ah, 026h, 0c4h ; 0x1f20
        DB 01fh, 026h, 08bh, 057h, 00ah, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh ; 0x1f30
        DB 00ah, 026h, 0c4h, 01fh, 026h, 089h, 047h, 00ah, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 026h, 08ah ; 0x1f40
        DB 047h, 00fh, 098h, 024h, 0ffh, 0c0h, 0e0h, 008h, 0c4h, 05eh, 00ah, 026h, 0c4h, 01fh, 050h, 026h ; 0x1f50
        DB 08ah, 047h, 00fh, 098h, 0c1h, 0f8h, 008h, 024h, 0ffh, 05ah, 00ah, 0d0h, 0c4h, 05eh, 00ah, 026h ; 0x1f60
        DB 0c4h, 01fh, 026h, 088h, 057h, 00fh, 0ebh, 014h, 066h, 0ffh, 076h, 0fah, 06ah, 003h, 0ffh, 036h ; 0x1f70
        DB 0cah, 069h                                  ; 0x1f80
        CALL    FAR PTR @Op36_0312$qnv                 ; 0x1f82 9a +st3 -> (36,0x0312) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0f0h, 0ebh, 00fh, 01eh, 068h ; 0x1f87
        DB 022h, 016h                                  ; 0x1f90
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x1f92 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 0beh, 0ffh, 0ffh, 08bh, 0c6h, 05eh ; 0x1f97
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x1fa0

SEG24C  ENDS
        END
