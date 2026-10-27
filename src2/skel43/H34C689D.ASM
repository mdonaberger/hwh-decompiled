; H34C689D.ASM - HH16.EXE ord-31 cell [0x634c,0x689d) (1361 B of 27522; seg 31 gid 0x10f0, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 954f00313e3804b0b7eb7fa5781beb2f fixups 36 span 1361 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x248, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x93 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x101 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); WORD SEGDEF at the 0x634c start; mints 11 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op18_0a8a$qnv:FAR
        EXTRN   @Op18_0aa8$qnv:FAR
        EXTRN   @Op18_0ac6$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_1fa3$qnv:FAR
        EXTRN   @Op20_1fdc$qnv:FAR
        EXTRN   @Op20_202b$qnv:FAR
        EXTRN   @Op30_0865$qnv:FAR
        EXTRN   @Op36_0de0$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   @Op38_0000$qnv:FAR
        EXTRN   @Op38_0060$qnv:FAR
        EXTRN   @Op38_0432$qnv:FAR
        EXTRN   @Op38_0504$qnv:FAR
        EXTRN   @Op38_0652$qnv:FAR
        EXTRN   @Op5_0c15$qnv:FAR

        PUBLIC  @Op31_634c$qnv
        PUBLIC  @Op31_6367$qnv
        PUBLIC  @Op31_6384$qnv
        PUBLIC  @Op31_63a6$qnv
        PUBLIC  @Op31_6439$qnv
        PUBLIC  @Op31_64d7$qnv
        PUBLIC  @Op31_6689$qnv
        PUBLIC  @Op31_66f0$qnv
        PUBLIC  @Op31_67e0$qnv
        PUBLIC  @Op31_6824$qnv
        PUBLIC  @Op31_6872$qnv

SEG31C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN634c:
@Op31_634c$qnv:                          ; = FN634C (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x634c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x6350
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x6358 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h, 006h                            ; 0x635d
        DB 0a3h, 05eh, 02bh, 01fh, 05dh, 04dh, 0cbh    ; 0x6360
FN6367:
@Op31_6367$qnv:                          ; = FN6367 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x6367
        DB 0d8h, 033h, 0c0h                            ; 0x6370
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x6373 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08ah, 047h, 018h, 098h ; 0x6378
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x6380
FN6384:
@Op31_6384$qnv:                          ; = FN6384 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x6384
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x6390 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 014h, 066h, 00fh, 0a4h ; 0x6395
        DB 0c2h, 010h, 01fh, 05dh, 04dh, 0cbh          ; 0x63a0
FN63a6:
@Op31_63a6$qnv:                          ; = FN63A6 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x63a6
        DB 0b8h, 008h, 000h                            ; 0x63b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x63b3 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 0a2h, 088h, 000h, 074h, 072h ; 0x63b8
        DB 0c4h, 01eh, 0a2h, 088h, 066h, 026h, 08bh, 047h, 004h, 066h, 089h, 046h, 0fah, 0ebh, 03dh, 0c4h ; 0x63c0
        DB 05eh, 0fah, 066h, 026h, 08bh, 047h, 004h, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 0fah, 066h, 026h ; 0x63d0
        DB 083h, 07fh, 010h, 000h, 074h, 010h, 0c4h, 05eh, 0fah, 066h, 026h, 0ffh, 077h, 010h ; 0x63e0
        CALL    FAR PTR @Op20_202b$qnv                 ; 0x63ee 9a +st3 -> (20,0x202b) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x63f3
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x63fc 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 0fah ; 0x6401
        DB 066h, 03bh, 006h, 0a2h, 088h, 075h, 0b8h, 0c7h, 006h, 0a6h, 088h, 000h, 000h, 0c4h, 01eh, 0a2h ; 0x6410
        DB 088h, 066h, 0a1h, 0a2h, 088h, 066h, 026h, 089h, 007h, 0c4h, 01eh, 0a2h, 088h, 066h, 026h, 089h ; 0x6420
        DB 047h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x6430
FN6439:
@Op31_6439$qnv:                          ; = FN6439 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x6439
        DB 01eh, 08eh, 0d8h, 0b8h, 008h, 000h          ; 0x6440
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x6446 9a +st3 -> (1,0x41cb) EMITTED
        DB 090h, 00eh, 0e8h, 04dh, 004h                ; 0x644b
        DB 0c4h, 01eh, 0a2h, 088h, 066h, 026h, 08bh, 047h, 004h, 066h, 089h, 046h, 0fah, 0ebh, 03bh, 0c4h ; 0x6450
        DB 05eh, 0fah, 066h, 026h, 08bh, 047h, 004h, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 0fah, 026h, 083h ; 0x6460
        DB 07fh, 00ah, 000h, 074h, 00fh, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00ah ; 0x6470
        CALL    FAR PTR @Op30_0865$qnv                 ; 0x647c 9a +st3 -> (30,0x0865) EMITTED
        DB 083h, 0c4h, 002h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x6481
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x648a 9a +st3 -> (37,0x0833) EMITTED
        DB 083h                                        ; 0x648f
        DB 0c4h, 004h, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 0fah, 066h, 03bh ; 0x6490
        DB 006h, 0a2h, 088h, 075h, 0bah, 0c7h, 006h, 0a6h, 088h, 000h, 000h, 0c4h, 01eh, 0a2h, 088h, 066h ; 0x64a0
        DB 0a1h, 0a2h, 088h, 066h, 026h, 089h, 007h, 0c4h, 01eh, 0a2h, 088h, 066h, 026h, 089h, 047h, 004h ; 0x64b0
        CALL    FAR PTR @Op18_0a8a$qnv                 ; 0x64c0 9a +st3 -> (18,0x0a8a) EMITTED
        DB 066h, 06ah, 000h                            ; 0x64c5
        CALL    FAR PTR @Op5_0c15$qnv                  ; 0x64c8 9a +st3 -> (5,0x0c15) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x64cd
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x64d0
FN64d7:
@Op31_64d7$qnv:                          ; = FN64D7 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x64d7
        DB 0d8h, 0b8h, 01ch, 000h                      ; 0x64e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x64e4 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op18_0aa8$qnv                 ; 0x64e9 9a +st3 -> (18,0x0aa8) EMITTED
        DB 066h, 08bh                                  ; 0x64ee
        DB 046h, 006h, 066h, 03bh, 006h, 0a2h, 088h, 00fh, 084h, 087h, 001h, 016h, 08dh, 046h, 0f2h, 050h ; 0x64f0
        DB 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 014h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00eh, 026h ; 0x6500
        DB 0ffh, 077h, 00ch, 00eh, 0e8h, 03bh, 0d9h, 083h, 0c4h, 00ch ; 0x6510
        CALL    FAR PTR @Op38_0000$qnv                 ; 0x651a 9a +st3 -> (38,0x0000) EMITTED
        DB 089h                                        ; 0x651f
        DB 056h, 0e4h, 089h, 046h, 0e2h                ; 0x6520
        CALL    FAR PTR @Op38_0000$qnv                 ; 0x6525 9a +st3 -> (38,0x0000) EMITTED
        DB 089h, 056h, 0e8h, 089h, 046h, 0e6h          ; 0x652a
        DB 016h, 08dh, 046h, 0f2h, 050h, 0ffh, 076h, 0e4h, 0ffh, 076h, 0e2h ; 0x6530
        CALL    FAR PTR @Op38_0432$qnv                 ; 0x653b 9a +st3 -> (38,0x0432) EMITTED
        DB 083h, 0c4h, 008h, 080h, 07eh, 00ah, 000h, 00fh, 085h, 082h, 000h, 0c4h, 01eh, 0a2h, 088h, 066h ; 0x6540
        DB 026h, 08bh, 007h, 0ebh, 06ah, 016h, 08dh, 046h, 0eah, 050h, 0c4h, 05eh, 0fah, 066h, 026h, 0ffh ; 0x6550
        DB 077h, 014h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00eh, 026h, 0ffh, 077h, 00ch, 00eh, 0e8h, 0e1h ; 0x6560
        DB 0d8h, 083h, 0c4h, 00ch, 0ffh, 076h, 0e4h, 0ffh, 076h, 0e2h, 016h, 08dh, 046h, 0eah, 050h ; 0x6570
        CALL    FAR PTR @Op38_0652$qnv                 ; 0x657f 9a +st3 -> (38,0x0652) EMITTED
        DB 083h, 0c4h, 008h, 00ah, 0c0h, 074h, 02dh, 016h, 08dh, 046h, 0eah, 050h ; 0x6584
        DB 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h          ; 0x6590
        CALL    FAR PTR @Op38_0432$qnv                 ; 0x6596 9a +st3 -> (38,0x0432) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h                ; 0x659b
        DB 0e4h, 0ffh, 076h, 0e2h, 0ffh, 076h, 0e4h, 0ffh, 076h, 0e2h, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h ; 0x65a0
        CALL    FAR PTR @Op38_0504$qnv                 ; 0x65b0 9a +st3 -> (38,0x0504) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 007h, 066h ; 0x65b5
        DB 089h, 046h, 0fah, 066h, 08bh, 046h, 0fah, 066h, 03bh, 046h, 006h, 075h, 088h, 0c4h, 01eh, 0a2h ; 0x65c0
        DB 088h, 066h, 026h, 08bh, 007h, 0ebh, 07ch, 016h, 08dh, 046h, 0eah, 050h, 0c4h, 05eh, 0fah, 066h ; 0x65d0
        DB 026h, 0ffh, 077h, 014h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00eh, 026h, 0ffh, 077h, 00ch, 00eh ; 0x65e0
        DB 0e8h, 05fh, 0d8h, 083h, 0c4h, 00ch, 080h, 07eh, 00ah, 000h, 075h, 017h, 0ffh, 076h, 0e4h, 0ffh ; 0x65f0
        DB 076h, 0e2h, 016h, 08dh, 046h, 0eah, 050h    ; 0x6600
        CALL    FAR PTR @Op38_0652$qnv                 ; 0x6607 9a +st3 -> (38,0x0652) EMITTED
        DB 083h, 0c4h, 008h, 00ah                      ; 0x660c
        DB 0c0h, 074h, 039h, 0c4h, 05eh, 0fah, 066h, 026h, 0ffh, 077h, 010h, 016h, 08dh, 046h, 0eah, 050h ; 0x6610
        DB 0ffh, 036h, 014h, 063h, 0ffh, 036h, 012h, 063h ; 0x6620
        CALL    FAR PTR @Op20_1fdc$qnv                 ; 0x6628 9a +st3 -> (20,0x1fdc) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x662d
        DB 0c4h, 05eh, 0fah, 066h, 026h, 0ffh, 077h, 010h ; 0x6630
        CALL    FAR PTR @Op20_202b$qnv                 ; 0x6638 9a +st3 -> (20,0x202b) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x663d
        DB 0c4h, 05eh, 0fah, 066h, 026h, 0c7h, 047h, 010h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 0fah, 066h ; 0x6640
        DB 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 007h, 066h, 03bh ; 0x6650
        DB 046h, 0fah, 00fh, 085h, 071h, 0ffh, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h ; 0x6660
        CALL    FAR PTR @Op38_0060$qnv                 ; 0x666c 9a +st3 -> (38,0x0060) EMITTED
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0e4h, 0ffh, 076h, 0e2h ; 0x6671
        CALL    FAR PTR @Op38_0060$qnv                 ; 0x667a 9a +st3 -> (38,0x0060) EMITTED
        DB 083h                                        ; 0x667f
        DB 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x6680
FN6689:
@Op31_6689$qnv:                          ; = FN6689 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x6689
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; 0x6690
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x6696 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op18_0ac6$qnv                 ; 0x669b 9a +st3 -> (18,0x0ac6) EMITTED
        DB 0c4h, 01eh, 0a2h, 088h, 066h, 026h, 08bh, 047h, 004h, 0ebh, 02fh, 0c4h, 05eh, 0fah, 066h, 026h ; 0x66a0
        DB 083h, 07fh, 010h, 000h, 074h, 01ch, 0c4h, 05eh, 0fah, 066h, 026h, 0ffh, 077h, 010h ; 0x66b0
        CALL    FAR PTR @Op20_202b$qnv                 ; 0x66be 9a +st3 -> (20,0x202b) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0fah, 066h, 026h, 0c7h, 047h, 010h, 000h, 000h ; 0x66c3
        DB 000h, 000h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 004h, 066h, 089h, 046h, 0fah, 066h, 08bh ; 0x66d0
        DB 046h, 0fah, 066h, 03bh, 006h, 0a2h, 088h, 075h, 0c2h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x66e0
FN66f0:
@Op31_66f0$qnv:                          ; = FN66F0 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 014h, 000h ; 0x66f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x66fd 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 0e9h, 0bah, 000h, 016h, 08dh, 046h ; 0x6702
        DB 0f2h, 050h, 0c4h, 05eh, 0fah, 066h, 026h, 0ffh, 077h, 014h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h ; 0x6710
        DB 00eh, 026h, 0ffh, 077h, 00ch, 00eh, 0e8h, 029h, 0d7h, 083h, 0c4h, 00ch, 066h, 083h, 07eh, 00ah ; 0x6720
        DB 000h, 074h, 01ch, 016h, 08dh, 046h, 0eah, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh ; 0x6730
        DB 046h, 0f2h, 050h                            ; 0x6740
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x6743 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h, 00ch, 00ah, 0c0h, 074h, 06ch, 0c4h ; 0x6748
        DB 05eh, 0fah, 066h, 026h, 083h, 07fh, 010h, 000h, 074h, 010h, 0c4h, 05eh, 0fah, 066h, 026h, 0ffh ; 0x6750
        DB 077h, 010h                                  ; 0x6760
        CALL    FAR PTR @Op20_202b$qnv                 ; 0x6762 9a +st3 -> (20,0x202b) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0f2h, 050h, 0ffh ; 0x6767
        DB 036h, 014h, 063h, 0ffh, 036h, 012h, 063h    ; 0x6770
        CALL    FAR PTR @Op20_1fa3$qnv                 ; 0x6777 9a +st3 -> (20,0x1fa3) EMITTED
        DB 083h, 0c4h, 008h, 0c4h                      ; 0x677c
        DB 05eh, 0fah, 026h, 089h, 057h, 012h, 026h, 089h, 047h, 010h, 066h, 06ah, 000h, 066h, 06ah, 000h ; 0x6780
        DB 0c4h, 05eh, 0fah, 026h, 08ah, 047h, 018h, 098h, 050h, 0ffh, 036h, 014h, 063h, 0ffh, 036h, 012h ; 0x6790
        DB 063h, 0c4h, 05eh, 0fah, 066h, 026h, 0ffh, 077h, 014h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00eh ; 0x67a0
        DB 026h, 0ffh, 077h, 00ch, 00eh, 0e8h, 044h, 0aeh, 083h, 0c4h, 016h, 0c4h, 05eh, 0fah, 066h, 026h ; 0x67b0
        DB 08bh, 047h, 004h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 0fah, 066h, 03bh, 006h, 0a2h, 088h ; 0x67c0
        DB 00fh, 085h, 039h, 0ffh                      ; 0x67d0
        CALL    FAR PTR @Op18_0a8a$qnv                 ; 0x67d4 9a +st3 -> (18,0x0a8a) EMITTED
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x67d9
FN67e0:
@Op31_67e0$qnv:                          ; = FN67E0 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x67e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x67ec 9a +st3 -> (1,0x41cb) EMITTED
        DB 080h, 07eh, 00eh, 000h, 074h, 006h, 033h, 0d2h, 033h, 0c0h, 0ebh, 006h, 08bh, 056h, 00ch ; 0x67f1
        DB 08bh, 046h, 00ah, 052h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e1h, 0feh, 083h ; 0x6800; e8 -> 0x66f0 intra-cell
        DB 0c4h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x6810
        CALL    FAR PTR @Op5_0c15$qnv                  ; 0x6818 9a +st3 -> (5,0x0c15) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x681d
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x6820
FN6824:
@Op31_6824$qnv:                          ; = FN6824 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h ; 0x6824
        DB 000h                                        ; 0x6830
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x6831 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 0f6h, 050h, 0c4h, 05eh, 006h, 066h, 026h ; 0x6836
        DB 0ffh, 077h, 014h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00eh, 026h, 0ffh, 077h, 00ch, 00eh, 0e8h ; 0x6840
        DB 000h, 0d6h, 083h, 0c4h, 00ch, 08ah, 046h, 00ah, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h ; 0x6850
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 078h, 0ffh, 083h, 0c4h, 00ah, 08dh, 066h, 0feh, 01fh, 05dh ; 0x6860; e8 -> 0x67e0 intra-cell
        DB 04dh, 0cbh                                  ; 0x6870
FN6872:
@Op31_6872$qnv:                          ; = FN6872 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x6872
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x687e 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 0c4h, 01eh, 0a2h, 088h, 026h, 0ffh, 077h, 006h, 026h, 0ffh ; 0x6883
        DB 077h, 004h, 00eh, 0e8h, 05ah, 0feh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x6890; e8 -> 0x66f0 intra-cell

SEG31C  ENDS
        END
