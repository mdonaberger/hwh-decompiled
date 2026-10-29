; U1B1292C.ASM - UNLOCK.EXE ord-20 cell [0x21b1,0x292c) (1915 B of 16267; seg 20 gid 0x1098, window_manager (pump/clock)).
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
; zone md5 2628db1afd777f24652c7c17133e0c12 fixups 28 span 1915 B
; DEBT CLASSES: st3 -> (1,*) CRT x150, (11,*) x2, (22,*) x7, (32,*) x3, (36,*) x7, (37,*) x14, (38,*) x22, (4,*) x1, (IMP,*) x172 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op20_* set); IMP:x212 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x41 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 003-exe-w6): TASM /ml /t; SEG20C group in both EXE RSPs target-offset order (this chain slots after the SEG19C cells and before the shrunk S43PB2B pad (now SEG21C..SEG25C); DEF ordinal 20 by first appearance); BYTE SEGDEF at the 0x21b1 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w6, org run 20261024-0900, lane ExeW6. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_153a$qnv:FAR
        EXTRN   @Op1_156c$qnv:FAR
        EXTRN   @Op1_395c$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   CREATEFONTINDIRECT:FAR
        EXTRN   GETBITMAPBITS:FAR

        PUBLIC  @Op20_2302$qnv
        PUBLIC  @Op20_2358$qnv
        PUBLIC  @Op20_276d$qnv
SEG20C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG20C

FN21b1:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x21b1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x21bd 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh, 004h, 000h, 074h, 025h, 0c4h, 05eh, 006h, 026h ; 0x21c2
        DB 0ffh, 077h, 004h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x21d0
        CALL    FAR PTR GETBITMAPBITS                ; 0x21dd 9a +st3 -> IMPORT#1:74 EMITTED
        DB 00bh, 0c2h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh ; 0x21e2
        DB 0cbh, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh    ; 0x21f0
FN21f7:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x21f7
        DB 0d8h, 033h, 0c0h                            ; 0x2200
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2203 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 016h, 026h, 08bh, 047h, 006h, 0c4h ; 0x2208
        DB 05eh, 016h, 026h, 03bh, 047h, 002h, 00fh, 08eh, 0e4h, 000h, 0c4h, 05eh, 016h, 026h, 08bh, 047h ; 0x2210
        DB 004h, 0c4h, 05eh, 016h, 026h, 03bh, 007h, 00fh, 08eh, 0d3h, 000h, 080h, 07eh, 010h, 000h, 00fh ; 0x2220
        DB 084h, 08ch, 000h, 0c4h, 05eh, 006h, 026h, 083h, 03fh, 002h, 075h, 034h, 0ffh, 076h, 01ch, 0ffh ; 0x2230
        DB 076h, 01ah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 0ffh, 076h ; 0x2240
        DB 014h, 0ffh, 076h, 012h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h, 0c4h ; 0x2250
        DB 05eh, 006h, 026h, 0ffh, 077h, 002h, 090h, 00eh, 0e8h, 089h, 017h, 083h, 0c4h, 016h, 0ebh, 04dh ; 0x2260; e8 -> 0x39f4 cross-cell
        DB 0ffh, 076h, 020h, 0ffh, 076h, 01eh, 0ffh, 076h, 01ch, 0ffh, 076h, 01ah, 0c4h, 05eh, 006h, 026h ; 0x2270
        DB 083h, 03fh, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 066h, 06ah, 000h ; 0x2280
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 0c4h, 05eh, 006h, 026h ; 0x2290
        DB 0ffh, 077h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h, 0c4h, 05eh ; 0x22a0
        DB 006h, 026h, 0ffh, 077h, 002h, 090h, 00eh, 0e8h, 0bbh, 017h, 083h, 0c4h, 01eh, 0ebh, 03fh, 0ffh ; 0x22b0; e8 -> 0x3a75 cross-cell
        DB 076h, 020h, 0ffh, 076h, 01eh, 0ffh, 076h, 01ch, 0ffh, 076h, 01ah, 066h, 068h, 020h, 000h, 0cch ; 0x22c0
        DB 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 0c4h, 05eh, 006h ; 0x22d0
        DB 026h, 0ffh, 077h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h, 0c4h ; 0x22e0
        DB 05eh, 006h, 026h, 0ffh, 077h, 002h, 090h, 00eh, 0e8h, 0b1h, 00eh, 083h, 0c4h, 01ch, 01fh, 05dh ; 0x22f0; e8 -> 0x31ac cross-cell
        DB 04dh, 0cbh                                  ; 0x2300
FN2302:
@Op20_2302$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2302
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x230e 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0c4h, 05eh, 012h, 026h ; 0x2313
        DB 08bh, 047h, 004h, 0c4h, 05eh, 012h, 026h, 02bh, 007h, 050h, 0c4h, 05eh, 012h, 026h, 08bh, 047h ; 0x2320
        DB 006h, 0c4h, 05eh, 012h, 026h, 02bh, 047h, 002h, 050h, 08ah, 046h, 010h, 050h, 0ffh, 076h, 00eh ; 0x2330
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 007h ; 0x2340; e8 -> 0x2358 intra-cell
        DB 000h, 083h, 0c4h, 018h, 01fh, 05dh, 04dh, 0cbh ; 0x2350
FN2358:
@Op20_2358$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x2358
        DB 08eh, 0d8h, 0b8h, 010h, 000h                ; 0x2360
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2365 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 046h, 012h, 0c1h          ; 0x236a
        DB 0e0h, 003h, 005h, 01fh, 000h, 0bbh, 020h, 000h, 099h, 0f7h, 0fbh, 0c1h, 0e0h, 002h, 089h, 046h ; 0x2370
        DB 0fch, 0c4h, 05eh, 016h, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 016h, 026h, 02bh, 047h, 002h, 089h ; 0x2380
        DB 046h, 0fah, 0c4h, 05eh, 016h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 016h, 026h, 02bh, 007h, 089h ; 0x2390
        DB 046h, 0f8h, 066h, 00fh, 0bfh, 046h, 0fch, 066h, 00fh, 0bfh, 056h, 014h, 066h, 00fh, 0afh, 0c2h ; 0x23a0
        DB 066h, 03dh, 000h, 000h, 001h, 000h, 00fh, 08eh, 017h, 001h, 0c4h, 05eh, 006h, 026h, 083h, 03fh ; 0x23b0
        DB 002h, 00fh, 084h, 00ch, 001h, 08dh, 046h, 0f0h, 016h, 050h, 0ffh, 076h, 018h, 0ffh, 076h, 016h ; 0x23c0
        DB 0b9h, 008h, 000h                            ; 0x23d0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x23d3 9a +st3 -> (1,0x480f) EMITTED
        DB 066h, 00fh, 0bfh, 05eh, 0fch, 066h, 0b8h, 000h ; 0x23d8
        DB 000h, 001h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 08bh, 0f8h, 0c4h, 05eh, 016h, 026h, 08bh, 077h ; 0x23e0
        DB 004h, 066h, 00fh, 0bfh, 0c7h, 066h, 00fh, 0bfh, 056h, 0f8h, 066h, 00fh, 0afh, 0c2h, 066h, 00fh ; 0x23f0
        DB 0bfh, 05eh, 014h, 066h, 099h, 066h, 0f7h, 0fbh, 089h, 046h, 0eeh, 066h, 083h, 07eh, 01ah, 000h ; 0x2400
        DB 074h, 04fh, 0c4h, 05eh, 01ah, 026h, 08bh, 007h, 03bh, 046h, 0f0h, 07eh, 034h, 08bh, 046h, 0fch ; 0x2410
        DB 099h, 0c4h, 05eh, 01ah, 050h, 026h, 08bh, 007h, 02bh, 046h, 0f0h, 052h, 099h, 059h, 05bh ; 0x2420
        CALL    FAR PTR @Op1_395c$qnv                  ; 0x242f 9a +st3 -> (1,0x395c) EMITTED
        DB 003h, 046h, 00ah, 083h, 0d2h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e2h, 003h ; 0x2434; st5@0x243b IMPORT#2:113 RAW/DEBT
        DB 056h, 00ch, 089h, 056h, 00ch, 089h, 046h, 00ah, 0c4h, 05eh, 01ah, 026h, 08bh, 007h, 089h, 046h ; 0x2440
        DB 0f0h, 0c4h, 05eh, 01ah, 026h, 039h, 077h, 004h, 07dh, 007h, 0c4h, 05eh, 01ah, 026h, 08bh, 077h ; 0x2450
        DB 004h, 0ebh, 067h, 08bh, 046h, 0f0h, 003h, 046h, 0eeh, 089h, 046h, 0f4h, 039h, 076h, 0f4h, 07eh ; 0x2460
        DB 003h, 089h, 076h, 0f4h, 066h, 06ah, 000h, 0ffh, 076h, 01ch, 0ffh, 076h, 01ah, 016h, 08dh, 046h ; 0x2470
        DB 0f0h, 050h, 057h, 0ffh, 076h, 012h, 08ah, 046h, 010h, 050h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x2480
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 05ah, 0fdh, 083h, 0c4h, 01ch ; 0x2490; e8 -> 0x21f7 intra-cell
        DB 08bh, 046h, 0f4h, 089h, 046h, 0f0h, 08bh, 046h, 0fch, 099h, 050h, 08bh, 0c7h, 052h, 099h, 059h ; 0x24a0
        DB 05bh                                        ; 0x24b0
        CALL    FAR PTR @Op1_395c$qnv                  ; 0x24b1 9a +st3 -> (1,0x395c) EMITTED
        DB 003h, 046h, 00ah, 083h, 0d2h, 000h, 0b9h, 0ffh, 0ffh, 0d3h ; 0x24b6; st5@0x24bd IMPORT#2:113 RAW/DEBT
        DB 0e2h, 003h, 056h, 00ch, 089h, 056h, 00ch, 089h, 046h, 00ah, 039h, 076h, 0f0h, 07ch, 094h, 0ebh ; 0x24c0
        DB 02fh, 066h, 06ah, 000h, 0ffh, 076h, 01ch, 0ffh, 076h, 01ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h ; 0x24d0
        DB 0ffh, 076h, 014h, 0ffh, 076h, 012h, 08ah, 046h, 010h, 050h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x24e0
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0fah, 0fch, 083h, 0c4h, 01ch ; 0x24f0; e8 -> 0x21f7 intra-cell
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2500
FN2509:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x2509
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x2510
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2515 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 016h, 026h, 08bh, 047h          ; 0x251a
        DB 006h, 0c4h, 05eh, 016h, 026h, 03bh, 047h, 002h, 07eh, 059h, 0c4h, 05eh, 016h, 026h, 08bh, 047h ; 0x2520
        DB 004h, 0c4h, 05eh, 016h, 026h, 03bh, 007h, 07eh, 04ah, 066h, 06ah, 000h, 066h, 06ah, 000h, 0c4h ; 0x2530
        DB 05eh, 006h, 026h, 083h, 03fh, 000h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h ; 0x2540
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 018h, 0ffh ; 0x2550
        DB 076h, 016h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h ; 0x2560
        DB 026h, 0ffh, 077h, 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h, 090h, 00eh, 0e8h, 0f5h, 014h ; 0x2570; e8 -> 0x3a75 cross-cell
        DB 083h, 0c4h, 01eh, 01fh, 05dh, 04dh, 0cbh    ; 0x2580
FN2587:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x2587
        DB 0d8h, 033h, 0c0h                            ; 0x2590
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2593 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 010h, 026h, 08bh, 047h, 006h, 0c4h ; 0x2598
        DB 05eh, 010h, 026h, 03bh, 047h, 002h, 07eh, 048h, 0c4h, 05eh, 010h, 026h, 08bh, 047h, 004h, 0c4h ; 0x25a0
        DB 05eh, 010h, 026h, 03bh, 007h, 07eh, 039h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 068h, 066h ; 0x25b0
        DB 000h, 099h, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0c4h ; 0x25c0
        DB 05eh, 006h, 026h, 0ffh, 077h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h ; 0x25d0
        DB 006h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h, 090h, 00eh, 0e8h, 0bfh, 00bh, 083h, 0c4h, 01ch ; 0x25e0; e8 -> 0x31ac cross-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x25f0
FN25f4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x25f4
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2600 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x2605
        DB 077h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h, 0c4h, 05eh, 006h ; 0x2610
        DB 026h, 0ffh, 077h, 002h, 090h, 00eh, 0e8h, 067h, 00dh, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh ; 0x2620; e8 -> 0x3390 cross-cell
FN2630:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2630
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x263c 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 01eh, 068h, 0eah, 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x2641
        CALL    FAR PTR @Op1_153a$qnv                  ; 0x264c 9a +st3 -> (1,0x153a) EMITTED
        DB 083h, 0c4h, 008h, 00bh, 0c0h, 075h, 008h, 0b8h, 004h, 000h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x2651
        DB 01eh, 068h, 0f1h, 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x2660
        CALL    FAR PTR @Op1_153a$qnv                  ; 0x266a 9a +st3 -> (1,0x153a) EMITTED
        DB 083h                                        ; 0x266f
        DB 0c4h, 008h, 00bh, 0c0h, 075h, 002h, 0ebh, 016h, 01eh, 068h, 0f8h, 00dh, 0ffh, 076h, 008h, 0ffh ; 0x2670
        DB 076h, 006h                                  ; 0x2680
        CALL    FAR PTR @Op1_153a$qnv                  ; 0x2682 9a +st3 -> (1,0x153a) EMITTED
        DB 083h, 0c4h, 008h, 00bh, 0c0h, 075h, 008h, 0b8h, 003h ; 0x2687
        DB 000h, 05eh, 01fh, 05dh, 04dh, 0cbh, 01eh, 068h, 000h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x2690
        CALL    FAR PTR @Op1_153a$qnv                  ; 0x26a0 9a +st3 -> (1,0x153a) EMITTED
        DB 083h, 0c4h, 008h, 00bh, 0c0h, 075h, 008h, 0b8h, 015h, 000h, 05eh ; 0x26a5
        DB 01fh, 05dh, 04dh, 0cbh, 01eh, 068h, 00ah, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x26b0
        CALL    FAR PTR @Op1_153a$qnv                  ; 0x26be 9a +st3 -> (1,0x153a) EMITTED
        DB 083h, 0c4h, 008h, 00bh, 0c0h, 075h, 008h, 0b8h, 002h, 000h, 05eh, 01fh, 05dh ; 0x26c3
        DB 04dh, 0cbh, 01eh, 068h, 013h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x26d0
        CALL    FAR PTR @Op1_153a$qnv                  ; 0x26dc 9a +st3 -> (1,0x153a) EMITTED
        DB 083h, 0c4h, 008h, 00bh, 0c0h, 075h, 008h, 0b8h, 014h, 000h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x26e1
        DB 033h, 0f6h, 0ebh, 025h, 01eh, 08bh, 0c6h, 0c1h, 0e0h, 006h, 005h, 040h, 05bh, 050h, 0ffh, 076h ; 0x26f0
        DB 008h, 0ffh, 076h, 006h                      ; 0x2700
        CALL    FAR PTR @Op1_153a$qnv                  ; 0x2704 9a +st3 -> (1,0x153a) EMITTED
        DB 083h, 0c4h, 008h, 00bh, 0c0h, 075h, 008h    ; 0x2709
        DB 08dh, 044h, 019h, 05eh, 01fh, 05dh, 04dh, 0cbh, 046h, 03bh, 036h, 0a2h, 00dh, 07ch, 0d5h, 0b8h ; 0x2710
        DB 0ffh, 0ffh, 05eh, 01fh, 05dh, 04dh, 0cbh    ; 0x2720
FN2727:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x2727
        DB 0d8h, 033h, 0c0h                            ; 0x2730
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2733 9a +st3 -> (1,0x41cb) EMITTED
        DB 083h, 03eh, 0a2h, 00dh, 020h, 07dh, 027h, 0ffh ; 0x2738
        DB 076h, 008h, 0ffh, 076h, 006h, 0a1h, 0a2h, 00dh, 0c1h, 0e0h, 006h, 005h, 040h, 05bh, 01eh, 050h ; 0x2740
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x2750 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h, 0a1h, 0a2h, 00dh, 0ffh, 006h, 0a2h, 00dh, 005h ; 0x2755
        DB 019h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 01fh, 05dh, 04dh, 0cbh ; 0x2760
FN276d:
@Op20_276d$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x276d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2770
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2779 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0ffh                                  ; 0x277e
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0a7h, 0feh, 083h, 0c4h, 004h, 08bh, 0f0h, 083h, 0feh ; 0x2780; e8 -> 0x2630 intra-cell
        DB 0ffh, 075h, 00fh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 08ah, 0ffh, 083h, 0c4h, 004h ; 0x2790; e8 -> 0x2727 intra-cell
        DB 08bh, 0f0h, 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x27a0
FN27a9:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x27a9
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; 0x27b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x27b6 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 05eh, 006h, 00bh, 0dbh                ; 0x27bb
        DB 07dh, 00ah, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 019h, 00eh, 0ebh, 062h, 083h, 0fbh, 019h, 07dh ; 0x27c0
        DB 04fh, 08bh, 0c3h, 03dh, 004h, 000h, 074h, 028h, 07fh, 010h, 00bh, 0c0h, 074h, 018h, 03dh, 002h ; 0x27d0
        DB 000h, 074h, 031h, 03dh, 003h, 000h, 074h, 022h, 0ebh, 02ah, 03dh, 014h, 000h, 074h, 025h, 03dh ; 0x27e0
        DB 015h, 000h, 074h, 016h, 0ebh, 01eh, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 01ah, 00eh, 0ebh, 01eh ; 0x27f0
        DB 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 028h, 00eh, 0ebh, 014h, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah ; 0x2800
        DB 034h, 00eh, 0ebh, 00ah, 08ch, 05eh, 0fch, 0c7h, 046h, 0fah, 03ah, 00eh, 0ebh, 000h, 0ebh, 00eh ; 0x2810
        DB 08bh, 0c3h, 0c1h, 0e0h, 006h, 005h, 000h, 055h, 08ch, 05eh, 0fch, 089h, 046h, 0fah, 08bh, 056h ; 0x2820
        DB 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2830
FN283b:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x283b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 034h, 000h ; 0x2840
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2848 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh                            ; 0x284d
        DB 07eh, 00ah, 0c4h, 05eh, 006h, 026h, 08bh, 077h, 00eh, 083h, 0feh, 001h, 07dh, 005h, 0beh, 001h ; 0x2850
        DB 000h, 0ebh, 000h, 03bh, 07eh, 00ch, 07eh, 004h, 08bh, 0c7h, 0ebh, 003h, 08bh, 046h, 00ch, 089h ; 0x2860
        DB 046h, 0fch, 066h, 00fh, 0bfh, 0c6h, 066h, 00fh, 0bfh, 056h, 0fch, 066h, 00fh, 0afh, 0c2h, 066h ; 0x2870
        DB 0bbh, 048h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 08bh, 0f0h, 08bh, 0c6h, 0f7h, 0d8h ; 0x2880
        DB 089h, 046h, 0cah, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 010h, 089h, 046h, 0cch, 0c7h, 046h, 0ceh ; 0x2890
        DB 000h, 000h, 0c7h, 046h, 0d0h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0f6h, 047h, 018h, 001h, 074h ; 0x28a0
        DB 005h, 0b8h, 0bch, 002h, 0ebh, 003h, 0b8h, 090h, 001h, 089h, 046h, 0d2h, 0c4h, 05eh, 006h, 026h ; 0x28b0
        DB 0f6h, 047h, 018h, 004h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0d4h ; 0x28c0
        DB 0c4h, 05eh, 006h, 026h, 0f6h, 047h, 018h, 008h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h ; 0x28d0
        DB 0c0h, 088h, 046h, 0d5h, 0c6h, 046h, 0d6h, 000h, 0c6h, 046h, 0d7h, 000h, 0c6h, 046h, 0d8h, 000h ; 0x28e0
        DB 0c6h, 046h, 0d9h, 000h, 0c6h, 046h, 0dah, 000h, 0c6h, 046h, 0dbh, 000h, 0c4h, 05eh, 006h, 026h ; 0x28f0
        DB 0ffh, 077h, 00ch, 00eh, 0e8h, 0a2h, 0feh, 083h, 0c4h, 002h, 052h, 050h, 016h, 08dh, 046h, 0dch ; 0x2900; e8 -> 0x27a9 intra-cell
        DB 050h                                        ; 0x2910
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x2911 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0cah, 050h ; 0x2916
        CALL    FAR PTR CREATEFONTINDIRECT                ; 0x291e 9a +st3 -> IMPORT#1:57 EMITTED
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2923

; DEBT rows:
;   0x243b st5 -> IMPORT#2:113
;   0x24bd st5 -> IMPORT#2:113

SEG20C  ENDS
        END
