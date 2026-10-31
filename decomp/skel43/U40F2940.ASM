; U40F2940.ASM - UNLOCK.EXE ord-5 cell [0x240f,0x2940) (1329 B of 15985; seg 5 gid 0x1020, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 21425bc12934e9830c5200a326e92ccf fixups 38 span 1329 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x115, (11,*) x6, (17,*) x3, (19,*) x4, (20,*) x4, (21,*) x32, (22,*) x9, (29,*) x5, (31,*) x30, (33,*) x4, (35,*) x19, (36,*) x16, (37,*) x17, (38,*) x12, (4,*) x1, (8,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op5_* set (x30)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG05C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PA2B pad was - between the SEG4C chain's last cell (HC511F3E) and the SEG06C cell (H0000F8); ticket 001-exe-w10bc, the S43PA2B retirement - SEG05C was its only coverage since the W-9 head shrink; DEF ordinal 5 by first appearance); BYTE SEGDEF at the 0x240f start; mints 8 (the relay mint law: every walked fn start of this side; the EXT43 @Op5_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op17_0fff$qnv:FAR
        EXTRN   @Op19_0000$qnv:FAR
        EXTRN   @Op19_003a$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op20_1060$qnv:FAR
        EXTRN   @Op20_1eca$qnv:FAR
        EXTRN   @Op21_0000$qnv:FAR
        EXTRN   @Op21_01c9$qnv:FAR
        EXTRN   @Op21_0378$qnv:FAR
        EXTRN   @Op29_0cc1$qnv:FAR
        EXTRN   @Op31_160d$qnv:FAR
        EXTRN   @Op31_1644$qnv:FAR
        EXTRN   @Op31_4888$qnv:FAR
        EXTRN   @Op31_4a68$qnv:FAR
        EXTRN   @Op31_4b2d$qnv:FAR
        EXTRN   @Op31_4bef$qnv:FAR
        EXTRN   @Op31_4c7f$qnv:FAR
        EXTRN   @Op31_4d21$qnv:FAR
        EXTRN   @Op31_4dfd$qnv:FAR
        EXTRN   @Op31_4e86$qnv:FAR
        EXTRN   @Op33_0073$qnv:FAR
        EXTRN   @Op35_173c$qnv:FAR
        EXTRN   @Op35_1783$qnv:FAR
        EXTRN   @Op36_0de0$qnv:FAR

        PUBLIC  @Op5_240f$qnv
        PUBLIC  @Op5_266a$qnv
        PUBLIC  @Op5_26ae$qnv
        PUBLIC  @Op5_2737$qnv
        PUBLIC  @Op5_277b$qnv
        PUBLIC  @Op5_2883$qnv
        PUBLIC  @Op5_28c4$qnv
        PUBLIC  @Op5_2907$qnv

SEG05C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG05C

FN240f:
@Op5_240f$qnv:                          ; = FN240F (the SEG05C wiring public, relay mint law)
        DB 08ch                                        ; 0x240f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 022h, 000h ; 0x2410
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x241c 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 080h, 07eh, 006h, 000h, 074h, 005h    ; 0x2421
        CALL    FAR PTR @Op21_0378$qnv                 ; 0x2428 9a +st3 -> (21,0x0378) EMITTED
        DB 066h, 083h, 07eh                            ; 0x242d
        DB 008h, 000h, 074h, 070h, 016h, 08dh, 046h, 0f0h, 050h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 00eh ; 0x2430
        DB 0e8h, 06dh, 0ddh, 083h, 0c4h, 008h, 016h, 08dh, 046h, 0f0h, 050h, 016h, 08dh, 046h, 0f0h, 050h ; 0x2440
        DB 08bh, 046h, 008h, 005h, 00ch, 000h, 0ffh, 076h, 00ah, 050h ; 0x2450
        CALL    FAR PTR @Op33_0073$qnv                 ; 0x245a 9a +st3 -> (33,0x0073) EMITTED
        DB 083h                                        ; 0x245f
        DB 0c4h, 00ch, 0c4h, 05eh, 008h, 026h, 0c7h, 047h, 01ah, 080h, 0fdh, 0c4h, 05eh, 008h, 026h, 0c7h ; 0x2460
        DB 047h, 018h, 020h, 0feh, 066h, 083h, 07eh, 00ch, 000h, 074h, 027h, 0c4h, 05eh, 00ch, 08bh, 046h ; 0x2470
        DB 0f0h, 026h, 089h, 007h, 0c4h, 05eh, 00ch, 08bh, 046h, 0f2h, 026h, 089h, 047h, 002h, 0c4h, 05eh ; 0x2480
        DB 00ch, 08bh, 046h, 0f4h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 00ch, 08bh, 046h, 0f6h, 026h, 089h ; 0x2490
        DB 047h, 006h, 0ebh, 013h, 08dh, 046h, 0f0h, 016h, 050h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0b9h ; 0x24a0
        DB 008h, 000h                                  ; 0x24b0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x24b2 9a +st3 -> (1,0x480f) EMITTED
        DB 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h, 016h ; 0x24b7
        DB 08dh, 046h, 0f8h, 050h                      ; 0x24c0
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x24c4 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 080h, 07eh, 010h, 000h    ; 0x24c9
        DB 074h, 027h, 016h, 08dh, 046h, 0f0h, 050h, 016h, 08dh, 046h, 0f0h, 050h, 0ffh, 036h, 000h, 05ah ; 0x24d0
        DB 0ffh, 036h, 0feh, 059h, 0ffh, 036h, 0fch, 059h, 0ffh, 036h, 0fah, 059h ; 0x24e0
        CALL    FAR PTR @Op20_1eca$qnv                 ; 0x24ec 9a +st3 -> (20,0x1eca) EMITTED
        DB 083h, 0c4h, 010h                            ; 0x24f1
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x24f4 9a +st3 -> (29,0x0cc1) EMITTED
        DB 066h, 083h, 03eh, 030h, 04dh, 000h, 00fh    ; 0x24f9
        DB 084h, 0b0h, 000h, 066h, 083h, 07eh, 012h, 000h, 074h, 031h, 0ffh, 076h, 014h, 0ffh, 076h, 012h ; 0x2500
        DB 00eh, 0e8h, 085h, 0feh, 083h, 0c4h, 004h, 00ah, 0c0h, 074h, 020h, 016h, 08dh, 046h, 0f0h, 050h ; 0x2510
        DB 0ffh, 076h, 014h, 0ffh, 076h, 012h, 00eh, 0e8h, 0a8h, 0feh, 083h, 0c4h, 008h, 00ah, 0c0h, 074h ; 0x2520
        DB 00ah, 066h, 08bh, 046h, 012h, 066h, 089h, 046h, 0e4h, 0ebh, 008h, 066h, 0a1h, 030h, 04dh, 066h ; 0x2530
        DB 089h, 046h, 0e4h, 016h, 08dh, 046h, 0dch, 050h, 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h, 00eh, 0e8h ; 0x2540
        DB 05eh, 0dch, 083h, 0c4h, 008h, 016h, 08dh, 046h, 0dch, 050h, 016h, 08dh, 046h, 0dch, 050h, 016h ; 0x2550
        DB 08dh, 046h, 0f0h, 050h                      ; 0x2560
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x2564 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h, 00ch, 00ah, 0c0h, 074h, 02dh    ; 0x2569
        DB 016h, 08dh, 046h, 0dch, 050h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h, 0c4h, 05eh, 0e4h ; 0x2570
        DB 066h, 026h, 0ffh, 077h, 018h, 0c4h, 05eh, 0e4h, 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; 0x2580
        CALL    FAR PTR @Op31_160d$qnv                 ; 0x2590 9a +st3 -> (31,0x160d) EMITTED
        DB 083h, 0c4h, 010h                            ; 0x2595
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x2598 9a +st3 -> (29,0x0cc1) EMITTED
        DB 0c4h, 05eh, 0e4h                            ; 0x259d
        DB 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0e4h, 066h, 08bh, 046h, 0e4h, 066h, 03bh, 006h, 030h ; 0x25a0
        DB 04dh, 075h, 090h, 016h, 08dh, 046h, 0f0h, 050h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h ; 0x25b0
        CALL    FAR PTR @Op17_0fff$qnv                 ; 0x25c0 9a +st3 -> (17,0x0fff) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0f8h, 050h ; 0x25c5
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x25cd 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x25d2
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x25d5 9a +st3 -> (29,0x0cc1) EMITTED
        DB 016h, 08dh, 046h, 0f0h, 050h                ; 0x25da
        CALL    FAR PTR @Op21_01c9$qnv                 ; 0x25df 9a +st3 -> (21,0x01c9) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 036h, 0bch, 059h, 0ffh, 036h, 0bah, 059h, 016h ; 0x25e4
        DB 08dh, 046h, 0f8h, 050h                      ; 0x25f0
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x25f4 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 0a1h, 006h, 05ah, 048h    ; 0x25f9
        DB 08bh, 0f0h, 08ch, 05eh, 0e6h, 0c7h, 046h, 0e4h, 008h, 05ah, 0ebh, 045h, 016h, 08dh, 046h, 0e8h ; 0x2600
        DB 050h, 016h, 08dh, 046h, 0f0h, 050h, 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h ; 0x2610
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x261c 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h, 00ch, 00ah, 0c0h, 074h, 024h, 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h ; 0x2621
        CALL    FAR PTR @Op21_0000$qnv                 ; 0x262e 9a +st3 -> (21,0x0000) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h, 0ffh, 036h, 08eh, 00dh ; 0x2633
        DB 0ffh, 036h, 08ch, 00dh                      ; 0x2640
        CALL    FAR PTR @Op20_1060$qnv                 ; 0x2644 9a +st3 -> (20,0x1060) EMITTED
        DB 083h, 0c4h, 008h, 04eh, 083h, 046h, 0e4h    ; 0x2649
        DB 008h, 00bh, 0f6h, 07dh, 0b7h, 016h, 08dh, 046h, 0f8h, 050h ; 0x2650
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x265a 9a +st3 -> (19,0x003a) EMITTED
        DB 083h                                        ; 0x265f
        DB 0c4h, 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2660
FN266a:
@Op5_266a$qnv:                          ; = FN266A (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x266a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h    ; 0x2670
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2677 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 0f6h                      ; 0x267c
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 025h, 0dbh, 083h, 0c4h, 008h, 0ffh, 076h ; 0x2680
        DB 008h, 0ffh, 076h, 006h, 06ah, 001h, 016h, 08dh, 046h, 0f6h, 050h, 066h, 06ah, 000h, 06ah, 001h ; 0x2690
        DB 00eh, 0e8h, 06bh, 0fdh, 083h, 0c4h, 010h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x26a0; e8 -> 0x240f intra-cell
FN26ae:
@Op5_26ae$qnv:                          ; = FN26AE (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x26ae
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x26b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x26bb 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 014h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah ; 0x26c0
        DB 000h, 074h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x26d0
        CALL    FAR PTR @Op31_4dfd$qnv                 ; 0x26d9 9a +st3 -> (31,0x4dfd) EMITTED
        DB 083h, 0c4h                                  ; 0x26de
        DB 004h, 00ah, 0c0h, 074h, 03eh, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h, 0c4h, 05eh, 006h ; 0x26e0
        DB 066h, 026h, 0ffh, 077h, 018h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x26f0
        CALL    FAR PTR @Op31_1644$qnv                 ; 0x26fb 9a +st3 -> (31,0x1644) EMITTED
        DB 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0f2h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x2700
        DB 09eh, 0dah, 083h, 0c4h, 008h, 016h, 08dh, 046h, 0f2h, 050h ; 0x2710
        CALL    FAR PTR @Op21_01c9$qnv                 ; 0x271a 9a +st3 -> (21,0x01c9) EMITTED
        DB 0ebh                                        ; 0x271f
        DB 00ch, 0ebh, 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 03dh, 0ffh, 083h, 0c4h, 004h ; 0x2720; e8 -> 0x266a intra-cell
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x2730
FN2737:
@Op5_2737$qnv:                          ; = FN2737 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x2737
        DB 0d8h, 033h, 0c0h                            ; 0x2740
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2743 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 014h ; 0x2748
        DB 000h, 074h, 024h, 08ah, 046h, 00ah, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h, 0ffh ; 0x2750
        DB 077h, 014h                                  ; 0x2760
        CALL    FAR PTR @Op31_4888$qnv                 ; 0x2762 9a +st3 -> (31,0x4888) EMITTED
        DB 083h, 0c4h, 006h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x2767
        DB 00eh, 0e8h, 03ah, 0ffh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x2770; e8 -> 0x26ae intra-cell
FN277b:
@Op5_277b$qnv:                          ; = FN277B (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x277b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h ; 0x2780
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2788 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h                            ; 0x278d
        DB 066h, 026h, 083h, 07fh, 014h, 000h, 00fh, 084h, 0e2h, 000h, 0ffh, 076h, 014h, 0ffh, 076h, 012h ; 0x2790
        DB 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 018h ; 0x27a0
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; 0x27b0
        CALL    FAR PTR @Op31_4a68$qnv                 ; 0x27bb 9a +st3 -> (31,0x4a68) EMITTED
        DB 083h, 0c4h, 014h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x27c0
        DB 0e8h, 0dbh, 0feh, 083h, 0c4h, 004h, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah, 0c6h, 046h ; 0x27d0; e8 -> 0x26ae intra-cell
        DB 0f4h, 000h, 0ebh, 074h, 016h, 08dh, 046h, 00ah, 050h ; 0x27e0
        CALL    FAR PTR @Op35_173c$qnv                 ; 0x27e9 9a +st3 -> (35,0x173c) EMITTED
        DB 083h, 0c4h                                  ; 0x27ee
        DB 004h, 08bh, 046h, 00ch, 03bh, 046h, 0fch, 075h, 008h, 08bh, 046h, 00ah, 03bh, 046h, 0fah, 074h ; 0x27f0
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0f5h, 080h, 07eh, 0f5h, 000h, 075h ; 0x2800
        DB 006h, 080h, 07eh, 0f4h, 000h, 074h, 041h, 016h, 08dh, 046h, 0f4h, 050h, 066h, 0ffh, 076h, 00ah ; 0x2810
        DB 066h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 018h, 0c4h, 05eh, 006h, 026h ; 0x2820
        DB 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h    ; 0x2830
        CALL    FAR PTR @Op31_4b2d$qnv                 ; 0x2837 9a +st3 -> (31,0x4b2d) EMITTED
        DB 083h, 0c4h, 014h, 00ah                      ; 0x283c
        DB 0c0h, 074h, 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 061h, 0feh, 083h, 0c4h, 004h ; 0x2840; e8 -> 0x26ae intra-cell
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0fah ; 0x2850
        CALL    FAR PTR @Op35_1783$qnv                 ; 0x2858 9a +st3 -> (35,0x1783) EMITTED
        DB 00ah, 0c0h, 075h                            ; 0x285d
        DB 083h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 018h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h ; 0x2860
        DB 026h, 0ffh, 077h, 014h                      ; 0x2870
        CALL    FAR PTR @Op31_4bef$qnv                 ; 0x2874 9a +st3 -> (31,0x4bef) EMITTED
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh    ; 0x2879
        DB 05dh, 04dh, 0cbh                            ; 0x2880
FN2883:
@Op5_2883$qnv:                          ; = FN2883 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2883
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x288f 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 014h, 000h, 074h, 021h, 0ffh ; 0x2894
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 018h, 0c4h, 05eh, 006h ; 0x28a0
        DB 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; 0x28b0
        CALL    FAR PTR @Op31_4c7f$qnv                 ; 0x28b8 9a +st3 -> (31,0x4c7f) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x28bd
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x28c0
FN28c4:
@Op5_28c4$qnv:                          ; = FN28C4 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x28c4
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x28d0 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 014h, 000h, 074h, 023h ; 0x28d5
        DB 0ffh, 036h, 0bch, 059h, 0ffh, 036h, 0bah, 059h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 018h ; 0x28e0
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; 0x28f0
        CALL    FAR PTR @Op31_4d21$qnv                 ; 0x28fb 9a +st3 -> (31,0x4d21) EMITTED
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh    ; 0x2900
FN2907:
@Op5_2907$qnv:                          ; = FN2907 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x2907
        DB 0d8h, 033h, 0c0h                            ; 0x2910
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2913 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 014h ; 0x2918
        DB 000h, 074h, 019h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h ; 0x2920
        DB 026h, 0ffh, 077h, 014h                      ; 0x2930
        CALL    FAR PTR @Op31_4e86$qnv                 ; 0x2934 9a +st3 -> (31,0x4e86) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x2939

SEG05C  ENDS
        END
