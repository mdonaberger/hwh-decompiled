; U06C2B3F.ASM - UNLOCK.EXE ord-39 cell [0x06c2,0x0b3f) (1149 B of 2879; seg 39 gid 0x1130, relay band; the U-side chain, correspondence by chain index).
; ; RELAY-SIZE TWIN (re-measured this round, the exe_twin.py law + the
;         relay_scope.py exact alignment): len HH16 2,879 / UNLOCK 2,879
;         (delta +0); fn counts 21/21 EQUAL, span tables PER BINARY
;         (correspondence by chain index); fixup tables 52/52 records; the
;         size difference is a per-ord shift staircase of 2 localized step
;         events -54@0x04aa +54@0x0559; masked non-fixup twin delta 452 B
;         in [[33, 39], [84, 115], [140, 166], [213, 215], [249, 251],
;         [327, 329], [363, 365], [406, 408], [442, 444], [485, 496],
;         [511, 513], [549, 551], [561, 595], [606, 608], [621, 643],
;         [653, 655], [676, 701], [711, 734], [743, 752], [761, 770],
;         [779, 788], [797, 806], [815, 824], [833, 842], [851, 860],
;         [869, 878], [887, 896], [905, 914], [923, 932], [941, 950],
;         [959, 968], [977, 986], [995, 1004], [1013, 1022], [1031, 1051],
;         [1061, 1063], [1071, 1073], [1087, 1089], [1116, 1176], [1184,
;         1369], [1380, 1391], [1421, 1423], [1445, 1451], [1465, 1467],
;         [1475, 1477], [1494, 1520], [1528, 1530], [1538, 1540], [1593,
;         1595], [1604, 1610], [1619, 1625], [1634, 1640], [1649, 1655],
;         [1664, 1670], [1679, 1685], [1694, 1700], [1709, 1715], [1724,
;         1726], [1752, 1754], [1771, 1780], [1801, 1809], [1823, 1858],
;         [1866, 1868], [1876, 1878], [1935, 1937], [1946, 1948], [1993,
;         1999], [2021, 2023], [2031, 2033], [2092, 2094], [2130, 2132],
;         [2168, 2200], [2215, 2217], [2229, 2244], [2328, 2330], [2457,
;         2459], [2531, 2533], [2545, 2547], [2600, 2602], [2652, 2654],
;         [2680, 2686], [2694, 2696], [2738, 2744], [2752, 2754], [2796,
;         2815], [2829, 2831], [2848, 2861]] clusters.
; ord-39 SPEC NOTE (ticket 003-exe-f1-39, the atlas-gap twin): len delta +0 - the shift staircase is ONE local canceling pair (-54@0x04aa +54@0x0559, sum +0; assert-locked) - a LOCAL reorder inside one fn; everywhere else the twins are byte-aligned in place and differ in content only (masked non-fixup clusters above); fn starts 21/21 EQUAL (all class 1E) - the lightest mint load of the relay band (21 shared + 0/0 per-side); all 52 st3 sites cross-seg; IMP rows ride the landed @OpIMP umbrellas (@OpIMP_0002/@OpIMP_0003).
; H bodies from HH16 bytes, U bodies from UNLOCK bytes (per-side cells, DB-verbatim from each binary's own iso window; EMITTED cross-segment rows carry that side's targets - the EXT43 union covers H u U).
; Segment census: fns 21/21 EQUAL count, span tables per binary (H fn 2,471 B + runs 408; U fn 2,471 B + runs 408; checksum-true both); fixups 52 H / 52 U; by-stype H st3 52; U st3 52. THE RELAY LAW (readout 003-relay-scope): same function set re-laid-out per binary; per-side cells + the per-binary length-equality gate.
; zone md5 a094582b487ba1fcd30a4322b1b7506d fixups 22 span 1149 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x23, (17,*) x3, (22,*) x1, (29,*) x2, (37,*) x1, (IMP,*) x22 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op39_* set (x2)); IMP:x22 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 003-exe-f1-39): TASM /ml /t; SEG39C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB4 pad was - between the SEG38C chain's last cell (H23C1674) and the SEG40C chain's first cell (H000006A); ticket 003-exe-f1-39, the S43PB4 retirement - SEG39C was its only coverage (the twin row); DEF ordinal 39 by first appearance); WORD SEGDEF at the 0x06c2 start; mints 13 (the relay mint law: every walked fn start of this side; the EXT43 @Op39_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-f1-39, org run 20261027-1100, lane ExeF1a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op17_0487$qnv:FAR
        EXTRN   @Op17_04e9$qnv:FAR
        EXTRN   @Op17_0545$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op29_0e17$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

        PUBLIC  @Op39_06c2$qnv
        PUBLIC  @Op39_0779$qnv
        PUBLIC  @Op39_0814$qnv
        PUBLIC  @Op39_0832$qnv
        PUBLIC  @Op39_0987$qnv
        PUBLIC  @Op39_099f$qnv
        PUBLIC  @Op39_09b6$qnv
        PUBLIC  @Op39_09cd$qnv
        PUBLIC  @Op39_0a12$qnv
        PUBLIC  @Op39_0a4a$qnv
        PUBLIC  @Op39_0a62$qnv
        PUBLIC  @Op39_0a9c$qnv
        PUBLIC  @Op39_0ad6$qnv

SEG39C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG39C

FN06c2:
@Op39_06c2$qnv:                          ; = FN06C2 (the SEG39C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x06c2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x06ce 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 083h, 03eh, 056h, 034h, 000h, 00fh, 084h, 090h, 000h ; 0x06d3
        CALL    FAR PTR @Op29_0e17$qnv                 ; 0x06df 9a +st3 -> (29,0x0e17) EMITTED
        DB 00eh, 0e8h, 091h, 0f9h, 066h, 083h, 03eh, 0a0h, 084h, 000h, 074h, 07ah ; 0x06e4
        DB 0c4h, 01eh, 0a0h, 084h, 026h, 080h, 03fh, 000h, 074h, 06bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x06f0
        DB 00eh, 0e8h, 019h, 0ffh, 083h, 0c4h, 004h, 0c7h, 006h, 05ch, 034h, 001h, 000h, 0c7h, 006h, 05ah ; 0x0700
        DB 034h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 02ah, 002h, 075h, 015h, 0ffh, 036h, 066h ; 0x0710
        DB 034h, 0ffh, 036h, 0a2h, 084h, 0ffh, 036h, 0a0h, 084h, 0ffh, 036h, 060h, 034h, 066h, 06ah, 018h ; 0x0720
        DB 0ebh, 013h, 0ffh, 036h, 066h, 034h, 0ffh, 036h, 0a2h, 084h, 0ffh, 036h, 0a0h, 084h, 0ffh, 036h ; 0x0730
        DB 060h, 034h, 066h, 06ah, 008h, 066h, 06ah, 000h, 0ffh, 01eh, 0c0h, 084h, 08bh, 0f0h, 00bh, 0f6h ; 0x0740
        DB 074h, 011h, 01eh, 068h, 025h, 036h, 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 00eh, 0e8h, 0a0h, 0f8h ; 0x0750
        DB 083h, 0c4h, 008h, 0ebh, 003h, 0beh, 0ffh, 0ffh, 0ebh, 003h, 0beh, 0ffh, 0ffh, 0ebh, 003h, 0beh ; 0x0760
        DB 0ffh, 0ffh, 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0770
FN0779:
@Op39_0779$qnv:                          ; = FN0779 (the SEG39C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0779
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0780
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0785 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 083h, 03eh, 056h          ; 0x078a
        DB 034h, 000h, 074h, 076h, 00eh, 0e8h, 0e1h, 0f8h, 0c4h, 01eh, 0a0h, 084h, 026h, 0c6h, 007h, 000h ; 0x0790
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 05eh, 0c4h, 05eh, 006h, 026h, 080h, 03fh, 000h, 074h, 050h ; 0x07a0
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h, 063h, 0feh, 083h, 0c4h, 004h, 00bh, 0f6h, 075h ; 0x07b0
        DB 03dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 0a2h, 084h, 0ffh, 036h, 0a0h, 084h, 066h ; 0x07c0
        DB 068h, 000h, 020h, 000h, 000h, 0c4h, 05eh, 00ah, 066h, 026h, 00fh, 0bfh, 047h, 02ah, 066h, 050h ; 0x07d0
        DB 066h, 06ah, 000h, 0ffh, 01eh, 0bch, 084h, 08bh, 0f0h, 00bh, 0f6h, 074h, 011h, 01eh, 068h, 040h ; 0x07e0
        DB 036h, 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 00eh, 0e8h, 005h, 0f8h, 083h, 0c4h, 008h, 0ebh, 003h ; 0x07f0
        DB 0beh, 0ffh, 0ffh, 0ebh, 003h, 0beh, 0ffh, 0ffh, 0ebh, 003h, 0beh, 0ffh, 0ffh, 08bh, 0c6h, 05eh ; 0x0800
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0810
FN0814:
@Op39_0814$qnv:                          ; = FN0814 (the SEG39C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0814
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0820 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 05eh, 006h, 003h, 0dbh, 08bh, 087h, 06eh, 034h, 01fh, 05dh ; 0x0825
        DB 04dh, 0cbh                                  ; 0x0830
FN0832:
@Op39_0832$qnv:                          ; = FN0832 (the SEG39C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 038h, 000h ; 0x0832
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x083f 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 006h, 08bh, 076h, 008h, 0c6h, 046h, 0f9h, 001h ; 0x0844
        DB 03bh, 036h, 05eh, 034h, 00fh, 085h, 0d1h, 000h, 08bh, 05eh, 00ah, 081h, 0ebh, 0e7h, 003h, 083h ; 0x0850
        DB 0fbh, 009h, 00fh, 087h, 0bbh, 000h, 003h, 0dbh, 02eh, 0ffh, 0a7h, 073h, 009h, 00eh, 0e8h, 008h ; 0x0860
        DB 0f8h                                        ; 0x0870
        CALL    FAR PTR @Op17_04e9$qnv                 ; 0x0871 9a +st3 -> (17,0x04e9) EMITTED
        DB 0c7h, 006h, 05ch, 034h, 000h, 000h, 0ebh, 035h, 066h, 0ffh ; 0x0876
        DB 036h, 068h, 034h, 066h, 0ffh, 036h, 08ah, 034h, 0a1h, 086h, 034h, 003h, 006h, 084h, 034h, 050h ; 0x0880
        DB 0ffh, 036h, 084h, 034h, 01eh, 068h, 054h, 036h, 016h, 08dh, 046h, 0c6h, 050h ; 0x0890
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x089d 9a +st3 -> IMPORT#3:420 EMITTED
        DB 083h, 0c4h, 014h, 0ffh, 036h, 060h, 034h, 016h, 08dh, 046h, 0c6h, 050h ; 0x08a2
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x08ae 9a +st3 -> IMPORT#3:37 EMITTED
        DB 0c7h, 006h, 084h, 034h, 000h, 000h, 0c7h, 006h, 086h, 034h, 000h, 000h, 066h ; 0x08b3
        DB 0c7h, 006h, 08ah, 034h, 000h, 000h, 000h, 000h, 0ebh, 059h, 057h, 056h, 068h, 0e7h, 003h, 066h ; 0x08c0
        DB 0ffh, 076h, 00ch                            ; 0x08d0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x08d3 9a +st3 -> IMPORT#3:110 EMITTED
        DB 0ebh, 049h, 066h, 08bh, 046h, 00ch, 066h, 089h ; 0x08d8
        DB 046h, 0fah, 0c4h, 05eh, 0fah, 066h, 026h, 00fh, 0b7h, 047h, 008h, 066h, 050h ; 0x08e0
        CALL    FAR PTR @Op17_0545$qnv                 ; 0x08ed 9a +st3 -> (17,0x0545) EMITTED
        DB 083h, 0c4h, 004h, 0ebh, 02ch, 066h, 08bh, 046h, 00ch, 066h, 089h, 046h, 0fah, 0c4h ; 0x08f2
        DB 05eh, 0fah, 026h, 0ffh, 077h, 008h, 00eh, 0e8h, 00ah, 0ffh, 083h, 0c4h, 002h, 050h ; 0x0900; e8 -> 0x0814 intra-cell
        CALL    FAR PTR @Op17_0487$qnv                 ; 0x090e 9a +st3 -> (17,0x0487) EMITTED
        DB 083h, 0c4h, 002h, 0ffh, 036h, 060h, 034h    ; 0x0913
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x091a 9a +st3 -> IMPORT#3:124 EMITTED
        DB 0ebh                                        ; 0x091f
        DB 002h, 0ebh, 000h, 0c6h, 046h, 0f9h, 000h, 0ebh, 03eh, 08bh, 0c6h, 03dh, 010h, 000h, 074h, 02bh ; 0x0920
        DB 077h, 00ch, 03dh, 001h, 000h, 074h, 01ah, 03dh, 002h, 000h, 074h, 01fh, 0ebh, 027h, 03dh, 01ch ; 0x0930
        DB 000h, 074h, 002h, 0ebh, 020h, 083h, 07eh, 00ah, 000h, 075h, 004h, 00eh, 0e8h, 02ah, 0f7h, 0ebh ; 0x0940
        DB 016h, 057h, 00eh, 0e8h, 0b8h, 0f8h, 083h, 0c4h, 002h, 0ebh, 00ch, 00eh, 0e8h, 01ah, 0f7h, 00eh ; 0x0950
        DB 0e8h, 0e6h, 0fah, 0ebh, 002h, 0ebh, 000h, 08ah, 046h, 0f9h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x0960
        DB 05dh, 04dh, 0cbh, 06dh, 008h, 021h, 009h, 0cah, 008h, 021h, 009h, 021h, 009h, 021h, 009h, 021h ; 0x0970
        DB 009h, 021h, 009h, 0dah, 008h, 0f7h, 008h    ; 0x0980
FN0987:
@Op39_0987$qnv:                          ; = FN0987 (the SEG39C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0987
        DB 0d8h, 033h, 0c0h                            ; 0x0990
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0993 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a0h, 058h, 034h, 01fh, 05dh, 04dh, 0cbh    ; 0x0998
FN099f:
@Op39_099f$qnv:                          ; = FN099F (the SEG39C wiring public, relay mint law)
        DB 08ch                                        ; 0x099f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x09a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x09ab 9a +st3 -> (1,0x41cb) EMITTED
        DB 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh          ; 0x09b0
FN09b6:
@Op39_09b6$qnv:                          ; = FN09B6 (the SEG39C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x09b6
        DB 033h, 0c0h                                  ; 0x09c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x09c2 9a +st3 -> (1,0x41cb) EMITTED
        DB 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh          ; 0x09c7
FN09cd:
@Op39_09cd$qnv:                          ; = FN09CD (the SEG39C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x09cd
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x09d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x09d9 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h                                  ; 0x09de
        DB 0f6h, 083h, 03eh, 056h, 034h, 000h, 075h, 003h, 0beh, 0ffh, 0ffh, 00bh, 0f6h, 075h, 01ch, 083h ; 0x09e0
        DB 03eh, 058h, 034h, 000h, 074h, 015h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x09f0
        DB 076h, 006h, 00eh, 0e8h, 073h, 0fdh, 083h, 0c4h, 008h, 08bh, 0f0h, 08bh, 0c6h, 05eh, 01fh, 05dh ; 0x0a00; e8 -> 0x0779 intra-cell
        DB 04dh, 0cbh                                  ; 0x0a10
FN0a12:
@Op39_0a12$qnv:                          ; = FN0A12 (the SEG39C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0a12
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a1e 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 083h, 03eh, 056h, 034h, 000h, 075h, 003h, 0beh, 0ffh, 0ffh ; 0x0a23
        DB 00bh, 0f6h, 075h, 00fh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 084h, 0fch, 083h, 0c4h ; 0x0a30; e8 -> 0x06c2 intra-cell
        DB 004h, 08bh, 0f0h, 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0a40
FN0a4a:
@Op39_0a4a$qnv:                          ; = FN0A4A (the SEG39C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x0a4a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x0a50
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a56 9a +st3 -> (1,0x41cb) EMITTED
        DB 0a0h, 05ch, 034h, 01fh, 05dh                ; 0x0a5b
        DB 04dh, 0cbh                                  ; 0x0a60
FN0a62:
@Op39_0a62$qnv:                          ; = FN0A62 (the SEG39C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0a62
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a6e 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 0ffh, 036h, 066h, 034h, 0ffh, 01eh, 0b4h, 084h, 08bh, 0f0h ; 0x0a73
        DB 00bh, 0f6h, 074h, 011h, 01eh, 068h, 083h, 036h, 066h, 00fh, 0b7h, 0c6h, 066h, 050h, 00eh, 0e8h ; 0x0a80
        DB 06eh, 0f5h, 083h, 0c4h, 008h, 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0a90
FN0a9c:
@Op39_0a9c$qnv:                          ; = FN0A9C (the SEG39C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x0a9c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0aa0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0aa8 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h                            ; 0x0aad
        DB 0ffh, 036h, 066h, 034h, 0ffh, 01eh, 0b8h, 084h, 08bh, 0f0h, 00bh, 0f6h, 074h, 011h, 01eh, 068h ; 0x0ab0
        DB 093h, 036h, 066h, 00fh, 0b7h, 0c6h, 066h, 050h, 00eh, 0e8h, 034h, 0f5h, 083h, 0c4h, 008h, 08bh ; 0x0ac0
        DB 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh          ; 0x0ad0
FN0ad6:
@Op39_0ad6$qnv:                          ; = FN0AD6 (the SEG39C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0ad6
        DB 033h, 0c0h                                  ; 0x0ae0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0ae2 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 083h, 03eh, 05ah, 034h, 000h, 075h ; 0x0ae7
        DB 047h, 0ffh, 036h, 066h, 034h, 0ffh, 01eh, 0b0h, 084h, 08bh, 0f0h, 0c7h, 006h, 05ah, 034h, 001h ; 0x0af0
        DB 000h, 00bh, 0f6h, 074h, 019h, 081h, 0feh, 061h, 01bh, 074h, 013h, 01eh, 068h, 0a4h, 036h, 066h ; 0x0b00
        DB 00fh, 0b7h, 0c6h, 066h, 050h, 00eh, 0e8h, 0e7h, 0f4h, 083h, 0c4h, 008h, 0ebh, 01ah, 083h, 03eh ; 0x0b10
        DB 05ch, 034h, 000h, 074h, 013h, 0ffh, 036h, 060h, 034h, 0ffh, 036h, 05eh, 034h, 068h, 0e7h, 003h ; 0x0b20
        DB 066h, 06ah, 000h                            ; 0x0b30
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x0b33 9a +st3 -> IMPORT#3:110 EMITTED
        DB 08bh, 0c6h, 05eh, 01fh, 05dh, 04dh, 0cbh    ; 0x0b38

SEG39C  ENDS
        END
