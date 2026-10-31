; U92C2FFF.ASM - UNLOCK.EXE ord-20 cell [0x292c,0x2fff) (1747 B of 16267; seg 20 gid 0x1098, window_manager (pump/clock)).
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
; zone md5 8c432de30081ffa255eac4923eea9743 fixups 35 span 1747 B
; DEBT CLASSES: st3 -> (1,*) CRT x150, (11,*) x2, (22,*) x7, (32,*) x3, (36,*) x7, (37,*) x14, (38,*) x22, (4,*) x1, (IMP,*) x172 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op20_* set); IMP:x212 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x41 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 003-exe-w6): TASM /ml /t; SEG20C group in both EXE RSPs target-offset order (this chain slots after the SEG19C cells and before the shrunk S43PB2B pad (now SEG21C..SEG25C); DEF ordinal 20 by first appearance); WORD SEGDEF at the 0x292c start; mints 2 (the EXT43 @Op20_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w6, org run 20261024-0900, lane ExeW6. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op37_1f11$qnv:FAR
        EXTRN   @Op4_06ff$qnv:FAR
        EXTRN   DELETEOBJECT:FAR
        EXTRN   GETDC:FAR
        EXTRN   GETTEXTEXTENT:FAR
        EXTRN   GETTEXTMETRICS:FAR
        EXTRN   REALIZEPALETTE:FAR
        EXTRN   RELEASEDC:FAR
        EXTRN   SELECTOBJECT:FAR
        EXTRN   SELECTPALETTE:FAR
        EXTRN   SETBKCOLOR:FAR
        EXTRN   SETBKMODE:FAR
        EXTRN   SETTEXTCOLOR:FAR
        EXTRN   TEXTOUT:FAR

        PUBLIC  @Op20_2b8f$qnv
        PUBLIC  @Op20_2d2b$qnv

SEG20C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG20C

FN292c:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x292c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x2930
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2939 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h                                  ; 0x293e
        DB 01eh, 08ch, 00dh, 026h, 083h, 07fh, 002h, 000h, 00fh, 084h, 0aeh, 000h, 0c4h, 05eh, 006h, 026h ; 0x2940
        DB 083h, 07fh, 00ch, 000h, 075h, 00eh, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 00eh, 00ch, 075h, 004h ; 0x2950
        DB 033h, 0f6h, 0ebh, 01fh, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 02dh, 0c4h, 01eh, 08ch, 00dh ; 0x2960
        DB 026h, 0ffh, 077h, 02bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0bdh, 0feh, 083h, 0c4h ; 0x2970; e8 -> 0x283b cross-cell
        DB 008h, 08bh, 0f0h, 00bh, 0f6h, 074h, 029h, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 002h, 056h ; 0x2980
        CALL    FAR PTR SELECTOBJECT                ; 0x2990 9a +st3 -> IMPORT#1:45 EMITTED
        DB 089h, 046h, 0fch, 0c4h, 01eh, 08ch, 00dh, 026h, 083h, 07fh, 01ch ; 0x2995
        DB 000h, 075h, 00bh, 0c4h, 01eh, 08ch, 00dh, 08bh, 046h, 0fch, 026h, 089h, 047h, 01ch, 0ebh, 02ah ; 0x29a0
        DB 0c4h, 01eh, 08ch, 00dh, 026h, 083h, 07fh, 01ch, 000h, 074h, 01fh, 0c4h, 01eh, 08ch, 00dh, 026h ; 0x29b0
        DB 0ffh, 077h, 002h, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 01ch ; 0x29c0
        CALL    FAR PTR SELECTOBJECT                ; 0x29cb 9a +st3 -> IMPORT#1:45 EMITTED
        DB 0c4h, 01eh, 08ch, 00dh, 026h, 0c7h, 047h, 01ch, 000h, 000h, 0c4h, 01eh, 08ch, 00dh, 026h, 083h ; 0x29d0
        DB 07fh, 01ah, 000h, 074h, 00dh, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 01ah ; 0x29e0
        CALL    FAR PTR DELETEOBJECT                ; 0x29ed 9a +st3 -> IMPORT#1:69 EMITTED
        DB 0c4h, 01eh, 08ch, 00dh, 026h, 089h, 077h, 01ah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x29f2
        DB 04dh, 0cbh                                  ; 0x2a00
FN2a02:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2a02
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2a0e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 00fh, 0ffh, 083h, 0c4h, 004h ; 0x2a13; e8 -> 0x292c intra-cell
        DB 0c4h, 01eh, 08ch, 00dh, 026h, 083h, 07fh, 002h, 000h, 00fh, 084h, 0f5h, 000h, 0c4h, 05eh, 006h ; 0x2a20
        DB 026h, 0f6h, 047h, 019h, 001h, 074h, 030h, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 002h, 06ah ; 0x2a30
        DB 002h                                        ; 0x2a40
        CALL    FAR PTR SETBKMODE                ; 0x2a41 9a +st3 -> IMPORT#1:2 EMITTED
        DB 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 002h, 066h, 06ah ; 0x2a46
        DB 000h                                        ; 0x2a50
        CALL    FAR PTR SETBKCOLOR                ; 0x2a51 9a +st3 -> IMPORT#1:1 EMITTED
        DB 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 002h, 066h, 068h ; 0x2a56
        DB 0ffh, 0ffh, 0ffh, 000h, 0e9h, 0b6h, 000h, 0c4h, 05eh, 006h, 026h, 0f6h, 047h, 018h, 010h, 074h ; 0x2a60
        DB 011h, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 002h, 06ah, 001h ; 0x2a70
        CALL    FAR PTR SETBKMODE                ; 0x2a7b 9a +st3 -> IMPORT#1:2 EMITTED
        DB 0ebh, 058h, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 002h, 06ah, 002h ; 0x2a80
        CALL    FAR PTR SETBKMODE                ; 0x2a8c 9a +st3 -> IMPORT#1:2 EMITTED
        DB 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 006h ; 0x2a91
        DB 0c1h, 0e8h, 008h, 0b4h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 008h, 0c1h, 0eah, 008h, 0c1h ; 0x2aa0; e8 -> 0x-2154 cross-cell
        DB 0e2h, 008h, 00bh, 0c2h, 066h, 00fh, 0b7h, 0c0h, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 00ah, 0c1h ; 0x2ab0
        DB 0eah, 008h, 066h, 00fh, 0b6h, 0d2h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 066h, 00dh, 000h ; 0x2ac0
        DB 000h, 000h, 002h, 066h, 050h                ; 0x2ad0
        CALL    FAR PTR SETBKCOLOR                ; 0x2ad5 9a +st3 -> IMPORT#1:1 EMITTED
        DB 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh          ; 0x2ada
        DB 077h, 002h, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 0c1h, 0e8h, 008h, 0b4h, 000h, 0c4h, 05eh, 006h ; 0x2ae0; e8 -> 0x-210c cross-cell
        DB 026h, 08bh, 057h, 002h, 0c1h, 0eah, 008h, 0c1h, 0e2h, 008h, 00bh, 0c2h, 066h, 00fh, 0b7h, 0c0h ; 0x2af0
        DB 0c4h, 05eh, 006h, 026h, 08bh, 057h, 004h, 0c1h, 0eah, 008h, 066h, 00fh, 0b6h, 0d2h, 066h, 0c1h ; 0x2b00
        DB 0e2h, 010h, 066h, 00bh, 0c2h, 066h, 00dh, 000h, 000h, 000h, 002h, 066h, 050h ; 0x2b10
        CALL    FAR PTR SETTEXTCOLOR                ; 0x2b1d 9a +st3 -> IMPORT#1:9 EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x2b22
FN2b26:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x2b26
        DB 033h, 0c0h                                  ; 0x2b30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2b32 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 01eh, 08ch, 00dh, 026h, 083h, 07fh, 002h, 000h ; 0x2b37
        DB 074h, 023h, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 002h, 066h, 06ah, 000h ; 0x2b40
        CALL    FAR PTR SETTEXTCOLOR                ; 0x2b4d 9a +st3 -> IMPORT#1:9 EMITTED
        DB 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 002h, 066h, 068h, 0ffh, 0ffh, 0ffh, 000h ; 0x2b52
        CALL    FAR PTR SETBKCOLOR                ; 0x2b60 9a +st3 -> IMPORT#1:1 EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x2b65
FN2b69:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x2b69
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x2b70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2b75 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 0ffh, 076h, 00ah          ; 0x2b7a
        DB 0ffh, 076h, 008h, 0ffh, 076h, 00ch          ; 0x2b80
        CALL    FAR PTR GETTEXTEXTENT                ; 0x2b86 9a +st3 -> IMPORT#1:91 EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x2b8b
FN2b8f:
@Op20_2b8f$qnv:                          ; = FN2B8F (the SEG20C wiring public)
        DB 08ch                                        ; 0x2b8f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 020h, 000h ; 0x2b90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2b9c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 01eh, 08ch, 00dh, 026h, 083h, 07fh, 002h, 000h, 00fh, 084h, 076h, 001h, 0ffh, 076h ; 0x2ba1
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 074h, 0fdh, 083h, 0c4h, 004h, 066h, 083h, 07eh, 00eh, 000h ; 0x2bb0; e8 -> 0x292c intra-cell
        DB 07eh, 021h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 01eh, 08ch, 00dh ; 0x2bc0
        DB 026h, 0ffh, 077h, 002h, 00eh, 0e8h, 091h, 0ffh, 083h, 0c4h, 00ah, 0c4h, 05eh, 012h, 026h, 089h ; 0x2bd0; e8 -> 0x2b69 intra-cell
        DB 007h, 0ebh, 008h, 0c4h, 05eh, 012h, 026h, 0c7h, 007h, 000h, 000h, 0c4h, 01eh, 08ch, 00dh, 026h ; 0x2be0
        DB 0ffh, 077h, 002h, 016h, 08dh, 046h, 0deh, 050h ; 0x2bf0
        CALL    FAR PTR GETTEXTMETRICS                ; 0x2bf8 9a +st3 -> IMPORT#1:93 EMITTED
        DB 0c4h, 05eh, 012h                            ; 0x2bfd
        DB 08bh, 046h, 0e0h, 026h, 089h, 047h, 002h, 0c4h, 05eh, 012h, 08bh, 046h, 0e2h, 026h, 089h, 047h ; 0x2c00
        DB 004h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 012h, 000h, 075h, 03ah, 0c4h, 05eh, 012h, 08bh, 046h ; 0x2c10
        DB 0e0h, 003h, 046h, 0e6h, 026h, 089h, 047h, 006h, 0c4h, 05eh, 012h, 066h, 026h, 00fh, 0bfh, 047h ; 0x2c20
        DB 006h, 066h, 06bh, 0c0h, 048h, 0c4h, 01eh, 08ch, 00dh, 066h, 026h, 00fh, 0bfh, 057h, 02dh, 066h ; 0x2c30
        DB 003h, 0c2h, 066h, 048h, 0c4h, 01eh, 08ch, 00dh, 066h, 026h, 00fh, 0bfh, 05fh, 02dh, 066h, 099h ; 0x2c40
        DB 066h, 0f7h, 0fbh, 0ebh, 034h, 066h, 00fh, 0bfh, 046h, 0e2h, 066h, 06bh, 0c0h, 048h, 0c4h, 01eh ; 0x2c50
        DB 08ch, 00dh, 066h, 026h, 00fh, 0bfh, 057h, 02dh, 066h, 003h, 0c2h, 066h, 048h, 0c4h, 01eh, 08ch ; 0x2c60
        DB 00dh, 066h, 026h, 00fh, 0bfh, 05fh, 02dh, 066h, 099h, 066h, 0f7h, 0fbh, 089h, 046h, 0e2h, 0c4h ; 0x2c70
        DB 05eh, 006h, 026h, 08bh, 047h, 012h, 02bh, 046h, 0e2h, 0c4h, 05eh, 012h, 026h, 089h, 047h, 006h ; 0x2c80
        DB 0c4h, 05eh, 012h, 066h, 026h, 00fh, 0bfh, 007h, 066h, 06bh, 0c0h, 048h, 0c4h, 01eh, 08ch, 00dh ; 0x2c90
        DB 066h, 026h, 00fh, 0bfh, 057h, 02bh, 066h, 003h, 0c2h, 066h, 048h, 0c4h, 01eh, 08ch, 00dh, 066h ; 0x2ca0
        DB 026h, 00fh, 0bfh, 05fh, 02bh, 066h, 099h, 066h, 0f7h, 0fbh, 0c4h, 05eh, 012h, 026h, 089h, 007h ; 0x2cb0
        DB 0c4h, 05eh, 012h, 066h, 026h, 00fh, 0bfh, 047h, 002h, 066h, 06bh, 0c0h, 048h, 0c4h, 01eh, 08ch ; 0x2cc0
        DB 00dh, 066h, 026h, 00fh, 0bfh, 057h, 02dh, 066h, 003h, 0c2h, 066h, 048h, 0c4h, 01eh, 08ch, 00dh ; 0x2cd0
        DB 066h, 026h, 00fh, 0bfh, 05fh, 02dh, 066h, 099h, 066h, 0f7h, 0fbh, 0c4h, 05eh, 012h, 026h, 089h ; 0x2ce0
        DB 047h, 002h, 0c4h, 05eh, 012h, 066h, 026h, 00fh, 0bfh, 047h, 004h, 066h, 06bh, 0c0h, 048h, 0c4h ; 0x2cf0
        DB 01eh, 08ch, 00dh, 066h, 026h, 00fh, 0bfh, 057h, 02dh, 066h, 003h, 0c2h, 066h, 048h, 0c4h, 01eh ; 0x2d00
        DB 08ch, 00dh, 066h, 026h, 00fh, 0bfh, 05fh, 02dh, 066h, 099h, 066h, 0f7h, 0fbh, 0c4h, 05eh, 012h ; 0x2d10
        DB 026h, 089h, 047h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2d20
FN2d2b:
@Op20_2d2b$qnv:                          ; = FN2D2B (the SEG20C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x2d2b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 020h, 000h ; 0x2d30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2d38 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh                            ; 0x2d3d
        DB 076h, 006h, 08bh, 07eh, 008h, 0c4h, 01eh, 08ch, 00dh, 026h, 083h, 07fh, 002h, 000h, 00fh, 084h ; 0x2d40
        DB 0d4h, 000h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 01eh, 08ch, 00dh, 066h, 026h, 00fh, 0bfh, 057h, 02bh ; 0x2d50
        DB 066h, 00fh, 0afh, 0c2h, 066h, 0bbh, 048h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 08bh ; 0x2d60
        DB 0f0h, 066h, 00fh, 0bfh, 0c7h, 0c4h, 01eh, 08ch, 00dh, 066h, 026h, 00fh, 0bfh, 057h, 02dh, 066h ; 0x2d70
        DB 00fh, 0afh, 0c2h, 066h, 0bbh, 048h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 08bh, 0f8h ; 0x2d80
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h, 068h, 0fch, 083h, 0c4h, 004h, 0c4h, 01eh, 08ch ; 0x2d90; e8 -> 0x2a02 intra-cell
        DB 00dh, 026h, 0ffh, 077h, 002h, 016h, 08dh, 046h, 0deh, 050h ; 0x2da0
        CALL    FAR PTR GETTEXTMETRICS                ; 0x2daa 9a +st3 -> IMPORT#1:93 EMITTED
        DB 080h                                        ; 0x2daf
        DB 03eh, 08ah, 00dh, 000h, 074h, 009h          ; 0x2db0
        CALL    FAR PTR @Op4_06ff$qnv                  ; 0x2db6 9a +st3 -> (4,0x06ff) EMITTED
        DB 00ah, 0c0h, 074h, 01dh, 0c4h                ; 0x2dbb
        DB 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 002h, 056h, 08bh, 0c7h, 02bh, 046h, 0e0h, 050h, 0ffh, 076h ; 0x2dc0
        DB 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 012h    ; 0x2dd0
        CALL    FAR PTR TEXTOUT                ; 0x2dd7 9a +st3 -> IMPORT#1:33 EMITTED
        DB 066h, 00fh, 0bfh, 046h                      ; 0x2ddc
        DB 012h, 066h, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h ; 0x2de0
        DB 002h, 00eh, 0e8h, 074h, 0fdh, 083h, 0c4h, 00ah, 003h, 0f0h, 00eh, 0e8h, 028h, 0fdh, 066h, 00fh ; 0x2df0; e8 -> 0x2b69 intra-cell; e8 -> 0x2b26 intra-cell
        DB 0bfh, 0c6h, 066h, 06bh, 0c0h, 048h, 0c4h, 01eh, 08ch, 00dh, 066h, 026h, 00fh, 0bfh, 057h, 02bh ; 0x2e00
        DB 066h, 003h, 0c2h, 066h, 048h, 0c4h, 01eh, 08ch, 00dh, 066h, 026h, 00fh, 0bfh, 05fh, 02bh, 066h ; 0x2e10
        DB 099h, 066h, 0f7h, 0fbh, 08bh, 0f0h, 08bh, 0c6h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x2e20
        DB 0cbh                                        ; 0x2e30
FN2e31:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x2e31
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2e3e 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 068h, 000h, 001h                ; 0x2e43
        CALL    FAR PTR @Op37_1f11$qnv                 ; 0x2e48 9a +st3 -> (37,0x1f11) EMITTED
        DB 083h, 0c4h, 002h                            ; 0x2e4d
        DB 08bh, 0f8h, 00bh, 0ffh, 074h, 03eh, 06ah, 000h ; 0x2e50
        CALL    FAR PTR GETDC                ; 0x2e58 9a +st3 -> IMPORT#3:66 EMITTED
        DB 08bh, 0f0h, 00bh                            ; 0x2e5d
        DB 0f6h, 074h, 031h, 056h, 057h, 06ah, 000h    ; 0x2e60
        CALL    FAR PTR SELECTPALETTE                ; 0x2e67 9a +st3 -> IMPORT#3:282 EMITTED
        DB 089h, 046h, 0fch, 056h                      ; 0x2e6c
        CALL    FAR PTR REALIZEPALETTE                ; 0x2e70 9a +st3 -> IMPORT#3:283 EMITTED
        DB 056h, 0ffh, 076h, 0fch, 06ah, 000h          ; 0x2e75
        CALL    FAR PTR SELECTPALETTE                ; 0x2e7b 9a +st3 -> IMPORT#3:282 EMITTED
        DB 056h                                        ; 0x2e80
        CALL    FAR PTR REALIZEPALETTE                ; 0x2e81 9a +st3 -> IMPORT#3:283 EMITTED
        DB 057h                                        ; 0x2e86
        CALL    FAR PTR DELETEOBJECT                ; 0x2e87 9a +st3 -> IMPORT#1:69 EMITTED
        DB 06ah, 000h, 056h                            ; 0x2e8c
        CALL    FAR PTR RELEASEDC                ; 0x2e8f 9a +st3 -> IMPORT#3:68 EMITTED
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2e94
FN2e9d:
        DB 08ch, 0d0h, 090h                            ; 0x2e9d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2ea0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2ea9 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 056h                                  ; 0x2eae
        DB 012h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 007h, 028h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h ; 0x2eb0
        DB 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00eh, 066h ; 0x2ec0
        DB 026h, 089h, 047h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 00ch, 001h, 000h, 0c4h, 05eh, 006h ; 0x2ed0
        DB 026h, 0c7h, 047h, 00eh, 008h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 010h, 000h, 000h ; 0x2ee0
        DB 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 014h, 000h, 000h, 000h, 000h, 0c4h, 05eh ; 0x2ef0
        DB 006h, 066h, 026h, 0c7h, 047h, 018h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h ; 0x2f00
        DB 047h, 01ch, 000h, 000h, 000h, 000h, 066h, 00fh, 0bfh, 0c2h, 0c4h, 05eh, 006h, 066h, 026h, 089h ; 0x2f10
        DB 047h, 020h, 066h, 00fh, 0bfh, 0c2h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 024h, 01fh, 05dh ; 0x2f20
        DB 04dh, 0cbh                                  ; 0x2f30
FN2f32:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h ; 0x2f32
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2f3f 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c4h, 05eh, 012h, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 006h ; 0x2f44
        DB 040h, 08bh, 0f8h, 057h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x2f50
        DB 076h, 006h, 00eh, 0e8h, 037h, 0ffh, 083h, 0c4h, 00eh, 0c6h, 046h, 0fdh, 000h, 033h, 0f6h, 0ebh ; 0x2f60; e8 -> 0x2e9d intra-cell
        DB 051h, 08dh, 046h, 0f4h, 016h, 050h, 0c4h, 05eh, 012h, 026h, 08bh, 007h, 08bh, 0d6h, 0c1h, 0e2h ; 0x2f70
        DB 003h, 003h, 0c2h, 005h, 00ah, 000h, 026h, 0ffh, 077h, 002h, 050h, 0b9h, 006h, 000h ; 0x2f80
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x2f8e 9a +st3 -> (1,0x480f) EMITTED
        DB 08bh, 046h, 0f4h, 0c1h, 0e8h, 008h, 088h, 046h, 0fch, 08bh, 046h, 0f6h, 0c1h ; 0x2f93; e8 -> 0x-485e cross-cell
        DB 0e8h, 008h, 088h, 046h, 0fbh, 08bh, 046h, 0f8h, 0c1h, 0e8h, 008h, 088h, 046h, 0fah, 08bh, 0c6h ; 0x2fa0; e8 -> 0x-4855 cross-cell; e8 -> 0x-484c cross-cell
        DB 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 047h ; 0x2fb0
        DB 028h, 046h, 03bh, 0f7h, 07ch, 0abh, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2fc0
FN2fcf:
        DB 08ch                                        ; 0x2fcf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2fd0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2fdb 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 014h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x2fe0
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 03ah, 0ffh, 083h, 0c4h, 010h, 01fh, 05dh, 04dh, 0cbh ; 0x2ff0; e8 -> 0x2f32 intra-cell

SEG20C  ENDS
        END
