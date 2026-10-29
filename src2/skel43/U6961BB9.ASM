; U6961BB9.ASM - UNLOCK.EXE ord-20 cell [0x1696,0x1bb9) (1315 B of 16267; seg 20 gid 0x1098, window_manager (pump/clock)).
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
; zone md5 d24bf0dbbab0270689b54789a54644f9 fixups 27 span 1315 B
; DEBT CLASSES: st3 -> (1,*) CRT x150, (11,*) x2, (22,*) x7, (32,*) x3, (36,*) x7, (37,*) x14, (38,*) x22, (4,*) x1, (IMP,*) x172 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op20_* set); IMP:x212 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x41 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 003-exe-w6): TASM /ml /t; SEG20C group in both EXE RSPs target-offset order (this chain slots after the SEG19C cells and before the shrunk S43PB2B pad (now SEG21C..SEG25C); DEF ordinal 20 by first appearance); WORD SEGDEF at the 0x1696 start; mints 3 (the EXT43 @Op20_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w6, org run 20261024-0900, lane ExeW6. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op36_0cc8$qnv:FAR
        EXTRN   CREATESOLIDBRUSH:FAR
        EXTRN   DELETEOBJECT:FAR
        EXTRN   FILLRECT:FAR
        EXTRN   GETSTOCKOBJECT:FAR
        EXTRN   INVERTRECT:FAR

        PUBLIC  @Op20_1696$qnv
        PUBLIC  @Op20_16d0$qnv
        PUBLIC  @Op20_170a$qnv
        PUBLIC  @Op20_1744$qnv
        PUBLIC  @Op20_1798$qnv
        PUBLIC  @Op20_17ad$qnv
        PUBLIC  @Op20_19ce$qnv
        PUBLIC  @Op20_1a01$qnv
        PUBLIC  @Op20_1a6e$qnv
        PUBLIC  @Op20_1aa1$qnv
        PUBLIC  @Op20_1ac5$qnv

SEG20C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG20C

FN1696:
@Op20_1696$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1696
        DB 033h, 0c0h                                  ; 0x16a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x16a2 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0ech ; 0x16a7; e8 -> 0x159d cross-cell
        DB 0feh, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 014h, 06ah, 001h, 06ah, 000h, 066h, 06ah, 000h, 0ffh ; 0x16b0
        DB 076h, 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h, 095h, 0fbh, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh ; 0x16c0; e8 -> 0x125e cross-cell
FN16d0:
@Op20_16d0$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x16d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x16dc 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0b2h, 0feh, 083h, 0c4h, 004h, 00ah, 0c0h ; 0x16e1; e8 -> 0x159d cross-cell
        DB 074h, 014h, 06ah, 001h, 06ah, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h, 06ah, 000h, 00eh ; 0x16f0
        DB 0e8h, 05bh, 0fbh, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh ; 0x1700; e8 -> 0x125e cross-cell
FN170a:
@Op20_170a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x170a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1710
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1716 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h                ; 0x171b
        DB 006h, 00eh, 0e8h, 078h, 0feh, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 014h, 06ah, 001h, 06ah, 001h ; 0x1720; e8 -> 0x159d cross-cell
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h, 06ah, 000h, 00eh, 0e8h, 021h, 0fbh, 083h, 0c4h, 00ch ; 0x1730; e8 -> 0x125e cross-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1740
FN1744:
@Op20_1744$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1744
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1750 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 03fh, 000h, 074h, 036h, 0c4h, 05eh ; 0x1755
        DB 006h, 026h, 083h, 03fh, 002h, 075h, 014h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 004h, 026h, 0ffh ; 0x1760
        DB 077h, 002h, 00eh, 0e8h, 05ah, 0fdh, 083h, 0c4h, 004h, 0ebh, 011h, 06ah, 000h, 06ah, 000h, 066h ; 0x1770; e8 -> 0x14d0 cross-cell
        DB 06ah, 000h, 066h, 06ah, 000h, 00eh, 0e8h, 0d5h, 0fah, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h ; 0x1780; e8 -> 0x125e cross-cell
        DB 0c7h, 007h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x1790
FN1798:
@Op20_1798$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1798
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x17a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x17a4 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x17a9
FN17ad:
@Op20_17ad$qnv:
        DB 08ch, 0d0h, 090h                            ; 0x17ad
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x17b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x17b9 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh                                  ; 0x17be
        DB 04dh, 0cbh                                  ; 0x17c0
FN17c2:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x17c2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x17cf 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 0c4h, 01eh, 08ch, 00dh, 026h, 083h, 07fh, 002h ; 0x17d4
        DB 000h, 074h, 052h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 002h, 089h, 046h, 0f6h, 0c4h, 05eh, 006h ; 0x17e0
        DB 026h, 08bh, 047h, 006h, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 089h, 046h, 0f8h ; 0x17f0
        DB 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h, 089h, 046h, 0fch, 00bh, 0f6h, 074h, 015h, 0c4h, 01eh ; 0x1800
        DB 08ch, 00dh, 026h, 0ffh, 077h, 002h, 016h, 08dh, 046h, 0f6h, 050h, 056h ; 0x1810
        CALL    FAR PTR FILLRECT                ; 0x181c 9a +st3 -> IMPORT#3:81 EMITTED
        DB 0ebh, 012h, 0c4h, 01eh, 08ch, 00dh, 026h, 0ffh, 077h, 002h, 016h, 08dh, 046h, 0f6h, 050h ; 0x1821
        CALL    FAR PTR INVERTRECT                ; 0x1830 9a +st3 -> IMPORT#3:82 EMITTED
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1835
FN183d:
        DB 08ch, 0d0h, 090h                            ; 0x183d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h ; 0x1840
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x184a 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x184f
        DB 057h, 08bh, 07eh, 00ah, 08bh, 076h, 00ch, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 006h, 0c4h, 05eh ; 0x1850
        DB 006h, 026h, 03bh, 047h, 002h, 00fh, 08eh, 05ch, 001h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h ; 0x1860
        DB 0c4h, 05eh, 006h, 026h, 03bh, 007h, 00fh, 08eh, 04bh, 001h, 0c4h, 05eh, 006h, 026h, 08bh, 047h ; 0x1870
        DB 002h, 089h, 046h, 0f0h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 006h, 089h, 046h, 0f4h, 0c4h, 05eh ; 0x1880
        DB 006h, 026h, 08bh, 007h, 089h, 046h, 0eeh, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h, 089h, 046h ; 0x1890
        DB 0f2h, 08bh, 046h, 0f0h, 003h, 0c6h, 089h, 046h, 0f4h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 006h ; 0x18a0
        DB 03bh, 046h, 0f4h, 07dh, 00ah, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 006h, 089h, 046h, 0f4h, 057h ; 0x18b0
        DB 016h, 08dh, 046h, 0eeh, 050h, 00eh, 0e8h, 0f9h, 0feh, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h ; 0x18c0; e8 -> 0x17c2 intra-cell
        DB 08bh, 047h, 002h, 089h, 046h, 0f0h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 006h, 089h, 046h, 0f4h ; 0x18d0
        DB 0c4h, 05eh, 006h, 026h, 08bh, 007h, 089h, 046h, 0eeh, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h ; 0x18e0
        DB 089h, 046h, 0f2h, 08bh, 046h, 0f4h, 02bh, 0c6h, 089h, 046h, 0f0h, 0c4h, 05eh, 006h, 026h, 08bh ; 0x18f0
        DB 047h, 002h, 03bh, 046h, 0f0h, 07eh, 00ah, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 002h, 089h, 046h ; 0x1900
        DB 0f0h, 057h, 016h, 08dh, 046h, 0eeh, 050h, 00eh, 0e8h, 0a7h, 0feh, 083h, 0c4h, 006h, 08dh, 046h ; 0x1910; e8 -> 0x17c2 intra-cell
        DB 0f6h, 016h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0b9h, 008h, 000h ; 0x1920
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x192c 9a +st3 -> (1,0x480f) EMITTED
        DB 06ah, 000h, 056h, 016h, 08dh, 046h, 0f6h, 050h ; 0x1931
        CALL    FAR PTR @Op36_0cc8$qnv                 ; 0x1939 9a +st3 -> (36,0x0cc8) EMITTED
        DB 083h, 0c4h                                  ; 0x193e
        DB 008h, 08bh, 046h, 0f8h, 089h, 046h, 0f0h, 08bh, 046h, 0fch, 089h, 046h, 0f4h, 08bh, 046h, 0f6h ; 0x1940
        DB 089h, 046h, 0eeh, 08bh, 046h, 0fah, 089h, 046h, 0f2h, 08bh, 046h, 0eeh, 003h, 0c6h, 089h, 046h ; 0x1950
        DB 0f2h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 004h, 03bh, 046h, 0f2h, 07dh, 00ah, 0c4h, 05eh, 006h ; 0x1960
        DB 026h, 08bh, 047h, 004h, 089h, 046h, 0f2h, 057h, 016h, 08dh, 046h, 0eeh, 050h, 00eh, 0e8h, 041h ; 0x1970; e8 -> 0x17c2 intra-cell
        DB 0feh, 083h, 0c4h, 006h, 08bh, 046h, 0f8h, 089h, 046h, 0f0h, 08bh, 046h, 0fch, 089h, 046h, 0f4h ; 0x1980
        DB 08bh, 046h, 0f6h, 089h, 046h, 0eeh, 08bh, 046h, 0fah, 089h, 046h, 0f2h, 08bh, 046h, 0f2h, 02bh ; 0x1990
        DB 0c6h, 089h, 046h, 0eeh, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 03bh, 046h, 0eeh, 07eh, 009h, 0c4h ; 0x19a0
        DB 05eh, 006h, 026h, 08bh, 007h, 089h, 046h, 0eeh, 057h, 016h, 08dh, 046h, 0eeh, 050h, 00eh, 0e8h ; 0x19b0; e8 -> 0x17c2 intra-cell
        DB 000h, 0feh, 083h, 0c4h, 006h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x19c0
FN19ce:
@Op20_19ce$qnv:                          ; = FN19CE (the SEG20C wiring public)
        DB 08ch, 0d0h                                  ; 0x19ce
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x19d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x19db 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h                                  ; 0x19e0
        CALL    FAR PTR GETSTOCKOBJECT                ; 0x19e2 9a +st3 -> IMPORT#1:87 EMITTED
        DB 089h, 046h, 0fch, 0ffh, 076h, 0fch, 0ffh, 076h, 008h ; 0x19e7
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0cbh, 0fdh, 083h, 0c4h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x19f0; e8 -> 0x17c2 intra-cell
        DB 0cbh                                        ; 0x1a00
FN1a01:
@Op20_1a01$qnv:                          ; = FN1A01 (the SEG20C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1a01
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1a0d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 00ah, 026h, 08bh, 007h, 0c1h, 0e8h, 008h, 0b4h, 000h, 0c4h, 05eh ; 0x1a12; e8 -> 0x-31db cross-cell
        DB 00ah, 026h, 08bh, 057h, 002h, 0c1h, 0eah, 008h, 0c1h, 0e2h, 008h, 00bh, 0c2h, 066h, 00fh, 0b7h ; 0x1a20
        DB 0c0h, 0c4h, 05eh, 00ah, 026h, 08bh, 057h, 004h, 0c1h, 0eah, 008h, 066h, 00fh, 0b6h, 0d2h, 066h ; 0x1a30
        DB 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 066h, 00dh, 000h, 000h, 000h, 002h, 066h, 050h ; 0x1a40
        CALL    FAR PTR CREATESOLIDBRUSH                ; 0x1a4e 9a +st3 -> IMPORT#1:66 EMITTED
        DB 08bh, 0f0h, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 062h, 0fdh ; 0x1a53; e8 -> 0x17c2 intra-cell
        DB 083h, 0c4h, 006h, 056h                      ; 0x1a60
        CALL    FAR PTR DELETEOBJECT                ; 0x1a64 9a +st3 -> IMPORT#1:69 EMITTED
        DB 05eh, 01fh, 05dh, 04dh, 0cbh                ; 0x1a69
FN1a6e:
@Op20_1a6e$qnv:                          ; = FN1A6E (the SEG20C wiring public)
        DB 08ch, 0d0h                                  ; 0x1a6e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x1a70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1a7b 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 004h                                  ; 0x1a80
        CALL    FAR PTR GETSTOCKOBJECT                ; 0x1a82 9a +st3 -> IMPORT#1:87 EMITTED
        DB 089h, 046h, 0fch, 0ffh, 076h, 0fch, 0ffh, 076h, 008h ; 0x1a87
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 02bh, 0fdh, 083h, 0c4h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1a90; e8 -> 0x17c2 intra-cell
        DB 0cbh                                        ; 0x1aa0
FN1aa1:
@Op20_1aa1$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1aa1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1aad 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 004h, 0fdh, 083h, 0c4h ; 0x1ab2; e8 -> 0x17c2 intra-cell
        DB 006h, 01fh, 05dh, 04dh, 0cbh                ; 0x1ac0
FN1ac5:
@Op20_1ac5$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x1ac5
        DB 002h, 000h                                  ; 0x1ad0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1ad2 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 004h                                  ; 0x1ad7
        CALL    FAR PTR GETSTOCKOBJECT                ; 0x1ad9 9a +st3 -> IMPORT#1:87 EMITTED
        DB 089h, 046h                                  ; 0x1ade
        DB 0fch, 0ffh, 076h, 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 04ch ; 0x1ae0; e8 -> 0x183d intra-cell
        DB 0fdh, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1af0
FN1afb:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x1afb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1b00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b07 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 00ch                      ; 0x1b0c
        DB 026h, 08bh, 007h, 0c1h, 0e8h, 008h, 0b4h, 000h, 0c4h, 05eh, 00ch, 026h, 08bh, 057h, 002h, 0c1h ; 0x1b10; e8 -> 0x-30e1 cross-cell
        DB 0eah, 008h, 0c1h, 0e2h, 008h, 00bh, 0c2h, 066h, 00fh, 0b7h, 0c0h, 0c4h, 05eh, 00ch, 026h, 08bh ; 0x1b20
        DB 057h, 004h, 0c1h, 0eah, 008h, 066h, 00fh, 0b6h, 0d2h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h ; 0x1b30
        DB 066h, 00dh, 000h, 000h, 000h, 002h, 066h, 050h ; 0x1b40
        CALL    FAR PTR CREATESOLIDBRUSH                ; 0x1b48 9a +st3 -> IMPORT#1:66 EMITTED
        DB 08bh, 0f0h, 0ffh                            ; 0x1b4d
        DB 076h, 00ah, 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e0h, 0fch, 083h, 0c4h, 008h ; 0x1b50; e8 -> 0x183d intra-cell
        DB 056h                                        ; 0x1b60
        CALL    FAR PTR DELETEOBJECT                ; 0x1b61 9a +st3 -> IMPORT#1:69 EMITTED
        DB 05eh, 01fh, 05dh, 04dh, 0cbh                ; 0x1b66
FN1b6b:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x1b6b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1b70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b77 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ah, 06ah                      ; 0x1b7c
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0b2h, 0fch, 083h, 0c4h, 008h, 01fh, 05dh ; 0x1b80; e8 -> 0x183d intra-cell
        DB 04dh, 0cbh                                  ; 0x1b90
FN1b92:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1b92
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b9e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h, 012h, 0fch ; 0x1ba3; e8 -> 0x17c2 intra-cell
        DB 083h, 0c4h, 006h, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x1bb0

SEG20C  ENDS
        END
