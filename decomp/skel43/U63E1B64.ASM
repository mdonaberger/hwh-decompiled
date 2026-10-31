; U63E1B64.ASM - UNLOCK.EXE ord-21 cell [0x163e,0x1b64) (1318 B of 7537; seg 21 gid 0x10a0, census).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 7,537; fixup TABLES DIFFER (314/314 records, identical soffset sets; 2 far-call targets shifted per binary: H -> 0x5f30, 0x0d8b, U -> 0x5e40, 0x0d82); data differs at 436 B in 93 clusters of the per-binary DGROUP-immediate class (
;         [0x0108,0x010e) [0x013e,0x0144) [0x0153,0x0159) [0x0168,0x016e)
;         [0x018d,0x018f) [0x019d,0x019f) [0x01a7,0x01a9) [0x01b5,0x01b7)
;         [0x01e2,0x01e4) [0x01f4,0x01f6) [0x0238,0x0245) [0x02b6,0x02b8)
;         [0x02ee,0x02f0) [0x0308,0x030a) [0x0322,0x0324) [0x0343,0x0345)
;         [0x0353,0x0355) [0x0366,0x0368) [0x038b,0x039c) [0x0419,0x0427)
;         [0x0518,0x051a) [0x0541,0x0547) [0x0592,0x0594) [0x05bc,0x05be)
;         [0x0622,0x0624) [0x063e,0x0640) [0x06d1,0x06d7) [0x06f0,0x06fa)
;         [0x0745,0x075a) [0x0764,0x076e) [0x077b,0x0785) [0x0792,0x079c)
;         [0x07a9,0x07b4) [0x07d6,0x07e7) [0x0834,0x0836) [0x0f94,0x0fa2)
;         [0x0feb,0x0ff1) [0x100b,0x1011) [0x1020,0x1022) [0x1098,0x10a4)
;         [0x10ed,0x10ef) [0x113c,0x1141) [0x11a6,0x11ac) [0x11c0,0x11c2)
;         [0x11cc,0x11d6) [0x1219,0x122a) [0x1237,0x1239) [0x1254,0x125d)
;         [0x1266,0x126b) [0x1540,0x1545) [0x154d,0x1557) [0x1567,0x1569)
;         [0x1575,0x157d) [0x1588,0x158a) [0x1596,0x159e) [0x15c3,0x15cd)
;         [0x15f1,0x15fb) [0x1626,0x1630) [0x165b,0x1665) [0x1689,0x1693)
;         [0x16b7,0x16c1) [0x16e2,0x16ec) [0x170d,0x1717) [0x1761,0x1763)
;         [0x1770,0x177a) [0x179f,0x17a9) [0x17d0,0x17da) [0x1801,0x180b)
;         [0x182c,0x1836) [0x185b,0x1865) [0x188a,0x1894) [0x18cd,0x18d7)
;         [0x18fe,0x1908) [0x1932,0x193c) [0x1963,0x196d) [0x19a1,0x19ab)
;         [0x19d3,0x19dd) [0x1a05,0x1a0f) [0x1a37,0x1a41) [0x1a69,0x1a73)
;         [0x1aa1,0x1aab) [0x1ad8,0x1ae2) [0x1b12,0x1b1c) [0x1b4c,0x1b56)
;         [0x1b83,0x1b8d) [0x1bba,0x1bc4) [0x1c64,0x1c6e) [0x1c96,0x1ca0)
;         [0x1cc8,0x1cd2) [0x1cf5,0x1d06) [0x1d12,0x1d18) [0x1d23,0x1d25)
;         [0x1d44,0x1d4e)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 97 fns (1E-class) 6,633 B + 9 runs 904 B = 7,537 checksum-true (both binaries, identical span tables); 314 fixups by-tgt 1:102 10:4 11:3 16:2 17:4 18:71 19:4 20:10 21:33 23:4 25:5 26:2 29:10 31:3 33:2 36:7 37:1 38:6 4:5 40:3 5:1 IMP:32; by-stype st2 9 / st3 268 / st5 37; 191 far-call sites.; 32 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 d438ac890b0f3be0f834f41b623eeb0b fixups 32 span 1318 B
; DEBT CLASSES: st3 -> (1,*) CRT x102, (10,*) x3, (11,*) x3, (16,*) x2, (17,*) x4, (18,*) x3, (19,*) x4, (20,*) x10, (23,*) x4, (25,*) x5, (29,*) x10, (31,*) x3, (33,*) x2, (36,*) x7, (37,*) x1, (38,*) x6, (4,*) x5, (40,*) x3, (5,*) x1, (IMP,*) x2 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op21_* set); IMP:x32 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; 11 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x37 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w9): TASM /ml /t; SEG21C group in both EXE RSPs target-offset order (this chain slots exactly where the S43PB2E pad was - between the SEG20C cells and the SEG22C cells; ticket 001-exe-w9, the S43PB2E retirement - SEG21C was its only coverage; DEF ordinal 21 by first appearance); WORD SEGDEF at the 0x163e start; mints 7 (the EXT43 @Op21_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w9, org run 20261024-1400, lane ExeW9. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_1ac5$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op29_0cc1$qnv:FAR

        PUBLIC  @Op21_163e$qnv
        PUBLIC  @Op21_16cf$qnv
        PUBLIC  @Op21_1745$qnv
        PUBLIC  @Op21_1a1e$qnv
        PUBLIC  @Op21_1a82$qnv
        PUBLIC  @Op21_1ab9$qnv
        PUBLIC  @Op21_1b2a$qnv
        PUBLIC  @Op21_16a1$qnv
        PUBLIC  @Op21_1725$qnv
        PUBLIC  @Op21_1873$qnv
        PUBLIC  @Op21_18a2$qnv
        PUBLIC  @Op21_197b$qnv
        PUBLIC  @Op21_19ba$qnv

SEG21C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG21C

FN163e:
@Op21_163e$qnv:                          ; = FN163E (the SEG21C wiring public)
        DB 08ch, 0d0h                                  ; 0x163e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1640
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x164a 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah                                        ; 0x164f
        DB 046h, 00ah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch ; 0x1650
        DB 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 020h, 083h, 0c4h, 00ah, 01fh ; 0x1660
        DB 05dh, 04dh, 0cbh                            ; 0x1670
FN1673:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1673
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x167f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h ; 0x1684
        DB 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh ; 0x1690
        DB 0cbh                                        ; 0x16a0
FN16a1:
@Op21_16a1$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x16a1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x16ad 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh, 04ch ; 0x16b2
        DB 063h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 028h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x16c0
FN16cf:
@Op21_16cf$qnv:                          ; = FN16CF (the SEG21C wiring public)
        DB 08ch                                        ; 0x16cf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x16d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x16db 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h ; 0x16e0
        DB 0ffh, 05fh, 030h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x16f0
FN16fa:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x16fa
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1700
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1706 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 036h, 04eh, 063h, 0ffh                ; 0x170b
        DB 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 030h, 083h, 0c4h ; 0x1710
        DB 004h, 01fh, 05dh, 04dh, 0cbh                ; 0x1720
FN1725:
@Op21_1725$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x1725
        DB 0c0h                                        ; 0x1730
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1731 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h                            ; 0x1736
        DB 09ah, 0ffh, 0ffh, 000h, 000h           ; 0x1739 9a ff ff 00 00 - st3 -> (21,0x1745) PARKED RAW (TLINK same-seg far-call fold defeats EMITTED)
        DB 083h, 0c4h                                  ; 0x173e
        DB 002h, 01fh, 05dh, 04dh, 0cbh                ; 0x1740
FN1745:
@Op21_1745$qnv:                          ; = FN1745 (the SEG21C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x1745
        DB 0c0h                                        ; 0x1750
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1751 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 083h, 0feh, 0ffh, 075h, 00eh, 01eh ; 0x1756
        DB 068h, 07ah, 00eh                            ; 0x1760
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x1763 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 017h, 056h, 0ffh, 036h ; 0x1768
        DB 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x1770
        DB 034h, 083h, 0c4h, 006h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x1780
FN1789:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1789
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x1790
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1795 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 0ffh, 036h, 04eh          ; 0x179a
        DB 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 038h ; 0x17a0
        DB 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh    ; 0x17b0
FN17b7:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x17b7
        DB 0d8h, 033h, 0c0h                            ; 0x17c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x17c3 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h ; 0x17c8
        DB 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x17d0
        DB 03ch, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x17e0
FN17e8:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x17e8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x17f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x17f4 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh    ; 0x17f9
        DB 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x1800
        DB 05fh, 040h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x1810
FN1819:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1819
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x1820
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1825 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 036h, 04eh, 063h, 0ffh, 036h          ; 0x182a
        DB 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 044h, 083h, 0c4h, 004h ; 0x1830
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1840
FN1844:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1844
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1850 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 006h, 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch ; 0x1855
        DB 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 04ch, 083h, 0c4h, 008h, 01fh ; 0x1860
        DB 05dh, 04dh, 0cbh                            ; 0x1870
FN1873:
@Op21_1873$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1873
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x187f 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 006h, 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h ; 0x1884
        DB 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 050h, 083h, 0c4h, 008h, 01fh, 05dh ; 0x1890
        DB 04dh, 0cbh                                  ; 0x18a0
FN18a2:
@Op21_18a2$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x18a2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x18ae 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh ; 0x18b3
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 04eh, 063h, 0ffh ; 0x18c0
        DB 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 054h, 083h, 0c4h ; 0x18d0
        DB 014h, 01fh, 05dh, 04dh, 0cbh                ; 0x18e0
FN18e5:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x18e5
        DB 0c0h                                        ; 0x18f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x18f1 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 04eh, 063h ; 0x18f6
        DB 0ffh, 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 058h, 083h ; 0x1900
        DB 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh          ; 0x1910
FN1916:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1916
        DB 033h, 0c0h                                  ; 0x1920
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1922 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1927
        DB 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h ; 0x1930
        DB 0ffh, 05fh, 05ch, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x1940
FN194a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x194a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1950
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1956 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h                ; 0x195b
        DB 006h, 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh ; 0x1960
        DB 026h, 0ffh, 05fh, 07ch, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x1970
FN197b:
@Op21_197b$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x197b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1980
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1987 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 012h, 0ffh                      ; 0x198c
        DB 076h, 010h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh ; 0x1990
        DB 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x19a0
        DB 09fh, 080h, 000h, 083h, 0c4h, 012h, 01fh, 05dh, 04dh, 0cbh ; 0x19b0
FN19ba:
@Op21_19ba$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x19ba
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x19c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x19c6 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h                ; 0x19cb
        DB 006h, 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh ; 0x19d0
        DB 026h, 0ffh, 09fh, 084h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x19e0
FN19ec:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x19ec
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x19f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x19f8 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h                            ; 0x19fd
        DB 0ffh, 076h, 006h, 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h ; 0x1a00
        DB 0c4h, 01fh, 026h, 0ffh, 09fh, 088h, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x1a10
FN1a1e:
@Op21_1a1e$qnv:                          ; = FN1A1E (the SEG21C wiring public)
        DB 08ch, 0d0h                                  ; 0x1a1e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1a20
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1a2a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh                                        ; 0x1a2f
        DB 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh, 04ch ; 0x1a30
        DB 063h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 08ch, 000h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x1a40
FN1a50:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1a50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1a5c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h ; 0x1a61
        DB 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 090h, 000h, 083h, 0c4h, 008h, 01fh, 05dh ; 0x1a70
        DB 04dh, 0cbh                                  ; 0x1a80
FN1a82:
@Op21_1a82$qnv:                          ; = FN1A82 (the SEG21C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1a82
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1a8e 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x1a93 9a +st3 -> (29,0x0cc1) EMITTED
        DB 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 006h, 0ffh ; 0x1a98
        DB 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x1aa0
        DB 05fh, 060h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x1ab0
FN1ab9:
@Op21_1ab9$qnv:                          ; = FN1AB9 (the SEG21C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1ab9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x1ac0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1ac5 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x1aca 9a +st3 -> (29,0x0cc1) EMITTED
        DB 0ffh                                        ; 0x1acf
        DB 076h, 00ah, 066h, 0ffh, 076h, 006h, 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh ; 0x1ad0
        DB 04ch, 063h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 064h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x1ae0
FN1af0:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1af0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1afc 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x1b01 9a +st3 -> (29,0x0cc1) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 006h ; 0x1b06
        DB 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h ; 0x1b10
        DB 0ffh, 05fh, 068h, 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh ; 0x1b20
FN1b2a:
@Op21_1b2a$qnv:                          ; = FN1B2A (the SEG21C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x1b2a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1b30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1b36 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x1b3b 9a +st3 -> (29,0x0cc1) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 006h, 0ffh, 036h, 04eh, 063h, 0ffh, 036h ; 0x1b40
        DB 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 06ch, 083h, 0c4h, 00ch ; 0x1b50
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1b60

SEG21C  ENDS
        END
