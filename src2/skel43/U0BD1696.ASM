; U0BD1696.ASM - UNLOCK.EXE ord-20 cell [0x10bd,0x1696) (1497 B of 16267; seg 20 gid 0x1098, window_manager (pump/clock)).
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
; zone md5 106d718843cf16ae43deb8393f568a33 fixups 40 span 1497 B
; DEBT CLASSES: st3 -> (1,*) CRT x150, (11,*) x2, (22,*) x7, (32,*) x3, (36,*) x7, (37,*) x14, (38,*) x22, (4,*) x1, (IMP,*) x172 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op20_* set); IMP:x212 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x41 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 003-exe-w6): TASM /ml /t; SEG20C group in both EXE RSPs target-offset order (this chain slots after the SEG19C cells and before the shrunk S43PB2B pad (now SEG21C..SEG25C); DEF ordinal 20 by first appearance); BYTE SEGDEF at the 0x10bd start; mints 3 (the EXT43 @Op20_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w6, org run 20261024-0900, lane ExeW6. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op36_0cfe$qnv:FAR
        EXTRN   @Op38_0000$qnv:FAR
        EXTRN   @Op38_0060$qnv:FAR
        EXTRN   @Op38_0393$qnv:FAR
        EXTRN   @Op38_0432$qnv:FAR
        EXTRN   @Op38_04d4$qnv:FAR
        EXTRN   @Op38_078b$qnv:FAR
        EXTRN   CREATERECTRGNINDIRECT:FAR
        EXTRN   DELETEOBJECT:FAR
        EXTRN   GETCLIPBOX:FAR
        EXTRN   GETVIEWPORTORGEX:FAR
        EXTRN   GETWINDOWORGEX:FAR
        EXTRN   INTERSECTCLIPRECT:FAR
        EXTRN   OFFSETCLIPRGN:FAR
        EXTRN   SELECTCLIPRGN:FAR
        EXTRN   VALIDATERECT:FAR

        PUBLIC  @Op20_10bd$qnv
        PUBLIC  @Op20_1118$qnv
        PUBLIC  @Op20_1192$qnv
        PUBLIC  @Op20_11f8$qnv
        PUBLIC  @Op20_1679$qnv

SEG20C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG20C

FN10bd:
@Op20_10bd$qnv:                          ; = FN10BD (the SEG20C wiring public)
        DB 08ch, 0d0h, 090h                            ; 0x10bd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x10c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x10ca 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h                                        ; 0x10cf
        DB 05eh, 006h, 026h, 083h, 07fh, 014h, 000h, 074h, 038h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 002h ; 0x10d0
        DB 089h, 046h, 0f6h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 006h, 089h, 046h, 0fah, 0c4h, 05eh, 00ah ; 0x10e0
        DB 026h, 08bh, 007h, 089h, 046h, 0f8h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 004h, 089h, 046h, 0fch ; 0x10f0
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 014h, 016h, 08dh, 046h, 0f6h, 050h ; 0x1100
        CALL    FAR PTR VALIDATERECT                ; 0x110c 9a +st3 -> IMPORT#3:127 EMITTED
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x1111
FN1118:
@Op20_1118$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1118
        DB 08eh, 0d8h, 0b8h, 008h, 000h                ; 0x1120
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1125 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 0f6h, 050h, 0ffh          ; 0x112a
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 000h, 0fdh, 083h, 0c4h, 008h, 016h, 08dh, 046h, 0f6h ; 0x1130; e8 -> 0x0e39 cross-cell
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 015h, 0ffh, 083h, 0c4h, 008h, 08dh, 066h ; 0x1140; e8 -> 0x1060 cross-cell
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x1150
FN1155:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x1155
        DB 008h, 000h                                  ; 0x1160
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1162 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 008h, 0ffh ; 0x1167
        DB 076h, 006h, 00eh, 0e8h, 0c3h, 0fch, 083h, 0c4h, 008h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h ; 0x1170; e8 -> 0x0e39 cross-cell
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 035h, 0ffh, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x1180; e8 -> 0x10bd intra-cell
        DB 04dh, 0cbh                                  ; 0x1190
FN1192:
@Op20_1192$qnv:                          ; = FN1192 (the SEG20C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1192
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x119f 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0cah, 0fah, 083h ; 0x11a4; e8 -> 0x0c79 cross-cell
        DB 0c4h, 004h, 08bh, 0f0h, 056h, 016h, 08dh, 046h, 0fah, 050h ; 0x11b0
        CALL    FAR PTR GETVIEWPORTORGEX                ; 0x11ba 9a +st3 -> IMPORT#1:473 EMITTED
        DB 0c4h                                        ; 0x11bf
        DB 05eh, 00ah, 08bh, 046h, 0fah, 026h, 029h, 047h, 002h, 0c4h, 05eh, 00ah, 08bh, 046h, 0fch, 026h ; 0x11c0
        DB 029h, 007h, 056h, 016h, 08dh, 046h, 0fah, 050h ; 0x11d0
        CALL    FAR PTR GETWINDOWORGEX                ; 0x11d8 9a +st3 -> IMPORT#1:475 EMITTED
        DB 0c4h, 05eh, 00ah                            ; 0x11dd
        DB 08bh, 046h, 0fah, 026h, 001h, 047h, 002h, 0c4h, 05eh, 00ah, 08bh, 046h, 0fch, 026h, 001h, 007h ; 0x11e0
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x11f0
FN11f8:
@Op20_11f8$qnv:                          ; = FN11F8 (the SEG20C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x11f8
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x1200
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1205 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0ffh, 076h, 008h, 0ffh, 076h          ; 0x120a
        DB 006h, 00eh, 0e8h, 064h, 0fah, 083h, 0c4h, 004h, 08bh, 0f0h, 056h, 016h, 08dh, 046h, 0fah, 050h ; 0x1210; e8 -> 0x0c79 cross-cell
        CALL    FAR PTR GETVIEWPORTORGEX                ; 0x1220 9a +st3 -> IMPORT#1:473 EMITTED
        DB 0c4h, 05eh, 00ah, 08bh, 046h, 0fah, 026h, 001h, 047h, 002h, 0c4h ; 0x1225
        DB 05eh, 00ah, 08bh, 046h, 0fch, 026h, 001h, 007h, 056h, 016h, 08dh, 046h, 0fah, 050h ; 0x1230
        CALL    FAR PTR GETWINDOWORGEX                ; 0x123e 9a +st3 -> IMPORT#1:475 EMITTED
        DB 0c4h, 05eh, 00ah, 08bh, 046h, 0fah, 026h, 029h, 047h, 002h, 0c4h, 05eh, 00ah ; 0x1243
        DB 08bh, 046h, 0fch, 026h, 029h, 007h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1250
FN125e:
        DB 08ch, 0d0h                                  ; 0x125e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h ; 0x1260
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x126b 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 01eh, 08ch, 00dh, 026h, 083h, 07fh, 002h, 000h, 00fh, 084h, 04ah, 002h, 066h, 083h ; 0x1270
        DB 07eh, 006h, 000h, 075h, 046h, 066h, 083h, 07eh, 00ah, 000h, 075h, 03fh, 0c4h, 01eh, 08ch, 00dh ; 0x1280
        DB 066h, 026h, 083h, 07fh, 01fh, 000h, 074h, 021h, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 021h ; 0x1290
        DB 026h, 0ffh, 077h, 01fh                      ; 0x12a0
        CALL    FAR PTR @Op38_0060$qnv                 ; 0x12a4 9a +st3 -> (38,0x0060) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 01eh, 08ch, 00dh    ; 0x12a9
        DB 066h, 026h, 0c7h, 047h, 01fh, 000h, 000h, 000h, 000h, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h ; 0x12b0
        DB 002h, 06ah, 000h                            ; 0x12c0
        CALL    FAR PTR SELECTCLIPRGN                ; 0x12c3 9a +st3 -> IMPORT#1:44 EMITTED
        DB 0e9h, 0fdh, 001h, 0c4h, 01eh, 08ch, 00dh, 066h ; 0x12c8
        DB 026h, 083h, 07fh, 01fh, 000h, 075h, 015h, 0c6h, 046h, 00eh, 000h ; 0x12d0
        CALL    FAR PTR @Op38_0000$qnv                 ; 0x12db 9a +st3 -> (38,0x0000) EMITTED
        DB 0c4h, 01eh, 08ch, 00dh, 026h, 089h, 057h, 021h, 026h, 089h, 047h, 01fh, 0c4h, 01eh, 08ch, 00dh ; 0x12e0
        DB 066h, 026h, 083h, 07fh, 01fh, 000h, 00fh, 084h, 0ceh, 001h, 033h, 0c0h, 089h, 046h, 0fah, 089h ; 0x12f0
        DB 046h, 0fch, 080h, 07eh, 010h, 000h, 074h, 014h, 016h, 08dh, 046h, 0fah, 050h, 0ffh, 036h, 08eh ; 0x1300
        DB 00dh, 0ffh, 036h, 08ch, 00dh, 00eh, 0e8h, 0dfh, 0feh, 083h, 0c4h, 008h, 080h, 07eh, 00eh, 000h ; 0x1310; e8 -> 0x11f8 intra-cell
        DB 00fh, 084h, 08eh, 000h                      ; 0x1320
        CALL    FAR PTR @Op38_0000$qnv                 ; 0x1324 9a +st3 -> (38,0x0000) EMITTED
        DB 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h    ; 0x1329
        DB 083h, 07eh, 0f6h, 000h, 074h, 079h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 0f8h, 0ffh ; 0x1330
        DB 076h, 0f6h                                  ; 0x1340
        CALL    FAR PTR @Op38_0432$qnv                 ; 0x1342 9a +st3 -> (38,0x0432) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh ; 0x1347
        DB 077h, 021h, 026h, 0ffh, 077h, 01fh, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 01eh, 08ch, 00dh ; 0x1350
        DB 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh ; 0x1360
        CALL    FAR PTR @Op38_04d4$qnv                 ; 0x1368 9a +st3 -> (38,0x04d4) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x136d
        DB 08dh, 046h, 0eeh, 016h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0b9h, 008h, 000h ; 0x1370
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x137e 9a +st3 -> (1,0x480f) EMITTED
        DB 0ffh, 076h, 0fah, 0ffh, 076h, 0fch, 016h, 08dh, 046h, 0eeh, 050h ; 0x1383
        CALL    FAR PTR @Op36_0cfe$qnv                 ; 0x138e 9a +st3 -> (36,0x0cfe) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 002h, 0ffh, 076h ; 0x1393
        DB 0f0h, 0ffh, 076h, 0eeh, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h ; 0x13a0
        CALL    FAR PTR INTERSECTCLIPRECT                ; 0x13aa 9a +st3 -> IMPORT#1:22 EMITTED
        DB 0e9h                                        ; 0x13af
        DB 016h, 001h, 066h, 083h, 07eh, 006h, 000h, 074h, 07eh, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h ; 0x13b0
        DB 021h, 026h, 0ffh, 077h, 01fh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x13c0
        CALL    FAR PTR @Op38_0393$qnv                 ; 0x13cb 9a +st3 -> (38,0x0393) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh ; 0x13d0
        CALL    FAR PTR @Op38_078b$qnv                 ; 0x13df 9a +st3 -> (38,0x078b) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 0f0h, 00bh, 0f6h, 075h, 048h, 0c4h, 01eh, 08ch ; 0x13e4
        DB 00dh, 026h, 0c4h, 05fh, 01fh, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 004h, 089h, 046h, 0f2h, 0c4h ; 0x13f0
        DB 01eh, 08ch, 00dh, 026h, 0c4h, 05fh, 01fh, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 008h, 089h, 046h ; 0x1400
        DB 0f6h, 0c4h, 01eh, 08ch, 00dh, 026h, 0c4h, 05fh, 01fh, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 002h ; 0x1410
        DB 089h, 046h, 0f4h, 0c4h, 01eh, 08ch, 00dh, 026h, 0c4h, 05fh, 01fh, 026h, 0c4h, 01fh, 026h, 08bh ; 0x1420
        DB 047h, 006h, 089h, 046h, 0f8h, 0ebh, 04ah, 066h, 083h, 07eh, 00ah, 000h, 074h, 043h, 0ffh, 076h ; 0x1430
        DB 00ch, 0ffh, 076h, 00ah, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh ; 0x1440
        CALL    FAR PTR @Op38_0432$qnv                 ; 0x1450 9a +st3 -> (38,0x0432) EMITTED
        DB 083h, 0c4h, 008h, 033h, 0f6h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h ; 0x1455
        DB 002h, 089h, 046h, 0f2h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 006h, 089h, 046h, 0f6h, 0c4h, 05eh ; 0x1460
        DB 00ah, 026h, 08bh, 007h, 089h, 046h, 0f4h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 004h, 089h, 046h ; 0x1470
        DB 0f8h, 00bh, 0f6h, 074h, 010h, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 002h, 056h ; 0x1480
        CALL    FAR PTR SELECTCLIPRGN                ; 0x148e 9a +st3 -> IMPORT#1:44 EMITTED
        DB 0ebh, 020h, 016h, 08dh, 046h, 0f2h, 050h    ; 0x1493
        CALL    FAR PTR CREATERECTRGNINDIRECT                ; 0x149a 9a +st3 -> IMPORT#1:65 EMITTED
        DB 08bh                                        ; 0x149f
        DB 0f0h, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 002h, 056h ; 0x14a0
        CALL    FAR PTR SELECTCLIPRGN                ; 0x14aa 9a +st3 -> IMPORT#1:44 EMITTED
        DB 056h                                        ; 0x14af
        CALL    FAR PTR DELETEOBJECT                ; 0x14b0 9a +st3 -> IMPORT#1:69 EMITTED
        DB 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 002h, 0ffh, 076h, 0fch ; 0x14b5
        DB 0ffh, 076h, 0fah                            ; 0x14c0
        CALL    FAR PTR OFFSETCLIPRGN                ; 0x14c3 9a +st3 -> IMPORT#1:32 EMITTED
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x14c8
FN14d0:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x14d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x14dd 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 01eh, 08ch, 00dh, 026h, 083h, 07fh, 002h, 000h, 00fh, 084h, 0a5h, 000h ; 0x14e2
        DB 0c4h, 01eh, 08ch, 00dh, 066h, 026h, 083h, 07fh, 01fh, 000h, 074h, 014h, 0c4h, 01eh, 08ch, 00dh ; 0x14f0
        DB 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh ; 0x1500
        CALL    FAR PTR @Op38_0060$qnv                 ; 0x1508 9a +st3 -> (38,0x0060) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x150d
        DB 0c4h, 01eh, 08ch, 00dh, 066h, 08bh, 046h, 006h, 066h, 026h, 089h, 047h, 01fh, 0ffh, 076h, 008h ; 0x1510
        DB 0ffh, 076h, 006h                            ; 0x1520
        CALL    FAR PTR @Op38_078b$qnv                 ; 0x1523 9a +st3 -> (38,0x078b) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 0f0h, 00bh, 0f6h, 074h ; 0x1528
        DB 010h, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 002h, 056h ; 0x1530
        CALL    FAR PTR SELECTCLIPRGN                ; 0x153a 9a +st3 -> IMPORT#1:44 EMITTED
        DB 0ebh                                        ; 0x153f
        DB 054h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 004h, 089h, 046h, 0f6h, 0c4h, 05eh ; 0x1540
        DB 006h, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 008h, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 0c4h ; 0x1550
        DB 01fh, 026h, 08bh, 047h, 002h, 089h, 046h, 0f8h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 08bh ; 0x1560
        DB 047h, 006h, 089h, 046h, 0fch, 016h, 08dh, 046h, 0f6h, 050h ; 0x1570
        CALL    FAR PTR CREATERECTRGNINDIRECT                ; 0x157a 9a +st3 -> IMPORT#1:65 EMITTED
        DB 08bh                                        ; 0x157f
        DB 0f0h, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 002h, 056h ; 0x1580
        CALL    FAR PTR SELECTCLIPRGN                ; 0x158a 9a +st3 -> IMPORT#1:44 EMITTED
        DB 056h                                        ; 0x158f
        CALL    FAR PTR DELETEOBJECT                ; 0x1590 9a +st3 -> IMPORT#1:69 EMITTED
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1595
FN159d:
        DB 08ch, 0d0h, 090h                            ; 0x159d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h ; 0x15a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x15aa 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h                                        ; 0x15af
        DB 01eh, 08ch, 00dh, 066h, 026h, 083h, 07fh, 01fh, 000h, 074h, 04dh ; 0x15b0
        CALL    FAR PTR @Op38_0000$qnv                 ; 0x15bb 9a +st3 -> (38,0x0000) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 089h, 057h, 004h, 026h, 089h, 047h, 002h, 0c4h, 05eh, 006h, 066h, 026h ; 0x15c0
        DB 083h, 07fh, 002h, 000h, 074h, 030h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 004h, 026h, 0ffh, 077h ; 0x15d0
        DB 002h, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh ; 0x15e0
        CALL    FAR PTR @Op38_0393$qnv                 ; 0x15ed 9a +st3 -> (38,0x0393) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 007h, 002h, 000h, 0b0h, 001h, 08dh ; 0x15f2
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ebh, 060h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 002h ; 0x1600
        DB 000h, 000h, 000h, 000h, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 002h, 016h, 08dh, 046h, 0f6h ; 0x1610
        DB 050h                                        ; 0x1620
        CALL    FAR PTR GETCLIPBOX                ; 0x1621 9a +st3 -> IMPORT#1:77 EMITTED
        DB 089h, 046h, 0f4h, 083h, 07eh, 0f4h, 000h, 074h, 039h, 0c4h ; 0x1626
        DB 05eh, 006h, 08bh, 046h, 0f6h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 006h, 08bh, 046h, 0fah, 026h ; 0x1630
        DB 089h, 047h, 00ch, 0c4h, 05eh, 006h, 08bh, 046h, 0f8h, 026h, 089h, 047h, 006h, 0c4h, 05eh, 006h ; 0x1640
        DB 08bh, 046h, 0fch, 026h, 089h, 047h, 00ah, 0c4h, 05eh, 006h, 026h, 0c7h, 007h, 001h, 000h, 0b0h ; 0x1650
        DB 001h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh, 006h, 026h, 0c7h, 007h, 000h, 000h ; 0x1660
        DB 0b0h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1670
FN1679:
@Op20_1679$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1679
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x1680
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1685 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 007h          ; 0x168a
        DB 000h, 000h, 01fh, 05dh, 04dh, 0cbh          ; 0x1690

SEG20C  ENDS
        END
