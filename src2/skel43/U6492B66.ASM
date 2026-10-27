; U6492B66.ASM - UNLOCK.EXE ord-31 cell [0x2649,0x2b66) (1309 B of 27282; seg 31 gid 0x10f0, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 ecab5bcaa9effcd7dfa84d99a1870abd fixups 27 span 1309 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x245, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x80 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x88 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); BYTE SEGDEF at the 0x2649 start; mints 17 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op25_1473$qnv:FAR

        PUBLIC  @Op31_2649$qnv
        PUBLIC  @Op31_2673$qnv
        PUBLIC  @Op31_26a9$qnv
        PUBLIC  @Op31_26ec$qnv
        PUBLIC  @Op31_272f$qnv
        PUBLIC  @Op31_2772$qnv
        PUBLIC  @Op31_27ed$qnv
        PUBLIC  @Op31_2817$qnv
        PUBLIC  @Op31_2877$qnv
        PUBLIC  @Op31_2994$qnv
        PUBLIC  @Op31_29b7$qnv
        PUBLIC  @Op31_29da$qnv
        PUBLIC  @Op31_29fd$qnv
        PUBLIC  @Op31_2a48$qnv
        PUBLIC  @Op31_2a97$qnv
        PUBLIC  @Op31_2ae6$qnv
        PUBLIC  @Op31_2b35$qnv

SEG31C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN2649:
@Op31_2649$qnv:                          ; = FN2649 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x2649
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x2650
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2655 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x265a
        DB 00eh, 0e8h, 055h, 0feh, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 002h, 003h, 01fh ; 0x2660
        DB 05dh, 04dh, 0cbh                            ; 0x2670
FN2673:
@Op31_2673$qnv:                          ; = FN2673 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2673
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x267f 9a +st3 -> (1,0x41cb) EMITTED
        DB 033h, 0d2h, 0ebh, 017h, 08bh, 0c2h, 0c1h, 0e0h, 002h, 0c4h, 01eh, 032h ; 0x2684
        DB 07fh, 003h, 0d8h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 000h, 000h, 042h, 081h ; 0x2690
        DB 0fah, 07fh, 03eh, 07ch, 0e3h, 01fh, 05dh, 04dh, 0cbh ; 0x26a0
FN26a9:
@Op31_26a9$qnv:                          ; = FN26A9 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x26a9
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; 0x26b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x26b6 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 054h                                  ; 0x26bb
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x26bd 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h ; 0x26c2
        DB 074h, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 097h, 0feh, 083h, 0c4h, 004h, 08bh ; 0x26d0
        DB 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x26e0
FN26ec:
@Op31_26ec$qnv:                          ; = FN26EC (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x26ec
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x26f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x26f9 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 044h                                  ; 0x26fe
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x2700 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h ; 0x2705
        DB 07eh, 0fah, 000h, 074h, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0f4h, 0feh, 083h ; 0x2710
        DB 0c4h, 004h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2720
FN272f:
@Op31_272f$qnv:                          ; = FN272F (the SEG31C wiring public, relay mint law)
        DB 08ch                                        ; 0x272f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x2730
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x273c 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 046h                                  ; 0x2741
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x2743 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h ; 0x2748
        DB 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h ; 0x2750; e8 -> 0x2649 intra-cell
        DB 0e7h, 0feh, 083h, 0c4h, 004h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh ; 0x2760
        DB 04dh, 0cbh                                  ; 0x2770
FN2772:
@Op31_2772$qnv:                          ; = FN2772 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x2772
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x277f 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h ; 0x2784
        DB 08bh, 0c6h, 03dh, 001h, 000h, 074h, 00ch, 03dh, 002h, 000h, 074h, 013h, 03dh, 003h, 000h, 074h ; 0x2790
        DB 01ah, 0ebh, 024h, 00eh, 0e8h, 002h, 0ffh, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ebh, 018h, 00eh ; 0x27a0; e8 -> 0x26a9 intra-cell
        DB 0e8h, 039h, 0ffh, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ebh, 00ch, 00eh, 0e8h, 070h, 0ffh, 089h ; 0x27b0; e8 -> 0x26ec intra-cell; e8 -> 0x272f intra-cell
        DB 056h, 0fch, 089h, 046h, 0fah, 0ebh, 000h, 066h, 083h, 07eh, 0fah, 000h, 075h, 011h, 056h, 01eh ; 0x27c0
        DB 068h, 0f1h, 026h, 01eh, 068h, 0d5h, 026h    ; 0x27d0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x27d7 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 08bh                      ; 0x27dc
        DB 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x27e0
FN27ed:
@Op31_27ed$qnv:                          ; = FN27ED (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x27ed
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x27f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x27f9 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h                                  ; 0x27fe
        DB 07eh, 006h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x2800
        CALL    FAR PTR @Op1_40be$qnv                  ; 0x280b 9a +st3 -> (1,0x40be) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x2810
FN2817:
@Op31_2817$qnv:                          ; = FN2817 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x2817
        DB 0d8h, 0b8h, 004h, 000h                      ; 0x2820
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2824 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 083h, 0feh, 001h    ; 0x2829
        DB 07ch, 01eh, 081h, 0feh, 07fh, 03eh, 07fh, 018h, 08bh, 0c6h, 0c1h, 0e0h, 002h, 08bh, 016h, 034h ; 0x2830
        DB 07fh, 003h, 006h, 032h, 07fh, 005h, 0fch, 0ffh, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ebh, 019h ; 0x2840
        DB 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 056h, 01eh, 068h, 009h, 027h, 01eh, 068h, 0f7h ; 0x2850
        DB 026h                                        ; 0x2860
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x2861 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05eh ; 0x2866
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x2870
FN2877:
@Op31_2877$qnv:                          ; = FN2877 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x2877
        DB 0d8h, 0b8h, 00ah, 000h                      ; 0x2880
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2884 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 006h, 08bh, 07eh    ; 0x2889
        DB 008h, 056h, 00eh, 0e8h, 081h, 0ffh, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h ; 0x2890; e8 -> 0x2817 intra-cell
        DB 05eh, 0fah, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 00fh ; 0x28a0
        DB 085h, 08ah, 000h, 083h, 07eh, 00ah, 000h, 074h, 06dh, 0f7h, 0c7h, 002h, 000h, 074h, 02ch, 06ah ; 0x28b0
        DB 000h                                        ; 0x28c0
        CALL    FAR PTR @Op25_1473$qnv                 ; 0x28c1 9a +st3 -> (25,0x1473) EMITTED
        DB 083h, 0c4h, 002h, 056h, 00eh, 0e8h, 043h, 0f3h, 083h, 0c4h ; 0x28c6
        DB 002h, 00bh, 0c2h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0f5h, 06ah ; 0x28d0
        DB 001h                                        ; 0x28e0
        CALL    FAR PTR @Op25_1473$qnv                 ; 0x28e1 9a +st3 -> (25,0x1473) EMITTED
        DB 083h, 0c4h, 002h, 0ebh, 004h, 0c6h, 046h, 0f5h, 001h, 080h ; 0x28e6
        DB 07eh, 0f5h, 000h, 074h, 027h, 0ffh, 076h, 00ah, 00eh, 0e8h, 076h, 0feh, 083h, 0c4h, 002h, 08bh ; 0x28f0; e8 -> 0x2772 intra-cell
        DB 0deh, 0c1h, 0e3h, 002h, 08eh, 006h, 034h, 07fh, 003h, 01eh, 032h, 07fh, 026h, 089h, 057h, 0feh ; 0x2900
        DB 026h, 089h, 047h, 0fch, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0ebh, 008h, 066h, 0c7h, 046h, 0f6h ; 0x2910
        DB 000h, 000h, 000h, 000h, 0ebh, 017h, 0f7h, 0c7h, 004h, 000h, 075h, 011h, 056h, 01eh, 068h, 02bh ; 0x2920
        DB 027h, 01eh, 068h, 01ah, 027h                ; 0x2930
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x2935 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 066h, 083h, 07eh          ; 0x293a
        DB 0f6h, 000h, 074h, 034h, 0c4h, 05eh, 0f6h, 026h, 089h, 037h, 0f7h, 0c7h, 001h, 000h, 074h, 028h ; 0x2940
        DB 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 00eh, 0e8h, 08ch, 0f6h, 083h, 0c4h, 004h, 00ah, 0c0h, 075h ; 0x2950
        DB 017h, 0f7h, 0c7h, 004h, 000h, 075h, 011h, 056h, 01eh, 068h, 04eh, 027h, 01eh, 068h, 039h, 027h ; 0x2960
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x2970 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 05fh, 05eh ; 0x2975
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh ; 0x2980
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x2990
FN2994:
@Op31_2994$qnv:                          ; = FN2994 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2994
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x29a0 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h, 06ah, 001h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c7h, 0feh ; 0x29a5; e8 -> 0x2877 intra-cell
        DB 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh    ; 0x29b0
FN29b7:
@Op31_29b7$qnv:                          ; = FN29B7 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x29b7
        DB 0d8h, 033h, 0c0h                            ; 0x29c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x29c3 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h, 06ah, 000h, 0ffh, 076h, 006h, 00eh ; 0x29c8
        DB 0e8h, 0a4h, 0feh, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x29d0; e8 -> 0x2877 intra-cell
FN29da:
@Op31_29da$qnv:                          ; = FN29DA (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x29da
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x29e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x29e6 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h, 06ah, 002h, 0ffh                ; 0x29eb
        DB 076h, 006h, 00eh, 0e8h, 081h, 0feh, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x29f0; e8 -> 0x2877 intra-cell
FN29fd:
@Op31_29fd$qnv:                          ; = FN29FD (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x29fd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x2a00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2a0a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh                                        ; 0x2a0f
        DB 076h, 006h, 00eh, 0e8h, 0a1h, 0ffh, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h ; 0x2a10; e8 -> 0x29b7 intra-cell
        DB 083h, 07eh, 0fah, 000h, 074h, 017h, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 002h, 001h, 075h, 00dh ; 0x2a20
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h ; 0x2a30
        DB 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2a40
FN2a48:
@Op31_2a48$qnv:                          ; = FN2A48 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x2a48
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x2a50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2a55 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 06ah, 004h, 0ffh, 076h          ; 0x2a5a
        DB 006h, 00eh, 0e8h, 012h, 0feh, 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h ; 0x2a60; e8 -> 0x2877 intra-cell
        DB 07eh, 0fah, 000h, 074h, 017h, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 002h, 001h, 075h, 00dh, 08bh ; 0x2a70
        DB 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h ; 0x2a80
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x2a90
FN2a97:
@Op31_2a97$qnv:                          ; = FN2A97 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x2a97
        DB 0d8h, 0b8h, 004h, 000h                      ; 0x2aa0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2aa4 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 06ah, 000h, 0ffh, 076h, 006h    ; 0x2aa9
        DB 00eh, 0e8h, 0c3h, 0fdh, 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh ; 0x2ab0; e8 -> 0x2877 intra-cell
        DB 0fah, 000h, 074h, 017h, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 002h, 002h, 075h, 00dh, 08bh, 056h ; 0x2ac0
        DB 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 08dh ; 0x2ad0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x2ae0
FN2ae6:
@Op31_2ae6$qnv:                          ; = FN2AE6 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x2ae6
        DB 0b8h, 004h, 000h                            ; 0x2af0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2af3 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 06ah, 000h, 0ffh, 076h, 006h, 00eh ; 0x2af8
        DB 0e8h, 074h, 0fdh, 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah ; 0x2b00; e8 -> 0x2877 intra-cell
        DB 000h, 074h, 017h, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 002h, 003h, 075h, 00dh, 08bh, 056h, 0fch ; 0x2b10
        DB 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 08dh, 066h ; 0x2b20
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x2b30
FN2b35:
@Op31_2b35$qnv:                          ; = FN2B35 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x2b35
        DB 0c0h                                        ; 0x2b40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2b41 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 007h, 000h, 000h, 000h ; 0x2b46
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 004h, 000h, 001h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h ; 0x2b50
        DB 006h, 002h, 01fh, 05dh, 04dh, 0cbh          ; 0x2b60

SEG31C  ENDS
        END
