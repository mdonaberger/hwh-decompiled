; H89D6B82.ASM - HH16.EXE ord-31 cell [0x689d,0x6b82) (741 B of 27522; seg 31 gid 0x10f0, relay band; the H-side chain, correspondence by chain index).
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
; zone md5 825edec5524a4856260c892f789efed6 fixups 21 span 741 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x248, (11,*) x37, (13,*) x44, (17,*) x1, (18,*) x5, (19,*) x9, (20,*) x18, (21,*) x14, (22,*) x11, (23,*) x1, (25,*) x6, (27,*) x1, (29,*) x4, (3,*) x1, (30,*) x5, (35,*) x4, (36,*) x7, (37,*) x35, (38,*) x19, (4,*) x4, (40,*) x6, (5,*) x6, (7,*) x2, (8,*) x13 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op31_* set (x112)); IMP:x93 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x101 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG31C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB3A pad was - between the SEG30C chain's last cell (H000061E) and the SEG32C chain's first cell (H00006BE); ticket 001-exe-w10bc, the S43PB3A retirement - SEG31C was its only coverage since the W-7 PB3 split; DEF ordinal 31 by first appearance); BYTE SEGDEF at the 0x689d start; mints 10 (the relay mint law: every walked fn start of this side; the EXT43 @Op31_* scaffolds RETIRE - real providers land).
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

        PUBLIC  @Op31_689d$qnv
        PUBLIC  @Op31_6b6f$qnv
        PUBLIC  @Op31_68c7$qnv
        PUBLIC  @Op31_68e6$qnv
        PUBLIC  @Op31_6952$qnv
        PUBLIC  @Op31_69e1$qnv
        PUBLIC  @Op31_6a9e$qnv
        PUBLIC  @Op31_6ac2$qnv
        PUBLIC  @Op31_6ae9$qnv
        PUBLIC  @Op31_6b0e$qnv
        PUBLIC  @Op31_6b4e$qnv

SEG31C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG31C

FN689d:
@Op31_689d$qnv:                          ; = FN689D (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x689d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x68a0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000d 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 001h                                  ; 0x68ae
        DB 0c4h, 01eh, 0a2h, 088h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h, 00eh, 0e8h, 017h, 0fch ; 0x68b0
        DB 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh    ; 0x68c0
FN68c7:
@Op31_68c7$qnv:                          ; = FN68C7 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x68c7
        DB 0d8h, 033h, 0c0h                            ; 0x68d0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0037 9a +st3 -> (1,0x41cb) X2942
        DB 00eh, 0e8h, 0cah, 0fah, 0c7h, 006h, 066h, 02bh ; 0x68d8
        DB 000h, 000h, 01fh, 05dh, 04dh, 0cbh          ; 0x68e0
FN68e6:
@Op31_68e6$qnv:                          ; = FN68E6 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x68e6
        DB 0b8h, 00eh, 000h                            ; 0x68f0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0057 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 036h, 014h, 063h, 0ffh, 036h, 012h, 063h ; 0x68f8
        DB 016h, 08dh, 046h, 0f8h, 050h                ; 0x6900
        CALL    FAR PTR @Op19_0000$qnv                 ; 0x6905 9a +st3 -> (19,0x0000) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h          ; 0x690a
        DB 0f0h, 050h, 0ffh, 036h, 0d4h, 062h, 0ffh, 036h, 0d2h, 062h ; 0x6910
        CALL    FAR PTR @Op20_0e39$qnv                 ; 0x691a 9a +st3 -> (20,0x0e39) EMITTED
        DB 083h                                        ; 0x691f
        DB 0c4h, 008h, 01eh, 068h, 060h, 02bh, 016h, 08dh, 046h, 0f0h, 050h ; 0x6920
        CALL    FAR PTR @Op20_1a01$qnv                 ; 0x692b 9a +st3 -> (20,0x1a01) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0f8h, 050h ; 0x6930
        CALL    FAR PTR @Op19_003a$qnv                 ; 0x6938 9a +st3 -> (19,0x003a) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x693d
        DB 066h, 06ah, 000h                            ; 0x6940
        CALL    FAR PTR @Op5_0c15$qnv                  ; 0x6943 9a +st3 -> (5,0x0c15) EMITTED
        DB 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x6948
        DB 04dh, 0cbh                                  ; 0x6950
FN6952:
@Op31_6952$qnv:                          ; = FN6952 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x6952
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00c3 9a +st3 -> (1,0x41cb) X2942
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 037h, 00eh, 0e8h, 0a1h, 0c0h, 083h, 0c4h ; 0x6964
        DB 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 05ch, 08ch, 0d8h ; 0x6970
        DB 039h, 046h, 008h, 075h, 00ch, 081h, 07eh, 006h, 0c5h, 088h, 075h, 005h, 0b8h, 001h, 000h, 0ebh ; 0x6980
        DB 002h, 033h, 0c0h, 066h, 098h, 066h, 089h, 046h, 0f6h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h ; 0x6990
        DB 05eh, 006h, 066h, 026h, 0ffh, 077h, 002h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0a1h ; 0x69a0
        DB 0d4h, 083h, 0c4h, 00ch, 066h, 06ah, 000h, 066h, 0ffh, 076h, 0f6h, 06ah, 000h, 0ffh, 036h, 014h ; 0x69b0
        DB 063h, 0ffh, 036h, 012h, 063h, 0c4h, 05eh, 006h, 066h, 026h, 0ffh, 077h, 002h, 0ffh, 076h, 0fch ; 0x69c0
        DB 0ffh, 076h, 0fah, 00eh, 0e8h, 025h, 0ach, 083h, 0c4h, 016h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x69d0
        DB 0cbh                                        ; 0x69e0
FN69e1:
@Op31_69e1$qnv:                          ; = FN69E1 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x69e1
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0152 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 08bh, 076h, 006h, 0f7h, 0c6h, 001h, 000h, 075h, 009h, 083h, 03eh, 066h ; 0x69f3
        DB 02bh, 014h, 00fh, 08dh, 084h, 000h, 0f7h, 0c6h, 001h, 000h, 074h, 010h, 0c7h, 006h, 066h, 02bh ; 0x6a00
        DB 000h, 000h, 00eh, 0e8h, 0d0h, 0feh, 00eh, 0e8h, 06fh, 0fch, 0ebh, 004h, 00eh, 0e8h, 07dh, 0feh ; 0x6a10; e8 -> 0x68e6 intra-cell; e8 -> 0x689d intra-cell
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x6a20 9a +st3 -> (29,0x0cc1) EMITTED
        DB 0f7h, 0c6h, 002h, 000h, 074h, 054h, 0a1h, 066h, 02bh, 0ffh, 006h ; 0x6a25
        DB 066h, 02bh, 06bh, 0c0h, 006h, 005h, 0c5h, 088h, 08ch, 05eh, 0f4h, 089h, 046h, 0f2h, 0c4h, 05eh ; 0x6a30
        DB 0f2h, 08bh, 046h, 008h, 026h, 089h, 007h, 0c4h, 05eh, 0f2h, 08bh, 046h, 00ah, 026h, 089h, 047h ; 0x6a40
        DB 004h, 0c4h, 05eh, 0f2h, 08bh, 046h, 00ch, 026h, 089h, 047h, 002h, 016h, 08dh, 046h, 0f6h, 050h ; 0x6a50
        DB 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 00eh, 0e8h, 0e8h, 0feh, 083h, 0c4h, 008h ; 0x6a60; e8 -> 0x6952 intra-cell
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x6a6d 9a +st3 -> (29,0x0cc1) EMITTED
        DB 016h, 08dh, 046h, 0f6h, 050h                ; 0x6a72
        CALL    FAR PTR @Op5_0c15$qnv                  ; 0x6a77 9a +st3 -> (5,0x0c15) EMITTED
        DB 083h, 0c4h, 004h, 00eh                      ; 0x6a7c
        DB 0e8h, 0efh, 0fdh                            ; 0x6a80
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x6a83 9a +st3 -> (29,0x0cc1) EMITTED
        DB 0ebh, 00ch, 01eh, 068h, 0c4h, 031h          ; 0x6a88
        CALL    FAR PTR @Op11_1ac5$qnv            ; 0x01f2 9a +st3 -> (11,0x1ac5) X2942
        DB 083h, 0c4h, 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x6a93
FN6a9e:
@Op31_6a9e$qnv:                          ; = FN6A9E (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x6a9e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x6aa0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x020e 9a +st3 -> (1,0x41cb) X2942
        DB 06ah                                        ; 0x6aaf
        DB 000h, 06ah, 000h, 06ah, 000h, 06ah, 001h, 00eh, 0e8h, 026h, 0ffh, 083h, 0c4h, 008h, 01fh, 05dh ; 0x6ab0; e8 -> 0x69e1 intra-cell
        DB 04dh, 0cbh                                  ; 0x6ac0
FN6ac2:
@Op31_6ac2$qnv:                          ; = FN6AC2 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x6ac2
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0232 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 06ah, 002h, 00eh, 0e8h ; 0x6ad3; e8 -> 0x69e1 intra-cell
        DB 0ffh, 0feh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x6ae0
FN6ae9:
@Op31_6ae9$qnv:                          ; = FN6AE9 (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x6ae9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x6af0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0259 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h, 06ah, 000h, 0ffh, 076h          ; 0x6afa
        DB 006h, 06ah, 003h, 00eh, 0e8h, 0dah, 0feh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x6b00; e8 -> 0x69e1 intra-cell
FN6b0e:
@Op31_6b0e$qnv:                          ; = FN6B0E (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x6b0e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x6b10
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x027f 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 00eh, 0e8h, 0c1h, 0fdh, 033h, 0f6h, 0ebh, 017h, 016h, 08dh, 046h, 0f6h, 050h, 08bh, 0c6h ; 0x6b20; e8 -> 0x68e6 intra-cell
        DB 06bh, 0c0h, 006h, 005h, 0c5h, 088h, 01eh, 050h, 00eh, 0e8h, 016h, 0feh, 083h, 0c4h, 008h, 046h ; 0x6b30; e8 -> 0x6952 intra-cell
        DB 03bh, 036h, 066h, 02bh, 07ch, 0e3h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x6b40
FN6b4e:
@Op31_6b4e$qnv:                          ; = FN6B4E (the SEG31C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x6b4e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x6b50
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02be 9a +st3 -> (1,0x41cb) X2942
        DB 00eh                                        ; 0x6b5f
        DB 0e8h, 026h, 0fbh, 00eh, 0e8h, 0a7h, 0ffh, 00eh, 0e8h, 007h, 0fdh, 01fh, 05dh, 04dh, 0cbh  ; 0x6b60
@Op31_6b6f$qnv:                         ; = the X2942 provider mint (seg 31 offset 0x6b6f)
        DB 004h                                   ; 0x6b6f
        DB 000h, 010h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 045h, 064h, 054h, 065h, 078h, 074h, 020h ; 0x6b70
        DB 02ah, 000h                                  ; 0x6b80

; DEBT rows:
;   0x6b75 st3 -> (13,0x6aad) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)

SEG31C  ENDS
        END
