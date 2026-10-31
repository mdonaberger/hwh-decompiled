; U00005E7.ASM - UNLOCK.EXE ord-17 cell [0x0000,0x05e7) (1511 B of 7474; seg 17 gid 0x1080, window_manager (api-slot/popup registry)).
; NEAR TWIN (re-measured this round, the exe_twin.py law): equal len 7,474; fixup tables IDENTICAL (174/174); data differs at 430 B in 130 clusters of the per-binary DGROUP-immediate class (
;         [0x0078,0x007a) [0x0084,0x0091) [0x009b,0x00a6) [0x00d3,0x00d5)
;         [0x00e9,0x00eb) [0x010a,0x0113) [0x011d,0x011f) [0x013a,0x013c)
;         [0x0146,0x0148) [0x01b6,0x01b8) [0x01c2,0x01c4) [0x01ed,0x01ef)
;         [0x01f9,0x01fb) [0x0224,0x0226) [0x023c,0x023e) [0x026a,0x026c)
;         [0x0282,0x0284) [0x02ab,0x02ad) [0x02bd,0x02bf) [0x02dd,0x02df)
;         [0x02fc,0x02fe) [0x031f,0x0321) [0x0335,0x0337) [0x035e,0x0360)
;         [0x0376,0x0378) [0x03a0,0x03a2) [0x03b6,0x03b8) [0x03e0,0x03f8)
;         [0x0408,0x040a) [0x0428,0x042a) [0x043a,0x043c) [0x0462,0x0464)
;         [0x0472,0x0474) [0x049a,0x049c) [0x04a9,0x04ab) [0x04c9,0x04cb)
;         [0x04dc,0x04de) [0x04fc,0x04fe) [0x0508,0x050a) [0x0525,0x0527)
;         [0x0538,0x053a) [0x0558,0x055a) [0x0568,0x056a) [0x058b,0x058d)
;         [0x059d,0x059f) [0x05c2,0x05c4) [0x05da,0x05dc) [0x05fa,0x05fc)
;         [0x060c,0x060e) [0x07c8,0x07ca) [0x07dd,0x07f3) [0x0805,0x0807)
;         [0x083c,0x0847) [0x0850,0x0852) [0x08e2,0x08e4) [0x0952,0x095d)
;         [0x0bbf,0x0bc5) [0x0c4d,0x0c4f) [0x0cc2,0x0cc4) [0x0cde,0x0ce0)
;         [0x0d41,0x0d43) [0x0d6e,0x0d74) [0x0e0d,0x0e13) [0x0e1e,0x0e24)
;         [0x0e2f,0x0e31) [0x0e76,0x0e7c) [0x0e89,0x0e8f) [0x0ee1,0x0ee7)
;         [0x0f0b,0x0f20) [0x0f4a,0x0f50) [0x0f59,0x0f5f) [0x0f8e,0x0f94)
;         [0x0fa1,0x0fa7) [0x0fd7,0x0fdd) [0x0fe6,0x0fec) [0x1030,0x1036)
;         [0x1045,0x104b) [0x108a,0x1090) [0x1099,0x109f) [0x10a8,0x10ae)
;         [0x10bf,0x10d2) [0x10fc,0x1102) [0x114e,0x1154) [0x115e,0x1160)
;         [0x116a,0x1175) [0x11a7,0x11af) [0x11b8,0x11ba) [0x1265,0x126b)
;         [0x1556,0x155c) [0x1565,0x156b) [0x1641,0x1647) [0x1656,0x1665)
;         [0x1690,0x169f) [0x16ca,0x16cc) [0x16d6,0x16e5) [0x16f6,0x16f8)
;         [0x1724,0x1726) [0x1730,0x173f) [0x1750,0x1752) [0x1787,0x178d)
;         [0x1796,0x1798) [0x17a0,0x17a2) [0x17e0,0x17e6) [0x17ef,0x17f1)
;         [0x17f9,0x17fb) [0x1839,0x183f) [0x1848,0x184a) [0x1858,0x1867)
;         [0x189b,0x18a1) [0x18aa,0x18ac) [0x18b6,0x18b8) [0x18f4,0x18fa)
;         [0x190a,0x1919) [0x194d,0x1953) [0x195f,0x196e) [0x19ab,0x19b1)
;         [0x19c2,0x19d1) [0x1a05,0x1a0b) [0x1a20,0x1a2f) [0x1a76,0x1a7c)
;         [0x1a89,0x1a98) [0x1acc,0x1ad2) [0x1adb,0x1aea) [0x1b27,0x1b2d)
;         [0x1b44,0x1b53) [0x1b87,0x1b8d) [0x1ba0,0x1baf) [0x1bdb,0x1be1)
;         [0x1bea,0x1bec) [0x1c00,0x1c0f)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 89 fns (1E-class) 7,035 B + 17 runs 439 B = 7,474 checksum-true (both binaries, identical span tables); 174 fixups by-tgt 1:102 11:9 17:20 19:2 20:1 21:4 22:1 25:13 28:3 29:5 36:3 38:1 40:5 5:1 IMP:4; by-stype st2 5 / st3 160 / st5 9; 150 far-call sites.; 4 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 a18506604287b793054feff46998e8f5 fixups 27 span 1511 B
; DEBT CLASSES: st3 -> (1,*) CRT x102, (11,*) x5, (19,*) x2, (20,*) x1, (21,*) x4, (22,*) x1, (25,*) x11, (28,*) x2, (29,*) x5, (36,*) x3, (38,*) x1, (40,*) x5, (5,*) x1, (IMP,*) x4 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op17_* set); IMP:x4 -> @OpIMP umbrellas (IMPORT#2 band, 1 modref, landed, no IMPORT.LIB rows); ; 3 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x9 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 002-exe-w5): TASM /ml /t; SEG17C group in both EXE RSPs target-offset order (this chain slots between the shrunk S43PB2A pad (now SEG16C only) and the new S43PB2C pad (SEG18C); DEF ordinal 17 by first appearance); WORD SEGDEF at the 0x0000 start; mints 0 (zero standing scaffolds - zero publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w5, org run 20261024-0800, lane ExeW5. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        PUBLIC  @Op17_0000$qnv
        PUBLIC  @Op17_0035$qnv
        PUBLIC  @Op17_005c$qnv
        PUBLIC  @Op17_00c0$qnv
        PUBLIC  @Op17_00f6$qnv
        PUBLIC  @Op17_0127$qnv
        PUBLIC  @Op17_0150$qnv
        PUBLIC  @Op17_0177$qnv
        PUBLIC  @Op17_019e$qnv
        PUBLIC  @Op17_01d5$qnv
        PUBLIC  @Op17_020c$qnv
        PUBLIC  @Op17_0252$qnv
        PUBLIC  @Op17_0298$qnv
        PUBLIC  @Op17_02ca$qnv
        PUBLIC  @Op17_0309$qnv
        PUBLIC  @Op17_0347$qnv
        PUBLIC  @Op17_0388$qnv
        PUBLIC  @Op17_03cc$qnv
        PUBLIC  @Op17_0415$qnv
        PUBLIC  @Op17_044f$qnv
        PUBLIC  @Op17_0487$qnv
        PUBLIC  @Op17_04e9$qnv
        PUBLIC  @Op17_0545$qnv
        PUBLIC  @Op17_0575$qnv
        PUBLIC  @Op17_05af$qnv

SEG17C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG17C

FN0000:
@Op17_0000$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 046h, 0fdh, 001h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 00ch, 000h, 074h ; 0x0012
        DB 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 05fh, 00ch, 088h, 046h, 0fdh, 08ah, 046h, 0fdh, 08dh, 066h ; 0x0020
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x0030
FN0035:
@Op17_0035$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0035
        DB 0c0h                                        ; 0x0040
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0041 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 010h, 000h, 074h ; 0x0046
        DB 007h, 0c4h, 05eh, 006h, 026h, 0ffh, 05fh, 010h, 01fh, 05dh, 04dh, 0cbh ; 0x0050
FN005c:
@Op17_005c$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x005c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0060
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0069 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0c7h                                  ; 0x006e
        DB 046h, 0fah, 000h, 000h, 000h, 000h, 0c4h, 01eh, 02ch, 012h, 066h, 026h, 083h, 07fh, 014h, 000h ; 0x0070
        DB 074h, 031h, 080h, 03eh, 062h, 00ch, 000h, 074h, 015h, 0ffh, 036h, 04eh, 058h, 0ffh, 036h, 04ch ; 0x0080
        DB 058h, 090h, 00eh, 0e8h, 036h, 003h, 083h, 0c4h, 004h, 0c6h, 006h, 062h, 00ch, 000h, 066h, 0ffh ; 0x0090; e8 -> 0x03cc intra-cell
        DB 076h, 006h, 0c4h, 01eh, 02ch, 012h, 026h, 0ffh, 05fh, 014h, 083h, 0c4h, 004h, 089h, 056h, 0fch ; 0x00a0
        DB 089h, 046h, 0fah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x00b0
FN00c0:
@Op17_00c0$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x00c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00cc 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 01eh, 02ch, 012h, 066h, 026h, 083h, 07fh, 018h, 000h, 074h, 015h, 066h, 0ffh, 076h ; 0x00d1
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 02ch, 012h, 026h, 0ffh, 05fh, 018h, 083h ; 0x00e0
        DB 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh          ; 0x00f0
FN00f6:
@Op17_00f6$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x00f6
        DB 033h, 0c0h                                  ; 0x0100
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0102 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 02ch, 012h, 000h, 074h, 014h, 0c4h ; 0x0107
        DB 01eh, 02ch, 012h, 066h, 026h, 083h, 07fh, 01ch, 000h, 074h, 008h, 0c4h, 01eh, 02ch, 012h, 026h ; 0x0110
        DB 0ffh, 05fh, 01ch, 01fh, 05dh, 04dh, 0cbh    ; 0x0120
FN0127:
@Op17_0127$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0127
        DB 0d8h, 033h, 0c0h                            ; 0x0130
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0133 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 01eh, 02ch, 012h, 066h, 026h, 083h, 07fh ; 0x0138
        DB 020h, 000h, 074h, 008h, 0c4h, 01eh, 02ch, 012h, 026h, 0ffh, 05fh, 020h, 01fh, 05dh, 04dh, 0cbh ; 0x0140
FN0150:
@Op17_0150$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0150
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x015c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 024h, 000h, 074h, 007h, 0c4h, 05eh, 006h, 026h ; 0x0161
        DB 0ffh, 05fh, 024h, 01fh, 05dh, 04dh, 0cbh    ; 0x0170
FN0177:
@Op17_0177$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0177
        DB 0d8h, 033h, 0c0h                            ; 0x0180
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0183 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 028h ; 0x0188
        DB 000h, 074h, 007h, 0c4h, 05eh, 006h, 026h, 0ffh, 05fh, 028h, 01fh, 05dh, 04dh, 0cbh ; 0x0190
FN019e:
@Op17_019e$qnv:
        DB 08ch, 0d0h                                  ; 0x019e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x01a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x01ab 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 046h, 0fdh, 000h, 0c4h, 01eh, 02ch, 012h, 066h, 026h, 083h, 07fh, 02ch, 000h, 074h, 00bh ; 0x01b0
        DB 0c4h, 01eh, 02ch, 012h, 026h, 0ffh, 05fh, 02ch, 088h, 046h, 0fdh, 08ah, 046h, 0fdh, 08dh, 066h ; 0x01c0
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x01d0
FN01d5:
@Op17_01d5$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x01d5
        DB 002h, 000h                                  ; 0x01e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x01e2 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 046h, 0fdh, 001h, 0c4h, 01eh, 02ch, 012h, 066h ; 0x01e7
        DB 026h, 083h, 07fh, 030h, 000h, 074h, 00bh, 0c4h, 01eh, 02ch, 012h, 026h, 0ffh, 05fh, 030h, 088h ; 0x01f0
        DB 046h, 0fdh, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0200
FN020c:
@Op17_020c$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x020c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0210
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0219 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 046h                                  ; 0x021e
        DB 0fdh, 000h, 0c4h, 01eh, 02ch, 012h, 066h, 026h, 083h, 07fh, 034h, 000h, 074h, 01ah, 0ffh, 076h ; 0x0220
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 02ch, 012h, 026h, 0ffh ; 0x0230
        DB 05fh, 034h, 083h, 0c4h, 008h, 088h, 046h, 0fdh, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0240
        DB 04dh, 0cbh                                  ; 0x0250
FN0252:
@Op17_0252$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0252
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x025f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 046h, 0fdh, 000h, 0c4h, 01eh, 02ch, 012h, 066h, 026h, 083h, 07fh ; 0x0264
        DB 038h, 000h, 074h, 01ah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0270
        DB 0c4h, 01eh, 02ch, 012h, 026h, 0ffh, 05fh, 038h, 083h, 0c4h, 008h, 088h, 046h, 0fdh, 08ah, 046h ; 0x0280
        DB 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0290
FN0298:
@Op17_0298$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0298
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x02a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x02a4 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 01eh, 02ch, 012h, 066h, 026h, 083h    ; 0x02a9
        DB 07fh, 03ch, 000h, 074h, 011h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 02ch, 012h, 026h ; 0x02b0
        DB 0ffh, 05fh, 03ch, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x02c0
FN02ca:
@Op17_02ca$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x02ca
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x02d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x02d6 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 01eh, 02ch, 012h, 066h                ; 0x02db
        DB 026h, 083h, 07fh, 040h, 000h, 074h, 01eh, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x02e0
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 006h, 0c4h, 01eh, 02ch, 012h, 026h, 0ffh ; 0x02f0
        DB 05fh, 040h, 083h, 0c4h, 00eh, 01fh, 05dh, 04dh, 0cbh ; 0x0300
FN0309:
@Op17_0309$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0309
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0310
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0315 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 0c4h, 01eh, 02ch          ; 0x031a
        DB 012h, 066h, 026h, 083h, 07fh, 044h, 000h, 074h, 017h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x0320
        DB 0ffh, 076h, 006h, 0c4h, 01eh, 02ch, 012h, 026h, 0ffh, 05fh, 044h, 083h, 0c4h, 008h, 08bh, 0f0h ; 0x0330
        DB 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh    ; 0x0340
FN0347:
@Op17_0347$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0347
        DB 0d8h, 033h, 0c0h                            ; 0x0350
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0353 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0beh, 0ffh, 0ffh, 0c4h, 01eh, 02ch, 012h ; 0x0358
        DB 066h, 026h, 083h, 07fh, 048h, 000h, 074h, 019h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x0360
        DB 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 02ch, 012h, 026h, 0ffh, 05fh, 048h, 083h, 0c4h, 008h, 08bh ; 0x0370
        DB 0f0h, 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0380
FN0388:
@Op17_0388$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0388
        DB 08eh, 0d8h, 0b8h, 002h, 000h                ; 0x0390
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0395 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 046h, 0fdh, 000h, 0c4h, 01eh          ; 0x039a
        DB 02ch, 012h, 066h, 026h, 083h, 07fh, 04ch, 000h, 074h, 018h, 08ah, 046h, 00ah, 050h, 0ffh, 076h ; 0x03a0
        DB 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 02ch, 012h, 026h, 0ffh, 05fh, 04ch, 083h, 0c4h, 006h, 088h ; 0x03b0
        DB 046h, 0fdh, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x03c0
FN03cc:
@Op17_03cc$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x03cc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x03d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x03d8 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh                            ; 0x03dd
        DB 02ch, 012h, 000h, 075h, 00fh, 0c6h, 006h, 062h, 00ch, 001h, 066h, 08bh, 046h, 006h, 066h, 0a3h ; 0x03e0
        DB 04ch, 058h, 0ebh, 01dh, 0c4h, 01eh, 02ch, 012h, 066h, 026h, 083h, 07fh, 050h, 000h, 074h, 011h ; 0x03f0
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 02ch, 012h, 026h, 0ffh, 05fh, 050h, 083h, 0c4h ; 0x0400
        DB 004h, 01fh, 05dh, 04dh, 0cbh                ; 0x0410
FN0415:
@Op17_0415$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0415
        DB 0c0h                                        ; 0x0420
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0421 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 01eh, 02ch, 012h, 066h, 026h, 083h, 07fh, 054h, 000h ; 0x0426
        DB 074h, 017h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 02ch, 012h, 026h, 0ffh, 05fh, 054h ; 0x0430
        DB 083h, 0c4h, 004h, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x0440
FN044f:
@Op17_044f$qnv:
        DB 08ch                                        ; 0x044f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0450
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x045b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 01eh, 02ch, 012h, 066h, 026h, 083h, 07fh, 058h, 000h, 074h, 015h, 066h, 0ffh, 076h, 006h ; 0x0460
        DB 0c4h, 01eh, 02ch, 012h, 026h, 0ffh, 05fh, 058h, 083h, 0c4h, 004h, 0b0h, 001h, 01fh, 05dh, 04dh ; 0x0470
        DB 0cbh, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh    ; 0x0480
FN0487:
@Op17_0487$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0487
        DB 0d8h, 033h, 0c0h                            ; 0x0490
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0493 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 01eh, 02ch, 012h, 066h, 026h, 083h, 07fh ; 0x0498
        DB 05ch, 000h, 074h, 00eh, 0ffh, 076h, 006h, 0c4h, 01eh, 02ch, 012h, 026h, 0ffh, 05fh, 05ch, 083h ; 0x04a0
        DB 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh          ; 0x04b0
FN04b6:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x04b6
        DB 033h, 0c0h                                  ; 0x04c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x04c2 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 01eh, 02ch, 012h, 066h, 026h, 083h, 07fh, 060h ; 0x04c7
        DB 000h, 074h, 012h, 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 006h, 0c4h, 01eh, 02ch, 012h, 026h, 0ffh ; 0x04d0
        DB 05fh, 060h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x04e0
FN04e9:
@Op17_04e9$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x04e9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x04f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x04f5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 01eh, 02ch, 012h, 066h, 026h          ; 0x04fa
        DB 083h, 07fh, 064h, 000h, 074h, 008h, 0c4h, 01eh, 02ch, 012h, 026h, 0ffh, 05fh, 064h, 01fh, 05dh ; 0x0500
        DB 04dh, 0cbh                                  ; 0x0510
FN0512:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0512
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x051e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 01eh, 02ch, 012h, 066h, 026h, 083h, 07fh, 068h, 000h, 074h, 012h, 066h ; 0x0523
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 02ch, 012h, 026h, 0ffh, 05fh, 068h, 083h, 0c4h ; 0x0530
        DB 006h, 01fh, 05dh, 04dh, 0cbh                ; 0x0540
FN0545:
@Op17_0545$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0545
        DB 0c0h                                        ; 0x0550
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0551 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 01eh, 02ch, 012h, 066h, 026h, 083h, 07fh, 06ch, 000h ; 0x0556
        DB 074h, 00fh, 066h, 0ffh, 076h, 006h, 0c4h, 01eh, 02ch, 012h, 026h, 0ffh, 05fh, 06ch, 083h, 0c4h ; 0x0560
        DB 004h, 01fh, 05dh, 04dh, 0cbh                ; 0x0570
FN0575:
@Op17_0575$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0575
        DB 0c0h                                        ; 0x0580
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0581 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 0c4h, 01eh, 02ch, 012h, 066h, 026h, 083h ; 0x0586
        DB 07fh, 070h, 000h, 074h, 013h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 02ch, 012h, 026h ; 0x0590
        DB 0ffh, 05fh, 070h, 083h, 0c4h, 004h, 08bh, 0f0h, 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x05a0
FN05af:
@Op17_05af$qnv:
        DB 08ch                                        ; 0x05af
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x05b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x05bb 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 01eh, 02ch, 012h, 066h, 026h, 083h, 07fh, 074h, 000h, 074h, 017h, 0ffh, 076h, 00ch, 0ffh ; 0x05c0
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 01eh, 02ch, 012h, 026h, 0ffh, 05fh, 074h ; 0x05d0
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x05e0

SEG17C  ENDS
        END
