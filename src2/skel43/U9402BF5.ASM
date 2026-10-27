; U9402BF5.ASM - UNLOCK.EXE ord-5 cell [0x2940,0x2bf5) (693 B of 15985; seg 5 gid 0x1020, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 095bb37a4b35a0fd5a33cf05d1f56344 fixups 14 span 693 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x115, (11,*) x6, (17,*) x3, (19,*) x4, (20,*) x4, (21,*) x32, (22,*) x9, (29,*) x5, (31,*) x30, (33,*) x4, (35,*) x19, (36,*) x16, (37,*) x17, (38,*) x12, (4,*) x1, (8,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op5_* set (x30)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG05C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PA2B pad was - between the SEG4C chain's last cell (HC511F3E) and the SEG06C cell (H0000F8); ticket 001-exe-w10bc, the S43PA2B retirement - SEG05C was its only coverage since the W-9 head shrink; DEF ordinal 5 by first appearance); WORD SEGDEF at the 0x2940 start; mints 11 (the relay mint law: every walked fn start of this side; the EXT43 @Op5_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_00e9$qnv:FAR
        EXTRN   @Op31_4ed5$qnv:FAR
        EXTRN   @Op35_17b8$qnv:FAR

        PUBLIC  @Op5_2940$qnv
        PUBLIC  @Op5_297d$qnv
        PUBLIC  @Op5_29d5$qnv
        PUBLIC  @Op5_29f3$qnv
        PUBLIC  @Op5_2a45$qnv
        PUBLIC  @Op5_2a61$qnv
        PUBLIC  @Op5_2aaf$qnv
        PUBLIC  @Op5_2ae9$qnv
        PUBLIC  @Op5_2b1d$qnv
        PUBLIC  @Op5_2b4f$qnv
        PUBLIC  @Op5_2b85$qnv

SEG05C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG05C

FN2940:
@Op5_2940$qnv:                          ; = FN2940 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2940
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x294c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 014h, 000h, 074h, 01bh, 066h, 0ffh, 076h, 00ah ; 0x2951
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; 0x2960
        CALL    FAR PTR @Op31_4ed5$qnv                 ; 0x296b 9a +st3 -> (31,0x4ed5) EMITTED
        DB 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x2970
FN297d:
@Op5_297d$qnv:                          ; = FN297D (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x297d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2980
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2989 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h                                  ; 0x298e
        DB 03eh, 0d0h, 008h, 000h, 074h, 03bh, 06ah, 000h, 0ffh, 036h, 0d2h, 008h, 0ffh, 036h, 0d0h, 008h ; 0x2990
        DB 00eh, 0e8h, 093h, 0fdh, 083h, 0c4h, 006h, 080h, 07eh, 006h, 000h, 074h, 01bh, 0ffh, 036h, 034h ; 0x29a0
        DB 04dh, 0ffh, 036h, 038h, 04dh, 0ffh, 036h, 036h, 04dh, 0ffh, 036h, 0d2h, 008h, 0ffh, 036h, 0d0h ; 0x29b0
        DB 008h, 00eh, 0e8h, 0f0h, 0f4h, 083h, 0c4h, 00ah, 066h, 0c7h, 006h, 0d0h, 008h, 000h, 000h, 000h ; 0x29c0
        DB 000h, 01fh, 05dh, 04dh, 0cbh                ; 0x29d0
FN29d5:
@Op5_29d5$qnv:                          ; = FN29D5 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x29d5
        DB 0c0h                                        ; 0x29e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x29e1 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h, 00eh, 0e8h, 091h, 0ffh, 083h, 0c4h, 002h, 01fh ; 0x29e6; e8 -> 0x297d intra-cell
        DB 05dh, 04dh, 0cbh                            ; 0x29f0
FN29f3:
@Op5_29f3$qnv:                          ; = FN29F3 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x29f3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x29ff 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 03bh, 006h, 0d0h, 008h, 074h, 032h, 00eh ; 0x2a04
        DB 0e8h, 0c2h, 0ffh, 066h, 083h, 07eh, 006h, 000h, 074h, 027h, 066h, 08bh, 046h, 006h, 066h, 0a3h ; 0x2a10; e8 -> 0x29d5 intra-cell
        DB 0d0h, 008h, 066h, 08bh, 046h, 00ah, 066h, 0a3h, 036h, 04dh, 08bh, 046h, 00eh, 0a3h, 034h, 04dh ; 0x2a20
        DB 06ah, 001h, 0ffh, 036h, 0d2h, 008h, 0ffh, 036h, 0d0h, 008h, 00eh, 0e8h, 0f9h, 0fch, 083h, 0c4h ; 0x2a30
        DB 006h, 01fh, 05dh, 04dh, 0cbh                ; 0x2a40
FN2a45:
@Op5_2a45$qnv:                          ; = FN2A45 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x2a45
        DB 0c0h                                        ; 0x2a50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2a51 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 016h, 0d2h, 008h, 0a1h, 0d0h, 008h, 01fh, 05dh, 04dh ; 0x2a56
        DB 0cbh                                        ; 0x2a60
FN2a61:
@Op5_2a61$qnv:                          ; = FN2A61 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2a61
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2a6d 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 0d0h, 008h, 000h, 074h, 02fh, 066h, 0a1h, 0d0h, 008h, 066h, 03bh ; 0x2a72
        DB 046h, 006h, 075h, 021h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh ; 0x2a80
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0dfh, 0fch, 083h, 0c4h, 010h, 0b0h ; 0x2a90
        DB 001h, 01fh, 05dh, 04dh, 0cbh, 00eh, 0e8h, 02ch, 0ffh, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x2aa0; e8 -> 0x29d5 intra-cell
FN2aaf:
@Op5_2aaf$qnv:                          ; = FN2AAF (the SEG05C wiring public, relay mint law)
        DB 08ch                                        ; 0x2aaf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2ab0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2abb 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 0d0h, 008h, 000h, 074h, 01bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h ; 0x2ac0
        DB 0d2h, 008h, 0ffh, 036h, 0d0h, 008h, 00eh, 0e8h, 0a9h, 0fdh, 083h, 0c4h, 008h, 0b0h, 001h, 01fh ; 0x2ad0
        DB 05dh, 04dh, 0cbh, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x2ae0
FN2ae9:
@Op5_2ae9$qnv:                          ; = FN2AE9 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x2ae9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x2af0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2af5 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 0d0h, 008h, 000h          ; 0x2afa
        DB 074h, 015h, 0ffh, 036h, 0d2h, 008h, 0ffh, 036h, 0d0h, 008h, 00eh, 0e8h, 0b6h, 0fdh, 083h, 0c4h ; 0x2b00
        DB 004h, 0b0h, 001h, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x2b10
FN2b1d:
@Op5_2b1d$qnv:                          ; = FN2B1D (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x2b1d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2b20
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2b29 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h                                  ; 0x2b2e
        DB 03eh, 0d0h, 008h, 000h, 074h, 015h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 0d2h, 008h ; 0x2b30
        DB 0ffh, 036h, 0d0h, 008h, 00eh, 0e8h, 0bfh, 0fdh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x2b40
FN2b4f:
@Op5_2b4f$qnv:                          ; = FN2B4F (the SEG05C wiring public, relay mint law)
        DB 08ch                                        ; 0x2b4f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2b50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2b5b 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 0d0h, 008h, 000h, 074h, 017h, 066h, 0ffh, 076h, 006h, 0ffh, 036h, 0d2h, 008h ; 0x2b60
        DB 0ffh, 036h, 0d0h, 008h, 00eh, 0e8h, 0c8h, 0fdh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh, 0b0h ; 0x2b70; e8 -> 0x2940 intra-cell
        DB 000h, 01fh, 05dh, 04dh, 0cbh                ; 0x2b80
FN2b85:
@Op5_2b85$qnv:                          ; = FN2B85 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x2b85
        DB 008h, 000h                                  ; 0x2b90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x2b92 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 0a1h, 0eah, 008h, 089h, 046h ; 0x2b97
        DB 0f6h, 0a1h, 0ech, 008h, 089h, 046h, 0f8h, 0a1h, 0eeh, 008h, 089h, 046h, 0fah, 0a1h, 0f0h, 008h ; 0x2ba0
        DB 089h, 046h, 0fch, 00bh, 0f6h, 07fh, 003h, 0beh, 00ah, 000h, 0ebh, 02bh, 029h, 076h, 0f8h, 001h ; 0x2bb0
        DB 076h, 0fch, 016h, 08dh, 046h, 0f6h, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 036h, 000h, 05ah ; 0x2bc0
        DB 0ffh, 036h, 0feh, 059h                      ; 0x2bd0
        CALL    FAR PTR @Op21_00e9$qnv                 ; 0x2bd4 9a +st3 -> (21,0x00e9) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x2bd9
        CALL    FAR PTR @Op35_17b8$qnv                 ; 0x2bdc 9a +st3 -> (35,0x17b8) EMITTED
        DB 00ah, 0c0h, 074h, 002h, 0ebh, 006h, 083h, 07eh, 0f8h, 000h, 07fh, 0cfh, 05eh, 08dh, 066h ; 0x2be1
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x2bf0

SEG05C  ENDS
        END
