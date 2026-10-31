; H60F2ACD.ASM - HH16.EXE ord-5 cell [0x260f,0x2acd) (1214 B of 15689; seg 5 gid 0x1020, relay band; the H-side chain, correspondence by chain index).
; ; RELAY-SIZE TWIN (re-measured this round, the exe_twin.py law + the
;         relay_scope.py exact alignment): len HH16 15,689 / UNLOCK 15,985
;         (delta -296); fn counts 106/106 EQUAL, span tables PER BINARY
;         (correspondence by chain index); fixup tables 274/278 records;
;         the size difference is a per-ord shift staircase of 6 localized
;         step events -1@0x1427 -1@0x1444 -212@0x17fb +14@0x183a
;         -95@0x18df -1@0x193c; masked non-fixup twin delta 9292 B in
;         [[19, 29], [108, 119], [282, 284], [1628, 1634], [1735, 1737],
;         [1761, 1780], [1795, 1797], [1811, 1813], [1832, 1834], [1864,
;         1866], [1973, 1975], [2740, 2742], [2751, 2753], [2761, 2771],
;         [2786, 2788], [2802, 2804], [2844, 2846], [2855, 2857], [2865,
;         2875], [2890, 2892], [2906, 2908], [2923, 2925], [2949, 2951],
;         [2961, 2969], [3119, 3129], [3141, 3143], [3157, 3159], [3177,
;         3179], [3187, 3189], [3199, 3201], [3316, 3318], [3788, 3790],
;         [3815, 3817], [3836, 3838], [3861, 3863], [3874, 3885], [3927,
;         3929], [3940, 3942], [4053, 4055], [4153, 4155], [4228, 4230],
;         [4242, 4244], [4262, 4264], [4358, 4360], [4782, 4784], [4859,
;         4874], [4885, 4887], [4925, 4927], [4954, 4986], [5000, 5014],
;         [5026, 5032], [5079, 5081], [5149, 6626], [6634, 8584], [8592,
;         9152], [9160, 9389], [9398, 13602], [13610, 13795], [13803,
;         14053], [14061, 15689]] clusters.
; ord-5 SPEC NOTE (the bespoke flag, readout 001-exe-w10bc sec 2): UNLOCK is LONGER by 296 - the U-only ~292-B duplicated block at U[0x17ad,0x18d1) (e9 4b 01 jmp head, 4 live st3 rows (22,1547)x2/(37,2099)/(37,4156); all targets present in H's own ord-5 fixups at 0x640/0x2061/0x15e0 - a duplicated/re-encoded instance, not new logic) rides DB-verbatim in the U-side cells. NO H==U correspondence; per-side spans only.
; H bodies from HH16 bytes, U bodies from UNLOCK bytes (per-side cells, DB-verbatim from each binary's own iso window; EMITTED cross-segment rows carry that side's targets - the EXT43 union covers H u U).
; Segment census: fns 106/106 EQUAL count, span tables per binary (H fn 14,137 B + runs 1,552; U fn 14,144 B + runs 1,841; checksum-true both); fixups 274 H / 278 U; by-stype H st3 274; U st3 278. THE RELAY LAW (readout 003-relay-scope): same function set re-laid-out per binary; per-side cells + the per-binary length-equality gate.
; zone md5 54ebf1f8b723e32e71098cd402046cfc fixups 28 span 1214 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x115, (11,*) x6, (17,*) x3, (19,*) x4, (20,*) x4, (21,*) x32, (22,*) x7, (29,*) x5, (31,*) x30, (33,*) x4, (35,*) x19, (36,*) x16, (37,*) x15, (38,*) x12, (4,*) x1, (8,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op5_* set (x30)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG05C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PA2B pad was - between the SEG4C chain's last cell (HC511F3E) and the SEG06C cell (H0000F8); ticket 001-exe-w10bc, the S43PA2B retirement - SEG05C was its only coverage since the W-9 head shrink; DEF ordinal 5 by first appearance); BYTE SEGDEF at the 0x260f start; mints 16 (the relay mint law: every walked fn start of this side; the EXT43 @Op5_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_00e9$qnv:FAR
        EXTRN   @Op31_4978$qnv:FAR
        EXTRN   @Op31_4b58$qnv:FAR
        EXTRN   @Op31_4c1d$qnv:FAR
        EXTRN   @Op31_4cdf$qnv:FAR
        EXTRN   @Op31_4d6f$qnv:FAR
        EXTRN   @Op31_4e11$qnv:FAR
        EXTRN   @Op31_4f76$qnv:FAR
        EXTRN   @Op31_4fc5$qnv:FAR
        EXTRN   @Op35_1784$qnv:FAR
        EXTRN   @Op35_17cb$qnv:FAR
        EXTRN   @Op35_1800$qnv:FAR

        PUBLIC  @Op5_260f$qnv
        PUBLIC  @Op5_2653$qnv
        PUBLIC  @Op5_275b$qnv
        PUBLIC  @Op5_279c$qnv
        PUBLIC  @Op5_27df$qnv
        PUBLIC  @Op5_2818$qnv
        PUBLIC  @Op5_2855$qnv
        PUBLIC  @Op5_28ad$qnv
        PUBLIC  @Op5_28cb$qnv
        PUBLIC  @Op5_291d$qnv
        PUBLIC  @Op5_2939$qnv
        PUBLIC  @Op5_2987$qnv
        PUBLIC  @Op5_29c1$qnv
        PUBLIC  @Op5_29f5$qnv
        PUBLIC  @Op5_2a27$qnv
        PUBLIC  @Op5_2a5d$qnv

SEG05C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG05C

FN260f:
@Op5_260f$qnv:                          ; = FN260F (the SEG05C wiring public, relay mint law)
        DB 08ch                                        ; 0x260f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2610
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x261b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 014h, 000h, 074h, 024h, 08ah, 046h, 00ah, 050h, 0c4h ; 0x2620
        DB 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; 0x2630
        CALL    FAR PTR @Op31_4978$qnv                 ; 0x263a 9a +st3 -> (31,0x4978) EMITTED
        DB 083h                                        ; 0x263f
        DB 0c4h, 006h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 03ah, 0ffh, 083h, 0c4h, 004h, 01fh ; 0x2640
        DB 05dh, 04dh, 0cbh                            ; 0x2650
FN2653:
@Op5_2653$qnv:                          ; = FN2653 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h ; 0x2653
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2660 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 014h, 000h, 00fh, 084h ; 0x2665
        DB 0e2h, 000h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah ; 0x2670
        DB 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 018h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h ; 0x2680
        DB 0ffh, 077h, 014h                            ; 0x2690
        CALL    FAR PTR @Op31_4b58$qnv                 ; 0x2693 9a +st3 -> (31,0x4b58) EMITTED
        DB 083h, 0c4h, 014h, 089h, 056h, 0f8h, 089h, 046h ; 0x2698
        DB 0f6h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0dbh, 0feh, 083h, 0c4h, 004h, 066h, 08bh ; 0x26a0
        DB 046h, 00ah, 066h, 089h, 046h, 0fah, 0c6h, 046h, 0f4h, 000h, 0ebh, 074h, 016h, 08dh, 046h, 00ah ; 0x26b0
        DB 050h                                        ; 0x26c0
        CALL    FAR PTR @Op35_1784$qnv                 ; 0x26c1 9a +st3 -> (35,0x1784) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 046h, 00ch, 03bh, 046h, 0fch, 075h ; 0x26c6
        DB 008h, 08bh, 046h, 00ah, 03bh, 046h, 0fah, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h ; 0x26d0
        DB 088h, 046h, 0f5h, 080h, 07eh, 0f5h, 000h, 075h, 006h, 080h, 07eh, 0f4h, 000h, 074h, 041h, 016h ; 0x26e0
        DB 08dh, 046h, 0f4h, 050h, 066h, 0ffh, 076h, 00ah, 066h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 006h, 066h ; 0x26f0
        DB 026h, 0ffh, 077h, 018h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; 0x2700
        CALL    FAR PTR @Op31_4c1d$qnv                 ; 0x270f 9a +st3 -> (31,0x4c1d) EMITTED
        DB 083h, 0c4h, 014h, 00ah, 0c0h, 074h, 00dh, 0ffh, 076h, 008h, 0ffh, 076h ; 0x2714
        DB 006h, 00eh, 0e8h, 061h, 0feh, 083h, 0c4h, 004h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah ; 0x2720
        CALL    FAR PTR @Op35_17cb$qnv                 ; 0x2730 9a +st3 -> (35,0x17cb) EMITTED
        DB 00ah, 0c0h, 075h, 083h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h ; 0x2735
        DB 018h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; 0x2740
        CALL    FAR PTR @Op31_4cdf$qnv                 ; 0x274c 9a +st3 -> (31,0x4cdf) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2751
FN275b:
@Op5_275b$qnv:                          ; = FN275B (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x275b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x2760
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2767 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h                      ; 0x276c
        DB 026h, 083h, 07fh, 014h, 000h, 074h, 021h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h ; 0x2770
        DB 066h, 026h, 0ffh, 077h, 018h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; 0x2780
        CALL    FAR PTR @Op31_4d6f$qnv                 ; 0x2790 9a +st3 -> (31,0x4d6f) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh    ; 0x2795
FN279c:
@Op5_279c$qnv:                          ; = FN279C (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x279c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x27a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x27a8 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h                            ; 0x27ad
        DB 066h, 026h, 083h, 07fh, 014h, 000h, 074h, 023h, 0ffh, 036h, 0d4h, 062h, 0ffh, 036h, 0d2h, 062h ; 0x27b0
        DB 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 018h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h ; 0x27c0
        DB 0ffh, 077h, 014h                            ; 0x27d0
        CALL    FAR PTR @Op31_4e11$qnv                 ; 0x27d3 9a +st3 -> (31,0x4e11) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh    ; 0x27d8
FN27df:
@Op5_27df$qnv:                          ; = FN27DF (the SEG05C wiring public, relay mint law)
        DB 08ch                                        ; 0x27df
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x27e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x27eb 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 014h, 000h, 074h, 019h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x27f0
        DB 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; 0x2800
        CALL    FAR PTR @Op31_4f76$qnv                 ; 0x280c 9a +st3 -> (31,0x4f76) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x2811
FN2818:
@Op5_2818$qnv:                          ; = FN2818 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x2818
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x2820
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2824 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh    ; 0x2829
        DB 014h, 000h, 074h, 01bh, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h ; 0x2830
        DB 0ffh, 077h, 014h                            ; 0x2840
        CALL    FAR PTR @Op31_4fc5$qnv                 ; 0x2843 9a +st3 -> (31,0x4fc5) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b0h ; 0x2848
        DB 000h, 01fh, 05dh, 04dh, 0cbh                ; 0x2850
FN2855:
@Op5_2855$qnv:                          ; = FN2855 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x2855
        DB 0c0h                                        ; 0x2860
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2861 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 0e2h, 00fh, 000h, 074h, 03bh, 06ah, 000h ; 0x2866
        DB 0ffh, 036h, 0e4h, 00fh, 0ffh, 036h, 0e2h, 00fh, 00eh, 0e8h, 093h, 0fdh, 083h, 0c4h, 006h, 080h ; 0x2870; e8 -> 0x260f intra-cell
        DB 07eh, 006h, 000h, 074h, 01bh, 0ffh, 036h, 04ch, 056h, 0ffh, 036h, 050h, 056h, 0ffh, 036h, 04eh ; 0x2880
        DB 056h, 0ffh, 036h, 0e4h, 00fh, 0ffh, 036h, 0e2h, 00fh, 00eh, 0e8h, 0f0h, 0f4h, 083h, 0c4h, 00ah ; 0x2890
        DB 066h, 0c7h, 006h, 0e2h, 00fh, 000h, 000h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x28a0
FN28ad:
@Op5_28ad$qnv:                          ; = FN28AD (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x28ad
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x28b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x28b9 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h                                  ; 0x28be
        DB 00eh, 0e8h, 091h, 0ffh, 083h, 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh ; 0x28c0; e8 -> 0x2855 intra-cell
FN28cb:
@Op5_28cb$qnv:                          ; = FN28CB (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x28cb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x28d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x28d7 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h                      ; 0x28dc
        DB 066h, 03bh, 006h, 0e2h, 00fh, 074h, 032h, 00eh, 0e8h, 0c2h, 0ffh, 066h, 083h, 07eh, 006h, 000h ; 0x28e0; e8 -> 0x28ad intra-cell
        DB 074h, 027h, 066h, 08bh, 046h, 006h, 066h, 0a3h, 0e2h, 00fh, 066h, 08bh, 046h, 00ah, 066h, 0a3h ; 0x28f0
        DB 04eh, 056h, 08bh, 046h, 00eh, 0a3h, 04ch, 056h, 06ah, 001h, 0ffh, 036h, 0e4h, 00fh, 0ffh, 036h ; 0x2900
        DB 0e2h, 00fh, 00eh, 0e8h, 0f9h, 0fch, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x2910; e8 -> 0x260f intra-cell
FN291d:
@Op5_291d$qnv:                          ; = FN291D (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x291d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2920
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2929 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 016h                                  ; 0x292e
        DB 0e4h, 00fh, 0a1h, 0e2h, 00fh, 01fh, 05dh, 04dh, 0cbh ; 0x2930
FN2939:
@Op5_2939$qnv:                          ; = FN2939 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x2939
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x2940
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2945 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 0e2h, 00fh, 000h          ; 0x294a
        DB 074h, 02fh, 066h, 0a1h, 0e2h, 00fh, 066h, 03bh, 046h, 006h, 075h, 021h, 0ffh, 076h, 014h, 0ffh ; 0x2950
        DB 076h, 012h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x2960
        DB 00eh, 0e8h, 0dfh, 0fch, 083h, 0c4h, 010h, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh, 00eh, 0e8h, 02ch ; 0x2970; e8 -> 0x2653 intra-cell; e8 -> 0x28ad intra-cell
        DB 0ffh, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh    ; 0x2980
FN2987:
@Op5_2987$qnv:                          ; = FN2987 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x2987
        DB 0d8h, 033h, 0c0h                            ; 0x2990
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2993 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 0e2h, 00fh, 000h, 074h, 01bh ; 0x2998
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 0e4h, 00fh, 0ffh, 036h, 0e2h, 00fh, 00eh, 0e8h ; 0x29a0; e8 -> 0x275b intra-cell
        DB 0a9h, 0fdh, 083h, 0c4h, 008h, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 01fh, 05dh, 04dh ; 0x29b0
        DB 0cbh                                        ; 0x29c0
FN29c1:
@Op5_29c1$qnv:                          ; = FN29C1 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x29c1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x29cd 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 0e2h, 00fh, 000h, 074h, 015h, 0ffh, 036h, 0e4h, 00fh, 0ffh, 036h ; 0x29d2
        DB 0e2h, 00fh, 00eh, 0e8h, 0b6h, 0fdh, 083h, 0c4h, 004h, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh, 0b0h ; 0x29e0; e8 -> 0x279c intra-cell
        DB 000h, 01fh, 05dh, 04dh, 0cbh                ; 0x29f0
FN29f5:
@Op5_29f5$qnv:                          ; = FN29F5 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x29f5
        DB 0c0h                                        ; 0x2a00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2a01 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 0e2h, 00fh, 000h, 074h, 015h, 0ffh, 076h ; 0x2a06
        DB 008h, 0ffh, 076h, 006h, 0ffh, 036h, 0e4h, 00fh, 0ffh, 036h, 0e2h, 00fh, 00eh, 0e8h, 0bfh, 0fdh ; 0x2a10; e8 -> 0x27df intra-cell
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x2a20
FN2a27:
@Op5_2a27$qnv:                          ; = FN2A27 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x2a27
        DB 0d8h, 033h, 0c0h                            ; 0x2a30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2a33 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 0e2h, 00fh, 000h, 074h, 017h ; 0x2a38
        DB 066h, 0ffh, 076h, 006h, 0ffh, 036h, 0e4h, 00fh, 0ffh, 036h, 0e2h, 00fh, 00eh, 0e8h, 0c8h, 0fdh ; 0x2a40; e8 -> 0x2818 intra-cell
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x2a50
FN2a5d:
@Op5_2a5d$qnv:                          ; = FN2A5D (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x2a5d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x2a60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2a6a 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x2a6f
        DB 08bh, 076h, 006h, 0a1h, 0fch, 00fh, 089h, 046h, 0f6h, 0a1h, 0feh, 00fh, 089h, 046h, 0f8h, 0a1h ; 0x2a70
        DB 000h, 010h, 089h, 046h, 0fah, 0a1h, 002h, 010h, 089h, 046h, 0fch, 00bh, 0f6h, 07fh, 003h, 0beh ; 0x2a80
        DB 00ah, 000h, 0ebh, 02bh, 029h, 076h, 0f8h, 001h, 076h, 0fch, 016h, 08dh, 046h, 0f6h, 050h, 016h ; 0x2a90
        DB 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 018h, 063h, 0ffh, 036h, 016h, 063h ; 0x2aa0
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x2aac 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x2ab1
        CALL    FAR PTR @Op35_1800$qnv                 ; 0x2ab4 9a +st3 -> (35,0x1800) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh, 006h, 083h    ; 0x2ab9
        DB 07eh, 0f8h, 000h, 07fh, 0cfh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2ac0

SEG05C  ENDS
        END
