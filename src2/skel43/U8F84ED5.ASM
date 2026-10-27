; U8F84ED5.ASM - UNLOCK.EXE ord-31 cell [0x48f8,0x4ed5) (1501 B of 27282; seg 31 gid 0x10f0, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 8ad4e8ed51518326e50dd90204431d53 fixups 33 span 1501 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x245, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x80 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x88 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); WORD SEGDEF at the 0x48f8 start; mints 9 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_1ac5$qnv:FAR
        EXTRN   @Op13_486b$qnv:FAR
        EXTRN   @Op13_4eb8$qnv:FAR
        EXTRN   @Op13_51e2$qnv:FAR
        EXTRN   @Op13_5286$qnv:FAR
        EXTRN   @Op13_540a$qnv:FAR
        EXTRN   @Op13_55c7$qnv:FAR
        EXTRN   @Op13_5766$qnv:FAR
        EXTRN   @Op13_57c4$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op1_4831$qnv:FAR
        EXTRN   @Op20_16d0$qnv:FAR
        EXTRN   @Op20_1744$qnv:FAR

        PUBLIC  @Op31_48f8$qnv
        PUBLIC  @Op31_4a68$qnv
        PUBLIC  @Op31_4b2d$qnv
        PUBLIC  @Op31_4bef$qnv
        PUBLIC  @Op31_4c49$qnv
        PUBLIC  @Op31_4c7f$qnv
        PUBLIC  @Op31_4d21$qnv
        PUBLIC  @Op31_4dfd$qnv
        PUBLIC  @Op31_4e86$qnv

SEG31C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN48f8:
@Op31_48f8$qnv:                          ; = FN48F8 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x48f8
        DB 08eh, 0d8h, 0b8h, 02eh, 000h                ; 0x4900
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4905 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 046h, 0fdh, 000h, 0c4h, 05eh          ; 0x490a
        DB 006h, 026h, 080h, 07fh, 002h, 002h, 075h, 00dh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 042h, 026h ; 0x4910
        DB 08bh, 047h, 040h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 089h, 056h, 0fah, 089h, 046h, 0f8h, 066h ; 0x4920
        DB 083h, 07eh, 0f8h, 000h, 00fh, 084h, 026h, 001h, 016h, 08dh, 046h, 0d0h, 050h, 066h, 0ffh, 076h ; 0x4930
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e2h, 0f7h, 083h, 0c4h, 00ch, 016h, 08dh ; 0x4940
        DB 046h, 0d0h, 050h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h ; 0x4950
        CALL    FAR PTR @Op13_486b$qnv                 ; 0x4959 9a +st3 -> (13,0x486b) EMITTED
        DB 083h, 0c4h                                  ; 0x495e
        DB 008h, 066h, 083h, 07eh, 00eh, 000h, 074h, 015h, 08dh, 046h, 0e8h, 016h, 050h, 0ffh, 076h, 010h ; 0x4960
        DB 0ffh, 076h, 00eh, 0b9h, 008h, 000h          ; 0x4970
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x4976 9a +st3 -> (1,0x480f) EMITTED
        DB 0ebh, 043h, 016h, 08dh, 046h                ; 0x497b
        DB 0d0h, 050h, 0c4h, 05eh, 0f8h, 026h, 08ah, 047h, 06fh, 050h, 0c4h, 05eh, 0f8h, 066h, 026h, 0ffh ; 0x4980
        DB 077h, 05bh, 0c4h, 05eh, 0f8h, 066h, 026h, 0ffh, 077h, 057h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h ; 0x4990
        CALL    FAR PTR @Op13_51e2$qnv                 ; 0x49a0 9a +st3 -> (13,0x51e2) EMITTED
        DB 083h, 0c4h, 012h, 08bh, 046h, 0d0h, 089h, 046h, 0e8h, 08bh, 046h ; 0x49a5
        DB 0d4h, 089h, 046h, 0eah, 08bh, 046h, 0d8h, 089h, 046h, 0ech, 08bh, 046h, 0dch, 089h, 046h, 0eeh ; 0x49b0
        DB 016h, 08dh, 046h, 0f0h, 050h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x49c0
        DB 0e8h, 08fh, 0f3h, 083h, 0c4h, 00ch, 08dh, 046h, 0e0h, 016h, 050h, 08bh, 046h, 006h, 005h, 01ch ; 0x49d0
        DB 000h, 0ffh, 076h, 008h, 050h, 0b9h, 008h, 000h ; 0x49e0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x49e8 9a +st3 -> (1,0x480f) EMITTED
        DB 08dh, 046h, 0e8h                            ; 0x49ed
        DB 08ch, 0d2h, 0b9h, 008h, 000h                ; 0x49f0
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x49f5 9a +st3 -> (1,0x4831) EMITTED
        DB 08dh, 046h, 0f0h, 08ch, 0d2h, 0b9h          ; 0x49fa
        DB 008h, 000h                                  ; 0x4a00
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x4a02 9a +st3 -> (1,0x4831) EMITTED
        DB 016h, 08dh, 046h, 0e0h, 050h, 0ffh, 076h, 0fah, 0ffh ; 0x4a07
        DB 076h, 0f8h                                  ; 0x4a10
        CALL    FAR PTR @Op13_5286$qnv                 ; 0x4a12 9a +st3 -> (13,0x5286) EMITTED
        DB 083h, 0c4h, 018h, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x4a17
        DB 047h, 020h, 066h, 03bh, 046h, 0e4h, 075h, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 01ch ; 0x4a20
        DB 066h, 03bh, 046h, 0e0h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0fdh ; 0x4a30
        DB 080h, 07eh, 0fdh, 000h, 074h, 018h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 0e0h, 066h, 0ffh, 076h ; 0x4a40
        DB 0e4h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 099h, 0fah, 083h, 0c4h, 010h, 08ah, 046h ; 0x4a50
        DB 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4a60
FN4a68:
@Op31_4a68$qnv:                          ; = FN4A68 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x4a68
        DB 08eh, 0d8h, 0b8h, 020h, 000h                ; 0x4a70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4a75 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0c7h, 046h, 0fah, 000h, 000h          ; 0x4a7a
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 002h, 002h, 075h, 00dh, 0c4h, 05eh, 006h, 026h ; 0x4a80
        DB 08bh, 057h, 042h, 026h, 08bh, 047h, 040h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 089h, 056h, 0f8h ; 0x4a90
        DB 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 06ah, 016h, 08dh, 046h, 0deh, 050h, 066h ; 0x4aa0
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 070h, 0f6h, 083h, 0c4h, 00ch ; 0x4ab0
        DB 016h, 08dh, 046h, 0deh, 050h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x4ac0
        CALL    FAR PTR @Op13_486b$qnv                 ; 0x4acb 9a +st3 -> (13,0x486b) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 066h, 0ffh ; 0x4ad0
        DB 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h ; 0x4ae0
        CALL    FAR PTR @Op13_540a$qnv                 ; 0x4aec 9a +st3 -> (13,0x540a) EMITTED
        DB 083h, 0c4h, 014h, 089h, 056h, 0fch, 089h, 046h, 0fah, 016h, 08dh, 046h, 0eeh, 050h, 066h ; 0x4af1
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0ebh, 0fdh, 083h, 0c4h, 00ch ; 0x4b00; e8 -> 0x48f8 intra-cell
        DB 0ebh, 00eh, 0ebh, 00ch, 01eh, 068h, 024h, 028h ; 0x4b10
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x4b18 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x4b1d
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4b20
FN4b2d:
@Op31_4b2d$qnv:                          ; = FN4B2D (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x4b2d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01eh, 000h ; 0x4b30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4b3a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h                                        ; 0x4b3f
        DB 046h, 0fdh, 000h, 0c4h, 05eh, 016h, 026h, 0c6h, 007h, 000h, 0c4h, 05eh, 006h, 026h, 080h, 07fh ; 0x4b40
        DB 002h, 002h, 075h, 00dh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 042h, 026h, 08bh, 047h, 040h, 0ebh ; 0x4b50
        DB 004h, 033h, 0d2h, 033h, 0c0h, 089h, 056h, 0fah, 089h, 046h, 0f8h, 066h, 083h, 07eh, 0f8h, 000h ; 0x4b60
        DB 074h, 067h, 016h, 08dh, 046h, 0e0h, 050h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x4b70
        DB 006h, 00eh, 0e8h, 0a8h, 0f5h, 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0e0h, 050h, 0ffh, 076h, 0fah ; 0x4b80
        DB 0ffh, 076h, 0f8h                            ; 0x4b90
        CALL    FAR PTR @Op13_486b$qnv                 ; 0x4b93 9a +st3 -> (13,0x486b) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0f0h, 050h ; 0x4b98
        DB 066h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h ; 0x4ba0
        CALL    FAR PTR @Op13_55c7$qnv                 ; 0x4bae 9a +st3 -> (13,0x55c7) EMITTED
        DB 083h, 0c4h, 010h, 088h, 046h, 0fdh, 016h, 08dh, 046h, 0f0h, 050h, 066h, 0ffh ; 0x4bb3
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 02ch, 0fdh, 083h, 0c4h, 00ch, 0c4h ; 0x4bc0; e8 -> 0x48f8 intra-cell
        DB 05eh, 016h, 026h, 088h, 007h, 0ebh, 00eh, 0ebh, 00ch, 01eh, 068h, 043h, 028h ; 0x4bd0
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x4bdd 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4be2
FN4bef:
@Op31_4bef$qnv:                          ; = FN4BEF (the SEG31C wiring public, relay mint law)
        DB 08ch                                        ; 0x4bef
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x4bf0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4bfc 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 002h, 002h, 075h, 00dh, 0c4h, 05eh, 006h, 026h, 08bh ; 0x4c01
        DB 057h, 042h, 026h, 08bh, 047h, 040h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 089h, 056h, 0fch, 089h ; 0x4c10
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x4c20
        CALL    FAR PTR @Op13_5766$qnv                 ; 0x4c2f 9a +st3 -> (13,0x5766) EMITTED
        DB 0ebh, 009h, 01eh, 068h, 062h, 028h          ; 0x4c34
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x4c3a 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h                                        ; 0x4c3f
        DB 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4c40
FN4c49:
@Op31_4c49$qnv:                          ; = FN4C49 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x4c49
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; 0x4c50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4c56 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c7h, 046h, 0fch, 000h, 000h                ; 0x4c5b
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 089h, 046h, 0fah, 066h ; 0x4c60
        DB 08bh, 046h, 0fah, 066h, 00fh, 0a4h, 0c2h, 010h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4c70
FN4c7f:
@Op31_4c7f$qnv:                          ; = FN4C7F (the SEG31C wiring public, relay mint law)
        DB 08ch                                        ; 0x4c7f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 014h, 000h ; 0x4c80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4c8c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 002h, 002h, 075h, 00dh, 0c4h, 05eh, 006h, 026h, 08bh ; 0x4c91
        DB 057h, 042h, 026h, 08bh, 047h, 040h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 089h, 056h, 0fch, 089h ; 0x4ca0
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 055h, 016h, 08dh, 046h, 0eah, 050h, 066h, 0ffh ; 0x4cb0
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 061h, 0f4h, 083h, 0c4h, 00ch, 016h ; 0x4cc0
        DB 08dh, 046h, 0eah, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x4cd0
        CALL    FAR PTR @Op13_486b$qnv                 ; 0x4cda 9a +st3 -> (13,0x486b) EMITTED
        DB 083h                                        ; 0x4cdf
        DB 0c4h, 008h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x4ce0
        CALL    FAR PTR @Op13_57c4$qnv                 ; 0x4cee 9a +st3 -> (13,0x57c4) EMITTED
        DB 083h, 0c4h, 008h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x4cf3
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0f1h, 0fbh, 083h, 0c4h, 00ch, 0ebh, 00eh, 0ebh, 00ch, 01eh, 068h ; 0x4d00; e8 -> 0x48f8 intra-cell
        DB 083h, 028h                                  ; 0x4d10
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x4d12 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x4d17
        DB 0cbh                                        ; 0x4d20
FN4d21:
@Op31_4d21$qnv:                          ; = FN4D21 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02ah, 000h ; 0x4d21
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4d2e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 002h, 002h, 075h, 00dh, 0c4h, 05eh, 006h ; 0x4d33
        DB 026h, 08bh, 057h, 042h, 026h, 08bh, 047h, 040h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 089h, 056h ; 0x4d40
        DB 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 00fh, 084h, 08dh, 000h, 0c4h, 05eh, 006h ; 0x4d50
        DB 026h, 083h, 07fh, 01ah, 000h, 074h, 028h, 016h, 08dh, 046h, 0f2h, 050h, 066h, 0ffh, 076h, 00ah ; 0x4d60
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e8h, 0efh, 083h, 0c4h, 00ch, 016h, 08dh, 046h ; 0x4d70
        DB 0f2h, 050h, 016h, 08dh, 046h, 0d4h, 050h    ; 0x4d80
        CALL    FAR PTR @Op20_16d0$qnv                 ; 0x4d87 9a +st3 -> (20,0x16d0) EMITTED
        DB 083h, 0c4h, 008h, 016h                      ; 0x4d8c
        DB 08dh, 046h, 0e2h, 050h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x4d90
        DB 08bh, 0f3h, 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0e2h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x4da0
        CALL    FAR PTR @Op13_486b$qnv                 ; 0x4db0 9a +st3 -> (13,0x486b) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh ; 0x4db5
        DB 046h, 0f2h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x4dc0
        CALL    FAR PTR @Op13_4eb8$qnv                 ; 0x4dc9 9a +st3 -> (13,0x4eb8) EMITTED
        DB 083h, 0c4h                                  ; 0x4dce
        DB 00ch, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 01ah, 000h, 074h, 00dh, 016h, 08dh, 046h, 0d4h, 050h ; 0x4dd0
        CALL    FAR PTR @Op20_1744$qnv                 ; 0x4de0 9a +st3 -> (20,0x1744) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 00ch, 01eh, 068h, 0a1h, 028h ; 0x4de5
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x4dee 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4df3
FN4dfd:
@Op31_4dfd$qnv:                          ; = FN4DFD (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x4dfd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x4e00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4e0a 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b1h                                        ; 0x4e0f
        DB 000h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 002h, 001h, 075h, 014h, 066h, 08bh, 046h, 006h, 066h ; 0x4e10
        DB 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 0f6h, 047h, 053h, 004h, 075h, 002h, 0b1h, 001h, 00ah ; 0x4e20
        DB 0c9h, 075h, 04ah, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 002h, 002h, 075h, 00dh, 0c4h, 05eh, 006h ; 0x4e30
        DB 026h, 08bh, 057h, 042h, 026h, 08bh, 047h, 040h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 089h, 056h ; 0x4e40
        DB 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 01eh, 0c4h, 05eh, 0fah, 026h, 0c4h ; 0x4e50
        DB 05fh, 04bh, 026h, 0f6h, 047h, 032h, 010h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h ; 0x4e60
        DB 00ah, 0c0h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08ah, 0c8h, 08ah, 0c1h, 08dh ; 0x4e70
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x4e80
FN4e86:
@Op31_4e86$qnv:                          ; = FN4E86 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x4e86
        DB 0b8h, 004h, 000h                            ; 0x4e90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4e93 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 002h, 002h ; 0x4e98
        DB 075h, 00dh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 042h, 026h, 08bh, 047h, 040h, 0ebh, 004h, 033h ; 0x4ea0
        DB 0d2h, 033h, 0c0h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 002h ; 0x4eb0
        DB 0ebh, 00ch, 01eh, 068h, 0cdh, 028h          ; 0x4ec0
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x4ec6 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h                ; 0x4ecb
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x4ed0

SEG31C  ENDS
        END
