; H00004ED.ASM - HH16.EXE ord-31 cell [0x0000,0x04ed) (1261 B of 27522; seg 31 gid 0x10f0, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 6a96dd7e46adae1b5e617bb45ffb7c27 fixups 91 span 1261 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x248, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x93 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x101 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); WORD SEGDEF at the 0x0000 start; mints 4 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   __AHSHIFT:FAR

FP      MACRO   s1,b1,b2,b3,b4,b5,b6
        DB      b1
        IFNB    <b2>
        DB      b2
        ENDIF
        IFNB    <b3>
        DB      b3
        ENDIF
        IFNB    <b4>
        DB      b4
        ENDIF
        IFNB    <b5>
        DB      b5
        ENDIF
        IFNB    <b6>
        DB      b6
        ENDIF
        ENDM
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_0e39$qnv:FAR
        EXTRN   @Op21_149a$qnv:FAR
        EXTRN   @Op22_060b$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR
        EXTRN   @Op6_0000$qnv:FAR
        EXTRN   @Op5_0000$qnv:FAR

        PUBLIC  @Op31_0000$qnv
        PUBLIC  @Op31_008b$qnv
        PUBLIC  @Op31_00c7$qnv
        PUBLIC  @Op31_0261$qnv

SEG31C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN0000:
@Op31_0000$qnv:                          ; = FN0000 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 068h, 05ch, 0e4h, 001h, 000h          ; 0x0012
        CALL    FAR PTR @Op22_060b$qnv                 ; 0x0018 9a +st3 -> (22,0x060b) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x001d
        DB 089h, 016h, 04ch, 088h, 0a3h, 04ah, 088h, 08ch, 0d8h, 0bah, 04eh, 088h, 0a3h, 094h, 088h, 089h ; 0x0020
        DB 016h, 092h, 088h, 0a3h, 098h, 088h, 089h, 016h, 096h, 088h, 016h, 08dh, 046h, 0f6h, 050h, 0ffh ; 0x0030
        DB 036h, 0d4h, 062h, 0ffh, 036h, 0d2h, 062h    ; 0x0040
        CALL    FAR PTR @Op20_0e39$qnv                 ; 0x0047 9a +st3 -> (20,0x0e39) EMITTED
        DB 083h, 0c4h, 008h, 08bh                      ; 0x004c
        DB 046h, 0fch, 02bh, 046h, 0f8h, 0c1h, 0e0h, 003h, 005h, 01fh, 000h, 0bbh, 020h, 000h, 099h, 0f7h ; 0x0050
        DB 0fbh, 0c1h, 0e0h, 002h, 066h, 098h, 08bh, 056h, 0fah, 02bh, 056h, 0f6h, 066h, 00fh, 0bfh, 0d2h ; 0x0060
        DB 066h, 00fh, 0afh, 0c2h, 066h, 089h, 046h, 0f2h, 066h, 0ffh, 076h, 0f2h, 090h, 00eh, 0e8h, 047h ; 0x0070
        DB 009h, 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0080
FN008b:
@Op31_008b$qnv:                          ; = FN008B (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x008b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0090
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0098 9a +st3 -> (1,0x41cb) X2942
        DB 0a1h, 04ah, 088h, 00bh                      ; 0x009c
        DB 006h, 04ch, 088h, 074h, 019h, 0ffh, 036h, 04ch, 088h, 0ffh, 036h, 04ah, 088h ; 0x00a0
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x00ad 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0c7h, 006h, 04ah, 088h, 000h, 000h, 000h, 000h, 090h, 00eh ; 0x00b2
        DB 0e8h, 0cfh, 008h, 01fh, 05dh, 04dh, 0cbh    ; 0x00c0
FN00c7:
@Op31_00c7$qnv:                          ; = FN00C7 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x00c7
        DB 0d8h, 0b8h, 01ah, 000h                      ; 0x00d0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00d5 9a +st3 -> (1,0x41cb) X2942
        FP @Op5_0000$qnv 09bh, 0d9h, 0eeh         ; 0x00d9 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0f6h   ; 0x00dc 05 07 -> FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh               ; 0x00e0 05 07 -> FP-HINT (054)
        DB 08bh, 05eh, 00ah, 083h, 0fbh, 003h, 00fh, 087h, 062h, 001h, 003h, 0dbh, 02eh, 0ffh  ; 0x00e2
        DB 0a7h, 059h, 002h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 010h, 066h, 0c1h, 0e0h, 003h, 066h ; 0x00f0
        DB 083h, 0c0h, 01fh, 066h, 0bbh, 020h, 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 066h, 0c1h ; 0x0100
        DB 0e0h, 002h, 0c4h, 05eh, 006h, 066h, 026h, 00fh, 0afh, 047h, 00ch, 066h, 089h, 046h, 0eeh  ; 0x0110
        FP @Op5_0000$qnv 09bh, 0dbh, 046h, 0eeh   ; 0x011f 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0f6h   ; 0x0123 05 07 -> FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh               ; 0x0127 05 07 -> FP-HINT (054)
        DB 0e9h, 022h, 001h, 0c4h, 05eh, 006h, 026h  ; 0x0129
        DB 080h, 07fh, 002h, 001h, 075h, 03fh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 040h, 000h, 074h ; 0x0130
        DB 034h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 042h, 026h, 0ffh, 077h, 040h ; 0x0140
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x014c 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 089h, 046h ; 0x0151
        DB 0eeh, 0c7h, 046h, 0f2h, 000h, 000h, 0c7h, 046h, 0f4h, 000h, 000h  ; 0x0160
        FP @Op5_0000$qnv 09bh, 0dfh, 06eh, 0eeh   ; 0x016b 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0f6h   ; 0x016f 05 07 -> FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh               ; 0x0173 05 07 -> FP-HINT (054)
        DB 0e9h, 0d6h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 008h  ; 0x0175
        DB 000h, 074h, 034h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h ; 0x0180
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x018e 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h ; 0x0193
        DB 089h, 046h, 0eeh, 0c7h, 046h, 0f2h, 000h, 000h, 0c7h, 046h, 0f4h, 000h, 000h  ; 0x01a0
        FP @Op5_0000$qnv 09bh, 0dfh, 06eh, 0eeh   ; 0x01ad 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0f6h   ; 0x01b1 05 07 -> FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh               ; 0x01b5 05 07 -> FP-HINT (054)
        DB 0e9h, 094h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h  ; 0x01b7
        DB 07fh, 008h, 000h, 00fh, 084h, 085h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 010h, 000h ; 0x01c0
        DB 07eh, 07ah, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 00ch, 000h, 07eh, 06fh, 0c4h, 05eh, 006h ; 0x01d0
        DB 066h, 026h, 08bh, 047h, 010h, 066h, 0c1h, 0e0h, 003h, 066h, 083h, 0c0h, 01fh, 066h, 0bbh, 020h ; 0x01e0
        DB 000h, 000h, 000h, 066h, 099h, 066h, 0f7h, 0fbh, 066h, 0c1h, 0e0h, 002h, 0c4h, 05eh, 006h, 066h ; 0x01f0
        DB 026h, 00fh, 0afh, 047h, 00ch, 066h, 089h, 046h, 0eeh  ; 0x0200
        FP @Op5_0000$qnv 09bh, 0dbh, 046h, 0eeh   ; 0x0209 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0dbh, 07eh, 0e4h   ; 0x020d 05 07 -> FP-HINT (054)
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h  ; 0x0211
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x021c 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 089h, 046h ; 0x0221
        DB 0eeh, 0c7h, 046h, 0f2h, 000h, 000h, 0c7h, 046h, 0f4h, 000h, 000h  ; 0x0230
        FP @Op5_0000$qnv 09bh, 0dfh, 06eh, 0eeh   ; 0x023b 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0dbh, 06eh, 0e4h   ; 0x023f 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0deh, 0f9h         ; 0x0243 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0f6h   ; 0x0246 05 07 -> FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh               ; 0x024a 05 07 -> FP-HINT (054)
        DB 0ebh, 000h                             ; 0x024c
        FP @Op5_0000$qnv 09bh, 0ddh, 046h, 0f6h   ; 0x024e 05 07 -> FP-HINT (054)
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0f3h, 000h, 02ch, 001h, 078h, 001h, 0bah  ; 0x0252
        DB 001h                                        ; 0x0260
FN0261:
@Op31_0261$qnv:                          ; = FN0261 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 040h, 000h ; 0x0261
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x026f 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 006h                 ; 0x0273
        FP @Op5_0000$qnv 09bh, 0d9h, 0eeh         ; 0x0277 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0dah   ; 0x027a 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0eeh         ; 0x027e 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0e2h   ; 0x0281 05 07 -> FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh               ; 0x0285 05 07 -> FP-HINT (054)
        DB 066h, 0c7h, 046h, 0c2h, 000h, 000h, 000h, 000h, 0b8h  ; 0x0287
        DB 001h, 000h, 0bah, 05ch, 0e4h, 003h, 016h, 04ah, 088h, 015h, 000h, 000h, 0b9h  ; 0x0290
        DB      0ffh, 0ffh                     ; 0x029d +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 0d3h                                   ; 0x029f
        DB 0e0h, 003h, 006h, 04ch, 088h, 089h, 046h, 0f8h, 089h, 056h, 0f6h, 066h, 0a1h, 04ah, 088h, 066h ; 0x02a0
        DB 089h, 046h, 0fah, 0ebh, 063h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0f2h ; 0x02b0
        DB 066h, 083h, 07eh, 0f2h, 000h, 074h, 040h, 066h, 0ffh, 046h, 0c2h, 056h, 0ffh, 076h, 0f4h, 0ffh ; 0x02c0
        DB 076h, 0f2h, 00eh, 0e8h, 0f1h, 0fdh, 083h, 0c4h, 006h  ; 0x02d0
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0eah   ; 0x02d9 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 046h, 0eah   ; 0x02dd 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0dch, 046h, 0e2h   ; 0x02e1 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0e2h   ; 0x02e5 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 046h, 0eah   ; 0x02e9 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0dch, 05eh, 0dah   ; 0x02ed 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 07eh, 0beh   ; 0x02f1 05 07 -> FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh               ; 0x02f5 05 07 -> FP-HINT (054)
        DB 08bh, 046h, 0beh, 09eh, 076h, 00ah     ; 0x02f7
        FP @Op5_0000$qnv 09bh, 0ddh, 046h, 0eah   ; 0x02fd 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0dah   ; 0x0301 05 07 -> FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh               ; 0x0305 05 07 -> FP-HINT (054)
        DB 033h, 0c0h, 0b9h                       ; 0x0307
        DB      0ffh, 0ffh                     ; 0x030a +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 083h, 046h, 0fah, 004h                 ; 0x030c
        DB 015h, 000h, 000h, 0d3h, 0e0h, 001h, 046h, 0fch, 08bh, 04eh, 0f8h, 08bh, 05eh, 0f6h, 08bh, 056h ; 0x0310
        DB 0fch, 08bh, 046h, 0fah, 03bh, 0d1h, 072h, 08dh, 075h, 004h, 03bh, 0c3h, 072h, 087h, 083h, 0feh ; 0x0320
        DB 003h, 075h, 018h, 066h, 0ffh, 076h, 0c2h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 01eh, 068h, 068h ; 0x0330
        DB 02bh                                        ; 0x0340
        CALL    FAR PTR @Op21_149a$qnv            ; 0x0342 9a +st3 -> (21,0x149a) X2942
        DB 083h, 0c4h, 00ch, 0ebh, 03ch, 066h, 08bh, 046h, 0c2h, 066h ; 0x0346
        DB 089h, 046h, 0beh                       ; 0x0350
        FP @Op5_0000$qnv 09bh, 0dbh, 046h, 0beh   ; 0x0353 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0dch, 07eh, 0e2h   ; 0x0357 05 07 -> FP-HINT (054)
        DB 083h, 0ech, 008h                       ; 0x035b
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0b4h   ; 0x035e 05 07 -> FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh               ; 0x0362 05 07 -> FP-HINT (054)
        DB 066h, 0ffh, 076h, 0c2h                 ; 0x0364
        FP @Op5_0000$qnv 09bh, 0ddh, 046h, 0e2h   ; 0x0368 05 07 -> FP-HINT (054)
        DB 083h, 0ech, 008h                       ; 0x036c
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0a8h   ; 0x036f 05 07 -> FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh               ; 0x0373 05 07 -> FP-HINT (054)
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 01eh, 068h, 07bh, 02bh  ; 0x0375
        CALL    FAR PTR @Op21_149a$qnv            ; 0x0380 9a +st3 -> (21,0x149a) X2942
        DB 083h, 0c4h, 01ch, 066h, 0c7h, 046h, 0c6h, 000h, 000h, 000h, 000h, 0e9h ; 0x0384
        DB 03eh, 001h, 066h, 08bh, 046h, 0c6h, 066h, 048h, 066h, 089h, 046h, 0beh  ; 0x0390
        FP @Op5_0000$qnv 09bh, 0dbh, 046h, 0beh   ; 0x039c 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0dch, 04eh, 0dah   ; 0x03a0 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d8h, 036h, 09fh, 02bh  ; 0x03a4 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0d2h   ; 0x03a9 05 07 -> FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh               ; 0x03ad 05 07 -> FP-HINT (054)
        DB 066h                                   ; 0x03af
        DB 08bh, 046h, 0c6h, 066h, 089h, 046h, 0beh  ; 0x03b0
        FP @Op5_0000$qnv 09bh, 0dbh, 046h, 0beh   ; 0x03b7 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0dch, 04eh, 0dah   ; 0x03bb 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d8h, 036h, 09fh, 02bh  ; 0x03bf 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0cah   ; 0x03c4 05 07 -> FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh               ; 0x03c8 05 07 -> FP-HINT (054)
        DB 066h, 0c7h, 046h, 0c2h, 000h, 000h     ; 0x03ca
        DB 000h, 000h, 066h, 0a1h, 04ah, 088h, 066h, 089h, 046h, 0fah, 0e9h, 094h, 000h, 0c4h, 05eh, 0fah ; 0x03d0
        DB 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 074h, 071h, 056h ; 0x03e0
        DB 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 00eh, 0e8h, 0cdh, 0fch, 083h, 0c4h, 006h  ; 0x03f0
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0eah   ; 0x03fd 05 07 -> FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh               ; 0x0401 05 07 -> FP-HINT (054)
        DB 066h, 083h, 07eh, 0c6h, 000h, 075h, 01fh  ; 0x0403
        FP @Op5_0000$qnv 09bh, 0ddh, 046h, 0eah   ; 0x040a 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0eeh         ; 0x040e 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0deh, 0d9h         ; 0x0411 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 07eh, 0beh   ; 0x0414 05 07 -> FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh               ; 0x0418 05 07 -> FP-HINT (054)
        DB 08bh, 046h, 0beh, 09eh, 075h, 005h     ; 0x041a
        DB 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 0ebh, 02fh  ; 0x0420
        FP @Op5_0000$qnv 09bh, 0ddh, 046h, 0eah   ; 0x0429 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0dch, 05eh, 0d2h   ; 0x042d 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 07eh, 0beh   ; 0x0431 05 07 -> FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh               ; 0x0435 05 07 -> FP-HINT (054)
        DB 08bh, 046h, 0beh, 09eh, 076h, 019h     ; 0x0437
        FP @Op5_0000$qnv 09bh, 0ddh, 046h, 0eah   ; 0x043d 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0dch, 05eh, 0cah   ; 0x0441 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 07eh, 0beh   ; 0x0445 05 07 -> FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh               ; 0x0449 05 07 -> FP-HINT (054)
        DB 08bh, 046h, 0beh, 09eh, 077h           ; 0x044b
        DB 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 00ah, 0c0h, 074h, 004h, 066h, 0ffh, 046h, 0c2h ; 0x0450
        DB 033h, 0c0h, 0b9h                       ; 0x0460
        DB      0ffh, 0ffh                     ; 0x0463 +st5 -> KERNEL.113 __AHSHIFT (XSegRevert-113: was DW SEG __AHSHIFT; ff ff placeholder + st5_sites.json loc5 row)
        DB 083h, 046h, 0fah, 004h, 015h, 000h, 000h, 0d3h, 0e0h, 001h, 046h  ; 0x0465
        DB 0fch, 08bh, 04eh, 0f8h, 08bh, 05eh, 0f6h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 03bh, 0d1h, 00fh ; 0x0470
        DB 082h, 05ah, 0ffh, 075h, 006h, 03bh, 0c3h, 00fh, 082h, 052h, 0ffh, 066h, 083h, 07eh, 0c6h, 000h ; 0x0480
        DB 075h, 012h, 066h, 0ffh, 076h, 0c2h, 01eh, 068h, 0a3h, 02bh ; 0x0490
        CALL    FAR PTR @Op21_149a$qnv            ; 0x049b 9a +st3 -> (21,0x149a) X2942
        DB 083h                                        ; 0x049f
        DB 0c4h, 008h, 0ebh, 028h, 066h, 0ffh, 076h, 0c2h  ; 0x04a0
        FP @Op5_0000$qnv 09bh, 0ddh, 046h, 0cah   ; 0x04a8 05 07 -> FP-HINT (054)
        DB 083h, 0ech, 008h                       ; 0x04ac
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0b0h   ; 0x04af 05 07 -> FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 046h, 0d2h   ; 0x04b3 05 07 -> FP-HINT (054)
        DB 083h, 0ech, 008h                       ; 0x04b7
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0a8h   ; 0x04ba 05 07 -> FP-HINT (054)
        DB 01eh, 068h                             ; 0x04be
        DB 0bfh, 02bh                             ; 0x04c0
        FP @Op6_0000$qnv 090h, 09bh               ; 0x04c2 05 07 -> FP-HINT (054)
        CALL    FAR PTR @Op21_149a$qnv            ; 0x04c5 9a +st3 -> (21,0x149a) X2942
        DB 083h, 0c4h, 018h, 066h, 0ffh, 046h, 0c6h    ; 0x04c9
        DB 066h, 083h, 07eh, 0c6h, 00ah, 00fh, 08eh, 0b9h, 0feh, 01eh, 068h, 0d7h, 02bh ; 0x04d0
        CALL    FAR PTR @Op21_149a$qnv            ; 0x04de 9a +st3 -> (21,0x149a) X2942
        DB 083h, 0c4h, 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x04e2

; DEBT rows:
;   0x03c8 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x03c4 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x03bf st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x03bb st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x03b7 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x03ad st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x03a9 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x03a4 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x03a0 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x039c st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0373 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x036f st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0368 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0362 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x035e st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0357 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0353 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x030a st5 -> IMPORT#2:113 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0305 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0301 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x02fd st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x02f5 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x02f1 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x02ed st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x02e9 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x02e5 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x02e1 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x02dd st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x02d9 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x029d st5 -> IMPORT#2:113 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0285 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0281 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x027e st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x027a st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0277 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x024e st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x024a st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0246 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0243 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x023f st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x023b st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x020d st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0209 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x01b5 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x01b1 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x01ad st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0173 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x016f st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x016b st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0127 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0123 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x011f st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x00e0 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x00dc st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x00d9 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x04c2 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x04ba st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x04b3 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x04af st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x04a8 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0463 st5 -> IMPORT#2:113 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0449 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0445 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0441 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x043d st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0435 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0431 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x042d st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0429 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0418 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0414 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0411 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x040e st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x040a st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0401 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x03fd st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)

SEG31C  ENDS
        END
