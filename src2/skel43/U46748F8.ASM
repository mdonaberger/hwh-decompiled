; U46748F8.ASM - UNLOCK.EXE ord-31 cell [0x4467,0x48f8) (1169 B of 27282; seg 31 gid 0x10f0, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 05aada348dccb90a09e38a3aa716b25c fixups 26 span 1169 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x245, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x80 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x88 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); BYTE SEGDEF at the 0x4467 start; mints 9 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op11_1ac5$qnv:FAR
        EXTRN   @Op13_30b4$qnv:FAR
        EXTRN   @Op13_4e60$qnv:FAR
        EXTRN   @Op13_50d3$qnv:FAR
        EXTRN   @Op13_5110$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op1_4831$qnv:FAR
        EXTRN   @Op21_04a7$qnv:FAR
        EXTRN   @Op30_061e$qnv:FAR
        EXTRN   @Op30_0886$qnv:FAR

        PUBLIC  @Op31_4467$qnv
        PUBLIC  @Op31_44f4$qnv
        PUBLIC  @Op31_45b9$qnv
        PUBLIC  @Op31_45ff$qnv
        PUBLIC  @Op31_4648$qnv
        PUBLIC  @Op31_469d$qnv
        PUBLIC  @Op31_46f9$qnv
        PUBLIC  @Op31_4816$qnv
        PUBLIC  @Op31_4888$qnv

SEG31C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN4467:
@Op31_4467$qnv:                          ; = FN4467 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x4467
        DB 0d8h, 0b8h, 004h, 000h                      ; 0x4470
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4474 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 037h, 0e5h    ; 0x4479
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 05dh ; 0x4480
        DB 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 002h, 002h, 075h, 053h, 08dh, 046h, 008h, 08ch, 0d2h, 0b9h ; 0x4490
        DB 008h, 000h                                  ; 0x44a0
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x44a2 9a +st3 -> (1,0x4831) EMITTED
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 005h, 00ch, 000h ; 0x44a7
        DB 0b9h, 008h, 000h                            ; 0x44b0
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x44b3 9a +st3 -> (1,0x4831) EMITTED
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h ; 0x44b8
        DB 066h, 0ffh, 083h, 0c4h, 014h, 0c4h, 05eh, 0fah, 08bh, 046h, 008h, 026h, 089h, 047h, 00ch, 0c4h ; 0x44c0
        DB 05eh, 0fah, 08bh, 046h, 00ah, 026h, 089h, 047h, 00eh, 0c4h, 05eh, 0fah, 08bh, 046h, 00ch, 026h ; 0x44d0
        DB 089h, 047h, 010h, 0c4h, 05eh, 0fah, 08bh, 046h, 00eh, 026h, 089h, 047h, 012h, 08dh, 066h, 0feh ; 0x44e0
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x44f0
FN44f4:
@Op31_44f4$qnv:                          ; = FN44F4 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h ; 0x44f4
        DB 000h                                        ; 0x4500
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4501 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0f2h, 066h, 08bh ; 0x4506
        DB 046h, 00eh, 066h, 089h, 046h, 0eeh, 08dh, 046h, 0f6h, 016h, 050h, 08bh, 046h, 006h, 005h, 01ch ; 0x4510
        DB 000h, 0ffh, 076h, 008h, 050h, 0b9h, 008h, 000h ; 0x4520
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x4528 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 006h                            ; 0x452d
        DB 026h, 080h, 07fh, 002h, 002h, 075h, 018h, 016h, 08dh, 046h, 0eeh, 050h, 0c4h, 05eh, 006h, 026h ; 0x4530
        DB 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h    ; 0x4540
        CALL    FAR PTR @Op13_4e60$qnv                 ; 0x4547 9a +st3 -> (13,0x4e60) EMITTED
        DB 083h, 0c4h, 008h, 0c4h                      ; 0x454c
        DB 05eh, 006h, 08bh, 046h, 0eeh, 026h, 089h, 047h, 01ch, 0c4h, 05eh, 006h, 08bh, 046h, 0f0h, 026h ; 0x4550
        DB 089h, 047h, 01eh, 0c4h, 05eh, 006h, 08bh, 046h, 0f2h, 026h, 089h, 047h, 020h, 0c4h, 05eh, 006h ; 0x4560
        DB 08bh, 046h, 0f4h, 026h, 089h, 047h, 022h, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x4570
        DB 00eh, 0e8h, 0b3h, 0ddh, 083h, 0c4h, 008h, 066h, 0ffh, 076h, 012h, 08dh, 046h, 0eeh, 08ch, 0d2h ; 0x4580
        DB 0b9h, 008h, 000h                            ; 0x4590
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x4593 9a +st3 -> (1,0x4831) EMITTED
        DB 08dh, 046h, 0f6h, 08ch, 0d2h, 0b9h, 008h, 000h ; 0x4598
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x45a0 9a +st3 -> (1,0x4831) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 022h, 0feh, 083h ; 0x45a5
        DB 0c4h, 018h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x45b0
FN45b9:
@Op31_45b9$qnv:                          ; = FN45B9 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x45b9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x45c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x45c5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh          ; 0x45ca
        DB 047h, 020h, 0c4h, 05eh, 00ah, 066h, 026h, 089h, 007h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h ; 0x45d0
        DB 01ch, 0c4h, 05eh, 00eh, 066h, 026h, 089h, 007h, 0ebh, 011h, 0c4h, 05eh, 00eh, 066h, 033h, 0c0h ; 0x45e0
        DB 066h, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 066h, 026h, 089h, 007h, 01fh, 05dh, 04dh, 0cbh ; 0x45f0
FN45ff:
@Op31_45ff$qnv:                          ; = FN45FF (the SEG31C wiring public, relay mint law)
        DB 08ch                                        ; 0x45ff
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x4600
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x460c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 09fh, 0e3h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h ; 0x4611
        DB 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 019h, 066h, 0ffh, 076h, 010h, 066h, 0ffh, 076h, 00ch ; 0x4620
        DB 066h, 0ffh, 076h, 008h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0b6h, 0feh, 083h, 0c4h ; 0x4630; e8 -> 0x44f4 intra-cell
        DB 010h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4640
FN4648:
@Op31_4648$qnv:                          ; = FN4648 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x4648
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x4650
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4655 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 036h          ; 0x465a
        DB 0e4h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h ; 0x4660
        DB 025h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 01ah, 0ffh, 076h, 00ch, 066h ; 0x4670
        DB 0ffh, 076h, 008h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x4680
        CALL    FAR PTR @Op13_30b4$qnv                 ; 0x468e 9a +st3 -> (13,0x30b4) EMITTED
        DB 083h, 0c4h, 00ah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4693
FN469d:
@Op31_469d$qnv:                          ; = FN469D (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x469d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x46a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x46aa 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh                                        ; 0x46af
        DB 076h, 006h, 00eh, 0e8h, 001h, 0e3h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h ; 0x46b0
        DB 083h, 07eh, 0fah, 000h, 074h, 01bh, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh ; 0x46c0
        DB 076h, 008h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0ddh, 0feh, 083h, 0c4h, 00ch, 0ebh ; 0x46d0; e8 -> 0x45b9 intra-cell
        DB 011h, 0c4h, 05eh, 00ch, 066h, 033h, 0c0h, 066h, 026h, 089h, 007h, 0c4h, 05eh, 008h, 066h, 026h ; 0x46e0
        DB 089h, 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x46f0
FN46f9:
@Op31_46f9$qnv:                          ; = FN46F9 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x46f9
        DB 01eh, 08eh, 0d8h, 0b8h, 01ch, 000h          ; 0x4700
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4706 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 006h                ; 0x470b
        DB 08bh, 076h, 008h, 057h, 00eh, 0e8h, 07ch, 0e2h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h ; 0x4710
        DB 0fah, 0ffh, 036h, 004h, 05ah, 0ffh, 036h, 002h, 05ah, 056h ; 0x4720
        CALL    FAR PTR @Op30_061e$qnv                 ; 0x472a 9a +st3 -> (30,0x061e) EMITTED
        DB 083h                                        ; 0x472f
        DB 0c4h, 006h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 066h, 083h, 07eh, 0fah, 000h, 075h, 012h, 06ah ; 0x4730
        DB 000h, 01eh, 068h, 0d6h, 027h, 01eh, 068h, 0cch, 027h ; 0x4740
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x4749 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h                                  ; 0x474e
        DB 00ah, 066h, 083h, 07eh, 0f2h, 000h, 075h, 012h, 06ah, 000h, 01eh, 068h, 0f1h, 027h, 01eh, 068h ; 0x4750
        DB 0e9h, 027h                                  ; 0x4760
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x4762 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 056h                      ; 0x4767
        CALL    FAR PTR @Op30_0886$qnv                 ; 0x476b 9a +st3 -> (30,0x0886) EMITTED
        DB 083h, 0c4h, 002h, 08dh, 046h, 0eah, 016h, 050h, 0c4h, 05eh, 0f2h, 026h, 0c4h, 05fh, 002h, 026h ; 0x4770
        DB 08bh, 007h, 005h, 002h, 000h, 026h, 0ffh, 077h, 002h, 050h, 0b9h, 008h, 000h ; 0x4780
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x478d 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 01ah, 000h, 074h, 00eh, 0c4h, 05eh, 0fah, 066h ; 0x4792
        DB 026h, 08bh, 047h, 018h, 066h, 089h, 046h, 0e6h, 0ebh, 022h, 08bh, 046h, 0fch, 08bh, 056h, 0fah ; 0x47a0
        DB 083h, 0c2h, 00ch, 089h, 046h, 0e4h, 089h, 056h, 0e2h, 0c4h, 05eh, 0e2h, 026h, 08bh, 047h, 004h ; 0x47b0
        DB 089h, 046h, 0e8h, 0c4h, 05eh, 0e2h, 026h, 08bh, 007h, 089h, 046h, 0e6h, 0c4h, 05eh, 0f2h, 066h ; 0x47c0
        DB 026h, 0ffh, 077h, 006h, 066h, 0ffh, 076h, 0e6h, 016h, 08dh, 046h, 0eah, 050h ; 0x47d0
        CALL    FAR PTR @Op21_04a7$qnv                 ; 0x47dd 9a +st3 -> (21,0x04a7) EMITTED
        DB 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 0eah, 057h, 090h, 00eh, 0e8h, 08bh, 016h, 083h ; 0x47e2
        DB 0c4h, 006h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 008h, 0c4h ; 0x47f0
        DB 05eh, 0f2h, 026h, 089h, 047h, 00ah, 0c4h, 05eh, 0f6h, 026h, 089h, 077h, 00ah, 05fh, 05eh, 08dh ; 0x4800
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x4810
FN4816:
@Op31_4816$qnv:                          ; = FN4816 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x4816
        DB 0b8h, 008h, 000h                            ; 0x4820
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4823 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 036h, 004h, 05ah, 0ffh, 036h, 002h, 05ah ; 0x4828
        DB 0ffh, 076h, 006h                            ; 0x4830
        CALL    FAR PTR @Op30_061e$qnv                 ; 0x4833 9a +st3 -> (30,0x061e) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h ; 0x4838
        DB 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 037h, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 00ah, 000h ; 0x4840
        DB 074h, 02dh, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00ah, 090h, 00eh, 0e8h, 0c3h, 017h, 083h, 0c4h ; 0x4850
        DB 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 011h, 0c4h, 05eh ; 0x4860
        DB 0f6h, 026h, 0c4h, 05fh, 00ch, 026h, 08bh, 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h ; 0x4870
        DB 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4880
FN4888:
@Op31_4888$qnv:                          ; = FN4888 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x4888
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x4890
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4895 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh          ; 0x489a
        DB 002h, 002h, 075h, 00dh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 042h, 026h, 08bh, 047h, 040h, 0ebh ; 0x48a0
        DB 004h, 033h, 0d2h, 033h, 0c0h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h ; 0x48b0
        DB 074h, 023h, 080h, 07eh, 00ah, 000h, 074h, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x48c0
        CALL    FAR PTR @Op13_50d3$qnv                 ; 0x48ce 9a +st3 -> (13,0x50d3) EMITTED
        DB 0ebh, 00bh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x48d3
        CALL    FAR PTR @Op13_5110$qnv                 ; 0x48db 9a +st3 -> (13,0x5110) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 00ch, 01eh, 068h, 004h, 028h ; 0x48e0
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x48e9 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h                                  ; 0x48ee
        DB 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x48f0

SEG31C  ENDS
        END
