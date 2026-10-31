; H2AD57B0.ASM - HH16.EXE ord-31 cell [0x52ad,0x57b0) (1283 B of 27522; seg 31 gid 0x10f0, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 28840264a32bc741b1a90790346ab1db fixups 35 span 1283 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x248, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x93 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x101 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); BYTE SEGDEF at the 0x52ad start; mints 12 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_1ac5$qnv:FAR
        EXTRN   @Op13_1bed$qnv:FAR
        EXTRN   @Op13_1c39$qnv:FAR
        EXTRN   @Op13_1dbd$qnv:FAR
        EXTRN   @Op13_21f8$qnv:FAR
        EXTRN   @Op13_2269$qnv:FAR
        EXTRN   @Op13_51e2$qnv:FAR
        EXTRN   @Op13_5271$qnv:FAR
        EXTRN   @Op19_0c7d$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op20_276d$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op7_0260$qnv:FAR
        EXTRN   @Op7_07b7$qnv:FAR
        EXTRN   @Op31_0000$qnv:FAR

        PUBLIC  @Op31_52ad$qnv
        PUBLIC  @Op31_5468$qnv
        PUBLIC  @Op31_5476$qnv
        PUBLIC  @Op31_5348$qnv
        PUBLIC  @Op31_53d4$qnv
        PUBLIC  @Op31_5437$qnv
        PUBLIC  @Op31_5484$qnv
        PUBLIC  @Op31_5507$qnv
        PUBLIC  @Op31_5544$qnv
        PUBLIC  @Op31_5581$qnv
        PUBLIC  @Op31_55c3$qnv
        PUBLIC  @Op31_563f$qnv
        PUBLIC  @Op31_56b5$qnv
        PUBLIC  @Op31_572e$qnv

SEG31C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN52ad:
@Op31_52ad$qnv:                          ; = FN52AD (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x52ad
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01ch, 000h ; 0x52b0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh                                        ; 0x52bf
        DB 076h, 006h, 00eh, 0e8h, 04ch, 0d8h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h ; 0x52c0
        DB 083h, 07eh, 0fah, 000h, 074h, 06bh, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h ; 0x52d0
        DB 054h, 016h, 08dh, 046h, 0e2h, 050h, 06ah, 000h, 066h, 0ffh, 076h, 010h, 066h, 0ffh, 076h, 00ch ; 0x52e0
        DB 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x52f0
        CALL    FAR PTR @Op13_51e2$qnv            ; 0x004f 9a +st3 -> (13,0x51e2) X2942
        DB 083h, 0c4h, 012h, 08bh, 046h, 0e2h, 089h, 046h, 0f2h, 08bh, 046h, 0e6h, 089h, 046h, 0f4h, 08bh ; 0x5300
        DB 046h, 0eah, 089h, 046h, 0f6h, 08bh, 046h, 0eeh, 089h, 046h, 0f8h, 016h, 08dh, 046h, 0f2h, 050h ; 0x5310
        DB 066h, 0ffh, 076h, 008h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0bah, 0f6h, 083h, 0c4h ; 0x5320
        DB 00ch, 0ebh, 00eh, 0ebh, 00ch, 01eh, 068h, 0e9h, 030h ; 0x5330
        CALL    FAR PTR @Op11_1ac5$qnv            ; 0x008d 9a +st3 -> (11,0x1ac5) X2942
        DB 083h, 0c4h                                  ; 0x533e
        DB 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5340
FN5348:
@Op31_5348$qnv:                          ; = FN5348 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x5348
        DB 08eh, 0d8h, 0b8h, 00ch, 000h                ; 0x5350
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00a9 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0b1h          ; 0x535a
        DB 0d7h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h ; 0x5360
        DB 05ch, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 045h, 016h, 08dh, 046h, 0f2h ; 0x5370
        DB 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h ; 0x5380
        DB 00ah, 0ffh, 076h, 008h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x5390
        CALL    FAR PTR @Op13_5271$qnv            ; 0x00f3 9a +st3 -> (13,0x5271) X2942
        DB 083h, 0c4h, 018h, 0c4h, 05eh, 014h, 066h, 08bh, 046h, 0f6h, 066h, 026h ; 0x53a4
        DB 089h, 007h, 0c4h, 05eh, 018h, 066h, 08bh, 046h, 0f2h, 066h, 026h, 089h, 007h, 0ebh, 00eh, 0ebh ; 0x53b0
        DB 00ch, 01eh, 068h, 00ch, 031h                ; 0x53c0
        CALL    FAR PTR @Op11_1ac5$qnv            ; 0x0119 9a +st3 -> (11,0x1ac5) X2942
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh          ; 0x53ca
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x53d0
FN53d4:
@Op31_53d4$qnv:                          ; = FN53D4 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x53d4
        DB 000h                                        ; 0x53e0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0135 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 025h, 0d7h, 083h, 0c4h, 002h ; 0x53e6
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 033h, 0c4h, 05eh, 0fah ; 0x53f0
        DB 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 01ch, 066h, 00fh, 0bfh, 046h, 008h, 0c4h, 05eh, 0fah ; 0x5400
        DB 066h, 026h, 089h, 047h, 010h, 066h, 00fh, 0bfh, 046h, 00ah, 0c4h, 05eh, 0fah, 066h, 026h, 089h ; 0x5410
        DB 047h, 00ch, 0ebh, 00ch, 01eh, 068h, 034h, 031h ; 0x5420
        CALL    FAR PTR @Op11_1ac5$qnv            ; 0x017c 9a +st3 -> (11,0x1ac5) X2942
        DB 083h, 0c4h, 004h                            ; 0x542d
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x5430
FN5437:
@Op31_5437$qnv:                          ; = FN5437 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x5437
        DB 0d8h, 033h, 0c0h                            ; 0x5440
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0197 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 015h, 0ffh ; 0x5448
        DB 076h, 00ch, 0ffh, 076h, 00ah                ; 0x5450
        CALL    FAR PTR @Op20_276d$qnv            ; 0x01a9 9a +st3 -> (20,0x276d) X2942
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h          ; 0x545a
        DB 026h, 089h, 047h, 00ch, 01fh, 05dh, 04dh, 0cbh  ; 0x5460
@Op31_5468$qnv:                         ; = the X2942 provider mint (seg 31 offset 0x5468)
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0a4h, 0ffh  ; 0x5468
        DB 000h, 000h, 000h, 000h, 000h, 000h     ; 0x5470
@Op31_5476$qnv:                         ; = the X2942 provider mint (seg 31 offset 0x5476)
        DB 000h, 000h, 000h, 000h, 086h, 0ffh, 000h, 000h, 005h, 000h  ; 0x5476
        DB 000h, 000h                             ; 0x5480
        DW      SEG     @Op31_5468$qnv            ; 0x01d5 +st5 -> (31,0x5468) X2942
FN5484:
@Op31_5484$qnv:                          ; = FN5484 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 078h ; 0x5484
        DB 000h                                        ; 0x5490
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01e5 9a +st3 -> (1,0x41cb) X2942
        DB 0b8h                                   ; 0x5496
        DB      0ffh, 0ffh              ; 0x01ea +st2 -> (31,0x0000) X2942 (BandDrift43-117: was DW OFFSET @Op31_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh                                   ; 0x5499
        DW      SEG     @Op31_5476$qnv            ; 0x01ed +st5 -> (31,0x5476) X2942
        CALL    FAR PTR @Op40_0000$qnv            ; 0x01f0 9a +st3 -> (40,0x0000) X2942
        DB 0c7h, 046h, 092h, 006h, 000h, 06ah, 000h, 016h, 08dh, 046h, 0a4h, 050h ; 0x54a1
        CALL    FAR PTR @Op7_0260$qnv                  ; 0x54ad 9a +st3 -> (7,0x0260) EMITTED
        DB 083h, 0c4h, 006h, 08dh, 046h, 0beh, 016h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x54b2
        DB 0b9h, 022h, 000h                            ; 0x54c0
        CALL    FAR PTR @Op1_480f$qnv             ; 0x0217 9a +st3 -> (1,0x480f) X2942
        DB 066h, 0c7h, 046h, 0e4h, 0ffh, 0ffh, 0ffh, 0ffh ; 0x54c8
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h, 06ah, 000h, 01eh, 068h, 053h, 031h, 016h, 08dh, 046h ; 0x54d0
        DB 0a4h, 050h                                  ; 0x54e0
        CALL    FAR PTR @Op19_0c7d$qnv                 ; 0x54e2 9a +st3 -> (19,0x0c7d) EMITTED
        DB 083h, 0c4h, 010h, 06ah, 002h, 016h, 08dh, 046h, 0a4h ; 0x54e7
        DB 050h                                        ; 0x54f0
        CALL    FAR PTR @Op7_07b7$qnv                  ; 0x54f1 9a +st3 -> (7,0x07b7) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 046h, 086h, 036h, 0a3h, 014h, 000h ; 0x54f6
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x5500
FN5507:
@Op31_5507$qnv:                          ; = FN5507 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x5507
        DB 0d8h, 0b8h, 008h, 000h                      ; 0x5510
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0268 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 066h, 083h, 07eh, 006h, 000h, 074h    ; 0x5519
        DB 017h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 054h, 0ffh ; 0x5520; e8 -> 0x5484 intra-cell
        DB 083h, 0c4h, 008h, 08bh, 076h, 0f8h, 0ebh, 002h, 033h, 0f6h, 08bh, 0c6h, 05eh, 08dh, 066h, 0feh ; 0x5530
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x5540
FN5544:
@Op31_5544$qnv:                          ; = FN5544 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h ; 0x5544
        DB 000h                                        ; 0x5550
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02a5 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 066h, 083h, 07eh, 006h, 000h, 074h, 017h, 016h, 08dh ; 0x5556
        DB 046h, 0f6h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 017h, 0ffh, 083h, 0c4h, 008h ; 0x5560; e8 -> 0x5484 intra-cell
        DB 08bh, 076h, 0fah, 0ebh, 002h, 033h, 0f6h, 08bh, 0c6h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x5570
        DB 0cbh                                        ; 0x5580
FN5581:
@Op31_5581$qnv:                          ; = FN5581 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x5581
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02e2 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 066h, 083h, 07eh, 006h, 000h, 074h, 01ch, 016h, 08dh, 046h, 0f6h, 050h ; 0x5593
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0dah, 0feh, 083h, 0c4h, 008h, 08bh, 046h, 0fch ; 0x55a0; e8 -> 0x5484 intra-cell
        DB 003h, 046h, 0fah, 08bh, 0f0h, 0ebh, 002h, 033h, 0f6h, 08bh, 0c6h, 05eh, 08dh, 066h, 0feh, 01fh ; 0x55b0
        DB 05dh, 04dh, 0cbh                            ; 0x55c0
FN55c3:
@Op31_55c3$qnv:                          ; = FN55C3 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x55c3
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0324 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 036h, 0d5h, 083h, 0c4h, 002h, 089h ; 0x55d5
        DB 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 04ch, 0c4h, 05eh, 0fah, 066h ; 0x55e0
        DB 026h, 083h, 07fh, 040h, 000h, 074h, 041h, 016h, 08dh, 046h, 0f2h, 050h, 016h, 08dh, 046h, 0f6h ; 0x55f0
        DB 050h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x5600
        CALL    FAR PTR @Op13_2269$qnv            ; 0x0360 9a +st3 -> (13,0x2269) X2942
        DB 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 0f2h, 066h, 0ffh, 076h, 0f6h, 0ffh, 076h, 00ch, 0ffh ; 0x5611
        DB 076h, 00ah, 0ffh, 076h, 008h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x5620
        CALL    FAR PTR @Op13_1dbd$qnv            ; 0x0384 9a +st3 -> (13,0x1dbd) X2942
        DB 083h, 0c4h, 012h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5635
FN563f:
@Op31_563f$qnv:                          ; = FN563F (the SEG31C wiring public, relay mint law)
        DB 08ch                                        ; 0x563f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x5640
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03a0 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0bah, 0d4h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h ; 0x5651
        DB 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 046h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h ; 0x5660
        DB 000h, 074h, 03bh, 016h, 08dh, 046h, 0f2h, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0c4h, 05eh, 0fah ; 0x5670
        DB 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x5680
        CALL    FAR PTR @Op13_2269$qnv            ; 0x03dc 9a +st3 -> (13,0x2269) X2942
        DB 083h, 0c4h, 00ch                            ; 0x568d
        DB 066h, 0ffh, 076h, 0f2h, 066h, 0ffh, 076h, 0f6h, 0ffh, 076h, 008h, 0c4h, 05eh, 0fah, 026h, 0ffh ; 0x5690
        DB 077h, 042h, 026h, 0ffh, 077h, 040h          ; 0x56a0
        CALL    FAR PTR @Op13_21f8$qnv            ; 0x03fa 9a +st3 -> (13,0x21f8) X2942
        DB 083h, 0c4h, 00eh, 08dh, 066h                ; 0x56ab
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x56b0
FN56b5:
@Op31_56b5$qnv:                          ; = FN56B5 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x56b5
        DB 00ch, 000h                                  ; 0x56c0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0416 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 044h, 0d4h, 083h, 0c4h ; 0x56c7
        DB 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 049h, 0c4h, 05eh ; 0x56d0
        DB 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 03eh, 016h, 08dh, 046h, 0f2h, 050h, 016h, 08dh ; 0x56e0
        DB 046h, 0f6h, 050h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x56f0
        CALL    FAR PTR @Op13_2269$qnv            ; 0x0452 9a +st3 -> (13,0x2269) X2942
        DB 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 0f2h, 066h, 0ffh, 076h, 0f6h, 0ffh, 076h ; 0x5703
        DB 00ah, 0ffh, 076h, 008h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x5710
        CALL    FAR PTR @Op13_1bed$qnv            ; 0x0473 9a +st3 -> (13,0x1bed) X2942
        DB 083h, 0c4h, 010h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5724
FN572e:
@Op31_572e$qnv:                          ; = FN572E (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x572e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x5730
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x048f 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0cbh, 0d3h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x5740
        DB 066h, 083h, 07eh, 0fah, 000h, 074h, 050h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h ; 0x5750
        DB 074h, 045h, 016h, 08dh, 046h, 0f2h, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0c4h, 05eh, 0fah, 026h ; 0x5760
        DB 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h    ; 0x5770
        CALL    FAR PTR @Op13_2269$qnv            ; 0x04cb 9a +st3 -> (13,0x2269) X2942
        DB 083h, 0c4h, 00ch, 066h                      ; 0x577c
        DB 0ffh, 076h, 0f2h, 066h, 0ffh, 076h, 0f6h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0c4h, 05eh, 0fah ; 0x5780
        DB 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x5790
        CALL    FAR PTR @Op13_1c39$qnv            ; 0x04ec 9a +st3 -> (13,0x1c39) X2942
        DB 083h, 0c4h, 010h                            ; 0x579d
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x57a0

; DEBT rows:
;   0x549a st5 -> (31,0x5476) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x5497 st2 -> (31,0x0000) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x5482 st5 -> (31,0x5468) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x5468 st3 -> (7,0x1f7b) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)

SEG31C  ENDS
        END
