; H4FB1A97.ASM - HH16.EXE ord-31 cell [0x14fb,0x1a97) (1436 B of 27522; seg 31 gid 0x10f0, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 d5aa9d9a414494629fa9fc0585cf9b07 fixups 21 span 1436 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x248, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x93 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x101 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); BYTE SEGDEF at the 0x14fb start; mints 13 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_1ac5$qnv:FAR
        EXTRN   @Op13_4c63$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_4a6b$qnv:FAR
        EXTRN   @Op36_0c32$qnv:FAR
        EXTRN   @Op3_2a91$qnv:FAR
        EXTRN   @Op4_06ff$qnv:FAR
        EXTRN   @Op8_00d0$qnv:FAR
        EXTRN   @Op8_0105$qnv:FAR

        PUBLIC  @Op31_14fb$qnv
        PUBLIC  @Op31_15fc$qnv
        PUBLIC  @Op31_1651$qnv
        PUBLIC  @Op31_1688$qnv
        PUBLIC  @Op31_16b7$qnv
        PUBLIC  @Op31_16e1$qnv
        PUBLIC  @Op31_182d$qnv
        PUBLIC  @Op31_18f4$qnv
        PUBLIC  @Op31_1920$qnv
        PUBLIC  @Op31_1973$qnv
        PUBLIC  @Op31_19c6$qnv
        PUBLIC  @Op31_1a19$qnv
        PUBLIC  @Op31_1a3f$qnv

SEG31C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN14fb:
@Op31_14fb$qnv:                          ; = FN14FB (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x14fb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 034h, 000h ; 0x1500
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1508 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh                            ; 0x150d
        DB 006h, 000h, 00fh, 084h, 0d3h, 000h, 016h, 08dh, 046h, 0f6h, 050h, 090h, 00eh, 0e8h, 090h, 016h ; 0x1510
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0cah, 050h ; 0x1520
        CALL    FAR PTR @Op1_4a6b$qnv                  ; 0x1528 9a +st3 -> (1,0x4a6b) EMITTED
        DB 050h, 016h, 08dh                            ; 0x152d
        DB 046h, 0cah, 050h                            ; 0x1530
        CALL    FAR PTR @Op8_00d0$qnv                  ; 0x1533 9a +st3 -> (8,0x00d0) EMITTED
        DB 083h, 0c4h, 006h, 00ah, 0c0h, 00fh, 085h, 08dh ; 0x1538
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 046h, 0f6h, 050h, 090h, 00eh, 0e8h, 090h ; 0x1540
        DB 016h, 083h, 0c4h, 008h, 066h, 00fh, 0bfh, 046h, 010h, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h ; 0x1550
        DB 010h, 075h, 00fh, 066h, 00fh, 0bfh, 046h, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 03bh, 047h, 00ch ; 0x1560
        DB 074h, 020h, 08bh, 046h, 00ah, 003h, 046h, 00eh, 050h, 08bh, 046h, 00ch, 003h, 046h, 010h, 050h ; 0x1570
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 00ch, 016h, 08dh, 046h, 0eeh, 050h ; 0x1580
        CALL    FAR PTR @Op36_0c32$qnv                 ; 0x158b 9a +st3 -> (36,0x0c32) EMITTED
        DB 0ebh, 014h, 016h, 08dh, 046h, 0eeh, 050h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x1590
        DB 006h, 090h, 00eh, 0e8h, 0ach, 028h, 083h, 0c4h, 00ch, 0ffh, 076h, 01eh, 0ffh, 076h, 01ch, 066h ; 0x15a0
        DB 0ffh, 076h, 018h, 0ffh, 076h, 016h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x15b0
        DB 006h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 00eh, 0e8h, 0dfh, 0fch, 083h, 0c4h, 016h, 016h, 08dh ; 0x15c0
        DB 046h, 0cah, 050h                            ; 0x15d0
        CALL    FAR PTR @Op8_0105$qnv                  ; 0x15d3 9a +st3 -> (8,0x0105) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0f6h, 050h ; 0x15d8
        DB 090h, 00eh, 0e8h, 070h, 017h, 0ebh, 00bh, 0ebh, 00ch, 01eh, 068h, 065h, 02dh ; 0x15e0
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x15ed 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x15f2
FN15fc:
@Op31_15fc$qnv:                          ; = FN15FC (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x15fc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1600
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1609 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh                                  ; 0x160e
        DB 006h, 026h, 08bh, 047h, 00ch, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 010h, 089h ; 0x1610
        DB 046h, 0fch, 0ffh, 076h, 01ah, 0ffh, 076h, 018h, 066h, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 0ffh ; 0x1620
        DB 076h, 010h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 0fah, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x1630
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0b4h, 0feh, 083h, 0c4h, 01ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x1640; e8 -> 0x14fb intra-cell
        DB 0cbh                                        ; 0x1650
FN1651:
@Op31_1651$qnv:                          ; = FN1651 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1651
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x165d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 014h, 0ffh, 076h, 012h, 066h, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 010h ; 0x1662
        DB 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 07bh ; 0x1670; e8 -> 0x15fc intra-cell
        DB 0ffh, 083h, 0c4h, 016h, 01fh, 05dh, 04dh, 0cbh ; 0x1680
FN1688:
@Op31_1688$qnv:                          ; = FN1688 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1688
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x1690
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1694 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 0ffh, 076h, 010h, 0ffh    ; 0x1699
        DB 076h, 00eh, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0a1h, 0ffh ; 0x16a0; e8 -> 0x1651 intra-cell
        DB 083h, 0c4h, 010h, 01fh, 05dh, 04dh, 0cbh    ; 0x16b0
FN16b7:
@Op31_16b7$qnv:                          ; = FN16B7 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x16b7
        DB 0d8h, 033h, 0c0h                            ; 0x16c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x16c3 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 0ffh, 06ah, 0ffh, 0ffh, 076h, 00ah, 0ffh ; 0x16c8
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 007h, 000h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh ; 0x16d0; e8 -> 0x16e1 intra-cell
        DB 0cbh                                        ; 0x16e0
FN16e1:
@Op31_16e1$qnv:                          ; = FN16E1 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01ch, 000h ; 0x16e1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x16ee 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 008h, 08bh, 07eh, 00ah ; 0x16f3
        CALL    FAR PTR @Op3_2a91$qnv                  ; 0x16fb 9a +st3 -> (3,0x2a91) EMITTED
        DB 00bh, 0c0h, 074h, 009h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1700
        CALL    FAR PTR @Op4_06ff$qnv                  ; 0x170d 9a +st3 -> (4,0x06ff) EMITTED
        DB 00ah, 0c0h, 075h, 009h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh ; 0x1712
        DB 076h, 006h, 090h, 00eh, 0e8h, 0e8h, 012h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x1720
        DB 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 002h, 002h, 00fh, 085h, 08fh, 000h, 066h, 0c7h, 046h, 0f6h ; 0x1730
        DB 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0f2h, 000h, 000h, 000h, 000h, 066h, 00fh, 0bfh, 0c6h ; 0x1740
        DB 066h, 089h, 046h, 0e6h, 066h, 00fh, 0bfh, 0c7h, 066h, 089h, 046h, 0e2h, 0c4h, 05eh, 0fah, 026h ; 0x1750
        DB 083h, 07fh, 01ah, 000h, 074h, 01ch, 0c4h, 05eh, 0fah, 066h, 026h, 00fh, 0bfh, 047h, 01ah, 066h ; 0x1760
        DB 003h, 046h, 0e6h, 066h, 089h, 046h, 0eeh, 0c4h, 05eh, 0fah, 066h, 026h, 00fh, 0bfh, 047h, 018h ; 0x1770
        DB 0ebh, 018h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 010h, 066h, 003h, 046h, 0e6h, 066h, 089h ; 0x1780
        DB 046h, 0eeh, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 00ch, 066h, 003h, 046h, 0e2h, 066h, 089h ; 0x1790
        DB 046h, 0eah, 0ffh, 036h, 09ah, 014h, 0ffh, 036h, 098h, 014h, 016h, 08dh, 046h, 0e2h, 050h, 016h ; 0x17a0
        DB 08dh, 046h, 0f2h, 050h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x17b0
        CALL    FAR PTR @Op13_4c63$qnv                 ; 0x17bf 9a +st3 -> (13,0x4c63) EMITTED
        DB 083h, 0c4h, 010h, 0ebh, 05bh, 0ebh, 059h, 089h, 076h, 0f8h, 089h, 07eh ; 0x17c4
        DB 0f6h, 083h, 07eh, 00ch, 000h, 07eh, 014h, 083h, 07eh, 00eh, 000h, 07eh, 00eh, 08bh, 046h, 00ch ; 0x17d0
        DB 089h, 046h, 0f4h, 08bh, 046h, 00eh, 089h, 046h, 0f2h, 0ebh, 014h, 0c4h, 05eh, 0fah, 026h, 08bh ; 0x17e0
        DB 047h, 00ch, 089h, 046h, 0f2h, 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 010h, 089h, 046h, 0f4h, 066h ; 0x17f0
        DB 06ah, 000h, 066h, 06ah, 000h, 06ah, 000h, 0ffh, 036h, 09ah, 014h, 0ffh, 036h, 098h, 014h, 066h ; 0x1800
        DB 0ffh, 076h, 0f2h, 066h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0dah ; 0x1810; e8 -> 0x14fb intra-cell
        DB 0fch, 083h, 0c4h, 01ah, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1820
FN182d:
@Op31_182d$qnv:                          ; = FN182D (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x182d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1830
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1839 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh                                  ; 0x183e
        DB 006h, 026h, 0f6h, 047h, 053h, 008h, 074h, 024h, 0c4h, 05eh, 006h, 026h, 0f6h, 047h, 053h, 010h ; 0x1840
        DB 074h, 01ah, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 052h, 000h, 075h, 010h, 06ah, 000h, 0ffh, 076h ; 0x1850
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 022h, 01eh, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h ; 0x1860
        DB 080h, 07fh, 003h, 000h, 075h, 07ah, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 053h, 0c1h, 0e8h, 005h ; 0x1870
        DB 025h, 007h, 000h, 03ch, 004h, 075h, 005h, 0a0h, 054h, 02bh, 0ebh, 00dh, 0c4h, 05eh, 006h, 026h ; 0x1880
        DB 08ah, 047h, 053h, 0c1h, 0e8h, 005h, 025h, 007h, 000h, 03ch, 002h, 074h, 045h, 0c4h, 05eh, 006h ; 0x1890
        DB 026h, 08ah, 047h, 053h, 0c1h, 0e8h, 005h, 025h, 007h, 000h, 03ch, 004h, 075h, 005h, 0a0h, 054h ; 0x18a0
        DB 02bh, 0ebh, 00dh, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 053h, 0c1h, 0e8h, 005h, 025h, 007h, 000h ; 0x18b0
        DB 03ch, 003h, 075h, 02ch, 0c4h, 05eh, 006h, 026h, 0f6h, 047h, 053h, 008h, 074h, 022h, 0c4h, 05eh ; 0x18c0
        DB 006h, 026h, 0f6h, 047h, 053h, 010h, 074h, 018h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 052h, 000h ; 0x18d0
        DB 075h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0c6h, 01ch, 083h, 0c4h, 004h ; 0x18e0
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x18f0
FN18f4:
@Op31_18f4$qnv:                          ; = FN18F4 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x18f4
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1900 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 002h, 001h, 075h, 00dh, 0ffh ; 0x1905
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 014h, 0ffh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x1910; e8 -> 0x182d intra-cell
FN1920:
@Op31_1920$qnv:                          ; = FN1920 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1920
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x192d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 03eh, 011h, 083h, 0c4h, 002h, 089h, 056h, 0fch ; 0x1932
        DB 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 022h, 08ah, 046h, 008h, 025h, 001h, 000h ; 0x1940
        DB 0c4h, 05eh, 0fah, 026h, 080h, 067h, 053h, 0efh, 0c0h, 0e0h, 004h, 026h, 008h, 047h, 053h, 0ffh ; 0x1950
        DB 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0c4h, 0feh, 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh ; 0x1960; e8 -> 0x182d intra-cell
        DB 05dh, 04dh, 0cbh                            ; 0x1970
FN1973:
@Op31_1973$qnv:                          ; = FN1973 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1973
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1980 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0ebh, 010h, 083h, 0c4h, 002h ; 0x1985
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 022h, 08ah, 046h, 008h ; 0x1990
        DB 025h, 001h, 000h, 0c4h, 05eh, 0fah, 026h, 080h, 067h, 053h, 0f7h, 0c0h, 0e0h, 003h, 026h, 008h ; 0x19a0
        DB 047h, 053h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 071h, 0feh, 083h, 0c4h, 004h, 08dh ; 0x19b0; e8 -> 0x182d intra-cell
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x19c0
FN19c6:
@Op31_19c6$qnv:                          ; = FN19C6 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x19c6
        DB 0b8h, 004h, 000h                            ; 0x19d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x19d3 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 098h, 010h ; 0x19d8
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 022h ; 0x19e0
        DB 08ah, 046h, 008h, 025h, 007h, 000h, 0c4h, 05eh, 0fah, 026h, 080h, 067h, 053h, 01fh, 0c0h, 0e0h ; 0x19f0
        DB 005h, 026h, 008h, 047h, 053h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 01eh, 0feh, 083h ; 0x1a00; e8 -> 0x182d intra-cell
        DB 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1a10
FN1a19:
@Op31_1a19$qnv:                          ; = FN1A19 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1a19
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x1a20
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1a25 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah, 056h, 006h, 080h, 0fah, 004h          ; 0x1a2a
        DB 075h, 004h, 0b0h, 000h, 0ebh, 002h, 08ah, 0c2h, 0a2h, 054h, 02bh, 01fh, 05dh, 04dh, 0cbh ; 0x1a30
FN1a3f:
@Op31_1a3f$qnv:                          ; = FN1A3F (the SEG31C wiring public, relay mint law)
        DB 08ch                                        ; 0x1a3f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1a40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1a4c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0b6h, 00fh, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h ; 0x1a51
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 01ah, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 002h ; 0x1a60
        DB 001h, 075h, 010h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 005h, 0b8h, 001h ; 0x1a70
        DB 000h, 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ebh, 002h, 0b0h, 000h ; 0x1a80
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x1a90

SEG31C  ENDS
        END
