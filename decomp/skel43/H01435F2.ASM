; H01435F2.ASM - HH16.EXE ord-31 cell [0x3014,0x35f2) (1502 B of 27522; seg 31 gid 0x10f0, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 711c5e9fc741cc5cbc9649b78ee89dbc fixups 37 span 1502 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x248, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x93 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x101 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); WORD SEGDEF at the 0x3014 start; mints 9 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op13_0042$qnv:FAR
        EXTRN   @Op13_0665$qnv:FAR
        EXTRN   @Op13_486b$qnv:FAR
        EXTRN   @Op13_5143$qnv:FAR
        EXTRN   @Op1_15dc$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op20_1cce$qnv:FAR
        EXTRN   @Op25_1450$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR
        EXTRN   @Op38_0060$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op40_030b$qnv:FAR
        EXTRN   @Op31_0000$qnv:FAR
        EXTRN   @Op31_6b6f$qnv:FAR
        EXTRN   @Op31_2ffe$qnv:FAR

        PUBLIC  @Op31_3014$qnv
        PUBLIC  @Op31_3500$qnv
        PUBLIC  @Op31_350e$qnv
        PUBLIC  @Op31_31c9$qnv
        PUBLIC  @Op31_31d7$qnv
        PUBLIC  @Op31_3159$qnv
        PUBLIC  @Op31_31ed$qnv
        PUBLIC  @Op31_32e6$qnv
        PUBLIC  @Op31_3404$qnv
        PUBLIC  @Op31_344c$qnv
        PUBLIC  @Op31_3498$qnv
        PUBLIC  @Op31_3524$qnv
        PUBLIC  @Op31_35b3$qnv

SEG31C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN3014:
@Op31_3014$qnv:                          ; = FN3014 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 058h ; 0x3014
        DB 000h                                        ; 0x3020
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 076h, 012h, 08bh, 07eh, 014h, 0b8h  ; 0x3026
        DB      0ffh, 0ffh              ; 0x001b +st2 -> (31,0x0000) X2942 (BandDrift43-117: was DW OFFSET @Op31_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh                                   ; 0x3031
        DB      0ffh, 0ffh                     ; 0x001e +st5 -> (31,0x2ffe) X2942 (XSegRevert-113: was DW SEG @Op31_2ffe$qnv; ff ff placeholder + st5_sites.json loc5 row)
        CALL    FAR PTR @Op40_0000$qnv            ; 0x0021 9a +st3 -> (40,0x0000) X2942
        DB 00eh, 0e8h, 064h, 0feh, 089h, 056h, 0dah    ; 0x3039
        DB 089h, 046h, 0d8h, 066h, 083h, 07eh, 0d8h, 000h, 00fh, 084h, 0fah, 000h, 066h, 033h, 0c0h, 066h ; 0x3040
        DB 089h, 046h, 0c8h, 066h, 089h, 046h, 0cch, 066h, 00fh, 0bfh, 0c6h, 066h, 089h, 046h, 0d4h, 066h ; 0x3050
        DB 00fh, 0bfh, 0c7h, 066h, 089h, 046h, 0d0h, 068h, 093h, 000h ; 0x3060
        CALL    FAR PTR @Op1_415e$qnv             ; 0x0057 9a +st3 -> (1,0x415e) X2942
        DB 083h                                        ; 0x306f
        DB 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 03eh, 0c7h, 046h, 0e8h, 00eh ; 0x3070; e8 -> 0x308f intra-cell
        DB 000h, 016h, 08dh, 046h, 0c8h, 050h, 0ffh, 076h, 016h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 066h ; 0x3080
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 0d8h, 026h, 0ffh, 037h, 0ffh ; 0x3090
        DB 076h, 0fch, 0ffh, 076h, 0fah                ; 0x30a0
        CALL    FAR PTR @Op13_0042$qnv            ; 0x0092 9a +st3 -> (13,0x0042) X2942
        DB 083h, 0c4h, 018h, 066h, 036h, 0ffh          ; 0x30aa
        DB 00eh, 010h, 000h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah ; 0x30b0; e8 -> 0x30be intra-cell
        DB 0c4h, 05eh, 0d8h, 026h, 089h, 057h, 042h, 026h, 089h, 047h, 040h, 0c4h, 05eh, 0d8h, 066h, 026h ; 0x30c0
        DB 083h, 07fh, 040h, 000h, 074h, 070h, 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 0d8h, 066h, 026h, 089h ; 0x30d0
        DB 047h, 010h, 066h, 00fh, 0bfh, 0c7h, 0c4h, 05eh, 0d8h, 066h, 026h, 089h, 047h, 00ch, 066h, 083h ; 0x30e0
        DB 07eh, 00eh, 000h, 074h, 03ah, 08dh, 046h, 0a6h, 016h, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x30f0
        DB 0b9h, 022h, 000h                            ; 0x3100
        CALL    FAR PTR @Op1_480f$qnv             ; 0x00f0 9a +st3 -> (1,0x480f) X2942
        DB 0c7h, 046h, 0a6h, 0ffh, 0ffh, 0c7h, 046h, 0a8h ; 0x3108
        DB 000h, 000h, 0c7h, 046h, 0aah, 000h, 000h, 016h, 08dh, 046h, 0a6h, 050h, 0c4h, 05eh, 0d8h, 026h ; 0x3110
        DB 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h    ; 0x3120
        CALL    FAR PTR @Op13_5143$qnv            ; 0x0114 9a +st3 -> (13,0x5143) X2942
        DB 083h, 0c4h, 008h, 0c4h                      ; 0x312c
        DB 05eh, 0d8h, 026h, 08bh, 007h, 08bh, 056h, 0dch, 036h, 089h, 016h, 014h, 000h, 05fh, 05eh, 08dh ; 0x3130
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 08bh, 056h, 0dch, 036h, 089h, 016h, 014h, 000h ; 0x3140
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3150
FN3159:
@Op31_3159$qnv:                          ; = FN3159 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x3159
        DB 01eh, 08eh, 0d8h, 0b8h, 002h, 000h          ; 0x3160
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0153 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 076h, 00eh                ; 0x316b
        DB 08bh, 07eh, 010h, 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 0ffh, 076h, 012h, 057h, 056h, 0ffh ; 0x3170
        DB 076h, 00ch, 0ffh, 076h, 00ah, 066h, 06ah, 000h, 01eh, 068h, 0b7h, 02eh, 0ebh, 025h, 0ffh, 076h ; 0x3180
        DB 012h, 057h, 056h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x3190
        CALL    FAR PTR @Op1_15dc$qnv             ; 0x018c 9a +st3 -> (1,0x15dc) X2942
        DB 083h, 0c4h, 004h, 066h, 00fh, 0b7h, 0c0h, 066h, 050h, 0ffh, 076h, 008h ; 0x31a4
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 05dh, 0feh, 083h, 0c4h, 012h, 089h, 046h, 0fch, 08bh, 046h, 0fch ; 0x31b0; e8 -> 0x3014 intra-cell
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh  ; 0x31c0
@Op31_31c9$qnv:                         ; = the X2942 provider mint (seg 31 offset 0x31c9)
        DD      FAR PTR @Op31_6b6f$qnv            ; 0x01b5 dd +st3 -> (31,0x6b6f) X2942
        DB 08fh, 040h, 0fah                       ; 0x31cd
        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x31d0
@Op31_31d7$qnv:                         ; = the X2942 provider mint (seg 31 offset 0x31d7)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h  ; 0x31d7
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h  ; 0x31e0
        DW      SEG     @Op31_31c9$qnv            ; 0x01d7 +st5 -> (31,0x31c9) X2942
FN31ed:
@Op31_31ed$qnv:                          ; = FN31ED (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x31ed
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 036h, 000h ; 0x31f0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01e7 9a +st3 -> (1,0x41cb) X2942
        DB 056h                                        ; 0x31ff
        DB 08bh, 076h, 006h, 0b8h                 ; 0x3200
        DB      0ffh, 0ffh              ; 0x01f0 +st2 -> (31,0x0000) X2942 (BandDrift43-117: was DW OFFSET @Op31_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh                                   ; 0x3206
        DW      SEG     @Op31_31d7$qnv            ; 0x01f3 +st5 -> (31,0x31d7) X2942
        CALL    FAR PTR @Op40_0000$qnv            ; 0x01f6 9a +st3 -> (40,0x0000) X2942
        DB 056h, 00eh                                  ; 0x320e
        DB 0e8h, 0ffh, 0f8h, 083h, 0c4h, 002h, 089h, 056h, 0dah, 089h, 046h, 0d8h, 066h, 083h, 07eh, 0d8h ; 0x3210
        DB 000h, 00fh, 084h, 0b2h, 000h, 0c4h, 05eh, 0d8h, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 04dh ; 0x3220
        DB 0c4h, 05eh, 0d8h, 066h, 026h, 08bh, 047h, 040h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah ; 0x3230
        DB 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x3240
        CALL    FAR PTR @Op40_030b$qnv            ; 0x0238 9a +st3 -> (40,0x030b) X2942
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e8h ; 0x3250; e8 -> 0x3270 intra-cell
        DB 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh ; 0x3260
        DB 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 0c4h, 05eh, 0d8h ; 0x3270; e8 -> 0x3281 intra-cell
        DB 066h, 08bh, 046h, 008h, 066h, 026h, 089h, 047h, 040h, 056h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x3280
        CALL    FAR PTR @Op13_0665$qnv            ; 0x027d 9a +st3 -> (13,0x0665) X2942
        DB 083h, 0c4h, 006h, 066h, 0c7h, 046h, 0cch, 000h, 000h, 000h, 000h ; 0x3295
        DB 0c4h, 05eh, 0d8h, 066h, 026h, 08bh, 047h, 010h, 066h, 089h, 046h, 0d4h, 066h, 0c7h, 046h, 0c8h ; 0x32a0
        DB 000h, 000h, 000h, 000h, 0c4h, 05eh, 008h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 021h ; 0x32b0
        DB 066h, 089h, 046h, 0d0h, 016h, 08dh, 046h, 0c8h, 050h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x32c0
        CALL    FAR PTR @Op13_486b$qnv            ; 0x02bc 9a +st3 -> (13,0x486b) X2942
        DB 083h, 0c4h, 008h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 05eh, 08dh ; 0x32d4
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x32e0
FN32e6:
@Op31_32e6$qnv:                          ; = FN32E6 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x32e6
        DB 0b8h, 010h, 000h                            ; 0x32f0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02e0 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 07eh, 006h, 00eh, 0e8h, 0beh ; 0x32f8
        DB 0fbh, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 00fh, 084h, 0e9h, 000h ; 0x3300
        DB 083h, 0ffh, 002h, 00fh, 08ch, 0d3h, 000h, 0c4h, 05eh, 008h, 066h, 026h, 08bh, 007h, 066h, 089h ; 0x3310
        DB 046h, 0f6h, 066h, 089h, 046h, 0f2h, 0beh, 001h, 000h, 0ebh, 04bh, 08bh, 0c6h, 0c1h, 0e0h, 002h ; 0x3320
        DB 0c4h, 05eh, 008h, 003h, 0d8h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0eeh, 08bh, 046h, 0f4h ; 0x3330
        DB 03bh, 046h, 0f0h, 07eh, 006h, 08bh, 046h, 0f0h, 089h, 046h, 0f4h, 08bh, 046h, 0f8h, 03bh, 046h ; 0x3340
        DB 0f0h, 07dh, 006h, 08bh, 046h, 0f0h, 089h, 046h, 0f8h, 08bh, 046h, 0f2h, 03bh, 046h, 0eeh, 07eh ; 0x3350
        DB 006h, 08bh, 046h, 0eeh, 089h, 046h, 0f2h, 08bh, 046h, 0f6h, 03bh, 046h, 0eeh, 07dh, 006h, 08bh ; 0x3360
        DB 046h, 0eeh, 089h, 046h, 0f6h, 046h, 03bh, 0f7h, 07ch, 0b1h, 08bh, 046h, 0f8h, 02bh, 046h, 0f4h ; 0x3370
        DB 066h, 098h, 0c4h, 05eh, 0fah, 066h, 026h, 089h, 047h, 010h, 08bh, 046h, 0f6h, 02bh, 046h, 0f2h ; 0x3380
        DB 066h, 098h, 0c4h, 05eh, 0fah, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 0fah, 066h, 08bh, 046h ; 0x3390
        DB 0f2h, 066h, 026h, 089h, 047h, 014h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 008h, 000h, 074h ; 0x33a0
        DB 013h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h ; 0x33b0
        CALL    FAR PTR @Op38_0060$qnv                 ; 0x33bc 9a +st3 -> (38,0x0060) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 046h, 0f2h, 0f7h, 0d8h, 050h, 08bh, 046h, 0f4h, 0f7h, 0d8h, 050h ; 0x33c1
        DB 057h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h    ; 0x33d0
        CALL    FAR PTR @Op20_1cce$qnv            ; 0x03c4 9a +st3 -> (20,0x1cce) X2942
        DB 083h, 0c4h, 00ah, 0c4h                      ; 0x33dc
        DB 05eh, 0fah, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h, 0c4h, 05eh, 0fah, 026h, 08bh, 007h ; 0x33e0
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh ; 0x33f0
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x3400
FN3404:
@Op31_3404$qnv:                          ; = FN3404 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x3404
        DB 000h                                        ; 0x3410
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03fe 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 044h, 0f7h, 083h, 0c4h, 002h ; 0x3416
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 018h, 08bh, 046h, 0fah ; 0x3420
        DB 005h, 040h, 000h, 0ffh, 076h, 0fch, 050h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0b9h, 006h, 000h ; 0x3430
        CALL    FAR PTR @Op1_480f$qnv             ; 0x042d 9a +st3 -> (1,0x480f) X2942
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x3445
FN344c:
@Op31_344c$qnv:                          ; = FN344C (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x344c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x3450
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0446 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h                                  ; 0x345e
        DB 006h, 00eh, 0e8h, 05eh, 0f6h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h ; 0x3460
        DB 07eh, 0fah, 000h, 074h, 01ah, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 00fh ; 0x3470
        DB 0c4h, 05eh, 0fah, 026h, 0f6h, 047h, 053h, 001h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h ; 0x3480
        DB 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3490
FN3498:
@Op31_3498$qnv:                          ; = FN3498 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x3498
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x34a0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0491 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh    ; 0x34a9
        DB 040h, 000h, 074h, 03bh, 0c4h, 05eh, 006h, 026h, 0f6h, 047h, 053h, 001h, 074h, 012h, 0c4h, 05eh ; 0x34b0
        DB 006h, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x34c0
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x34c9 9a +st3 -> (37,0x0ddd) EMITTED
        DB 0ebh, 010h                                  ; 0x34ce
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x34d0
        CALL    FAR PTR @Op25_1450$qnv                 ; 0x34db 9a +st3 -> (25,0x1450) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 040h, 000h, 000h, 000h, 000h, 0ffh ; 0x34e0
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 04fh, 0d3h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x34f0
@Op31_3500$qnv:                         ; = the X2942 provider mint (seg 31 offset 0x3500)
        DD      FAR PTR @Op31_6b6f$qnv            ; 0x04ec dd +st3 -> (31,0x6b6f) X2942
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x3504
@Op31_350e$qnv:                         ; = the X2942 provider mint (seg 31 offset 0x350e)
        DB 000h, 000h                             ; 0x350e
        DB 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h ; 0x3510
        DB 000h, 000h                             ; 0x3520
        DW      SEG     @Op31_3500$qnv            ; 0x050e +st5 -> (31,0x3500) X2942
FN3524:
@Op31_3524$qnv:                          ; = FN3524 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 022h ; 0x3524
        DB 000h                                        ; 0x3530
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x051e 9a +st3 -> (1,0x41cb) X2942
        DB 0b8h                                   ; 0x3536
        DB      0ffh, 0ffh              ; 0x0523 +st2 -> (31,0x0000) X2942 (BandDrift43-117: was DW OFFSET @Op31_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh                                   ; 0x3539
        DW      SEG     @Op31_350e$qnv            ; 0x0526 +st5 -> (31,0x350e) X2942
        CALL    FAR PTR @Op40_0000$qnv            ; 0x0529 9a +st3 -> (40,0x0000) X2942
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 059h, 0c4h, 05eh, 006h, 066h ; 0x3541
        DB 026h, 08bh, 047h, 040h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah ; 0x3550
        DB 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah    ; 0x3560
        CALL    FAR PTR @Op40_030b$qnv            ; 0x0554 9a +st3 -> (40,0x030b) X2942
        DB 083h, 0c4h, 006h, 066h                      ; 0x356c
        DB 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e8h, 00eh, 000h, 06ah, 003h ; 0x3570; e8 -> 0x358c intra-cell
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h ; 0x3580
        DB 0c4h, 006h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h ; 0x3590; e8 -> 0x359d intra-cell
        DB 040h, 000h, 000h, 000h, 000h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh ; 0x35a0
        DB 05dh, 04dh, 0cbh                            ; 0x35b0
FN35b3:
@Op31_35b3$qnv:                          ; = FN35B3 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x35b3
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x05ac 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 01fh, 0c4h ; 0x35c4
        DB 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h ; 0x35d0
        CALL    FAR PTR @Op38_0060$qnv                 ; 0x35da 9a +st3 -> (38,0x0060) EMITTED
        DB 083h                                        ; 0x35df
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 008h, 000h, 000h, 000h, 000h, 01fh, 05dh ; 0x35e0
        DB 04dh, 0cbh                                  ; 0x35f0

; DEBT rows:
;   0x3207 st5 -> (31,0x31d7) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x3204 st2 -> (31,0x0000) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x31eb st5 -> (31,0x31c9) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x31c9 st3 -> (31,0x6b6f) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x3032 st5 -> (31,0x2ffe) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x302f st2 -> (31,0x0000) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x353a st5 -> (31,0x350e) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x3537 st2 -> (31,0x0000) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x3522 st5 -> (31,0x3500) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x3500 st3 -> (31,0x6b6f) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)

SEG31C  ENDS
        END
