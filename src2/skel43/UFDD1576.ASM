; UFDD1576.ASM - UNLOCK.EXE ord-24 cell [0x0fdd,0x1576) (1433 B of 8103; seg 24 gid 0x10b8, census).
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
; zone md5 df0b6ccaee0b408e874b66db0b138601 fixups 39 span 1433 B
; DEBT CLASSES: st3 -> (1,*) CRT x39, (11,*) x12, (17,*) x2, (19,*) x6, (20,*) x13, (21,*) x16, (22,*) x2, (23,*) x1, (25,*) x11, (28,*) x8, (29,*) x2, (31,*) x3, (33,*) x1, (35,*) x15, (36,*) x19, (37,*) x6, (4,*) x2, (5,*) x2 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; zero standing @Op scaffolds - no own publics this round); IMP:x1 -> @OpIMP umbrellas (IMPORT#2 band, 1 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x3 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w9): TASM /ml /t; SEG24C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PB2F pad (now SEG23C only; ticket 001-exe-w9, the PB2F tail shrink) and before the SEG25C cells; DEF ordinal 24 by first appearance); BYTE SEGDEF at the 0x0fdd start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w9, org run 20261024-1400, lane ExeW9. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        PUBLIC  @Op24_1428$qnv, @Op24_13d4$qnv

        EXTRN   @Op17_02ca$qnv:FAR
        EXTRN   @Op19_0000$qnv:FAR
        EXTRN   @Op19_003a$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op20_0e39$qnv:FAR
        EXTRN   @Op20_19ce$qnv:FAR
        EXTRN   @Op20_1eca$qnv:FAR
        EXTRN   @Op25_14f4$qnv:FAR
        EXTRN   @Op31_0c0e$qnv:FAR
        EXTRN   @Op31_0c74$qnv:FAR
        EXTRN   @Op31_6a5e$qnv:FAR
        EXTRN   @Op35_1501$qnv:FAR
        EXTRN   @Op35_1565$qnv:FAR
        EXTRN   @Op35_1592$qnv:FAR
        EXTRN   @Op35_189d$qnv:FAR
        EXTRN   @Op5_0c15$qnv:FAR
        EXTRN   @Op5_10b0$qnv:FAR

SEG24C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG24C

FN0fdd:
        DB 08ch, 0d0h, 090h                            ; 0x0fdd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 056h, 000h ; 0x0fe0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0fea 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x0fef
        DB 057h, 0c6h, 006h, 0b6h, 068h, 000h          ; 0x0ff0
        CALL    FAR PTR @Op25_14f4$qnv                 ; 0x0ff6 9a +st3 -> (25,0x14f4) EMITTED
        DB 0c7h, 006h, 0a8h, 068h, 000h                ; 0x0ffb
        DB 000h, 0c7h, 006h, 0d4h, 069h, 001h, 000h, 0c7h, 006h, 0d6h, 069h, 001h, 000h, 0c6h, 006h, 01eh ; 0x1000
        DB 06ah, 001h, 00eh, 0e8h, 01eh, 0f0h, 0a2h, 01fh, 06ah, 0c7h, 006h, 0b8h, 069h, 000h, 000h, 066h ; 0x1010; e8 -> 0x0034 cross-cell
        DB 08bh, 046h, 012h, 066h, 0a3h, 0a4h, 068h, 0ffh, 076h, 018h, 0ffh, 076h, 020h, 0ffh, 076h, 01eh ; 0x1020
        DB 090h, 00eh, 0e8h, 08ah, 005h, 083h, 0c4h, 006h, 089h, 016h, 0c8h, 069h, 0a3h, 0c6h, 069h, 0ffh ; 0x1030; e8 -> 0x15bf cross-cell
        DB 036h, 0c8h, 069h, 0ffh, 036h, 0c6h, 069h, 016h, 08dh, 046h, 016h, 050h, 00eh, 0e8h, 094h, 0fdh ; 0x1040; e8 -> 0x0de4 cross-cell
        DB 083h, 0c4h, 008h, 0b4h, 000h, 089h, 046h, 0d2h, 083h, 07eh, 0d2h, 000h, 074h, 00bh, 0b0h, 000h ; 0x1050
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c7h, 046h, 0d4h, 000h, 000h, 0b8h, 001h ; 0x1060
        DB 000h, 08bh, 0f0h, 089h, 046h, 0dch, 066h, 083h, 03eh, 0a4h, 068h, 000h, 075h, 02eh, 0ffh, 076h ; 0x1070
        DB 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0f8h, 050h ; 0x1080
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x1089 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h                                  ; 0x108e
        DB 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h    ; 0x1090
        CALL    FAR PTR @Op20_19ce$qnv                 ; 0x1097 9a +st3 -> (20,0x19ce) EMITTED
        DB 083h, 0c4h, 004h, 016h                      ; 0x109c
        DB 08dh, 046h, 0f8h, 050h                      ; 0x10a0
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x10a4 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 010h, 0ffh    ; 0x10a9
        DB 076h, 00eh, 016h, 08dh, 046h, 0f8h, 050h    ; 0x10b0
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x10b7 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 066h                      ; 0x10bc
        DB 08bh, 046h, 00ah, 066h, 089h, 046h, 0d6h, 01eh, 068h, 0b2h, 068h, 068h, 0e0h, 001h, 068h, 080h ; 0x10c0
        DB 002h                                        ; 0x10d0
        CALL    FAR PTR @Op31_0c0e$qnv                 ; 0x10d1 9a +st3 -> (31,0x0c0e) EMITTED
        DB 083h, 0c4h, 008h, 089h, 016h, 0b0h, 068h, 0a3h, 0aeh, 068h ; 0x10d6
        DB 066h, 083h, 07eh, 012h, 000h, 074h, 020h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 008h ; 0x10e0
        DB 0ffh, 076h, 006h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 014h, 0ffh, 076h, 012h ; 0x10f0
        CALL    FAR PTR @Op20_1eca$qnv                 ; 0x10ff 9a +st3 -> (20,0x1eca) EMITTED
        DB 083h, 0c4h, 010h, 066h, 06ah, 00fh, 090h, 00eh, 0e8h, 044h, 002h, 083h ; 0x1104; e8 -> 0x1353 intra-cell
        DB 0c4h, 004h, 0ffh, 036h, 0bah, 069h, 016h, 08dh, 046h, 0dch, 050h, 00eh, 0e8h, 014h, 0f7h, 083h ; 0x1110; e8 -> 0x0833 cross-cell
        DB 0c4h, 006h, 089h, 056h, 0eah, 089h, 046h, 0e8h, 00eh, 0e8h, 0a5h, 0f8h, 0c7h, 006h, 0aeh, 069h ; 0x1120; e8 -> 0x-6c8 cross-cell; e8 -> 0x09d1 cross-cell
        DB 000h, 000h                                  ; 0x1130
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x1132 9a +st3 -> (35,0x189d) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h ; 0x1137
        DB 066h, 089h, 046h, 0f0h, 066h, 089h, 046h, 0f4h, 0b0h, 000h, 088h, 046h, 0dbh, 088h, 046h, 0d1h ; 0x1140
        DB 033h, 0ffh, 0ebh, 013h, 08bh, 0dfh, 0c1h, 0e3h, 002h, 08dh, 046h, 0a8h, 003h, 0d8h, 066h, 036h ; 0x1150
        DB 0c7h, 007h, 0ffh, 0ffh, 0ffh, 0ffh, 047h, 083h, 0ffh, 008h, 07ch, 0e8h, 0c7h, 006h, 0dah, 069h ; 0x1160; e8 -> 0x1835 cross-cell
        DB 000h, 000h, 066h, 0c7h, 046h, 0c8h, 000h, 000h, 000h, 000h, 0e9h, 039h, 001h, 06ah, 001h, 016h ; 0x1170
        DB 08dh, 046h, 0ech, 050h, 056h, 00eh, 0e8h, 0cbh, 0eeh, 083h, 0c4h, 008h, 089h, 056h, 0e2h, 089h ; 0x1180; e8 -> 0x0054 cross-cell
        DB 046h, 0e0h, 039h, 076h, 0dch, 07dh, 003h, 089h, 076h, 0dch, 066h, 083h, 07eh, 0e0h, 000h, 00fh ; 0x1190
        DB 084h, 00fh, 001h, 0c4h, 05eh, 0e0h, 026h, 08ah, 047h, 009h, 098h, 089h, 046h, 0deh, 083h, 07eh ; 0x11a0
        DB 0deh, 001h, 074h, 059h, 0ffh, 036h, 0a8h, 068h, 00eh, 0e8h, 0b5h, 0efh, 083h, 0c4h, 002h, 066h ; 0x11b0; e8 -> 0x0171 cross-cell
        DB 098h, 066h, 089h, 046h, 0e4h                ; 0x11c0
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x11c5 9a +st3 -> (35,0x189d) EMITTED
        DB 089h, 056h, 0ceh, 089h, 046h, 0cch          ; 0x11ca
        DB 083h, 03eh, 0dah, 069h, 000h, 075h, 022h, 066h, 08bh, 046h, 0f0h, 066h, 003h, 046h, 0e4h, 066h ; 0x11d0
        DB 083h, 0c0h, 008h, 066h, 03bh, 046h, 0cch, 07dh, 00eh, 0c7h, 006h, 0dah, 069h, 001h, 000h, 066h ; 0x11e0
        DB 08bh, 046h, 0cch, 066h, 0a3h, 0dch, 069h, 0ebh, 014h, 066h, 08bh, 046h, 0f0h, 066h, 083h, 0c0h ; 0x11f0
        DB 0ech, 066h, 03bh, 046h, 0cch, 07eh, 006h, 0c7h, 006h, 0dah, 069h, 003h, 000h, 056h, 0ffh, 036h ; 0x1200
        DB 0a8h, 068h, 066h, 0ffh, 076h, 0ech, 0ffh, 076h, 0d8h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0e2h, 0ffh ; 0x1210
        DB 076h, 0e0h, 00eh, 0e8h, 09eh, 0f1h, 083h, 0c4h, 010h, 056h, 00eh, 0e8h, 005h, 0efh, 083h, 0c4h ; 0x1220; e8 -> 0x03c4 cross-cell; e8 -> 0x0133 cross-cell
        DB 002h, 083h, 07eh, 0deh, 001h, 074h, 078h    ; 0x1230
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x1237 9a +st3 -> (35,0x189d) EMITTED
        DB 089h, 056h, 0c2h, 089h                      ; 0x123c
        DB 046h, 0c0h, 066h, 08bh, 046h, 0c0h, 066h, 02bh, 046h, 0f0h, 066h, 089h, 046h, 0c8h, 0ffh, 076h ; 0x1240
        DB 01ch, 0ffh, 076h, 01ah, 0ffh, 036h, 0a8h, 068h, 016h, 08dh, 046h, 0d4h, 050h, 0ffh, 036h, 0b6h ; 0x1250
        DB 069h, 0ffh, 036h, 0b4h, 069h, 00eh, 0e8h, 041h, 0fbh, 083h, 0c4h, 00eh, 088h, 046h, 0dbh ; 0x1260; e8 -> 0x0daa cross-cell
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x126f 9a +st3 -> (35,0x189d) EMITTED
        DB 089h, 056h, 0c6h, 089h, 046h, 0c4h, 083h, 03eh, 0dah, 069h, 000h, 075h ; 0x1274
        DB 019h, 0ffh, 036h, 0a8h, 068h, 056h, 016h, 08dh, 046h, 0dch, 050h, 066h, 0ffh, 076h, 0f0h, 066h ; 0x1280
        DB 0ffh, 076h, 0e8h, 00eh, 0e8h, 04bh, 0efh, 083h, 0c4h, 010h, 0ffh, 036h, 0a8h, 068h, 00eh, 0e8h ; 0x1290; e8 -> 0x-55d cross-cell; e8 -> 0x01e2 cross-cell; e8 -> 0x0171 cross-cell
        DB 0cfh, 0eeh, 083h, 0c4h, 002h, 066h, 098h, 066h, 001h, 046h, 0f0h, 0ffh, 006h, 0a8h, 068h, 046h ; 0x12a0
        DB 0ebh, 004h, 0c6h, 046h, 0d1h, 001h, 080h, 07eh, 0d1h, 000h, 075h, 008h, 080h, 07eh, 0dbh, 000h ; 0x12b0
        DB 00fh, 084h, 0b9h, 0feh, 08ah, 046h, 0dbh, 050h, 0ffh, 036h, 0b6h, 069h, 0ffh, 036h, 0b4h, 069h ; 0x12c0
        DB 0ffh, 036h, 0a8h, 068h, 00eh, 0e8h, 059h, 0fah, 083h, 0c4h, 008h, 066h, 083h, 03eh, 0aeh, 068h ; 0x12d0; e8 -> 0x0d31 cross-cell
        DB 000h, 074h, 019h, 0ffh, 036h, 0b0h, 068h, 0ffh, 036h, 0aeh, 068h ; 0x12e0
        CALL    FAR PTR @Op31_0c74$qnv                 ; 0x12eb 9a +st3 -> (31,0x0c74) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0c7h, 006h, 0aeh, 068h, 000h, 000h, 000h, 000h, 016h, 08dh, 046h, 0f8h ; 0x12f0
        DB 050h                                        ; 0x1300
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x1301 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h ; 0x1306
        DB 08dh, 046h, 0f8h, 050h                      ; 0x1310
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x1314 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh    ; 0x1319
        DB 076h, 006h                                  ; 0x1320
        CALL    FAR PTR @Op20_19ce$qnv                 ; 0x1322 9a +st3 -> (20,0x19ce) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0f8h, 050h ; 0x1327
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x132f 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 036h, 0c8h, 069h, 0ffh, 036h, 0c6h, 069h, 090h ; 0x1334
        DB 00eh, 0e8h, 028h, 004h, 083h, 0c4h, 004h, 08ah, 046h, 0dbh, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x1340; e8 -> 0x176c cross-cell
        DB 05dh, 04dh, 0cbh                            ; 0x1350
FN1353:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00eh, 000h ; 0x1353
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1360 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0a1h, 0b0h, 014h, 066h, 089h, 046h, 0f8h, 016h, 08dh, 046h ; 0x1365
        DB 0f8h, 050h                                  ; 0x1370
        CALL    FAR PTR @Op35_1501$qnv                 ; 0x1372 9a +st3 -> (35,0x1501) EMITTED
        DB 083h, 0c4h, 004h, 088h, 046h, 0fdh, 080h, 07eh, 0fdh ; 0x1377
        DB 000h, 074h, 042h, 0a1h, 0bah, 069h, 089h, 046h, 0f4h, 0c6h, 046h, 0f0h, 001h, 0c6h, 046h, 0f1h ; 0x1380
        DB 001h, 016h, 08dh, 046h, 0f0h, 050h, 016h, 08dh, 046h, 0f4h, 050h, 0ffh, 036h, 0a8h, 068h, 066h ; 0x1390
        DB 0ffh, 076h, 0f8h                            ; 0x13a0
        CALL    FAR PTR @Op17_02ca$qnv                 ; 0x13a3 9a +st3 -> (17,0x02ca) EMITTED
        DB 083h, 0c4h, 00eh, 080h, 07eh, 0f1h, 000h, 074h ; 0x13a8
        DB 008h                                        ; 0x13b0
        CALL    FAR PTR @Op35_1592$qnv                 ; 0x13b1 9a +st3 -> (35,0x1592) EMITTED
        DB 088h, 046h, 0fch, 080h, 07eh, 0f0h, 000h, 075h, 004h, 0c6h ; 0x13b6
        DB 046h, 0fdh, 000h, 0ebh, 005h                ; 0x13c0
        CALL    FAR PTR @Op35_1565$qnv                 ; 0x13c5 9a +st3 -> (35,0x1565) EMITTED
        DB 08ah, 046h, 0fdh, 08dh, 066h, 0feh          ; 0x13ca
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x13d0
FN13d4:
@Op24_13d4$qnv:                         ; mint @ 0x13d4 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x03f7 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x13e0 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 00ah, 000h, 074h, 014h, 01eh, 068h, 022h, 06ah ; 0x13e5
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0b9h, 008h, 000h ; 0x13f0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x13f9 9a +st3 -> (1,0x480f) EMITTED
        DB 0ebh, 014h                                  ; 0x13fe
        DB 01eh, 068h, 022h, 06ah, 0ffh, 036h, 0bch, 059h, 0ffh, 036h, 0bah, 059h ; 0x1400
        CALL    FAR PTR @Op20_0e39$qnv                 ; 0x140c 9a +st3 -> (20,0x0e39) EMITTED
        DB 083h, 0c4h, 008h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 06fh ; 0x1411; e8 -> 0x1490 intra-cell
        DB 000h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x1420
FN1428:
@Op24_1428$qnv:                         ; mint @ 0x1428 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh    ; 0x044b (XL1628)
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x1430
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1434 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 00ah, 000h, 074h, 014h    ; 0x1439
        DB 01eh, 068h, 022h, 06ah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0b9h, 008h, 000h ; 0x1440
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x144d 9a +st3 -> (1,0x480f) EMITTED
        DB 0ebh, 014h, 01eh, 068h, 022h, 06ah, 0ffh, 036h, 0bch, 059h, 0ffh, 036h, 0bah, 059h ; 0x1452
        CALL    FAR PTR @Op20_0e39$qnv                 ; 0x1460 9a +st3 -> (20,0x0e39) EMITTED
        DB 083h, 0c4h, 008h, 01eh, 068h, 022h, 06ah, 0ffh, 036h, 0bch, 059h ; 0x1465
        DB 0ffh, 036h, 0bah, 059h                      ; 0x1470
        CALL    FAR PTR @Op20_0e39$qnv                 ; 0x1474 9a +st3 -> (20,0x0e39) EMITTED
        DB 083h, 0c4h, 008h, 06ah, 001h, 0ffh, 076h    ; 0x1479
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 007h, 000h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x1480; e8 -> 0x1490 intra-cell
FN1490:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h ; 0x1490
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x149d 9a +st3 -> (1,0x41cb) EMITTED
        DB 080h, 07eh, 00ah, 000h, 074h, 005h          ; 0x14a2
        CALL    FAR PTR @Op5_10b0$qnv                  ; 0x14a8 9a +st3 -> (5,0x10b0) EMITTED
        DB 016h, 08dh, 046h                            ; 0x14ad
        DB 0f6h, 050h, 0ffh, 036h, 0bch, 059h, 0ffh, 036h, 0bah, 059h ; 0x14b0
        CALL    FAR PTR @Op20_0e39$qnv                 ; 0x14ba 9a +st3 -> (20,0x0e39) EMITTED
        DB 083h                                        ; 0x14bf
        DB 0c4h, 008h, 080h, 07eh, 00ah, 000h, 074h, 03ah, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 0ffh, 076h ; 0x14c0; st2@0x14c9 (24,0x0000) RAW/DEBT; st5@0x14cc (24,0x1545) RAW/DEBT
        DB 008h, 0ffh, 076h, 006h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h, 0ffh, 036h, 0bch, 059h ; 0x14d0
        DB 0ffh, 036h, 0bah, 059h, 0ffh, 036h, 0fch, 059h, 0ffh, 036h, 0fah, 059h, 016h, 08dh, 046h, 0f6h ; 0x14e0
        DB 050h, 00eh, 0e8h, 072h, 0f6h, 083h, 0c4h, 018h, 088h, 046h, 0f5h ; 0x14f0; e8 -> 0x0b67 cross-cell
        CALL    FAR PTR @Op31_6a5e$qnv                 ; 0x14fb 9a +st3 -> (31,0x6a5e) EMITTED
        DB 0ebh, 039h, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 066h, 06ah ; 0x1500; st2@0x1503 (24,0x0000) RAW/DEBT; st5@0x1506 (24,0x1545) RAW/DEBT
        DB 000h, 0ffh, 036h, 0bch, 059h, 0ffh, 036h, 0bah, 059h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh ; 0x1510
        DB 059h, 016h, 08dh, 046h, 0f6h, 050h, 00eh, 0e8h, 03dh, 0f6h, 083h, 0c4h, 018h, 088h, 046h, 0f5h ; 0x1520; e8 -> 0x0b67 cross-cell
        DB 066h, 06ah, 000h                            ; 0x1530
        CALL    FAR PTR @Op5_0c15$qnv                  ; 0x1533 9a +st3 -> (5,0x0c15) EMITTED
        DB 083h, 0c4h, 004h, 08ah, 046h, 0f5h, 08dh, 066h ; 0x1538
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x1540
FN1545:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x1545
        DB 006h, 000h                                  ; 0x1550
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1552 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0f8h, 066h ; 0x1557
        DB 06ah, 000h, 00eh, 0e8h, 0edh, 0fdh, 083h, 0c4h, 004h, 088h, 046h, 0fdh, 08ah, 046h, 0fdh, 08dh ; 0x1560; e8 -> 0x1353 intra-cell
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x1570

; DEBT rows:
;   0x14c9 st2 -> (24,0x0000)
;   0x14cc st5 -> (24,0x1545)
;   0x1503 st2 -> (24,0x0000)
;   0x1506 st5 -> (24,0x1545)

SEG24C  ENDS
        END
