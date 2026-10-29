; U3945845.ASM - UNLOCK.EXE ord-31 cell [0x5394,0x5845) (1201 B of 27282; seg 31 gid 0x10f0, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 4b83fdaabb887372ebb1c19c8051b5c8 fixups 32 span 1201 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x245, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x80 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x88 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); WORD SEGDEF at the 0x5394 start; mints 13 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op13_1bed$qnv:FAR
        EXTRN   @Op13_1c39$qnv:FAR
        EXTRN   @Op13_1dbd$qnv:FAR
        EXTRN   @Op13_21f8$qnv:FAR
        EXTRN   @Op13_2269$qnv:FAR
        EXTRN   @Op13_5143$qnv:FAR
        EXTRN   @Op13_5170$qnv:FAR
        EXTRN   @Op13_519d$qnv:FAR
        EXTRN   @Op13_51b4$qnv:FAR
        EXTRN   @Op19_0c7d$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op7_0260$qnv:FAR
        EXTRN   @Op7_07b7$qnv:FAR
        EXTRN   @Op31_5386$qnv:FAR
        EXTRN   @Op31_0000$qnv:FAR

        PUBLIC  @Op31_5394$qnv
        PUBLIC  @Op31_5417$qnv
        PUBLIC  @Op31_5454$qnv
        PUBLIC  @Op31_5491$qnv
        PUBLIC  @Op31_54d3$qnv
        PUBLIC  @Op31_554f$qnv
        PUBLIC  @Op31_55c5$qnv
        PUBLIC  @Op31_563e$qnv
        PUBLIC  @Op31_56c0$qnv
        PUBLIC  @Op31_5714$qnv
        PUBLIC  @Op31_5768$qnv
        PUBLIC  @Op31_57c5$qnv
        PUBLIC  @Op31_57eb$qnv

SEG31C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN5394:
@Op31_5394$qnv:                          ; = FN5394 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 078h ; 0x5394
        DB 000h                                        ; 0x53a0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 0b8h                                   ; 0x53a6
        DB      0ffh, 0ffh              ; 0x0013 +st2 -> (31,0x0000) X2942 (BandDrift43-117: was DW OFFSET @Op31_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh                                   ; 0x53a9
        DB      0ffh, 0ffh                     ; 0x0016 +st5 -> (31,0x5386) X2942 (XSegRevert-113: was DW SEG @Op31_5386$qnv; ff ff placeholder + st5_sites.json loc5 row)
        CALL    FAR PTR @Op40_0000$qnv            ; 0x0019 9a +st3 -> (40,0x0000) X2942
        DB 0c7h, 046h, 092h, 006h, 000h, 06ah, 000h, 016h, 08dh, 046h, 0a4h, 050h ; 0x53b1
        CALL    FAR PTR @Op7_0260$qnv                  ; 0x53bd 9a +st3 -> (7,0x0260) EMITTED
        DB 083h, 0c4h, 006h, 08dh, 046h, 0beh, 016h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x53c2
        DB 0b9h, 022h, 000h                            ; 0x53d0
        CALL    FAR PTR @Op1_480f$qnv             ; 0x0040 9a +st3 -> (1,0x480f) X2942
        DB 066h, 0c7h, 046h, 0e4h, 0ffh, 0ffh, 0ffh, 0ffh ; 0x53d8
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h, 06ah, 000h, 01eh, 068h, 03fh, 02ah, 016h, 08dh, 046h ; 0x53e0
        DB 0a4h, 050h                                  ; 0x53f0
        CALL    FAR PTR @Op19_0c7d$qnv                 ; 0x53f2 9a +st3 -> (19,0x0c7d) EMITTED
        DB 083h, 0c4h, 010h, 06ah, 002h, 016h, 08dh, 046h, 0a4h ; 0x53f7
        DB 050h                                        ; 0x5400
        CALL    FAR PTR @Op7_07b7$qnv                  ; 0x5401 9a +st3 -> (7,0x07b7) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 046h, 086h, 036h, 0a3h, 014h, 000h ; 0x5406
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x5410
FN5417:
@Op31_5417$qnv:                          ; = FN5417 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x5417
        DB 0d8h, 0b8h, 008h, 000h                      ; 0x5420
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0091 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 066h, 083h, 07eh, 006h, 000h, 074h    ; 0x5429
        DB 017h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 054h, 0ffh ; 0x5430; e8 -> 0x5394 intra-cell
        DB 083h, 0c4h, 008h, 08bh, 076h, 0f8h, 0ebh, 002h, 033h, 0f6h, 08bh, 0c6h, 05eh, 08dh, 066h, 0feh ; 0x5440
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x5450
FN5454:
@Op31_5454$qnv:                          ; = FN5454 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h ; 0x5454
        DB 000h                                        ; 0x5460
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00ce 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 066h, 083h, 07eh, 006h, 000h, 074h, 017h, 016h, 08dh ; 0x5466
        DB 046h, 0f6h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 017h, 0ffh, 083h, 0c4h, 008h ; 0x5470; e8 -> 0x5394 intra-cell
        DB 08bh, 076h, 0fah, 0ebh, 002h, 033h, 0f6h, 08bh, 0c6h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x5480
        DB 0cbh                                        ; 0x5490
FN5491:
@Op31_5491$qnv:                          ; = FN5491 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x5491
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x010b 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 066h, 083h, 07eh, 006h, 000h, 074h, 01ch, 016h, 08dh, 046h, 0f6h, 050h ; 0x54a3
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0dah, 0feh, 083h, 0c4h, 008h, 08bh, 046h, 0fch ; 0x54b0; e8 -> 0x5394 intra-cell
        DB 003h, 046h, 0fah, 08bh, 0f0h, 0ebh, 002h, 033h, 0f6h, 08bh, 0c6h, 05eh, 08dh, 066h, 0feh, 01fh ; 0x54c0
        DB 05dh, 04dh, 0cbh                            ; 0x54d0
FN54d3:
@Op31_54d3$qnv:                          ; = FN54D3 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x54d3
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x014d 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0abh, 0d5h, 083h, 0c4h, 002h, 089h ; 0x54e5
        DB 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 04ch, 0c4h, 05eh, 0fah, 066h ; 0x54f0
        DB 026h, 083h, 07fh, 040h, 000h, 074h, 041h, 016h, 08dh, 046h, 0f2h, 050h, 016h, 08dh, 046h, 0f6h ; 0x5500
        DB 050h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x5510
        CALL    FAR PTR @Op13_2269$qnv            ; 0x0189 9a +st3 -> (13,0x2269) X2942
        DB 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 0f2h, 066h, 0ffh, 076h, 0f6h, 0ffh, 076h, 00ch, 0ffh ; 0x5521
        DB 076h, 00ah, 0ffh, 076h, 008h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x5530
        CALL    FAR PTR @Op13_1dbd$qnv            ; 0x01ad 9a +st3 -> (13,0x1dbd) X2942
        DB 083h, 0c4h, 012h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5545
FN554f:
@Op31_554f$qnv:                          ; = FN554F (the SEG31C wiring public, relay mint law)
        DB 08ch                                        ; 0x554f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x5550
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01c9 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 02fh, 0d5h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h ; 0x5561
        DB 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 046h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h ; 0x5570
        DB 000h, 074h, 03bh, 016h, 08dh, 046h, 0f2h, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0c4h, 05eh, 0fah ; 0x5580
        DB 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x5590
        CALL    FAR PTR @Op13_2269$qnv            ; 0x0205 9a +st3 -> (13,0x2269) X2942
        DB 083h, 0c4h, 00ch                            ; 0x559d
        DB 066h, 0ffh, 076h, 0f2h, 066h, 0ffh, 076h, 0f6h, 0ffh, 076h, 008h, 0c4h, 05eh, 0fah, 026h, 0ffh ; 0x55a0
        DB 077h, 042h, 026h, 0ffh, 077h, 040h          ; 0x55b0
        CALL    FAR PTR @Op13_21f8$qnv            ; 0x0223 9a +st3 -> (13,0x21f8) X2942
        DB 083h, 0c4h, 00eh, 08dh, 066h                ; 0x55bb
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x55c0
FN55c5:
@Op31_55c5$qnv:                          ; = FN55C5 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x55c5
        DB 00ch, 000h                                  ; 0x55d0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x023f 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0b9h, 0d4h, 083h, 0c4h ; 0x55d7
        DB 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 049h, 0c4h, 05eh ; 0x55e0
        DB 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 03eh, 016h, 08dh, 046h, 0f2h, 050h, 016h, 08dh ; 0x55f0
        DB 046h, 0f6h, 050h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x5600
        CALL    FAR PTR @Op13_2269$qnv            ; 0x027b 9a +st3 -> (13,0x2269) X2942
        DB 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 0f2h, 066h, 0ffh, 076h, 0f6h, 0ffh, 076h ; 0x5613
        DB 00ah, 0ffh, 076h, 008h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x5620
        CALL    FAR PTR @Op13_1bed$qnv            ; 0x029c 9a +st3 -> (13,0x1bed) X2942
        DB 083h, 0c4h, 010h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5634
FN563e:
@Op31_563e$qnv:                          ; = FN563E (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x563e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x5640
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02b8 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 040h, 0d4h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x5650
        DB 066h, 083h, 07eh, 0fah, 000h, 074h, 050h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h ; 0x5660
        DB 074h, 045h, 016h, 08dh, 046h, 0f2h, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0c4h, 05eh, 0fah, 026h ; 0x5670
        DB 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h    ; 0x5680
        CALL    FAR PTR @Op13_2269$qnv            ; 0x02f4 9a +st3 -> (13,0x2269) X2942
        DB 083h, 0c4h, 00ch, 066h                      ; 0x568c
        DB 0ffh, 076h, 0f2h, 066h, 0ffh, 076h, 0f6h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0c4h, 05eh, 0fah ; 0x5690
        DB 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x56a0
        CALL    FAR PTR @Op13_1c39$qnv            ; 0x0315 9a +st3 -> (13,0x1c39) X2942
        DB 083h, 0c4h, 010h                            ; 0x56ad
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x56b0
FN56c0:
@Op31_56c0$qnv:                          ; = FN56C0 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x56c0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x033a 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0beh, 0d3h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h ; 0x56d2
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 024h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh ; 0x56e0
        DB 040h, 000h, 074h, 019h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h ; 0x56f0
        DB 042h, 026h, 0ffh, 077h, 040h                ; 0x5700
        CALL    FAR PTR @Op13_5143$qnv            ; 0x0372 9a +st3 -> (13,0x5143) X2942
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh          ; 0x570a
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x5710
FN5714:
@Op31_5714$qnv:                          ; = FN5714 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x5714
        DB 000h                                        ; 0x5720
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x038e 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 06ah, 0d3h, 083h, 0c4h, 002h ; 0x5726
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 024h, 0c4h, 05eh, 0fah ; 0x5730
        DB 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 019h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0c4h, 05eh ; 0x5740
        DB 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x5750
        CALL    FAR PTR @Op13_5170$qnv            ; 0x03c6 9a +st3 -> (13,0x5170) X2942
        DB 083h, 0c4h                                  ; 0x575e
        DB 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5760
FN5768:
@Op31_5768$qnv:                          ; = FN5768 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x5768
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x5770
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03e2 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 016h          ; 0x577a
        DB 0d3h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h ; 0x5780
        DB 02bh, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 020h, 0ffh, 076h, 00ah, 0ffh ; 0x5790
        DB 076h, 008h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x57a0
        CALL    FAR PTR @Op13_519d$qnv            ; 0x041a 9a +st3 -> (13,0x519d) X2942
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 08dh, 066h ; 0x57b2
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x57c0
FN57c5:
@Op31_57c5$qnv:                          ; = FN57C5 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x57c5
        DB 0c0h                                        ; 0x57d0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x043e 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 008h, 056h, 056h, 0ffh, 076h, 006h, 00eh ; 0x57d6
        DB 0e8h, 085h, 0ffh, 083h, 0c4h, 006h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x57e0; e8 -> 0x5768 intra-cell
FN57eb:
@Op31_57eb$qnv:                          ; = FN57EB (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x57eb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x57f0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0465 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h                            ; 0x57fd
        DB 00eh, 0e8h, 093h, 0d2h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh ; 0x5800
        DB 0fah, 000h, 074h, 028h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 01dh, 0ffh ; 0x5810
        DB 076h, 008h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x5820
        CALL    FAR PTR @Op13_51b4$qnv            ; 0x049a 9a +st3 -> (13,0x51b4) X2942
        DB 083h, 0c4h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 08dh, 066h ; 0x5832
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x5840

; DEBT rows:
;   0x53aa st5 -> (31,0x5386) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x53a7 st2 -> (31,0x0000) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)

SEG31C  ENDS
        END
