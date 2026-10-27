; UA7510C9.ASM - UNLOCK.EXE ord-5 cell [0x0a75,0x10c9) (1620 B of 15985; seg 5 gid 0x1020, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 c646266c90fce752c9392758d94bf73e fixups 28 span 1620 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x115, (11,*) x6, (17,*) x3, (19,*) x4, (20,*) x4, (21,*) x32, (22,*) x9, (29,*) x5, (31,*) x30, (33,*) x4, (35,*) x19, (36,*) x16, (37,*) x17, (38,*) x12, (4,*) x1, (8,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op5_* set (x30)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG05C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PA2B pad was - between the SEG4C chain's last cell (HC511F3E) and the SEG06C cell (H0000F8); ticket 001-exe-w10bc, the S43PA2B retirement - SEG05C was its only coverage since the W-9 head shrink; DEF ordinal 5 by first appearance); BYTE SEGDEF at the 0x0a75 start; mints 10 (the relay mint law: every walked fn start of this side; the EXT43 @Op5_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_1ac5$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op20_0e39$qnv:FAR
        EXTRN   @Op21_030f$qnv:FAR
        EXTRN   @Op21_0378$qnv:FAR
        EXTRN   @Op22_03b1$qnv:FAR
        EXTRN   @Op29_0cc1$qnv:FAR
        EXTRN   @Op31_3e08$qnv:FAR
        EXTRN   @Op33_0073$qnv:FAR
        EXTRN   @Op36_0c32$qnv:FAR
        EXTRN   @Op36_0d34$qnv:FAR
        EXTRN   @Op36_0de0$qnv:FAR
        EXTRN   @Op36_0ed5$qnv:FAR
        EXTRN   @Op37_0fe6$qnv:FAR

        PUBLIC  @Op5_0a75$qnv
        PUBLIC  @Op5_0a99$qnv
        PUBLIC  @Op5_0b01$qnv
        PUBLIC  @Op5_0b71$qnv
        PUBLIC  @Op5_0bf6$qnv
        PUBLIC  @Op5_0c15$qnv
        PUBLIC  @Op5_0c86$qnv
        PUBLIC  @Op5_0ca3$qnv
        PUBLIC  @Op5_0eb7$qnv
        PUBLIC  @Op5_10b0$qnv

SEG05C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG05C

FN0a75:
@Op5_0a75$qnv:                          ; = FN0A75 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0a75
        DB 0c0h                                        ; 0x0a80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a81 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 0feh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x0a86
        DB 0a0h, 0ffh, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x0a90
FN0a99:
@Op5_0a99$qnv:                          ; = FN0A99 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0a99
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0aa0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0aa5 9a +st3 -> (1,0x41cb) EMITTED
        DB 00eh, 0e8h, 065h, 0fbh, 00ah, 0c0h          ; 0x0aaa
        DB 074h, 04bh, 01eh, 068h, 030h, 04dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 050h ; 0x0ab0
        DB 018h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 066h, 0a1h, 030h, 04dh, 066h, 026h, 089h, 007h, 0c4h ; 0x0ac0
        DB 01eh, 030h, 04dh, 066h, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 004h ; 0x0ad0
        DB 0c4h, 01eh, 030h, 04dh, 026h, 0c4h, 05fh, 004h, 066h, 08bh, 046h, 006h, 066h, 026h, 089h, 007h ; 0x0ae0
        DB 0c4h, 01eh, 030h, 04dh, 066h, 08bh, 046h, 006h, 066h, 026h, 089h, 047h, 004h, 01fh, 05dh, 04dh ; 0x0af0
        DB 0cbh                                        ; 0x0b00
FN0b01:
@Op5_0b01$qnv:                          ; = FN0B01 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0b01
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b0d 9a +st3 -> (1,0x41cb) EMITTED
        DB 00eh, 0e8h, 0fdh, 0fah, 00ah, 0c0h, 074h, 053h, 01eh, 068h, 030h, 04dh, 0ffh, 076h ; 0x0b12
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0e8h, 017h, 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 066h ; 0x0b20
        DB 0a1h, 030h, 04dh, 066h, 026h, 089h, 007h, 0c4h, 01eh, 030h, 04dh, 066h, 026h, 08bh, 047h, 004h ; 0x0b30
        DB 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 004h, 0c4h, 01eh, 030h, 04dh, 026h, 0c4h, 05fh, 004h ; 0x0b40
        DB 066h, 08bh, 046h, 006h, 066h, 026h, 089h, 007h, 0c4h, 01eh, 030h, 04dh, 066h, 08bh, 046h, 006h ; 0x0b50
        DB 066h, 026h, 089h, 047h, 004h, 066h, 08bh, 046h, 006h, 066h, 0a3h, 030h, 04dh, 01fh, 05dh, 04dh ; 0x0b60
        DB 0cbh                                        ; 0x0b70
FN0b71:
@Op5_0b71$qnv:                          ; = FN0B71 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0b71
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b7d 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 0e8h, 04dh, 000h, 074h, 010h, 066h, 08bh, 046h, 006h, 066h, 03bh ; 0x0b82; e8 -> 0x0bd5 intra-cell
        DB 006h, 0e8h, 04dh, 075h, 005h, 0c6h, 006h, 0ech, 04dh, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x0b90
        DB 022h, 026h, 0ffh, 077h, 020h                ; 0x0ba0
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x0ba5 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 066h, 06ah, 000h          ; 0x0baa
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h ; 0x0bb0
        CALL    FAR PTR @Op22_03b1$qnv                 ; 0x0bbb 9a +st3 -> (22,0x03b1) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01eh, 000h, 000h, 0c4h, 05eh, 006h, 026h ; 0x0bc0
        DB 0c7h, 047h, 01ch, 000h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 09ah, 0fbh, 083h ; 0x0bd0
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 02fh, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h ; 0x0be0
        DB 031h, 001h, 01fh, 05dh, 04dh, 0cbh          ; 0x0bf0
FN0bf6:
@Op5_0bf6$qnv:                          ; = FN0BF6 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0bf6
        DB 033h, 0c0h                                  ; 0x0c00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c02 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h ; 0x0c07
        DB 032h, 01fh, 05dh, 04dh, 0cbh                ; 0x0c10
FN0c15:
@Op5_0c15$qnv:                          ; = FN0C15 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0c15
        DB 0c0h                                        ; 0x0c20
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c21 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 016h, 01eh, 068h, 0d4h ; 0x0c26
        DB 008h, 0ffh, 036h, 000h, 05ah, 0ffh, 036h, 0feh, 059h ; 0x0c30
        CALL    FAR PTR @Op20_0e39$qnv                 ; 0x0c39 9a +st3 -> (20,0x0e39) EMITTED
        DB 083h, 0c4h                                  ; 0x0c3e
        DB 008h, 0ebh, 03ah, 01eh, 068h, 0d4h, 008h    ; 0x0c40
        CALL    FAR PTR @Op36_0ed5$qnv                 ; 0x0c47 9a +st3 -> (36,0x0ed5) EMITTED
        DB 083h, 0c4h, 004h, 00ah                      ; 0x0c4c
        DB 0c0h, 074h, 014h, 01eh, 068h, 0d4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0b9h, 008h, 000h ; 0x0c50
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0c60 9a +st3 -> (1,0x480f) EMITTED
        DB 0ebh, 016h, 01eh, 068h, 0d4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0c65
        DB 006h, 01eh, 068h, 0d4h, 008h                ; 0x0c70
        CALL    FAR PTR @Op36_0d34$qnv                 ; 0x0c75 9a +st3 -> (36,0x0d34) EMITTED
        DB 083h, 0c4h, 00ch, 0c6h, 006h, 0dch          ; 0x0c7a
        DB 008h, 001h, 01fh, 05dh, 04dh, 0cbh          ; 0x0c80
FN0c86:
@Op5_0c86$qnv:                          ; = FN0C86 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0c86
        DB 033h, 0c0h                                  ; 0x0c90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c92 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 007h, 000h, 000h, 01fh ; 0x0c97
        DB 05dh, 04dh, 0cbh                            ; 0x0ca0
FN0ca3:
@Op5_0ca3$qnv:                          ; = FN0CA3 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h ; 0x0ca3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0cb0 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0bfh, 0ffh, 0ffh, 083h, 07eh, 00eh, 000h, 07ch, 024h ; 0x0cb5
        DB 033h, 0f6h, 0ebh, 018h, 08bh, 0c6h, 06bh, 0c0h, 00eh, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 08bh ; 0x0cc0
        DB 047h, 002h, 03bh, 046h, 00eh, 075h, 004h, 08bh, 0feh, 0ebh, 009h, 046h, 0c4h, 05eh, 006h, 026h ; 0x0cd0
        DB 039h, 037h, 07fh, 0e0h, 083h, 0ffh, 0ffh, 075h, 017h, 0c4h, 05eh, 006h, 026h, 083h, 03fh, 064h ; 0x0ce0
        DB 07ch, 00eh, 01eh, 068h, 006h, 00ah          ; 0x0cf0
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x0cf6 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 033h, 0ffh                ; 0x0cfb
        DB 083h, 0ffh, 0ffh, 075h, 056h, 0c4h, 05eh, 006h, 026h, 08bh, 03fh, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x0d00
        DB 007h, 08bh, 0c7h, 06bh, 0c0h, 00eh, 0c4h, 05eh, 006h, 003h, 0d8h, 08bh, 046h, 00eh, 026h, 089h ; 0x0d10
        DB 047h, 002h, 08bh, 0c7h, 06bh, 0c0h, 00eh, 08bh, 056h, 006h, 003h, 0d0h, 083h, 0c2h, 004h, 0ffh ; 0x0d20
        DB 076h, 008h, 052h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0b9h, 008h, 000h ; 0x0d30
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0d3c 9a +st3 -> (1,0x480f) EMITTED
        DB 08bh, 0c7h, 06bh, 0c0h, 00eh, 0c4h, 05eh, 006h, 003h, 0d8h, 08bh, 046h, 012h, 08bh, 056h ; 0x0d41
        DB 010h, 026h, 089h, 047h, 00eh, 026h, 089h, 057h, 00ch, 0ebh, 046h, 08bh, 0c7h, 06bh, 0c0h, 00eh ; 0x0d50
        DB 08bh, 056h, 006h, 003h, 0d0h, 083h, 0c2h, 004h, 0ffh, 076h, 008h, 052h, 08bh, 0c7h, 06bh, 0c0h ; 0x0d60
        DB 00eh, 08bh, 056h, 006h, 003h, 0d0h, 083h, 0c2h, 004h, 0ffh, 076h, 008h, 052h, 0ffh, 076h, 00ch ; 0x0d70
        DB 0ffh, 076h, 00ah                            ; 0x0d80
        CALL    FAR PTR @Op33_0073$qnv                 ; 0x0d83 9a +st3 -> (33,0x0073) EMITTED
        DB 083h, 0c4h, 00ch, 08bh, 0c7h, 06bh, 0c0h, 00eh ; 0x0d88
        DB 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h, 00eh, 000h, 000h, 026h, 0c7h, 047h, 00ch, 000h ; 0x0d90
        DB 000h, 0c6h, 046h, 0f5h, 000h, 033h, 0f6h, 0e9h, 0f2h, 000h, 03bh, 0f7h, 00fh, 084h, 0ebh, 000h ; 0x0da0
        DB 08bh, 0c6h, 06bh, 0c0h, 00eh, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 083h, 07fh, 002h, 0feh, 00fh ; 0x0db0
        DB 084h, 0d8h, 000h, 016h, 08dh, 046h, 0f6h, 050h, 08bh, 0c7h, 06bh, 0c0h, 00eh, 08bh, 056h, 006h ; 0x0dc0
        DB 003h, 0d0h, 083h, 0c2h, 004h, 0ffh, 076h, 008h, 052h, 08bh, 0c6h, 06bh, 0c0h, 00eh, 08bh, 056h ; 0x0dd0
        DB 006h, 003h, 0d0h, 083h, 0c2h, 004h, 0ffh, 076h, 008h, 052h ; 0x0de0
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x0dea 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h                                        ; 0x0def
        DB 0c4h, 00ch, 00ah, 0c0h, 00fh, 084h, 0a3h, 000h, 08bh, 0c7h, 06bh, 0c0h, 00eh, 08bh, 056h, 006h ; 0x0df0
        DB 003h, 0d0h, 083h, 0c2h, 004h, 0ffh, 076h, 008h, 052h, 08bh, 0c7h, 06bh, 0c0h, 00eh, 08bh, 056h ; 0x0e00
        DB 006h, 003h, 0d0h, 083h, 0c2h, 004h, 0ffh, 076h, 008h, 052h, 08bh, 0c6h, 06bh, 0c0h, 00eh, 08bh ; 0x0e10
        DB 056h, 006h, 003h, 0d0h, 083h, 0c2h, 004h, 0ffh, 076h, 008h, 052h ; 0x0e20
        CALL    FAR PTR @Op33_0073$qnv                 ; 0x0e2b 9a +st3 -> (33,0x0073) EMITTED
        DB 083h, 0c4h, 00ch, 08bh, 0c7h, 06bh, 0c0h, 00eh, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 0c7h, 047h ; 0x0e30
        DB 00eh, 000h, 000h, 026h, 0c7h, 047h, 00ch, 000h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 048h ; 0x0e40
        DB 03bh, 0c6h, 074h, 03bh, 08bh, 0c6h, 06bh, 0c0h, 00eh, 08bh, 056h, 006h, 003h, 0d0h, 083h, 0c2h ; 0x0e50
        DB 002h, 0ffh, 076h, 008h, 052h, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 06bh, 0c0h, 00eh, 08bh, 056h ; 0x0e60
        DB 006h, 003h, 0d0h, 083h, 0c2h, 0f4h, 0ffh, 076h, 008h, 052h, 0b9h, 00eh, 000h ; 0x0e70
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0e7d 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08bh, 007h, 048h, 03bh, 0c7h, 075h, 002h, 08bh, 0feh, 0c4h ; 0x0e82
        DB 05eh, 006h, 026h, 0ffh, 00fh, 0c6h, 046h, 0f5h, 001h, 0ebh, 00bh, 046h, 0c4h, 05eh, 006h, 026h ; 0x0e90
        DB 039h, 037h, 00fh, 08fh, 004h, 0ffh, 080h, 07eh, 0f5h, 000h, 00fh, 085h, 0f3h, 0feh, 05fh, 05eh ; 0x0ea0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0eb0
FN0eb7:
@Op5_0eb7$qnv:                          ; = FN0EB7 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0eb7
        DB 0d8h, 0b8h, 090h, 005h                      ; 0x0ec0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ec4 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 080h, 03eh, 0dch, 008h, 000h, 00fh    ; 0x0ec9
        DB 084h, 0c6h, 001h                            ; 0x0ed0
        CALL    FAR PTR @Op21_0378$qnv                 ; 0x0ed3 9a +st3 -> (21,0x0378) EMITTED
        DB 016h, 08dh, 086h, 06eh, 0fah, 050h, 00eh, 0e8h ; 0x0ed8; e8 -> 0x0c86 intra-cell
        DB 0a4h, 0fdh, 083h, 0c4h, 004h, 01eh, 068h, 0d4h, 008h ; 0x0ee0
        CALL    FAR PTR @Op36_0ed5$qnv                 ; 0x0ee9 9a +st3 -> (36,0x0ed5) EMITTED
        DB 083h, 0c4h                                  ; 0x0eee
        DB 004h, 00ah, 0c0h, 075h, 02ah, 066h, 06ah, 000h, 06ah, 0ffh, 01eh, 068h, 0d4h, 008h, 016h, 08dh ; 0x0ef0
        DB 086h, 06eh, 0fah, 050h, 00eh, 0e8h, 09bh, 0fdh, 083h, 0c4h, 00eh, 06ah, 000h, 06ah, 000h, 06ah ; 0x0f00; e8 -> 0x0ca3 intra-cell
        DB 000h, 06ah, 000h, 01eh, 068h, 0d4h, 008h    ; 0x0f10
        CALL    FAR PTR @Op36_0c32$qnv                 ; 0x0f17 9a +st3 -> (36,0x0c32) EMITTED
        DB 083h, 0c4h, 00ch, 066h                      ; 0x0f1c
        DB 083h, 03eh, 030h, 04dh, 000h, 00fh, 084h, 016h, 001h, 066h, 0a1h, 030h, 04dh, 066h, 089h, 046h ; 0x0f20
        DB 0fah, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 02eh, 000h, 075h, 022h, 0c4h, 05eh, 0fah, 066h, 026h ; 0x0f30
        DB 083h, 07fh, 014h, 000h, 00fh, 084h, 0dbh, 000h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 014h, 066h ; 0x0f40
        DB 026h, 08bh, 047h, 02ch, 066h, 03bh, 006h, 0deh, 008h, 00fh, 085h, 0c6h, 000h, 066h, 08bh, 046h ; 0x0f50
        DB 0fah, 066h, 03bh, 006h, 03ah, 04dh, 075h, 00bh, 066h, 06ah, 000h, 090h, 00eh, 0e8h, 0b1h, 003h ; 0x0f60
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 02eh, 000h, 074h, 018h, 0c6h, 046h, 0e9h ; 0x0f70
        DB 001h, 016h, 08dh, 046h, 0f2h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 020h, 0f2h ; 0x0f80
        DB 083h, 0c4h, 008h, 0ebh, 023h, 016h, 08dh, 046h, 0f2h, 050h, 0c4h, 05eh, 0fah, 066h, 026h, 0ffh ; 0x0f90
        DB 077h, 018h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 016h, 026h, 0ffh, 077h, 014h ; 0x0fa0
        CALL    FAR PTR @Op31_3e08$qnv                 ; 0x0fad 9a +st3 -> (31,0x3e08) EMITTED
        DB 083h, 0c4h, 00ch, 088h, 046h, 0e9h, 080h, 07eh, 0e9h, 000h, 074h, 03fh, 016h, 08dh ; 0x0fb2
        DB 046h, 0eah, 050h, 016h, 08dh, 046h, 0f2h, 050h, 08bh, 046h, 0fah, 005h, 00ch, 000h, 0ffh, 076h ; 0x0fc0
        DB 0fch, 050h, 090h, 00eh, 0e8h, 061h, 010h, 083h, 0c4h, 00ch, 00ah, 0c0h, 074h, 01fh, 0ffh, 076h ; 0x0fd0
        DB 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 034h, 016h, 08dh, 046h, 0eah, 050h ; 0x0fe0
        DB 016h, 08dh, 086h, 06eh, 0fah, 050h, 00eh, 0e8h, 0a9h, 0fch, 083h, 0c4h, 00eh, 0c4h, 05eh, 0fah ; 0x0ff0; e8 -> 0x0ca3 intra-cell
        DB 033h, 0c0h, 026h, 089h, 047h, 012h, 0c4h, 05eh, 0fah, 026h, 089h, 047h, 010h, 0c4h, 05eh, 0fah ; 0x1000
        DB 026h, 089h, 047h, 00eh, 0c4h, 05eh, 0fah, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 0fah, 026h, 0c6h ; 0x1010
        DB 047h, 02eh, 000h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 0ebh, 002h ; 0x1020
        DB 0ebh, 00dh, 066h, 08bh, 046h, 0fah, 066h, 03bh, 006h, 030h, 04dh, 00fh, 085h, 0f2h, 0feh, 033h ; 0x1030
        DB 0f6h, 0ebh, 047h, 08bh, 0deh, 06bh, 0dbh, 00eh, 08dh, 086h, 07ah, 0fah, 003h, 0d8h, 036h, 0ffh ; 0x1040
        DB 077h, 002h, 036h, 0ffh, 037h, 08bh, 0deh, 06bh, 0dbh, 00eh, 08dh, 086h, 070h, 0fah, 003h, 0d8h ; 0x1050
        DB 036h, 081h, 03fh, 0e8h, 003h, 07dh, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 08bh ; 0x1060
        DB 0c6h, 06bh, 0c0h, 00eh, 08dh, 096h, 072h, 0fah, 003h, 0c2h, 016h, 050h, 066h, 06ah, 000h, 06ah ; 0x1070
        DB 000h, 090h, 00eh, 0e8h, 089h, 013h, 083h, 0c4h, 010h, 046h, 03bh, 0b6h, 06eh, 0fah, 07ch, 0b3h ; 0x1080
        DB 0c6h, 006h, 0dch, 008h, 000h, 0ebh, 00ch, 0ebh, 00ah ; 0x1090
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x1099 9a +st3 -> (29,0x0cc1) EMITTED
        CALL    FAR PTR @Op21_030f$qnv                 ; 0x109e 9a +st3 -> (21,0x030f) EMITTED
        DB 066h, 0ffh, 006h, 0deh, 008h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x10a3
FN10b0:
@Op5_10b0$qnv:                          ; = FN10B0 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x10b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x10bc 9a +st3 -> (1,0x41cb) EMITTED
        DB 00eh, 0e8h, 0f2h, 0fdh, 01fh, 05dh, 04dh, 0cbh ; 0x10c1; e8 -> 0x0eb7 intra-cell

SEG05C  ENDS
        END
