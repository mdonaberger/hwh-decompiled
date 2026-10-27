; HD6F52AD.ASM - HH16.EXE ord-31 cell [0x4d6f,0x52ad) (1342 B of 27522; seg 31 gid 0x10f0, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 7ce42f35fe60f5069b7e64848c7e0c11 fixups 32 span 1342 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x248, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x93 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x101 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); BYTE SEGDEF at the 0x4d6f start; mints 11 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_1ac5$qnv:FAR
        EXTRN   @Op13_0905$qnv:FAR
        EXTRN   @Op13_0929$qnv:FAR
        EXTRN   @Op13_0f8f$qnv:FAR
        EXTRN   @Op13_2269$qnv:FAR
        EXTRN   @Op13_22c3$qnv:FAR
        EXTRN   @Op13_486b$qnv:FAR
        EXTRN   @Op13_4eb8$qnv:FAR
        EXTRN   @Op13_57c4$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_16d0$qnv:FAR
        EXTRN   @Op20_1744$qnv:FAR

        PUBLIC  @Op31_4d6f$qnv
        PUBLIC  @Op31_4e11$qnv
        PUBLIC  @Op31_4eed$qnv
        PUBLIC  @Op31_4f76$qnv
        PUBLIC  @Op31_4fc5$qnv
        PUBLIC  @Op31_501b$qnv
        PUBLIC  @Op31_5078$qnv
        PUBLIC  @Op31_50dd$qnv
        PUBLIC  @Op31_5158$qnv
        PUBLIC  @Op31_51cb$qnv
        PUBLIC  @Op31_5249$qnv

SEG31C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN4d6f:
@Op31_4d6f$qnv:                          ; = FN4D6F (the SEG31C wiring public, relay mint law)
        DB 08ch                                        ; 0x4d6f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 014h, 000h ; 0x4d70
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4d7c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 002h, 002h, 075h, 00dh, 0c4h, 05eh, 006h, 026h, 08bh ; 0x4d81
        DB 057h, 042h, 026h, 08bh, 047h, 040h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 089h, 056h, 0fch, 089h ; 0x4d90
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 055h, 016h, 08dh, 046h, 0eah, 050h, 066h, 0ffh ; 0x4da0
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 061h, 0f4h, 083h, 0c4h, 00ch, 016h ; 0x4db0
        DB 08dh, 046h, 0eah, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x4dc0
        CALL    FAR PTR @Op13_486b$qnv                 ; 0x4dca 9a +st3 -> (13,0x486b) EMITTED
        DB 083h                                        ; 0x4dcf
        DB 0c4h, 008h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x4dd0
        CALL    FAR PTR @Op13_57c4$qnv                 ; 0x4dde 9a +st3 -> (13,0x57c4) EMITTED
        DB 083h, 0c4h, 008h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x4de3
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0f1h, 0fbh, 083h, 0c4h, 00ch, 0ebh, 00eh, 0ebh, 00ch, 01eh, 068h ; 0x4df0
        DB 097h, 02fh                                  ; 0x4e00
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x4e02 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x4e07
        DB 0cbh                                        ; 0x4e10
FN4e11:
@Op31_4e11$qnv:                          ; = FN4E11 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02ah, 000h ; 0x4e11
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4e1e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 002h, 002h, 075h, 00dh, 0c4h, 05eh, 006h ; 0x4e23
        DB 026h, 08bh, 057h, 042h, 026h, 08bh, 047h, 040h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 089h, 056h ; 0x4e30
        DB 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 00fh, 084h, 08dh, 000h, 0c4h, 05eh, 006h ; 0x4e40
        DB 026h, 083h, 07fh, 01ah, 000h, 074h, 028h, 016h, 08dh, 046h, 0f2h, 050h, 066h, 0ffh, 076h, 00ah ; 0x4e50
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e8h, 0efh, 083h, 0c4h, 00ch, 016h, 08dh, 046h ; 0x4e60
        DB 0f2h, 050h, 016h, 08dh, 046h, 0d4h, 050h    ; 0x4e70
        CALL    FAR PTR @Op20_16d0$qnv                 ; 0x4e77 9a +st3 -> (20,0x16d0) EMITTED
        DB 083h, 0c4h, 008h, 016h                      ; 0x4e7c
        DB 08dh, 046h, 0e2h, 050h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x4e80
        DB 08bh, 0f3h, 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0e2h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x4e90
        CALL    FAR PTR @Op13_486b$qnv                 ; 0x4ea0 9a +st3 -> (13,0x486b) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 016h, 08dh ; 0x4ea5
        DB 046h, 0f2h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x4eb0
        CALL    FAR PTR @Op13_4eb8$qnv                 ; 0x4eb9 9a +st3 -> (13,0x4eb8) EMITTED
        DB 083h, 0c4h                                  ; 0x4ebe
        DB 00ch, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 01ah, 000h, 074h, 00dh, 016h, 08dh, 046h, 0d4h, 050h ; 0x4ec0
        CALL    FAR PTR @Op20_1744$qnv                 ; 0x4ed0 9a +st3 -> (20,0x1744) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 00ch, 01eh, 068h, 0b5h, 02fh ; 0x4ed5
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x4ede 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x4ee3
FN4eed:
@Op31_4eed$qnv:                          ; = FN4EED (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x4eed
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x4ef0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4efa 9a +st3 -> (1,0x41cb) EMITTED
        DB 0b1h                                        ; 0x4eff
        DB 000h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 002h, 001h, 075h, 014h, 066h, 08bh, 046h, 006h, 066h ; 0x4f00
        DB 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 0f6h, 047h, 053h, 004h, 075h, 002h, 0b1h, 001h, 00ah ; 0x4f10
        DB 0c9h, 075h, 04ah, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 002h, 002h, 075h, 00dh, 0c4h, 05eh, 006h ; 0x4f20
        DB 026h, 08bh, 057h, 042h, 026h, 08bh, 047h, 040h, 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 089h, 056h ; 0x4f30
        DB 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 01eh, 0c4h, 05eh, 0fah, 026h, 0c4h ; 0x4f40
        DB 05fh, 04bh, 026h, 0f6h, 047h, 032h, 010h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h ; 0x4f50
        DB 00ah, 0c0h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08ah, 0c8h, 08ah, 0c1h, 08dh ; 0x4f60
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x4f70
FN4f76:
@Op31_4f76$qnv:                          ; = FN4F76 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x4f76
        DB 0b8h, 004h, 000h                            ; 0x4f80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4f83 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 002h, 002h ; 0x4f88
        DB 075h, 00dh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 042h, 026h, 08bh, 047h, 040h, 0ebh, 004h, 033h ; 0x4f90
        DB 0d2h, 033h, 0c0h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 002h ; 0x4fa0
        DB 0ebh, 00ch, 01eh, 068h, 0e1h, 02fh          ; 0x4fb0
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x4fb6 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h                ; 0x4fbb
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x4fc0
FN4fc5:
@Op31_4fc5$qnv:                          ; = FN4FC5 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x4fc5
        DB 006h, 000h                                  ; 0x4fd0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x4fd2 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 046h, 0f9h, 000h, 0c4h, 05eh, 006h, 026h, 080h ; 0x4fd7
        DB 07fh, 002h, 002h, 075h, 00dh, 0c4h, 05eh, 006h, 026h, 08bh, 057h, 042h, 026h, 08bh, 047h, 040h ; 0x4fe0
        DB 0ebh, 004h, 033h, 0d2h, 033h, 0c0h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah ; 0x4ff0
        DB 000h, 074h, 002h, 0ebh, 00ch, 01eh, 068h, 004h, 030h ; 0x5000
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x5009 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h                                  ; 0x500e
        DB 004h, 08ah, 046h, 0f9h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5010
FN501b:
@Op31_501b$qnv:                          ; = FN501B (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x501b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x5020
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5028 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h                            ; 0x502d
        DB 00eh, 0e8h, 0deh, 0dah, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh ; 0x5030
        DB 0fah, 000h, 074h, 029h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 012h, 0c4h ; 0x5040
        DB 05eh, 0fah, 026h, 08bh, 057h, 042h, 026h, 08bh, 047h, 040h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x5050
        DB 0cbh, 01eh, 068h, 021h, 030h                ; 0x5060
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x5065 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 033h, 0d2h, 033h          ; 0x506a
        DB 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5070
FN5078:
@Op31_5078$qnv:                          ; = FN5078 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x5078
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x5080
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5085 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 081h          ; 0x508a
        DB 0dah, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h ; 0x5090
        DB 031h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 01ah, 0c4h, 05eh, 0fah, 026h ; 0x50a0
        DB 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h    ; 0x50b0
        CALL    FAR PTR @Op13_0905$qnv                 ; 0x50b7 9a +st3 -> (13,0x0905) EMITTED
        DB 083h, 0c4h, 004h, 08dh                      ; 0x50bc
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 01eh, 068h, 042h, 030h ; 0x50c0
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x50ca 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h                                        ; 0x50cf
        DB 0c4h, 004h, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x50d0
FN50dd:
@Op31_50dd$qnv:                          ; = FN50DD (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x50dd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x50e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x50ea 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh                                        ; 0x50ef
        DB 076h, 006h, 00eh, 0e8h, 01ch, 0dah, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h ; 0x50f0
        DB 083h, 07eh, 0fah, 000h, 074h, 047h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h ; 0x5100
        DB 030h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 00ch, 066h, 06ah ; 0x5110
        DB 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh ; 0x5120
        DB 077h, 040h                                  ; 0x5130
        CALL    FAR PTR @Op13_0929$qnv                 ; 0x5132 9a +st3 -> (13,0x0929) EMITTED
        DB 083h, 0c4h, 01ch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x5137
        DB 0cbh, 01eh, 068h, 061h, 030h                ; 0x5140
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x5145 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 033h, 0d2h, 033h          ; 0x514a
        DB 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5150
FN5158:
@Op31_5158$qnv:                          ; = FN5158 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x5158
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x5160
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5165 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0a1h          ; 0x516a
        DB 0d9h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h ; 0x5170
        DB 043h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 02ch, 066h, 06ah, 000h, 066h ; 0x5180
        DB 06ah, 000h, 066h, 06ah, 000h, 066h, 0ffh, 076h, 00ch, 066h, 0ffh, 076h, 008h, 0ffh, 076h, 012h ; 0x5190
        DB 0ffh, 076h, 010h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x51a0
        CALL    FAR PTR @Op13_0f8f$qnv                 ; 0x51ae 9a +st3 -> (13,0x0f8f) EMITTED
        DB 083h, 0c4h, 01ch, 0ebh, 00ch, 01eh, 068h, 080h, 030h ; 0x51b3
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x51bc 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x51c1
FN51cb:
@Op31_51cb$qnv:                          ; = FN51CB (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x51cb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x51d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x51d8 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h                            ; 0x51dd
        DB 00eh, 0e8h, 02eh, 0d9h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh ; 0x51e0
        DB 0fah, 000h, 074h, 04eh, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 037h, 016h ; 0x51f0
        DB 08dh, 046h, 0f2h, 050h, 016h, 08dh, 046h, 0f6h, 050h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h ; 0x5200
        DB 026h, 0ffh, 077h, 040h                      ; 0x5210
        CALL    FAR PTR @Op13_2269$qnv                 ; 0x5214 9a +st3 -> (13,0x2269) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 008h, 066h    ; 0x5219
        DB 08bh, 046h, 0f6h, 066h, 026h, 089h, 007h, 0c4h, 05eh, 00ch, 066h, 08bh, 046h, 0f2h, 066h, 026h ; 0x5220
        DB 089h, 007h, 0ebh, 00eh, 0ebh, 00ch, 01eh, 068h, 0a3h, 030h ; 0x5230
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x523a 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h                                        ; 0x523f
        DB 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x5240
FN5249:
@Op31_5249$qnv:                          ; = FN5249 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x5249
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; 0x5250
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x5256 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 00eh, 0e8h                ; 0x525b
        DB 0b0h, 0d8h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h ; 0x5260
        DB 074h, 034h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 01dh, 066h, 0ffh, 076h ; 0x5270
        DB 00ch, 066h, 0ffh, 076h, 008h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x5280
        CALL    FAR PTR @Op13_22c3$qnv                 ; 0x5290 9a +st3 -> (13,0x22c3) EMITTED
        DB 083h, 0c4h, 00ch, 0ebh, 00ch, 01eh, 068h, 0c6h, 030h ; 0x5295
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x529e 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x52a3

SEG31C  ENDS
        END
