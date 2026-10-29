; H68D2B61.ASM - HH16.EXE ord-31 cell [0x268d,0x2b61) (1236 B of 27522; seg 31 gid 0x10f0, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 caa400205841071c61eeb85a986f0ebe fixups 31 span 1236 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x248, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x93 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x101 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); BYTE SEGDEF at the 0x268d start; mints 15 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   __AHSHIFT:FAR

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op1_3a24$qnv:FAR
        EXTRN   @Op1_40be$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op25_1473$qnv:FAR

        PUBLIC  @Op31_268d$qnv
        PUBLIC  @Op31_26b7$qnv
        PUBLIC  @Op31_2702$qnv
        PUBLIC  @Op31_2745$qnv
        PUBLIC  @Op31_2788$qnv
        PUBLIC  @Op31_27cb$qnv
        PUBLIC  @Op31_2846$qnv
        PUBLIC  @Op31_2870$qnv
        PUBLIC  @Op31_28db$qnv
        PUBLIC  @Op31_2a0f$qnv
        PUBLIC  @Op31_2a32$qnv
        PUBLIC  @Op31_2a55$qnv
        PUBLIC  @Op31_2a78$qnv
        PUBLIC  @Op31_2ac3$qnv
        PUBLIC  @Op31_2b12$qnv

SEG31C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN268d:
@Op31_268d$qnv:                          ; = FN268D (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x268d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2690
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000d 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h                                  ; 0x269e
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 055h, 0feh, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h ; 0x26a0
        DB 047h, 002h, 003h, 01fh, 05dh, 04dh, 0cbh    ; 0x26b0
FN26b7:
@Op31_26b7$qnv:                          ; = FN26B7 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x26b7
        DB 0d8h, 033h, 0c0h                            ; 0x26c0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0037 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 033h, 0f6h, 0ebh, 02ah, 08bh, 0c6h, 099h ; 0x26c8
        DB 0b1h, 002h                                  ; 0x26d0
        CALL    FAR PTR @Op1_3a24$qnv             ; 0x0046 9a +st3 -> (1,0x3a24) X2942
        DB 003h, 006h, 04ah, 088h, 083h, 0d2h, 000h, 0b9h  ; 0x26d7
        DB      0ffh, 0ffh                     ; 0x0052 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e2h, 003h, 016h, 04ch, 088h, 08bh, 0d8h, 08eh, 0c2h, 026h, 0c7h, 047h, 002h, 000h  ; 0x26e1
        DB 000h, 026h, 0c7h, 007h, 000h, 000h, 046h, 081h, 0feh, 017h, 079h, 07ch, 0d0h, 05eh, 01fh, 05dh ; 0x26f0
        DB 04dh, 0cbh                                  ; 0x2700
FN2702:
@Op31_2702$qnv:                          ; = FN2702 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x2702
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0083 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 054h                                  ; 0x2714
        CALL    FAR PTR @Op1_415e$qnv             ; 0x008a 9a +st3 -> (1,0x415e) X2942
        DB 083h, 0c4h, 002h, 089h, 056h                ; 0x271b
        DB 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x2720
        DB 0fah, 00eh, 0e8h, 082h, 0feh, 083h, 0c4h, 004h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h ; 0x2730
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x2740
FN2745:
@Op31_2745$qnv:                          ; = FN2745 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x2745
        DB 004h, 000h                                  ; 0x2750
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00c6 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 044h                                  ; 0x2757
        CALL    FAR PTR @Op1_415e$qnv             ; 0x00cd 9a +st3 -> (1,0x415e) X2942
        DB 083h, 0c4h                                  ; 0x275e
        DB 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 00dh, 0ffh, 076h ; 0x2760
        DB 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0dfh, 0feh, 083h, 0c4h, 004h, 08bh, 056h, 0fch, 08bh, 046h ; 0x2770
        DB 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2780
FN2788:
@Op31_2788$qnv:                          ; = FN2788 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x2788
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x2790
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0109 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 046h                                  ; 0x279a
        CALL    FAR PTR @Op1_415e$qnv             ; 0x0110 9a +st3 -> (1,0x415e) X2942
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h ; 0x27a1
        DB 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0d2h, 0feh, 083h, 0c4h, 004h, 08bh, 056h ; 0x27b0; e8 -> 0x268d intra-cell
        DB 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x27c0
FN27cb:
@Op31_27cb$qnv:                          ; = FN27CB (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x27cb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x27d0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x014c 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h                            ; 0x27dd
        DB 006h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 08bh, 0c6h, 03dh, 001h, 000h, 074h, 00ch ; 0x27e0
        DB 03dh, 002h, 000h, 074h, 013h, 03dh, 003h, 000h, 074h, 01ah, 0ebh, 024h, 00eh, 0e8h, 002h, 0ffh ; 0x27f0; e8 -> 0x2702 intra-cell
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 0ebh, 018h, 00eh, 0e8h, 039h, 0ffh, 089h, 056h, 0fch, 089h ; 0x2800; e8 -> 0x2745 intra-cell
        DB 046h, 0fah, 0ebh, 00ch, 00eh, 0e8h, 070h, 0ffh, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ebh, 000h ; 0x2810; e8 -> 0x2788 intra-cell
        DB 066h, 083h, 07eh, 0fah, 000h, 075h, 011h, 056h, 01eh, 068h, 005h, 02eh, 01eh, 068h, 0e9h, 02dh ; 0x2820
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x2830 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh ; 0x2835
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x2840
FN2846:
@Op31_2846$qnv:                          ; = FN2846 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x2846
        DB 033h, 0c0h                                  ; 0x2850
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01c6 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 00eh, 0ffh, 076h ; 0x2857
        DB 008h, 0ffh, 076h, 006h                      ; 0x2860
        CALL    FAR PTR @Op1_40be$qnv             ; 0x01d8 9a +st3 -> (1,0x40be) X2942
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x2869
FN2870:
@Op31_2870$qnv:                          ; = FN2870 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x2870
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01f1 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 006h, 083h, 0feh, 001h, 07ch, 029h, 081h, 0feh, 017h, 079h, 07fh ; 0x2882
        DB 023h, 08dh, 044h, 0ffh, 099h, 0b1h, 002h    ; 0x2890
        CALL    FAR PTR @Op1_3a24$qnv             ; 0x020b 9a +st3 -> (1,0x3a24) X2942
        DB 003h, 006h, 04ah, 088h                      ; 0x289c
        DB 083h, 0d2h, 000h, 0b9h                 ; 0x28a0
        DB      0ffh, 0ffh                     ; 0x0217 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e2h, 003h, 016h, 04ch, 088h, 089h, 056h, 0fch, 089h  ; 0x28a6
        DB 046h, 0fah, 0ebh, 019h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 056h, 01eh, 068h, 01dh ; 0x28b0
        DB 02eh, 01eh, 068h, 00bh, 02eh                ; 0x28c0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x28c5 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 056h, 0fch          ; 0x28ca
        DB 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x28d0
FN28db:
@Op31_28db$qnv:                          ; = FN28DB (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x28db
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h ; 0x28e0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x025c 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh                            ; 0x28ed
        DB 076h, 006h, 08bh, 07eh, 008h, 056h, 00eh, 0e8h, 076h, 0ffh, 083h, 0c4h, 002h, 089h, 056h, 0fch ; 0x28f0; e8 -> 0x2870 intra-cell
        DB 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0f6h, 066h, 083h ; 0x2900
        DB 07eh, 0f6h, 000h, 00fh, 085h, 0a1h, 000h, 083h, 07eh, 00ah, 000h, 00fh, 084h, 082h, 000h, 0f7h ; 0x2910
        DB 0c7h, 002h, 000h, 074h, 02ch, 06ah, 000h    ; 0x2920
        CALL    FAR PTR @Op25_1473$qnv                 ; 0x2927 9a +st3 -> (25,0x1473) EMITTED
        DB 083h, 0c4h, 002h, 056h                      ; 0x292c
        DB 00eh, 0e8h, 021h, 0f3h, 083h, 0c4h, 002h, 00bh, 0c2h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h ; 0x2930
        DB 033h, 0c0h, 088h, 046h, 0f5h, 06ah, 001h    ; 0x2940
        CALL    FAR PTR @Op25_1473$qnv                 ; 0x2947 9a +st3 -> (25,0x1473) EMITTED
        DB 083h, 0c4h, 002h, 0ebh                      ; 0x294c
        DB 004h, 0c6h, 046h, 0f5h, 001h, 080h, 07eh, 0f5h, 000h, 074h, 03ch, 0ffh, 076h, 00ah, 00eh, 0e8h ; 0x2950; e8 -> 0x27cb intra-cell
        DB 069h, 0feh, 083h, 0c4h, 002h, 050h, 08dh, 044h, 0ffh, 052h, 099h, 0b1h, 002h ; 0x2960
        CALL    FAR PTR @Op1_3a24$qnv             ; 0x02e1 9a +st3 -> (1,0x3a24) X2942
        DB 003h, 006h, 04ah, 088h, 083h, 0d2h, 000h, 0b9h  ; 0x2972
        DB      0ffh, 0ffh                     ; 0x02ed +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e2h, 003h, 016h                 ; 0x297c
        DB 04ch, 088h, 08bh, 0d8h, 08eh, 0c2h, 058h, 026h, 089h, 047h, 002h, 05ah, 026h, 089h, 017h, 089h ; 0x2980
        DB 046h, 0f8h, 089h, 056h, 0f6h, 0ebh, 008h, 066h, 0c7h, 046h, 0f6h, 000h, 000h, 000h, 000h, 0ebh ; 0x2990
        DB 017h, 0f7h, 0c7h, 004h, 000h, 075h, 011h, 056h, 01eh, 068h, 03fh, 02eh, 01eh, 068h, 02eh, 02eh ; 0x29a0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x29b0 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 066h, 083h, 07eh, 0f6h, 000h, 074h, 034h, 0c4h ; 0x29b5
        DB 05eh, 0f6h, 026h, 089h, 037h, 0f7h, 0c7h, 001h, 000h, 074h, 028h, 0ffh, 076h, 0f8h, 0ffh, 076h ; 0x29c0
        DB 0f6h, 00eh, 0e8h, 055h, 0f6h, 083h, 0c4h, 004h, 00ah, 0c0h, 075h, 017h, 0f7h, 0c7h, 004h, 000h ; 0x29d0
        DB 075h, 011h, 056h, 01eh, 068h, 062h, 02eh, 01eh, 068h, 04dh, 02eh ; 0x29e0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x29eb 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x29f0
        DB 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2a00
FN2a0f:
@Op31_2a0f$qnv:                          ; = FN2A0F (the SEG31C wiring public, relay mint law)
        DB 08ch                                        ; 0x2a0f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2a10
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x038f 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 001h, 06ah, 001h, 0ffh, 076h, 006h, 00eh, 0e8h, 0b0h, 0feh, 083h, 0c4h, 006h, 01fh, 05dh ; 0x2a20; e8 -> 0x28db intra-cell
        DB 04dh, 0cbh                                  ; 0x2a30
FN2a32:
@Op31_2a32$qnv:                          ; = FN2A32 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2a32
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03b2 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 001h, 06ah, 000h, 0ffh, 076h, 006h, 00eh, 0e8h, 08dh, 0feh, 083h, 0c4h ; 0x2a43; e8 -> 0x28db intra-cell
        DB 006h, 01fh, 05dh, 04dh, 0cbh                ; 0x2a50
FN2a55:
@Op31_2a55$qnv:                          ; = FN2A55 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x2a55
        DB 0c0h                                        ; 0x2a60
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03d5 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 001h, 06ah, 002h, 0ffh, 076h, 006h, 00eh, 0e8h, 06ah ; 0x2a66; e8 -> 0x28db intra-cell
        DB 0feh, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x2a70
FN2a78:
@Op31_2a78$qnv:                          ; = FN2A78 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x2a78
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x2a80
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03f9 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0a1h          ; 0x2a8a; e8 -> 0x2a32 intra-cell
        DB 0ffh, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h ; 0x2a90
        DB 017h, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 002h, 001h, 075h, 00dh, 08bh, 056h, 0fch, 08bh, 046h ; 0x2aa0
        DB 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh ; 0x2ab0
        DB 05dh, 04dh, 0cbh                            ; 0x2ac0
FN2ac3:
@Op31_2ac3$qnv:                          ; = FN2AC3 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x2ac3
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0444 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h, 06ah, 004h, 0ffh, 076h, 006h, 00eh, 0e8h, 0fbh, 0fdh ; 0x2ad5; e8 -> 0x28db intra-cell
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 017h ; 0x2ae0
        DB 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 002h, 001h, 075h, 00dh, 08bh, 056h, 0fch, 08bh, 046h, 0fah ; 0x2af0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x2b00
        DB 04dh, 0cbh                                  ; 0x2b10
FN2b12:
@Op31_2b12$qnv:                          ; = FN2B12 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x2b12
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0493 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h, 06ah, 000h, 0ffh, 076h, 006h, 00eh, 0e8h, 0ach, 0fdh, 083h ; 0x2b24; e8 -> 0x28db intra-cell
        DB 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 017h, 0c4h ; 0x2b30
        DB 05eh, 0fah, 026h, 080h, 07fh, 002h, 002h, 075h, 00dh, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh ; 0x2b40
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x2b50
        DB 0cbh                                        ; 0x2b60

; DEBT rows:
;   0x26df st5 -> IMPORT#2:113 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x297a st5 -> IMPORT#2:113 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x28a4 st5 -> IMPORT#2:113 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)

SEG31C  ENDS
        END
