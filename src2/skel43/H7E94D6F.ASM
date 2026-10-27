; H7E94D6F.ASM - HH16.EXE ord-31 cell [0x47e9,0x4d6f) (1414 B of 27522; seg 31 gid 0x10f0, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 067e72e355a613fd4facb30b34e91ba6 fixups 33 span 1414 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x248, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x93 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x101 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); BYTE SEGDEF at the 0x47e9 start; mints 8 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op11_1ac5$qnv:FAR
        EXTRN   @Op13_486b$qnv:FAR
        EXTRN   @Op13_50d3$qnv:FAR
        EXTRN   @Op13_5110$qnv:FAR
        EXTRN   @Op13_51e2$qnv:FAR
        EXTRN   @Op13_5286$qnv:FAR
        EXTRN   @Op13_540a$qnv:FAR
        EXTRN   @Op13_55c7$qnv:FAR
        EXTRN   @Op13_5766$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op1_4831$qnv:FAR
        EXTRN   @Op21_04a7$qnv:FAR
        EXTRN   @Op30_061e$qnv:FAR
        EXTRN   @Op30_0886$qnv:FAR

        PUBLIC  @Op31_47e9$qnv
        PUBLIC  @Op31_4906$qnv
        PUBLIC  @Op31_4978$qnv
        PUBLIC  @Op31_49e8$qnv
        PUBLIC  @Op31_4b58$qnv
        PUBLIC  @Op31_4c1d$qnv
        PUBLIC  @Op31_4cdf$qnv
        PUBLIC  @Op31_4d39$qnv

SEG31C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN47e9:
@Op31_47e9$qnv:                          ; = FN47E9 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x47e9
        DB 01eh, 08eh, 0d8h, 0b8h, 01ch, 000h          ; 0x47f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x47f6 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 006h                ; 0x47fb
        DB 08bh, 076h, 008h, 057h, 00eh, 0e8h, 007h, 0e2h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h ; 0x4800
        DB 0fah, 0ffh, 036h, 01ch, 063h, 0ffh, 036h, 01ah, 063h, 056h ; 0x4810
        CALL    FAR PTR @Op30_061e$qnv                 ; 0x481a 9a +st3 -> (30,0x061e) EMITTED
        DB 083h                                        ; 0x481f
        DB 0c4h, 006h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 066h, 083h, 07eh, 0fah, 000h, 075h, 012h, 06ah ; 0x4820
        DB 000h, 01eh, 068h, 0eah, 02eh, 01eh, 068h, 0e0h, 02eh ; 0x4830
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x4839 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h                                  ; 0x483e
        DB 00ah, 066h, 083h, 07eh, 0f2h, 000h, 075h, 012h, 06ah, 000h, 01eh, 068h, 005h, 02fh, 01eh, 068h ; 0x4840
        DB 0fdh, 02eh                                  ; 0x4850
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x4852 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 056h                      ; 0x4857
        CALL    FAR PTR @Op30_0886$qnv                 ; 0x485b 9a +st3 -> (30,0x0886) EMITTED
        DB 083h, 0c4h, 002h, 08dh, 046h, 0eah, 016h, 050h, 0c4h, 05eh, 0f2h, 026h, 0c4h, 05fh, 002h, 026h ; 0x4860
        DB 08bh, 007h, 005h, 002h, 000h, 026h, 0ffh, 077h, 002h, 050h, 0b9h, 008h, 000h ; 0x4870
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x487d 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 01ah, 000h, 074h, 00eh, 0c4h, 05eh, 0fah, 066h ; 0x4882
        DB 026h, 08bh, 047h, 018h, 066h, 089h, 046h, 0e6h, 0ebh, 022h, 08bh, 046h, 0fch, 08bh, 056h, 0fah ; 0x4890
        DB 083h, 0c2h, 00ch, 089h, 046h, 0e4h, 089h, 056h, 0e2h, 0c4h, 05eh, 0e2h, 026h, 08bh, 047h, 004h ; 0x48a0
        DB 089h, 046h, 0e8h, 0c4h, 05eh, 0e2h, 026h, 08bh, 007h, 089h, 046h, 0e6h, 0c4h, 05eh, 0f2h, 066h ; 0x48b0
        DB 026h, 0ffh, 077h, 006h, 066h, 0ffh, 076h, 0e6h, 016h, 08dh, 046h, 0eah, 050h ; 0x48c0
        CALL    FAR PTR @Op21_04a7$qnv                 ; 0x48cd 9a +st3 -> (21,0x04a7) EMITTED
        DB 083h, 0c4h, 00ch, 066h, 0ffh, 076h, 0eah, 057h, 090h, 00eh, 0e8h, 08bh, 016h, 083h ; 0x48d2
        DB 0c4h, 006h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 008h, 0c4h ; 0x48e0
        DB 05eh, 0f2h, 026h, 089h, 047h, 00ah, 0c4h, 05eh, 0f6h, 026h, 089h, 077h, 00ah, 05fh, 05eh, 08dh ; 0x48f0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x4900
FN4906:
@Op31_4906$qnv:                          ; = FN4906 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x4906
        DB 0b8h, 008h, 000h                            ; 0x4910
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4913 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 036h, 01ch, 063h, 0ffh, 036h, 01ah, 063h ; 0x4918
        DB 0ffh, 076h, 006h                            ; 0x4920
        CALL    FAR PTR @Op30_061e$qnv                 ; 0x4923 9a +st3 -> (30,0x061e) EMITTED
        DB 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h ; 0x4928
        DB 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 037h, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 00ah, 000h ; 0x4930
        DB 074h, 02dh, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00ah, 090h, 00eh, 0e8h, 0c3h, 017h, 083h, 0c4h ; 0x4940
        DB 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 011h, 0c4h, 05eh ; 0x4950
        DB 0f6h, 026h, 0c4h, 05fh, 00ch, 026h, 08bh, 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h ; 0x4960
        DB 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4970
FN4978:
@Op31_4978$qnv:                          ; = FN4978 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x4978
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x4980
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4985 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh          ; 0x498a
        DB 002h, 002h, 075h, 00dh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 042h, 026h, 08bh, 047h, 040h, 0ebh ; 0x4990
        DB 004h, 033h, 0d2h, 033h, 0c0h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h ; 0x49a0
        DB 074h, 023h, 080h, 07eh, 00ah, 000h, 074h, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x49b0
        CALL    FAR PTR @Op13_50d3$qnv                 ; 0x49be 9a +st3 -> (13,0x50d3) EMITTED
        DB 0ebh, 00bh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x49c3
        CALL    FAR PTR @Op13_5110$qnv                 ; 0x49cb 9a +st3 -> (13,0x5110) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 00ch, 01eh, 068h, 018h, 02fh ; 0x49d0
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x49d9 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h                                  ; 0x49de
        DB 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x49e0
FN49e8:
@Op31_49e8$qnv:                          ; = FN49E8 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x49e8
        DB 08eh, 0d8h, 0b8h, 02eh, 000h                ; 0x49f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x49f5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 046h, 0fdh, 000h, 0c4h, 05eh          ; 0x49fa
        DB 006h, 026h, 080h, 07fh, 002h, 002h, 075h, 00dh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 042h, 026h ; 0x4a00
        DB 08bh, 047h, 040h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 089h, 056h, 0fah, 089h, 046h, 0f8h, 066h ; 0x4a10
        DB 083h, 07eh, 0f8h, 000h, 00fh, 084h, 026h, 001h, 016h, 08dh, 046h, 0d0h, 050h, 066h, 0ffh, 076h ; 0x4a20
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e2h, 0f7h, 083h, 0c4h, 00ch, 016h, 08dh ; 0x4a30
        DB 046h, 0d0h, 050h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h ; 0x4a40
        CALL    FAR PTR @Op13_486b$qnv                 ; 0x4a49 9a +st3 -> (13,0x486b) EMITTED
        DB 083h, 0c4h                                  ; 0x4a4e
        DB 008h, 066h, 083h, 07eh, 00eh, 000h, 074h, 015h, 08dh, 046h, 0e8h, 016h, 050h, 0ffh, 076h, 010h ; 0x4a50
        DB 0ffh, 076h, 00eh, 0b9h, 008h, 000h          ; 0x4a60
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x4a66 9a +st3 -> (1,0x480f) EMITTED
        DB 0ebh, 043h, 016h, 08dh, 046h                ; 0x4a6b
        DB 0d0h, 050h, 0c4h, 05eh, 0f8h, 026h, 08ah, 047h, 06fh, 050h, 0c4h, 05eh, 0f8h, 066h, 026h, 0ffh ; 0x4a70
        DB 077h, 05bh, 0c4h, 05eh, 0f8h, 066h, 026h, 0ffh, 077h, 057h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h ; 0x4a80
        CALL    FAR PTR @Op13_51e2$qnv                 ; 0x4a90 9a +st3 -> (13,0x51e2) EMITTED
        DB 083h, 0c4h, 012h, 08bh, 046h, 0d0h, 089h, 046h, 0e8h, 08bh, 046h ; 0x4a95
        DB 0d4h, 089h, 046h, 0eah, 08bh, 046h, 0d8h, 089h, 046h, 0ech, 08bh, 046h, 0dch, 089h, 046h, 0eeh ; 0x4aa0
        DB 016h, 08dh, 046h, 0f0h, 050h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x4ab0
        DB 0e8h, 08fh, 0f3h, 083h, 0c4h, 00ch, 08dh, 046h, 0e0h, 016h, 050h, 08bh, 046h, 006h, 005h, 01ch ; 0x4ac0
        DB 000h, 0ffh, 076h, 008h, 050h, 0b9h, 008h, 000h ; 0x4ad0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x4ad8 9a +st3 -> (1,0x480f) EMITTED
        DB 08dh, 046h, 0e8h                            ; 0x4add
        DB 08ch, 0d2h, 0b9h, 008h, 000h                ; 0x4ae0
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x4ae5 9a +st3 -> (1,0x4831) EMITTED
        DB 08dh, 046h, 0f0h, 08ch, 0d2h, 0b9h          ; 0x4aea
        DB 008h, 000h                                  ; 0x4af0
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x4af2 9a +st3 -> (1,0x4831) EMITTED
        DB 016h, 08dh, 046h, 0e0h, 050h, 0ffh, 076h, 0fah, 0ffh ; 0x4af7
        DB 076h, 0f8h                                  ; 0x4b00
        CALL    FAR PTR @Op13_5286$qnv                 ; 0x4b02 9a +st3 -> (13,0x5286) EMITTED
        DB 083h, 0c4h, 018h, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x4b07
        DB 047h, 020h, 066h, 03bh, 046h, 0e4h, 075h, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 01ch ; 0x4b10
        DB 066h, 03bh, 046h, 0e0h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0fdh ; 0x4b20
        DB 080h, 07eh, 0fdh, 000h, 074h, 018h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 0e0h, 066h, 0ffh, 076h ; 0x4b30
        DB 0e4h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 099h, 0fah, 083h, 0c4h, 010h, 08ah, 046h ; 0x4b40
        DB 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4b50
FN4b58:
@Op31_4b58$qnv:                          ; = FN4B58 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x4b58
        DB 08eh, 0d8h, 0b8h, 020h, 000h                ; 0x4b60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4b65 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0c7h, 046h, 0fah, 000h, 000h          ; 0x4b6a
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 002h, 002h, 075h, 00dh, 0c4h, 05eh, 006h, 026h ; 0x4b70
        DB 08bh, 057h, 042h, 026h, 08bh, 047h, 040h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 089h, 056h, 0f8h ; 0x4b80
        DB 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 06ah, 016h, 08dh, 046h, 0deh, 050h, 066h ; 0x4b90
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 070h, 0f6h, 083h, 0c4h, 00ch ; 0x4ba0
        DB 016h, 08dh, 046h, 0deh, 050h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x4bb0
        CALL    FAR PTR @Op13_486b$qnv                 ; 0x4bbb 9a +st3 -> (13,0x486b) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 066h, 0ffh ; 0x4bc0
        DB 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x4bd0
        CALL    FAR PTR @Op13_540a$qnv                 ; 0x4bdc 9a +st3 -> (13,0x540a) EMITTED
        DB 083h, 0c4h, 014h, 089h, 056h, 0fch, 089h, 046h, 0fah, 016h, 08dh, 046h, 0eeh, 050h, 066h ; 0x4be1
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0ebh, 0fdh, 083h, 0c4h, 00ch ; 0x4bf0; e8 -> 0x49e8 intra-cell
        DB 0ebh, 00eh, 0ebh, 00ch, 01eh, 068h, 038h, 02fh ; 0x4c00
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x4c08 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x4c0d
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4c10
FN4c1d:
@Op31_4c1d$qnv:                          ; = FN4C1D (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x4c1d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01eh, 000h ; 0x4c20
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4c2a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h                                        ; 0x4c2f
        DB 046h, 0fdh, 000h, 0c4h, 05eh, 016h, 026h, 0c6h, 007h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 07fh ; 0x4c30
        DB 002h, 002h, 075h, 00dh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 042h, 026h, 08bh, 047h, 040h, 0ebh ; 0x4c40
        DB 004h, 033h, 0d2h, 033h, 0c0h, 089h, 056h, 0fah, 089h, 046h, 0f8h, 066h, 083h, 07eh, 0f8h, 000h ; 0x4c50
        DB 074h, 067h, 016h, 08dh, 046h, 0e0h, 050h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x4c60
        DB 006h, 00eh, 0e8h, 0a8h, 0f5h, 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0e0h, 050h, 0ffh, 076h, 0fah ; 0x4c70
        DB 0ffh, 076h, 0f8h                            ; 0x4c80
        CALL    FAR PTR @Op13_486b$qnv                 ; 0x4c83 9a +st3 -> (13,0x486b) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0f0h, 050h ; 0x4c88
        DB 066h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h ; 0x4c90
        CALL    FAR PTR @Op13_55c7$qnv                 ; 0x4c9e 9a +st3 -> (13,0x55c7) EMITTED
        DB 083h, 0c4h, 010h, 088h, 046h, 0fdh, 016h, 08dh, 046h, 0f0h, 050h, 066h, 0ffh ; 0x4ca3
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 02ch, 0fdh, 083h, 0c4h, 00ch, 0c4h ; 0x4cb0; e8 -> 0x49e8 intra-cell
        DB 05eh, 016h, 026h, 088h, 007h, 0ebh, 00eh, 0ebh, 00ch, 01eh, 068h, 057h, 02fh ; 0x4cc0
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x4ccd 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4cd2
FN4cdf:
@Op31_4cdf$qnv:                          ; = FN4CDF (the SEG31C wiring public, relay mint law)
        DB 08ch                                        ; 0x4cdf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x4ce0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4cec 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 002h, 002h, 075h, 00dh, 0c4h, 05eh, 006h, 026h, 08bh ; 0x4cf1
        DB 057h, 042h, 026h, 08bh, 047h, 040h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 089h, 056h, 0fch, 089h ; 0x4d00
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x4d10
        CALL    FAR PTR @Op13_5766$qnv                 ; 0x4d1f 9a +st3 -> (13,0x5766) EMITTED
        DB 0ebh, 009h, 01eh, 068h, 076h, 02fh          ; 0x4d24
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x4d2a 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h                                        ; 0x4d2f
        DB 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4d30
FN4d39:
@Op31_4d39$qnv:                          ; = FN4D39 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x4d39
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; 0x4d40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4d46 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c7h, 046h, 0fch, 000h, 000h                ; 0x4d4b
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 089h, 046h, 0fah, 066h ; 0x4d50
        DB 08bh, 046h, 0fah, 066h, 00fh, 0a4h, 0c2h, 010h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4d60

SEG31C  ENDS
        END
