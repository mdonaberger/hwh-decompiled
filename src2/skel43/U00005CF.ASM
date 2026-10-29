; U00005CF.ASM - UNLOCK.EXE ord-20 cell [0x0000,0x05cf) (1487 B of 16267; seg 20 gid 0x1098, window_manager (pump/clock)).
; NEAR TWIN (re-measured this round, the exe_twin.py law): equal len 16,267; fixup tables IDENTICAL (420/420); data differs at 294 B in 126 clusters of the per-binary DGROUP-immediate class (
;         [0x0034,0x003a) [0x0045,0x005a) [0x007b,0x0084) [0x009e,0x00a0)
;         [0x00b3,0x00b5) [0x00d8,0x00da) [0x0122,0x0124) [0x012c,0x012e)
;         [0x013a,0x013c) [0x03d7,0x03e9) [0x03f7,0x03f9) [0x0424,0x042a)
;         [0x0434,0x0436) [0x0446,0x044d) [0x0490,0x0495) [0x04ab,0x04ad)
;         [0x04f5,0x04f7) [0x06b8,0x06ba) [0x0b3f,0x0b41) [0x0c2e,0x0c37)
;         [0x0d6c,0x0d71) [0x0d99,0x0d9b) [0x0f6a,0x0f6c) [0x0f8c,0x0f9e)
;         [0x0fa7,0x0fb1) [0x0fbc,0x0fbe) [0x0fc6,0x0fc8) [0x1013,0x1015)
;         [0x1273,0x1275) [0x128e,0x1290) [0x129a,0x129c) [0x12ae,0x12b0)
;         [0x12bb,0x12bd) [0x12cd,0x12cf) [0x12e2,0x12e4) [0x12ee,0x12f0)
;         [0x130f,0x1315) [0x134c,0x134e) [0x135e,0x1360) [0x1398,0x139a)
;         [0x13bb,0x13bd) [0x13d5,0x13d7) [0x13ef,0x13f1) [0x1401,0x1403)
;         [0x1413,0x1415) [0x1425,0x1427) [0x1446,0x1448) [0x1487,0x1489)
;         [0x14a3,0x14a5) [0x14b7,0x14b9) [0x14e5,0x14e7) [0x14f2,0x14f4)
;         [0x14fe,0x1500) [0x1512,0x1514) [0x1533,0x1535) [0x1583,0x1585)
;         [0x15b1,0x15b3) [0x15e3,0x15e5) [0x1616,0x1618) [0x17da,0x17dc)
;         [0x1810,0x1812) [0x1825,0x1827) [0x1c25,0x1c27) [0x1c99,0x1c9b)
;         [0x2644,0x2646) [0x2662,0x2664) [0x267a,0x267c) [0x2698,0x269a)
;         [0x26b6,0x26b8) [0x26d4,0x26d6) [0x26fb,0x26fd) [0x271b,0x271d)
;         [0x273a,0x273c) [0x2746,0x274e) [0x2759,0x275f) [0x27c8,0x27ca)
;         [0x27fc,0x27fe) [0x2806,0x2808) [0x2810,0x2812) [0x281a,0x281c)
;         [0x2826,0x2828) [0x2941,0x2943) [0x2966,0x2970) [0x2989,0x298b)
;         [0x299a,0x299c) [0x29a5,0x29a7) [0x29b2,0x29b4) [0x29bd,0x29c7)
;         [0x29d2,0x29d4) [0x29dc,0x29de) [0x29e7,0x29e9) [0x29f4,0x29f6)
;         [0x2a22,0x2a24) [0x2a39,0x2a3b) [0x2a48,0x2a4a) [0x2a58,0x2a5a)
;         [0x2a73,0x2a75) [0x2a84,0x2a86) [0x2a93,0x2a95) [0x2adc,0x2ade)
;         [0x2b39,0x2b3b) [0x2b44,0x2b46) [0x2b54,0x2b56) [0x2ba3,0x2ba5)
;         [0x2bce,0x2bd0) [0x2bed,0x2bef) [0x2c37,0x2c39) [0x2c46,0x2c48)
;         [0x2c60,0x2c62) [0x2c6f,0x2c71) [0x2c9e,0x2ca0) [0x2cad,0x2caf)
;         [0x2ccf,0x2cd1) [0x2cde,0x2ce0) [0x2d01,0x2d03) [0x2d10,0x2d12)
;         [0x2d47,0x2d49) [0x2d58,0x2d5a) [0x2d77,0x2d79) [0x2d9f,0x2da1)
;         [0x2db1,0x2db3) [0x2dc1,0x2dc3) [0x2deb,0x2ded) [0x2e08,0x2e0a)
;         [0x2e17,0x2e19) [0x3a2d,0x3a2f)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 117 fns (1E-class) 15,655 B + 9 runs 612 B = 16,267 checksum-true (both binaries, identical span tables); 420 fixups by-tgt 1:150 11:2 20:2 22:7 32:3 36:7 37:14 38:22 4:1 IMP:212; by-stype st2 1 / st3 378 / st5 41; 378 far-call sites.; 212 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 830aea9b51b6442e5464f03d9f42171e fixups 31 span 1487 B
; DEBT CLASSES: st3 -> (1,*) CRT x150, (11,*) x2, (22,*) x7, (32,*) x3, (36,*) x7, (37,*) x14, (38,*) x22, (4,*) x1, (IMP,*) x172 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op20_* set); IMP:x212 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x41 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 003-exe-w6): TASM /ml /t; SEG20C group in both EXE RSPs target-offset order (this chain slots after the SEG19C cells and before the shrunk S43PB2B pad (now SEG21C..SEG25C); DEF ordinal 20 by first appearance); WORD SEGDEF at the 0x0000 start; mints 1 (the EXT43 @Op20_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w6, org run 20261024-0900, lane ExeW6. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op22_06c8$qnv:FAR
        EXTRN   @Op32_035c$qnv:FAR
        EXTRN   @Op32_05e4$qnv:FAR
        EXTRN   @Op37_162f$qnv:FAR
        EXTRN   @Op37_1a7a$qnv:FAR
        EXTRN   @Op37_1c90$qnv:FAR
        EXTRN   @Op37_1f68$qnv:FAR
        EXTRN   DELETEOBJECT:FAR
        EXTRN   GETDC:FAR
        EXTRN   GETSYSTEMMETRICS:FAR
        EXTRN   RELEASEDC:FAR
        EXTRN   SELECTPALETTE:FAR

        PUBLIC  @Op20_0000$qnv
        PUBLIC  @Op20_001f$qnv
        PUBLIC  @Op20_03ad$qnv
        PUBLIC  @Op20_047d$qnv
        PUBLIC  @Op20_0499$qnv
        PUBLIC  @Op20_04c9$qnv
        PUBLIC  @Op20_04e1$qnv
        PUBLIC  @Op20_04fb$qnv
        PUBLIC  @Op20_053d$qnv

SEG20C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG20C

FN0000:
@Op20_0000$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000c 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op32_035c$qnv                 ; 0x0011 9a +st3 -> (32,0x035c) EMITTED
        DB 090h, 00eh, 0e8h, 016h, 02eh, 01fh, 05dh, 04dh, 0cbh ; 0x0016; e8 -> 0x2e31 cross-cell
FN001f:
@Op20_001f$qnv:
        DB 08ch                                        ; 0x001f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0020
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x002b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ebh, 010h, 0ffh, 036h, 092h, 00dh, 0ffh, 036h, 090h, 00dh, 090h, 00eh, 0e8h, 0a8h, 00bh, 083h ; 0x0030; e8 -> 0x0be7 cross-cell
        DB 0c4h, 004h, 066h, 083h, 03eh, 090h, 00dh, 000h, 075h, 0e8h, 066h, 083h, 03eh, 096h, 00dh, 000h ; 0x0040; e8 -> 0x-7c4e cross-cell
        DB 074h, 010h, 0ffh, 036h, 098h, 00dh, 0ffh, 036h, 096h, 00dh ; 0x0050
        CALL    FAR PTR @Op37_162f$qnv                 ; 0x005a 9a +st3 -> (37,0x162f) EMITTED
        DB 083h                                        ; 0x005f
        DB 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh          ; 0x0060
FN0066:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0066
        DB 0b8h, 004h, 000h                            ; 0x0070
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0073 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 090h, 00dh, 000h, 074h, 042h ; 0x0078
        DB 0c4h, 01eh, 090h, 00dh, 066h, 026h, 08bh, 047h, 027h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 006h ; 0x0080
        DB 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 047h, 027h, 0c4h, 05eh, 006h, 066h, 0a1h, 090h, 00dh ; 0x0090
        DB 066h, 026h, 089h, 047h, 023h, 0c4h, 05eh, 0fah, 066h, 08bh, 046h, 006h, 066h, 026h, 089h, 047h ; 0x00a0
        DB 023h, 0c4h, 01eh, 090h, 00dh, 066h, 08bh, 046h, 006h, 066h, 026h, 089h, 047h, 027h, 0ebh, 01ah ; 0x00b0
        DB 0ebh, 018h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 006h, 066h, 026h, 089h, 047h, 027h, 0c4h, 05eh ; 0x00c0
        DB 006h, 066h, 026h, 089h, 047h, 023h, 066h, 0a3h, 090h, 00dh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x00d0
        DB 0cbh                                        ; 0x00e0
FN00e1:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x00e1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00ee 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 023h, 066h, 089h, 046h, 0fah, 0c4h ; 0x00f3
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 027h, 066h, 089h, 046h, 0f6h, 066h, 08bh, 046h, 0fah, 066h ; 0x0100
        DB 03bh, 046h, 006h, 074h, 00ah, 066h, 08bh, 046h, 0f6h, 066h, 03bh, 046h, 006h, 075h, 00bh, 066h ; 0x0110
        DB 0c7h, 006h, 090h, 00dh, 000h, 000h, 000h, 000h, 0ebh, 02ah, 066h, 0a1h, 090h, 00dh, 066h, 03bh ; 0x0120
        DB 046h, 006h, 075h, 008h, 066h, 08bh, 046h, 0fah, 066h, 0a3h, 090h, 00dh, 0c4h, 05eh, 0f6h, 066h ; 0x0130
        DB 08bh, 046h, 0fah, 066h, 026h, 089h, 047h, 023h, 0c4h, 05eh, 0fah, 066h, 08bh, 046h, 0f6h, 066h ; 0x0140
        DB 026h, 089h, 047h, 027h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0150
FN015b:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x015b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 012h, 000h ; 0x0160
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0168 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c4h                            ; 0x016d
        DB 05eh, 006h, 026h, 0c4h, 01fh, 026h, 083h, 07fh, 004h, 0ffh, 075h, 005h, 0b8h, 001h, 000h, 0ebh ; 0x0170
        DB 002h, 033h, 0c0h, 088h, 046h, 0f3h, 080h, 07eh, 0f3h, 000h, 00fh, 085h, 009h, 002h, 0c4h, 05eh ; 0x0180
        DB 006h, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 006h, 040h, 089h, 046h, 0fch, 0c4h, 05eh, 006h, 026h ; 0x0190
        DB 0c4h, 01fh, 026h, 0c7h, 047h, 004h, 0ffh, 0ffh, 0c6h, 046h, 0f2h, 000h, 0c7h, 046h, 0fah, 000h ; 0x01a0
        DB 000h, 0e9h, 084h, 000h, 08dh, 046h, 0f4h, 016h, 050h, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 08bh ; 0x01b0
        DB 056h, 0fah, 0c1h, 0e2h, 003h, 003h, 0c2h, 005h, 00ah, 000h, 026h, 0ffh, 077h, 002h, 050h, 0b9h ; 0x01c0
        DB 006h, 000h                                  ; 0x01d0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x01d2 9a +st3 -> (1,0x480f) EMITTED
        DB 083h, 07eh, 0f4h, 0feh, 075h, 01ah, 083h, 07eh, 0f6h ; 0x01d7
        DB 0feh, 075h, 014h, 083h, 07eh, 0f8h, 0feh, 075h, 00eh, 0b8h, 000h, 0feh, 089h, 046h, 0f8h, 089h ; 0x01e0
        DB 046h, 0f6h, 089h, 046h, 0f4h, 0ebh, 01eh, 083h, 07eh, 0f4h, 000h, 075h, 018h, 083h, 07eh, 0f6h ; 0x01f0
        DB 000h, 075h, 012h, 083h, 07eh, 0f8h, 000h, 075h, 00ch, 0b8h, 000h, 001h, 089h, 046h, 0f8h, 089h ; 0x0200
        DB 046h, 0f6h, 089h, 046h, 0f4h, 08dh, 076h, 0f4h, 08ch, 0d0h, 0c4h, 05eh, 006h, 026h, 0c4h, 03fh ; 0x0210
        DB 08bh, 056h, 0fah, 0c1h, 0e2h, 003h, 003h, 0fah, 083h, 0c7h, 00ah, 01eh, 08eh, 0d8h, 0fch, 0b9h ; 0x0220
        DB 003h, 000h, 0f3h, 0a5h, 01fh, 0ffh, 046h, 0fah, 08bh, 046h, 0fah, 03bh, 046h, 0fch, 00fh, 08ch ; 0x0230
        DB 072h, 0ffh, 016h, 08dh, 046h, 0f0h, 050h    ; 0x0240
        CALL    FAR PTR @Op37_1c90$qnv                 ; 0x0247 9a +st3 -> (37,0x1c90) EMITTED
        DB 083h, 0c4h, 004h, 089h                      ; 0x024c
        DB 056h, 0eeh, 089h, 046h, 0ech, 08bh, 046h, 0f0h, 099h, 02bh, 0c2h, 0d1h, 0f8h, 08bh, 0f8h, 03bh ; 0x0250
        DB 07eh, 0fch, 07eh, 003h, 08bh, 07eh, 0fch, 081h, 07eh, 0fch, 000h, 001h, 07eh, 005h, 0c7h, 046h ; 0x0260
        DB 0fch, 000h, 001h, 0c7h, 046h, 0fah, 000h, 000h, 0ebh, 07bh, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh ; 0x0270
        DB 08bh, 046h, 0fah, 0c1h, 0e0h, 003h, 003h, 0d8h, 08bh, 046h, 0fah, 0c1h, 0e0h, 002h, 006h, 0c4h ; 0x0280
        DB 076h, 0ech, 003h, 0f0h, 026h, 08ah, 044h, 004h, 0b4h, 000h, 0c1h, 0e0h, 008h, 007h, 026h, 089h ; 0x0290
        DB 047h, 00ah, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 08bh, 046h, 0fah, 0c1h, 0e0h, 003h, 003h, 0d8h ; 0x02a0
        DB 08bh, 046h, 0fah, 0c1h, 0e0h, 002h, 006h, 0c4h, 076h, 0ech, 003h, 0f0h, 026h, 08ah, 044h, 005h ; 0x02b0
        DB 0b4h, 000h, 0c1h, 0e0h, 008h, 007h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh ; 0x02c0
        DB 08bh, 046h, 0fah, 0c1h, 0e0h, 003h, 003h, 0d8h, 08bh, 046h, 0fah, 0c1h, 0e0h, 002h, 006h, 0c4h ; 0x02d0
        DB 076h, 0ech, 003h, 0f0h, 026h, 08ah, 044h, 006h, 0b4h, 000h, 0c1h, 0e0h, 008h, 007h, 026h, 089h ; 0x02e0
        DB 047h, 00eh, 0ffh, 046h, 0fah, 039h, 07eh, 0fah, 07ch, 080h, 0b8h, 000h, 001h, 02bh, 0c7h, 089h ; 0x02f0
        DB 046h, 0fah, 0ebh, 07bh, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 08bh, 046h, 0fah, 0c1h, 0e0h, 003h ; 0x0300
        DB 003h, 0d8h, 08bh, 046h, 0fah, 0c1h, 0e0h, 002h, 006h, 0c4h, 076h, 0ech, 003h, 0f0h, 026h, 08ah ; 0x0310
        DB 044h, 004h, 0b4h, 000h, 0c1h, 0e0h, 008h, 007h, 026h, 089h, 047h, 00ah, 0c4h, 05eh, 006h, 026h ; 0x0320
        DB 0c4h, 01fh, 08bh, 046h, 0fah, 0c1h, 0e0h, 003h, 003h, 0d8h, 08bh, 046h, 0fah, 0c1h, 0e0h, 002h ; 0x0330
        DB 006h, 0c4h, 076h, 0ech, 003h, 0f0h, 026h, 08ah, 044h, 005h, 0b4h, 000h, 0c1h, 0e0h, 008h, 007h ; 0x0340
        DB 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 08bh, 046h, 0fah, 0c1h, 0e0h, 003h ; 0x0350
        DB 003h, 0d8h, 08bh, 046h, 0fah, 0c1h, 0e0h, 002h, 006h, 0c4h, 076h, 0ech, 003h, 0f0h, 026h, 08ah ; 0x0360
        DB 044h, 006h, 0b4h, 000h, 0c1h, 0e0h, 008h, 007h, 026h, 089h, 047h, 00eh, 0ffh, 046h, 0fah, 08bh ; 0x0370
        DB 046h, 0fah, 03bh, 046h, 0fch, 00fh, 08ch, 07bh, 0ffh, 0ffh, 076h, 0eeh, 0ffh, 076h, 0ech ; 0x0380
        CALL    FAR PTR @Op37_1a7a$qnv                 ; 0x038f 9a +st3 -> (37,0x1a7a) EMITTED
        DB 083h, 0c4h, 004h, 080h, 07eh, 0f3h, 000h, 075h, 005h, 0b8h, 001h, 000h ; 0x0394
        DB 0ebh, 002h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x03a0
FN03ad:
@Op20_03ad$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x03ad
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h ; 0x03b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x03ba 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h                                        ; 0x03bf
        DB 083h, 07eh, 00ch, 000h, 074h, 00dh, 016h, 08dh, 046h, 00ch, 050h ; 0x03c0
        CALL    FAR PTR @Op22_06c8$qnv                 ; 0x03cb 9a +st3 -> (22,0x06c8) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 046h, 00ah, 0a3h, 094h, 00dh, 066h, 083h, 03eh, 096h, 00dh, 000h, 074h ; 0x03d0
        DB 010h, 0ffh, 036h, 098h, 00dh, 0ffh, 036h, 096h, 00dh ; 0x03e0
        CALL    FAR PTR @Op37_162f$qnv                 ; 0x03e9 9a +st3 -> (37,0x162f) EMITTED
        DB 083h, 0c4h                                  ; 0x03ee
        DB 004h, 066h, 08bh, 046h, 00ch, 066h, 0a3h, 096h, 00dh, 066h, 083h, 07eh, 00ch, 000h, 074h, 076h ; 0x03f0
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 00eh, 0e8h, 051h, 0fdh, 083h, 0c4h, 004h, 088h, 046h, 0f9h ; 0x0400; e8 -> 0x015b intra-cell
        DB 06ah, 000h                                  ; 0x0410
        CALL    FAR PTR GETDC                ; 0x0412 9a +st3 -> IMPORT#3:66 EMITTED
        DB 089h, 046h, 0fch, 080h, 07eh, 0f9h, 000h, 075h, 012h ; 0x0417
        DB 06ah, 000h, 01eh, 068h, 0d5h, 00dh, 01eh, 068h, 0a4h, 00dh ; 0x0420
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x042a 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h                                        ; 0x042f
        DB 0c4h, 00ah, 01eh, 068h, 040h, 05ah, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x0430
        CALL    FAR PTR @Op32_05e4$qnv                 ; 0x043c 9a +st3 -> (32,0x05e4) EMITTED
        DB 083h, 0c4h, 008h, 0c6h, 006h, 040h, 05ah, 0ffh, 0c6h, 006h, 03fh, 05bh, 000h, 066h, 06ah ; 0x0441
        DB 000h, 06ah, 001h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x0450
        CALL    FAR PTR @Op37_1f68$qnv                 ; 0x0459 9a +st3 -> (37,0x1f68) EMITTED
        DB 083h, 0c4h                                  ; 0x045e
        DB 00ah, 089h, 046h, 0fah, 0ffh, 076h, 0fah    ; 0x0460
        CALL    FAR PTR DELETEOBJECT                ; 0x0467 9a +st3 -> IMPORT#1:69 EMITTED
        DB 06ah, 000h, 0ffh, 076h                      ; 0x046c
        DB 0fch                                        ; 0x0470
        CALL    FAR PTR RELEASEDC                ; 0x0471 9a +st3 -> IMPORT#3:68 EMITTED
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0476
FN047d:
@Op20_047d$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x047d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0480
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0489 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 016h                                  ; 0x048e
        DB 098h, 00dh, 0a1h, 096h, 00dh, 01fh, 05dh, 04dh, 0cbh ; 0x0490
FN0499:
@Op20_0499$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0499
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x04a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x04a5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a1h, 094h, 00dh, 01fh, 05dh, 04dh          ; 0x04aa
        DB 0cbh                                        ; 0x04b0
FN04b1:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x04b1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x04bd 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h, 008h, 000h, 01fh, 05dh, 04dh, 0cbh    ; 0x04c2
FN04c9:
@Op20_04c9$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x04c9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x04d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x04d5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b8h, 008h, 000h, 01fh, 05dh, 04dh          ; 0x04da
        DB 0cbh                                        ; 0x04e0
FN04e1:
@Op20_04e1$qnv:                          ; = FN04E1 (the SEG20C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x04e1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x04ed 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ch, 0dah, 0b8h, 040h, 05ah, 01fh, 05dh, 04dh, 0cbh ; 0x04f2
FN04fb:
@Op20_04fb$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x04fb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0500
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0507 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h                      ; 0x050c
        DB 0c7h, 047h, 002h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 007h, 000h, 000h, 06ah, 000h ; 0x0510
        CALL    FAR PTR GETSYSTEMMETRICS                ; 0x051f 9a +st3 -> IMPORT#3:179 EMITTED
        DB 0c4h, 05eh, 006h, 026h, 089h, 047h, 006h, 06ah, 001h ; 0x0524
        CALL    FAR PTR GETSYSTEMMETRICS                ; 0x052d 9a +st3 -> IMPORT#3:179 EMITTED
        DB 0c4h, 05eh, 006h, 026h, 089h, 047h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x0532
FN053d:
@Op20_053d$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x053d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0540
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0549 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h                                  ; 0x054e
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0a3h, 0ffh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x0550; e8 -> 0x04fb intra-cell
FN055f:
        DB 08ch                                        ; 0x055f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0560
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x056b 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 08bh, 07fh, 00ah, 0c4h, 05eh, 006h, 026h ; 0x0570
        DB 089h, 077h, 00ah, 00bh, 0f6h, 074h, 010h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h ; 0x0580; e8 -> 0x05cf cross-cell
        DB 03dh, 000h, 083h, 0c4h, 004h, 0ebh, 028h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 018h, 000h, 074h ; 0x0590
        DB 01eh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 018h, 06ah ; 0x05a0
        DB 000h                                        ; 0x05b0
        CALL    FAR PTR SELECTPALETTE                ; 0x05b1 9a +st3 -> IMPORT#3:282 EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 018h, 000h, 000h, 00bh ; 0x05b6
        DB 0ffh, 074h, 006h, 057h                      ; 0x05c0
        CALL    FAR PTR DELETEOBJECT                ; 0x05c4 9a +st3 -> IMPORT#1:69 EMITTED
        DB 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh          ; 0x05c9

SEG20C  ENDS
        END
