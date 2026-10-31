; HB613014.ASM - HH16.EXE ord-31 cell [0x2b61,0x3014) (1203 B of 27522; seg 31 gid 0x10f0, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 5ce6d46ebc64fb321f5428e2d4d4fb7d fixups 24 span 1203 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x248, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x93 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x101 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); BYTE SEGDEF at the 0x2b61 start; mints 12 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   __AHSHIFT:FAR

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_03dd$qnv:FAR
        EXTRN   @Op35_18e5$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR
        EXTRN   @Op37_1010$qnv:FAR
        EXTRN   @Op37_1027$qnv:FAR
        EXTRN   @Op31_6b6f$qnv:FAR

        PUBLIC  @Op31_2b61$qnv
        PUBLIC  @Op31_2ffe$qnv
        PUBLIC  @Op31_2bb0$qnv
        PUBLIC  @Op31_2be1$qnv
        PUBLIC  @Op31_2c0c$qnv
        PUBLIC  @Op31_2c35$qnv
        PUBLIC  @Op31_2cdb$qnv
        PUBLIC  @Op31_2d55$qnv
        PUBLIC  @Op31_2dd6$qnv
        PUBLIC  @Op31_2e83$qnv
        PUBLIC  @Op31_2ea1$qnv
        PUBLIC  @Op31_2ebf$qnv
        PUBLIC  @Op31_2edd$qnv

SEG31C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN2b61:
@Op31_2b61$qnv:                          ; = FN2B61 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x2b61
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h, 06ah, 000h, 0ffh, 076h, 006h, 00eh, 0e8h, 05dh, 0fdh, 083h, 0c4h ; 0x2b73
        DB 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 017h, 0c4h, 05eh ; 0x2b80
        DB 0fah, 026h, 080h, 07fh, 002h, 003h, 075h, 00dh, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h ; 0x2b90
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2ba0
FN2bb0:
@Op31_2bb0$qnv:                          ; = FN2BB0 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2bb0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x005c 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 007h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h ; 0x2bc1
        DB 0c7h, 047h, 004h, 000h, 001h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 006h, 002h, 01fh, 05dh, 04dh ; 0x2bd0
        DB 0cbh                                        ; 0x2be0
FN2be1:
@Op31_2be1$qnv:                          ; = FN2BE1 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2be1
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x008d 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x2bf2
        DB 090h, 00eh, 0e8h, 030h, 000h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x2c00; e8 -> 0x2c35 intra-cell
FN2c0c:
@Op31_2c0c$qnv:                          ; = FN2C0C (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x2c0c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2c10
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00b8 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 00ah                            ; 0x2c1d
        DB 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 007h, 000h, 083h, 0c4h ; 0x2c20; e8 -> 0x2c35 intra-cell
        DB 00ah, 01fh, 05dh, 04dh, 0cbh                ; 0x2c30
FN2c35:
@Op31_2c35$qnv:                          ; = FN2C35 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x2c35
        DB 0c0h                                        ; 0x2c40
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00e1 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 083h, 07eh, 00ah, 000h, 075h, 010h, 0ffh, 076h, 00eh ; 0x2c46
        DB 00eh, 0e8h, 0deh, 0fdh, 083h, 0c4h, 002h, 089h, 056h, 00ch, 089h, 046h, 00ah, 066h, 083h, 07eh ; 0x2c50
        DB 00ah, 000h, 074h, 022h, 0c4h, 05eh, 00ah, 026h, 080h, 07fh, 002h, 001h, 075h, 00bh, 0c4h, 05eh ; 0x2c60
        DB 00ah, 066h, 026h, 083h, 07fh, 044h, 000h, 075h, 00dh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 00eh ; 0x2c70
        DB 0e8h, 0a7h, 0f3h, 083h, 0c4h, 004h, 066h, 083h, 07eh, 00ah, 000h, 074h, 020h, 0c4h, 05eh, 00ah ; 0x2c80
        DB 026h, 080h, 07fh, 002h, 001h, 075h, 016h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x2c90
        DB 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 033h, 000h, 083h, 0c4h, 008h, 0ebh, 00dh, 0ffh, 076h, 008h ; 0x2ca0; e8 -> 0x2cdb intra-cell
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0f9h, 0feh, 083h, 0c4h, 004h, 066h, 083h, 07eh, 00ah, 000h, 074h ; 0x2cb0; e8 -> 0x2bb0 intra-cell
        DB 010h                                        ; 0x2cc0
        CALL    FAR PTR @Op35_18e5$qnv                 ; 0x2cc1 9a +st3 -> (35,0x18e5) EMITTED
        DB 0c4h, 05eh, 00ah, 026h, 089h, 057h, 02ah, 026h, 089h, 047h ; 0x2cc6
        DB 028h, 08bh, 056h, 00ch, 08bh, 046h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x2cd0
FN2cdb:
@Op31_2cdb$qnv:                          ; = FN2CDB (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x2cdb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x2ce0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0187 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 066h                      ; 0x2cec
        DB 08bh, 046h, 00ah, 066h, 026h, 089h, 007h, 0c4h, 05eh, 00ah, 026h, 08ah, 047h, 052h, 0c4h, 05eh ; 0x2cf0
        DB 006h, 026h, 088h, 047h, 006h, 0c4h, 05eh, 00ah, 026h, 0c6h, 047h, 052h, 001h, 0c4h, 05eh, 00ah ; 0x2d00
        DB 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 030h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 042h, 026h ; 0x2d10
        DB 0ffh, 077h, 040h                            ; 0x2d20
        CALL    FAR PTR @Op37_1010$qnv                 ; 0x2d23 9a +st3 -> (37,0x1010) EMITTED
        DB 083h, 0c4h, 004h, 098h, 0c4h, 05eh, 006h, 026h ; 0x2d28
        DB 089h, 047h, 004h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x2d30
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x2d3e 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 009h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 004h, 000h ; 0x2d43
        DB 001h, 01fh, 05dh, 04dh, 0cbh                ; 0x2d50
FN2d55:
@Op31_2d55$qnv:                          ; = FN2D55 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x2d55
        DB 004h, 000h                                  ; 0x2d60
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0202 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 007h, 066h, 089h ; 0x2d67
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 056h, 0c4h, 05eh, 006h, 026h, 081h, 07fh, 004h ; 0x2d70
        DB 000h, 001h, 074h, 026h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 01bh, 0c4h ; 0x2d80
        DB 05eh, 006h, 026h, 08ah, 047h, 004h, 050h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 042h, 026h, 0ffh ; 0x2d90
        DB 077h, 040h                                  ; 0x2da0
        CALL    FAR PTR @Op37_1027$qnv                 ; 0x2da2 9a +st3 -> (37,0x1027) EMITTED
        DB 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 080h, 07fh ; 0x2da7
        DB 006h, 002h, 074h, 00eh, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 006h, 0c4h, 05eh, 0fah, 026h, 088h ; 0x2db0
        DB 047h, 052h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 061h, 0eah, 083h, 0c4h, 004h, 08dh ; 0x2dc0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x2dd0
FN2dd6:
@Op31_2dd6$qnv:                          ; = FN2DD6 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x2dd6
        DB 0b8h, 008h, 000h                            ; 0x2de0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0283 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 07eh, 006h, 0b8h, 001h, 000h ; 0x2de8
        DB 0bah, 058h, 0e4h, 003h, 016h, 04ah, 088h, 015h, 000h, 000h, 0b9h, 0ffh, 0ffh  ; 0x2df0 st5@0x029a KERNEL.113 __AHSHIFT (ff ff placeholder law; DW SEG loc2 form is TLINK-fatal, ticket 107)
        DB 0d3h, 0e0h, 003h                       ; 0x2dfd
        DB 006h, 04ch, 088h, 089h, 046h, 0fch, 089h, 056h, 0fah, 0beh, 017h, 079h, 0ebh, 051h, 0c4h, 05eh ; 0x2e00
        DB 0fah, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 075h, 02dh ; 0x2e10
        DB 057h, 00eh, 0e8h, 0a6h, 0f9h, 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h, 05eh ; 0x2e20
        DB 0fah, 026h, 089h, 057h, 002h, 026h, 089h, 007h, 0c4h, 05eh, 0f6h, 026h, 089h, 037h, 08bh, 056h ; 0x2e30
        DB 0f8h, 08bh, 046h, 0f6h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 083h ; 0x2e40
        DB 06eh, 0fah, 004h, 01dh, 000h, 000h, 0b9h, 0ffh, 0ffh  ; 0x2e50 st5@0x02f6 KERNEL.113 __AHSHIFT (ff ff placeholder law, ticket 107)
        DB 0d3h, 0e0h, 001h, 046h, 0fch, 04eh, 081h  ; 0x2e59
        DB 0feh, 030h, 075h, 07dh, 0a9h, 056h, 01eh, 068h, 0aah, 02eh, 01eh, 068h, 070h, 02eh ; 0x2e60
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x2e6e 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 033h, 0d2h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x2e73
        DB 05dh, 04dh, 0cbh                            ; 0x2e80
FN2e83:
@Op31_2e83$qnv:                          ; = FN2E83 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2e83
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x032f 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 001h, 00eh, 0e8h, 03ch, 0ffh, 083h, 0c4h, 002h, 01fh, 05dh, 04dh ; 0x2e94; e8 -> 0x2dd6 intra-cell
        DB 0cbh                                        ; 0x2ea0
FN2ea1:
@Op31_2ea1$qnv:                          ; = FN2EA1 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2ea1
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x034d 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 002h, 00eh, 0e8h, 01eh, 0ffh, 083h, 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh ; 0x2eb2; e8 -> 0x2dd6 intra-cell
FN2ebf:
@Op31_2ebf$qnv:                          ; = FN2EBF (the SEG31C wiring public, relay mint law)
        DB 08ch                                        ; 0x2ebf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x2ec0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x036b 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 003h, 00eh, 0e8h, 000h, 0ffh, 083h, 0c4h, 002h, 01fh, 05dh, 04dh, 0cbh ; 0x2ed0; e8 -> 0x2dd6 intra-cell
FN2edd:
@Op31_2edd$qnv:                          ; = FN2EDD (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x2edd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h ; 0x2ee0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x038a 9a +st3 -> (1,0x41cb) X2942
        DB 056h                                        ; 0x2eef
        DB 08bh, 076h, 006h, 00eh, 0e8h, 08ch, 0ffh, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh ; 0x2ef0; e8 -> 0x2e83 intra-cell
        DB 0fah, 000h, 00fh, 084h, 0e0h, 000h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 0fah, 066h, 026h, 089h ; 0x2f00
        DB 047h, 010h, 066h, 00fh, 0bfh, 046h, 008h, 0c4h, 05eh, 0fah, 066h, 026h, 089h, 047h, 00ch, 08bh ; 0x2f10
        DB 0c6h, 0c1h, 0e0h, 003h, 005h, 01fh, 000h, 0bbh, 020h, 000h, 099h, 0f7h, 0fbh, 0c1h, 0e0h, 002h ; 0x2f20
        DB 0c4h, 05eh, 0fah, 026h, 089h, 047h, 050h, 0c4h, 05eh, 0fah, 066h, 026h, 00fh, 0bfh, 047h, 050h ; 0x2f30
        DB 0c4h, 05eh, 0fah, 066h, 026h, 00fh, 0afh, 047h, 00ch, 066h, 089h, 046h, 0f6h, 066h, 0ffh, 076h ; 0x2f40
        DB 0f6h                                        ; 0x2f50
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x2f51 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0fah, 026h, 089h, 057h, 042h ; 0x2f56
        DB 026h, 089h, 047h, 040h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 059h, 0c4h ; 0x2f60
        DB 05eh, 0fah, 026h, 0c4h, 05fh, 040h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0f2h, 08bh, 046h ; 0x2f70
        DB 0f8h, 08bh, 056h, 0f6h, 003h, 056h, 0f2h, 015h, 000h, 000h, 0b9h, 0ffh, 0ffh  ; 0x2f80 st5@0x042a KERNEL.113 __AHSHIFT (ff ff placeholder law, ticket 107)
        DB 0d3h, 0e0h, 003h                       ; 0x2f8d
        DB 046h, 0f4h, 089h, 046h, 0f0h, 089h, 056h, 0eeh, 0ebh, 018h, 0c4h, 05eh, 0f2h, 026h, 0c6h, 007h ; 0x2f90
        DB 0ffh, 033h, 0c0h, 083h, 046h, 0f2h, 001h, 015h, 000h, 000h, 0b9h, 0ffh, 0ffh  ; 0x2fa0 st5@0x044a KERNEL.113 __AHSHIFT (ff ff placeholder law, ticket 107)
        DB 0d3h, 0e0h, 001h                       ; 0x2fad
        DB 046h, 0f4h, 08bh, 04eh, 0f0h, 08bh, 05eh, 0eeh, 08bh, 056h, 0f4h, 08bh, 046h, 0f2h, 03bh, 0d1h ; 0x2fb0
        DB 072h, 0d8h, 075h, 004h, 03bh, 0c3h, 072h, 0d2h, 0c4h, 05eh, 0fah, 026h, 080h, 04fh, 053h, 001h ; 0x2fc0
        DB 0c4h, 05eh, 0fah, 026h, 080h, 067h, 053h, 0efh, 0c4h, 05eh, 0fah, 026h, 08bh, 007h, 05eh, 08dh ; 0x2fd0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x2fe0
        DD      FAR PTR @Op31_6b6f$qnv            ; 0x048f dd +st3 -> (31,0x6b6f) X2942
        DB 087h, 020h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x2ff4
@Op31_2ffe$qnv:                         ; = the X2942 provider mint (seg 31 offset 0x2ffe)
        DB 000h, 000h                             ; 0x2ffe
        DB 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x3000
        DB 000h, 000h, 0ffh, 0ffh                      ; 0x3010

; DEBT rows:
;   0x2fab st5 -> IMPORT#2:113 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x2f8b st5 -> IMPORT#2:113 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x2e57 st5 -> IMPORT#2:113 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x2dfb st5 -> IMPORT#2:113 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x3012 st5 -> (31,0x2ff0) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x2ff0 st3 -> (31,0x6b6f) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)

SEG31C  ENDS
        END
