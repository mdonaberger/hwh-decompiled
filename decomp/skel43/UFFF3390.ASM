; UFFF3390.ASM - UNLOCK.EXE ord-20 cell [0x2fff,0x3390) (913 B of 16267; seg 20 gid 0x1098, window_manager (pump/clock)).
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
; zone md5 dacd992b6ad765ec937ec0a5fd6de177 fixups 28 span 913 B
; DEBT CLASSES: st3 -> (1,*) CRT x150, (11,*) x2, (22,*) x7, (32,*) x3, (36,*) x7, (37,*) x14, (38,*) x22, (4,*) x1, (IMP,*) x172 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op20_* set); IMP:x212 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x41 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 003-exe-w6): TASM /ml /t; SEG20C group in both EXE RSPs target-offset order (this chain slots after the SEG19C cells and before the shrunk S43PB2B pad (now SEG21C..SEG25C); DEF ordinal 20 by first appearance); BYTE SEGDEF at the 0x2fff start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w6, org run 20261024-0900, lane ExeW6. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_395c$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op36_0de0$qnv:FAR
        EXTRN   BITBLT:FAR
        EXTRN   CREATEBITMAP:FAR
        EXTRN   CREATECOMPATIBLEBITMAP:FAR
        EXTRN   CREATECOMPATIBLEDC:FAR
        EXTRN   DELETEOBJECT:FAR
        EXTRN   GETBITMAPBITS:FAR
        EXTRN   REALIZEPALETTE:FAR
        EXTRN   SELECTOBJECT:FAR
        EXTRN   SELECTPALETTE:FAR
        EXTRN   SETDIBITS:FAR
        EXTRN   SETVIEWPORTORGEX:FAR

SEG20C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG20C

FN2fff:
        DB 08ch                                        ; 0x2fff
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02ch, 004h ; 0x3000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x300c 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 00ch, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 00fh, 0bfh, 0c6h ; 0x3011
        DB 066h, 050h, 066h, 00fh, 0bfh, 046h, 00ah, 066h, 050h, 016h, 08dh, 086h, 0d2h, 0fbh, 050h, 00eh ; 0x3020
        DB 0e8h, 0ffh, 0feh, 083h, 0c4h, 010h, 0ffh, 076h, 006h, 0ffh, 076h, 00ah, 056h ; 0x3030; e8 -> 0x2f32 cross-cell
        CALL    FAR PTR CREATECOMPATIBLEBITMAP                ; 0x303d 9a +st3 -> IMPORT#1:51 EMITTED
        DB 08bh, 0f8h, 00bh, 0ffh, 074h, 01ah, 0ffh, 076h, 008h, 057h, 06ah, 000h, 056h, 0ffh ; 0x3042
        DB 076h, 014h, 0ffh, 076h, 012h, 016h, 08dh, 086h, 0d2h, 0fbh, 050h, 06ah, 000h ; 0x3050
        CALL    FAR PTR SETDIBITS                ; 0x305d 9a +st3 -> IMPORT#1:440 EMITTED
        DB 08bh, 0c7h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3062
FN306d:
        DB 08ch, 0d0h, 090h                            ; 0x306d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x3070
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x307a 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x307f
        DB 057h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 00eh, 026h, 02bh, 047h, 002h, 089h ; 0x3080
        DB 046h, 0fch, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00eh, 026h, 02bh, 007h, 089h ; 0x3090
        DB 046h, 0fah, 0ffh, 076h, 006h                ; 0x30a0
        CALL    FAR PTR CREATECOMPATIBLEDC                ; 0x30a5 9a +st3 -> IMPORT#1:52 EMITTED
        DB 08bh, 0f0h, 00bh, 0f6h, 074h, 06ch          ; 0x30aa
        DB 056h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 002h, 0f7h, 0d8h, 050h, 0c4h, 05eh, 00eh, 026h, 08bh ; 0x30b0
        DB 007h, 0f7h, 0d8h, 050h, 066h, 06ah, 000h    ; 0x30c0
        CALL    FAR PTR SETVIEWPORTORGEX                ; 0x30c7 9a +st3 -> IMPORT#1:480 EMITTED
        DB 056h, 0ffh, 076h, 00ch                      ; 0x30cc
        DB 06ah, 000h                                  ; 0x30d0
        CALL    FAR PTR SELECTPALETTE                ; 0x30d2 9a +st3 -> IMPORT#3:282 EMITTED
        DB 056h                                        ; 0x30d7
        CALL    FAR PTR REALIZEPALETTE                ; 0x30d8 9a +st3 -> IMPORT#3:283 EMITTED
        DB 0ffh, 076h, 014h                            ; 0x30dd
        DB 0ffh, 076h, 012h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 0fah, 0ffh, 076h, 0fch, 056h ; 0x30e0
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 008h, 0ffh, 083h, 0c4h, 010h, 08bh, 0f8h, 00bh, 0ffh, 074h, 016h ; 0x30f0; e8 -> 0x2fff intra-cell
        DB 057h, 066h, 0ffh, 076h, 01ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h ; 0x3100
        CALL    FAR PTR GETBITMAPBITS                ; 0x310b 9a +st3 -> IMPORT#1:74 EMITTED
        DB 057h                                        ; 0x3110
        CALL    FAR PTR DELETEOBJECT                ; 0x3111 9a +st3 -> IMPORT#1:69 EMITTED
        DB 056h                                        ; 0x3116
        CALL    FAR PTR DELETEOBJECT                ; 0x3117 9a +st3 -> IMPORT#1:69 EMITTED
        DB 05fh, 05eh, 08dh, 066h                      ; 0x311c
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x3120
FN3125:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x3125
        DB 00ah, 001h                                  ; 0x3130
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3132 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 008h, 026h, 0c4h, 01fh, 026h, 08bh ; 0x3137
        DB 047h, 006h, 040h, 08bh, 0f0h, 081h, 0feh, 000h, 001h, 07eh, 003h, 0beh, 000h, 001h, 0c7h, 046h ; 0x3140
        DB 0fch, 000h, 000h, 0ebh, 010h, 08dh, 09eh, 0f4h, 0feh, 003h, 05eh, 0fch, 08ah, 046h, 0fch, 036h ; 0x3150
        DB 088h, 007h, 0ffh, 046h, 0fch, 039h, 076h, 0fch, 07ch, 0ebh, 033h, 0c0h, 089h, 046h, 0f6h, 089h ; 0x3160
        DB 046h, 0f4h, 0c7h, 046h, 0f8h, 001h, 000h, 089h, 076h, 0fah, 066h, 00fh, 0bfh, 0c6h, 066h, 050h ; 0x3170
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh, 086h, 0f4h, 0feh, 050h, 016h, 08dh, 046h, 0f4h ; 0x3180
        DB 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0cch ; 0x3190; e8 -> 0x306d intra-cell
        DB 0feh, 083h, 0c4h, 018h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x31a0
FN31ac:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x31ac
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 016h, 000h ; 0x31b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x31b9 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h                                  ; 0x31be
        DB 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 00eh, 026h, 02bh, 047h, 002h, 089h, 046h ; 0x31c0
        DB 0f0h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00eh, 026h, 02bh, 007h, 089h, 046h ; 0x31d0
        DB 0eeh, 066h, 083h, 07eh, 01eh, 000h, 074h, 010h, 0c4h, 05eh, 01eh, 066h, 026h, 08bh, 007h, 0a8h ; 0x31e0
        DB 001h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0edh, 08bh, 046h, 0f0h ; 0x31f0
        DB 0c1h, 0e0h, 003h, 005h, 01fh, 000h, 0bbh, 020h, 000h, 099h, 0f7h, 0fbh, 0c1h, 0e0h, 002h, 089h ; 0x3200
        DB 046h, 0eah, 066h, 083h, 07eh, 01ah, 000h, 074h, 04ch, 016h, 08dh, 046h, 0f2h, 050h, 0ffh, 076h ; 0x3210
        DB 01ch, 0ffh, 076h, 01ah, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x3220
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x322a 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h                                        ; 0x322f
        DB 0c4h, 00ch, 080h, 07eh, 0edh, 000h, 075h, 02bh, 08bh, 046h, 0eah, 099h, 0c4h, 05eh, 00eh, 050h ; 0x3230
        DB 08bh, 046h, 0f2h, 026h, 02bh, 007h, 052h, 099h, 059h, 05bh ; 0x3240
        CALL    FAR PTR @Op1_395c$qnv                  ; 0x324a 9a +st3 -> (1,0x395c) EMITTED
        DB 003h                                        ; 0x324f
        DB 046h, 012h, 083h, 0d2h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e2h, 003h, 056h, 014h, 089h, 056h, 014h ; 0x3250; st5@0x3256 IMPORT#2:113 RAW/DEBT
        DB 089h, 046h, 012h, 0ebh, 013h, 08dh, 046h, 0f2h, 016h, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x3260
        DB 0b9h, 008h, 000h                            ; 0x3270
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x3273 9a +st3 -> (1,0x480f) EMITTED
        DB 08bh, 046h, 0f8h, 02bh, 046h, 0f4h, 089h, 046h ; 0x3278
        DB 0fch, 08bh, 046h, 0f6h, 02bh, 046h, 0f2h, 089h, 046h, 0fah, 0ffh, 076h, 006h ; 0x3280
        CALL    FAR PTR CREATECOMPATIBLEDC                ; 0x328d 9a +st3 -> IMPORT#1:52 EMITTED
        DB 08bh, 0f0h, 00bh, 0f6h, 00fh, 084h, 0edh, 000h, 083h, 07eh, 0fch, 000h, 00fh, 08eh ; 0x3292
        DB 0e5h, 000h, 083h, 07eh, 0fah, 000h, 00fh, 08eh, 0ddh, 000h, 080h, 07eh, 0edh, 000h, 074h, 015h ; 0x32a0
        DB 056h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 002h, 0f7h, 0d8h, 050h, 0c4h, 05eh, 00eh, 026h, 08bh ; 0x32b0
        DB 007h, 0f7h, 0d8h, 0ebh, 010h, 056h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 002h, 0f7h, 0d8h, 050h ; 0x32c0
        DB 08bh, 046h, 0f2h, 0f7h, 0d8h, 050h, 066h, 06ah, 000h ; 0x32d0
        CALL    FAR PTR SETVIEWPORTORGEX                ; 0x32d9 9a +st3 -> IMPORT#1:480 EMITTED
        DB 056h, 0ffh                                  ; 0x32de
        DB 076h, 00ch, 06ah, 000h                      ; 0x32e0
        CALL    FAR PTR SELECTPALETTE                ; 0x32e4 9a +st3 -> IMPORT#3:282 EMITTED
        DB 056h                                        ; 0x32e9
        CALL    FAR PTR REALIZEPALETTE                ; 0x32ea 9a +st3 -> IMPORT#3:283 EMITTED
        DB 080h                                        ; 0x32ef
        DB 07eh, 0edh, 000h, 074h, 033h, 0c4h, 05eh, 01eh, 026h, 083h, 07fh, 004h, 000h, 075h, 020h, 0ffh ; 0x32f0
        DB 076h, 0eah, 0ffh, 076h, 0eeh, 06ah, 001h, 06ah, 008h, 0ffh, 076h, 014h, 0ffh, 076h, 012h ; 0x3300
        CALL    FAR PTR CREATEBITMAP                ; 0x330f 9a +st3 -> IMPORT#1:48 EMITTED
        DB 0c4h, 05eh, 01eh, 026h, 089h, 047h, 004h, 08bh, 0f8h, 0ebh, 007h, 0c4h ; 0x3314
        DB 05eh, 01eh, 026h, 08bh, 07fh, 004h, 0ebh, 017h, 0ffh, 076h, 0eah, 0ffh, 076h, 0fah, 06ah, 001h ; 0x3320
        DB 06ah, 008h, 0ffh, 076h, 014h, 0ffh, 076h, 012h ; 0x3330
        CALL    FAR PTR CREATEBITMAP                ; 0x3338 9a +st3 -> IMPORT#1:48 EMITTED
        DB 08bh, 0f8h, 00bh                            ; 0x333d
        DB 0ffh, 074h, 03eh, 056h, 057h                ; 0x3340
        CALL    FAR PTR SELECTOBJECT                ; 0x3345 9a +st3 -> IMPORT#1:45 EMITTED
        DB 089h, 046h, 0e8h, 0ffh, 076h, 006h          ; 0x334a; e8 -> 0xaa4e cross-cell
        DB 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 056h, 0ffh, 076h, 0f4h ; 0x3350
        DB 0ffh, 076h, 0f2h, 066h, 0ffh, 076h, 016h    ; 0x3360
        CALL    FAR PTR BITBLT                ; 0x3367 9a +st3 -> IMPORT#1:34 EMITTED
        DB 056h, 0ffh, 076h, 0e8h                      ; 0x336c; e8 -> 0x330c intra-cell
        CALL    FAR PTR SELECTOBJECT                ; 0x3370 9a +st3 -> IMPORT#1:45 EMITTED
        DB 080h, 07eh, 0edh, 000h, 075h, 006h, 057h    ; 0x3375
        CALL    FAR PTR DELETEOBJECT                ; 0x337c 9a +st3 -> IMPORT#1:69 EMITTED
        DB 056h                                        ; 0x3381
        CALL    FAR PTR DELETEOBJECT                ; 0x3382 9a +st3 -> IMPORT#1:69 EMITTED
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3387

; DEBT rows:
;   0x3256 st5 -> IMPORT#2:113

SEG20C  ENDS
        END
