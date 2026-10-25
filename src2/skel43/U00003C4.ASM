; U00003C4.ASM - UNLOCK.EXE ord-24 cell [0x0000,0x03c4) (964 B of 8103; seg 24 gid 0x10b8, census).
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
; zone md5 3a8079ba305355860c31d10eaf50af30 fixups 19 span 964 B
; DEBT CLASSES: st3 -> (1,*) CRT x39, (11,*) x12, (17,*) x2, (19,*) x6, (20,*) x13, (21,*) x16, (22,*) x2, (23,*) x1, (25,*) x11, (28,*) x8, (29,*) x2, (31,*) x3, (33,*) x1, (35,*) x15, (36,*) x19, (37,*) x6, (4,*) x2, (5,*) x2 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; zero standing @Op scaffolds - no own publics this round); IMP:x1 -> @OpIMP umbrellas (IMPORT#2 band, 1 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x3 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w9): TASM /ml /t; SEG24C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PB2F pad (now SEG23C only; ticket 001-exe-w9, the PB2F tail shrink) and before the SEG25C cells; DEF ordinal 24 by first appearance); WORD SEGDEF at the 0x0000 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w9, org run 20261024-1400, lane ExeW9. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op25_17af$qnv:FAR
        EXTRN   @Op25_1a62$qnv:FAR
        EXTRN   @Op25_1b8a$qnv:FAR
        EXTRN   @Op28_0f01$qnv:FAR
        EXTRN   @Op35_189d$qnv:FAR

SEG24C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG24C

FN0000:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000c 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 002h, 0c4h, 05eh, 006h, 026h, 029h, 047h, 006h ; 0x0011
        DB 0c4h, 05eh, 006h, 006h, 0c4h, 076h, 006h, 026h, 08bh, 004h, 007h, 026h, 029h, 047h, 004h, 05eh ; 0x0020
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0030
FN0034:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h ; 0x0034
        DB 000h                                        ; 0x0040
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0041 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 046h, 0fdh, 000h, 08ah, 046h, 0fdh, 08dh, 066h, 0feh ; 0x0046
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0050
FN0054:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h ; 0x0054
        DB 000h                                        ; 0x0060
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0061 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 006h, 066h, 081h, 03eh, 0b0h, 069h ; 0x0066
        DB 042h, 04dh, 041h, 050h, 00fh, 085h, 080h, 000h, 03bh, 036h, 0d8h, 069h, 07fh, 070h, 03bh, 036h ; 0x0070
        DB 0d6h, 069h, 07ch, 04eh, 0ebh, 046h, 06ah, 001h, 016h, 08dh, 046h, 0fah, 050h, 01eh, 068h, 0cch ; 0x0080
        DB 069h, 090h, 00eh, 0e8h, 0aeh, 017h, 083h, 0c4h, 00ah, 08bh, 0f8h, 01eh, 068h, 0cch, 069h, 090h ; 0x0090; e8 -> 0x1844 cross-cell
        DB 00eh, 0e8h, 0feh, 016h, 083h, 0c4h, 004h, 089h, 046h, 0f8h, 066h, 081h, 03eh, 0cch, 069h, 053h ; 0x00a0; e8 -> 0x17a2 cross-cell
        DB 054h, 04fh, 050h, 074h, 00ah, 00bh, 0ffh, 075h, 006h, 083h, 07eh, 0f8h, 000h, 074h, 00dh, 033h ; 0x00b0
        DB 0d2h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 03bh, 036h, 0d6h, 069h ; 0x00c0
        DB 07dh, 0b4h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 056h, 066h, 0ffh, 036h, 0b0h, 069h ; 0x00d0
        CALL    FAR PTR @Op25_1b8a$qnv                 ; 0x00de 9a +st3 -> (25,0x1b8a) EMITTED
        DB 083h, 0c4h, 00ah, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ebh, 008h, 066h, 0c7h ; 0x00e3
        DB 046h, 0fah, 000h, 000h, 000h, 000h, 0ebh, 02ch, 08ah, 046h, 00ch, 050h, 0ffh, 076h, 00ah, 0ffh ; 0x00f0
        DB 076h, 008h, 08dh, 044h, 07fh, 050h, 066h, 0ffh, 036h, 0b0h, 069h ; 0x0100
        CALL    FAR PTR @Op25_1a62$qnv                 ; 0x010b 9a +st3 -> (25,0x1a62) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 004h ; 0x0110
        DB 089h, 036h, 0d6h, 069h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x0120
        DB 05dh, 04dh, 0cbh                            ; 0x0130
FN0133:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0133
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x013f 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 006h, 066h, 081h, 03eh, 0b0h, 069h, 042h, 04dh ; 0x0144
        DB 041h, 050h, 075h, 004h, 08bh, 0feh, 0ebh, 005h, 08dh, 044h, 07fh, 08bh, 0f8h, 057h, 066h, 0ffh ; 0x0150
        DB 036h, 0b0h, 069h                            ; 0x0160
        CALL    FAR PTR @Op25_17af$qnv                 ; 0x0163 9a +st3 -> (25,0x17af) EMITTED
        DB 083h, 0c4h, 006h, 05fh, 05eh, 01fh, 05dh, 04dh ; 0x0168
        DB 0cbh                                        ; 0x0170
FN0171:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0171
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x017d 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 0c6h, 069h, 000h, 074h, 016h, 08bh, 046h, 006h, 0c1h, 0e0h, 003h ; 0x0182
        DB 0c4h, 01eh, 0c6h, 069h, 003h, 0d8h, 026h, 08ah, 047h, 01fh, 0b4h, 000h, 08bh, 0d0h, 0ebh, 004h ; 0x0190
        DB 08bh, 016h, 0b8h, 068h, 08bh, 0c2h, 01fh, 05dh, 04dh, 0cbh ; 0x01a0
FN01aa:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x01aa
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x01b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x01b6 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 0c6h, 069h                ; 0x01bb
        DB 000h, 074h, 016h, 08bh, 046h, 006h, 0c1h, 0e0h, 003h, 0c4h, 01eh, 0c6h, 069h, 003h, 0d8h, 026h ; 0x01c0
        DB 08ah, 047h, 020h, 0b4h, 000h, 08bh, 0d0h, 0ebh, 003h, 0bah, 001h, 000h, 08bh, 0c2h, 01fh, 05dh ; 0x01d0
        DB 04dh, 0cbh                                  ; 0x01e0
FN01e2:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01eh, 000h ; 0x01e2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x01ef 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 014h, 066h, 0c7h, 046h, 0eah, 000h, 000h, 000h ; 0x01f4
        DB 000h                                        ; 0x0200
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x0201 9a +st3 -> (35,0x189d) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h ; 0x0206
        DB 02bh, 046h, 00ah, 066h, 089h, 046h, 0f6h, 057h, 00eh, 0e8h, 055h, 0ffh, 083h, 0c4h, 002h, 050h ; 0x0210; e8 -> 0x0171 intra-cell
        DB 057h, 00eh, 0e8h, 085h, 0ffh, 083h, 0c4h, 002h, 05ah, 02bh, 0d0h, 066h, 00fh, 0bfh, 0c2h, 066h ; 0x0220; e8 -> 0x01aa intra-cell
        DB 089h, 046h, 0e2h, 066h, 08bh, 046h, 0e2h, 066h, 089h, 046h, 0e6h, 0c6h, 046h, 0e1h, 000h, 0e9h ; 0x0230
        DB 03dh, 001h                                  ; 0x0240
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x0242 9a +st3 -> (35,0x189d) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h ; 0x0247
        DB 066h, 02bh, 046h, 00ah, 066h, 089h, 046h, 0f6h, 066h, 08bh, 046h, 0e6h, 066h, 02bh, 046h, 0f6h ; 0x0250
        DB 066h, 089h, 046h, 0f2h, 0e9h, 00ch, 001h    ; 0x0260
        CALL    FAR PTR @Op28_0f01$qnv                 ; 0x0267 9a +st3 -> (28,0x0f01) EMITTED
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x026c 9a +st3 -> (35,0x189d) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 02bh, 046h, 00ah, 066h, 089h ; 0x0271
        DB 046h, 0f6h, 066h, 08bh, 046h, 0e6h, 066h, 02bh, 046h, 0f6h, 066h, 089h, 046h, 0f2h, 0c4h, 05eh ; 0x0280
        DB 00eh, 026h, 08bh, 007h, 03bh, 006h, 0d8h, 069h, 00fh, 08dh, 0d7h, 000h, 080h, 07eh, 0e1h, 000h ; 0x0290
        DB 075h, 000h, 066h, 083h, 03eh, 0c2h, 069h, 000h, 00fh, 084h, 084h, 000h ; 0x02a0
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x02ac 9a +st3 -> (35,0x189d) EMITTED
        DB 089h, 056h, 0f8h, 089h, 046h, 0f6h, 06ah, 000h, 016h, 08dh, 046h, 0eeh, 050h, 01eh, 068h ; 0x02b1
        DB 0cch, 069h, 090h, 00eh, 0e8h, 07dh, 015h, 083h, 0c4h, 00ah, 08bh, 0f0h, 066h, 083h, 07eh, 0eeh ; 0x02c0; e8 -> 0x1844 cross-cell
        DB 000h, 075h, 00bh, 066h, 081h, 03eh, 0cch, 069h, 04bh, 045h, 059h, 046h, 075h, 04ch, 0c6h, 046h ; 0x02d0
        DB 0e1h, 000h, 066h, 081h, 03eh, 0cch, 069h, 042h, 04dh, 041h, 050h, 075h, 006h, 0c4h, 05eh, 00eh ; 0x02e0
        DB 026h, 0ffh, 007h, 01eh, 068h, 0cch, 069h, 090h, 00eh, 0e8h, 0a6h, 014h, 083h, 0c4h, 004h ; 0x02f0; e8 -> 0x17a2 cross-cell
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x02ff 9a +st3 -> (35,0x189d) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 02bh, 046h ; 0x0304
        DB 0f6h, 066h, 089h, 046h, 0f6h, 066h, 08bh, 046h, 0f6h, 066h, 03bh, 006h, 0e0h, 069h, 07eh, 008h ; 0x0310
        DB 066h, 08bh, 046h, 0f6h, 066h, 0a3h, 0e0h, 069h, 0ebh, 004h, 0c6h, 046h, 0e1h, 001h, 0ebh, 02dh ; 0x0320
        DB 06ah, 000h, 016h, 08dh, 046h, 0fah, 050h, 0c4h, 05eh, 00eh, 026h, 0ffh, 037h, 00eh, 0e8h, 013h ; 0x0330; e8 -> 0x0054 intra-cell
        DB 0fdh, 083h, 0c4h, 008h, 089h, 056h, 0f0h, 089h, 046h, 0eeh, 066h, 083h, 07eh, 0eeh, 000h, 074h ; 0x0340
        DB 008h, 0c4h, 05eh, 00eh, 026h, 0ffh, 007h, 0ebh, 004h, 0c6h, 046h, 0e1h, 001h ; 0x0350
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x035d 9a +st3 -> (35,0x189d) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 02bh, 046h, 00ah, 066h ; 0x0362
        DB 089h, 046h, 0f6h, 066h, 08bh, 046h, 0f2h, 066h, 03bh, 046h, 006h, 00fh, 08dh, 0e8h, 0feh, 066h ; 0x0370; e8 -> 0x6a7e cross-cell
        DB 08bh, 046h, 0f6h, 066h, 03bh, 046h, 0e6h, 00fh, 08ch, 0b7h, 0feh, 05fh, 05eh, 08dh, 066h, 0feh ; 0x0380
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0390
FN0394:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0394
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x03a0 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah, 046h, 006h, 0a2h, 0b6h, 068h, 01fh, 05dh, 04dh, 0cbh ; 0x03a5
FN03af:
        DB 08ch                                        ; 0x03af
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x03b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x03bb 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x03c0

SEG24C  ENDS
        END
