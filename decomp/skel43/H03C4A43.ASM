; H03C4A43.ASM - HH16.EXE ord-24 cell [0x03c4,0x0a43) (1663 B of 8103; seg 24 gid 0x10b8, census).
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
; zone md5 5e01abcce837a9c8c21831d5b1f93169 fixups 27 span 1663 B
; DEBT CLASSES: st3 -> (1,*) CRT x39, (11,*) x12, (17,*) x2, (19,*) x6, (20,*) x13, (21,*) x16, (22,*) x2, (23,*) x1, (25,*) x11, (28,*) x8, (29,*) x2, (31,*) x3, (33,*) x1, (35,*) x15, (36,*) x19, (37,*) x6, (4,*) x2, (5,*) x2 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; zero standing @Op scaffolds - no own publics this round); IMP:x1 -> @OpIMP umbrellas (IMPORT#2 band, 1 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x3 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w9): TASM /ml /t; SEG24C group in both EXE RSPs target-offset order (this chain slots after the shrunk S43PB2F pad (now SEG23C only; ticket 001-exe-w9, the PB2F tail shrink) and before the SEG25C cells; DEF ordinal 24 by first appearance); WORD SEGDEF at the 0x03c4 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w9, org run 20261024-1400, lane ExeW9. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_1ac5$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op20_0e39$qnv:FAR
        EXTRN   @Op20_1eca$qnv:FAR
        EXTRN   @Op20_2302$qnv:FAR
        EXTRN   @Op23_103e$qnv:FAR
        EXTRN   @Op25_1b8a$qnv:FAR
        EXTRN   @Op28_0f7d$qnv:FAR
        EXTRN   @Op35_18e5$qnv:FAR
        EXTRN   @Op36_0c32$qnv:FAR
        EXTRN   @Op36_0cfe$qnv:FAR
        EXTRN   @Op36_0d34$qnv:FAR
        EXTRN   @Op36_0de0$qnv:FAR
        EXTRN   @Op36_0ed5$qnv:FAR

SEG24C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG24C

FN03c4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 05eh ; 0x03c4
        DB 000h                                        ; 0x03d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x03d1 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0a1h, 040h, 073h, 02bh, 006h, 03ch, 073h, 089h ; 0x03d6
        DB 046h, 0c6h, 0a1h, 03eh, 073h, 02bh, 006h, 03ah, 073h, 089h, 046h, 0c4h, 0c4h, 05eh, 006h, 026h ; 0x03e0
        DB 08ah, 047h, 009h, 098h, 089h, 046h, 0c2h, 083h, 07eh, 0c2h, 002h, 00fh, 084h, 014h, 003h, 0c4h ; 0x03f0
        DB 05eh, 006h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 026h, 003h, 007h, 050h, 0c4h, 05eh, 006h ; 0x0400
        DB 026h, 08bh, 047h, 002h, 0c4h, 05eh, 006h, 026h, 003h, 047h, 006h, 050h, 0c4h, 05eh, 006h, 026h ; 0x0410
        DB 0ffh, 037h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h, 016h, 08dh, 046h, 0f6h, 050h ; 0x0420
        CALL    FAR PTR @Op36_0c32$qnv                 ; 0x042e 9a +st3 -> (36,0x0c32) EMITTED
        DB 083h, 0c4h, 00ch, 08bh, 046h, 0fah, 03bh, 006h, 03eh, 073h, 07eh, 006h, 0a1h ; 0x0433
        DB 03eh, 073h, 089h, 046h, 0fah, 08bh, 046h, 0f6h, 089h, 046h, 0d0h, 08bh, 046h, 0f8h, 089h, 046h ; 0x0440
        DB 0d2h, 08bh, 046h, 0fah, 089h, 046h, 0d4h, 08bh, 046h, 0fch, 089h, 046h, 0d6h, 08bh, 046h, 0f6h ; 0x0450
        DB 0f7h, 0d8h, 050h, 08bh, 046h, 0f8h, 0f7h, 0d8h, 050h, 016h, 08dh, 046h, 0d0h, 050h ; 0x0460
        CALL    FAR PTR @Op36_0cfe$qnv                 ; 0x046e 9a +st3 -> (36,0x0cfe) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 046h, 0d6h, 089h, 046h, 0d8h, 08bh, 046h, 0f6h, 089h ; 0x0473
        DB 046h, 0eeh, 08bh, 046h, 0f8h, 089h, 046h, 0f0h, 08bh, 046h, 0fah, 089h, 046h, 0f2h, 08bh, 046h ; 0x0480
        DB 0fch, 089h, 046h, 0f4h, 08bh, 046h, 0eeh, 089h, 046h, 0e6h, 08bh, 046h, 0f0h, 089h, 046h, 0e8h ; 0x0490; e8 -> 0x4b2d cross-cell
        DB 08bh, 046h, 0f2h, 089h, 046h, 0eah, 08bh, 046h, 0f4h, 089h, 046h, 0ech, 0ffh, 036h, 03ah, 073h ; 0x04a0
        DB 0ffh, 036h, 03ch, 073h, 016h, 08dh, 046h, 0e6h, 050h ; 0x04b0
        CALL    FAR PTR @Op36_0cfe$qnv                 ; 0x04b9 9a +st3 -> (36,0x0cfe) EMITTED
        DB 083h, 0c4h                                  ; 0x04be
        DB 008h, 08bh, 046h, 0eeh, 089h, 046h, 0deh, 08bh, 046h, 0f0h, 089h, 046h, 0e0h, 08bh, 046h, 0f2h ; 0x04c0
        DB 089h, 046h, 0e2h, 08bh, 046h, 0f4h, 089h, 046h, 0e4h, 08bh, 046h, 0eeh, 0f7h, 0d8h, 050h, 08bh ; 0x04d0
        DB 046h, 0f0h, 0f7h, 0d8h, 050h, 016h, 08dh, 046h, 0deh, 050h ; 0x04e0
        CALL    FAR PTR @Op36_0cfe$qnv                 ; 0x04ea 9a +st3 -> (36,0x0cfe) EMITTED
        DB 083h                                        ; 0x04ef
        DB 0c4h, 008h, 066h, 0a1h, 0c6h, 071h, 066h, 089h, 046h, 0dah, 0c4h, 05eh, 006h, 026h, 080h, 07fh ; 0x04f0
        DB 00ah, 000h, 075h, 00bh, 08bh, 056h, 008h, 08bh, 046h, 006h, 005h, 00ch, 000h, 0ebh, 00dh, 0c4h ; 0x0500
        DB 05eh, 006h, 08bh, 056h, 008h, 08bh, 046h, 006h, 026h, 003h, 047h, 01ch, 089h, 056h, 0aah, 089h ; 0x0510
        DB 046h, 0a8h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 00ah, 000h, 075h, 00eh, 08bh, 056h, 010h, 08bh ; 0x0520
        DB 046h, 00eh, 005h, 0f4h, 0ffh, 083h, 0d2h, 0ffh, 0ebh, 00bh, 0c4h, 05eh, 006h, 026h, 08bh, 057h ; 0x0530
        DB 022h, 026h, 08bh, 047h, 020h, 003h, 046h, 0a8h, 083h, 0d2h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e2h ; 0x0540; st5@0x054c IMPORT#2:113 RAW/DEBT
        DB 003h, 056h, 0aah, 089h, 056h, 0aeh, 089h, 046h, 0ach, 066h, 08bh, 046h, 0dah, 066h, 089h, 046h ; 0x0550
        DB 0b0h, 08bh, 046h, 0dch, 08bh, 056h, 0dah, 003h, 016h, 0cah, 071h, 089h, 046h, 0b6h, 089h, 056h ; 0x0560
        DB 0b4h, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 00bh, 098h, 025h, 001h, 000h, 066h, 098h, 066h, 089h ; 0x0570
        DB 046h, 0b8h, 08bh, 046h, 0d4h, 089h, 046h, 0bch, 08bh, 046h, 0d8h, 089h, 046h, 0beh, 016h, 08dh ; 0x0580
        DB 046h, 0a0h, 050h                            ; 0x0590
        CALL    FAR PTR @Op23_103e$qnv                 ; 0x0593 9a +st3 -> (23,0x103e) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0d0h, 050h ; 0x0598
        CALL    FAR PTR @Op36_0ed5$qnv                 ; 0x05a0 9a +st3 -> (36,0x0ed5) EMITTED
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 00fh, 085h, 065h, 001h, 066h, 083h ; 0x05a5
        DB 03eh, 0bch, 071h, 000h, 075h, 009h, 016h, 08dh, 046h, 0e6h, 050h, 06ah, 000h, 0ebh, 027h, 016h ; 0x05b0
        DB 08dh, 046h, 0e6h, 050h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh ; 0x05c0
        DB 036h, 0beh, 071h, 0ffh, 036h, 0bch, 071h    ; 0x05d0
        CALL    FAR PTR @Op20_1eca$qnv                 ; 0x05d7 9a +st3 -> (20,0x1eca) EMITTED
        DB 083h, 0c4h, 010h, 016h                      ; 0x05dc
        DB 08dh, 046h, 0e6h, 050h, 06ah, 001h, 0ffh, 076h, 0d8h, 0ffh, 076h, 0dch, 0ffh, 076h, 0dah, 0ffh ; 0x05e0
        DB 076h, 00ch, 0ffh, 076h, 00ah                ; 0x05f0
        CALL    FAR PTR @Op20_2302$qnv                 ; 0x05f5 9a +st3 -> (20,0x2302) EMITTED
        DB 083h, 0c4h, 010h, 08dh, 076h, 0f6h          ; 0x05fa
        DB 08ch, 0d0h, 08bh, 03eh, 0c6h, 072h, 0c1h, 0e7h, 003h, 01eh, 007h, 081h, 0c7h, 0d6h, 071h, 01eh ; 0x0600
        DB 08eh, 0d8h, 0fch, 0b9h, 004h, 000h, 0f3h, 0a5h, 01fh, 0ffh, 006h, 0c6h, 072h, 083h, 03eh, 0c6h ; 0x0610
        DB 072h, 01eh, 07ch, 00ch, 01eh, 068h, 0c8h, 01bh ; 0x0620
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x0628 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x062d
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 009h, 000h, 00fh, 085h, 0d7h, 000h, 083h, 03eh, 0f2h, 072h ; 0x0630
        DB 000h, 00fh, 085h, 0ceh, 000h, 0ebh, 044h, 016h, 08dh, 046h, 0c8h, 050h, 0ffh, 036h, 09ah, 014h ; 0x0640
        DB 0ffh, 036h, 098h, 014h                      ; 0x0650
        CALL    FAR PTR @Op20_0e39$qnv                 ; 0x0654 9a +st3 -> (20,0x0e39) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0c8h    ; 0x0659
        DB 050h, 00eh, 0e8h, 04ah, 0fdh, 083h, 0c4h, 004h, 016h, 08dh, 046h, 0c8h, 050h, 016h, 08dh, 046h ; 0x0660; e8 -> 0x03af cross-cell
        DB 0c8h, 050h, 0ffh, 036h, 09ah, 014h, 0ffh, 036h, 098h, 014h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0670
        CALL    FAR PTR @Op20_1eca$qnv                 ; 0x0680 9a +st3 -> (20,0x1eca) EMITTED
        DB 083h, 0c4h, 010h, 0e9h, 082h, 000h, 0c7h, 046h, 0c0h, 000h, 000h ; 0x0685
        DB 0ebh, 072h, 08dh, 046h, 0c8h, 016h, 050h, 08bh, 046h, 0c0h, 0c1h, 0e0h, 003h, 005h, 0d6h, 071h ; 0x0690
        DB 01eh, 050h, 0b9h, 008h, 000h                ; 0x06a0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x06a5 9a +st3 -> (1,0x480f) EMITTED
        DB 016h, 08dh, 046h, 0c8h, 050h, 00eh          ; 0x06aa
        DB 0e8h, 0fch, 0fch, 083h, 0c4h, 004h, 0ffh, 036h, 03ah, 073h, 0ffh, 036h, 03ch, 073h, 016h, 08dh ; 0x06b0; e8 -> 0x03af cross-cell
        DB 046h, 0c8h, 050h                            ; 0x06c0
        CALL    FAR PTR @Op36_0cfe$qnv                 ; 0x06c3 9a +st3 -> (36,0x0cfe) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0c8h, 050h ; 0x06c8
        DB 01eh, 068h, 03ah, 073h, 016h, 08dh, 046h, 0c8h, 050h ; 0x06d0
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x06d9 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h                                  ; 0x06de
        DB 00ch, 016h, 08dh, 046h, 0c8h, 050h, 016h, 08dh, 046h, 0c8h, 050h, 0ffh, 036h, 09ah, 014h, 0ffh ; 0x06e0
        DB 036h, 098h, 014h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x06f0
        CALL    FAR PTR @Op20_1eca$qnv                 ; 0x06f9 9a +st3 -> (20,0x1eca) EMITTED
        DB 083h, 0c4h                                  ; 0x06fe
        DB 010h, 0ffh, 046h, 0c0h, 08bh, 046h, 0c0h, 03bh, 006h, 0c6h, 072h, 07ch, 085h, 0c7h, 006h, 0c6h ; 0x0700
        DB 072h, 000h, 000h, 083h, 03eh, 0f2h, 072h, 001h, 075h, 070h, 083h, 03eh, 0c6h, 072h, 001h, 07eh ; 0x0710
        DB 066h, 0a1h, 0d6h, 071h, 089h, 046h, 0c8h, 0a1h, 0d8h, 071h, 089h, 046h, 0cah, 0a1h, 0dah, 071h ; 0x0720
        DB 089h, 046h, 0cch, 0a1h, 0dch, 071h, 089h, 046h, 0ceh, 0c7h, 046h, 0c0h, 001h, 000h, 0ebh, 020h ; 0x0730
        DB 016h, 08dh, 046h, 0c8h, 050h, 08bh, 046h, 0c0h, 0c1h, 0e0h, 003h, 005h, 0d6h, 071h, 01eh, 050h ; 0x0740
        DB 016h, 08dh, 046h, 0c8h, 050h                ; 0x0750
        CALL    FAR PTR @Op36_0d34$qnv                 ; 0x0755 9a +st3 -> (36,0x0d34) EMITTED
        DB 083h, 0c4h, 00ch, 0ffh, 046h, 0c0h          ; 0x075a
        DB 08bh, 046h, 0c0h, 03bh, 006h, 0c6h, 072h, 07ch, 0d7h, 0c7h, 006h, 0c6h, 072h, 001h, 000h, 08bh ; 0x0760
        DB 046h, 0c8h, 0a3h, 0d6h, 071h, 08bh, 046h, 0cah, 0a3h, 0d8h, 071h, 08bh, 046h, 0cch, 0a3h, 0dah ; 0x0770
        DB 071h, 08bh, 046h, 0ceh, 0a3h, 0dch, 071h, 0e9h, 09ah, 000h, 083h, 03eh, 0f2h, 072h, 002h, 074h ; 0x0780
        DB 009h, 083h, 03eh, 0f2h, 072h, 003h, 00fh, 085h, 08ah, 000h, 0a1h, 0d6h, 071h, 089h, 046h, 0c8h ; 0x0790
        DB 0a1h, 0d8h, 071h, 089h, 046h, 0cah, 0a1h, 0dah, 071h, 089h, 046h, 0cch, 0a1h, 0dch, 071h, 089h ; 0x07a0
        DB 046h, 0ceh, 016h, 08dh, 046h, 0c8h, 050h, 00eh, 0e8h, 0f4h, 0fbh, 083h, 0c4h, 004h, 0ffh, 036h ; 0x07b0; e8 -> 0x03af cross-cell
        DB 03ah, 073h, 0ffh, 036h, 03ch, 073h, 016h, 08dh, 046h, 0c8h, 050h ; 0x07c0
        CALL    FAR PTR @Op36_0cfe$qnv                 ; 0x07cb 9a +st3 -> (36,0x0cfe) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0c8h, 050h, 01eh, 068h, 03ah, 073h, 016h, 08dh, 046h, 0c8h ; 0x07d0
        DB 050h                                        ; 0x07e0
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x07e1 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0c8h, 050h, 016h, 08dh ; 0x07e6
        DB 046h, 0c8h, 050h, 0ffh, 036h, 09ah, 014h, 0ffh, 036h, 098h, 014h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x07f0
        DB 00ah                                        ; 0x0800
        CALL    FAR PTR @Op20_1eca$qnv                 ; 0x0801 9a +st3 -> (20,0x1eca) EMITTED
        DB 083h, 0c4h, 010h, 0c7h, 006h, 0c6h, 072h, 000h, 000h, 083h ; 0x0806
        DB 03eh, 0f2h, 072h, 003h, 075h, 008h, 0c7h, 006h, 0f2h, 072h, 000h, 000h, 0ebh, 006h, 0c7h, 006h ; 0x0810
        DB 0f2h, 072h, 001h, 000h, 08bh, 046h, 014h, 0a3h, 0c4h, 071h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x0820
        DB 05dh, 04dh, 0cbh                            ; 0x0830
FN0833:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 024h, 000h ; 0x0833
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0840 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c6h, 006h, 036h, 073h, 001h, 066h, 0c7h, 006h, 0f8h ; 0x0845
        DB 072h, 000h, 000h, 000h, 000h                ; 0x0850
        CALL    FAR PTR @Op35_18e5$qnv                 ; 0x0855 9a +st3 -> (35,0x18e5) EMITTED
        DB 089h, 056h, 0fch, 089h, 046h, 0fah          ; 0x085a
        DB 066h, 033h, 0c0h, 066h, 089h, 046h, 0eah, 066h, 089h, 046h, 0e2h, 066h, 083h, 03eh, 0dah, 072h ; 0x0860
        DB 000h, 00fh, 084h, 083h, 000h, 0c6h, 046h, 0dbh, 000h, 066h, 0a1h, 0e8h, 072h, 066h, 089h, 046h ; 0x0870; e8 -> 0x6ef0 cross-cell
        DB 0f2h, 06ah, 000h, 016h, 08dh, 046h, 0dch, 050h, 01eh, 068h, 0e4h, 072h, 090h, 00eh, 0e8h, 0b3h ; 0x0880; e8 -> 0x1844 cross-cell
        DB 00fh, 083h, 0c4h, 00ah, 089h, 046h, 0e0h, 066h, 083h, 07eh, 0dch, 000h, 074h, 054h, 01eh, 068h ; 0x0890
        DB 0e4h, 072h, 090h, 00eh, 0e8h, 0fbh, 00eh, 083h, 0c4h, 004h, 066h, 08bh, 046h, 0eah, 066h, 003h ; 0x08a0; e8 -> 0x17a2 cross-cell
        DB 046h, 0f2h, 066h, 089h, 046h, 0eah, 066h, 08bh, 046h, 0f2h, 066h, 03bh, 046h, 0e2h, 07eh, 008h ; 0x08b0
        DB 066h, 08bh, 046h, 0f2h, 066h, 089h, 046h, 0e2h, 066h, 081h, 03eh, 0e4h, 072h, 042h, 04dh, 041h ; 0x08c0
        DB 050h, 075h, 00ah, 080h, 07eh, 0dbh, 000h, 075h, 004h, 0c6h, 046h, 0dbh, 001h, 066h, 081h, 03eh ; 0x08d0
        DB 0e4h, 072h, 042h, 04dh, 041h, 050h, 074h, 008h, 080h, 07eh, 0dbh, 000h, 074h, 002h, 0ebh, 006h ; 0x08e0
        DB 0ebh, 002h, 0ebh, 002h, 0ebh, 083h, 0ebh, 071h, 033h, 0f6h, 0bfh, 006h, 000h, 03bh, 07eh, 00ah ; 0x08f0
        DB 07eh, 003h, 08bh, 07eh, 00ah, 0ebh, 05eh, 06ah, 000h, 016h, 08dh, 046h, 0f2h, 050h, 0c4h, 05eh ; 0x0900
        DB 006h, 026h, 0ffh, 037h, 00eh, 0e8h, 03ch, 0f7h, 083h, 0c4h, 008h, 089h, 056h, 0f8h, 089h, 046h ; 0x0910; e8 -> 0x0054 cross-cell
        DB 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 02ch, 0c4h, 05eh, 0f6h, 026h, 08ah, 047h, 009h, 098h ; 0x0920
        DB 03dh, 001h, 000h, 074h, 01fh, 066h, 08bh, 046h, 0eah, 066h, 003h, 046h, 0f2h, 066h, 089h, 046h ; 0x0930
        DB 0eah, 066h, 08bh, 046h, 0f2h, 066h, 03bh, 046h, 0e2h, 07eh, 008h, 066h, 08bh, 046h, 0f2h, 066h ; 0x0940
        DB 089h, 046h, 0e2h, 046h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 008h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x0950
        DB 007h, 0ebh, 002h, 08bh, 0f7h, 03bh, 0f7h, 07ch, 09eh ; 0x0960
        CALL    FAR PTR @Op35_18e5$qnv                 ; 0x0969 9a +st3 -> (35,0x18e5) EMITTED
        DB 066h, 0c1h                                  ; 0x096e
        DB 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 02bh, 046h, 0fah, 066h, 089h, 046h, 0fah, 066h ; 0x0970
        DB 083h, 07eh, 0fah, 001h, 07dh, 00ah, 066h, 0c7h, 046h, 0eeh, 001h, 000h, 000h, 000h, 0ebh, 02dh ; 0x0980
        DB 066h, 08bh, 046h, 0eah, 066h, 099h, 066h, 0f7h, 07eh, 0fah, 066h, 089h, 046h, 0e6h, 066h, 08bh ; 0x0990
        DB 046h, 0e2h, 066h, 099h, 066h, 0f7h, 07eh, 0e6h, 066h, 040h, 066h, 089h, 046h, 0eeh, 066h, 083h ; 0x09a0
        DB 07eh, 0eeh, 003h, 07eh, 008h, 066h, 0c7h, 046h, 0eeh, 003h, 000h, 000h, 000h, 0c6h, 006h, 036h ; 0x09b0
        DB 073h, 000h, 08bh, 056h, 0f0h, 08bh, 046h, 0eeh, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x09c0
        DB 0cbh                                        ; 0x09d0
FN09d1:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x09d1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x09de 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 066h, 083h, 03eh, 0dah, 072h, 000h, 074h, 04fh, 0beh, 001h, 000h, 0ebh ; 0x09e3
        DB 042h, 016h, 08dh, 046h, 0f6h, 050h, 056h, 066h, 068h, 057h, 041h, 056h, 045h ; 0x09f0
        CALL    FAR PTR @Op25_1b8a$qnv                 ; 0x09fd 9a +st3 -> (25,0x1b8a) EMITTED
        DB 083h, 0c4h, 00ah, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 01eh, 0deh, 072h, 066h ; 0x0a02
        DB 026h, 0ffh, 077h, 018h, 0c4h, 01eh, 0deh, 072h, 026h, 0ffh, 077h, 016h, 0c4h, 05eh, 0fah, 066h ; 0x0a10
        DB 026h, 0ffh, 077h, 004h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0a20
        CALL    FAR PTR @Op28_0f7d$qnv                 ; 0x0a2a 9a +st3 -> (28,0x0f7d) EMITTED
        DB 083h                                        ; 0x0a2f
        DB 0c4h, 00eh, 046h, 03bh, 036h, 0ech, 072h, 07ch, 0b8h, 0ebh, 000h, 05eh, 08dh, 066h, 0feh, 01fh ; 0x0a30
        DB 05dh, 04dh, 0cbh                            ; 0x0a40

; DEBT rows:
;   0x054c st5 -> IMPORT#2:113

SEG24C  ENDS
        END
