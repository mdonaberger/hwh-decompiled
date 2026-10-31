; U4121B70.ASM - UNLOCK.EXE ord-5 cell [0x1412,0x1b70) (1886 B of 15985; seg 5 gid 0x1020, relay band; the U-side chain, correspondence by chain index).
; ; RELAY-SIZE TWIN (re-measured this round, the exe_twin.py law + the
;         relay_scope.py exact alignment): len HH16 15,689 / UNLOCK 15,985
;         (delta -296); fn counts 106/106 EQUAL, span tables PER BINARY
;         (correspondence by chain index); fixup tables 274/278 records;
;         the size difference is a per-ord shift staircase of 6 localized
;         step events -1@0x1427 -1@0x1444 -212@0x17fb +14@0x183a
;         -95@0x18df -1@0x193c; masked non-fixup twin delta 9292 B in
;         [[19, 29], [108, 119], [282, 284], [1628, 1634], [1735, 1737],
;         [1761, 1780], [1795, 1797], [1811, 1813], [1832, 1834], [1864,
;         1866], [1973, 1975], [2740, 2742], [2751, 2753], [2761, 2771],
;         [2786, 2788], [2802, 2804], [2844, 2846], [2855, 2857], [2865,
;         2875], [2890, 2892], [2906, 2908], [2923, 2925], [2949, 2951],
;         [2961, 2969], [3119, 3129], [3141, 3143], [3157, 3159], [3177,
;         3179], [3187, 3189], [3199, 3201], [3316, 3318], [3788, 3790],
;         [3815, 3817], [3836, 3838], [3861, 3863], [3874, 3885], [3927,
;         3929], [3940, 3942], [4053, 4055], [4153, 4155], [4228, 4230],
;         [4242, 4244], [4262, 4264], [4358, 4360], [4782, 4784], [4859,
;         4874], [4885, 4887], [4925, 4927], [4954, 4986], [5000, 5014],
;         [5026, 5032], [5079, 5081], [5149, 6626], [6634, 8584], [8592,
;         9152], [9160, 9389], [9398, 13602], [13610, 13795], [13803,
;         14053], [14061, 15689]] clusters.
; ord-5 SPEC NOTE (the bespoke flag, readout 001-exe-w10bc sec 2): UNLOCK is LONGER by 296 - the U-only ~292-B duplicated block at U[0x17ad,0x18d1) (e9 4b 01 jmp head, 4 live st3 rows (22,1547)x2/(37,2099)/(37,4156); all targets present in H's own ord-5 fixups at 0x640/0x2061/0x15e0 - a duplicated/re-encoded instance, not new logic) rides DB-verbatim in the U-side cells. NO H==U correspondence; per-side spans only.
; H bodies from HH16 bytes, U bodies from UNLOCK bytes (per-side cells, DB-verbatim from each binary's own iso window; EMITTED cross-segment rows carry that side's targets - the EXT43 union covers H u U).
; Segment census: fns 106/106 EQUAL count, span tables per binary (H fn 14,137 B + runs 1,552; U fn 14,144 B + runs 1,841; checksum-true both); fixups 274 H / 278 U; by-stype H st3 274; U st3 278. THE RELAY LAW (readout 003-relay-scope): same function set re-laid-out per binary; per-side cells + the per-binary length-equality gate.
; zone md5 19133c9ec0ef2b19b5ac23223ccf16f7 fixups 30 span 1886 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x115, (11,*) x6, (17,*) x3, (19,*) x4, (20,*) x4, (21,*) x32, (22,*) x9, (29,*) x5, (31,*) x30, (33,*) x4, (35,*) x19, (36,*) x16, (37,*) x17, (38,*) x12, (4,*) x1, (8,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op5_* set (x30)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10bc): TASM /ml /t; SEG05C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PA2B pad was - between the SEG4C chain's last cell (HC511F3E) and the SEG06C cell (H0000F8); ticket 001-exe-w10bc, the S43PA2B retirement - SEG05C was its only coverage since the W-9 head shrink; DEF ordinal 5 by first appearance); WORD SEGDEF at the 0x1412 start; mints 2 (the relay mint law: every walked fn start of this side; the EXT43 @Op5_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10bc, org run 20261027-1100, lane ExeW10bc. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op11_1ac5$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_03b1$qnv:FAR
        EXTRN   @Op22_060b$qnv:FAR
        EXTRN   @Op29_2bdf$qnv:FAR
        EXTRN   @Op31_5e7a$qnv:FAR
        EXTRN   @Op35_189d$qnv:FAR
        EXTRN   @Op37_029c$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR
        EXTRN   @Op37_0fd1$qnv:FAR
        EXTRN   @Op37_0fe6$qnv:FAR
        EXTRN   @Op37_1010$qnv:FAR
        EXTRN   @Op37_1027$qnv:FAR
        EXTRN   @Op37_103c$qnv:FAR
        EXTRN   @Op4_1c51$qnv:FAR
        EXTRN   @Op8_0066$qnv:FAR

        PUBLIC  @Op5_1412$qnv
        PUBLIC  @Op5_1a82$qnv

SEG05C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG05C

FN1412:
@Op5_1412$qnv:                          ; = FN1412 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01eh, 000h ; 0x1412
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x141f 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 006h, 0c6h, 046h, 0f4h, 000h, 066h, 0c7h, 006h ; 0x1424
        DB 0e8h, 04dh, 000h, 000h, 000h, 000h, 0c6h, 006h, 0ech, 04dh, 000h, 066h, 083h, 03eh, 030h, 04dh ; 0x1430; e8 -> 0x1480 intra-cell
        DB 000h, 075h, 00bh, 0b0h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 00bh, 0ffh ; 0x1440
        DB 00fh, 085h, 0ffh, 005h                      ; 0x1450
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x1454 9a +st3 -> (35,0x189d) EMITTED
        DB 089h, 056h, 0eeh, 089h, 046h, 0ech, 066h    ; 0x1459
        DB 0c7h, 046h, 0e4h, 000h, 000h, 000h, 000h, 066h, 0a1h, 030h, 04dh, 066h, 089h, 046h, 0fah, 0c4h ; 0x1460
        DB 05eh, 0fah, 026h, 083h, 07fh, 032h, 000h, 075h, 036h, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 031h ; 0x1470
        DB 000h, 075h, 02ch, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 01eh, 000h, 076h, 022h, 0c4h, 05eh, 0fah ; 0x1480
        DB 066h, 08bh, 046h, 0ech, 066h, 026h, 02bh, 047h, 03ah, 066h, 089h, 046h, 0e8h, 066h, 08bh, 046h ; 0x1490
        DB 0e8h, 066h, 03bh, 046h, 0e4h, 07eh, 008h, 066h, 08bh, 046h, 0e8h, 066h, 089h, 046h, 0e4h, 0c4h ; 0x14a0
        DB 05eh, 0fah, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 0ebh, 002h, 0ebh, 00bh, 066h, 08bh ; 0x14b0
        DB 046h, 0fah, 066h, 03bh, 006h, 030h, 04dh, 075h, 0a6h, 066h, 083h, 07eh, 0e4h, 000h, 07eh, 03eh ; 0x14c0
        DB 066h, 0a1h, 030h, 04dh, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 032h, 000h ; 0x14d0
        DB 075h, 016h, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 031h, 000h, 075h, 00ch, 0c4h, 05eh, 0fah, 066h ; 0x14e0
        DB 08bh, 046h, 0e4h, 066h, 026h, 001h, 047h, 03ah, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 007h, 066h ; 0x14f0
        DB 089h, 046h, 0fah, 066h, 08bh, 046h, 0fah, 066h, 03bh, 006h, 030h, 04dh, 075h, 0cah, 066h, 0c7h ; 0x1500
        DB 046h, 0e4h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 031h, 000h, 075h, 028h ; 0x1510
        DB 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 03ah, 066h, 02bh, 046h, 0ech, 066h, 083h, 0f8h, 000h ; 0x1520
        DB 07fh, 00ah, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 01eh, 000h, 077h, 00ch, 0c4h, 05eh, 0fah, 026h ; 0x1530
        DB 080h, 07fh, 02eh, 000h, 00fh, 084h, 047h, 004h, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 031h, 000h ; 0x1540
        DB 074h, 014h, 0c4h, 05eh, 0fah, 066h, 08bh, 046h, 0ech, 066h, 026h, 089h, 047h, 03ah, 0c4h, 05eh ; 0x1550
        DB 0fah, 026h, 0c6h, 047h, 031h, 000h, 066h, 0c7h, 046h, 0f0h, 000h, 000h, 000h, 000h, 0c6h, 046h ; 0x1560
        DB 0f5h, 000h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h ; 0x1570
        CALL    FAR PTR @Op37_0fd1$qnv                 ; 0x157d 9a +st3 -> (37,0x0fd1) EMITTED
        DB 083h, 0c4h, 004h, 0e9h, 07ah, 003h, 0c4h, 05eh, 0fah, 026h, 080h, 07fh, 02fh, 000h ; 0x1582
        DB 075h, 06eh, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 01ch, 000h, 076h, 064h, 0c4h, 05eh, 0fah, 026h ; 0x1590
        DB 08bh, 047h, 01eh, 0c4h, 05eh, 0fah, 026h, 02bh, 047h, 01ch, 066h, 00fh, 0b7h, 0c0h, 066h, 06bh ; 0x15a0
        DB 0c0h, 00dh, 066h, 050h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 020h, 026h, 0ffh, 077h, 002h, 026h ; 0x15b0
        DB 0ffh, 037h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 020h, 026h, 08bh, 007h, 053h, 006h, 0c4h, 05eh ; 0x15c0
        DB 0fah, 026h, 08bh, 057h, 01ch, 06bh, 0d2h, 00dh, 003h, 0c2h, 007h, 05bh, 026h, 0ffh, 077h, 002h ; 0x15d0
        DB 050h                                        ; 0x15e0
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x15e1 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 01ch ; 0x15e6
        DB 0c4h, 05eh, 0fah, 026h, 029h, 047h, 01eh, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 01ch, 000h, 000h ; 0x15f0
        DB 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 020h, 066h, 026h, 083h, 03fh, 000h, 075h, 00ch, 01eh, 068h ; 0x1600
        DB 039h, 00ah                                  ; 0x1610
        CALL    FAR PTR @Op11_1ac5$qnv                 ; 0x1612 9a +st3 -> (11,0x1ac5) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh ; 0x1617
        DB 020h, 026h, 08bh, 047h, 002h, 026h, 08bh, 017h, 0c4h, 05eh, 0fah, 026h, 08bh, 05fh, 01ch, 06bh ; 0x1620
        DB 0dbh, 00dh, 003h, 0d3h, 089h, 046h, 0f8h, 089h, 056h, 0f6h, 0c6h, 046h, 0f4h, 001h, 0c4h, 05eh ; 0x1630
        DB 0f6h, 026h, 08ah, 007h, 098h, 048h, 08bh, 0d8h, 083h, 0fbh, 00ah, 00fh, 087h, 09ah, 002h, 003h ; 0x1640
        DB 0dbh, 02eh, 0ffh, 0a7h, 06ch, 01ah, 0c4h, 05eh, 0f6h, 026h, 0ffh, 077h, 001h, 0ffh, 076h, 0fch ; 0x1650
        DB 0ffh, 076h, 0fah, 00eh, 0e8h, 055h, 0f1h, 083h, 0c4h, 006h, 0e9h, 08eh, 002h, 0c4h, 05eh, 0f6h ; 0x1660
        DB 066h, 026h, 08bh, 047h, 001h, 066h, 0c1h, 0f8h, 010h, 050h, 0c4h, 05eh, 0f6h, 026h, 0ffh, 077h ; 0x1670
        DB 001h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 023h, 0f2h, 083h, 0c4h, 008h, 0e9h, 06ah ; 0x1680
        DB 002h, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 001h, 066h, 0c1h, 0f8h, 010h, 050h, 0c4h, 05eh ; 0x1690
        DB 0f6h, 026h, 0ffh, 077h, 001h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 035h, 0f2h, 083h ; 0x16a0
        DB 0c4h, 008h, 0e9h, 046h, 002h                ; 0x16b0
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x16b5 9a +st3 -> (35,0x189d) EMITTED
        DB 089h, 056h, 0eah, 089h, 046h, 0e8h          ; 0x16ba
        DB 0c4h, 05eh, 0f6h, 026h, 08ah, 047h, 00ch, 050h, 0c4h, 05eh, 0f6h, 026h, 08ah, 047h, 00bh, 098h ; 0x16c0
        DB 050h, 0c4h, 05eh, 0f6h, 026h, 0ffh, 077h, 009h, 0c4h, 05eh, 0f6h, 026h, 0ffh, 077h, 007h, 026h ; 0x16d0
        DB 0ffh, 077h, 005h, 0c4h, 05eh, 0f6h, 026h, 0ffh, 077h, 001h ; 0x16e0
        CALL    FAR PTR @Op29_2bdf$qnv                 ; 0x16ea 9a +st3 -> (29,0x2bdf) EMITTED
        DB 083h                                        ; 0x16ef
        DB 0c4h, 00ch                                  ; 0x16f0
        CALL    FAR PTR @Op35_189d$qnv                 ; 0x16f2 9a +st3 -> (35,0x189d) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h ; 0x16f7
        DB 066h, 02bh, 046h, 0e8h, 066h, 001h, 046h, 0e4h, 0e9h, 0f0h, 001h, 0c4h, 05eh, 0f6h, 066h, 026h ; 0x1700; e8 -> 0x186c intra-cell
        DB 083h, 07fh, 001h, 000h, 07ch, 00ah, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 001h, 0ebh, 014h ; 0x1710
        DB 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 001h, 066h, 0f7h, 0d8h, 0c4h, 05eh, 0fah, 066h, 026h ; 0x1720
        DB 00fh, 0afh, 047h, 036h, 066h, 001h, 046h, 0f0h, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 032h, 001h ; 0x1730
        DB 075h, 02ch, 0c4h, 05eh, 0fah, 066h, 08bh, 046h, 0ech, 066h, 026h, 02bh, 047h, 03ah, 066h, 03bh ; 0x1740
        DB 046h, 0f0h, 07eh, 01ah, 0c6h, 046h, 0f5h, 000h, 0c4h, 05eh, 0fah, 066h, 08bh, 046h, 0f0h, 066h ; 0x1750
        DB 026h, 001h, 047h, 03ah, 066h, 0c7h, 046h, 0f0h, 000h, 000h, 000h, 000h, 0ebh, 004h, 0c6h, 046h ; 0x1760
        DB 0f5h, 001h, 0e9h, 086h, 001h, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 01ch, 0ffh, 0ffh, 0e9h, 07ah ; 0x1770
        DB 001h, 0c4h, 05eh, 0f6h, 026h, 0ffh, 077h, 001h ; 0x1780
        CALL    FAR PTR @Op4_1c51$qnv                  ; 0x1788 9a +st3 -> (4,0x1c51) EMITTED
        DB 083h, 0c4h, 002h                            ; 0x178d
        DB 0e9h, 068h, 001h, 0c4h, 05eh, 0fah, 066h, 026h, 0ffh, 077h, 018h, 0c4h, 05eh, 0fah, 026h, 0c4h ; 0x1790
        DB 05fh, 014h, 026h, 0ffh, 037h                ; 0x17a0
        CALL    FAR PTR @Op31_5e7a$qnv                 ; 0x17a5 9a +st3 -> (31,0x5e7a) EMITTED
        DB 083h, 0c4h, 006h, 0e9h, 04bh, 001h          ; 0x17aa
        DB 066h, 083h, 03eh, 0e2h, 008h, 000h, 075h, 02bh, 066h, 0c7h, 006h, 0f2h, 04dh, 00ah, 000h, 000h ; 0x17b0
        DB 000h, 066h, 0a1h, 0f2h, 04dh, 066h, 06bh, 0c0h, 011h, 066h, 050h ; 0x17c0
        CALL    FAR PTR @Op22_060b$qnv                 ; 0x17cb 9a +st3 -> (22,0x060b) EMITTED
        DB 083h, 0c4h, 004h, 089h, 016h, 0e4h, 008h, 0a3h, 0e2h, 008h, 066h, 0c7h, 006h, 0eeh, 04dh, 000h ; 0x17d0
        DB 000h, 000h, 000h, 066h, 0a1h, 0eeh, 04dh, 066h, 03bh, 006h, 0f2h, 04dh, 075h, 05bh, 066h, 0a1h ; 0x17e0
        DB 0e2h, 008h, 066h, 089h, 046h, 0e0h, 066h, 083h, 006h, 0f2h, 04dh, 00ah, 066h, 0a1h, 0f2h, 04dh ; 0x17f0
        DB 066h, 06bh, 0c0h, 011h, 066h, 050h          ; 0x1800
        CALL    FAR PTR @Op22_060b$qnv                 ; 0x1806 9a +st3 -> (22,0x060b) EMITTED
        DB 083h, 0c4h, 004h, 089h, 016h                ; 0x180b
        DB 0e4h, 008h, 0a3h, 0e2h, 008h, 066h, 0a1h, 0f2h, 04dh, 066h, 06bh, 0c0h, 011h, 066h, 005h, 056h ; 0x1810
        DB 0ffh, 0ffh, 0ffh, 066h, 050h, 0ffh, 036h, 0e4h, 008h, 0ffh, 036h, 0e2h, 008h, 0ffh, 076h, 0e2h ; 0x1820
        DB 0ffh, 076h, 0e0h                            ; 0x1830
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x1833 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 0ffh, 076h, 0e2h, 0ffh, 076h ; 0x1838
        DB 0e0h                                        ; 0x1840
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x1841 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 0a1h, 0eeh, 04dh, 06bh, 0c0h, 011h, 0c4h ; 0x1846
        DB 01eh, 0e2h, 008h, 003h, 0d8h, 026h, 0c7h, 007h, 001h, 000h, 0a1h, 0eeh, 04dh, 06bh, 0c0h, 011h ; 0x1850
        DB 0c4h, 01eh, 0e2h, 008h, 003h, 0d8h, 08bh, 046h, 0fch, 08bh, 056h, 0fah, 026h, 089h, 047h, 004h ; 0x1860
        DB 026h, 089h, 057h, 002h, 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 042h, 026h, 08bh, 057h, 040h, 08bh ; 0x1870
        DB 01eh, 0eeh, 04dh, 06bh, 0dbh, 011h, 0c4h, 036h, 0e2h, 008h, 003h, 0f3h, 026h, 089h, 044h, 008h ; 0x1880
        DB 026h, 089h, 054h, 006h, 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 009h, 08bh, 016h, 0eeh, 04dh, 06bh ; 0x1890
        DB 0d2h, 011h, 0c4h, 01eh, 0e2h, 008h, 003h, 0dah, 026h, 089h, 047h, 00bh, 0c4h, 05eh, 0f6h, 026h ; 0x18a0
        DB 08bh, 047h, 007h, 026h, 08bh, 057h, 005h, 08bh, 01eh, 0eeh, 04dh, 06bh, 0dbh, 011h, 0c4h, 036h ; 0x18b0
        DB 0e2h, 008h, 003h, 0f3h, 026h, 089h, 044h, 00fh, 026h, 089h, 054h, 00dh, 066h, 0ffh, 006h, 0eeh ; 0x18c0
        DB 04dh, 0c6h, 046h, 0f5h, 001h, 0ebh, 024h, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 001h, 0c4h ; 0x18d0
        DB 05eh, 0fah, 066h, 026h, 089h, 047h, 036h, 0ebh, 012h, 06ah, 000h, 01eh, 068h, 068h, 00ah, 01eh ; 0x18e0
        DB 068h, 054h, 00ah                            ; 0x18f0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x18f3 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 0c4h, 05eh, 0fah, 026h, 0ffh ; 0x18f8
        DB 047h, 01ch, 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 01ch, 0c4h, 05eh, 0fah, 026h, 03bh, 047h, 01eh ; 0x1900
        DB 073h, 008h, 080h, 07eh, 0f5h, 000h, 00fh, 084h, 06eh, 0fch, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h ; 0x1910
        DB 022h, 026h, 0ffh, 077h, 020h                ; 0x1920
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x1925 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0fah          ; 0x192a
        DB 026h, 08bh, 047h, 01ch, 0c4h, 05eh, 0fah, 026h, 03bh, 047h, 01eh, 075h, 046h, 0c4h, 05eh, 0fah ; 0x1930
        DB 066h, 026h, 083h, 07fh, 020h, 000h, 074h, 029h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 022h, 026h ; 0x1940
        DB 0ffh, 077h, 020h                            ; 0x1950
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x1953 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 066h, 06ah, 000h, 0c4h, 05eh ; 0x1958
        DB 0fah, 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h ; 0x1960
        CALL    FAR PTR @Op22_03b1$qnv                 ; 0x1969 9a +st3 -> (22,0x03b1) EMITTED
        DB 083h, 0c4h                                  ; 0x196e
        DB 008h, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 01eh, 000h, 000h, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h ; 0x1970
        DB 01ch, 000h, 000h, 0c4h, 05eh, 0fah, 066h, 08bh, 046h, 0f0h, 066h, 026h, 001h, 047h, 03ah, 0c4h ; 0x1980
        DB 05eh, 0fah, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 0fah, 066h, 03bh ; 0x1990
        DB 006h, 030h, 04dh, 00fh, 085h, 06fh, 0fbh, 066h, 0c7h, 046h, 0e0h, 000h, 000h, 000h, 000h, 0ebh ; 0x19a0
        DB 041h, 08bh, 046h, 0e0h, 06bh, 0c0h, 011h, 08bh, 016h, 0e2h, 008h, 003h, 0d0h, 0ffh, 036h, 0e4h ; 0x19b0
        DB 008h, 052h, 08bh, 046h, 0e0h, 06bh, 0c0h, 011h, 0c4h, 01eh, 0e2h, 008h, 003h, 0d8h, 026h, 0ffh ; 0x19c0
        DB 077h, 00fh, 026h, 0ffh, 077h, 00dh, 08bh, 046h, 0e0h, 06bh, 0c0h, 011h, 0c4h, 01eh, 0e2h, 008h ; 0x19d0
        DB 003h, 0d8h, 026h, 0ffh, 077h, 00bh          ; 0x19e0
        CALL    FAR PTR @Op8_0066$qnv                  ; 0x19e6 9a +st3 -> (8,0x0066) EMITTED
        DB 083h, 0c4h, 00ah, 066h, 0ffh                ; 0x19eb
        DB 046h, 0e0h, 066h, 08bh, 046h, 0e0h, 066h, 03bh, 006h, 0eeh, 04dh, 07ch, 0b4h, 066h, 0c7h, 006h ; 0x19f0
        DB 0eeh, 04dh, 000h, 000h, 000h, 000h, 066h, 083h, 07eh, 0e4h, 001h, 07eh, 046h, 066h, 0a1h, 030h ; 0x1a00
        DB 04dh, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 032h, 001h, 075h, 01eh, 0c4h ; 0x1a10
        DB 05eh, 0fah, 066h, 026h, 08bh, 047h, 03ah, 066h, 02bh, 046h, 0ech, 066h, 083h, 0f8h, 000h, 07eh ; 0x1a20
        DB 00ch, 0c4h, 05eh, 0fah, 066h, 08bh, 046h, 0e4h, 066h, 026h, 001h, 047h, 03ah, 0c4h, 05eh, 0fah ; 0x1a30
        DB 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 0fah, 066h, 03bh, 006h, 030h ; 0x1a40
        DB 04dh, 075h, 0c2h, 00eh, 0e8h, 060h, 0f4h, 00bh, 0ffh, 075h, 005h, 090h, 00eh, 0e8h, 0e5h, 007h ; 0x1a50
        DB 08ah, 046h, 0f4h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 056h, 016h, 06dh, 016h ; 0x1a60
        DB 00bh, 017h, 0b5h, 016h, 075h, 017h, 091h, 016h, 093h, 017h, 081h, 017h, 0e9h, 018h, 0b0h, 017h ; 0x1a70
        DB 0d7h, 018h                                  ; 0x1a80
FN1a82:
@Op5_1a82$qnv:                          ; = FN1A82 (the SEG05C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x1a82
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1a8f 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 006h, 026h, 0f6h, 047h, 01eh, 07fh, 00fh, 085h, 0c7h ; 0x1a94
        DB 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h ; 0x1aa0
        CALL    FAR PTR @Op37_1010$qnv                 ; 0x1aac 9a +st3 -> (37,0x1010) EMITTED
        DB 083h, 0c4h, 004h, 088h, 046h, 0fdh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 022h, 026h, 0ffh ; 0x1ab1
        DB 077h, 020h                                  ; 0x1ac0
        CALL    FAR PTR @Op37_0fe6$qnv                 ; 0x1ac2 9a +st3 -> (37,0x0fe6) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 08bh, 047h ; 0x1ac7
        DB 01eh, 005h, 080h, 000h, 08bh, 0f0h, 066h, 00fh, 0bfh, 0c6h, 066h, 06bh, 0c0h, 00dh, 066h, 050h ; 0x1ad0
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h ; 0x1ae0
        CALL    FAR PTR @Op22_03b1$qnv                 ; 0x1aeb 9a +st3 -> (22,0x03b1) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x1af0
        CALL    FAR PTR @Op37_029c$qnv                 ; 0x1af3 9a +st3 -> (37,0x029c) EMITTED
        DB 00bh, 0c0h, 074h, 016h                      ; 0x1af8
        CALL    FAR PTR @Op37_029c$qnv                 ; 0x1afc 9a +st3 -> (37,0x029c) EMITTED
        DB 050h, 01eh, 068h, 090h, 00ah, 01eh, 068h, 076h, 00ah ; 0x1b01
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x1b0a 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h                                        ; 0x1b0f
        DB 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h ; 0x1b10
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x1b1d 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 00fh ; 0x1b22
        DB 0bfh, 0d6h, 066h, 06bh, 0d2h, 00dh, 066h, 03bh, 0c2h, 074h, 016h ; 0x1b30
        CALL    FAR PTR @Op37_029c$qnv                 ; 0x1b3b 9a +st3 -> (37,0x029c) EMITTED
        DB 050h, 01eh, 068h, 0b5h, 00ah, 01eh, 068h, 0a1h, 00ah ; 0x1b40
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x1b49 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h                                  ; 0x1b4e
        DB 00ah, 08ah, 046h, 0fdh, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h ; 0x1b50
        CALL    FAR PTR @Op37_1027$qnv                 ; 0x1b60 9a +st3 -> (37,0x1027) EMITTED
        DB 083h, 0c4h, 006h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1b65

SEG05C  ENDS
        END
