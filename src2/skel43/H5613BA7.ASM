; H5613BA7.ASM - HH16.EXE ord-5 cell [0x3561,0x3ba7) (1606 B of 15689; seg 5 gid 0x1020, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 c591ee2cb02ed9983f0a1835263c3c27 fixups 31 span 1606 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x115, (11,*) x6, (17,*) x3, (19,*) x4, (20,*) x4, (21,*) x32, (22,*) x7, (29,*) x5, (31,*) x30, (33,*) x4, (35,*) x19, (36,*) x16, (37,*) x15, (38,*) x12, (4,*) x1, (8,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op5_* set (x30)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG05C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PA2B pad was - between the SEG4C chain's last cell (HC511F3E) and the SEG06C cell (H0000F8); ticket 001-exe-w10bc, the S43PA2B retirement - SEG05C was its only coverage since the W-9 head shrink; DEF ordinal 5 by first appearance); BYTE SEGDEF at the 0x3561 start; mints 9 (the relay mint law: every walked fn start of this side; the EXT43 @Op5_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_00e9$qnv:FAR
        EXTRN   @Op35_1800$qnv:FAR

        PUBLIC  @Op5_3561$qnv
        PUBLIC  @Op5_35d6$qnv
        PUBLIC  @Op5_364c$qnv
        PUBLIC  @Op5_373d$qnv
        PUBLIC  @Op5_382d$qnv
        PUBLIC  @Op5_391d$qnv
        PUBLIC  @Op5_3a0e$qnv
        PUBLIC  @Op5_3a96$qnv
        PUBLIC  @Op5_3b1f$qnv

SEG05C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG05C

FN3561:
@Op5_3561$qnv:                          ; = FN3561 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x3561
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x356e 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 0a1h, 014h, 010h, 089h, 046h, 0f6h, 0a1h, 016h, 010h ; 0x3573
        DB 089h, 046h, 0f8h, 0a1h, 018h, 010h, 089h, 046h, 0fah, 0a1h, 01ah, 010h, 089h, 046h, 0fch, 00bh ; 0x3580
        DB 0f6h, 07fh, 003h, 0beh, 00ah, 000h, 0ebh, 030h, 029h, 076h, 0f8h, 08bh, 046h, 0f8h, 003h, 0c6h ; 0x3590
        DB 089h, 046h, 0fch, 016h, 08dh, 046h, 0f6h, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 018h ; 0x35a0
        DB 063h, 0ffh, 036h, 016h, 063h                ; 0x35b0
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x35b5 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x35ba
        CALL    FAR PTR @Op35_1800$qnv                 ; 0x35bd 9a +st3 -> (35,0x1800) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh, 006h, 083h, 07eh, 0f8h, 000h, 07fh, 0cah, 05eh, 08dh ; 0x35c2
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x35d0
FN35d6:
@Op5_35d6$qnv:                          ; = FN35D6 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x35d6
        DB 0b8h, 008h, 000h                            ; 0x35e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x35e3 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 0a1h, 01ch, 010h, 089h ; 0x35e8
        DB 046h, 0f6h, 0a1h, 01eh, 010h, 089h, 046h, 0f8h, 0a1h, 020h, 010h, 089h, 046h, 0fah, 0a1h, 022h ; 0x35f0
        DB 010h, 089h, 046h, 0fch, 00bh, 0f6h, 07fh, 003h, 0beh, 00ah, 000h, 0ebh, 030h, 001h, 076h, 0fch ; 0x3600
        DB 08bh, 046h, 0fch, 02bh, 0c6h, 089h, 046h, 0f8h, 016h, 08dh, 046h, 0f6h, 050h, 016h, 08dh, 046h ; 0x3610
        DB 0f6h, 050h, 0ffh, 036h, 018h, 063h, 0ffh, 036h, 016h, 063h ; 0x3620
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x362a 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h                                        ; 0x362f
        DB 0c4h, 00ch                                  ; 0x3630
        CALL    FAR PTR @Op35_1800$qnv                 ; 0x3632 9a +st3 -> (35,0x1800) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh, 007h, 081h, 07eh, 0fch ; 0x3637
        DB 080h, 002h, 07ch, 0c9h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3640
FN364c:
@Op5_364c$qnv:                          ; = FN364C (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x364c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 020h, 000h ; 0x3650
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3659 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh                                  ; 0x365e
        DB 076h, 006h, 0a1h, 024h, 010h, 089h, 046h, 0f6h, 0a1h, 026h, 010h, 089h, 046h, 0f8h, 0a1h, 028h ; 0x3660
        DB 010h, 089h, 046h, 0fah, 0a1h, 02ah, 010h, 089h, 046h, 0fch, 0a1h, 02ch, 010h, 089h, 046h, 0eeh ; 0x3670
        DB 0a1h, 02eh, 010h, 089h, 046h, 0f0h, 0a1h, 030h, 010h, 089h, 046h, 0f2h, 0a1h, 032h, 010h, 089h ; 0x3680
        DB 046h, 0f4h, 0a1h, 034h, 010h, 089h, 046h, 0e6h, 0a1h, 036h, 010h, 089h, 046h, 0e8h, 0a1h, 038h ; 0x3690
        DB 010h, 089h, 046h, 0eah, 0a1h, 03ah, 010h, 089h, 046h, 0ech, 0a1h, 03ch, 010h, 089h, 046h, 0deh ; 0x36a0
        DB 0a1h, 03eh, 010h, 089h, 046h, 0e0h, 0a1h, 040h, 010h, 089h, 046h, 0e2h, 0a1h, 042h, 010h, 089h ; 0x36b0
        DB 046h, 0e4h, 00bh, 0f6h, 07fh, 003h, 0beh, 00ah, 000h, 0ebh, 063h, 029h, 076h, 0e8h, 001h, 076h ; 0x36c0
        DB 0e4h, 029h, 076h, 0fch, 001h, 076h, 0f0h, 016h, 08dh, 046h, 0eeh, 050h, 016h, 08dh, 046h, 0f6h ; 0x36d0
        DB 050h, 0ffh, 036h, 0d4h, 062h, 0ffh, 036h, 0d2h, 062h ; 0x36e0
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x36e9 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h                                  ; 0x36ee
        DB 00ch, 016h, 08dh, 046h, 0deh, 050h, 016h, 08dh, 046h, 0e6h, 050h, 0ffh, 036h, 018h, 063h, 0ffh ; 0x36f0
        DB 036h, 016h, 063h                            ; 0x3700
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x3703 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch, 08bh, 046h, 0eeh, 089h, 046h ; 0x3708
        DB 0f6h, 08bh, 046h, 0f0h, 089h, 046h, 0f8h, 08bh, 046h, 0f2h, 089h, 046h, 0fah, 08bh, 046h, 0f4h ; 0x3710
        DB 089h, 046h, 0fch                            ; 0x3720
        CALL    FAR PTR @Op35_1800$qnv                 ; 0x3723 9a +st3 -> (35,0x1800) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh, 007h, 081h, 07eh ; 0x3728
        DB 0e4h, 080h, 002h, 07ch, 096h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3730
FN373d:
@Op5_373d$qnv:                          ; = FN373D (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x373d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 020h, 000h ; 0x3740
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x374a 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x374f
        DB 08bh, 076h, 006h, 0a1h, 044h, 010h, 089h, 046h, 0f6h, 0a1h, 046h, 010h, 089h, 046h, 0f8h, 0a1h ; 0x3750
        DB 048h, 010h, 089h, 046h, 0fah, 0a1h, 04ah, 010h, 089h, 046h, 0fch, 0a1h, 04ch, 010h, 089h, 046h ; 0x3760
        DB 0eeh, 0a1h, 04eh, 010h, 089h, 046h, 0f0h, 0a1h, 050h, 010h, 089h, 046h, 0f2h, 0a1h, 052h, 010h ; 0x3770
        DB 089h, 046h, 0f4h, 0a1h, 054h, 010h, 089h, 046h, 0e6h, 0a1h, 056h, 010h, 089h, 046h, 0e8h, 0a1h ; 0x3780
        DB 058h, 010h, 089h, 046h, 0eah, 0a1h, 05ah, 010h, 089h, 046h, 0ech, 0a1h, 05ch, 010h, 089h, 046h ; 0x3790
        DB 0deh, 0a1h, 05eh, 010h, 089h, 046h, 0e0h, 0a1h, 060h, 010h, 089h, 046h, 0e2h, 0a1h, 062h, 010h ; 0x37a0
        DB 089h, 046h, 0e4h, 00bh, 0f6h, 07fh, 003h, 0beh, 00ah, 000h, 0ebh, 063h, 001h, 076h, 0ech, 029h ; 0x37b0
        DB 076h, 0e0h, 001h, 076h, 0f8h, 029h, 076h, 0f4h, 016h, 08dh, 046h, 0eeh, 050h, 016h, 08dh, 046h ; 0x37c0
        DB 0f6h, 050h, 0ffh, 036h, 0d4h, 062h, 0ffh, 036h, 0d2h, 062h ; 0x37d0
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x37da 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h                                        ; 0x37df
        DB 0c4h, 00ch, 016h, 08dh, 046h, 0deh, 050h, 016h, 08dh, 046h, 0e6h, 050h, 0ffh, 036h, 018h, 063h ; 0x37e0
        DB 0ffh, 036h, 016h, 063h                      ; 0x37f0
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x37f4 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch, 08bh, 046h, 0eeh, 089h    ; 0x37f9
        DB 046h, 0f6h, 08bh, 046h, 0f0h, 089h, 046h, 0f8h, 08bh, 046h, 0f2h, 089h, 046h, 0fah, 08bh, 046h ; 0x3800
        DB 0f4h, 089h, 046h, 0fch                      ; 0x3810
        CALL    FAR PTR @Op35_1800$qnv                 ; 0x3814 9a +st3 -> (35,0x1800) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh, 006h, 083h    ; 0x3819
        DB 07eh, 0e0h, 000h, 07fh, 097h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3820
FN382d:
@Op5_382d$qnv:                          ; = FN382D (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x382d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 020h, 000h ; 0x3830
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x383a 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x383f
        DB 08bh, 076h, 006h, 0a1h, 064h, 010h, 089h, 046h, 0f6h, 0a1h, 066h, 010h, 089h, 046h, 0f8h, 0a1h ; 0x3840
        DB 068h, 010h, 089h, 046h, 0fah, 0a1h, 06ah, 010h, 089h, 046h, 0fch, 0a1h, 06ch, 010h, 089h, 046h ; 0x3850
        DB 0eeh, 0a1h, 06eh, 010h, 089h, 046h, 0f0h, 0a1h, 070h, 010h, 089h, 046h, 0f2h, 0a1h, 072h, 010h ; 0x3860
        DB 089h, 046h, 0f4h, 0a1h, 074h, 010h, 089h, 046h, 0e6h, 0a1h, 076h, 010h, 089h, 046h, 0e8h, 0a1h ; 0x3870
        DB 078h, 010h, 089h, 046h, 0eah, 0a1h, 07ah, 010h, 089h, 046h, 0ech, 0a1h, 07ch, 010h, 089h, 046h ; 0x3880
        DB 0deh, 0a1h, 07eh, 010h, 089h, 046h, 0e0h, 0a1h, 080h, 010h, 089h, 046h, 0e2h, 0a1h, 082h, 010h ; 0x3890
        DB 089h, 046h, 0e4h, 00bh, 0f6h, 07fh, 003h, 0beh, 00ah, 000h, 0ebh, 063h, 001h, 076h, 0eah, 029h ; 0x38a0
        DB 076h, 0deh, 001h, 076h, 0f6h, 029h, 076h, 0f2h, 016h, 08dh, 046h, 0eeh, 050h, 016h, 08dh, 046h ; 0x38b0
        DB 0f6h, 050h, 0ffh, 036h, 0d4h, 062h, 0ffh, 036h, 0d2h, 062h ; 0x38c0
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x38ca 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h                                        ; 0x38cf
        DB 0c4h, 00ch, 016h, 08dh, 046h, 0deh, 050h, 016h, 08dh, 046h, 0e6h, 050h, 0ffh, 036h, 018h, 063h ; 0x38d0
        DB 0ffh, 036h, 016h, 063h                      ; 0x38e0
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x38e4 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch, 08bh, 046h, 0eeh, 089h    ; 0x38e9
        DB 046h, 0f6h, 08bh, 046h, 0f0h, 089h, 046h, 0f8h, 08bh, 046h, 0f2h, 089h, 046h, 0fah, 08bh, 046h ; 0x38f0
        DB 0f4h, 089h, 046h, 0fch                      ; 0x3900
        CALL    FAR PTR @Op35_1800$qnv                 ; 0x3904 9a +st3 -> (35,0x1800) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh, 006h, 083h    ; 0x3909
        DB 07eh, 0deh, 000h, 07fh, 097h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3910
FN391d:
@Op5_391d$qnv:                          ; = FN391D (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x391d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 020h, 000h ; 0x3920
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x392a 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h                                        ; 0x392f
        DB 08bh, 076h, 006h, 0a1h, 084h, 010h, 089h, 046h, 0f6h, 0a1h, 086h, 010h, 089h, 046h, 0f8h, 0a1h ; 0x3930
        DB 088h, 010h, 089h, 046h, 0fah, 0a1h, 08ah, 010h, 089h, 046h, 0fch, 0a1h, 08ch, 010h, 089h, 046h ; 0x3940
        DB 0eeh, 0a1h, 08eh, 010h, 089h, 046h, 0f0h, 0a1h, 090h, 010h, 089h, 046h, 0f2h, 0a1h, 092h, 010h ; 0x3950
        DB 089h, 046h, 0f4h, 0a1h, 094h, 010h, 089h, 046h, 0e6h, 0a1h, 096h, 010h, 089h, 046h, 0e8h, 0a1h ; 0x3960
        DB 098h, 010h, 089h, 046h, 0eah, 0a1h, 09ah, 010h, 089h, 046h, 0ech, 0a1h, 09ch, 010h, 089h, 046h ; 0x3970
        DB 0deh, 0a1h, 09eh, 010h, 089h, 046h, 0e0h, 0a1h, 0a0h, 010h, 089h, 046h, 0e2h, 0a1h, 0a2h, 010h ; 0x3980
        DB 089h, 046h, 0e4h, 00bh, 0f6h, 07fh, 003h, 0beh, 00ah, 000h, 0ebh, 063h, 029h, 076h, 0e6h, 001h ; 0x3990
        DB 076h, 0e2h, 029h, 076h, 0fah, 001h, 076h, 0eeh, 016h, 08dh, 046h, 0eeh, 050h, 016h, 08dh, 046h ; 0x39a0
        DB 0f6h, 050h, 0ffh, 036h, 0d4h, 062h, 0ffh, 036h, 0d2h, 062h ; 0x39b0
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x39ba 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h                                        ; 0x39bf
        DB 0c4h, 00ch, 016h, 08dh, 046h, 0deh, 050h, 016h, 08dh, 046h, 0e6h, 050h, 0ffh, 036h, 018h, 063h ; 0x39c0
        DB 0ffh, 036h, 016h, 063h                      ; 0x39d0
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x39d4 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch, 08bh, 046h, 0eeh, 089h    ; 0x39d9
        DB 046h, 0f6h, 08bh, 046h, 0f0h, 089h, 046h, 0f8h, 08bh, 046h, 0f2h, 089h, 046h, 0fah, 08bh, 046h ; 0x39e0
        DB 0f4h, 089h, 046h, 0fch                      ; 0x39f0
        CALL    FAR PTR @Op35_1800$qnv                 ; 0x39f4 9a +st3 -> (35,0x1800) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh, 007h, 081h    ; 0x39f9
        DB 07eh, 0e2h, 0e0h, 001h, 07ch, 096h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3a00
FN3a0e:
@Op5_3a0e$qnv:                          ; = FN3A0E (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x3a0e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h ; 0x3a10
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3a1b 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 0a1h, 0a4h, 010h, 089h, 046h, 0f6h, 0a1h, 0a6h, 010h, 089h, 046h, 0f8h ; 0x3a20
        DB 0a1h, 0a8h, 010h, 089h, 046h, 0fah, 0a1h, 0aah, 010h, 089h, 046h, 0fch, 0a1h, 0ach, 010h, 089h ; 0x3a30
        DB 046h, 0eeh, 0a1h, 0aeh, 010h, 089h, 046h, 0f0h, 0a1h, 0b0h, 010h, 089h, 046h, 0f2h, 0a1h, 0b2h ; 0x3a40
        DB 010h, 089h, 046h, 0f4h, 00bh, 0f6h, 07fh, 003h, 0beh, 00ah, 000h, 0ebh, 02bh, 001h, 076h, 0fch ; 0x3a50
        DB 029h, 076h, 0f0h, 016h, 08dh, 046h, 0eeh, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 018h ; 0x3a60
        DB 063h, 0ffh, 036h, 016h, 063h                ; 0x3a70
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x3a75 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x3a7a
        CALL    FAR PTR @Op35_1800$qnv                 ; 0x3a7d 9a +st3 -> (35,0x1800) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh, 006h, 083h, 07eh, 0f0h, 000h, 07fh, 0cfh, 05eh, 08dh ; 0x3a82
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x3a90
FN3a96:
@Op5_3a96$qnv:                          ; = FN3A96 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x3a96
        DB 0b8h, 010h, 000h                            ; 0x3aa0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3aa3 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 0a1h, 0b4h, 010h, 089h ; 0x3aa8
        DB 046h, 0f6h, 0a1h, 0b6h, 010h, 089h, 046h, 0f8h, 0a1h, 0b8h, 010h, 089h, 046h, 0fah, 0a1h, 0bah ; 0x3ab0
        DB 010h, 089h, 046h, 0fch, 0a1h, 0bch, 010h, 089h, 046h, 0eeh, 0a1h, 0beh, 010h, 089h, 046h, 0f0h ; 0x3ac0
        DB 0a1h, 0c0h, 010h, 089h, 046h, 0f2h, 0a1h, 0c2h, 010h, 089h, 046h, 0f4h, 00bh, 0f6h, 07fh, 003h ; 0x3ad0
        DB 0beh, 00ah, 000h, 0ebh, 02bh, 029h, 076h, 0f8h, 001h, 076h, 0f4h, 016h, 08dh, 046h, 0eeh, 050h ; 0x3ae0
        DB 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 018h, 063h, 0ffh, 036h, 016h, 063h ; 0x3af0
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x3afd 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x3b02
        CALL    FAR PTR @Op35_1800$qnv                 ; 0x3b05 9a +st3 -> (35,0x1800) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh, 007h          ; 0x3b0a
        DB 081h, 07eh, 0f4h, 080h, 002h, 07ch, 0ceh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3b10
FN3b1f:
@Op5_3b1f$qnv:                          ; = FN3B1F (the SEG05C wiring public, relay mint law)
        DB 08ch                                        ; 0x3b1f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h ; 0x3b20
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3b2c 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 0a1h, 0c4h, 010h, 089h, 046h, 0f6h, 0a1h, 0c6h, 010h, 089h, 046h ; 0x3b31
        DB 0f8h, 0a1h, 0c8h, 010h, 089h, 046h, 0fah, 0a1h, 0cah, 010h, 089h, 046h, 0fch, 0a1h, 0cch, 010h ; 0x3b40
        DB 089h, 046h, 0eeh, 0a1h, 0ceh, 010h, 089h, 046h, 0f0h, 0a1h, 0d0h, 010h, 089h, 046h, 0f2h, 0a1h ; 0x3b50
        DB 0d2h, 010h, 089h, 046h, 0f4h, 00bh, 0f6h, 07fh, 003h, 0beh, 00ah, 000h, 0ebh, 02bh, 001h, 076h ; 0x3b60
        DB 0fah, 029h, 076h, 0eeh, 016h, 08dh, 046h, 0eeh, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h ; 0x3b70
        DB 018h, 063h, 0ffh, 036h, 016h, 063h          ; 0x3b80
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x3b86 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x3b8b
        CALL    FAR PTR @Op35_1800$qnv                 ; 0x3b8e 9a +st3 -> (35,0x1800) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh, 006h, 083h, 07eh, 0eeh, 000h, 07fh, 0cfh, 05eh ; 0x3b93
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x3ba0

SEG05C  ENDS
        END
