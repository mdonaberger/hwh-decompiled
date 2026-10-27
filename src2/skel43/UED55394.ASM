; UED55394.ASM - UNLOCK.EXE ord-31 cell [0x4ed5,0x5394) (1215 B of 27282; seg 31 gid 0x10f0, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 22bc43f5fef25578a879bd128cfcb22f fixups 31 span 1215 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x245, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x80 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x88 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); BYTE SEGDEF at the 0x4ed5 start; mints 11 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_1ac5$qnv:FAR
        EXTRN   @Op13_0905$qnv:FAR
        EXTRN   @Op13_0929$qnv:FAR
        EXTRN   @Op13_0f8f$qnv:FAR
        EXTRN   @Op13_2269$qnv:FAR
        EXTRN   @Op13_22c3$qnv:FAR
        EXTRN   @Op13_51e2$qnv:FAR
        EXTRN   @Op13_5271$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_276d$qnv:FAR

        PUBLIC  @Op31_4ed5$qnv
        PUBLIC  @Op31_4f2b$qnv
        PUBLIC  @Op31_4f88$qnv
        PUBLIC  @Op31_4fed$qnv
        PUBLIC  @Op31_5068$qnv
        PUBLIC  @Op31_50db$qnv
        PUBLIC  @Op31_5159$qnv
        PUBLIC  @Op31_51bd$qnv
        PUBLIC  @Op31_5258$qnv
        PUBLIC  @Op31_52e4$qnv
        PUBLIC  @Op31_5347$qnv

SEG31C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN4ed5:
@Op31_4ed5$qnv:                          ; = FN4ED5 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x4ed5
        DB 006h, 000h                                  ; 0x4ee0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4ee2 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 046h, 0f9h, 000h, 0c4h, 05eh, 006h, 026h, 080h ; 0x4ee7
        DB 07fh, 002h, 002h, 075h, 00dh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 042h, 026h, 08bh, 047h, 040h ; 0x4ef0
        DB 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah ; 0x4f00
        DB 000h, 074h, 002h, 0ebh, 00ch, 01eh, 068h, 0f0h, 028h ; 0x4f10
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x4f19 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h                                  ; 0x4f1e
        DB 004h, 08ah, 046h, 0f9h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4f20
FN4f2b:
@Op31_4f2b$qnv:                          ; = FN4F2B (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x4f2b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x4f30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4f38 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h                            ; 0x4f3d
        DB 00eh, 0e8h, 053h, 0dbh, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh ; 0x4f40
        DB 0fah, 000h, 074h, 029h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 012h, 0c4h ; 0x4f50
        DB 05eh, 0fah, 026h, 08bh, 057h, 042h, 026h, 08bh, 047h, 040h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x4f60
        DB 0cbh, 01eh, 068h, 00dh, 029h                ; 0x4f70
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x4f75 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 033h, 0d2h, 033h          ; 0x4f7a
        DB 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4f80
FN4f88:
@Op31_4f88$qnv:                          ; = FN4F88 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x4f88
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x4f90
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4f95 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0f6h          ; 0x4f9a
        DB 0dah, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h ; 0x4fa0
        DB 031h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 01ah, 0c4h, 05eh, 0fah, 026h ; 0x4fb0
        DB 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h    ; 0x4fc0
        CALL    FAR PTR @Op13_0905$qnv                 ; 0x4fc7 9a +st3 -> (13,0x0905) EMITTED
        DB 083h, 0c4h, 004h, 08dh                      ; 0x4fcc
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 01eh, 068h, 02eh, 029h ; 0x4fd0
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x4fda 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h                                        ; 0x4fdf
        DB 0c4h, 004h, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4fe0
FN4fed:
@Op31_4fed$qnv:                          ; = FN4FED (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x4fed
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x4ff0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4ffa 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh                                        ; 0x4fff
        DB 076h, 006h, 00eh, 0e8h, 091h, 0dah, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h ; 0x5000
        DB 083h, 07eh, 0fah, 000h, 074h, 047h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h ; 0x5010
        DB 030h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 00ch, 066h, 06ah ; 0x5020
        DB 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh ; 0x5030
        DB 077h, 040h                                  ; 0x5040
        CALL    FAR PTR @Op13_0929$qnv                 ; 0x5042 9a +st3 -> (13,0x0929) EMITTED
        DB 083h, 0c4h, 01ch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x5047
        DB 0cbh, 01eh, 068h, 04dh, 029h                ; 0x5050
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x5055 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 033h, 0d2h, 033h          ; 0x505a
        DB 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5060
FN5068:
@Op31_5068$qnv:                          ; = FN5068 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x5068
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x5070
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5075 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 016h          ; 0x507a
        DB 0dah, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h ; 0x5080
        DB 043h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 02ch, 066h, 06ah, 000h, 066h ; 0x5090
        DB 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 00ch, 066h, 0ffh, 076h, 008h, 0ffh, 076h, 012h ; 0x50a0
        DB 0ffh, 076h, 010h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x50b0
        CALL    FAR PTR @Op13_0f8f$qnv                 ; 0x50be 9a +st3 -> (13,0x0f8f) EMITTED
        DB 083h, 0c4h, 01ch, 0ebh, 00ch, 01eh, 068h, 06ch, 029h ; 0x50c3
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x50cc 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x50d1
FN50db:
@Op31_50db$qnv:                          ; = FN50DB (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x50db
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x50e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x50e8 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h                            ; 0x50ed
        DB 00eh, 0e8h, 0a3h, 0d9h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh ; 0x50f0
        DB 0fah, 000h, 074h, 04eh, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 037h, 016h ; 0x5100
        DB 08dh, 046h, 0f2h, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h ; 0x5110
        DB 026h, 0ffh, 077h, 040h                      ; 0x5120
        CALL    FAR PTR @Op13_2269$qnv                 ; 0x5124 9a +st3 -> (13,0x2269) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 008h, 066h    ; 0x5129
        DB 08bh, 046h, 0f6h, 066h, 026h, 089h, 007h, 0c4h, 05eh, 00ch, 066h, 08bh, 046h, 0f2h, 066h, 026h ; 0x5130
        DB 089h, 007h, 0ebh, 00eh, 0ebh, 00ch, 01eh, 068h, 08fh, 029h ; 0x5140
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x514a 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h                                        ; 0x514f
        DB 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5150
FN5159:
@Op31_5159$qnv:                          ; = FN5159 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x5159
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; 0x5160
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5166 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 00eh, 0e8h                ; 0x516b
        DB 025h, 0d9h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h ; 0x5170
        DB 074h, 034h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 01dh, 066h, 0ffh, 076h ; 0x5180
        DB 00ch, 066h, 0ffh, 076h, 008h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x5190
        CALL    FAR PTR @Op13_22c3$qnv                 ; 0x51a0 9a +st3 -> (13,0x22c3) EMITTED
        DB 083h, 0c4h, 00ch, 0ebh, 00ch, 01eh, 068h, 0b2h, 029h ; 0x51a5
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x51ae 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x51b3
FN51bd:
@Op31_51bd$qnv:                          ; = FN51BD (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x51bd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01ch, 000h ; 0x51c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x51ca 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh                                        ; 0x51cf
        DB 076h, 006h, 00eh, 0e8h, 0c1h, 0d8h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h ; 0x51d0
        DB 083h, 07eh, 0fah, 000h, 074h, 06bh, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h ; 0x51e0
        DB 054h, 016h, 08dh, 046h, 0e2h, 050h, 06ah, 000h, 066h, 0ffh, 076h, 010h, 066h, 0ffh, 076h, 00ch ; 0x51f0
        DB 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x5200
        CALL    FAR PTR @Op13_51e2$qnv                 ; 0x520b 9a +st3 -> (13,0x51e2) EMITTED
        DB 083h, 0c4h, 012h, 08bh, 046h, 0e2h, 089h, 046h, 0f2h, 08bh, 046h, 0e6h, 089h, 046h, 0f4h, 08bh ; 0x5210
        DB 046h, 0eah, 089h, 046h, 0f6h, 08bh, 046h, 0eeh, 089h, 046h, 0f8h, 016h, 08dh, 046h, 0f2h, 050h ; 0x5220
        DB 066h, 0ffh, 076h, 008h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0bah, 0f6h, 083h, 0c4h ; 0x5230
        DB 00ch, 0ebh, 00eh, 0ebh, 00ch, 01eh, 068h, 0d5h, 029h ; 0x5240
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x5249 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h                                  ; 0x524e
        DB 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5250
FN5258:
@Op31_5258$qnv:                          ; = FN5258 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x5258
        DB 08eh, 0d8h, 0b8h, 00ch, 000h                ; 0x5260
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5265 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 026h          ; 0x526a
        DB 0d8h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h ; 0x5270
        DB 05ch, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 045h, 016h, 08dh, 046h, 0f2h ; 0x5280
        DB 050h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h ; 0x5290
        DB 00ah, 0ffh, 076h, 008h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x52a0
        CALL    FAR PTR @Op13_5271$qnv                 ; 0x52af 9a +st3 -> (13,0x5271) EMITTED
        DB 083h, 0c4h, 018h, 0c4h, 05eh, 014h, 066h, 08bh, 046h, 0f6h, 066h, 026h ; 0x52b4
        DB 089h, 007h, 0c4h, 05eh, 018h, 066h, 08bh, 046h, 0f2h, 066h, 026h, 089h, 007h, 0ebh, 00eh, 0ebh ; 0x52c0
        DB 00ch, 01eh, 068h, 0f8h, 029h                ; 0x52d0
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x52d5 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh          ; 0x52da
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x52e0
FN52e4:
@Op31_52e4$qnv:                          ; = FN52E4 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x52e4
        DB 000h                                        ; 0x52f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x52f1 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 09ah, 0d7h, 083h, 0c4h, 002h ; 0x52f6
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 033h, 0c4h, 05eh, 0fah ; 0x5300
        DB 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 01ch, 066h, 00fh, 0bfh, 046h, 008h, 0c4h, 05eh, 0fah ; 0x5310
        DB 066h, 026h, 089h, 047h, 010h, 066h, 00fh, 0bfh, 046h, 00ah, 0c4h, 05eh, 0fah, 066h, 026h, 089h ; 0x5320
        DB 047h, 00ch, 0ebh, 00ch, 01eh, 068h, 020h, 02ah ; 0x5330
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x5338 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x533d
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x5340
FN5347:
@Op31_5347$qnv:                          ; = FN5347 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x5347
        DB 0d8h, 033h, 0c0h                            ; 0x5350
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5353 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 015h, 0ffh ; 0x5358
        DB 076h, 00ch, 0ffh, 076h, 00ah                ; 0x5360
        CALL    FAR PTR @Op20_276d$qnv                 ; 0x5365 9a +st3 -> (20,0x276d) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h          ; 0x536a
        DB 026h, 089h, 047h, 00ch, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0a4h, 0ffh ; 0x5370
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 086h, 0ffh, 000h, 000h, 005h, 000h ; 0x5380
        DB 000h, 000h, 0ffh, 0ffh                      ; 0x5390

; DEBT rows:
;   0x5392 st5 -> (31,0x5378) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x5378 st3 -> (7,0x1f7b) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)

SEG31C  ENDS
        END
