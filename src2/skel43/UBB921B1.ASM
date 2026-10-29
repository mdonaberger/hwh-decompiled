; UBB921B1.ASM - UNLOCK.EXE ord-20 cell [0x1bb9,0x21b1) (1528 B of 16267; seg 20 gid 0x1098, window_manager (pump/clock)).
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
; zone md5 d8576237ccde238b956a236f45dc2630 fixups 36 span 1528 B
; DEBT CLASSES: st3 -> (1,*) CRT x150, (11,*) x2, (22,*) x7, (32,*) x3, (36,*) x7, (37,*) x14, (38,*) x22, (4,*) x1, (IMP,*) x172 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op20_* set); IMP:x212 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x41 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 003-exe-w6): TASM /ml /t; SEG20C group in both EXE RSPs target-offset order (this chain slots after the SEG19C cells and before the shrunk S43PB2B pad (now SEG21C..SEG25C); DEF ordinal 20 by first appearance); BYTE SEGDEF at the 0x1bb9 start; mints 1 (the EXT43 @Op20_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w6, org run 20261024-0900, lane ExeW6. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_1b2c$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_054e$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   @Op38_0000$qnv:FAR
        EXTRN   @Op38_0106$qnv:FAR
        EXTRN   @Op38_078b$qnv:FAR
        EXTRN   BITBLT:FAR
        EXTRN   CREATEPOLYGONRGN:FAR
        EXTRN   CREATESOLIDBRUSH:FAR
        EXTRN   DELETEOBJECT:FAR
        EXTRN   FILLRGN:FAR
        EXTRN   FRAMERGN:FAR
        EXTRN   GETSTOCKOBJECT:FAR
        EXTRN   SCROLLDC:FAR
        EXTRN   STRETCHBLT:FAR

        PUBLIC  @Op20_1bb9$qnv
        PUBLIC  @Op20_1c62$qnv
        PUBLIC  @Op20_1cce$qnv
        PUBLIC  @Op20_1e01$qnv
        PUBLIC  @Op20_1eca$qnv
        PUBLIC  @Op20_1fa3$qnv
        PUBLIC  @Op20_1fdc$qnv
        PUBLIC  @Op20_202b$qnv

SEG20C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG20C

FN1bb9:
@Op20_1bb9$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1bb9
        DB 01eh, 08eh, 0d8h, 0b8h, 008h, 004h          ; 0x1bc0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1bc6 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0ffh, 076h, 008h                ; 0x1bcb
        DB 0ffh, 076h, 006h                            ; 0x1bd0
        CALL    FAR PTR @Op38_078b$qnv                 ; 0x1bd3 9a +st3 -> (38,0x078b) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 0f8h, 0c4h, 05eh, 00ah ; 0x1bd8
        DB 026h, 08bh, 007h, 0c1h, 0e8h, 008h, 0b4h, 000h, 0c4h, 05eh, 00ah, 026h, 08bh, 057h, 002h, 0c1h ; 0x1be0; e8 -> 0x-3011 cross-cell
        DB 0eah, 008h, 0c1h, 0e2h, 008h, 00bh, 0c2h, 066h, 00fh, 0b7h, 0c0h, 0c4h, 05eh, 00ah, 026h, 08bh ; 0x1bf0
        DB 057h, 004h, 0c1h, 0eah, 008h, 066h, 00fh, 0b6h, 0d2h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h ; 0x1c00
        DB 066h, 00dh, 000h, 000h, 000h, 002h, 066h, 050h ; 0x1c10
        CALL    FAR PTR CREATESOLIDBRUSH                ; 0x1c18 9a +st3 -> IMPORT#1:66 EMITTED
        DB 08bh, 0f0h, 00bh                            ; 0x1c1d
        DB 0ffh, 074h, 011h, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 002h, 057h, 056h ; 0x1c20
        CALL    FAR PTR FILLRGN                ; 0x1c2d 9a +st3 -> IMPORT#1:40 EMITTED
        DB 0ebh, 01fh, 068h, 004h, 002h, 016h, 08dh, 086h, 0f6h, 0fbh, 050h, 01eh, 056h, 068h ; 0x1c32
        DB 0ffh, 0ffh, 068h, 0ffh, 0ffh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1c40; st2@0x1c40 (20,0x0000) RAW/DEBT; st5@0x1c43 (20,0x1b92) RAW/DEBT
        CALL    FAR PTR @Op11_1b2c$qnv                 ; 0x1c4b 9a +st3 -> (11,0x1b2c) EMITTED
        DB 083h, 0c4h, 012h, 056h                      ; 0x1c50
        CALL    FAR PTR DELETEOBJECT                ; 0x1c54 9a +st3 -> IMPORT#1:69 EMITTED
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh    ; 0x1c59
        DB 04dh, 0cbh                                  ; 0x1c60
FN1c62:
@Op20_1c62$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x1c62
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1c6f 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1c74
        CALL    FAR PTR @Op38_078b$qnv                 ; 0x1c7f 9a +st3 -> (38,0x078b) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 0f8h, 06ah, 004h    ; 0x1c84
        CALL    FAR PTR GETSTOCKOBJECT                ; 0x1c8b 9a +st3 -> IMPORT#1:87 EMITTED
        DB 089h, 046h, 0fch, 00bh, 0ffh, 074h, 015h, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 002h, 057h ; 0x1c90
        DB 0ffh, 076h, 0fch, 056h, 056h                ; 0x1ca0
        CALL    FAR PTR FRAMERGN                ; 0x1ca5 9a +st3 -> IMPORT#1:41 EMITTED
        DB 0ebh, 019h, 056h, 0ffh, 076h, 0fch          ; 0x1caa
        DB 0c4h, 05eh, 006h, 026h, 08bh, 007h, 005h, 002h, 000h, 026h, 0ffh, 077h, 002h, 050h, 00eh, 0e8h ; 0x1cb0; e8 -> 0x183d cross-cell
        DB 07bh, 0fbh, 083h, 0c4h, 008h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1cc0
FN1cce:
@Op20_1cce$qnv:
        DB 08ch, 0d0h                                  ; 0x1cce
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x1cd0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1cdb 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 002h, 08bh, 05eh, 00ah, 0c1h, 0e3h, 002h, 08eh ; 0x1ce0
        DB 046h, 008h, 003h, 05eh, 006h, 026h, 03bh, 047h, 0feh, 075h, 018h, 08bh, 05eh, 00ah, 0c1h, 0e3h ; 0x1cf0
        DB 002h, 08eh, 046h, 008h, 003h, 05eh, 006h, 026h, 08bh, 047h, 0fch, 0c4h, 05eh, 006h, 026h, 03bh ; 0x1d00
        DB 007h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 089h, 046h, 0f2h, 08bh, 046h, 00ah ; 0x1d10
        DB 003h, 046h, 0f2h, 066h, 098h, 066h, 0c1h, 0e0h, 002h, 066h, 050h ; 0x1d20
        CALL    FAR PTR @Op22_054e$qnv                 ; 0x1d2b 9a +st3 -> (22,0x054e) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0f6h, 089h, 046h, 0f4h, 033h, 0ffh, 0ebh, 03dh, 08bh, 0c7h, 0c1h ; 0x1d30
        DB 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 08bh, 047h, 002h, 003h, 046h, 00ch, 08bh, 0d7h ; 0x1d40
        DB 0c1h, 0e2h, 002h, 0c4h, 05eh, 0f4h, 003h, 0dah, 026h, 089h, 007h, 08bh, 0c7h, 0c1h, 0e0h, 002h ; 0x1d50
        DB 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 08bh, 007h, 003h, 046h, 00eh, 08bh, 0d7h, 0c1h, 0e2h, 002h ; 0x1d60
        DB 0c4h, 05eh, 0f4h, 003h, 0dah, 026h, 089h, 047h, 002h, 047h, 03bh, 07eh, 00ah, 07ch, 0beh, 083h ; 0x1d70
        DB 07eh, 0f2h, 000h, 074h, 02ch, 08bh, 046h, 00ah, 0c1h, 0e0h, 002h, 0c4h, 05eh, 0f4h, 003h, 0d8h ; 0x1d80
        DB 006h, 0c4h, 076h, 0f4h, 026h, 08bh, 004h, 007h, 026h, 089h, 007h, 0c4h, 05eh, 0f4h, 026h, 08bh ; 0x1d90
        DB 047h, 002h, 08bh, 056h, 00ah, 0c1h, 0e2h, 002h, 0c4h, 05eh, 0f4h, 003h, 0dah, 026h, 089h, 047h ; 0x1da0
        DB 002h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h, 08bh, 046h, 00ah, 003h, 046h, 0f2h, 050h, 06ah, 001h ; 0x1db0
        CALL    FAR PTR CREATEPOLYGONRGN                ; 0x1dc0 9a +st3 -> IMPORT#1:63 EMITTED
        DB 089h, 046h, 0f8h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h ; 0x1dc5
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x1dce 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x1dd3
        CALL    FAR PTR @Op38_0000$qnv                 ; 0x1dd6 9a +st3 -> (38,0x0000) EMITTED
        DB 089h, 056h, 0fch, 089h, 046h                ; 0x1ddb
        DB 0fah, 0ffh, 076h, 0f8h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x1de0
        CALL    FAR PTR @Op38_0106$qnv                 ; 0x1dea 9a +st3 -> (38,0x0106) EMITTED
        DB 083h                                        ; 0x1def
        DB 0c4h, 006h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1df0
        DB 0cbh                                        ; 0x1e00
FN1e01:
@Op20_1e01$qnv:                          ; = FN1E01 (the SEG20C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 012h, 000h ; 0x1e01
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1e0e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh, 002h, 000h, 00fh, 084h, 0a4h, 000h, 066h ; 0x1e13
        DB 083h, 07eh, 012h, 000h, 074h, 010h, 0ffh, 076h, 014h, 0ffh, 076h, 012h ; 0x1e20
        CALL    FAR PTR @Op38_078b$qnv                 ; 0x1e2c 9a +st3 -> (38,0x078b) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 002h, 033h, 0c0h, 089h, 046h, 0ech, 0c4h, 05eh, 00ah, 026h, 08bh ; 0x1e31
        DB 047h, 002h, 089h, 046h, 0f6h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 006h, 089h, 046h, 0fah, 0c4h ; 0x1e40
        DB 05eh, 00ah, 026h, 08bh, 007h, 089h, 046h, 0f8h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 004h, 089h ; 0x1e50
        DB 046h, 0fch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h, 0ffh, 076h, 00eh, 0ffh, 076h, 010h, 016h ; 0x1e60
        DB 08dh, 046h, 0f6h, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 0ech, 066h, 083h, 07eh, 016h ; 0x1e70
        DB 000h, 074h, 007h, 08ch, 0d2h, 08dh, 046h, 0eeh, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 052h, 050h ; 0x1e80
        CALL    FAR PTR SCROLLDC                ; 0x1e90 9a +st3 -> IMPORT#3:221 EMITTED
        DB 066h, 083h, 07eh, 016h, 000h, 074h, 027h, 0c4h, 05eh, 016h, 08bh ; 0x1e95
        DB 046h, 0eeh, 026h, 089h, 047h, 002h, 0c4h, 05eh, 016h, 08bh, 046h, 0f2h, 026h, 089h, 047h, 006h ; 0x1ea0
        DB 0c4h, 05eh, 016h, 08bh, 046h, 0f0h, 026h, 089h, 007h, 0c4h, 05eh, 016h, 08bh, 046h, 0f4h, 026h ; 0x1eb0
        DB 089h, 047h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1ec0
FN1eca:
@Op20_1eca$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x1eca
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h    ; 0x1ed0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1ed7 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c4h, 05eh                      ; 0x1edc
        DB 00eh, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 00eh, 026h, 02bh, 047h, 002h, 089h, 046h, 0fch, 0c4h ; 0x1ee0
        DB 05eh, 00eh, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00eh, 026h, 02bh, 007h, 089h, 046h, 0fah, 0c4h ; 0x1ef0
        DB 05eh, 012h, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 012h, 026h, 02bh, 047h, 002h, 08bh, 0f0h, 0c4h ; 0x1f00
        DB 05eh, 012h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 012h, 026h, 02bh, 007h, 08bh, 0f8h, 03bh, 076h ; 0x1f10
        DB 0fch, 075h, 03ch, 03bh, 07eh, 0fah, 075h, 037h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 002h, 0c4h ; 0x1f20
        DB 05eh, 012h, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 012h, 026h, 0ffh, 037h, 056h, 057h, 0c4h, 05eh ; 0x1f30
        DB 006h, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 00eh, 026h ; 0x1f40
        DB 0ffh, 037h, 066h, 068h, 020h, 000h, 0cch, 000h ; 0x1f50
        CALL    FAR PTR BITBLT                ; 0x1f58 9a +st3 -> IMPORT#1:34 EMITTED
        DB 0ebh, 03bh, 0c4h                            ; 0x1f5d
        DB 05eh, 00ah, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 012h, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 012h ; 0x1f60
        DB 026h, 0ffh, 037h, 056h, 057h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 00eh, 026h ; 0x1f70
        DB 0ffh, 077h, 002h, 0c4h, 05eh, 00eh, 026h, 0ffh, 037h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 066h ; 0x1f80
        DB 068h, 020h, 000h, 0cch, 000h                ; 0x1f90
        CALL    FAR PTR STRETCHBLT                ; 0x1f95 9a +st3 -> IMPORT#1:35 EMITTED
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh          ; 0x1f9a
        DB 05dh, 04dh, 0cbh                            ; 0x1fa0
FN1fa3:
@Op20_1fa3$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1fa3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1fb0 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1fb5
        DB 006h, 090h, 00eh, 0e8h, 02eh, 006h, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 08bh ; 0x1fc0; e8 -> 0x25f4 cross-cell
        DB 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1fd0
FN1fdc:
@Op20_1fdc$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x1fdc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1fe0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1fe8 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch                            ; 0x1fed
        DB 0ffh, 076h, 00ah, 06ah, 000h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 00ah, 026h ; 0x1ff0
        DB 02bh, 047h, 002h, 0c1h, 0e0h, 003h, 005h, 01fh, 000h, 0bbh, 020h, 000h, 099h, 0f7h, 0fbh, 0c1h ; 0x2000
        DB 0e0h, 002h, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x2010
        DB 00eh, 0e8h, 0deh, 002h, 083h, 0c4h, 010h, 01fh, 05dh, 04dh, 0cbh ; 0x2020; e8 -> 0x2302 cross-cell
FN202b:
@Op20_202b$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x202b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x2030
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2037 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h                      ; 0x203c
        DB 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x2040
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x2049 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h                                  ; 0x204e
        DB 004h, 01fh, 05dh, 04dh, 0cbh                ; 0x2050
FN2055:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x2055
        DB 0c0h                                        ; 0x2060
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2061 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 007h, 000h, 000h, 000h ; 0x2066
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 004h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x2070
        DB 006h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 008h, 000h, 000h, 000h, 000h, 0c4h ; 0x2080
        DB 05eh, 006h, 066h, 026h, 0c7h, 047h, 00ch, 000h, 000h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x2090
FN209f:
        DB 08ch                                        ; 0x209f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x20a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x20ab 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh, 004h, 000h, 074h, 015h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x20b0
        DB 004h                                        ; 0x20c0
        CALL    FAR PTR DELETEOBJECT                ; 0x20c1 9a +st3 -> IMPORT#1:69 EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 004h, 000h, 000h, 01fh ; 0x20c6
        DB 05dh, 04dh, 0cbh                            ; 0x20d0
FN20d3:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x20d3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x20df 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh, 006h, 000h, 074h, 015h, 0c4h, 05eh ; 0x20e4
        DB 006h, 026h, 0ffh, 077h, 006h                ; 0x20f0
        CALL    FAR PTR DELETEOBJECT                ; 0x20f5 9a +st3 -> IMPORT#1:69 EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 047h          ; 0x20fa
        DB 006h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh    ; 0x2100
FN2107:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x2107
        DB 0d8h, 033h, 0c0h                            ; 0x2110
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2113 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h ; 0x2118
        DB 026h, 089h, 007h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 007h, 0a8h, 001h, 075h, 00dh, 0ffh, 076h ; 0x2120
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 067h, 0ffh, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h ; 0x2130; e8 -> 0x209f intra-cell
        DB 08bh, 007h, 0a8h, 002h, 075h, 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 083h, 0ffh ; 0x2140; e8 -> 0x20d3 intra-cell
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x2150
FN2157:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x2157
        DB 0d8h, 033h, 0c0h                            ; 0x2160
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2163 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x2168; e8 -> 0x209f intra-cell
        DB 02dh, 0ffh, 083h, 0c4h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 054h, 0ffh, 083h ; 0x2170; e8 -> 0x20d3 intra-cell
        DB 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh          ; 0x2180
FN2186:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x2186
        DB 033h, 0c0h                                  ; 0x2190
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2192 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 057h, 00ah, 026h, 08bh ; 0x2197
        DB 047h, 008h, 0c4h, 05eh, 006h, 026h, 003h, 047h, 00ch, 026h, 013h, 057h, 00eh, 01fh, 05dh, 04dh ; 0x21a0
        DB 0cbh                                        ; 0x21b0

; DEBT rows:
;   0x1c40 st2 -> (20,0x0000)
;   0x1c43 st5 -> (20,0x1b92)

SEG20C  ENDS
        END
