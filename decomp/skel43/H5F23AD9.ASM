; H5F23AD9.ASM - HH16.EXE ord-31 cell [0x35f2,0x3ad9) (1255 B of 27522; seg 31 gid 0x10f0, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 7e01d84d12731bbc6b165d00009e7e43 fixups 20 span 1255 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x248, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x93 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x101 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); WORD SEGDEF at the 0x35f2 start; mints 9 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   __AHSHIFT:FAR

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op35_18e5$qnv:FAR
        EXTRN   @Op37_03cc$qnv:FAR
        EXTRN   @Op37_0436$qnv:FAR

        PUBLIC  @Op31_35f2$qnv
        PUBLIC  @Op31_3621$qnv
        PUBLIC  @Op31_368b$qnv
        PUBLIC  @Op31_36b8$qnv
        PUBLIC  @Op31_370a$qnv
        PUBLIC  @Op31_3748$qnv
        PUBLIC  @Op31_37d0$qnv
        PUBLIC  @Op31_3837$qnv
        PUBLIC  @Op31_3a91$qnv

SEG31C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN35f2:
@Op31_35f2$qnv:                          ; = FN35F2 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x35f2
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000d 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0a6h, 0ffh, 083h, 0c4h, 004h ; 0x3603
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 043h, 0d2h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh ; 0x3610
        DB 0cbh                                        ; 0x3620
FN3621:
@Op31_3621$qnv:                          ; = FN3621 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x3621
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x003c 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 002h, 001h, 075h, 00fh, 0ffh, 076h, 008h, 0ffh ; 0x3632
        DB 076h, 006h, 00eh, 0e8h, 052h, 0feh, 083h, 0c4h, 004h, 0ebh, 017h, 0c4h, 05eh, 006h, 026h, 080h ; 0x3640
        DB 07fh, 002h, 002h, 075h, 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c5h, 0feh, 083h ; 0x3650
        DB 0c4h, 004h, 080h, 07eh, 00ah, 000h, 074h, 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x3660; e8 -> 0x35f2 intra-cell
        DB 080h, 0ffh, 083h, 0c4h, 004h, 066h, 08bh, 046h, 00ch, 066h, 005h, 000h, 000h, 000h, 0c0h, 0c4h ; 0x3670
        DB 05eh, 006h, 066h, 026h, 089h, 047h, 028h, 01fh, 05dh, 04dh, 0cbh ; 0x3680
FN368b:
@Op31_368b$qnv:                          ; = FN368B (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x368b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x3690
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00a6 9a +st3 -> (1,0x41cb) X2942
        CALL    FAR PTR @Op35_18e5$qnv                 ; 0x369c 9a +st3 -> (35,0x18e5) EMITTED
        DB 052h, 050h, 08ah, 046h, 00ah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 070h ; 0x36a1; e8 -> 0x3621 intra-cell
        DB 0ffh, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x36b0
FN36b8:
@Op31_36b8$qnv:                          ; = FN36B8 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x36b8
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x36c0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00d4 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh          ; 0x36ca
        DB 007h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 027h, 06ah, 001h, 0ffh, 076h ; 0x36d0
        DB 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0a3h, 0ffh, 083h, 0c4h, 006h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x36e0; e8 -> 0x368b intra-cell
        DB 0fah, 00eh, 0e8h, 051h, 0f1h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 007h, 000h ; 0x36f0
        DB 000h, 000h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3700
FN370a:
@Op31_370a$qnv:                          ; = FN370A (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x370a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h    ; 0x3710
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0126 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 00eh                      ; 0x371c
        DB 0e8h, 04dh, 0f1h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 08bh, 046h, 0fah, 00bh ; 0x3720
        DB 046h, 0fch, 074h, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 07ah, 0ffh, 083h, 0c4h ; 0x3730; e8 -> 0x36b8 intra-cell
        DB 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3740
FN3748:
@Op31_3748$qnv:                          ; = FN3748 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x3748
        DB 08eh, 0d8h, 0b8h, 008h, 000h                ; 0x3750
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0164 9a +st3 -> (1,0x41cb) X2942
        DB 00eh, 0e8h, 042h, 0d1h, 0a1h, 04ah          ; 0x375a
        DB 088h, 00bh, 006h, 04ch, 088h, 074h, 062h, 0b8h, 001h, 000h, 0bah, 05ch, 0e4h, 003h, 016h, 04ah ; 0x3760
        DB 088h, 015h, 000h, 000h, 0b9h           ; 0x3770
        DB      0ffh, 0ffh                     ; 0x0183 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h, 003h, 006h, 04ch, 088h, 089h, 046h, 0f8h  ; 0x3777
        DB 089h, 056h, 0f6h, 066h, 0a1h, 04ah, 088h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 066h, 026h ; 0x3780
        DB 083h, 03fh, 000h, 074h, 00dh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 019h, 0ffh, 083h ; 0x3790; e8 -> 0x36b8 intra-cell
        DB 0c4h, 004h, 033h, 0c0h, 083h, 046h, 0fah, 004h, 015h, 000h, 000h, 0b9h  ; 0x37a0
        DB      0ffh, 0ffh                     ; 0x01ba +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h                             ; 0x37ae
        DB 001h, 046h, 0fch, 08bh, 04eh, 0f8h, 08bh, 05eh, 0f6h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 03bh ; 0x37b0
        DB 0d1h, 072h, 0c8h, 075h, 004h, 03bh, 0c3h, 072h, 0c2h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x37c0
FN37d0:
@Op31_37d0$qnv:                          ; = FN37D0 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x37d0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01ec 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 066h, 0a1h, 04ah, 088h, 066h, 089h, 046h, 0fah, 033h, 0f6h, 0ebh, 03ah, 0c4h ; 0x37e2
        DB 05eh, 0fah, 066h, 026h, 083h, 03fh, 000h, 074h, 01eh, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h ; 0x37f0
        DB 080h, 07fh, 002h, 001h, 075h, 011h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h ; 0x3800
        DB 00eh, 0e8h, 084h, 0fch, 083h, 0c4h, 004h, 033h, 0c0h, 083h, 046h, 0fah, 004h, 015h, 000h, 000h ; 0x3810
        DB 0b9h                                   ; 0x3820
        DB      0ffh, 0ffh                     ; 0x022f +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h, 001h, 046h, 0fch, 046h, 081h, 0feh, 017h, 079h, 07ch, 0c0h, 05eh  ; 0x3823
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x3830
FN3837:
@Op31_3837$qnv:                          ; = FN3837 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x3837
        DB 0d8h, 0b8h, 01ch, 000h                      ; 0x3840
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0253 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 0c6h, 046h, 0edh, 001h          ; 0x3849
        CALL    FAR PTR @Op37_0436$qnv            ; 0x025e 9a +st3 -> (37,0x0436) X2942
        DB 089h, 056h, 0f0h, 089h, 046h, 0eeh, 0b8h, 001h, 000h, 0bah, 05ch, 0e4h ; 0x3854
        DB 003h, 016h, 04ah, 088h, 015h, 000h, 000h, 0b9h  ; 0x3860
        DB      0ffh, 0ffh                     ; 0x0276 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h, 003h, 006h, 04ch, 088h     ; 0x386a
        DB 089h, 046h, 0f8h, 089h, 056h, 0f6h, 033h, 0ffh, 0e9h, 0f9h, 001h, 0beh, 064h, 000h, 0e9h, 0e6h ; 0x3870
        DB 001h                                        ; 0x3880
        CALL    FAR PTR @Op35_18e5$qnv                 ; 0x3881 9a +st3 -> (35,0x18e5) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h ; 0x3886
        DB 00fh, 0bfh, 0d6h, 066h, 02bh, 0c2h, 066h, 089h, 046h, 0e8h, 0c6h, 046h, 0e3h, 000h, 066h, 0a1h ; 0x3890
        DB 04ah, 088h, 066h, 089h, 046h, 0fah, 0e9h, 09bh, 001h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 007h ; 0x38a0
        DB 066h, 089h, 046h, 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 00fh, 084h, 076h, 001h, 0c4h, 05eh, 0f2h ; 0x38b0
        DB 026h, 080h, 07fh, 002h, 001h, 00fh, 085h, 06ah, 001h, 0c4h, 05eh, 0f2h, 066h, 026h, 083h, 07fh ; 0x38c0
        DB 040h, 000h, 00fh, 084h, 081h, 000h, 0c4h, 05eh, 0f2h, 026h, 0f6h, 047h, 053h, 010h, 074h, 074h ; 0x38d0
        DB 0c4h, 05eh, 0f2h, 026h, 080h, 07fh, 052h, 000h, 075h, 06ah, 00bh, 0ffh, 075h, 00ah, 0c4h, 05eh ; 0x38e0
        DB 0f2h, 026h, 0f6h, 047h, 053h, 008h, 074h, 05ch, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 047h, 028h ; 0x38f0
        DB 066h, 02bh, 046h, 0e8h, 066h, 083h, 0f8h, 000h, 07dh, 048h, 066h, 083h, 07eh, 0eeh, 000h, 074h ; 0x3900
        DB 00eh, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 047h, 040h, 066h, 03bh, 046h, 0eeh, 074h, 033h, 066h ; 0x3910
        DB 0ffh, 076h, 0e8h, 06ah, 000h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 00eh, 0e8h, 0f2h, 0fch, 083h ; 0x3920; e8 -> 0x398f intra-cell; e8 -> 0x3621 intra-cell
        DB 0c4h, 00ah                                  ; 0x3930
        CALL    FAR PTR @Op37_03cc$qnv            ; 0x0341 9a +st3 -> (37,0x03cc) X2942
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h ; 0x3937
        DB 066h, 089h, 046h, 0e4h, 066h, 08bh, 046h, 0e4h, 066h, 03bh, 046h, 006h, 072h, 004h, 0c6h, 046h ; 0x3940
        DB 0edh, 000h, 0ebh, 003h, 0feh, 046h, 0e3h, 080h, 07eh, 0edh, 000h, 00fh, 084h, 0d4h, 000h, 0c4h ; 0x3950
        DB 05eh, 0f2h, 066h, 026h, 083h, 07fh, 008h, 000h, 00fh, 084h, 0c7h, 000h, 0c4h, 05eh, 0f2h, 026h ; 0x3960
        DB 080h, 07fh, 003h, 000h, 00fh, 085h, 0b8h, 000h, 0c4h, 05eh, 0f2h, 026h, 08ah, 047h, 053h, 0c1h ; 0x3970
        DB 0e8h, 005h, 025h, 007h, 000h, 03ch, 004h, 075h, 005h, 0a0h, 054h, 02bh, 0ebh, 00dh, 0c4h, 05eh ; 0x3980
        DB 0f2h, 026h, 08ah, 047h, 053h, 0c1h, 0e8h, 005h, 025h, 007h, 000h, 03ch, 001h, 074h, 03bh, 0c4h ; 0x3990
        DB 05eh, 0f2h, 026h, 08ah, 047h, 053h, 0c1h, 0e8h, 005h, 025h, 007h, 000h, 03ch, 004h, 075h, 005h ; 0x39a0
        DB 0a0h, 054h, 02bh, 0ebh, 00dh, 0c4h, 05eh, 0f2h, 026h, 08ah, 047h, 053h, 0c1h, 0e8h, 005h, 025h ; 0x39b0
        DB 007h, 000h, 03ch, 003h, 075h, 06ah, 0c4h, 05eh, 0f2h, 026h, 0f6h, 047h, 053h, 010h, 074h, 060h ; 0x39c0
        DB 0c4h, 05eh, 0f2h, 026h, 080h, 07fh, 052h, 000h, 075h, 056h, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh ; 0x39d0
        DB 047h, 028h, 066h, 02bh, 046h, 0e8h, 066h, 083h, 0f8h, 000h, 07dh, 042h, 066h, 083h, 07eh, 0eeh ; 0x39e0
        DB 000h, 074h, 00eh, 0c4h, 05eh, 0f2h, 066h, 026h, 08bh, 047h, 008h, 066h, 03bh, 046h, 0eeh, 074h ; 0x39f0
        DB 02dh, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 00eh, 0e8h, 0a8h, 0fbh, 083h, 0c4h, 004h ; 0x3a00
        CALL    FAR PTR @Op37_03cc$qnv            ; 0x041d 9a +st3 -> (37,0x03cc) X2942
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 066h, 089h, 046h, 0e4h ; 0x3a13
        DB 066h, 08bh, 046h, 0e4h, 066h, 03bh, 046h, 006h, 072h, 004h, 0c6h, 046h, 0edh, 000h, 0ebh, 003h ; 0x3a20
        DB 0feh, 046h, 0e3h, 033h, 0c0h, 0b9h     ; 0x3a30
        DB      0ffh, 0ffh                     ; 0x0444 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 083h, 046h, 0fah, 004h, 015h, 000h, 000h, 0d3h  ; 0x3a38
        DB 0e0h, 001h, 046h, 0fch, 080h, 07eh, 0edh, 000h, 074h, 01ah, 08bh, 04eh, 0f8h, 08bh, 05eh, 0f6h ; 0x3a40
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 03bh, 0d1h, 00fh, 082h, 04dh, 0feh, 075h, 006h, 03bh, 0c3h ; 0x3a50
        DB 00fh, 082h, 045h, 0feh, 083h, 0eeh, 064h, 00bh, 0f6h, 07ch, 008h, 080h, 07eh, 0edh, 000h, 00fh ; 0x3a60
        DB 085h, 00eh, 0feh, 047h, 083h, 0ffh, 001h, 00fh, 08eh, 000h, 0feh, 080h, 07eh, 0edh, 000h, 075h ; 0x3a70
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x3a80
        DB 0cbh                                        ; 0x3a90
FN3a91:
@Op31_3a91$qnv:                          ; = FN3A91 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x3a91
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x04ac 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 0beh, 001h, 000h, 0ebh, 00fh, 056h, 00eh, 0e8h, 092h, 0dfh, 083h, 0c4h, 002h ; 0x3aa2
        DB 00ah, 0c0h, 075h, 002h, 0ebh, 007h, 046h, 081h, 0feh, 017h, 079h, 07eh, 0ebh, 081h, 0feh, 017h ; 0x3ab0
        DB 079h, 07eh, 011h, 056h, 01eh, 068h, 0d2h, 02eh, 01eh, 068h, 0b8h, 02eh ; 0x3ac0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x3acc 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x3ad1

; DEBT rows:
;   0x37ac st5 -> IMPORT#2:113 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x3775 st5 -> IMPORT#2:113 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x3a36 st5 -> IMPORT#2:113 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x3868 st5 -> IMPORT#2:113 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x3821 st5 -> IMPORT#2:113 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)

SEG31C  ENDS
        END
