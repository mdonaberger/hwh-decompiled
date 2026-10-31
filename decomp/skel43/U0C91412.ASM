; U0C91412.ASM - UNLOCK.EXE ord-5 cell [0x10c9,0x1412) (841 B of 15985; seg 5 gid 0x1020, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 fd84eb5979be693f303444ea07e11a28 fixups 17 span 841 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x115, (11,*) x6, (17,*) x3, (19,*) x4, (20,*) x4, (21,*) x32, (22,*) x9, (29,*) x5, (31,*) x30, (33,*) x4, (35,*) x19, (36,*) x16, (37,*) x17, (38,*) x12, (4,*) x1, (8,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op5_* set (x30)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG05C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PA2B pad was - between the SEG4C chain's last cell (HC511F3E) and the SEG06C cell (H0000F8); ticket 001-exe-w10bc, the S43PA2B retirement - SEG05C was its only coverage since the W-9 head shrink; DEF ordinal 5 by first appearance); BYTE SEGDEF at the 0x10c9 start; mints 5 (the relay mint law: every walked fn start of this side; the EXT43 @Op5_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op17_0347$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op21_01c9$qnv:FAR
        EXTRN   @Op21_0225$qnv:FAR
        EXTRN   @Op21_0270$qnv:FAR
        EXTRN   @Op31_160d$qnv:FAR
        EXTRN   @Op31_29b7$qnv:FAR
        EXTRN   @Op36_0d34$qnv:FAR
        EXTRN   @Op36_0de0$qnv:FAR

        PUBLIC  @Op5_10c9$qnv
        PUBLIC  @Op5_128c$qnv
        PUBLIC  @Op5_1321$qnv
        PUBLIC  @Op5_13c3$qnv
        PUBLIC  @Op5_13f3$qnv

SEG05C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG05C

FN10c9:
@Op5_10c9$qnv:                          ; = FN10C9 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x10c9
        DB 01eh, 08eh, 0d8h, 0b8h, 0a8h, 000h          ; 0x10d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x10d6 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 016h, 08dh, 086h                ; 0x10db
        DB 068h, 0ffh, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h ; 0x10e0
        CALL    FAR PTR @Op17_0347$qnv                 ; 0x10ed 9a +st3 -> (17,0x0347) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 0f8h, 00bh, 0ffh, 00fh, 08ch, 01ah, 001h, 083h, 0ffh, 00ah ; 0x10f2
        DB 00fh, 08dh, 013h, 001h, 089h, 03eh, 03eh, 04dh, 033h, 0f6h, 0e9h, 002h, 001h, 08bh, 0deh, 06bh ; 0x1100
        DB 0dbh, 00fh, 08dh, 086h, 068h, 0ffh, 003h, 0d8h, 036h, 0ffh, 037h ; 0x1110
        CALL    FAR PTR @Op31_29b7$qnv                 ; 0x111b 9a +st3 -> (31,0x29b7) EMITTED
        DB 083h, 0c4h, 002h, 089h, 096h, 058h, 0ffh, 089h, 086h, 056h, 0ffh, 08bh, 0deh, 06bh, 0dbh, 00fh ; 0x1120
        DB 08dh, 086h, 06ah, 0ffh, 003h, 0d8h, 066h, 036h, 08bh, 007h, 066h, 089h, 086h, 05ah, 0ffh, 08bh ; 0x1130
        DB 0deh, 06bh, 0dbh, 00fh, 08dh, 086h, 06eh, 0ffh, 003h, 0d8h, 036h, 08ah, 007h, 088h, 086h, 05eh ; 0x1140
        DB 0ffh, 08dh, 086h, 05fh, 0ffh, 016h, 050h, 08bh, 0c6h, 06bh, 0c0h, 00fh, 08dh, 096h, 06fh, 0ffh ; 0x1150
        DB 003h, 0c2h, 016h, 050h, 0b9h, 008h, 000h    ; 0x1160
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x1167 9a +st3 -> (1,0x480f) EMITTED
        DB 08bh, 0c6h, 0c1h, 0e0h                      ; 0x116c
        DB 004h, 0c4h, 05eh, 006h, 003h, 0d8h, 08bh, 086h, 058h, 0ffh, 08bh, 096h, 056h, 0ffh, 026h, 089h ; 0x1170
        DB 047h, 008h, 026h, 089h, 057h, 006h, 08bh, 0c6h, 0c1h, 0e0h, 004h, 0c4h, 05eh, 006h, 003h, 0d8h ; 0x1180
        DB 066h, 08bh, 086h, 05ah, 0ffh, 066h, 026h, 089h, 047h, 00ah, 08bh, 0c6h, 0c1h, 0e0h, 004h, 08bh ; 0x1190
        DB 056h, 006h, 003h, 0d0h, 083h, 0c2h, 00eh, 0ffh, 076h, 008h, 052h, 016h, 08dh, 086h, 056h, 0ffh ; 0x11a0
        DB 050h, 00eh, 0e8h, 059h, 0f0h, 083h, 0c4h, 008h, 00bh, 0f6h, 075h, 025h, 08bh, 046h, 006h, 005h ; 0x11b0
        DB 0a6h, 000h, 0ffh, 076h, 008h, 050h, 08bh, 0c6h, 0c1h, 0e0h, 004h, 08bh, 056h, 006h, 003h, 0d0h ; 0x11c0
        DB 083h, 0c2h, 00eh, 0ffh, 076h, 008h, 052h, 0b9h, 008h, 000h ; 0x11d0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x11da 9a +st3 -> (1,0x480f) EMITTED
        DB 0ebh                                        ; 0x11df
        DB 02dh, 08bh, 046h, 006h, 005h, 0a6h, 000h, 0ffh, 076h, 008h, 050h, 08bh, 0c6h, 0c1h, 0e0h, 004h ; 0x11e0
        DB 08bh, 056h, 006h, 003h, 0d0h, 083h, 0c2h, 00eh, 0ffh, 076h, 008h, 052h, 08bh, 046h, 006h, 005h ; 0x11f0
        DB 0a6h, 000h, 0ffh, 076h, 008h, 050h          ; 0x1200
        CALL    FAR PTR @Op36_0d34$qnv                 ; 0x1206 9a +st3 -> (36,0x0d34) EMITTED
        DB 083h, 0c4h, 00ch, 046h, 03bh                ; 0x120b
        DB 0f7h, 00fh, 08ch, 0f8h, 0feh, 0ebh, 06ch, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 004h, 001h, 000h ; 0x1210
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 08bh, 047h, 016h, 026h, 08bh, 057h, 014h, 0c4h, 05eh ; 0x1220
        DB 006h, 026h, 089h, 047h, 008h, 026h, 089h, 057h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 066h ; 0x1230
        DB 026h, 08bh, 047h, 018h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 00ah, 08bh, 046h, 006h, 005h ; 0x1240
        DB 00eh, 000h, 0ffh, 076h, 008h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h ; 0x1250
        DB 00eh, 0e8h, 04ch, 0efh, 083h, 0c4h, 008h, 08bh, 046h, 006h, 005h, 0a6h, 000h, 0ffh, 076h, 008h ; 0x1260
        DB 050h, 08bh, 046h, 006h, 005h, 00eh, 000h, 0ffh, 076h, 008h, 050h, 0b9h, 008h, 000h ; 0x1270
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x127e 9a +st3 -> (1,0x480f) EMITTED
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1283
FN128c:
@Op5_128c$qnv:                          ; = FN128C (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x128c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h ; 0x1290
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1299 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h                                  ; 0x129e
        DB 0f6h, 0ebh, 070h, 08dh, 046h, 0f6h, 016h, 050h, 08bh, 0c6h, 0c1h, 0e0h, 004h, 005h, 048h, 04dh ; 0x12a0
        DB 01eh, 050h, 0b9h, 008h, 000h                ; 0x12b0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x12b5 9a +st3 -> (1,0x480f) EMITTED
        DB 066h, 083h, 07eh, 00ah, 000h, 074h          ; 0x12ba
        DB 01dh, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 0f6h ; 0x12c0
        DB 050h                                        ; 0x12d0
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x12d1 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h, 00ch, 088h, 046h, 0f5h, 0ebh, 004h, 0c6h, 046h ; 0x12d6
        DB 0f5h, 001h, 080h, 07eh, 0f5h, 000h, 074h, 02ah, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 008h ; 0x12e0
        DB 0ffh, 076h, 006h, 08bh, 0deh, 0c1h, 0e3h, 004h, 066h, 0ffh, 0b7h, 044h, 04dh, 08bh, 0deh, 0c1h ; 0x12f0
        DB 0e3h, 004h, 0ffh, 0b7h, 042h, 04dh, 0ffh, 0b7h, 040h, 04dh ; 0x1300
        CALL    FAR PTR @Op31_160d$qnv                 ; 0x130a 9a +st3 -> (31,0x160d) EMITTED
        DB 083h                                        ; 0x130f
        DB 0c4h, 010h, 046h, 03bh, 036h, 03eh, 04dh, 07ch, 08ah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1310
        DB 0cbh                                        ; 0x1320
FN1321:
@Op5_1321$qnv:                          ; = FN1321 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 014h, 000h ; 0x1321
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x132e 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 008h, 066h, 083h, 03eh, 03ah, 04dh, 000h ; 0x1333
        DB 074h, 07ah, 016h, 08dh, 046h, 0eah, 050h    ; 0x1340
        CALL    FAR PTR @Op21_0225$qnv                 ; 0x1347 9a +st3 -> (21,0x0225) EMITTED
        DB 083h, 0c4h, 004h, 00ah                      ; 0x134c
        DB 0c0h, 074h, 069h, 066h, 08bh, 046h, 006h, 066h, 03bh, 006h, 03ah, 04dh, 074h, 051h, 066h, 083h ; 0x1350
        DB 03eh, 03ah, 04dh, 000h, 074h, 01ch, 066h, 0c7h, 006h, 03ah, 04dh, 000h, 000h, 000h, 000h, 083h ; 0x1360
        DB 03eh, 03eh, 04dh, 000h, 074h, 00ch, 01eh, 068h, 0e0h, 04dh ; 0x1370
        CALL    FAR PTR @Op21_01c9$qnv                 ; 0x137a 9a +st3 -> (21,0x01c9) EMITTED
        DB 083h                                        ; 0x137f
        DB 0c4h, 004h, 066h, 08bh, 046h, 006h, 066h, 0a3h, 03ah, 04dh, 066h, 083h, 03eh, 03ah, 04dh, 000h ; 0x1380
        DB 074h, 01dh, 01eh, 068h, 03ah, 04dh, 00eh, 0e8h, 02fh, 0fdh, 083h, 0c4h, 004h, 066h, 06ah, 000h ; 0x1390; e8 -> 0x10c9 intra-cell
        DB 0ffh, 036h, 0bch, 059h, 0ffh, 036h, 0bah, 059h, 00eh, 0e8h, 0e0h, 0feh, 083h, 0c4h, 008h, 016h ; 0x13a0; e8 -> 0x128c intra-cell
        DB 08dh, 046h, 0eah, 050h                      ; 0x13b0
        CALL    FAR PTR @Op21_0270$qnv                 ; 0x13b4 9a +st3 -> (21,0x0270) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh    ; 0x13b9
        DB 05dh, 04dh, 0cbh                            ; 0x13c0
FN13c3:
@Op5_13c3$qnv:                          ; = FN13C3 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x13c3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x13cf 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 03ah, 04dh, 000h, 074h, 013h, 0ffh, 076h, 00ch, 0ffh ; 0x13d4
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0a0h, 0feh, 083h, 0c4h, 008h, 01fh ; 0x13e0; e8 -> 0x128c intra-cell
        DB 05dh, 04dh, 0cbh                            ; 0x13f0
FN13f3:
@Op5_13f3$qnv:                          ; = FN13F3 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x13f3
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x13ff 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 000h, 090h, 00eh, 0e8h, 007h, 000h, 083h, 0c4h, 002h, 01fh, 05dh ; 0x1404
        DB 04dh, 0cbh                                  ; 0x1410

SEG05C  ENDS
        END
