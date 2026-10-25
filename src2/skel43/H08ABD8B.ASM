; H08ABD8B.ASM - HH16.EXE ord-23 cell [0x08ab,0x0d8b) (1248 B of 4315; seg 23 gid 0x10b0, relay band; the H-side chain, correspondence by chain index).
; ; RELAY-SIZE TWIN (re-measured this round, the exe_twin.py law + the
;         relay_scope.py exact alignment): len HH16 4,315 / UNLOCK 4,307
;         (delta +8); fn counts 45/45 EQUAL, span tables PER BINARY
;         (correspondence by chain index); fixup tables 150/150 records;
;         the size difference is a per-ord shift staircase of 2 localized
;         step events +9@0x0afc -1@0x0da8; masked non-fixup twin delta
;         1332 B in [[19, 21], [100, 102], [291, 293], [332, 334], [360,
;         362], [380, 382], [394, 400], [472, 478], [493, 495], [512,
;         514], [529, 531], [545, 558], [597, 602], [614, 620], [661,
;         674], [689, 691], [736, 738], [753, 755], [861, 863], [906,
;         908], [930, 936], [1075, 1077], [1115, 1117], [1149, 1151],
;         [1185, 1187], [1216, 1218], [1609, 1615], [1818, 1820], [1830,
;         1832], [1860, 1869], [1900, 1915], [1925, 1927], [1942, 1944],
;         [1952, 1954], [1967, 1969], [1993, 2008], [2056, 2057], [2082,
;         2097], [2178, 2197], [2267, 2280], [2407, 2422], [2438, 2440],
;         [2453, 2462], [2606, 2608], [2619, 2625], [2687, 2707], [2760,
;         3233], [3296, 3331], [3344, 3362], [3370, 4307]] clusters.
; H bodies from HH16 bytes, U bodies from UNLOCK bytes (per-side cells, DB-verbatim from each binary's own iso window; EMITTED cross-segment rows carry that side's targets - the EXT43 union covers H u U).
; Segment census: fns 45/45 EQUAL count, span tables per binary (H fn 3,620 B + runs 695; U fn 3,545 B + runs 762; checksum-true both); fixups 150 H / 150 U; by-stype H st3 150; U st3 150. THE RELAY LAW (readout 003-relay-scope): same function set re-laid-out per binary; per-side cells + the per-binary length-equality gate.
; zone md5 57086c1ea3f980a92779124594daf52f fixups 49 span 1248 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x52, (10,*) x2, (11,*) x6, (17,*) x13, (18,*) x7, (19,*) x2, (20,*) x3, (21,*) x6, (22,*) x2, (25,*) x2, (29,*) x33, (30,*) x2, (31,*) x5, (35,*) x2, (37,*) x3, (4,*) x4, (5,*) x3, (IMP,*) x2 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op23_* set (x17)); IMP:x2 -> @OpIMP umbrellas (IMPORT#2 band, 1 modref, landed, no IMPORT.LIB rows); ; 1 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG23C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB2F pad was - between the SEG22C cells and the SEG24C cells; ticket 001-exe-w10a, the S43PB2F retirement - SEG23C was its only coverage since the W-9 tail shrink; DEF ordinal 23 by first appearance); BYTE SEGDEF at the 0x08ab start; mints 10 (the relay mint law: every walked fn start of this side; the EXT43 @Op23_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op17_0000$qnv:FAR
        EXTRN   @Op17_0035$qnv:FAR
        EXTRN   @Op17_01d5$qnv:FAR
        EXTRN   @Op17_0f2d$qnv:FAR
        EXTRN   @Op17_15c9$qnv:FAR
        EXTRN   @Op18_0799$qnv:FAR
        EXTRN   @Op1_153a$qnv:FAR
        EXTRN   @Op1_156c$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_0e38$qnv:FAR
        EXTRN   @Op25_0afc$qnv:FAR
        EXTRN   @Op25_0fbb$qnv:FAR
        EXTRN   @Op29_0107$qnv:FAR
        EXTRN   @Op29_0cc1$qnv:FAR
        EXTRN   @Op30_0715$qnv:FAR
        EXTRN   @Op31_3748$qnv:FAR
        EXTRN   @Op31_68c7$qnv:FAR
        EXTRN   @Op35_0af2$qnv:FAR
        EXTRN   @Op4_0e30$qnv:FAR
        EXTRN   @Op4_1bf0$qnv:FAR
        EXTRN   @Op5_217f$qnv:FAR

        PUBLIC  @Op23_08ab$qnv
        PUBLIC  @Op23_0abe$qnv
        PUBLIC  @Op23_0b00$qnv
        PUBLIC  @Op23_0b5c$qnv
        PUBLIC  @Op23_0bc6$qnv
        PUBLIC  @Op23_0c15$qnv
        PUBLIC  @Op23_0c3b$qnv
        PUBLIC  @Op23_0c99$qnv
        PUBLIC  @Op23_0d1a$qnv
        PUBLIC  @Op23_0d3d$qnv

SEG23C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG23C

FN08ab:
@Op23_08ab$qnv:                          ; = FN08AB (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x08ab
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00eh, 000h ; 0x08b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x08b8 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh                            ; 0x08bd
        DB 006h, 000h, 074h, 009h, 0c4h, 05eh, 006h, 026h, 080h, 03fh, 000h, 075h, 00bh, 033h, 0d2h, 033h ; 0x08c0
        DB 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 066h, 083h, 03eh, 03ch, 019h, 000h, 074h, 02eh ; 0x08d0
        DB 0ffh, 036h, 03eh, 019h, 0ffh, 036h, 03ch, 019h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x08e0
        CALL    FAR PTR @Op1_153a$qnv                  ; 0x08ee 9a +st3 -> (1,0x153a) EMITTED
        DB 083h, 0c4h, 008h, 00bh, 0c0h, 075h, 014h, 080h, 07eh, 00ah, 000h, 074h, 007h ; 0x08f3
        DB 0c7h, 046h, 0f6h, 002h, 000h, 0ebh, 005h, 0c7h, 046h, 0f6h, 001h, 000h, 0ebh, 005h, 0c7h, 046h ; 0x0900
        DB 0f6h, 003h, 000h, 066h, 0c7h, 046h, 0f8h, 000h, 000h, 000h, 000h, 0c7h, 046h, 0fch, 0ffh, 0ffh ; 0x0910
        DB 083h, 07eh, 0f6h, 002h, 075h, 025h          ; 0x0920
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0926 9a +st3 -> (29,0x0cc1) EMITTED
        DB 06ah, 000h, 00eh, 0e8h, 084h                ; 0x092b; e8 -> 0x07b5 cross-cell
        DB 0feh, 083h, 0c4h, 002h                      ; 0x0930
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0934 9a +st3 -> (29,0x0cc1) EMITTED
        DB 00eh, 0e8h, 0d1h, 0feh                      ; 0x0939; e8 -> 0x080e cross-cell
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x093d 9a +st3 -> (29,0x0cc1) EMITTED
        DB 00eh, 0e8h, 0c1h, 0fdh                      ; 0x0942; e8 -> 0x0707 cross-cell
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0946 9a +st3 -> (29,0x0cc1) EMITTED
        DB 083h, 07eh, 0f6h, 001h, 075h                ; 0x094b
        DB 05ch                                        ; 0x0950
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0951 9a +st3 -> (29,0x0cc1) EMITTED
        DB 06ah, 000h, 00eh, 0e8h, 059h, 0feh, 083h, 0c4h, 002h ; 0x0956; e8 -> 0x07b5 cross-cell
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x095f 9a +st3 -> (29,0x0cc1) EMITTED
        DB 066h, 083h, 03eh, 03ch, 019h, 000h, 074h, 013h, 0a1h, 03ch, 019h, 005h ; 0x0964
        DB 022h, 000h, 0ffh, 036h, 03eh, 019h, 050h    ; 0x0970
        CALL    FAR PTR @Op17_0035$qnv                 ; 0x0977 9a +st3 -> (17,0x0035) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x097c
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x097f 9a +st3 -> (29,0x0cc1) EMITTED
        DB 066h, 0a1h, 03ch, 019h, 066h, 089h, 046h, 0f8h ; 0x0984
        CALL    FAR PTR @Op4_0e30$qnv                  ; 0x098c 9a +st3 -> (4,0x0e30) EMITTED
        DB 089h, 046h, 0fch, 0a1h, 03ch, 019h, 005h, 022h, 000h, 0ffh, 036h, 03eh, 019h, 050h ; 0x0991
        CALL    FAR PTR @Op17_0000$qnv                 ; 0x099f 9a +st3 -> (17,0x0000) EMITTED
        DB 083h, 0c4h, 004h, 088h, 046h, 0f5h, 0e9h, 0b5h, 000h, 00eh, 0e8h, 07fh ; 0x09a4; e8 -> 0x0730 cross-cell
        DB 0fdh                                        ; 0x09b0
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x09b1 9a +st3 -> (29,0x0cc1) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 024h, 0fch ; 0x09b6; e8 -> 0x05e4 cross-cell
        DB 083h, 0c4h, 004h, 089h, 056h, 0fah, 089h, 046h, 0f8h, 066h, 083h, 07eh, 0f8h, 000h, 074h, 005h ; 0x09c0
        DB 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0f5h, 080h, 07eh, 0f5h, 000h, 074h, 025h ; 0x09d0
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 031h, 0f6h, 083h, 0c4h, 004h, 089h, 046h, 0fch ; 0x09e0; e8 -> 0x001b cross-cell
        DB 083h, 07eh, 0fch, 0ffh, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h, 046h, 0f5h ; 0x09f0
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0a00 9a +st3 -> (29,0x0cc1) EMITTED
        DB 080h, 07eh, 0f5h, 000h, 074h, 015h, 08bh, 046h, 0f8h, 005h, 022h ; 0x0a05
        DB 000h, 0ffh, 076h, 0fah, 050h                ; 0x0a10
        CALL    FAR PTR @Op17_0000$qnv                 ; 0x0a15 9a +st3 -> (17,0x0000) EMITTED
        DB 083h, 0c4h, 004h, 088h, 046h, 0f5h          ; 0x0a1a
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0a20 9a +st3 -> (29,0x0cc1) EMITTED
        DB 080h, 07eh, 0f5h, 000h, 074h, 01fh, 066h, 083h, 03eh, 03ch, 019h ; 0x0a25
        DB 000h, 074h, 015h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 0ffh, 036h, 03eh, 019h, 0ffh, 036h, 03ch ; 0x0a30
        DB 019h, 00eh, 0e8h, 013h, 0fdh, 083h, 0c4h, 008h, 0ebh, 018h, 016h, 08dh, 046h, 0fch, 050h, 00eh ; 0x0a40; e8 -> 0x0758 cross-cell
        DB 0e8h, 025h, 0f6h, 083h, 0c4h, 004h, 016h, 08dh, 046h, 0f8h, 050h, 00eh, 0e8h, 06dh, 0fch, 083h ; 0x0a50; e8 -> 0x0078 cross-cell; e8 -> 0x06cc cross-cell
        DB 0c4h, 004h                                  ; 0x0a60
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0a62 9a +st3 -> (29,0x0cc1) EMITTED
        DB 080h, 07eh, 0f5h, 000h, 074h, 03ch, 080h, 07eh, 00ch ; 0x0a67
        DB 000h, 074h, 022h, 066h, 0c7h, 046h, 0f0h, 0ffh, 0ffh, 0ffh, 0ffh, 08bh, 046h, 0f6h, 0a3h, 040h ; 0x0a70
        DB 019h, 08bh, 046h, 0f8h, 0a3h, 042h, 019h, 08bh, 046h, 0fah, 0a3h, 044h, 019h, 08bh, 046h, 0fch ; 0x0a80
        DB 0a3h, 046h, 019h, 0ebh, 012h, 016h, 08dh, 046h, 0f6h, 050h, 00eh, 0e8h, 0a4h, 0fdh, 083h, 0c4h ; 0x0a90; e8 -> 0x0842 cross-cell
        DB 004h, 089h, 056h, 0f2h, 089h, 046h, 0f0h, 0ebh, 008h, 066h, 0c7h, 046h, 0f0h, 000h, 000h, 000h ; 0x0aa0
        DB 000h, 08bh, 056h, 0f2h, 08bh, 046h, 0f0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0ab0
FN0abe:
@Op23_0abe$qnv:                          ; = FN0ABE (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x0abe
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0ac0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0acb 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 00fh, 0bfh, 046h, 00ah, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 01eh, 068h, 08dh ; 0x0ad0
        DB 01bh                                        ; 0x0ae0
        CALL    FAR PTR @Op25_0afc$qnv                 ; 0x0ae1 9a +st3 -> (25,0x0afc) EMITTED
        DB 083h, 0c4h, 00ch, 089h, 046h, 0fch, 083h, 07eh, 0fch, 000h ; 0x0ae6
        DB 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0af0
FN0b00:
@Op23_0b00$qnv:                          ; = FN0B00 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 020h, 000h ; 0x0b00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b0d 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 020h, 016h, 08dh, 046h, 0deh, 050h, 00eh, 0e8h, 0a1h, 0ffh, 083h, 0c4h, 006h ; 0x0b12; e8 -> 0x0abe intra-cell
        DB 00ah, 0c0h, 074h, 02fh, 066h, 083h, 03eh, 03ch, 019h, 000h, 074h, 01eh, 016h, 08dh, 046h, 0deh ; 0x0b20
        DB 050h, 0ffh, 036h, 03eh, 019h, 0ffh, 036h, 03ch, 019h ; 0x0b30
        CALL    FAR PTR @Op1_153a$qnv                  ; 0x0b39 9a +st3 -> (1,0x153a) EMITTED
        DB 083h, 0c4h                                  ; 0x0b3e
        DB 008h, 00bh, 0c0h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh ; 0x0b40
        DB 05dh, 04dh, 0cbh, 0b0h, 001h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0b50
FN0b5c:
@Op23_0b5c$qnv:                          ; = FN0B5C (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x0b5c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0b60
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b69 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah, 046h                                  ; 0x0b6e
        DB 00ch, 050h, 08ah, 046h, 00ah, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 02bh, 0fdh ; 0x0b70; e8 -> 0x08ab intra-cell
        DB 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 03eh, 03ch, 019h, 000h, 074h ; 0x0b80
        DB 017h, 0c4h, 01eh, 03ch, 019h, 026h, 083h, 07fh, 020h, 000h, 074h, 00ch, 0c4h, 01eh, 03ch, 019h ; 0x0b90
        DB 066h, 026h, 083h, 07fh, 036h, 000h, 075h, 011h, 01eh, 068h, 09bh, 01bh ; 0x0ba0
        CALL    FAR PTR @Op22_0e38$qnv                 ; 0x0bac 9a +st3 -> (22,0x0e38) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x0bb1
        CALL    FAR PTR @Op25_0fbb$qnv                 ; 0x0bb4 9a +st3 -> (25,0x0fbb) EMITTED
        DB 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh    ; 0x0bb9
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x0bc0
FN0bc6:
@Op23_0bc6$qnv:                          ; = FN0BC6 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0bc6
        DB 0b8h, 024h, 000h                            ; 0x0bd0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0bd3 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h ; 0x0bd8
        DB 06ah, 020h, 016h, 08dh, 046h, 0dah, 050h, 00eh, 0e8h, 0d3h, 0feh, 083h, 0c4h, 006h, 00ah, 0c0h ; 0x0be0; e8 -> 0x0abe intra-cell
        DB 074h, 016h, 06ah, 000h, 06ah, 000h, 016h, 08dh, 046h, 0dah, 050h, 00eh, 0e8h, 0ach, 0fch, 083h ; 0x0bf0; e8 -> 0x08ab intra-cell
        DB 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h ; 0x0c00
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x0c10
FN0c15:
@Op23_0c15$qnv:                          ; = FN0C15 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0c15
        DB 0c0h                                        ; 0x0c20
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c21 9a +st3 -> (1,0x41cb) EMITTED
        DB 06ah, 001h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0c26
        DB 00eh, 0e8h, 028h, 0ffh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x0c30; e8 -> 0x0b5c intra-cell
FN0c3b:
@Op23_0c3b$qnv:                          ; = FN0C3B (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x0c3b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 024h, 000h ; 0x0c40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0c48 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh                            ; 0x0c4d
        DB 03ch, 019h, 000h, 074h, 02fh, 0ffh, 036h, 03eh, 019h, 0ffh, 036h, 03ch, 019h, 016h, 08dh, 046h ; 0x0c50
        DB 0dah, 050h                                  ; 0x0c60
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x0c62 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h, 06ah, 000h, 06ah, 001h, 016h, 08dh ; 0x0c67
        DB 046h, 0dah, 050h, 00eh, 0e8h, 0e5h, 0feh, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x0c70; e8 -> 0x0b5c intra-cell
        DB 0ebh, 00ah, 0ebh, 008h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 08bh, 056h, 0fch, 08bh ; 0x0c80
        DB 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0c90
FN0c99:
@Op23_0c99$qnv:                          ; = FN0C99 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0c99
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0ca0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ca5 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op29_0107$qnv                 ; 0x0caa 9a +st3 -> (29,0x0107) EMITTED
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0caf 9a +st3 -> (29,0x0cc1) EMITTED
        CALL    FAR PTR @Op5_217f$qnv                  ; 0x0cb4 9a +st3 -> (5,0x217f) EMITTED
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0cb9 9a +st3 -> (29,0x0cc1) EMITTED
        CALL    FAR PTR @Op31_68c7$qnv                 ; 0x0cbe 9a +st3 -> (31,0x68c7) EMITTED
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0cc3 9a +st3 -> (29,0x0cc1) EMITTED
        CALL    FAR PTR @Op18_0799$qnv                 ; 0x0cc8 9a +st3 -> (18,0x0799) EMITTED
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0ccd 9a +st3 -> (29,0x0cc1) EMITTED
        CALL    FAR PTR @Op31_3748$qnv                 ; 0x0cd2 9a +st3 -> (31,0x3748) EMITTED
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0cd7 9a +st3 -> (29,0x0cc1) EMITTED
        CALL    FAR PTR @Op17_15c9$qnv                 ; 0x0cdc 9a +st3 -> (17,0x15c9) EMITTED
        CALL    FAR PTR @Op17_0f2d$qnv                 ; 0x0ce1 9a +st3 -> (17,0x0f2d) EMITTED
        DB 066h, 083h, 03eh, 01ah, 063h, 000h, 074h, 019h, 0ffh, 036h ; 0x0ce6
        DB 01ch, 063h, 0ffh, 036h, 01ah, 063h          ; 0x0cf0
        CALL    FAR PTR @Op30_0715$qnv                 ; 0x0cf6 9a +st3 -> (30,0x0715) EMITTED
        DB 083h, 0c4h, 004h, 066h, 0c7h                ; 0x0cfb
        DB 006h, 01ah, 063h, 000h, 000h, 000h, 000h    ; 0x0d00
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0d07 9a +st3 -> (29,0x0cc1) EMITTED
        CALL    FAR PTR @Op4_1bf0$qnv                  ; 0x0d0c 9a +st3 -> (4,0x1bf0) EMITTED
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0d11 9a +st3 -> (29,0x0cc1) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0d16
FN0d1a:
@Op23_0d1a$qnv:                          ; = FN0D1A (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x0d1a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0d20
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d26 9a +st3 -> (1,0x41cb) EMITTED
        CALL    FAR PTR @Op17_01d5$qnv                 ; 0x0d2b 9a +st3 -> (17,0x01d5) EMITTED
        DB 00ah, 0c0h, 074h, 005h                      ; 0x0d30
        CALL    FAR PTR @Op35_0af2$qnv                 ; 0x0d34 9a +st3 -> (35,0x0af2) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0d39
FN0d3d:
@Op23_0d3d$qnv:                          ; = FN0D3D (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x0d3d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0d40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0d4a 9a +st3 -> (1,0x41cb) EMITTED
        DB 083h                                        ; 0x0d4f
        DB 03eh, 040h, 019h, 000h, 074h, 02ah, 0a1h, 040h, 019h, 089h, 046h, 0f6h, 0a1h, 042h, 019h, 089h ; 0x0d50
        DB 046h, 0f8h, 0a1h, 044h, 019h, 089h, 046h, 0fah, 0a1h, 046h, 019h, 089h, 046h, 0fch, 0c7h, 006h ; 0x0d60
        DB 040h, 019h, 000h, 000h, 016h, 08dh, 046h, 0f6h, 050h, 00eh, 0e8h, 0c5h, 0fah, 083h, 0c4h, 004h ; 0x0d70; e8 -> 0x0842 cross-cell
        DB 00eh, 0e8h, 0ach, 0f9h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0d80; e8 -> 0x0730 cross-cell

SEG23C  ENDS
        END
