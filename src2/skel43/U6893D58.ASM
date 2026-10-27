; U6893D58.ASM - UNLOCK.EXE ord-5 cell [0x3689,0x3d58) (1743 B of 15985; seg 5 gid 0x1020, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 9b351c050a68d2d8ecd57f311533fff1 fixups 34 span 1743 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x115, (11,*) x6, (17,*) x3, (19,*) x4, (20,*) x4, (21,*) x32, (22,*) x9, (29,*) x5, (31,*) x30, (33,*) x4, (35,*) x19, (36,*) x16, (37,*) x17, (38,*) x12, (4,*) x1, (8,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op5_* set (x30)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG05C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PA2B pad was - between the SEG4C chain's last cell (HC511F3E) and the SEG06C cell (H0000F8); ticket 001-exe-w10bc, the S43PA2B retirement - SEG05C was its only coverage since the W-9 head shrink; DEF ordinal 5 by first appearance); BYTE SEGDEF at the 0x3689 start; mints 10 (the relay mint law: every walked fn start of this side; the EXT43 @Op5_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_00e9$qnv:FAR
        EXTRN   @Op35_17b8$qnv:FAR

        PUBLIC  @Op5_3689$qnv
        PUBLIC  @Op5_36fe$qnv
        PUBLIC  @Op5_3774$qnv
        PUBLIC  @Op5_3865$qnv
        PUBLIC  @Op5_3955$qnv
        PUBLIC  @Op5_3a45$qnv
        PUBLIC  @Op5_3b36$qnv
        PUBLIC  @Op5_3bbe$qnv
        PUBLIC  @Op5_3c47$qnv
        PUBLIC  @Op5_3ccf$qnv

SEG05C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG05C

FN3689:
@Op5_3689$qnv:                          ; = FN3689 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x3689
        DB 01eh, 08eh, 0d8h, 0b8h, 008h, 000h          ; 0x3690
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3696 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 0a1h                ; 0x369b
        DB 002h, 009h, 089h, 046h, 0f6h, 0a1h, 004h, 009h, 089h, 046h, 0f8h, 0a1h, 006h, 009h, 089h, 046h ; 0x36a0
        DB 0fah, 0a1h, 008h, 009h, 089h, 046h, 0fch, 00bh, 0f6h, 07fh, 003h, 0beh, 00ah, 000h, 0ebh, 030h ; 0x36b0
        DB 029h, 076h, 0f8h, 08bh, 046h, 0f8h, 003h, 0c6h, 089h, 046h, 0fch, 016h, 08dh, 046h, 0f6h, 050h ; 0x36c0
        DB 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h ; 0x36d0
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x36dd 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x36e2
        CALL    FAR PTR @Op35_17b8$qnv                 ; 0x36e5 9a +st3 -> (35,0x17b8) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh, 006h          ; 0x36ea
        DB 083h, 07eh, 0f8h, 000h, 07fh, 0cah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x36f0
FN36fe:
@Op5_36fe$qnv:                          ; = FN36FE (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x36fe
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x3700
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x370b 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 0a1h, 00ah, 009h, 089h, 046h, 0f6h, 0a1h, 00ch, 009h, 089h, 046h, 0f8h ; 0x3710
        DB 0a1h, 00eh, 009h, 089h, 046h, 0fah, 0a1h, 010h, 009h, 089h, 046h, 0fch, 00bh, 0f6h, 07fh, 003h ; 0x3720
        DB 0beh, 00ah, 000h, 0ebh, 030h, 001h, 076h, 0fch, 08bh, 046h, 0fch, 02bh, 0c6h, 089h, 046h, 0f8h ; 0x3730
        DB 016h, 08dh, 046h, 0f6h, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h ; 0x3740
        DB 0feh, 059h                                  ; 0x3750
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x3752 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x3757
        CALL    FAR PTR @Op35_17b8$qnv                 ; 0x375a 9a +st3 -> (35,0x17b8) EMITTED
        DB 00ah                                        ; 0x375f
        DB 0c0h, 074h, 002h, 0ebh, 007h, 081h, 07eh, 0fch, 080h, 002h, 07ch, 0c9h, 05eh, 08dh, 066h, 0feh ; 0x3760
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x3770
FN3774:
@Op5_3774$qnv:                          ; = FN3774 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 020h ; 0x3774
        DB 000h                                        ; 0x3780
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3781 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 0a1h, 012h, 009h, 089h, 046h, 0f6h ; 0x3786
        DB 0a1h, 014h, 009h, 089h, 046h, 0f8h, 0a1h, 016h, 009h, 089h, 046h, 0fah, 0a1h, 018h, 009h, 089h ; 0x3790
        DB 046h, 0fch, 0a1h, 01ah, 009h, 089h, 046h, 0eeh, 0a1h, 01ch, 009h, 089h, 046h, 0f0h, 0a1h, 01eh ; 0x37a0
        DB 009h, 089h, 046h, 0f2h, 0a1h, 020h, 009h, 089h, 046h, 0f4h, 0a1h, 022h, 009h, 089h, 046h, 0e6h ; 0x37b0
        DB 0a1h, 024h, 009h, 089h, 046h, 0e8h, 0a1h, 026h, 009h, 089h, 046h, 0eah, 0a1h, 028h, 009h, 089h ; 0x37c0
        DB 046h, 0ech, 0a1h, 02ah, 009h, 089h, 046h, 0deh, 0a1h, 02ch, 009h, 089h, 046h, 0e0h, 0a1h, 02eh ; 0x37d0
        DB 009h, 089h, 046h, 0e2h, 0a1h, 030h, 009h, 089h, 046h, 0e4h, 00bh, 0f6h, 07fh, 003h, 0beh, 00ah ; 0x37e0
        DB 000h, 0ebh, 063h, 029h, 076h, 0e8h, 001h, 076h, 0e4h, 029h, 076h, 0fch, 001h, 076h, 0f0h, 016h ; 0x37f0
        DB 08dh, 046h, 0eeh, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 0bch, 059h, 0ffh, 036h, 0bah ; 0x3800
        DB 059h                                        ; 0x3810
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x3811 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0deh, 050h, 016h, 08dh ; 0x3816
        DB 046h, 0e6h, 050h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h ; 0x3820
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x382b 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch, 08bh, 046h, 0eeh, 089h, 046h, 0f6h, 08bh, 046h, 0f0h, 089h, 046h, 0f8h, 08bh ; 0x3830
        DB 046h, 0f2h, 089h, 046h, 0fah, 08bh, 046h, 0f4h, 089h, 046h, 0fch ; 0x3840
        CALL    FAR PTR @Op35_17b8$qnv                 ; 0x384b 9a +st3 -> (35,0x17b8) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh, 007h, 081h, 07eh, 0e4h, 080h, 002h, 07ch, 096h, 05eh, 08dh, 066h ; 0x3850
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x3860
FN3865:
@Op5_3865$qnv:                          ; = FN3865 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x3865
        DB 020h, 000h                                  ; 0x3870
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3872 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 0a1h, 032h, 009h, 089h, 046h ; 0x3877
        DB 0f6h, 0a1h, 034h, 009h, 089h, 046h, 0f8h, 0a1h, 036h, 009h, 089h, 046h, 0fah, 0a1h, 038h, 009h ; 0x3880
        DB 089h, 046h, 0fch, 0a1h, 03ah, 009h, 089h, 046h, 0eeh, 0a1h, 03ch, 009h, 089h, 046h, 0f0h, 0a1h ; 0x3890
        DB 03eh, 009h, 089h, 046h, 0f2h, 0a1h, 040h, 009h, 089h, 046h, 0f4h, 0a1h, 042h, 009h, 089h, 046h ; 0x38a0
        DB 0e6h, 0a1h, 044h, 009h, 089h, 046h, 0e8h, 0a1h, 046h, 009h, 089h, 046h, 0eah, 0a1h, 048h, 009h ; 0x38b0
        DB 089h, 046h, 0ech, 0a1h, 04ah, 009h, 089h, 046h, 0deh, 0a1h, 04ch, 009h, 089h, 046h, 0e0h, 0a1h ; 0x38c0
        DB 04eh, 009h, 089h, 046h, 0e2h, 0a1h, 050h, 009h, 089h, 046h, 0e4h, 00bh, 0f6h, 07fh, 003h, 0beh ; 0x38d0
        DB 00ah, 000h, 0ebh, 063h, 001h, 076h, 0ech, 029h, 076h, 0e0h, 001h, 076h, 0f8h, 029h, 076h, 0f4h ; 0x38e0
        DB 016h, 08dh, 046h, 0eeh, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 0bch, 059h, 0ffh, 036h ; 0x38f0
        DB 0bah, 059h                                  ; 0x3900
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x3902 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0deh, 050h, 016h ; 0x3907
        DB 08dh, 046h, 0e6h, 050h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h ; 0x3910
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x391c 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch, 08bh, 046h, 0eeh, 089h, 046h, 0f6h, 08bh, 046h, 0f0h, 089h, 046h, 0f8h ; 0x3921
        DB 08bh, 046h, 0f2h, 089h, 046h, 0fah, 08bh, 046h, 0f4h, 089h, 046h, 0fch ; 0x3930
        CALL    FAR PTR @Op35_17b8$qnv                 ; 0x393c 9a +st3 -> (35,0x17b8) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh, 006h, 083h, 07eh, 0e0h, 000h, 07fh, 097h, 05eh, 08dh, 066h ; 0x3941
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x3950
FN3955:
@Op5_3955$qnv:                          ; = FN3955 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x3955
        DB 020h, 000h                                  ; 0x3960
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3962 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 0a1h, 052h, 009h, 089h, 046h ; 0x3967
        DB 0f6h, 0a1h, 054h, 009h, 089h, 046h, 0f8h, 0a1h, 056h, 009h, 089h, 046h, 0fah, 0a1h, 058h, 009h ; 0x3970
        DB 089h, 046h, 0fch, 0a1h, 05ah, 009h, 089h, 046h, 0eeh, 0a1h, 05ch, 009h, 089h, 046h, 0f0h, 0a1h ; 0x3980
        DB 05eh, 009h, 089h, 046h, 0f2h, 0a1h, 060h, 009h, 089h, 046h, 0f4h, 0a1h, 062h, 009h, 089h, 046h ; 0x3990
        DB 0e6h, 0a1h, 064h, 009h, 089h, 046h, 0e8h, 0a1h, 066h, 009h, 089h, 046h, 0eah, 0a1h, 068h, 009h ; 0x39a0
        DB 089h, 046h, 0ech, 0a1h, 06ah, 009h, 089h, 046h, 0deh, 0a1h, 06ch, 009h, 089h, 046h, 0e0h, 0a1h ; 0x39b0
        DB 06eh, 009h, 089h, 046h, 0e2h, 0a1h, 070h, 009h, 089h, 046h, 0e4h, 00bh, 0f6h, 07fh, 003h, 0beh ; 0x39c0
        DB 00ah, 000h, 0ebh, 063h, 001h, 076h, 0eah, 029h, 076h, 0deh, 001h, 076h, 0f6h, 029h, 076h, 0f2h ; 0x39d0
        DB 016h, 08dh, 046h, 0eeh, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 0bch, 059h, 0ffh, 036h ; 0x39e0
        DB 0bah, 059h                                  ; 0x39f0
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x39f2 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0deh, 050h, 016h ; 0x39f7
        DB 08dh, 046h, 0e6h, 050h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h ; 0x3a00
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x3a0c 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch, 08bh, 046h, 0eeh, 089h, 046h, 0f6h, 08bh, 046h, 0f0h, 089h, 046h, 0f8h ; 0x3a11
        DB 08bh, 046h, 0f2h, 089h, 046h, 0fah, 08bh, 046h, 0f4h, 089h, 046h, 0fch ; 0x3a20
        CALL    FAR PTR @Op35_17b8$qnv                 ; 0x3a2c 9a +st3 -> (35,0x17b8) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh, 006h, 083h, 07eh, 0deh, 000h, 07fh, 097h, 05eh, 08dh, 066h ; 0x3a31
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x3a40
FN3a45:
@Op5_3a45$qnv:                          ; = FN3A45 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x3a45
        DB 020h, 000h                                  ; 0x3a50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3a52 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 0a1h, 072h, 009h, 089h, 046h ; 0x3a57
        DB 0f6h, 0a1h, 074h, 009h, 089h, 046h, 0f8h, 0a1h, 076h, 009h, 089h, 046h, 0fah, 0a1h, 078h, 009h ; 0x3a60
        DB 089h, 046h, 0fch, 0a1h, 07ah, 009h, 089h, 046h, 0eeh, 0a1h, 07ch, 009h, 089h, 046h, 0f0h, 0a1h ; 0x3a70
        DB 07eh, 009h, 089h, 046h, 0f2h, 0a1h, 080h, 009h, 089h, 046h, 0f4h, 0a1h, 082h, 009h, 089h, 046h ; 0x3a80
        DB 0e6h, 0a1h, 084h, 009h, 089h, 046h, 0e8h, 0a1h, 086h, 009h, 089h, 046h, 0eah, 0a1h, 088h, 009h ; 0x3a90
        DB 089h, 046h, 0ech, 0a1h, 08ah, 009h, 089h, 046h, 0deh, 0a1h, 08ch, 009h, 089h, 046h, 0e0h, 0a1h ; 0x3aa0
        DB 08eh, 009h, 089h, 046h, 0e2h, 0a1h, 090h, 009h, 089h, 046h, 0e4h, 00bh, 0f6h, 07fh, 003h, 0beh ; 0x3ab0
        DB 00ah, 000h, 0ebh, 063h, 029h, 076h, 0e6h, 001h, 076h, 0e2h, 029h, 076h, 0fah, 001h, 076h, 0eeh ; 0x3ac0
        DB 016h, 08dh, 046h, 0eeh, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 0bch, 059h, 0ffh, 036h ; 0x3ad0
        DB 0bah, 059h                                  ; 0x3ae0
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x3ae2 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0deh, 050h, 016h ; 0x3ae7
        DB 08dh, 046h, 0e6h, 050h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h ; 0x3af0
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x3afc 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch, 08bh, 046h, 0eeh, 089h, 046h, 0f6h, 08bh, 046h, 0f0h, 089h, 046h, 0f8h ; 0x3b01
        DB 08bh, 046h, 0f2h, 089h, 046h, 0fah, 08bh, 046h, 0f4h, 089h, 046h, 0fch ; 0x3b10
        CALL    FAR PTR @Op35_17b8$qnv                 ; 0x3b1c 9a +st3 -> (35,0x17b8) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh, 007h, 081h, 07eh, 0e2h, 0e0h, 001h, 07ch, 096h, 05eh, 08dh ; 0x3b21
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x3b30
FN3b36:
@Op5_3b36$qnv:                          ; = FN3B36 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x3b36
        DB 0b8h, 010h, 000h                            ; 0x3b40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3b43 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 0a1h, 092h, 009h, 089h ; 0x3b48
        DB 046h, 0f6h, 0a1h, 094h, 009h, 089h, 046h, 0f8h, 0a1h, 096h, 009h, 089h, 046h, 0fah, 0a1h, 098h ; 0x3b50
        DB 009h, 089h, 046h, 0fch, 0a1h, 09ah, 009h, 089h, 046h, 0eeh, 0a1h, 09ch, 009h, 089h, 046h, 0f0h ; 0x3b60
        DB 0a1h, 09eh, 009h, 089h, 046h, 0f2h, 0a1h, 0a0h, 009h, 089h, 046h, 0f4h, 00bh, 0f6h, 07fh, 003h ; 0x3b70
        DB 0beh, 00ah, 000h, 0ebh, 02bh, 001h, 076h, 0fch, 029h, 076h, 0f0h, 016h, 08dh, 046h, 0eeh, 050h ; 0x3b80
        DB 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h ; 0x3b90
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x3b9d 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x3ba2
        CALL    FAR PTR @Op35_17b8$qnv                 ; 0x3ba5 9a +st3 -> (35,0x17b8) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh, 006h          ; 0x3baa
        DB 083h, 07eh, 0f0h, 000h, 07fh, 0cfh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3bb0
FN3bbe:
@Op5_3bbe$qnv:                          ; = FN3BBE (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x3bbe
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h ; 0x3bc0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3bcb 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 0a1h, 0a2h, 009h, 089h, 046h, 0f6h, 0a1h, 0a4h, 009h, 089h, 046h, 0f8h ; 0x3bd0
        DB 0a1h, 0a6h, 009h, 089h, 046h, 0fah, 0a1h, 0a8h, 009h, 089h, 046h, 0fch, 0a1h, 0aah, 009h, 089h ; 0x3be0
        DB 046h, 0eeh, 0a1h, 0ach, 009h, 089h, 046h, 0f0h, 0a1h, 0aeh, 009h, 089h, 046h, 0f2h, 0a1h, 0b0h ; 0x3bf0
        DB 009h, 089h, 046h, 0f4h, 00bh, 0f6h, 07fh, 003h, 0beh, 00ah, 000h, 0ebh, 02bh, 029h, 076h, 0f8h ; 0x3c00
        DB 001h, 076h, 0f4h, 016h, 08dh, 046h, 0eeh, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 000h ; 0x3c10
        DB 05ah, 0ffh, 036h, 0feh, 059h                ; 0x3c20
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x3c25 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x3c2a
        CALL    FAR PTR @Op35_17b8$qnv                 ; 0x3c2d 9a +st3 -> (35,0x17b8) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh, 007h, 081h, 07eh, 0f4h, 080h, 002h, 07ch, 0ceh, 05eh ; 0x3c32
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x3c40
FN3c47:
@Op5_3c47$qnv:                          ; = FN3C47 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x3c47
        DB 0d8h, 0b8h, 010h, 000h                      ; 0x3c50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3c54 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 0a1h, 0b2h, 009h    ; 0x3c59
        DB 089h, 046h, 0f6h, 0a1h, 0b4h, 009h, 089h, 046h, 0f8h, 0a1h, 0b6h, 009h, 089h, 046h, 0fah, 0a1h ; 0x3c60
        DB 0b8h, 009h, 089h, 046h, 0fch, 0a1h, 0bah, 009h, 089h, 046h, 0eeh, 0a1h, 0bch, 009h, 089h, 046h ; 0x3c70
        DB 0f0h, 0a1h, 0beh, 009h, 089h, 046h, 0f2h, 0a1h, 0c0h, 009h, 089h, 046h, 0f4h, 00bh, 0f6h, 07fh ; 0x3c80
        DB 003h, 0beh, 00ah, 000h, 0ebh, 02bh, 001h, 076h, 0fah, 029h, 076h, 0eeh, 016h, 08dh, 046h, 0eeh ; 0x3c90
        DB 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h ; 0x3ca0
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x3cae 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x3cb3
        CALL    FAR PTR @Op35_17b8$qnv                 ; 0x3cb6 9a +st3 -> (35,0x17b8) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh                ; 0x3cbb
        DB 006h, 083h, 07eh, 0eeh, 000h, 07fh, 0cfh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3cc0
FN3ccf:
@Op5_3ccf$qnv:                          ; = FN3CCF (the SEG05C wiring public, relay mint law)
        DB 08ch                                        ; 0x3ccf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h ; 0x3cd0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3cdc 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 0a1h, 0c2h, 009h, 089h, 046h, 0f6h, 0a1h, 0c4h, 009h, 089h, 046h ; 0x3ce1
        DB 0f8h, 0a1h, 0c6h, 009h, 089h, 046h, 0fah, 0a1h, 0c8h, 009h, 089h, 046h, 0fch, 0a1h, 0cah, 009h ; 0x3cf0
        DB 089h, 046h, 0eeh, 0a1h, 0cch, 009h, 089h, 046h, 0f0h, 0a1h, 0ceh, 009h, 089h, 046h, 0f2h, 0a1h ; 0x3d00
        DB 0d0h, 009h, 089h, 046h, 0f4h, 00bh, 0f6h, 07fh, 003h, 0beh, 00ah, 000h, 0ebh, 02bh, 029h, 076h ; 0x3d10
        DB 0f6h, 001h, 076h, 0f2h, 016h, 08dh, 046h, 0eeh, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h ; 0x3d20
        DB 000h, 05ah, 0ffh, 036h, 0feh, 059h          ; 0x3d30
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x3d36 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x3d3b
        CALL    FAR PTR @Op35_17b8$qnv                 ; 0x3d3e 9a +st3 -> (35,0x17b8) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh, 007h, 081h, 07eh, 0f2h, 0e0h, 001h, 07ch, 0ceh ; 0x3d43
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3d50

SEG05C  ENDS
        END
