; U1F7178F.ASM - UNLOCK.EXE ord-4 cell [0x11f7,0x178f) (1432 B of 7998; seg 4 gid 0x1018, census).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 7,998; fixup TABLES DIFFER (258/258 records, identical soffset sets; 3 far-call targets shifted per binary: H -> 0x18e5, 0x18e5, 0x18e5, U -> 0x189d, 0x189d, 0x189d); data differs at 424 B in 123 clusters of the per-binary DGROUP-immediate class (
;         [0x002b,0x002d) [0x003a,0x0040) [0x0049,0x0055) [0x0065,0x0074)
;         [0x00b0,0x00b9) [0x00c6,0x00cf) [0x0116,0x0120) [0x012e,0x0130)
;         [0x014c,0x014e) [0x0168,0x016a) [0x01a3,0x01bc) [0x01fd,0x0205)
;         [0x0255,0x025d) [0x0267,0x02b2) [0x02df,0x02e7) [0x0301,0x0303)
;         [0x030c,0x030e) [0x0317,0x0319) [0x0322,0x0324) [0x032d,0x032f)
;         [0x034d,0x034f) [0x0358,0x035a) [0x0363,0x0365) [0x036e,0x0370)
;         [0x037c,0x0384) [0x038c,0x038e) [0x0397,0x0399) [0x03a1,0x03af)
;         [0x03b7,0x03b9) [0x03c2,0x03c4) [0x03d4,0x03d6) [0x03f3,0x03f5)
;         [0x03fe,0x0400) [0x041a,0x0428) [0x045f,0x04b6) [0x0650,0x0652)
;         [0x0711,0x0713) [0x0759,0x075b) [0x077b,0x077d) [0x078d,0x078f)
;         [0x07ae,0x07b0) [0x07de,0x07e4) [0x0807,0x080d) [0x08ad,0x08af)
;         [0x091d,0x091f) [0x0929,0x092b) [0x0955,0x0957) [0x09af,0x09b1)
;         [0x0a7e,0x0a80) [0x0ab6,0x0abc) [0x0b58,0x0b5a) [0x0b97,0x0b99)
;         [0x0c23,0x0c25) [0x0c2d,0x0c2f) [0x0c48,0x0c4a) [0x0c52,0x0c54)
;         [0x0e42,0x0e44) [0x0e5d,0x0e5f) [0x0e7b,0x0e7d) [0x0eab,0x0ead)
;         [0x0ef2,0x0ef4) [0x0fa2,0x0fa8) [0x10b3,0x10b5) [0x121e,0x1220)
;         [0x12da,0x12dc) [0x13f8,0x13fa) [0x18ad,0x18af) [0x18c7,0x18c9)
;         [0x18d6,0x18d8) [0x18e5,0x18e7) [0x18f3,0x18f5) [0x1915,0x1917)
;         [0x1931,0x1933) [0x1941,0x1943) [0x194f,0x1951) [0x195c,0x1963)
;         [0x1971,0x1977) [0x19a5,0x19ab) [0x19be,0x19c4) [0x19dc,0x19de)
;         [0x19fb,0x19fd) [0x1a05,0x1a0c) [0x1a1a,0x1a20) [0x1a40,0x1a46)
;         [0x1a6a,0x1a6c) [0x1a74,0x1a76) [0x1a7e,0x1a85) [0x1a93,0x1a99)
;         [0x1ab9,0x1abf) [0x1ad7,0x1ad9) [0x1ae5,0x1ae7) [0x1af7,0x1af9)
;         [0x1b01,0x1b03) [0x1b0b,0x1b0d) [0x1b15,0x1b1c) [0x1b2d,0x1b2f)
;         [0x1b3b,0x1b3d) [0x1b49,0x1b4f) [0x1b70,0x1b72) [0x1b7f,0x1b84)
;         [0x1b90,0x1b95) [0x1bad,0x1bba) [0x1bc5,0x1bdb) [0x1be6,0x1be8)
;         [0x1c03,0x1c09) [0x1c13,0x1c19) [0x1c3e,0x1c44) [0x1c64,0x1c66)
;         [0x1c97,0x1c9d) [0x1cc9,0x1ccf) [0x1d0c,0x1d12) [0x1d3d,0x1d43)
;         [0x1d7b,0x1d81) [0x1dad,0x1dba) [0x1dd4,0x1ddc) [0x1e16,0x1e18)
;         [0x1e42,0x1e48) [0x1e82,0x1e88) [0x1ead,0x1eb3) [0x1eca,0x1ed2)
;         [0x1ee1,0x1ee3) [0x1efe,0x1f06) [0x1f28,0x1f33)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 73 fns (1E-class) 7,168 B + 10 runs 830 B = 7,998 checksum-true (both binaries, identical span tables); 258 fixups by-tgt 1:94 11:2 17:3 19:8 20:17 21:22 22:6 25:7 29:2 3:9 30:7 32:11 35:3 36:2 37:3 4:8 8:1 IMP:53; by-stype st3 258; 258 far-call sites.; 53 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 b2467904393cb6112c415b80de0295c1 fixups 34 span 1432 B
; DEBT CLASSES: st3 -> (1,*) CRT x94, (11,*) x2, (17,*) x3, (19,*) x8, (20,*) x17, (21,*) x22, (22,*) x6, (25,*) x7, (29,*) x2, (3,*) x9, (30,*) x7, (32,*) x11, (35,*) x3, (36,*) x2, (37,*) x3, (8,*) x1, (IMP,*) x53 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op4_* set); IMP:x53 -> @OpIMP umbrellas (IMPORT#0/#1/#2/#3 band, 4 modref, landed, no IMPORT.LIB rows); ; 8 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w9): TASM /ml /t; SEG04C group in both EXE RSPs target-offset order (this chain slots between the SEG03C cells and the shrunk S43PA2B pad (now SEG05C only; ticket 001-exe-w9, the PA2B head shrink); DEF ordinal 4 by first appearance); BYTE SEGDEF at the 0x11f7 start; mints 1 (the EXT43 @Op4_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w9, org run 20261024-1400, lane ExeW9. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_14b6$qnv:FAR
        EXTRN   @Op1_14f8$qnv:FAR
        EXTRN   @Op1_156c$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op21_16cf$qnv:FAR
        EXTRN   @Op21_1745$qnv:FAR
        EXTRN   @Op21_1873$qnv:FAR
        EXTRN   @Op25_0e35$qnv:FAR
        EXTRN   @Op25_0ede$qnv:FAR
        EXTRN   @Op25_134c$qnv:FAR
        EXTRN   @Op25_13e3$qnv:FAR

        PUBLIC  @Op4_14d8$qnv
        PUBLIC  @Op4_11f7$qnv
        PUBLIC  @Op4_15a1$qnv
        PUBLIC  @Op4_15f9$qnv
        PUBLIC  @Op4_1648$qnv
        PUBLIC  @Op4_165d$qnv
        PUBLIC  @Op4_177a$qnv

SEG04C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG04C

FN11f7:
@Op4_11f7$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x11f7
        DB 0d8h, 0b8h, 004h, 000h                      ; 0x1200
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1204 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 006h, 08bh, 07eh    ; 0x1209
        DB 010h, 066h, 083h, 07eh, 008h, 000h, 075h, 008h, 08ch, 05eh, 00ah, 0c7h, 046h, 008h, 064h, 008h ; 0x1210
        DB 0c4h, 05eh, 008h, 066h, 026h, 08bh, 007h, 0e9h, 0a0h, 000h, 0f7h, 0c6h, 002h, 000h, 074h, 010h ; 0x1220
        DB 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 00ch, 066h, 03bh, 046h, 00ch, 00fh, 085h, 083h, 000h ; 0x1230
        DB 0f7h, 0c6h, 001h, 000h, 074h, 019h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 00ch, 000h, 074h ; 0x1240
        DB 00eh, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 00ch, 066h, 03bh, 046h, 00ch, 075h, 064h, 0f7h ; 0x1250
        DB 0c6h, 004h, 000h, 074h, 012h, 0c4h, 05eh, 0fah, 026h, 039h, 07fh, 010h, 07fh, 055h, 0c4h, 05eh ; 0x1260
        DB 0fah, 026h, 039h, 07fh, 012h, 07ch, 04ch, 0f7h, 0c6h, 008h, 000h, 074h, 015h, 0c4h, 05eh, 0fah ; 0x1270
        DB 026h, 039h, 07fh, 010h, 075h, 03dh, 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 012h, 03bh, 046h, 012h ; 0x1280
        DB 075h, 031h, 0f7h, 0c6h, 010h, 000h, 074h, 01ch, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 0c4h, 05eh ; 0x1290
        DB 0fah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 00eh, 0e8h, 0f7h, 0feh, 083h, 0c4h, 008h ; 0x12a0; e8 -> 0x11a4 cross-cell
        DB 00ah, 0c0h, 074h, 00fh, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x12b0
        DB 05dh, 04dh, 0cbh, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 08ch, 0d8h ; 0x12c0
        DB 039h, 046h, 0fch, 00fh, 085h, 053h, 0ffh, 081h, 07eh, 0fah, 064h, 008h, 00fh, 085h, 04ah, 0ffh ; 0x12d0
        DB 033h, 0d2h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x12e0
FN12ed:
        DB 08ch, 0d0h, 090h                            ; 0x12ed
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x12f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x12fa 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x12ff
        DB 057h, 08bh, 076h, 006h, 08bh, 07eh, 00ch, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x1300
        DB 057h, 066h, 0ffh, 076h, 008h, 066h, 06ah, 000h, 056h, 00eh, 0e8h, 0dah, 0feh, 083h, 0c4h, 012h ; 0x1310; e8 -> 0x11f7 intra-cell
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 00dh, 0ffh, 076h, 0fch ; 0x1320
        DB 0ffh, 076h, 0fah, 00eh, 0e8h, 0fbh, 0fdh, 083h, 0c4h, 004h, 066h, 083h, 07eh, 0fah, 000h, 075h ; 0x1330; e8 -> 0x1132 cross-cell
        DB 0c6h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1340
FN134a:
@Op4_134a$qnv LABEL BYTE
        PUBLIC @Op4_134a$qnv
        DB 08ch    ; 0x134a (mint @Op4_134a$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh    ; 0x134b
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1350
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1356 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 010h, 0ffh, 076h                ; 0x135b
        DB 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 006h, 06ah, 01ah, 00eh, 0e8h, 07ch ; 0x1360; e8 -> 0x12ed intra-cell
        DB 0ffh, 083h, 0c4h, 00eh, 01fh, 05dh, 04dh, 0cbh ; 0x1370
FN1378:
@Op4_1378$qnv LABEL BYTE
        PUBLIC @Op4_1378$qnv
        DB 08ch    ; 0x1378 (mint @Op4_1378$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh    ; 0x1379
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x1380
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1384 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 06ah    ; 0x1389
        DB 000h, 06ah, 000h, 066h, 06ah, 000h, 06ah, 010h, 00eh, 0e8h, 051h, 0ffh, 083h, 0c4h, 00eh, 01fh ; 0x1390; e8 -> 0x12ed intra-cell
        DB 05dh, 04dh, 0cbh                            ; 0x13a0
FN13a3:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x13a3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x13af 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op21_16cf$qnv                 ; 0x13b4 9a +st3 -> (21,0x16cf) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 089h, 007h, 066h    ; 0x13b9
        DB 083h, 07eh, 00ah, 000h, 074h, 030h, 0c4h, 05eh, 00ah, 066h, 026h, 083h, 07fh, 008h, 000h, 074h ; 0x13c0
        DB 025h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 008h, 026h, 083h, 07fh, 03fh, 0ffh, 075h, 002h, 0ebh ; 0x13d0
        DB 013h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 008h, 026h, 0ffh, 077h, 03fh ; 0x13e0
        CALL    FAR PTR @Op21_1745$qnv                 ; 0x13ec 9a +st3 -> (21,0x1745) EMITTED
        DB 083h, 0c4h, 002h, 0ebh, 00ch, 0ffh, 036h, 062h, 008h ; 0x13f1
        CALL    FAR PTR @Op21_1745$qnv                 ; 0x13fa 9a +st3 -> (21,0x1745) EMITTED
        DB 083h                                        ; 0x13ff
        DB 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh          ; 0x1400
FN1406:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1406
        DB 033h, 0c0h                                  ; 0x1410
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1412 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 037h          ; 0x1417
        CALL    FAR PTR @Op21_1745$qnv                 ; 0x141d 9a +st3 -> (21,0x1745) EMITTED
        DB 083h, 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh    ; 0x1422
FN1429:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1429
        DB 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h          ; 0x1430
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1436 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h                ; 0x143b
        DB 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0f6h, 000h, 000h, 000h, 000h, 066h ; 0x1440
        DB 06ah, 000h, 06ah, 000h, 056h, 066h, 0ffh, 076h, 006h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 06ah ; 0x1450
        DB 005h, 00eh, 0e8h, 092h, 0fdh, 083h, 0c4h, 012h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h ; 0x1460; e8 -> 0x11f7 intra-cell
        DB 07eh, 0f6h, 000h, 074h, 047h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 016h, 08dh, 046h, 0f4h, 050h ; 0x1470
        DB 00eh, 0e8h, 01fh, 0ffh, 083h, 0c4h, 008h, 0c4h, 05eh, 0f6h, 08bh, 0c6h, 026h, 02bh, 047h, 010h ; 0x1480; e8 -> 0x13a3 intra-cell
        DB 0c4h, 05eh, 0f6h, 026h, 003h, 047h, 014h, 050h, 066h, 0ffh, 076h, 006h ; 0x1490
        CALL    FAR PTR @Op25_134c$qnv                 ; 0x149c 9a +st3 -> (25,0x134c) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x14a1
        DB 016h, 08dh, 046h, 0f4h, 050h, 00eh, 0e8h, 04dh, 0ffh, 083h, 0c4h, 008h, 066h, 083h, 07eh, 0f6h ; 0x14b0; e8 -> 0x1406 intra-cell
        DB 000h, 074h, 007h, 066h, 083h, 07eh, 0fah, 000h, 074h, 085h, 08bh, 056h, 0fch, 08bh, 046h, 0fah ; 0x14c0
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x14d0
FN14d8:
@Op4_14d8$qnv:                          ; = FN14D8 (the SEG04C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x14d8
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x14e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x14e5 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 056h, 066h          ; 0x14ea
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 032h, 0ffh, 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x14f0; e8 -> 0x1429 intra-cell
        DB 066h, 083h, 07eh, 0fah, 000h, 075h, 016h, 066h, 06ah, 000h, 056h, 066h, 0ffh, 076h, 006h ; 0x1500
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x150f 9a ff ff 00 00 - st3 -> (4,0x152b) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h, 00ah, 089h, 056h, 0fch, 089h, 046h, 0fah, 08bh, 056h, 0fch ; 0x1514
        DB 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1520
FN152b:
@Op4_152b$qnv LABEL BYTE
        PUBLIC @Op4_152b$qnv
        DB 08ch    ; 0x152b (mint @Op4_152b$qnv)
        DB 0d0h, 090h, 045h, 055h    ; 0x152c
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x1530
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1538 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h                            ; 0x153d
        DB 00ah, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 016h, 08dh, 046h, 0f8h, 050h, 00eh, 0e8h, 053h, 0feh ; 0x1540; e8 -> 0x13a3 intra-cell
        DB 083h, 0c4h, 008h, 066h, 083h, 07eh, 00ch, 000h, 074h, 012h, 0c4h, 05eh, 00ch, 08bh, 0c6h, 026h ; 0x1550
        DB 02bh, 047h, 010h, 0c4h, 05eh, 00ch, 026h, 003h, 047h, 014h, 0ebh, 002h, 08bh, 0c6h, 050h, 066h ; 0x1560
        DB 0ffh, 076h, 006h                            ; 0x1570
        CALL    FAR PTR @Op25_134c$qnv                 ; 0x1573 9a +st3 -> (25,0x134c) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h ; 0x1578
        DB 0fah, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 016h, 08dh, 046h, 0f8h, 050h, 00eh, 0e8h, 076h, 0feh ; 0x1580; e8 -> 0x1406 intra-cell
        DB 083h, 0c4h, 008h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1590
        DB 0cbh                                        ; 0x15a0
FN15a1:
@Op4_15a1$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x15a1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x15ae 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 016h, 08dh, 046h, 0f8h, 050h, 00eh, 0e8h ; 0x15b3; e8 -> 0x13a3 intra-cell
        DB 0e1h, 0fdh, 083h, 0c4h, 008h, 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 006h ; 0x15c0
        CALL    FAR PTR @Op25_13e3$qnv                 ; 0x15cc 9a +st3 -> (25,0x13e3) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x15d1
        DB 016h, 08dh, 046h, 0f8h, 050h, 00eh, 0e8h, 01dh, 0feh, 083h, 0c4h, 008h, 08bh, 056h, 0fch, 08bh ; 0x15e0; e8 -> 0x1406 intra-cell
        DB 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x15f0
FN15f9:
@Op4_15f9$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x15f9
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; 0x1600
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1606 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h                ; 0x160b
        DB 00ah, 016h, 08dh, 046h, 0fah, 050h, 00eh, 0e8h, 089h, 0fdh, 083h, 0c4h, 008h, 066h, 0ffh, 076h ; 0x1610; e8 -> 0x13a3 intra-cell
        DB 006h                                        ; 0x1620
        CALL    FAR PTR @Op21_1873$qnv                 ; 0x1621 9a +st3 -> (21,0x1873) EMITTED
        DB 083h, 0c4h, 004h, 089h, 046h, 0fch, 0ffh, 076h, 00ch, 0ffh ; 0x1626
        DB 076h, 00ah, 016h, 08dh, 046h, 0fah, 050h, 00eh, 0e8h, 0cbh, 0fdh, 083h, 0c4h, 008h, 08bh, 046h ; 0x1630; e8 -> 0x1406 intra-cell
        DB 0fch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1640
FN1648:
@Op4_1648$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1648
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x1650
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1654 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1659
FN165d:
@Op4_165d$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x165d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1660
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1669 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh                                  ; 0x166e
        DB 04dh, 0cbh                                  ; 0x1670
FN1672:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 020h, 000h ; 0x1672
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x167f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1684
        DB 0b9h, 006h, 001h                            ; 0x1690
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x1693 9a +st3 -> (1,0x480f) EMITTED
        DB 016h, 08dh, 046h, 0deh, 050h, 08bh, 046h, 006h ; 0x1698
        DB 005h, 006h, 000h, 0ffh, 076h, 008h, 050h    ; 0x16a0
        CALL    FAR PTR @Op25_0e35$qnv                 ; 0x16a7 9a +st3 -> (25,0x0e35) EMITTED
        DB 083h, 0c4h, 008h, 0ffh                      ; 0x16ac
        DB 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0deh, 050h ; 0x16b0
        CALL    FAR PTR @Op1_14b6$qnv                  ; 0x16ba 9a +st3 -> (1,0x14b6) EMITTED
        DB 083h                                        ; 0x16bf
        DB 0c4h, 008h, 08bh, 046h, 00eh, 005h, 006h, 000h, 0ffh, 076h, 010h, 050h, 016h, 08dh, 046h, 0deh ; 0x16c0
        DB 050h                                        ; 0x16d0
        CALL    FAR PTR @Op25_0ede$qnv                 ; 0x16d1 9a +st3 -> (25,0x0ede) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x16d6
FN16e0:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 024h, 000h ; 0x16e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x16ed 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 0dah, 050h, 08bh, 046h, 006h, 005h, 006h, 000h, 0ffh, 076h, 008h ; 0x16f2
        DB 050h                                        ; 0x1700
        CALL    FAR PTR @Op25_0e35$qnv                 ; 0x1701 9a +st3 -> (25,0x0e35) EMITTED
        DB 083h, 0c4h, 008h, 06ah, 02eh, 016h, 08dh, 046h, 0dah, 050h ; 0x1706
        CALL    FAR PTR @Op1_14f8$qnv                  ; 0x1710 9a +st3 -> (1,0x14f8) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h ; 0x1715
        DB 07eh, 0fah, 000h, 074h, 01fh, 08bh, 046h, 0fah, 040h, 0ffh, 076h, 0fch, 050h, 0ffh, 076h, 00ch ; 0x1720
        DB 0ffh, 076h, 00ah                            ; 0x1730
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x1733 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h, 0b0h, 001h, 08dh, 066h, 0feh ; 0x1738
        DB 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1740
FN174d:
        DB 08ch, 0d0h, 090h                            ; 0x174d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1750
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1759 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h, 0ffh                                  ; 0x175e
        DB 0ffh, 01fh, 05dh, 04dh, 0cbh                ; 0x1760
FN1765:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x1765
        DB 0c0h                                        ; 0x1770
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1771 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1776
FN177a:
@Op4_177a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x177a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1780
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1786 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x178b

SEG04C  ENDS
        END
