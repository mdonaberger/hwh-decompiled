; UF0014B7.ASM - UNLOCK.EXE ord-31 cell [0x0f00,0x14b7) (1463 B of 27282; seg 31 gid 0x10f0, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 75726f94ec20aa37e8ff469e1d8d4a07 fixups 31 span 1463 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x245, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x80 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x88 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); WORD SEGDEF at the 0x0f00 start; mints 8 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   __AHSHIFT:FAR

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op13_486b$qnv:FAR
        EXTRN   @Op13_49b5$qnv:FAR
        EXTRN   @Op19_0000$qnv:FAR
        EXTRN   @Op19_003a$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op20_170a$qnv:FAR
        EXTRN   @Op20_1744$qnv:FAR
        EXTRN   @Op20_1bb9$qnv:FAR
        EXTRN   @Op20_1c62$qnv:FAR
        EXTRN   @Op20_2358$qnv:FAR
        EXTRN   @Op22_03dd$qnv:FAR
        EXTRN   @Op36_0de0$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR
        EXTRN   @Op37_0fe6$qnv:FAR
        EXTRN   @Op37_103c$qnv:FAR
        EXTRN   @Op38_0060$qnv:FAR

        PUBLIC  @Op31_0f00$qnv
        PUBLIC  @Op31_10c9$qnv
        PUBLIC  @Op31_10e2$qnv
        PUBLIC  @Op31_119b$qnv
        PUBLIC  @Op31_122c$qnv
        PUBLIC  @Op31_1266$qnv
        PUBLIC  @Op31_144d$qnv
        PUBLIC  @Op31_1486$qnv

SEG31C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN0f00:
@Op31_0f00$qnv:                          ; = FN0F00 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0f00
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h ; 0x0f12
        DB 00fh, 0bfh, 047h, 050h, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0afh, 047h, 00ch, 066h, 089h, 046h ; 0x0f20
        DB 0f6h, 066h, 083h, 07eh, 00eh, 000h, 074h, 032h, 066h, 0ffh, 076h, 0f6h ; 0x0f30
        CALL    FAR PTR @Op22_03dd$qnv                 ; 0x0f3c 9a +st3 -> (22,0x03dd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 00eh, 026h, 089h, 057h, 002h, 026h, 089h, 007h, 0c4h, 05eh ; 0x0f41
        DB 00eh, 066h, 026h, 083h, 03fh, 000h, 074h, 012h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 002h, 026h ; 0x0f50
        DB 0ffh, 037h                                  ; 0x0f60
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x0f62 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 066h, 083h, 07eh, 00ah, 000h, 074h ; 0x0f67
        DB 004h, 00eh, 0e8h, 0dch, 0fbh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 040h, 000h, 074h, 01ch ; 0x0f70
        DB 0c4h, 05eh, 006h, 026h, 0f6h, 047h, 053h, 001h, 074h, 012h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh ; 0x0f80
        DB 040h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 0e9h, 0c2h, 000h, 0c4h, 05eh, 006h, 066h ; 0x0f90
        DB 026h, 083h, 07fh, 044h, 000h, 074h, 045h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 04ch, 0ffh ; 0x0fa0
        DB 075h, 012h, 06ah, 000h, 01eh, 068h, 042h, 026h, 01eh, 068h, 029h, 026h ; 0x0fb0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x0fbc 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 01eh, 024h, 024h, 006h, 0c4h, 076h, 006h, 026h, 08bh, 044h, 04eh ; 0x0fc1
        DB 026h, 08bh, 054h, 04ch, 007h, 026h, 003h, 017h, 015h, 000h, 000h, 0b9h  ; 0x0fd0
        DB      0ffh, 0ffh                     ; 0x00dc +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h, 0e0h                             ; 0x0fde
        DB 026h, 003h, 047h, 002h, 089h, 046h, 0fch, 089h, 056h, 0fah, 0ebh, 072h, 0c4h, 05eh, 006h, 066h ; 0x0fe0
        DB 026h, 083h, 07fh, 040h, 000h, 074h, 067h, 066h, 0ffh, 076h, 0f6h, 00eh, 0e8h, 00eh, 0fah, 083h ; 0x0ff0
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 04eh, 026h, 089h, 047h, 04ch, 0c4h, 05eh, 006h ; 0x1000
        DB 066h, 026h, 083h, 07fh, 04ch, 0ffh, 074h, 046h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x1010
        DB 0d6h, 0fah, 083h, 0c4h, 004h, 0c4h, 01eh, 024h, 024h, 006h, 0c4h, 076h, 006h, 026h, 08bh, 044h ; 0x1020
        DB 04eh, 026h, 08bh, 054h, 04ch, 007h, 026h, 003h, 017h, 015h, 000h, 000h, 0b9h  ; 0x1030
        DB      0ffh, 0ffh                     ; 0x013d +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h                                   ; 0x103f
        DB 0e0h, 026h, 003h, 047h, 002h, 089h, 046h, 0fch, 089h, 056h, 0fah, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x1040
        DB 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 038h, 0feh, 083h, 0c4h, 008h, 066h, 083h ; 0x1050
        DB 07eh, 0fah, 000h, 074h, 04ah, 066h, 083h, 07eh, 00eh, 000h, 074h, 043h, 0c4h, 05eh, 00eh, 066h ; 0x1060
        DB 026h, 083h, 03fh, 000h, 074h, 039h, 066h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 00eh, 026h, 0c4h, 01fh ; 0x1070
        DB 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x1080
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x108d 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h ; 0x1092
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x109f 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 066h ; 0x10a4
        DB 083h, 07eh, 00ah, 000h, 074h, 00bh, 0c4h, 05eh, 00ah, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h ; 0x10b0
        DB 007h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x10c0
FN10c9:
@Op31_10c9$qnv:                          ; = FN10C9 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x10c9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x10d0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01d6 9a +st3 -> (1,0x41cb) X2942
        DB 00eh, 0e8h, 0adh, 0fah, 01fh, 05dh          ; 0x10da
        DB 04dh, 0cbh                                  ; 0x10e0
FN10e2:
@Op31_10e2$qnv:                          ; = FN10E2 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00eh, 000h ; 0x10e2
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01f0 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 00eh, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0f0h, 0c4h ; 0x10f4
        DB 05eh, 00ah, 026h, 08bh, 047h, 016h, 029h, 046h, 0f2h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 014h ; 0x1100
        DB 029h, 046h, 0f0h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 046h, 0f8h, 050h ; 0x1110
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x111e 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 066h, 0ffh, 076h, 0f0h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x1123
        DB 090h, 00eh, 0e8h, 009h, 011h, 083h, 0c4h, 008h, 089h, 056h, 0f6h, 089h, 046h, 0f4h, 066h, 083h ; 0x1130
        DB 07eh, 0f4h, 000h, 074h, 042h, 0c4h, 05eh, 0f4h, 066h, 026h, 083h, 03fh, 000h, 074h, 038h, 0ffh ; 0x1140
        DB 076h, 014h, 0ffh, 076h, 012h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h ; 0x1150
        CALL    FAR PTR @Op20_1bb9$qnv            ; 0x025c 9a +st3 -> (20,0x1bb9) X2942
        DB 083h, 0c4h, 008h, 080h, 07eh, 016h, 000h, 074h, 010h, 06ah, 001h, 0ffh, 076h, 0f6h, 0ffh, 076h ; 0x1160
        DB 0f4h                                        ; 0x1170
        CALL    FAR PTR @Op20_1c62$qnv            ; 0x0272 9a +st3 -> (20,0x1c62) X2942
        DB 083h, 0c4h, 006h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h ; 0x1176
        CALL    FAR PTR @Op38_0060$qnv                 ; 0x117f 9a +st3 -> (38,0x0060) EMITTED
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0f8h, 050h ; 0x1184
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x118c 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1191
FN119b:
@Op31_119b$qnv:                          ; = FN119B (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x119b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x11a0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02a9 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 001h, 066h                            ; 0x11ad
        DB 06ah, 000h, 016h, 08dh, 046h, 0fah, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h, 03fh ; 0x11b0; e8 -> 0x0f00 intra-cell
        DB 0fdh, 083h, 0c4h, 00eh, 066h, 083h, 07eh, 0fah, 000h, 074h, 04dh, 0ffh, 076h, 018h, 0ffh, 076h ; 0x11c0
        DB 016h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 00ch, 0c4h, 05eh ; 0x11d0
        DB 00ah, 026h, 0ffh, 077h, 010h, 0c4h, 05eh, 00ah, 026h, 0f6h, 047h, 053h, 004h, 074h, 00bh, 0f6h ; 0x11e0
        DB 046h, 012h, 001h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 0c4h, 05eh, 00ah ; 0x11f0
        DB 026h, 0ffh, 077h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x1200
        CALL    FAR PTR @Op20_2358$qnv            ; 0x0311 9a +st3 -> (20,0x2358) X2942
        DB 083h, 0c4h, 018h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h ; 0x1215; e8 -> 0x10c9 intra-cell
        DB 0a7h, 0feh, 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1220
FN122c:
@Op31_122c$qnv:                          ; = FN122C (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x122c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1230
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0339 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 001h, 08bh                            ; 0x123d
        DB 046h, 00ah, 005h, 040h, 000h, 0ffh, 076h, 00ch, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh ; 0x1240
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 083h, 0feh, 083h ; 0x1250; e8 -> 0x10e2 intra-cell
        DB 0c4h, 012h, 01fh, 05dh, 04dh, 0cbh          ; 0x1260
FN1266:
@Op31_1266$qnv:                          ; = FN1266 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1266
        DB 0b8h, 03ah, 000h                            ; 0x1270
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0374 9a +st3 -> (1,0x41cb) X2942
        DB 083h, 07eh, 012h, 003h, 00fh, 084h, 0c6h, 001h ; 0x1278
        DB 0c6h, 046h, 0e3h, 001h, 0c4h, 05eh, 00ah, 026h, 080h, 07fh, 002h, 001h, 075h, 004h, 0c6h, 046h ; 0x1280
        DB 0e3h, 000h, 08dh, 046h, 0e8h, 08ch, 056h, 0e6h, 089h, 046h, 0e4h, 0c4h, 05eh, 00ah, 026h, 083h ; 0x1290
        DB 07fh, 01ah, 000h, 074h, 037h, 066h, 083h, 07eh, 018h, 000h, 074h, 01bh, 016h, 08dh, 046h, 0e8h ; 0x12a0; e8 -> 0x1202 intra-cell
        DB 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 01ah, 0ffh, 076h, 018h ; 0x12b0
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x12bd 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h, 00ch, 0ebh, 013h, 08dh, 046h, 0e8h, 016h, 050h, 0ffh, 076h, 010h, 0ffh ; 0x12c2
        DB 076h, 00eh, 0b9h, 008h, 000h                ; 0x12d0
        CALL    FAR PTR @Op1_480f$qnv             ; 0x03d6 9a +st3 -> (1,0x480f) X2942
        DB 0ebh, 024h, 066h, 083h, 07eh, 018h          ; 0x12da
        DB 000h, 074h, 015h, 08dh, 046h, 0e8h, 016h, 050h, 0ffh, 076h, 01ah, 0ffh, 076h, 018h, 0b9h, 008h ; 0x12e0
        DB 000h                                        ; 0x12f0
        CALL    FAR PTR @Op1_480f$qnv             ; 0x03f2 9a +st3 -> (1,0x480f) X2942
        DB 0ebh, 008h, 066h, 0c7h, 046h, 0e4h, 000h, 000h, 000h, 000h ; 0x12f6
        DB 066h, 083h, 07eh, 0e4h, 000h, 074h, 02ch, 080h, 07eh, 0e3h, 000h, 074h, 026h, 0ffh, 076h, 008h ; 0x1300
        DB 0ffh, 076h, 006h, 016h, 08dh, 046h, 0f0h, 050h ; 0x1310
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x1318 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x131d
        DB 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h, 016h, 08dh, 046h, 0c4h, 050h ; 0x1320
        CALL    FAR PTR @Op20_170a$qnv            ; 0x042c 9a +st3 -> (20,0x170a) X2942
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 00ah, 026h, 080h, 07fh, 002h, 001h, 075h, 038h, 08dh, 046h, 0f6h ; 0x1330
        DB 016h, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0b9h, 008h, 000h ; 0x1340
        CALL    FAR PTR @Op1_480f$qnv             ; 0x044c 9a +st3 -> (1,0x480f) X2942
        DB 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h, 066h, 0ffh, 076h, 014h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh ; 0x1350
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 02ch, 0feh, 083h ; 0x1360; e8 -> 0x119b intra-cell
        DB 0c4h, 014h, 0e9h, 0aah, 000h, 0c4h, 05eh, 00ah, 026h, 080h, 07fh, 002h, 002h, 075h, 05eh, 016h ; 0x1370
        DB 08dh, 046h, 0d2h, 050h, 0c4h, 05eh, 00eh, 026h, 0ffh, 037h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h ; 0x1380
        DB 002h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 090h, 00eh, 0e8h, 003h, 02fh, 083h, 0c4h, 00ch, 016h ; 0x1390
        DB 08dh, 046h, 0d2h, 050h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x13a0
        CALL    FAR PTR @Op13_486b$qnv            ; 0x04b0 9a +st3 -> (13,0x486b) X2942
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 046h ; 0x13b4
        DB 0e8h, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 042h, 026h ; 0x13c0; e8 -> 0x1313 intra-cell
        DB 0ffh, 077h, 040h                            ; 0x13d0
        CALL    FAR PTR @Op13_49b5$qnv            ; 0x04d4 9a +st3 -> (13,0x49b5) X2942
        DB 083h, 0c4h, 010h, 0ebh, 042h, 0c4h, 05eh, 00ah ; 0x13d8
        DB 026h, 080h, 07fh, 002h, 003h, 075h, 038h, 016h, 08dh, 046h, 0f6h, 050h, 0c4h, 05eh, 00eh, 026h ; 0x13e0
        DB 0ffh, 037h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 002h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 090h ; 0x13f0
        DB 00eh, 0e8h, 0ffh, 02dh, 083h, 0c4h, 00ch, 016h, 08dh, 046h, 0f6h, 050h, 0ffh, 076h, 00ch, 0ffh ; 0x1400
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 010h, 0feh, 083h, 0c4h, 00ch, 066h ; 0x1410; e8 -> 0x122c intra-cell
        DB 083h, 07eh, 0e4h, 000h, 074h, 020h, 080h, 07eh, 0e3h, 000h, 074h, 01ah, 016h, 08dh, 046h, 0c4h ; 0x1420
        DB 050h                                        ; 0x1430
        CALL    FAR PTR @Op20_1744$qnv            ; 0x0532 9a +st3 -> (20,0x1744) X2942
        DB 083h, 0c4h, 004h, 016h, 08dh, 046h, 0f0h, 050h ; 0x1436
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x143e 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1443
FN144d:
@Op31_144d$qnv:                          ; = FN144D (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x144d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1450
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x055a 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h                                  ; 0x145e
        DB 014h, 0ffh, 076h, 012h, 066h, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh ; 0x1460
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0e7h, 0fdh, 083h ; 0x1470; e8 -> 0x1266 intra-cell
        DB 0c4h, 016h, 01fh, 05dh, 04dh, 0cbh          ; 0x1480
FN1486:
@Op31_1486$qnv:                          ; = FN1486 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x1486
        DB 033h, 0c0h                                  ; 0x1490
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0593 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 06ah, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x1497
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 09dh, 0ffh ; 0x14a0; e8 -> 0x144d intra-cell
        DB 083h, 0c4h, 010h, 01fh, 05dh, 04dh, 0cbh    ; 0x14b0

; DEBT rows:
;   0x0fdc st5 -> IMPORT#2:113 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x103d st5 -> IMPORT#2:113 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)

SEG31C  ENDS
        END
