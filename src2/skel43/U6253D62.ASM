; U6253D62.ASM - UNLOCK.EXE ord-31 cell [0x3625,0x3d62) (1853 B of 27282; seg 31 gid 0x10f0, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 f662022d78bbc3e6e76ad6a66a084ed2 fixups 22 span 1853 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x245, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x80 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x88 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); BYTE SEGDEF at the 0x3625 start; mints 8 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_4a6b$qnv:FAR
        EXTRN   @Op21_0b83$qnv:FAR
        EXTRN   @Op35_189d$qnv:FAR
        EXTRN   @Op36_0cfe$qnv:FAR
        EXTRN   @Op36_0f10$qnv:FAR
        EXTRN   @Op37_03cc$qnv:FAR
        EXTRN   @Op37_0436$qnv:FAR
        EXTRN   @Op38_05bb$qnv:FAR
        EXTRN   @Op38_0652$qnv:FAR
        EXTRN   @Op8_00d0$qnv:FAR
        EXTRN   @Op8_0105$qnv:FAR
        EXTRN   @Op8_0131$qnv:FAR

        PUBLIC  @Op31_3625$qnv
        PUBLIC  @Op31_3677$qnv
        PUBLIC  @Op31_36b4$qnv
        PUBLIC  @Op31_3715$qnv
        PUBLIC  @Op31_376f$qnv
        PUBLIC  @Op31_39a1$qnv
        PUBLIC  @Op31_39e9$qnv
        PUBLIC  @Op31_3c0e$qnv

SEG31C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN3625:
@Op31_3625$qnv:                          ; = FN3625 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x3625
        DB 004h, 000h                                  ; 0x3630
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3632 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 007h, 066h, 089h ; 0x3637
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 027h, 06ah, 001h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x3640
        DB 0fah, 00eh, 0e8h, 0a3h, 0ffh, 083h, 0c4h, 006h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h ; 0x3650
        DB 08bh, 0f1h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 007h, 000h, 000h, 000h, 000h ; 0x3660
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x3670
FN3677:
@Op31_3677$qnv:                          ; = FN3677 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x3677
        DB 0d8h, 0b8h, 004h, 000h                      ; 0x3680
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3684 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 087h, 0f1h    ; 0x3689
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 00dh ; 0x3690
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 07bh, 0ffh, 083h, 0c4h, 004h, 08dh, 066h, 0feh ; 0x36a0; e8 -> 0x3625 intra-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x36b0
FN36b4:
@Op31_36b4$qnv:                          ; = FN36B4 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h ; 0x36b4
        DB 000h                                        ; 0x36c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x36c1 9a +st3 -> (1,0x41cb) EMITTED
        DB 00eh, 0e8h, 092h, 0d1h, 066h, 083h, 03eh, 032h, 07fh, 000h ; 0x36c6
        DB 074h, 03ch, 0a1h, 034h, 07fh, 08bh, 016h, 032h, 07fh, 081h, 0c2h, 0fch, 0f9h, 089h, 046h, 0f8h ; 0x36d0
        DB 089h, 056h, 0f6h, 066h, 0a1h, 032h, 07fh, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 066h, 026h ; 0x36e0
        DB 083h, 03fh, 000h, 074h, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 026h, 0ffh, 083h ; 0x36f0; e8 -> 0x3625 intra-cell
        DB 0c4h, 004h, 083h, 046h, 0fah, 004h, 08bh, 046h, 0fah, 03bh, 046h, 0f6h, 072h, 0ddh, 08dh, 066h ; 0x3700
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x3710
FN3715:
@Op31_3715$qnv:                          ; = FN3715 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x3715
        DB 004h, 000h                                  ; 0x3720
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3722 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 066h, 0a1h, 032h, 07fh, 066h, 089h, 046h, 0fah ; 0x3727
        DB 033h, 0f6h, 0ebh, 02dh, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 03fh, 000h, 074h, 01eh, 0c4h, 05eh ; 0x3730
        DB 0fah, 026h, 0c4h, 01fh, 026h, 080h, 07fh, 002h, 001h, 075h, 011h, 0c4h, 05eh, 0fah, 026h, 0ffh ; 0x3740
        DB 077h, 002h, 026h, 0ffh, 037h, 00eh, 0e8h, 0ach, 0fch, 083h, 0c4h, 004h, 083h, 046h, 0fah, 004h ; 0x3750
        DB 046h, 081h, 0feh, 07fh, 03eh, 07ch, 0cdh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3760
FN376f:
@Op31_376f$qnv:                          ; = FN376F (the SEG31C wiring public, relay mint law)
        DB 08ch                                        ; 0x376f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01ch, 000h ; 0x3770
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x377c 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c6h, 046h, 0edh, 001h          ; 0x3781
        CALL    FAR PTR @Op37_0436$qnv                 ; 0x3787 9a +st3 -> (37,0x0436) EMITTED
        DB 089h, 056h, 0f0h, 089h                      ; 0x378c
        DB 046h, 0eeh, 0a1h, 034h, 07fh, 08bh, 016h, 032h, 07fh, 081h, 0c2h, 0fch, 0f9h, 089h, 046h, 0f8h ; 0x3790
        DB 089h, 056h, 0f6h, 033h, 0ffh, 0e9h, 0dch, 001h, 0beh, 064h, 000h, 0e9h, 0c9h, 001h ; 0x37a0
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x37ae 9a +st3 -> (35,0x189d) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 00fh, 0bfh, 0d6h ; 0x37b3
        DB 066h, 02bh, 0c2h, 066h, 089h, 046h, 0e8h, 0c6h, 046h, 0e3h, 000h, 066h, 0a1h, 032h, 07fh, 066h ; 0x37c0
        DB 089h, 046h, 0fah, 0e9h, 08eh, 001h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 007h, 066h, 089h, 046h ; 0x37d0
        DB 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 00fh, 084h, 076h, 001h, 0c4h, 05eh, 0f2h, 026h, 080h, 07fh ; 0x37e0
        DB 002h, 001h, 00fh, 085h, 06ah, 001h, 0c4h, 05eh, 0f2h, 066h, 026h, 083h, 07fh, 040h, 000h, 00fh ; 0x37f0
        DB 084h, 081h, 000h, 0c4h, 05eh, 0f2h, 026h, 0f6h, 047h, 053h, 010h, 074h, 074h, 0c4h, 05eh, 0f2h ; 0x3800
        DB 026h, 080h, 07fh, 052h, 000h, 075h, 06ah, 00bh, 0ffh, 075h, 00ah, 0c4h, 05eh, 0f2h, 026h, 0f6h ; 0x3810
        DB 047h, 053h, 008h, 074h, 05ch, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 047h, 028h, 066h, 02bh, 046h ; 0x3820
        DB 0e8h, 066h, 083h, 0f8h, 000h, 07dh, 048h, 066h, 083h, 07eh, 0eeh, 000h, 074h, 00eh, 0c4h, 05eh ; 0x3830
        DB 0f2h, 066h, 026h, 08bh, 047h, 040h, 066h, 03bh, 046h, 0eeh, 074h, 033h, 066h, 0ffh, 076h, 0e8h ; 0x3840; e8 -> 0x38bc intra-cell
        DB 06ah, 000h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 00eh, 0e8h, 032h, 0fdh, 083h, 0c4h, 00ah ; 0x3850
        CALL    FAR PTR @Op37_03cc$qnv                 ; 0x385f 9a +st3 -> (37,0x03cc) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 089h, 046h ; 0x3864
        DB 0e4h, 066h, 08bh, 046h, 0e4h, 066h, 03bh, 046h, 006h, 072h, 004h, 0c6h, 046h, 0edh, 000h, 0ebh ; 0x3870
        DB 003h, 0feh, 046h, 0e3h, 080h, 07eh, 0edh, 000h, 00fh, 084h, 0d4h, 000h, 0c4h, 05eh, 0f2h, 066h ; 0x3880
        DB 026h, 083h, 07fh, 008h, 000h, 00fh, 084h, 0c7h, 000h, 0c4h, 05eh, 0f2h, 026h, 080h, 07fh, 003h ; 0x3890
        DB 000h, 00fh, 085h, 0b8h, 000h, 0c4h, 05eh, 0f2h, 026h, 08ah, 047h, 053h, 0c1h, 0e8h, 005h, 025h ; 0x38a0
        DB 007h, 000h, 03ch, 004h, 075h, 005h, 0a0h, 040h, 024h, 0ebh, 00dh, 0c4h, 05eh, 0f2h, 026h, 08ah ; 0x38b0
        DB 047h, 053h, 0c1h, 0e8h, 005h, 025h, 007h, 000h, 03ch, 001h, 074h, 03bh, 0c4h, 05eh, 0f2h, 026h ; 0x38c0
        DB 08ah, 047h, 053h, 0c1h, 0e8h, 005h, 025h, 007h, 000h, 03ch, 004h, 075h, 005h, 0a0h, 040h, 024h ; 0x38d0
        DB 0ebh, 00dh, 0c4h, 05eh, 0f2h, 026h, 08ah, 047h, 053h, 0c1h, 0e8h, 005h, 025h, 007h, 000h, 03ch ; 0x38e0
        DB 003h, 075h, 06ah, 0c4h, 05eh, 0f2h, 026h, 0f6h, 047h, 053h, 010h, 074h, 060h, 0c4h, 05eh, 0f2h ; 0x38f0
        DB 026h, 080h, 07fh, 052h, 000h, 075h, 056h, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 047h, 028h, 066h ; 0x3900
        DB 02bh, 046h, 0e8h, 066h, 083h, 0f8h, 000h, 07dh, 042h, 066h, 083h, 07eh, 0eeh, 000h, 074h, 00eh ; 0x3910
        DB 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 047h, 008h, 066h, 03bh, 046h, 0eeh, 074h, 02dh, 0ffh, 076h ; 0x3920
        DB 0f4h, 0ffh, 076h, 0f2h, 00eh, 0e8h, 0e8h, 0fbh, 083h, 0c4h, 004h ; 0x3930
        CALL    FAR PTR @Op37_03cc$qnv                 ; 0x393b 9a +st3 -> (37,0x03cc) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 089h, 046h, 0e4h, 066h, 08bh, 046h ; 0x3940
        DB 0e4h, 066h, 03bh, 046h, 006h, 072h, 004h, 0c6h, 046h, 0edh, 000h, 0ebh, 003h, 0feh, 046h, 0e3h ; 0x3950
        DB 083h, 046h, 0fah, 004h, 080h, 07eh, 0edh, 000h, 074h, 00ah, 08bh, 046h, 0fah, 03bh, 046h, 0f6h ; 0x3960
        DB 00fh, 082h, 062h, 0feh, 083h, 0eeh, 064h, 00bh, 0f6h, 07ch, 008h, 080h, 07eh, 0edh, 000h, 00fh ; 0x3970
        DB 085h, 02bh, 0feh, 047h, 083h, 0ffh, 001h, 00fh, 08eh, 01dh, 0feh, 080h, 07eh, 0edh, 000h, 075h ; 0x3980
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x3990
        DB 0cbh                                        ; 0x39a0
FN39a1:
@Op31_39a1$qnv:                          ; = FN39A1 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x39a1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x39ad 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0beh, 001h, 000h, 0ebh, 00fh, 056h, 00eh, 0e8h, 03eh, 0e0h, 083h, 0c4h, 002h ; 0x39b2
        DB 00ah, 0c0h, 075h, 002h, 0ebh, 007h, 046h, 081h, 0feh, 07fh, 03eh, 07eh, 0ebh, 081h, 0feh, 07fh ; 0x39c0
        DB 03eh, 07eh, 011h, 056h, 01eh, 068h, 0beh, 027h, 01eh, 068h, 0a4h, 027h ; 0x39d0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x39dc 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x39e1
FN39e9:
@Op31_39e9$qnv:                          ; = FN39E9 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x39e9
        DB 01eh, 08eh, 0d8h, 0b8h, 064h, 000h          ; 0x39f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x39f6 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 016h                ; 0x39fb
        DB 08dh, 046h, 0f6h, 050h, 00eh, 0e8h, 02dh, 0f1h, 083h, 0c4h, 004h, 016h, 08dh, 046h, 0eeh, 050h ; 0x3a00
        DB 00eh, 0e8h, 021h, 0f1h, 083h, 0c4h, 004h, 016h, 08dh, 046h, 09ah, 050h ; 0x3a10
        CALL    FAR PTR @Op1_4a6b$qnv                  ; 0x3a1c 9a +st3 -> (1,0x4a6b) EMITTED
        DB 050h, 016h, 08dh, 046h, 09ah, 050h          ; 0x3a21
        CALL    FAR PTR @Op8_00d0$qnv                  ; 0x3a27 9a +st3 -> (8,0x00d0) EMITTED
        DB 083h, 0c4h, 006h, 00ah                      ; 0x3a2c
        DB 0c0h, 00fh, 085h, 09fh, 001h, 056h, 00eh, 0e8h, 0c3h, 0efh, 083h, 0c4h, 002h, 089h, 056h, 0ech ; 0x3a30
        DB 089h, 046h, 0eah, 0ffh, 076h, 008h, 00eh, 0e8h, 0b3h, 0efh, 083h, 0c4h, 002h, 089h, 056h, 0e8h ; 0x3a40
        DB 089h, 046h, 0e6h, 066h, 083h, 07eh, 0e6h, 000h, 00fh, 084h, 078h, 001h, 066h, 083h, 07eh, 0eah ; 0x3a50
        DB 000h, 00fh, 084h, 06fh, 001h, 056h, 00eh, 0e8h, 042h, 0e1h, 083h, 0c4h, 002h, 0ffh, 076h, 0ech ; 0x3a60
        DB 0ffh, 076h, 0eah, 016h, 08dh, 046h, 0f6h, 050h, 00eh, 0e8h, 0eah, 0f0h, 083h, 0c4h, 008h, 0ffh ; 0x3a70
        DB 076h, 0e8h, 0ffh, 076h, 0e6h, 016h, 08dh, 046h, 0eeh, 050h, 00eh, 0e8h, 0d8h, 0f0h, 083h, 0c4h ; 0x3a80
        DB 008h, 0c4h, 05eh, 0eah, 066h, 026h, 083h, 07fh, 040h, 000h, 00fh, 084h, 01eh, 001h, 06ah, 000h ; 0x3a90
        DB 066h, 06ah, 000h, 016h, 08dh, 046h, 0e2h, 050h, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e6h, 00eh, 0e8h ; 0x3aa0
        DB 04eh, 0d4h, 083h, 0c4h, 00eh, 066h, 083h, 07eh, 0e2h, 000h, 00fh, 084h, 0f1h, 000h, 0c4h, 05eh ; 0x3ab0
        DB 0eah, 066h, 026h, 083h, 07fh, 040h, 000h, 00fh, 084h, 0e4h, 000h, 0c4h, 05eh, 0eah, 026h, 0c4h ; 0x3ac0
        DB 05fh, 040h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0beh, 016h, 08dh, 046h, 0cah, 050h, 066h ; 0x3ad0
        DB 0ffh, 036h, 041h, 024h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah, 090h, 00eh, 0e8h, 073h, 002h, 083h ; 0x3ae0
        DB 0c4h, 00ch, 016h, 08dh, 046h, 0c2h, 050h, 066h, 0ffh, 036h, 041h, 024h, 0ffh, 076h, 0e8h, 0ffh ; 0x3af0
        DB 076h, 0e6h, 090h, 00eh, 0e8h, 05bh, 002h, 083h, 0c4h, 00ch, 08bh, 046h, 0c2h, 089h, 046h, 0d2h ; 0x3b00
        DB 08bh, 046h, 0c4h, 089h, 046h, 0d4h, 08bh, 046h, 0c6h, 089h, 046h, 0d6h, 08bh, 046h, 0c8h, 089h ; 0x3b10
        DB 046h, 0d8h, 08bh, 046h, 0c2h, 089h, 046h, 0dah, 08bh, 046h, 0c4h, 089h, 046h, 0dch, 08bh, 046h ; 0x3b20
        DB 0c6h, 089h, 046h, 0deh, 08bh, 046h, 0c8h, 089h, 046h, 0e0h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x3b30
        DB 016h, 08dh, 046h, 0dah, 050h                ; 0x3b40
        CALL    FAR PTR @Op36_0cfe$qnv                 ; 0x3b45 9a +st3 -> (36,0x0cfe) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 0e6h          ; 0x3b4a
        DB 026h, 0f6h, 047h, 053h, 004h, 00fh, 095h, 0c0h, 050h, 016h, 08dh, 046h, 0cah, 050h, 016h, 08dh ; 0x3b50
        DB 046h, 0dah, 050h, 016h, 08dh, 046h, 0c2h, 050h, 016h, 08dh, 046h, 0d2h, 050h, 0c4h, 05eh, 0eah ; 0x3b60
        DB 026h, 0ffh, 077h, 050h, 0ffh, 076h, 0c0h, 0ffh, 076h, 0beh, 0c4h, 05eh, 0e6h, 026h, 0ffh, 077h ; 0x3b70
        DB 050h, 0ffh, 076h, 0e4h, 0ffh, 076h, 0e2h    ; 0x3b80
        CALL    FAR PTR @Op21_0b83$qnv                 ; 0x3b87 9a +st3 -> (21,0x0b83) EMITTED
        DB 083h, 0c4h, 01eh, 0ffh                      ; 0x3b8c
        DB 076h, 0ech, 0ffh, 076h, 0eah, 00eh, 0e8h, 0c6h, 0f9h, 083h, 0c4h, 004h, 0ffh, 076h, 0c0h, 0ffh ; 0x3b90
        DB 076h, 0beh, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah, 00eh, 0e8h, 065h, 0d1h, 083h, 0c4h, 008h, 0ffh ; 0x3ba0
        DB 076h, 0e8h, 0ffh, 076h, 0e6h, 00eh, 0e8h, 010h, 0d5h, 083h, 0c4h, 004h, 066h, 06ah, 000h, 0ffh ; 0x3bb0
        DB 076h, 0ech, 0ffh, 076h, 0eah, 00eh, 0e8h, 06eh, 0e7h, 083h, 0c4h, 008h, 0c4h, 05eh, 0eah, 026h ; 0x3bc0
        DB 080h, 067h, 053h, 0efh, 016h, 08dh, 046h, 09ah, 050h ; 0x3bd0
        CALL    FAR PTR @Op8_0105$qnv                  ; 0x3bd9 9a +st3 -> (8,0x0105) EMITTED
        DB 083h, 0c4h                                  ; 0x3bde
        DB 004h, 016h, 08dh, 046h, 0f6h, 050h, 00eh, 0e8h, 0f0h, 0f0h, 083h, 0c4h, 004h, 016h, 08dh, 046h ; 0x3be0
        DB 0eeh, 050h, 00eh, 0e8h, 0e4h, 0f0h, 083h, 0c4h, 004h, 016h, 08dh, 046h, 09ah, 050h ; 0x3bf0
        CALL    FAR PTR @Op8_0131$qnv                  ; 0x3bfe 9a +st3 -> (8,0x0131) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3c03
FN3c0e:
@Op31_3c0e$qnv:                          ; = FN3C0E (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x3c0e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01eh, 000h ; 0x3c10
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3c1b 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 00ah, 08bh, 07eh, 00ch, 066h, 0a1h, 045h, 024h, 066h, 089h, 046h, 0f2h ; 0x3c20
        DB 0c6h, 046h, 0f1h, 000h, 0c4h, 05eh, 006h, 026h, 083h, 03fh, 001h, 00fh, 084h, 017h, 001h, 016h ; 0x3c30
        DB 08dh, 046h, 0f6h, 050h, 066h, 0ffh, 076h, 0f2h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh ; 0x3c40
        DB 0e8h, 00fh, 001h, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 002h, 002h, 075h, 01dh ; 0x3c50
        DB 089h, 076h, 0f4h, 089h, 07eh, 0f2h, 016h, 08dh, 046h, 0f6h, 050h, 066h, 0ffh, 076h, 0f2h ; 0x3c60
        CALL    FAR PTR @Op36_0f10$qnv                 ; 0x3c6f 9a +st3 -> (36,0x0f10) EMITTED
        DB 083h, 0c4h, 008h, 088h, 046h, 0f1h, 0e9h, 0d9h, 000h, 08bh, 046h, 0f8h ; 0x3c74
        DB 02bh, 006h, 03eh, 024h, 03bh, 0c6h, 00fh, 08fh, 0cch, 000h, 08bh, 046h, 0fch, 003h, 006h, 03eh ; 0x3c80
        DB 024h, 03bh, 0c6h, 00fh, 08eh, 0bfh, 000h, 08bh, 046h, 0f6h, 02bh, 006h, 03eh, 024h, 03bh, 0c7h ; 0x3c90
        DB 00fh, 08fh, 0b2h, 000h, 08bh, 046h, 0fah, 003h, 006h, 03eh, 024h, 03bh, 0c7h, 00fh, 08eh, 0a5h ; 0x3ca0
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 046h, 0ech, 050h, 00eh, 0e8h, 02fh, 0e4h ; 0x3cb0
        DB 083h, 0c4h, 008h, 089h, 056h, 0eah, 089h, 046h, 0e8h, 066h, 083h, 07eh, 0e8h, 000h, 074h, 07ah ; 0x3cc0
        DB 0c4h, 05eh, 0e8h, 066h, 026h, 083h, 03fh, 000h, 074h, 070h, 083h, 03eh, 03eh, 024h, 000h, 075h ; 0x3cd0
        DB 021h, 08bh, 0c6h, 02bh, 046h, 0f8h, 089h, 046h, 0f4h, 08bh, 0c7h, 02bh, 046h, 0f6h, 089h, 046h ; 0x3ce0
        DB 0f2h, 0ffh, 076h, 0eah, 0ffh, 076h, 0e8h, 066h, 0ffh, 076h, 0f2h ; 0x3cf0; e8 -> 0x3c5f intra-cell
        CALL    FAR PTR @Op38_05bb$qnv                 ; 0x3cfb 9a +st3 -> (38,0x05bb) EMITTED
        DB 0ebh, 042h, 08bh, 0c6h, 02bh, 046h, 0f8h, 02bh, 006h, 03eh, 024h, 089h, 046h, 0e2h, 08bh, 0c6h ; 0x3d00
        DB 02bh, 046h, 0f8h, 003h, 006h, 03eh, 024h, 040h, 089h, 046h, 0e6h, 08bh, 0c7h, 02bh, 046h, 0f6h ; 0x3d10
        DB 02bh, 006h, 03eh, 024h, 089h, 046h, 0e0h, 08bh, 0c7h, 02bh, 046h, 0f6h, 003h, 006h, 03eh, 024h ; 0x3d20
        DB 040h, 089h, 046h, 0e4h, 0ffh, 076h, 0eah, 0ffh, 076h, 0e8h, 016h, 08dh, 046h, 0e0h, 050h ; 0x3d30
        CALL    FAR PTR @Op38_0652$qnv                 ; 0x3d3f 9a +st3 -> (38,0x0652) EMITTED
        DB 083h, 0c4h, 008h, 088h, 046h, 0f1h, 016h, 08dh, 046h, 0ech, 050h, 00eh ; 0x3d44
        DB 0e8h, 09bh, 0e4h, 083h, 0c4h, 004h, 08ah, 046h, 0f1h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x3d50
        DB 04dh, 0cbh                                  ; 0x3d60

SEG31C  ENDS
        END
