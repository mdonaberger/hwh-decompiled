; UB6630C6.ASM - UNLOCK.EXE ord-31 cell [0x2b66,0x30c6) (1376 B of 27282; seg 31 gid 0x10f0, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 e9b98d14f15150a7dc34e9ac34c7f3a3 fixups 28 span 1376 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x245, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x80 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x88 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); WORD SEGDEF at the 0x2b66 start; mints 11 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   __AHSHIFT:FAR

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op13_0042$qnv:FAR
        EXTRN   @Op13_5143$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op22_03dd$qnv:FAR
        EXTRN   @Op35_189d$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR
        EXTRN   @Op37_1010$qnv:FAR
        EXTRN   @Op37_1027$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op31_0000$qnv:FAR
        EXTRN   @Op31_6a7f$qnv:FAR

        PUBLIC  @Op31_2b66$qnv
        PUBLIC  @Op31_2f5d$qnv
        PUBLIC  @Op31_2f6b$qnv
        PUBLIC  @Op31_2b91$qnv
        PUBLIC  @Op31_2bba$qnv
        PUBLIC  @Op31_2c60$qnv
        PUBLIC  @Op31_2cda$qnv
        PUBLIC  @Op31_2d5b$qnv
        PUBLIC  @Op31_2df0$qnv
        PUBLIC  @Op31_2e0e$qnv
        PUBLIC  @Op31_2e2c$qnv
        PUBLIC  @Op31_2e4a$qnv
        PUBLIC  @Op31_2f81$qnv

SEG31C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN2b66:
@Op31_2b66$qnv:                          ; = FN2B66 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x2b66
        DB 033h, 0c0h                                  ; 0x2b70
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000d 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh ; 0x2b77
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 030h, 000h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh ; 0x2b80; e8 -> 0x2bba intra-cell
        DB 0cbh                                        ; 0x2b90
FN2b91:
@Op31_2b91$qnv:                          ; = FN2B91 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2b91
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0038 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 00ah, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x2ba2
        DB 0e8h, 007h, 000h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x2bb0; e8 -> 0x2bba intra-cell
FN2bba:
@Op31_2bba$qnv:                          ; = FN2BBA (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x2bba
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x2bc0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0061 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 00ah, 000h                ; 0x2bcb
        DB 075h, 010h, 0ffh, 076h, 00eh, 00eh, 0e8h, 0deh, 0fdh, 083h, 0c4h, 002h, 089h, 056h, 00ch, 089h ; 0x2bd0
        DB 046h, 00ah, 066h, 083h, 07eh, 00ah, 000h, 074h, 022h, 0c4h, 05eh, 00ah, 026h, 080h, 07fh, 002h ; 0x2be0
        DB 001h, 075h, 00bh, 0c4h, 05eh, 00ah, 066h, 026h, 083h, 07fh, 044h, 000h, 075h, 00dh, 0ffh, 076h ; 0x2bf0
        DB 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h, 0deh, 0f3h, 083h, 0c4h, 004h, 066h, 083h, 07eh, 00ah, 000h ; 0x2c00
        DB 074h, 020h, 0c4h, 05eh, 00ah, 026h, 080h, 07fh, 002h, 001h, 075h, 016h, 0ffh, 076h, 00ch, 0ffh ; 0x2c10
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 033h, 000h, 083h, 0c4h, 008h ; 0x2c20; e8 -> 0x2c60 intra-cell
        DB 0ebh, 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0f9h, 0feh, 083h, 0c4h, 004h, 066h ; 0x2c30
        DB 083h, 07eh, 00ah, 000h, 074h, 010h          ; 0x2c40
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x2c46 9a +st3 -> (35,0x189d) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 089h                ; 0x2c4b
        DB 057h, 02ah, 026h, 089h, 047h, 028h, 08bh, 056h, 00ch, 08bh, 046h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x2c50
FN2c60:
@Op31_2c60$qnv:                          ; = FN2C60 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2c60
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0107 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 026h ; 0x2c71
        DB 08ah, 047h, 052h, 0c4h, 05eh, 006h, 026h, 088h, 047h, 006h, 0c4h, 05eh, 00ah, 026h, 0c6h, 047h ; 0x2c80
        DB 052h, 001h, 0c4h, 05eh, 00ah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 030h, 0c4h, 05eh, 00ah ; 0x2c90
        DB 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x2ca0
        CALL    FAR PTR @Op37_1010$qnv                 ; 0x2ca8 9a +st3 -> (37,0x1010) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x2cad
        DB 098h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 042h, 026h ; 0x2cb0
        DB 0ffh, 077h, 040h                            ; 0x2cc0
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x2cc3 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 009h, 0c4h, 05eh, 006h ; 0x2cc8
        DB 026h, 0c7h, 047h, 004h, 000h, 001h, 01fh, 05dh, 04dh, 0cbh ; 0x2cd0
FN2cda:
@Op31_2cda$qnv:                          ; = FN2CDA (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x2cda
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h    ; 0x2ce0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0182 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 066h                      ; 0x2cec
        DB 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 056h, 0c4h, 05eh ; 0x2cf0
        DB 006h, 026h, 081h, 07fh, 004h, 000h, 001h, 074h, 026h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh ; 0x2d00
        DB 040h, 000h, 074h, 01bh, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 004h, 050h, 0c4h, 05eh, 0fah, 026h ; 0x2d10
        DB 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h    ; 0x2d20
        CALL    FAR PTR @Op37_1027$qnv                 ; 0x2d27 9a +st3 -> (37,0x1027) EMITTED
        DB 083h, 0c4h, 006h, 0c4h                      ; 0x2d2c
        DB 05eh, 006h, 026h, 080h, 07fh, 006h, 002h, 074h, 00eh, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 006h ; 0x2d30
        DB 0c4h, 05eh, 0fah, 026h, 088h, 047h, 052h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 098h ; 0x2d40
        DB 0eah, 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2d50
FN2d5b:
@Op31_2d5b$qnv:                          ; = FN2D5B (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x2d5b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x2d60
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0203 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh                            ; 0x2d6d
        DB 07eh, 006h, 0a1h, 034h, 07fh, 08bh, 016h, 032h, 07fh, 081h, 0c2h, 0f8h, 0f9h, 089h, 046h, 0fch ; 0x2d70
        DB 089h, 056h, 0fah, 0beh, 07fh, 03eh, 0ebh, 044h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 007h, 066h ; 0x2d80
        DB 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 075h, 02dh, 057h, 00eh, 0e8h, 0d3h, 0f9h, 083h ; 0x2d90
        DB 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh, 0fah, 026h, 089h, 057h, 002h, 026h ; 0x2da0
        DB 089h, 007h, 0c4h, 05eh, 0f6h, 026h, 089h, 037h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 05fh, 05eh ; 0x2db0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 083h, 06eh, 0fah, 004h, 04eh, 081h, 0feh, 08ch, 03ch ; 0x2dc0
        DB 07dh, 0b6h, 056h, 01eh, 068h, 096h, 027h, 01eh, 068h, 05ch, 027h ; 0x2dd0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x2ddb 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 033h, 0d2h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2de0
FN2df0:
@Op31_2df0$qnv:                          ; = FN2DF0 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2df0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0297 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 001h, 00eh, 0e8h, 054h, 0ffh, 083h, 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh ; 0x2e01; e8 -> 0x2d5b intra-cell
FN2e0e:
@Op31_2e0e$qnv:                          ; = FN2E0E (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x2e0e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2e10
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02b5 9a +st3 -> (1,0x41cb) X2942
        DB 06ah                                        ; 0x2e1f
        DB 002h, 00eh, 0e8h, 036h, 0ffh, 083h, 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh ; 0x2e20; e8 -> 0x2d5b intra-cell
FN2e2c:
@Op31_2e2c$qnv:                          ; = FN2E2C (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x2e2c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2e30
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02d3 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 003h, 00eh                            ; 0x2e3d
        DB 0e8h, 018h, 0ffh, 083h, 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh ; 0x2e40; e8 -> 0x2d5b intra-cell
FN2e4a:
@Op31_2e4a$qnv:                          ; = FN2E4A (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x2e4a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h    ; 0x2e50
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02f2 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 006h                      ; 0x2e5c
        DB 00eh, 0e8h, 08ch, 0ffh, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 00fh ; 0x2e60; e8 -> 0x2df0 intra-cell
        DB 084h, 0e0h, 000h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 0fah, 066h, 026h, 089h, 047h, 010h, 066h ; 0x2e70
        DB 00fh, 0bfh, 046h, 008h, 0c4h, 05eh, 0fah, 066h, 026h, 089h, 047h, 00ch, 08bh, 0c6h, 0c1h, 0e0h ; 0x2e80
        DB 003h, 005h, 01fh, 000h, 0bbh, 020h, 000h, 099h, 0f7h, 0fbh, 0c1h, 0e0h, 002h, 0c4h, 05eh, 0fah ; 0x2e90
        DB 026h, 089h, 047h, 050h, 0c4h, 05eh, 0fah, 066h, 026h, 00fh, 0bfh, 047h, 050h, 0c4h, 05eh, 0fah ; 0x2ea0
        DB 066h, 026h, 00fh, 0afh, 047h, 00ch, 066h, 089h, 046h, 0f6h, 066h, 0ffh, 076h, 0f6h ; 0x2eb0
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x2ebe 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0fah, 026h, 089h, 057h, 042h, 026h, 089h, 047h ; 0x2ec3
        DB 040h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 059h, 0c4h, 05eh, 0fah, 026h ; 0x2ed0
        DB 0c4h, 05fh, 040h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0f2h, 08bh, 046h, 0f8h, 08bh, 056h ; 0x2ee0
        DB 0f6h, 003h, 056h, 0f2h, 015h, 000h, 000h, 0b9h  ; 0x2ef0
        DB      0ffh, 0ffh                     ; 0x0392 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h, 003h, 046h, 0f4h, 089h     ; 0x2efa
        DB 046h, 0f0h, 089h, 056h, 0eeh, 0ebh, 018h, 0c4h, 05eh, 0f2h, 026h, 0c6h, 007h, 0ffh, 033h, 0c0h ; 0x2f00
        DB 083h, 046h, 0f2h, 001h, 015h, 000h, 000h, 0b9h  ; 0x2f10
        DB      0ffh, 0ffh                     ; 0x03b2 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h, 001h, 046h, 0f4h, 08bh     ; 0x2f1a
        DB 04eh, 0f0h, 08bh, 05eh, 0eeh, 08bh, 056h, 0f4h, 08bh, 046h, 0f2h, 03bh, 0d1h, 072h, 0d8h, 075h ; 0x2f20
        DB 004h, 03bh, 0c3h, 072h, 0d2h, 0c4h, 05eh, 0fah, 026h, 080h, 04fh, 053h, 001h, 0c4h, 05eh, 0fah ; 0x2f30
        DB 026h, 080h, 067h, 053h, 0efh, 0c4h, 05eh, 0fah, 026h, 08bh, 007h, 05eh, 08dh, 066h, 0feh, 01fh ; 0x2f40
        DB 05dh, 04dh, 0cbh, 033h, 0c0h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh  ; 0x2f50
@Op31_2f5d$qnv:                         ; = the X2942 provider mint (seg 31 offset 0x2f5d)
        DD      FAR PTR @Op31_6a7f$qnv            ; 0x03f7 dd +st3 -> (31,0x6a7f) X2942
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x2f61
@Op31_2f6b$qnv:                         ; = the X2942 provider mint (seg 31 offset 0x2f6b)
        DB 000h, 000h, 000h, 000h, 0dch           ; 0x2f6b
        DB 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h  ; 0x2f70
        DW      SEG     @Op31_2f5d$qnv            ; 0x0419 +st5 -> (31,0x2f5d) X2942
FN2f81:
@Op31_2f81$qnv:                          ; = FN2F81 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 058h, 000h ; 0x2f81
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0429 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 076h, 012h, 08bh, 07eh, 014h, 0b8h  ; 0x2f93
        DB      0ffh, 0ffh              ; 0x0436 +st2 -> (31,0x0000) X2942 (BandDrift43-117: was DW OFFSET @Op31_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh                                   ; 0x2f9e
        DW      SEG     @Op31_2f6b$qnv            ; 0x0439 +st5 -> (31,0x2f6b) X2942
        CALL    FAR PTR @Op40_0000$qnv            ; 0x043c 9a +st3 -> (40,0x0000) X2942
        DB 00eh, 0e8h, 064h, 0feh, 089h, 056h, 0dah, 089h, 046h, 0d8h ; 0x2fa6; e8 -> 0x2e0e intra-cell
        DB 066h, 083h, 07eh, 0d8h, 000h, 00fh, 084h, 0fah, 000h, 066h, 033h, 0c0h, 066h, 089h, 046h, 0c8h ; 0x2fb0
        DB 066h, 089h, 046h, 0cch, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0d4h, 066h, 00fh, 0bfh, 0c7h ; 0x2fc0
        DB 066h, 089h, 046h, 0d0h, 068h, 093h, 000h    ; 0x2fd0
        CALL    FAR PTR @Op1_415e$qnv             ; 0x0472 9a +st3 -> (1,0x415e) X2942
        DB 083h, 0c4h, 002h, 089h                      ; 0x2fdc
        DB 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 03eh, 0c7h, 046h, 0e8h, 00eh, 000h, 016h, 08dh ; 0x2fe0; e8 -> 0x2ffc intra-cell
        DB 046h, 0c8h, 050h, 0ffh, 076h, 016h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h, 0ffh, 076h, 00ah ; 0x2ff0
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 0d8h, 026h, 0ffh, 037h, 0ffh, 076h, 0fch, 0ffh ; 0x3000
        DB 076h, 0fah                                  ; 0x3010
        CALL    FAR PTR @Op13_0042$qnv            ; 0x04ad 9a +st3 -> (13,0x0042) X2942
        DB 083h, 0c4h, 018h, 066h, 036h, 0ffh, 00eh, 010h, 000h ; 0x3017
        DB 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 0c4h, 05eh, 0d8h ; 0x3020; e8 -> 0x302b intra-cell
        DB 026h, 089h, 057h, 042h, 026h, 089h, 047h, 040h, 0c4h, 05eh, 0d8h, 066h, 026h, 083h, 07fh, 040h ; 0x3030
        DB 000h, 074h, 070h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 0d8h, 066h, 026h, 089h, 047h, 010h, 066h ; 0x3040
        DB 00fh, 0bfh, 0c7h, 0c4h, 05eh, 0d8h, 066h, 026h, 089h, 047h, 00ch, 066h, 083h, 07eh, 00eh, 000h ; 0x3050
        DB 074h, 03ah, 08dh, 046h, 0a6h, 016h, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0b9h, 022h, 000h ; 0x3060
        CALL    FAR PTR @Op1_480f$qnv             ; 0x050b 9a +st3 -> (1,0x480f) X2942
        DB 0c7h, 046h, 0a6h, 0ffh, 0ffh, 0c7h, 046h, 0a8h, 000h, 000h, 0c7h ; 0x3075
        DB 046h, 0aah, 000h, 000h, 016h, 08dh, 046h, 0a6h, 050h, 0c4h, 05eh, 0d8h, 026h, 0ffh, 077h, 042h ; 0x3080
        DB 026h, 0ffh, 077h, 040h                      ; 0x3090
        CALL    FAR PTR @Op13_5143$qnv            ; 0x052f 9a +st3 -> (13,0x5143) X2942
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 0d8h, 026h    ; 0x3099
        DB 08bh, 007h, 08bh, 056h, 0dch, 036h, 089h, 016h, 014h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x30a0
        DB 05dh, 04dh, 0cbh, 033h, 0c0h, 08bh, 056h, 0dch, 036h, 089h, 016h, 014h, 000h, 05fh, 05eh, 08dh ; 0x30b0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x30c0

; DEBT rows:
;   0x2f9f st5 -> (31,0x2f6b) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x2f9c st2 -> (31,0x0000) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x2f7f st5 -> (31,0x2f5d) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x2f5d st3 -> (31,0x6a7f) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x2f18 st5 -> IMPORT#2:113 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x2ef8 st5 -> IMPORT#2:113 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)

SEG31C  ENDS
        END
