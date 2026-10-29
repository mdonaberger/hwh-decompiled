; UB8210BD.ASM - UNLOCK.EXE ord-20 cell [0x0b82,0x10bd) (1339 B of 16267; seg 20 gid 0x1098, window_manager (pump/clock)).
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
; zone md5 6d3b9ca97df95651d6529c551f072429 fixups 30 span 1339 B
; DEBT CLASSES: st3 -> (1,*) CRT x150, (11,*) x2, (22,*) x7, (32,*) x3, (36,*) x7, (37,*) x14, (38,*) x22, (4,*) x1, (IMP,*) x172 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op20_* set); IMP:x212 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x41 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 003-exe-w6): TASM /ml /t; SEG20C group in both EXE RSPs target-offset order (this chain slots after the SEG19C cells and before the shrunk S43PB2B pad (now SEG21C..SEG25C); DEF ordinal 20 by first appearance); WORD SEGDEF at the 0x0b82 start; mints 6 (the EXT43 @Op20_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w6, org run 20261024-0900, lane ExeW6. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   GETCLIENTRECT:FAR
        EXTRN   GETDC:FAR
        EXTRN   GETOBJECT:FAR
        EXTRN   INVALIDATERECT:FAR
        EXTRN   RELEASEDC:FAR
        EXTRN   SELECTOBJECT:FAR

        PUBLIC  @Op20_0b82$qnv
        PUBLIC  @Op20_0be7$qnv
        PUBLIC  @Op20_0c3f$qnv
        PUBLIC  @Op20_0c5b$qnv
        PUBLIC  @Op20_0c79$qnv
        PUBLIC  @Op20_0c95$qnv
        PUBLIC  @Op20_0cb1$qnv
        PUBLIC  @Op20_0ced$qnv
        PUBLIC  @Op20_0d29$qnv
        PUBLIC  @Op20_0d75$qnv
        PUBLIC  @Op20_0d9f$qnv
        PUBLIC  @Op20_0e11$qnv
        PUBLIC  @Op20_0e39$qnv
        PUBLIC  @Op20_0ee5$qnv
        PUBLIC  @Op20_0f34$qnv
        PUBLIC  @Op20_0f54$qnv
        PUBLIC  @Op20_0f74$qnv
        PUBLIC  @Op20_1019$qnv
        PUBLIC  @Op20_1060$qnv

SEG20C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG20C

FN0b82:
@Op20_0b82$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0b82
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b8f 9a +st3 -> (1,0x41cb) EMITTED
        DB 00eh, 0e8h, 0a4h, 0feh, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h ; 0x0b94; e8 -> 0x0a3c cross-cell
        DB 07eh, 0fah, 000h, 074h, 035h, 0ffh, 076h, 00eh, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 016h, 08dh ; 0x0ba0
        DB 046h, 006h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 089h, 0fch, 083h, 0c4h, 00eh ; 0x0bb0; e8 -> 0x0846 cross-cell
        DB 00ah, 0c0h, 075h, 016h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 090h, 00eh, 0e8h, 018h, 000h, 083h ; 0x0bc0; e8 -> 0x0be7 intra-cell
        DB 0c4h, 004h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah ; 0x0bd0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0be0
FN0be7:
@Op20_0be7$qnv:                          ; = FN0BE7 (the SEG20C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0be7
        DB 0d8h, 033h, 0c0h                            ; 0x0bf0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0bf3 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 03ch, 0ffh ; 0x0bf8
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 004h, 0fdh, 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh ; 0x0c00; e8 -> 0x090d cross-cell
        DB 076h, 006h, 00eh, 0e8h, 0cbh, 0f4h, 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0c10; e8 -> 0x00e1 cross-cell
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x0c1f 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 066h, 08bh, 046h, 006h, 066h, 03bh, 006h, 08ch, 00dh ; 0x0c24
        DB 075h, 009h, 066h, 0c7h, 006h, 08ch, 00dh, 000h, 000h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x0c30
FN0c3f:
@Op20_0c3f$qnv:
        DB 08ch                                        ; 0x0c3f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0c40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c4b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 014h, 01fh, 05dh, 04dh, 0cbh ; 0x0c50
FN0c5b:
@Op20_0c5b$qnv:                          ; = FN0C5B (the SEG20C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x0c5b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0c60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c67 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h                      ; 0x0c6c
        DB 0c7h, 047h, 014h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x0c70
FN0c79:
@Op20_0c79$qnv:                          ; = FN0C79 (the SEG20C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0c79
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0c80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c85 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h          ; 0x0c8a
        DB 002h, 01fh, 05dh, 04dh, 0cbh                ; 0x0c90
FN0c95:
@Op20_0c95$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0c95
        DB 0c0h                                        ; 0x0ca0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ca1 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h, 01fh, 05dh, 04dh ; 0x0ca6
        DB 0cbh                                        ; 0x0cb0
FN0cb1:
@Op20_0cb1$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0cb1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0cbd 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh, 002h, 000h, 074h, 01dh, 0c4h, 05eh, 006h, 026h ; 0x0cc2
        DB 083h, 07fh, 016h, 000h, 074h, 013h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 006h ; 0x0cd0
        DB 026h, 0ffh, 077h, 016h                      ; 0x0ce0
        CALL    FAR PTR SELECTOBJECT                ; 0x0ce4 9a +st3 -> IMPORT#1:45 EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0ce9
FN0ced:
@Op20_0ced$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x0ced
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0cf0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0cf9 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh                                  ; 0x0cfe
        DB 006h, 026h, 083h, 07fh, 002h, 000h, 074h, 01dh, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 004h, 000h ; 0x0d00
        DB 074h, 013h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 004h ; 0x0d10
        CALL    FAR PTR SELECTOBJECT                ; 0x0d20 9a +st3 -> IMPORT#1:45 EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0d25
FN0d29:
@Op20_0d29$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0d29
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0d30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d35 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h, 006h, 040h, 0ffh, 076h          ; 0x0d3a
        DB 008h, 050h, 090h, 00eh, 0e8h, 00dh, 002h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 007h ; 0x0d40; e8 -> 0x0f54 intra-cell
        DB 001h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x0d50
        DB 0ffh, 076h, 00ah, 00eh, 0e8h, 0ebh, 0fdh, 083h, 0c4h, 00ch, 089h, 016h, 08eh, 00dh, 0a3h, 08ch ; 0x0d60; e8 -> 0x0b52 cross-cell
        DB 00dh, 01fh, 05dh, 04dh, 0cbh                ; 0x0d70
FN0d75:
@Op20_0d75$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0d75
        DB 0c0h                                        ; 0x0d80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d81 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 03fh, 000h, 074h, 00ch, 0c4h ; 0x0d86
        DB 05eh, 006h, 066h, 026h, 08bh, 047h, 001h, 066h, 0a3h, 08ch, 00dh, 01fh, 05dh, 04dh, 0cbh ; 0x0d90
FN0d9f:
@Op20_0d9f$qnv:
        DB 08ch                                        ; 0x0d9f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 030h, 000h ; 0x0da0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0dac 9a +st3 -> (1,0x41cb) EMITTED
        DB 08dh, 046h, 0ceh, 016h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0b9h, 02fh, 000h ; 0x0db1
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0dbf 9a +st3 -> (1,0x480f) EMITTED
        DB 0ffh, 076h, 012h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 016h, 08dh, 046h ; 0x0dc4
        DB 00ah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 06ah, 0fah, 083h, 0c4h, 00eh, 016h ; 0x0dd0; e8 -> 0x0846 cross-cell
        DB 08dh, 046h, 00ah, 050h, 016h, 08dh, 046h, 00ah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h ; 0x0de0
        DB 08dh, 046h, 0ceh, 050h, 090h, 00eh, 0e8h, 0d1h, 010h, 083h, 0c4h, 010h, 016h, 08dh, 046h, 0ceh ; 0x0df0; e8 -> 0x1eca cross-cell
        DB 050h, 00eh, 0e8h, 008h, 0fbh, 083h, 0c4h, 004h, 0b0h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0e00; e8 -> 0x090d cross-cell
        DB 0cbh                                        ; 0x0e10
FN0e11:
@Op20_0e11$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0e11
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e1d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x0e22; e8 -> 0x0646 cross-cell
        DB 014h, 0f8h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x0e30
FN0e39:
@Op20_0e39$qnv:                          ; = FN0E39 (the SEG20C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0e39
        DB 01eh, 08eh, 0d8h, 0b8h, 008h, 000h          ; 0x0e40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0e46 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h                ; 0x0e4b
        DB 03fh, 000h, 075h, 072h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 014h, 000h, 074h, 068h, 0c4h, 05eh ; 0x0e50
        DB 006h, 026h, 0ffh, 077h, 014h, 016h, 08dh, 046h, 0f6h, 050h ; 0x0e60
        CALL    FAR PTR GETCLIENTRECT                ; 0x0e6a 9a +st3 -> IMPORT#3:33 EMITTED
        DB 0c4h                                        ; 0x0e6f
        DB 05eh, 00ah, 08bh, 046h, 0f6h, 026h, 089h, 047h, 002h, 0c4h, 05eh, 00ah, 08bh, 046h, 0fah, 026h ; 0x0e70
        DB 089h, 047h, 006h, 0c4h, 05eh, 00ah, 08bh, 046h, 0f8h, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 08bh ; 0x0e80
        DB 046h, 0fch, 026h, 089h, 047h, 004h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x0e90
        DB 076h, 006h, 090h, 00eh, 0e8h, 0ebh, 002h, 083h, 0c4h, 008h, 08bh, 046h, 00ah, 005h, 004h, 000h ; 0x0ea0; e8 -> 0x1192 cross-cell
        DB 0ffh, 076h, 00ch, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0d3h, 002h, 083h ; 0x0eb0; e8 -> 0x1192 cross-cell
        DB 0c4h, 008h, 0ebh, 01ah, 0ebh, 018h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 08bh, 046h, 006h, 005h ; 0x0ec0
        DB 00ch, 000h, 0ffh, 076h, 008h, 050h, 0b9h, 008h, 000h ; 0x0ed0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0ed9 9a +st3 -> (1,0x480f) EMITTED
        DB 08dh, 066h                                  ; 0x0ede
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x0ee0
FN0ee5:
@Op20_0ee5$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x0ee5
        DB 00eh, 000h                                  ; 0x0ef0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ef2 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh, 004h, 000h, 074h ; 0x0ef7
        DB 02ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 004h, 06ah, 00eh, 016h, 08dh, 046h, 0f0h, 050h ; 0x0f00
        CALL    FAR PTR GETOBJECT                ; 0x0f0f 9a +st3 -> IMPORT#1:82 EMITTED
        DB 00bh, 0c0h, 074h, 013h, 08ah, 046h, 0f8h, 0b4h, 000h, 08ah, 056h, 0f9h ; 0x0f14
        DB 0b6h, 000h, 0f7h, 0eah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 08dh, 066h, 0feh ; 0x0f20
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0f30
FN0f34:
@Op20_0f34$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0f34
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f40 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 057h, 008h, 026h, 08bh, 047h, 006h ; 0x0f45
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0f50
FN0f54:
@Op20_0f54$qnv:                          ; = FN0F54 (the SEG20C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0f54
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f60 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 0a1h, 08ch, 00dh, 066h, 026h, 089h, 007h ; 0x0f65
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0f70
FN0f74:
@Op20_0f74$qnv:                          ; = FN0F74 (the SEG20C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0f74
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0f80 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 03bh, 006h, 08ch, 00dh, 00fh, 084h ; 0x0f85
        DB 083h, 000h, 066h, 083h, 03eh, 08ch, 00dh, 000h, 074h, 033h, 0c4h, 01eh, 08ch, 00dh, 026h, 080h ; 0x0f90
        DB 07fh, 01eh, 000h, 074h, 028h, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 014h, 0c4h, 01eh, 08ch ; 0x0fa0
        DB 00dh, 026h, 0ffh, 077h, 002h                ; 0x0fb0
        CALL    FAR PTR RELEASEDC                ; 0x0fb5 9a +st3 -> IMPORT#3:68 EMITTED
        DB 0c4h, 01eh, 08ch, 00dh, 026h, 0c7h          ; 0x0fba
        DB 047h, 002h, 000h, 000h, 0c4h, 01eh, 08ch, 00dh, 026h, 0c6h, 047h, 01eh, 000h, 066h, 083h, 07eh ; 0x0fc0
        DB 006h, 000h, 074h, 039h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 014h, 000h, 074h, 02fh, 0c4h, 05eh ; 0x0fd0
        DB 006h, 026h, 083h, 07fh, 002h, 000h, 075h, 025h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h ; 0x0fe0
        CALL    FAR PTR GETDC                ; 0x0fef 9a +st3 -> IMPORT#3:66 EMITTED
        DB 0c4h, 05eh, 006h, 026h, 089h, 047h, 002h, 0c4h, 05eh, 006h, 026h, 083h ; 0x0ff4
        DB 07fh, 002h, 000h, 074h, 008h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 01eh, 001h, 066h, 08bh, 046h ; 0x1000
        DB 006h, 066h, 0a3h, 08ch, 00dh, 01fh, 05dh, 04dh, 0cbh ; 0x1010
FN1019:
@Op20_1019$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1019
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x1020
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1025 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 007h          ; 0x102a
        DB 000h, 01fh, 05dh, 04dh, 0cbh                ; 0x1030
FN1035:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x1035
        DB 0c0h                                        ; 0x1040
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1041 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h, 006h, 040h, 0ffh, 076h, 008h, 050h, 00eh, 0e8h ; 0x1046; e8 -> 0x0f54 intra-cell
        DB 002h, 0ffh, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 007h, 001h, 01fh, 05dh, 04dh, 0cbh ; 0x1050
FN1060:
@Op20_1060$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x1060
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x106d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh, 014h, 000h, 074h, 03ah, 0c4h, 05eh, 00ah, 026h ; 0x1072
        DB 08bh, 047h, 002h, 089h, 046h, 0f6h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 006h, 089h, 046h, 0fah ; 0x1080
        DB 0c4h, 05eh, 00ah, 026h, 08bh, 007h, 089h, 046h, 0f8h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 004h ; 0x1090
        DB 089h, 046h, 0fch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 016h, 08dh, 046h, 0f6h, 050h, 06ah ; 0x10a0
        DB 000h                                        ; 0x10b0
        CALL    FAR PTR INVALIDATERECT                ; 0x10b1 9a +st3 -> IMPORT#3:125 EMITTED
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x10b6

SEG20C  ENDS
        END
