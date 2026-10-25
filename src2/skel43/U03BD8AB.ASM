; U03BD8AB.ASM - UNLOCK.EXE ord-23 cell [0x03bd,0x08ab) (1262 B of 4307; seg 23 gid 0x10b0, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 a6d0efb669dc7364008ff438730f7bfe fixups 32 span 1262 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x53, (10,*) x2, (11,*) x6, (17,*) x13, (18,*) x7, (19,*) x2, (20,*) x3, (21,*) x6, (22,*) x2, (25,*) x1, (29,*) x33, (30,*) x2, (31,*) x5, (35,*) x2, (37,*) x3, (4,*) x4, (5,*) x3, (IMP,*) x2 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op23_* set (x17)); IMP:x2 -> @OpIMP umbrellas (IMPORT#2 band, 1 modref, landed, no IMPORT.LIB rows); ; 1 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG23C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB2F pad was - between the SEG22C cells and the SEG24C cells; ticket 001-exe-w10a, the S43PB2F retirement - SEG23C was its only coverage since the W-9 tail shrink; DEF ordinal 23 by first appearance); BYTE SEGDEF at the 0x03bd start; mints 14 (the relay mint law: every walked fn start of this side; the EXT43 @Op23_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op17_0035$qnv:FAR
        EXTRN   @Op17_0150$qnv:FAR
        EXTRN   @Op17_0177$qnv:FAR
        EXTRN   @Op17_019e$qnv:FAR
        EXTRN   @Op1_156c$qnv:FAR
        EXTRN   @Op1_32f7$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_054e$qnv:FAR
        EXTRN   @Op29_0cc1$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   @Op5_13f3$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR

        PUBLIC  @Op23_03bd$qnv
        PUBLIC  @Op23_0401$qnv
        PUBLIC  @Op23_04d9$qnv
        PUBLIC  @Op23_0529$qnv
        PUBLIC  @Op23_05bd$qnv
        PUBLIC  @Op23_05e4$qnv
        PUBLIC  @Op23_067f$qnv
        PUBLIC  @Op23_06cc$qnv
        PUBLIC  @Op23_0707$qnv
        PUBLIC  @Op23_0730$qnv
        PUBLIC  @Op23_0758$qnv
        PUBLIC  @Op23_07b5$qnv
        PUBLIC  @Op23_080e$qnv
        PUBLIC  @Op23_0842$qnv

SEG23C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG23C

FN03bd:
@Op23_03bd$qnv:                          ; = FN03BD (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x03bd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x03c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x03ca 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h                                        ; 0x03cf
        DB 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 08bh, 046h, 0fch, 08bh, 056h, 0fah, 083h, 0c2h, 07ch ; 0x03d0
        DB 089h, 046h, 0f8h, 089h, 056h, 0f6h, 0ebh, 00ah, 0c4h, 05eh, 0fah, 026h, 0c6h, 007h, 000h, 0ffh ; 0x03e0
        DB 046h, 0fah, 08bh, 046h, 0fah, 03bh, 046h, 0f6h, 072h, 0eeh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x03f0
        DB 0cbh                                        ; 0x0400
FN0401:
@Op23_0401$qnv:                          ; = FN0401 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 066h, 000h ; 0x0401
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x040e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 046h, 0fdh, 000h, 0c4h, 05eh, 00ah, 066h, 026h, 083h, 03fh, 06ah, 074h ; 0x0413
        DB 016h, 066h, 06ah, 06ah, 0c4h, 05eh, 00ah, 066h, 026h, 0ffh, 037h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x0420
        DB 006h, 01eh, 068h, 025h, 013h, 0ebh, 048h, 0c4h, 05eh, 00ah, 066h, 026h, 081h, 07fh, 004h, 0c4h ; 0x0430
        DB 005h, 000h, 000h, 074h, 01ah, 066h, 068h, 0c4h, 005h, 000h, 000h, 0c4h, 05eh, 00ah, 066h, 026h ; 0x0440
        DB 0ffh, 077h, 004h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 01eh, 068h, 071h, 013h, 0ebh, 020h, 0c4h ; 0x0450
        DB 05eh, 00ah, 066h, 026h, 083h, 07fh, 008h, 07ch, 074h, 024h, 066h, 06ah, 07ch, 0c4h, 05eh, 00ah ; 0x0460
        DB 066h, 026h, 0ffh, 077h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 01eh, 068h, 0c3h, 013h, 016h ; 0x0470
        DB 08dh, 046h, 098h, 050h                      ; 0x0480
        CALL    FAR PTR @Op1_32f7$qnv                  ; 0x0484 9a +st3 -> (1,0x32f7) EMITTED
        DB 083h, 0c4h, 014h, 0ebh, 028h, 0c4h, 05eh    ; 0x0489
        DB 00ah, 066h, 026h, 083h, 07fh, 014h, 000h, 075h, 019h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 01eh ; 0x0490
        DB 068h, 015h, 014h, 016h, 08dh, 046h, 098h, 050h ; 0x04a0
        CALL    FAR PTR @Op1_32f7$qnv                  ; 0x04a8 9a +st3 -> (1,0x32f7) EMITTED
        DB 083h, 0c4h, 00ch                            ; 0x04ad
        DB 0ebh, 004h, 0c6h, 046h, 0fdh, 001h, 080h, 07eh, 0fdh, 000h, 075h, 013h, 06ah, 000h, 01eh, 068h ; 0x04b0
        DB 036h, 014h, 016h, 08dh, 046h, 098h, 050h    ; 0x04c0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x04c7 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 08ah                      ; 0x04cc
        DB 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x04d0
FN04d9:
@Op23_04d9$qnv:                          ; = FN04D9 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x04d9
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; 0x04e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x04e6 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 00eh, 0e8h                ; 0x04eb; e8 -> 0x0373 cross-cell
        DB 081h, 0feh, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h ; 0x04f0
        DB 074h, 012h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 05eh ; 0x0500
        DB 0fah, 083h, 0c4h, 008h, 066h, 083h, 07eh, 0fah, 000h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h ; 0x0510
        DB 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0520
FN0529:
@Op23_0529$qnv:                          ; = FN0529 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0529
        DB 01eh, 08eh, 0d8h, 0b8h, 002h, 000h          ; 0x0530
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0536 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 046h, 0fdh, 000h, 066h                ; 0x053b
        DB 083h, 07eh, 006h, 000h, 074h, 06dh, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 020h, 000h, 074h, 063h ; 0x0540
        DB 08bh, 046h, 006h, 005h, 022h, 000h, 0ffh, 076h, 008h, 050h, 00eh, 0e8h, 05fh, 0feh, 083h, 0c4h ; 0x0550; e8 -> 0x03bd intra-cell
        DB 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 02ah, 084h, 0ffh, 0ffh, 0ffh, 08bh, 046h, 006h ; 0x0560
        DB 005h, 022h, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h ; 0x0570
        DB 026h, 0ffh, 077h, 020h, 00eh, 0e8h, 051h, 0ffh, 083h, 0c4h, 00ah, 088h, 046h, 0fdh, 080h, 07eh ; 0x0580; e8 -> 0x04d9 intra-cell
        DB 0fdh, 000h, 074h, 01fh, 08bh, 046h, 006h, 005h, 022h, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h ; 0x0590
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 059h, 0feh, 083h, 0c4h, 008h, 00ah, 0c0h, 075h, 004h, 0c6h ; 0x05a0; e8 -> 0x0401 intra-cell
        DB 046h, 0fdh, 000h, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x05b0
FN05bd:
@Op23_05bd$qnv:                          ; = FN05BD (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x05bd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x05c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x05c9 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 046h                                  ; 0x05ce
        DB 006h, 005h, 022h, 000h, 0ffh, 076h, 008h, 050h ; 0x05d0
        CALL    FAR PTR @Op17_0177$qnv                 ; 0x05d8 9a +st3 -> (17,0x0177) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x05dd
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x05e0
FN05e4:
@Op23_05e4$qnv:                          ; = FN05E4 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h ; 0x05e4
        DB 000h                                        ; 0x05f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x05f1 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 068h, 09eh, 000h, 000h, 000h          ; 0x05f6
        CALL    FAR PTR @Op22_054e$qnv                 ; 0x05fc 9a +st3 -> (22,0x054e) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c6h, 046h, 0f9h, 000h, 066h, 083h ; 0x0601
        DB 07eh, 0fah, 000h, 074h, 04ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x0610
        DB 0fah                                        ; 0x0620
        CALL    FAR PTR @Op1_156c$qnv                  ; 0x0621 9a +st3 -> (1,0x156c) EMITTED
        DB 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh ; 0x0626
        DB 0e8h, 0eeh, 0fch, 083h, 0c4h, 004h, 0c4h, 05eh, 0fah, 026h, 089h, 047h, 020h, 0c4h, 05eh, 0fah ; 0x0630; e8 -> 0x0321 cross-cell
        DB 026h, 083h, 07fh, 020h, 000h, 074h, 018h, 0ffh, 036h, 046h, 058h, 0ffh, 036h, 044h, 058h, 0ffh ; 0x0640
        DB 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0d0h, 0feh, 083h, 0c4h, 008h, 088h, 046h, 0f9h, 080h ; 0x0650; e8 -> 0x0529 intra-cell
        DB 07eh, 0f9h, 000h, 075h, 00dh, 016h, 08dh, 046h, 0fah, 050h, 090h, 00eh, 0e8h, 05dh, 000h, 083h ; 0x0660; e8 -> 0x06cc intra-cell
        DB 0c4h, 004h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0670
FN067f:
@Op23_067f$qnv:                          ; = FN067F (the SEG23C wiring public, relay mint law)
        DB 08ch                                        ; 0x067f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0680
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x068b 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 031h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 020h, 000h, 074h ; 0x0690
        DB 019h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 012h, 0ffh, 083h, 0c4h, 004h, 0c4h, 05eh ; 0x06a0; e8 -> 0x05bd intra-cell
        DB 006h, 026h, 0ffh, 077h, 020h                ; 0x06b0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x06b5 9a +st3 -> IMPORT#2:96 EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x06ba
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x06c0 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x06c5
FN06cc:
@Op23_06cc$qnv:                          ; = FN06CC (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x06cc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x06d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x06d8 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h                            ; 0x06dd
        DB 066h, 026h, 083h, 03fh, 000h, 074h, 01ch, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h, 026h, 0ffh ; 0x06e0
        DB 037h, 00eh, 0e8h, 08ah, 0ffh, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 007h, 000h ; 0x06f0; e8 -> 0x067f intra-cell
        DB 000h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh    ; 0x0700
FN0707:
@Op23_0707$qnv:                          ; = FN0707 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0707
        DB 0d8h, 033h, 0c0h                            ; 0x0710
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0713 9a +st3 -> (1,0x41cb) EMITTED
        DB 01eh, 068h, 030h, 012h, 00eh, 0e8h, 0ach, 0ffh ; 0x0718; e8 -> 0x06cc intra-cell
        DB 083h, 0c4h, 004h, 066h, 0c7h, 006h, 02ch, 012h, 000h, 000h, 000h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x0720
FN0730:
@Op23_0730$qnv:                          ; = FN0730 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0730
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x073c 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 03ch, 012h, 000h, 074h, 00bh, 01eh, 068h, 03ch, 012h, 00eh, 0e8h, 07bh ; 0x0741; e8 -> 0x06cc intra-cell
        DB 0ffh, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x0750
FN0758:
@Op23_0758$qnv:                          ; = FN0758 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0758
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x0760
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0764 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 03ch, 012h, 000h, 074h    ; 0x0769
        DB 038h, 06ah, 000h, 01eh, 068h, 06ch, 014h, 01eh, 068h, 045h, 014h ; 0x0770
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x077b 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 01eh, 03ch, 012h, 026h, 08bh, 047h, 020h, 0c4h, 05eh, 00ah, 026h, 03bh ; 0x0780
        DB 047h, 020h, 075h, 00ah, 0c4h, 01eh, 03ch, 012h, 026h, 0c7h, 047h, 020h, 000h, 000h, 01eh, 068h ; 0x0790
        DB 03ch, 012h, 00eh, 0e8h, 026h, 0ffh, 083h, 0c4h, 004h, 066h, 08bh, 046h, 006h, 066h, 0a3h, 03ch ; 0x07a0; e8 -> 0x06cc intra-cell
        DB 012h, 01fh, 05dh, 04dh, 0cbh                ; 0x07b0
FN07b5:
@Op23_07b5$qnv:                          ; = FN07B5 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x07b5
        DB 0c0h                                        ; 0x07c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x07c1 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 03eh, 030h, 012h, 000h, 074h, 037h, 0a1h, 030h ; 0x07c6
        DB 012h, 005h, 022h, 000h, 0ffh, 036h, 032h, 012h, 050h ; 0x07d0
        CALL    FAR PTR @Op17_0150$qnv                 ; 0x07d9 9a +st3 -> (17,0x0150) EMITTED
        DB 083h, 0c4h                                  ; 0x07de
        DB 004h                                        ; 0x07e0
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x07e1 9a +st3 -> (29,0x0cc1) EMITTED
        DB 080h, 07eh, 006h, 000h, 074h, 019h          ; 0x07e6
        CALL    FAR PTR @Op17_019e$qnv                 ; 0x07ec 9a +st3 -> (17,0x019e) EMITTED
        DB 00ah, 0c0h, 074h, 010h, 0ebh, 005h          ; 0x07f1
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x07f7 9a +st3 -> (29,0x0cc1) EMITTED
        CALL    FAR PTR @Op5_13f3$qnv                  ; 0x07fc 9a +st3 -> (5,0x13f3) EMITTED
        DB 00ah, 0c0h, 075h, 0f2h, 090h, 00eh, 0e8h, 086h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x0801; e8 -> 0x0c90 cross-cell
FN080e:
@Op23_080e$qnv:                          ; = FN080E (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x080e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0810
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x081a 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h                                        ; 0x081f
        DB 083h, 03eh, 030h, 012h, 000h, 074h, 013h, 0a1h, 030h, 012h, 005h, 022h, 000h, 0ffh, 036h, 032h ; 0x0820
        DB 012h, 050h                                  ; 0x0830
        CALL    FAR PTR @Op17_0035$qnv                 ; 0x0832 9a +st3 -> (17,0x0035) EMITTED
        DB 083h, 0c4h, 004h, 00eh, 0e8h, 06eh, 0f8h, 01fh, 05dh ; 0x0837; e8 -> 0x00ac cross-cell
        DB 04dh, 0cbh                                  ; 0x0840
FN0842:
@Op23_0842$qnv:                          ; = FN0842 (the SEG23C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0842
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x084e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 03fh, 003h, 075h, 01ch ; 0x0853
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x085c 9a +st3 -> (29,0x0cc1) EMITTED
        DB 06ah, 000h, 00eh, 0e8h, 04eh, 0ffh, 083h, 0c4h, 002h ; 0x0861; e8 -> 0x07b5 intra-cell
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x086a 9a +st3 -> (29,0x0cc1) EMITTED
        DB 00eh                                        ; 0x086f
        DB 0e8h, 09bh, 0ffh                            ; 0x0870; e8 -> 0x080e intra-cell
        CALL    FAR PTR @Op29_0cc1$qnv                 ; 0x0873 9a +st3 -> (29,0x0cc1) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 002h ; 0x0878
        DB 066h, 0a3h, 030h, 012h, 0a1h, 032h, 012h, 08bh, 016h, 030h, 012h, 083h, 0c2h, 022h, 0a3h, 02eh ; 0x0880
        DB 012h, 089h, 016h, 02ch, 012h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h, 00eh, 0e8h, 03fh, 0f8h ; 0x0890; e8 -> 0x00df cross-cell
        DB 083h, 0c4h, 002h, 00eh, 0e8h, 006h, 0f9h, 01fh, 05dh, 04dh, 0cbh ; 0x08a0; e8 -> 0x01ad cross-cell

SEG23C  ENDS
        END
