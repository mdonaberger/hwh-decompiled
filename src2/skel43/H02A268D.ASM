; H02A268D.ASM - HH16.EXE ord-31 cell [0x202a,0x268d) (1635 B of 27522; seg 31 gid 0x10f0, relay band; the H-side chain, correspondence by chain index).
; ; RELAY-SIZE TWIN (re-measured this round, the exe_twin.py law + the
;         relay_scope.py exact alignment): len HH16 27,522 / UNLOCK 27,282
;         (delta +240); fn counts 211/211 EQUAL, span tables PER BINARY
;         (correspondence by chain index); fixup tables 611/595 records;
;         the size difference is a per-ord shift staircase of 17 localized
;         step events +1@0x00ad +11@0x02a5 +27@0x032e +29@0x048a
;         +20@0x26eb +1@0x26fe +11@0x28ac +2@0x291f +21@0x2994 +11@0x2e0e
;         +13@0x2e6e +1@0x3732 +12@0x377d +27@0x37c9 +13@0x382f +11@0x3870
;         +29@0x3a63; masked non-fixup twin delta 22140 B in [[20, 23],
;         [34, 71], [127, 128], [156, 211], [227, 285], [298, 361], [374,
;         427], [440, 519], [528, 569], [593, 629], [648, 716], [776,
;         811], [819, 822], [830, 839], [847, 850], [860, 861], [869,
;         878], [905, 911], [935, 936], [944, 950], [962, 963], [971,
;         981], [989, 994], [1012, 1020], [1061, 1064], [1080, 1084],
;         [1100, 1130], [1138, 1198], [1213, 1639], [1647, 1988], [2009,
;         2516], [2524, 4305], [4313, 5515], [5523, 7002], [7010, 7974],
;         [7984, 8032], [8040, 8086], [8094, 9186], [9194, 9394], [9411,
;         9413], [9422, 10433], [10441, 11118], [11127, 11495], [11504,
;         11555], [11563, 12170], [12178, 12187], [12197, 12334], [12344,
;         12656], [12666, 12803], [12813, 13475], [13485, 13612], [13621,
;         13622], [13632, 13671], [13679, 13869], [13878, 14017], [14025,
;         14250], [14258, 17700], [17708, 17823], [17831, 18245], [18253,
;         19754], [19762, 20190], [20198, 21414], [21424, 21540], [21548,
;         21654], [21666, 24435], [24443, 25484], [25492, 26345], [26362,
;         27278]] clusters.
; ord-31 SPEC NOTE (readout 001-exe-w10bc sec 2): the 17-step staircase (head +68 at 0x048a, mid +55, +24, tail +93, cum +240) - run1's +29 is a compiler-fragment (optimizer-isolate) difference, not padding (the REBUILD.md:182 precedent); IMP 93 H / 80 U rows ride the landed @OpIMP umbrellas. Only 5 fn starts are shared (206+206 per-side) - the heaviest mint load of the relay band.
; H bodies from HH16 bytes, U bodies from UNLOCK bytes (per-side cells, DB-verbatim from each binary's own iso window; EMITTED cross-segment rows carry that side's targets - the EXT43 union covers H u U).
; Segment census: fns 211/211 EQUAL count, span tables per binary (H fn 25,145 B + runs 2,377; U fn 25,093 B + runs 2,189; checksum-true both); fixups 611 H / 595 U; by-stype H st2 4 / st3 506 / st5 101; U st2 4 / st3 503 / st5 88. THE RELAY LAW (readout 003-relay-scope): same function set re-laid-out per binary; per-side cells + the per-binary length-equality gate.
; zone md5 e5709250c23e94a1a4e0e5572a455d0d fixups 26 span 1635 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x248, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x93 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x101 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); WORD SEGDEF at the 0x202a start; mints 10 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op1_4a6b$qnv:FAR
        EXTRN   @Op29_0cc1$qnv:FAR
        EXTRN   @Op35_18e5$qnv:FAR
        EXTRN   @Op38_0000$qnv:FAR
        EXTRN   @Op38_0393$qnv:FAR
        EXTRN   @Op38_0432$qnv:FAR
        EXTRN   @Op38_0470$qnv:FAR
        EXTRN   @Op5_0000$qnv:FAR
        EXTRN   @Op8_00d0$qnv:FAR
        EXTRN   @Op8_0105$qnv:FAR
        EXTRN   @Op8_0131$qnv:FAR

        PUBLIC  @Op31_202a$qnv
        PUBLIC  @Op31_2116$qnv
        PUBLIC  @Op31_2133$qnv
        PUBLIC  @Op31_2232$qnv
        PUBLIC  @Op31_2282$qnv
        PUBLIC  @Op31_237b$qnv
        PUBLIC  @Op31_24b9$qnv
        PUBLIC  @Op31_24fd$qnv
        PUBLIC  @Op31_25b7$qnv
        PUBLIC  @Op31_2657$qnv

SEG31C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN202a:
@Op31_202a$qnv:                          ; = FN202A (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x202a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 02ch, 000h    ; 0x2030
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2037 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 046h, 0fdh, 000h                      ; 0x203c
        DB 0c4h, 05eh, 006h, 026h, 083h, 03fh, 001h, 00fh, 084h, 0bdh, 000h, 0c4h, 05eh, 006h, 026h, 080h ; 0x2040
        DB 07fh, 002h, 001h, 00fh, 085h, 0abh, 000h, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0f8h, 0c4h ; 0x2050
        DB 05eh, 0f8h, 066h, 026h, 083h, 07fh, 040h, 000h, 075h, 00bh, 0c4h, 05eh, 0f8h, 066h, 026h, 083h ; 0x2060
        DB 07fh, 044h, 000h, 074h, 007h, 0c6h, 046h, 0fdh, 001h, 0e9h, 084h, 000h, 0c4h, 05eh, 0f8h, 026h ; 0x2070
        DB 08ah, 047h, 052h, 088h, 046h, 0f7h, 0c4h, 05eh, 0f8h, 026h, 0c6h, 047h, 052h, 001h, 016h, 08dh ; 0x2080
        DB 046h, 0d2h, 050h                            ; 0x2090
        CALL    FAR PTR @Op1_4a6b$qnv                  ; 0x2093 9a +st3 -> (1,0x4a6b) EMITTED
        DB 050h, 016h, 08dh, 046h, 0d2h, 050h          ; 0x2098
        CALL    FAR PTR @Op8_00d0$qnv                  ; 0x209e 9a +st3 -> (8,0x00d0) EMITTED
        DB 083h, 0c4h, 006h, 00ah, 0c0h, 075h, 00dh, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h ; 0x20a3
        DB 00eh, 0e8h, 0f5h, 0fbh, 083h, 0c4h, 004h, 016h, 08dh, 046h, 0d2h, 050h ; 0x20b0
        CALL    FAR PTR @Op8_0105$qnv                  ; 0x20bc 9a +st3 -> (8,0x0105) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x20c1
        CALL    FAR PTR @Op35_18e5$qnv                 ; 0x20c4 9a +st3 -> (35,0x18e5) EMITTED
        DB 0c4h, 05eh, 0f8h, 026h, 089h, 057h, 02ah    ; 0x20c9
        DB 026h, 089h, 047h, 028h, 0c4h, 05eh, 0f8h, 08ah, 046h, 0f7h, 026h, 088h, 047h, 052h, 016h, 08dh ; 0x20d0
        DB 046h, 0d2h, 050h                            ; 0x20e0
        CALL    FAR PTR @Op8_0131$qnv                  ; 0x20e3 9a +st3 -> (8,0x0131) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0f8h, 066h, 026h ; 0x20e8
        DB 083h, 07fh, 040h, 000h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0fdh ; 0x20f0
        DB 0ebh, 004h, 0c6h, 046h, 0fdh, 001h, 0ebh, 004h, 0c6h, 046h, 0fdh, 001h, 08ah, 046h, 0fdh, 08dh ; 0x2100
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x2110
FN2116:
@Op31_2116$qnv:                          ; = FN2116 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x2116
        DB 033h, 0c0h                                  ; 0x2120
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2122 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 004h, 002h, 01fh ; 0x2127
        DB 05dh, 04dh, 0cbh                            ; 0x2130
FN2133:
@Op31_2133$qnv:                          ; = FN2133 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 030h, 000h ; 0x2133
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2140 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 007h ; 0x2145
        DB 0c4h, 05eh, 00ah, 026h, 08ah, 047h, 003h, 0c4h, 05eh, 006h, 026h, 088h, 047h, 004h, 0c4h, 05eh ; 0x2150
        DB 00ah, 026h, 0c6h, 047h, 003h, 001h, 0c4h, 05eh, 00ah, 066h, 026h, 083h, 07fh, 008h, 000h, 00fh ; 0x2160
        DB 085h, 0a0h, 000h, 0c4h, 05eh, 00ah, 026h, 080h, 07fh, 002h, 001h, 00fh, 085h, 094h, 000h, 016h ; 0x2170
        DB 08dh, 046h, 0f6h, 050h, 090h, 00eh, 0e8h, 027h, 00ah, 083h, 0c4h, 004h, 016h, 08dh, 046h, 0ceh ; 0x2180
        DB 050h                                        ; 0x2190
        CALL    FAR PTR @Op1_4a6b$qnv                  ; 0x2191 9a +st3 -> (1,0x4a6b) EMITTED
        DB 050h, 016h, 08dh, 046h, 0ceh, 050h          ; 0x2196
        CALL    FAR PTR @Op8_00d0$qnv                  ; 0x219c 9a +st3 -> (8,0x00d0) EMITTED
        DB 083h, 0c4h, 006h, 00ah, 0c0h, 075h, 05eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh ; 0x21a1
        DB 046h, 0f6h, 050h, 090h, 00eh, 0e8h, 029h, 00ah, 083h, 0c4h, 008h, 06ah, 000h, 066h, 06ah, 000h ; 0x21b0
        DB 016h, 08dh, 046h, 0f2h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h, 075h, 0edh, 083h ; 0x21c0
        DB 0c4h, 00eh, 066h, 083h, 07eh, 0f2h, 000h, 074h, 013h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0ffh ; 0x21d0
        DB 076h, 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h, 06ch, 0ebh, 083h, 0c4h, 008h, 0ffh, 076h, 00ch, 0ffh ; 0x21e0
        DB 076h, 00ah, 00eh, 0e8h, 017h, 0efh, 083h, 0c4h, 004h, 016h, 08dh, 046h, 0ceh, 050h ; 0x21f0
        CALL    FAR PTR @Op8_0105$qnv                  ; 0x21fe 9a +st3 -> (8,0x0105) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0f6h, 050h, 090h, 00eh, 0e8h, 045h, 00bh ; 0x2203
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 00ah, 026h, 08bh, 057h, 00ah, 026h, 08bh, 047h, 008h, 08dh, 066h ; 0x2210
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x2220
        DB 04dh, 0cbh                                  ; 0x2230
FN2232:
@Op31_2232$qnv:                          ; = FN2232 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x2232
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x223f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 066h ; 0x2244
        DB 083h, 07eh, 0fah, 000h, 074h, 025h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 004h, 002h, 074h, 00eh ; 0x2250
        DB 0c4h, 05eh, 006h, 026h, 08ah, 047h, 004h, 0c4h, 05eh, 0fah, 026h, 088h, 047h, 003h, 0ffh, 076h ; 0x2260
        DB 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 07ch, 0f6h, 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x2270
        DB 04dh, 0cbh                                  ; 0x2280
FN2282:
@Op31_2282$qnv:                          ; = FN2282 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00eh, 000h ; 0x2282
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x228f 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h ; 0x2294
        DB 080h, 07fh, 002h, 002h, 075h, 03fh          ; 0x22a0
        CALL    FAR PTR @Op38_0000$qnv                 ; 0x22a6 9a +st3 -> (38,0x0000) EMITTED
        DB 089h, 056h, 0fch, 089h, 046h                ; 0x22ab
        DB 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 02ah, 016h, 08dh, 046h, 0f2h, 050h, 066h, 0ffh, 076h ; 0x22b0
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 086h, 01bh, 083h, 0c4h, 00ch, 016h ; 0x22c0
        DB 08dh, 046h, 0f2h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x22d0
        CALL    FAR PTR @Op38_0432$qnv                 ; 0x22da 9a +st3 -> (38,0x0432) EMITTED
        DB 083h                                        ; 0x22df
        DB 0c4h, 008h, 0e9h, 089h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 046h, 0f4h, 050h ; 0x22e0
        DB 00eh, 0e8h, 03fh, 0feh, 083h, 0c4h, 008h, 089h, 056h, 0f2h, 089h, 046h, 0f0h, 066h, 083h, 07eh ; 0x22f0; e8 -> 0x2133 intra-cell
        DB 0f0h, 000h, 074h, 05eh, 0c4h, 05eh, 0f0h, 066h, 026h, 083h, 03fh, 000h, 074h, 054h ; 0x2300
        CALL    FAR PTR @Op38_0000$qnv                 ; 0x230e 9a +st3 -> (38,0x0000) EMITTED
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 042h ; 0x2313
        DB 0c4h, 05eh, 0fah, 066h, 026h, 083h, 03fh, 000h, 074h, 038h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x2320
        DB 0ffh, 076h, 0f2h, 0ffh, 076h, 0f0h          ; 0x2330
        CALL    FAR PTR @Op38_0393$qnv                 ; 0x2336 9a +st3 -> (38,0x0393) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh                ; 0x233b
        DB 006h, 026h, 08bh, 047h, 014h, 003h, 046h, 00ah, 050h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 016h ; 0x2340
        DB 003h, 046h, 00ch, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x2350
        CALL    FAR PTR @Op38_0470$qnv                 ; 0x235a 9a +st3 -> (38,0x0470) EMITTED
        DB 083h                                        ; 0x235f
        DB 0c4h, 008h, 016h, 08dh, 046h, 0f4h, 050h, 00eh, 0e8h, 0c7h, 0feh, 083h, 0c4h, 004h, 08bh, 056h ; 0x2360; e8 -> 0x2232 intra-cell
        DB 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2370
FN237b:
@Op31_237b$qnv:                          ; = FN237B (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x237b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x2380
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2388 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op5_0000$qnv                  ; 0x238d 9a +st3 -> (5,0x0000) EMITTED
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 00ah, 000h, 00fh, 084h, 0b2h ; 0x2392
        DB 000h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 02ch, 066h, 03bh, 046h, 0fah, 00fh, 085h, 088h ; 0x23a0
        DB 000h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 007h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 030h ; 0x23b0
        DB 07dh, 00fh, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 007h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h ; 0x23c0
        DB 030h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h ; 0x23d0
        DB 034h, 07dh, 010h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h ; 0x23e0
        DB 089h, 047h, 034h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 006h, 066h, 026h ; 0x23f0
        DB 03bh, 047h, 03ch, 07eh, 010h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh, 006h ; 0x2400
        DB 066h, 026h, 089h, 047h, 03ch, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 008h, 0c4h, 05eh, 006h ; 0x2410
        DB 066h, 026h, 03bh, 047h, 038h, 07eh, 010h, 0c4h, 05eh, 00ah, 066h, 026h, 08bh, 047h, 008h, 0c4h ; 0x2420
        DB 05eh, 006h, 066h, 026h, 089h, 047h, 038h, 0ebh, 018h, 08bh, 046h, 006h, 005h, 030h, 000h, 0ffh ; 0x2430
        DB 076h, 008h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0b9h, 010h, 000h ; 0x2440
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x244c 9a +st3 -> (1,0x480f) EMITTED
        DB 0ebh, 053h, 0c4h, 05eh, 006h, 066h, 033h, 0c0h, 066h, 026h, 089h, 047h, 034h, 0c4h, 05eh ; 0x2451
        DB 006h, 066h, 026h, 089h, 047h, 030h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 02ch, 066h, 03bh ; 0x2460
        DB 046h, 0fah, 075h, 012h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 038h, 0c4h, 05eh, 006h, 066h ; 0x2470
        DB 026h, 03bh, 047h, 00ch, 07dh, 010h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00ch, 0c4h, 05eh ; 0x2480
        DB 006h, 066h, 026h, 089h, 047h, 038h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 010h, 0c4h, 05eh ; 0x2490
        DB 006h, 066h, 026h, 089h, 047h, 03ch, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h ; 0x24a0
        DB 047h, 02ch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x24b0
FN24b9:
@Op31_24b9$qnv:                          ; = FN24B9 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x24b9
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; 0x24c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x24c6 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 090h, 00eh                ; 0x24cb
        DB 0e8h, 05fh, 005h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah ; 0x24d0
        DB 000h, 074h, 013h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh ; 0x24e0
        DB 0e8h, 088h, 0feh, 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x24f0; e8 -> 0x237b intra-cell
FN24fd:
@Op31_24fd$qnv:                          ; = FN24FD (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x24fd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2500
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2509 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x250e 9a +st3 -> (29,0x0cc1) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 007h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h ; 0x2513
        DB 047h, 002h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 003h, 000h, 0c4h, 05eh, 006h, 066h, 026h ; 0x2520
        DB 0c7h, 047h, 004h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 008h, 000h ; 0x2530
        DB 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 00ch, 000h, 000h, 000h, 000h, 0c4h ; 0x2540
        DB 05eh, 006h, 066h, 026h, 0c7h, 047h, 010h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x2550
        DB 047h, 014h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 016h, 000h, 000h, 0c4h, 05eh, 006h ; 0x2560
        DB 026h, 0c7h, 047h, 018h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h, 000h, 0c4h ; 0x2570
        DB 05eh, 006h, 066h, 026h, 0c7h, 047h, 01ch, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h ; 0x2580
        DB 0c7h, 047h, 020h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 024h, 000h ; 0x2590
        DB 000h, 000h, 000h, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0cbh, 0fdh ; 0x25a0; e8 -> 0x237b intra-cell
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x25b0
FN25b7:
@Op31_25b7$qnv:                          ; = FN25B7 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x25b7
        DB 0d8h, 033h, 0c0h                            ; 0x25c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x25c3 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x25c8; e8 -> 0x24fd intra-cell
        DB 02bh, 0ffh, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 040h, 000h, 000h, 000h ; 0x25d0
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 050h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 04fh ; 0x25e0
        DB 053h, 004h, 0c4h, 05eh, 006h, 026h, 080h, 067h, 053h, 0feh, 0c4h, 05eh, 006h, 026h, 080h, 067h ; 0x25f0
        DB 053h, 0fdh, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 052h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 04fh ; 0x2600
        DB 053h, 008h, 0c4h, 05eh, 006h, 026h, 080h, 04fh, 053h, 010h, 0c4h, 05eh, 006h, 026h, 080h, 067h ; 0x2610
        DB 053h, 01fh, 026h, 080h, 04fh, 053h, 080h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 044h, 000h ; 0x2620
        DB 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 048h, 000h, 000h, 000h, 000h, 0c4h ; 0x2630
        DB 05eh, 006h, 066h, 026h, 0c7h, 047h, 04ch, 0ffh, 0ffh, 0ffh, 0ffh, 0c4h, 05eh, 006h, 026h, 0c6h ; 0x2640
        DB 047h, 002h, 001h, 01fh, 05dh, 04dh, 0cbh    ; 0x2650
FN2657:
@Op31_2657$qnv:                          ; = FN2657 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x2657
        DB 0d8h, 033h, 0c0h                            ; 0x2660
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2663 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x2668; e8 -> 0x24fd intra-cell
        DB 08bh, 0feh, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 040h, 000h, 000h, 000h ; 0x2670
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 002h, 002h, 01fh, 05dh, 04dh, 0cbh ; 0x2680

SEG31C  ENDS
        END
