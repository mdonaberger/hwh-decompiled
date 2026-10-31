; U0C63625.ASM - UNLOCK.EXE ord-31 cell [0x30c6,0x3625) (1375 B of 27282; seg 31 gid 0x10f0, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 e2e4f7f35e0ec62650b884da16016bdd fixups 33 span 1375 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x245, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x80 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x88 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); WORD SEGDEF at the 0x30c6 start; mints 11 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op13_0665$qnv:FAR
        EXTRN   @Op13_486b$qnv:FAR
        EXTRN   @Op1_15dc$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op20_1cce$qnv:FAR
        EXTRN   @Op25_1450$qnv:FAR
        EXTRN   @Op35_189d$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR
        EXTRN   @Op38_0060$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   @Op40_030b$qnv:FAR
        EXTRN   @Op31_0000$qnv:FAR
        EXTRN   @Op31_6a7f$qnv:FAR

        PUBLIC  @Op31_30c6$qnv
        PUBLIC  @Op31_346d$qnv
        PUBLIC  @Op31_347b$qnv
        PUBLIC  @Op31_3136$qnv
        PUBLIC  @Op31_3144$qnv
        PUBLIC  @Op31_315a$qnv
        PUBLIC  @Op31_3253$qnv
        PUBLIC  @Op31_3371$qnv
        PUBLIC  @Op31_33b9$qnv
        PUBLIC  @Op31_3405$qnv
        PUBLIC  @Op31_3491$qnv
        PUBLIC  @Op31_3520$qnv
        PUBLIC  @Op31_355f$qnv
        PUBLIC  @Op31_358e$qnv
        PUBLIC  @Op31_35f8$qnv

SEG31C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN30c6:
@Op31_30c6$qnv:                          ; = FN30C6 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x30c6
        DB 0b8h, 002h, 000h                            ; 0x30d0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 076h, 00eh, 08bh, 07eh, 010h ; 0x30d8
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 0ffh, 076h, 012h, 057h, 056h, 0ffh, 076h, 00ch, 0ffh ; 0x30e0
        DB 076h, 00ah, 066h, 06ah, 000h, 01eh, 068h, 0a3h, 027h, 0ebh, 025h, 0ffh, 076h, 012h, 057h, 056h ; 0x30f0
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x3100
        CALL    FAR PTR @Op1_15dc$qnv             ; 0x0047 9a +st3 -> (1,0x15dc) X2942
        DB 083h, 0c4h, 004h, 066h, 00fh, 0b7h, 0c0h, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x3111
        DB 00eh, 0e8h, 05dh, 0feh, 083h, 0c4h, 012h, 089h, 046h, 0fch, 08bh, 046h, 0fch, 05fh, 05eh, 08dh ; 0x3120
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh     ; 0x3130
@Op31_3136$qnv:                         ; = the X2942 provider mint (seg 31 offset 0x3136)
        DD      FAR PTR @Op31_6a7f$qnv            ; 0x0070 dd +st3 -> (31,0x6a7f) X2942
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h     ; 0x313a
        DB 000h, 000h, 000h, 000h                 ; 0x3140
@Op31_3144$qnv:                         ; = the X2942 provider mint (seg 31 offset 0x3144)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h  ; 0x3144
        DB 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h  ; 0x3150
        DW      SEG     @Op31_3136$qnv            ; 0x0092 +st5 -> (31,0x3136) X2942
FN315a:
@Op31_315a$qnv:                          ; = FN315A (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x315a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 036h, 000h    ; 0x3160
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00a2 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 006h                      ; 0x316c
        DB 0b8h                                   ; 0x3170
        DB      0ffh, 0ffh              ; 0x00ab +st2 -> (31,0x0000) X2942 (BandDrift43-117: was DW OFFSET @Op31_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh                                   ; 0x3173
        DW      SEG     @Op31_3144$qnv            ; 0x00ae +st5 -> (31,0x3144) X2942
        CALL    FAR PTR @Op40_0000$qnv            ; 0x00b1 9a +st3 -> (40,0x0000) X2942
        DB 056h, 00eh, 0e8h, 017h, 0f9h                ; 0x317b
        DB 083h, 0c4h, 002h, 089h, 056h, 0dah, 089h, 046h, 0d8h, 066h, 083h, 07eh, 0d8h, 000h, 00fh, 084h ; 0x3180
        DB 0b2h, 000h, 0c4h, 05eh, 0d8h, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 04dh, 0c4h, 05eh, 0d8h ; 0x3190
        DB 066h, 026h, 08bh, 047h, 040h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah ; 0x31a0
        DB 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x31b0
        CALL    FAR PTR @Op40_030b$qnv            ; 0x00f3 9a +st3 -> (40,0x030b) X2942
        DB 083h, 0c4h, 006h                            ; 0x31bd
        DB 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e8h, 00eh, 000h, 06ah ; 0x31c0; e8 -> 0x31dd intra-cell
        DB 003h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh ; 0x31d0
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 0c4h, 05eh, 0d8h, 066h, 08bh, 046h ; 0x31e0; e8 -> 0x31ee intra-cell
        DB 008h, 066h, 026h, 089h, 047h, 040h, 056h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x31f0
        CALL    FAR PTR @Op13_0665$qnv            ; 0x0138 9a +st3 -> (13,0x0665) X2942
        DB 083h, 0c4h, 006h, 066h, 0c7h, 046h, 0cch, 000h, 000h, 000h, 000h, 0c4h, 05eh, 0d8h ; 0x3202
        DB 066h, 026h, 08bh, 047h, 010h, 066h, 089h, 046h, 0d4h, 066h, 0c7h, 046h, 0c8h, 000h, 000h, 000h ; 0x3210
        DB 000h, 0c4h, 05eh, 008h, 026h, 0c4h, 05fh, 006h, 066h, 026h, 08bh, 047h, 021h, 066h, 089h, 046h ; 0x3220
        DB 0d0h, 016h, 08dh, 046h, 0c8h, 050h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x3230
        CALL    FAR PTR @Op13_486b$qnv            ; 0x0177 9a +st3 -> (13,0x486b) X2942
        DB 083h, 0c4h, 008h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 05eh, 08dh, 066h, 0feh, 01fh ; 0x3241
        DB 05dh, 04dh, 0cbh                            ; 0x3250
FN3253:
@Op31_3253$qnv:                          ; = FN3253 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 010h, 000h ; 0x3253
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x019b 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 07eh, 006h, 00eh, 0e8h, 0beh, 0fbh, 089h, 056h ; 0x3265
        DB 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 00fh, 084h, 0e9h, 000h, 083h, 0ffh, 002h ; 0x3270
        DB 00fh, 08ch, 0d3h, 000h, 0c4h, 05eh, 008h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0f6h, 066h ; 0x3280
        DB 089h, 046h, 0f2h, 0beh, 001h, 000h, 0ebh, 04bh, 08bh, 0c6h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 008h ; 0x3290
        DB 003h, 0d8h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0eeh, 08bh, 046h, 0f4h, 03bh, 046h, 0f0h ; 0x32a0
        DB 07eh, 006h, 08bh, 046h, 0f0h, 089h, 046h, 0f4h, 08bh, 046h, 0f8h, 03bh, 046h, 0f0h, 07dh, 006h ; 0x32b0
        DB 08bh, 046h, 0f0h, 089h, 046h, 0f8h, 08bh, 046h, 0f2h, 03bh, 046h, 0eeh, 07eh, 006h, 08bh, 046h ; 0x32c0
        DB 0eeh, 089h, 046h, 0f2h, 08bh, 046h, 0f6h, 03bh, 046h, 0eeh, 07dh, 006h, 08bh, 046h, 0eeh, 089h ; 0x32d0
        DB 046h, 0f6h, 046h, 03bh, 0f7h, 07ch, 0b1h, 08bh, 046h, 0f8h, 02bh, 046h, 0f4h, 066h, 098h, 0c4h ; 0x32e0
        DB 05eh, 0fah, 066h, 026h, 089h, 047h, 010h, 08bh, 046h, 0f6h, 02bh, 046h, 0f2h, 066h, 098h, 0c4h ; 0x32f0
        DB 05eh, 0fah, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 0fah, 066h, 08bh, 046h, 0f2h, 066h, 026h ; 0x3300
        DB 089h, 047h, 014h, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 013h, 0c4h, 05eh ; 0x3310
        DB 0fah, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h ; 0x3320
        CALL    FAR PTR @Op38_0060$qnv                 ; 0x3329 9a +st3 -> (38,0x0060) EMITTED
        DB 083h, 0c4h                                  ; 0x332e
        DB 004h, 08bh, 046h, 0f2h, 0f7h, 0d8h, 050h, 08bh, 046h, 0f4h, 0f7h, 0d8h, 050h, 057h, 0ffh, 076h ; 0x3330
        DB 00ah, 0ffh, 076h, 008h                      ; 0x3340
        CALL    FAR PTR @Op20_1cce$qnv            ; 0x027f 9a +st3 -> (20,0x1cce) X2942
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 0fah, 026h    ; 0x3349
        DB 089h, 057h, 00ah, 026h, 089h, 047h, 008h, 0c4h, 05eh, 0fah, 026h, 08bh, 007h, 05fh, 05eh, 08dh ; 0x3350
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x3360
        DB 0cbh                                        ; 0x3370
FN3371:
@Op31_3371$qnv:                          ; = FN3371 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x3371
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02b9 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 05ch, 0f7h, 083h, 0c4h, 002h, 089h, 056h, 0fch ; 0x3383
        DB 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 018h, 08bh, 046h, 0fah, 005h, 040h, 000h ; 0x3390
        DB 0ffh, 076h, 0fch, 050h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0b9h, 006h, 000h ; 0x33a0
        CALL    FAR PTR @Op1_480f$qnv             ; 0x02e8 9a +st3 -> (1,0x480f) X2942
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x33b2
FN33b9:
@Op31_33b9$qnv:                          ; = FN33B9 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x33b9
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; 0x33c0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0301 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 006h, 00eh, 0e8h                ; 0x33cb
        DB 076h, 0f6h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h ; 0x33d0
        DB 074h, 01ah, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 00fh, 0c4h, 05eh, 0fah ; 0x33e0
        DB 026h, 0f6h, 047h, 053h, 001h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh, 066h ; 0x33f0
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x3400
FN3405:
@Op31_3405$qnv:                          ; = FN3405 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x3405
        DB 0c0h                                        ; 0x3410
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x034c 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 040h, 000h, 074h ; 0x3416
        DB 03bh, 0c4h, 05eh, 006h, 026h, 0f6h, 047h, 053h, 001h, 074h, 012h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x3420
        DB 077h, 042h, 026h, 0ffh, 077h, 040h          ; 0x3430
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x3436 9a +st3 -> (37,0x0ddd) EMITTED
        DB 0ebh, 010h, 0c4h, 05eh, 006h                ; 0x343b
        DB 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x3440
        CALL    FAR PTR @Op25_1450$qnv                 ; 0x3448 9a +st3 -> (25,0x1450) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x344d
        DB 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 040h, 000h, 000h, 000h, 000h, 0ffh, 076h, 008h, 0ffh ; 0x3450
        DB 076h, 006h, 00eh, 0e8h, 09eh, 0d3h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh  ; 0x3460
@Op31_346d$qnv:                         ; = the X2942 provider mint (seg 31 offset 0x346d)
        DD      FAR PTR @Op31_6a7f$qnv            ; 0x03a7 dd +st3 -> (31,0x6a7f) X2942
        DB 08fh, 040h, 0fah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x3471
@Op31_347b$qnv:                         ; = the X2942 provider mint (seg 31 offset 0x347b)
        DB 000h, 000h, 000h, 000h, 0dch           ; 0x347b
        DB 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h  ; 0x3480
        DW      SEG     @Op31_346d$qnv            ; 0x03c9 +st5 -> (31,0x346d) X2942
FN3491:
@Op31_3491$qnv:                          ; = FN3491 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 022h, 000h ; 0x3491
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03d9 9a +st3 -> (1,0x41cb) X2942
        DB 0b8h                                   ; 0x34a3
        DB      0ffh, 0ffh              ; 0x03de +st2 -> (31,0x0000) X2942 (BandDrift43-117: was DW OFFSET @Op31_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 0bbh                                   ; 0x34a6
        DW      SEG     @Op31_347b$qnv            ; 0x03e1 +st5 -> (31,0x347b) X2942
        CALL    FAR PTR @Op40_0000$qnv            ; 0x03e4 9a +st3 -> (40,0x0000) X2942
        DB 0c4h, 05eh                                  ; 0x34ae
        DB 006h, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 059h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h ; 0x34b0
        DB 040h, 066h, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h ; 0x34c0
        DB 0fch, 0ffh, 076h, 0fah                      ; 0x34d0
        CALL    FAR PTR @Op40_030b$qnv            ; 0x040f 9a +st3 -> (40,0x030b) X2942
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h    ; 0x34d9
        DB 066h, 036h, 001h, 006h, 010h, 000h, 0c7h, 046h, 0e8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0fch ; 0x34e0; e8 -> 0x34f9 intra-cell
        DB 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h ; 0x34f0
        DB 046h, 0e8h, 006h, 000h, 0ebh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 040h, 000h, 000h ; 0x3500; e8 -> 0x350a intra-cell
        DB 000h, 000h, 08bh, 046h, 0dch, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3510
FN3520:
@Op31_3520$qnv:                          ; = FN3520 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x3520
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0467 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 008h, 000h, 074h, 01fh, 0c4h, 05eh, 006h, 026h ; 0x3531
        DB 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h    ; 0x3540
        CALL    FAR PTR @Op38_0060$qnv                 ; 0x3547 9a +st3 -> (38,0x0060) EMITTED
        DB 083h, 0c4h, 004h, 0c4h                      ; 0x354c
        DB 05eh, 006h, 066h, 026h, 0c7h, 047h, 008h, 000h, 000h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x3550
FN355f:
@Op31_355f$qnv:                          ; = FN355F (the SEG31C wiring public, relay mint law)
        DB 08ch                                        ; 0x355f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x3560
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x04a6 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0a6h, 0ffh, 083h, 0c4h, 004h, 0ffh, 076h, 008h ; 0x3570; e8 -> 0x3520 intra-cell
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 092h, 0d2h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x3580
FN358e:
@Op31_358e$qnv:                          ; = FN358E (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x358e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x3590
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x04d5 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h                                        ; 0x359f
        DB 05eh, 006h, 026h, 080h, 07fh, 002h, 001h, 075h, 00fh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x35a0
        DB 0e8h, 052h, 0feh, 083h, 0c4h, 004h, 0ebh, 017h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 002h, 002h ; 0x35b0; e8 -> 0x3405 intra-cell
        DB 075h, 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c5h, 0feh, 083h, 0c4h, 004h, 080h ; 0x35c0; e8 -> 0x3491 intra-cell
        DB 07eh, 00ah, 000h, 074h, 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 080h, 0ffh, 083h ; 0x35d0; e8 -> 0x355f intra-cell
        DB 0c4h, 004h, 066h, 08bh, 046h, 00ch, 066h, 005h, 000h, 000h, 000h, 0c0h, 0c4h, 05eh, 006h, 066h ; 0x35e0
        DB 026h, 089h, 047h, 028h, 01fh, 05dh, 04dh, 0cbh ; 0x35f0
FN35f8:
@Op31_35f8$qnv:                          ; = FN35F8 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x35f8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x3600
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x053f 9a +st3 -> (1,0x41cb) X2942
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x3609 9a +st3 -> (35,0x189d) EMITTED
        DB 052h, 050h                                  ; 0x360e
        DB 08ah, 046h, 00ah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 070h, 0ffh, 083h, 0c4h ; 0x3610; e8 -> 0x358e intra-cell
        DB 00ah, 01fh, 05dh, 04dh, 0cbh                ; 0x3620

; DEBT rows:
;   0x3174 st5 -> (31,0x3144) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x3171 st2 -> (31,0x0000) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x3158 st5 -> (31,0x3136) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x3136 st3 -> (31,0x6a7f) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x34a7 st5 -> (31,0x347b) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x34a4 st2 -> (31,0x0000) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x348f st5 -> (31,0x346d) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x346d st3 -> (31,0x6a7f) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)

SEG31C  ENDS
        END
