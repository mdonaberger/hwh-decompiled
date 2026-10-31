; U7F66A92.ASM - UNLOCK.EXE ord-31 cell [0x67f6,0x6a92) (668 B of 27282; seg 31 gid 0x10f0, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 7f0880a4d30e9e434680b28aaec34095 fixups 19 span 668 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x245, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x80 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x88 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); WORD SEGDEF at the 0x67f6 start; mints 8 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_1ac5$qnv:FAR
        EXTRN   @Op19_0000$qnv:FAR
        EXTRN   @Op19_003a$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_0e39$qnv:FAR
        EXTRN   @Op20_1a01$qnv:FAR
        EXTRN   @Op29_0cc1$qnv:FAR
        EXTRN   @Op5_0c15$qnv:FAR

        PUBLIC  @Op31_67f6$qnv
        PUBLIC  @Op31_6a7f$qnv
        PUBLIC  @Op31_6862$qnv
        PUBLIC  @Op31_68f1$qnv
        PUBLIC  @Op31_69ae$qnv
        PUBLIC  @Op31_69d2$qnv
        PUBLIC  @Op31_69f9$qnv
        PUBLIC  @Op31_6a1e$qnv
        PUBLIC  @Op31_6a5e$qnv

SEG31C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN67f6:
@Op31_67f6$qnv:                          ; = FN67F6 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x67f6
        DB 0b8h, 00eh, 000h                            ; 0x6800
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 036h, 0fch, 059h, 0ffh, 036h, 0fah, 059h ; 0x6808
        DB 016h, 08dh, 046h, 0f8h, 050h                ; 0x6810
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x6815 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h          ; 0x681a
        DB 0f0h, 050h, 0ffh, 036h, 0bch, 059h, 0ffh, 036h, 0bah, 059h ; 0x6820
        CALL    FAR PTR @Op20_0e39$qnv                 ; 0x682a 9a +st3 -> (20,0x0e39) EMITTED
        DB 083h                                        ; 0x682f
        DB 0c4h, 008h, 01eh, 068h, 04ch, 024h, 016h, 08dh, 046h, 0f0h, 050h ; 0x6830
        CALL    FAR PTR @Op20_1a01$qnv                 ; 0x683b 9a +st3 -> (20,0x1a01) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0f8h, 050h ; 0x6840
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x6848 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x684d
        DB 066h, 06ah, 000h                            ; 0x6850
        CALL    FAR PTR @Op5_0c15$qnv                  ; 0x6853 9a +st3 -> (5,0x0c15) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x6858
        DB 04dh, 0cbh                                  ; 0x6860
FN6862:
@Op31_6862$qnv:                          ; = FN6862 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x6862
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x007a 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 037h, 00eh, 0e8h, 016h, 0c1h, 083h, 0c4h ; 0x6874
        DB 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 05ch, 08ch, 0d8h ; 0x6880
        DB 039h, 046h, 008h, 075h, 00ch, 081h, 07eh, 006h, 0adh, 07fh, 075h, 005h, 0b8h, 001h, 000h, 0ebh ; 0x6890
        DB 002h, 033h, 0c0h, 066h, 098h, 066h, 089h, 046h, 0f6h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h ; 0x68a0
        DB 05eh, 006h, 066h, 026h, 0ffh, 077h, 002h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0a1h ; 0x68b0
        DB 0d4h, 083h, 0c4h, 00ch, 066h, 06ah, 000h, 066h, 0ffh, 076h, 0f6h, 06ah, 000h, 0ffh, 036h, 0fch ; 0x68c0
        DB 059h, 0ffh, 036h, 0fah, 059h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 002h, 0ffh, 076h, 0fch ; 0x68d0
        DB 0ffh, 076h, 0fah, 00eh, 0e8h, 0d1h, 0ach, 083h, 0c4h, 016h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x68e0
        DB 0cbh                                        ; 0x68f0
FN68f1:
@Op31_68f1$qnv:                          ; = FN68F1 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x68f1
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0109 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 006h, 0f7h, 0c6h, 001h, 000h, 075h, 009h, 083h, 03eh, 052h ; 0x6903
        DB 024h, 014h, 00fh, 08dh, 084h, 000h, 0f7h, 0c6h, 001h, 000h, 074h, 010h, 0c7h, 006h, 052h, 024h ; 0x6910
        DB 000h, 000h, 00eh, 0e8h, 0d0h, 0feh, 00eh, 0e8h, 06fh, 0fch, 0ebh, 004h, 00eh, 0e8h, 07dh, 0feh ; 0x6920; e8 -> 0x67f6 intra-cell
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x6930 9a +st3 -> (29,0x0cc1) EMITTED
        DB 0f7h, 0c6h, 002h, 000h, 074h, 054h, 0a1h, 052h, 024h, 0ffh, 006h ; 0x6935
        DB 052h, 024h, 06bh, 0c0h, 006h, 005h, 0adh, 07fh, 08ch, 05eh, 0f4h, 089h, 046h, 0f2h, 0c4h, 05eh ; 0x6940
        DB 0f2h, 08bh, 046h, 008h, 026h, 089h, 007h, 0c4h, 05eh, 0f2h, 08bh, 046h, 00ah, 026h, 089h, 047h ; 0x6950
        DB 004h, 0c4h, 05eh, 0f2h, 08bh, 046h, 00ch, 026h, 089h, 047h, 002h, 016h, 08dh, 046h, 0f6h, 050h ; 0x6960
        DB 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 00eh, 0e8h, 0e8h, 0feh, 083h, 0c4h, 008h ; 0x6970; e8 -> 0x6862 intra-cell
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x697d 9a +st3 -> (29,0x0cc1) EMITTED
        DB 016h, 08dh, 046h, 0f6h, 050h                ; 0x6982
        CALL    FAR PTR @Op5_0c15$qnv                  ; 0x6987 9a +st3 -> (5,0x0c15) EMITTED
        DB 083h, 0c4h, 004h, 00eh                      ; 0x698c
        DB 0e8h, 0efh, 0fdh                            ; 0x6990
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x6993 9a +st3 -> (29,0x0cc1) EMITTED
        DB 0ebh, 00ch, 01eh, 068h, 0b0h, 02ah          ; 0x6998
        CALL    FAR PTR @Op11_1ac5$qnv            ; 0x01a9 9a +st3 -> (11,0x1ac5) X2942
        DB 083h, 0c4h, 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x69a3
FN69ae:
@Op31_69ae$qnv:                          ; = FN69AE (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x69ae
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x69b0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01c5 9a +st3 -> (1,0x41cb) X2942
        DB 06ah                                        ; 0x69bf
        DB 000h, 06ah, 000h, 06ah, 000h, 06ah, 001h, 00eh, 0e8h, 026h, 0ffh, 083h, 0c4h, 008h, 01fh, 05dh ; 0x69c0; e8 -> 0x68f1 intra-cell
        DB 04dh, 0cbh                                  ; 0x69d0
FN69d2:
@Op31_69d2$qnv:                          ; = FN69D2 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x69d2
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01e9 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 06ah, 002h, 00eh, 0e8h ; 0x69e3; e8 -> 0x68f1 intra-cell
        DB 0ffh, 0feh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x69f0
FN69f9:
@Op31_69f9$qnv:                          ; = FN69F9 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x69f9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x6a00
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0210 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h, 06ah, 000h, 0ffh, 076h          ; 0x6a0a
        DB 006h, 06ah, 003h, 00eh, 0e8h, 0dah, 0feh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x6a10; e8 -> 0x68f1 intra-cell
FN6a1e:
@Op31_6a1e$qnv:                          ; = FN6A1E (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x6a1e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x6a20
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0236 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 00eh, 0e8h, 0c1h, 0fdh, 033h, 0f6h, 0ebh, 017h, 016h, 08dh, 046h, 0f6h, 050h, 08bh, 0c6h ; 0x6a30; e8 -> 0x67f6 intra-cell
        DB 06bh, 0c0h, 006h, 005h, 0adh, 07fh, 01eh, 050h, 00eh, 0e8h, 016h, 0feh, 083h, 0c4h, 008h, 046h ; 0x6a40; e8 -> 0x6862 intra-cell
        DB 03bh, 036h, 052h, 024h, 07ch, 0e3h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x6a50
FN6a5e:
@Op31_6a5e$qnv:                          ; = FN6A5E (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x6a5e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x6a60
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0275 9a +st3 -> (1,0x41cb) X2942
        DB 00eh                                        ; 0x6a6f
        DB 0e8h, 026h, 0fbh, 00eh, 0e8h, 0a7h, 0ffh, 00eh, 0e8h, 007h, 0fdh, 01fh, 05dh, 04dh, 0cbh  ; 0x6a70
@Op31_6a7f$qnv:                         ; = the X2942 provider mint (seg 31 offset 0x6a7f)
        DB 004h                                   ; 0x6a7f
        DB 000h, 010h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 045h, 064h, 054h, 065h, 078h, 074h, 020h ; 0x6a80
        DB 02ah, 000h                                  ; 0x6a90

; DEBT rows:
;   0x6a85 st3 -> (13,0x6aad) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)

SEG31C  ENDS
        END
