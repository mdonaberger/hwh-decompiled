; H54919CA.ASM - HH16.EXE ord-35 cell [0x1549,0x19ca) (1153 B of 7290; seg 35 gid 0x1110, relay band; the H-side chain, correspondence by chain index).
; ; RELAY-SIZE TWIN (re-measured this round, the exe_twin.py law + the
;         relay_scope.py exact alignment): len HH16 7,290 / UNLOCK 7,218
;         (delta +72); fn counts 53/53 EQUAL, span tables PER BINARY
;         (correspondence by chain index); fixup tables 250/247 records;
;         the size difference is a per-ord shift staircase of 7 localized
;         step events +1@0x042e -12@0x0444 +25@0x046c +1@0x04a0 +1@0x04aa
;         +7@0x0623 +49@0x06c8; masked non-fixup twin delta 4539 B in
;         [[20, 22], [173, 175], [199, 201], [384, 390], [408, 416], [462,
;         464], [483, 485], [506, 508], [573, 575], [642, 652], [689,
;         691], [707, 721], [731, 749], [786, 804], [820, 830], [846,
;         848], [856, 858], [912, 914], [978, 984], [1018, 1024], [1062,
;         1283], [1293, 1295], [1303, 1544], [1552, 1648], [1656, 1967],
;         [1976, 2007], [2015, 2061], [2069, 2246], [2257, 2324], [2332,
;         2335], [2343, 2361], [2369, 2396], [2406, 2454], [2463, 2468],
;         [2478, 2738], [2746, 2769], [2781, 2814], [2822, 2841], [2857,
;         2886], [2894, 3521], [3529, 3844], [3852, 4043], [4052, 4241],
;         [4249, 5032], [5040, 5056], [5064, 7218]] clusters.
; H bodies from HH16 bytes, U bodies from UNLOCK bytes (per-side cells, DB-verbatim from each binary's own iso window; EMITTED cross-segment rows carry that side's targets - the EXT43 union covers H u U).
; Segment census: fns 53/53 EQUAL count, span tables per binary (H fn 4,404 B + runs 2,886; U fn 4,389 B + runs 2,829; checksum-true both); fixups 250 H / 247 U; by-stype H st2 5 / st3 240 / st5 5; U st2 5 / st3 237 / st5 5. THE RELAY LAW (readout 003-relay-scope): same function set re-laid-out per binary; per-side cells + the per-binary length-equality gate.
; zone md5 58deea8893f43c7f60ca72cde9c78b09 fixups 33 span 1153 B
; DEBT CLASSES (HH16 side): st3 -> (1,*) CRT x75, (11,*) x3, (12,*) x11, (17,*) x3, (18,*) x8, (19,*) x1, (20,*) x7, (21,*) x3, (22,*) x7, (25,*) x4, (29,*) x8, (36,*) x1, (37,*) x3, (38,*) x10, (39,*) x1, (4,*) x1, (6,*) x1, (8,*) x6, (IMP,*) x73 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op35_* set (x20)); IMP:x73 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; 14 self 9a far-call seats: FIXUPPs LANDED by ext35fix.py (readout 025; the fold law defeated the EMITTED route - G1-plus5 0-B + BandDrift43-117 - and every explicit loc3 form at a 9a prebyte; the landing rides the TLINK /f inhibitor + the fd02 disp16=+1 compensation); st5 x5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG35C group in the S43H16.RSP target-offset order (this chain slots exactly where the S43PB3D pad was - between the SEG34C cells and the SEG36C cells; ticket 001-exe-w10a, the S43PB3D retirement - SEG35C was its only coverage since the W-8 split; DEF ordinal 35 by first appearance); BYTE SEGDEF at the 0x1549 start; mints 15 (the relay mint law: every walked fn start of this side; the EXT43 @Op35_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   GETCURSORPOS:FAR
        EXTRN   GETTICKCOUNT:FAR
        EXTRN   PEEKMESSAGE:FAR
        EXTRN   SCREENTOCLIENT:FAR

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_0c3f$qnv:FAR
        EXTRN   @Op20_1192$qnv:FAR
        EXTRN   @Op29_27fc$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR
        EXTRN   @Op35_1c3e$qnv:FAR
        EXTRN   @Op35_1c0d$qnv:FAR

        PUBLIC  @Op35_1549$qnv
        PUBLIC  @Op35_15ad$qnv
        PUBLIC  @Op35_15da$qnv
        PUBLIC  @Op35_1607$qnv
        PUBLIC  @Op35_16c4$qnv
        PUBLIC  @Op35_1744$qnv
        PUBLIC  @Op35_1784$qnv
        PUBLIC  @Op35_17cb$qnv
        PUBLIC  @Op35_17e7$qnv
        PUBLIC  @Op35_1800$qnv
        PUBLIC  @Op35_1850$qnv
        PUBLIC  @Op35_187d$qnv
        PUBLIC  @Op35_18e5$qnv
        PUBLIC  @Op35_1938$qnv
        PUBLIC  @Op35_1952$qnv

SEG35C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG35C

FN1549:
@Op35_1549$qnv:                          ; = FN1549 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1549
        DB 01eh, 08eh, 0d8h, 0b8h, 014h, 000h          ; 0x1550
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 016h, 08dh, 046h, 0eah, 050h                ; 0x155b
        DB 06ah, 000h, 068h, 001h, 002h, 068h, 001h, 002h, 06ah, 002h ; 0x1560
        CALL    FAR PTR PEEKMESSAGE               ; 0x0022 9a +st3 -> USER.109 PEEKMESSAGE
        DB 088h                                        ; 0x156f
        DB 046h, 0fdh, 080h, 07eh, 0fdh, 000h, 074h, 01ah, 0c4h, 05eh, 006h, 08bh, 046h, 0f0h, 026h, 089h ; 0x1570
        DB 047h, 002h, 066h, 08bh, 046h, 0f0h, 066h, 0c1h, 0e8h, 010h, 0c4h, 05eh, 006h, 026h, 089h, 007h ; 0x1580; e8 -> 0x-2665 cross-cell
        DB 0ebh, 011h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h ; 0x1590
        DB 007h, 000h, 000h, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x15a0
FN15ad:
@Op35_15ad$qnv:                          ; = FN15AD (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x15ad
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 012h, 000h ; 0x15b0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0072 9a +st3 -> (1,0x41cb) X2942
        DB 016h                                        ; 0x15bf
        DB 08dh, 046h, 0ech, 050h, 06ah, 000h, 068h, 001h, 002h, 068h, 001h, 002h, 06ah, 000h ; 0x15c0
        CALL    FAR PTR PEEKMESSAGE               ; 0x0086 9a +st3 -> USER.109 PEEKMESSAGE
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x15d3
FN15da:
@Op35_15da$qnv:                          ; = FN15DA (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x15da
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 012h, 000h    ; 0x15e0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x009f 9a +st3 -> (1,0x41cb) X2942
        DB 016h, 08dh, 046h, 0ech                      ; 0x15ec
        DB 050h, 06ah, 000h, 068h, 001h, 002h, 068h, 001h, 002h, 06ah, 001h ; 0x15f0
        CALL    FAR PTR PEEKMESSAGE               ; 0x00b3 9a +st3 -> USER.109 PEEKMESSAGE
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x1600
FN1607:
@Op35_1607$qnv:                          ; = FN1607 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x1607
        DB 0d8h, 0b8h, 012h, 000h                      ; 0x1610
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00cc 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 076h, 006h, 08bh, 07eh    ; 0x1619
        DB 008h, 00bh, 0ffh, 074h, 011h, 057h, 01eh, 068h, 0a7h, 037h, 01eh, 068h, 08eh, 037h ; 0x1620
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x162e 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 0f7h, 0c6h, 002h, 000h, 074h, 01ah, 016h, 08dh, 046h, 0ech ; 0x1633
        DB 050h, 06ah, 000h, 068h, 001h, 002h, 068h, 001h, 002h, 06ah, 003h ; 0x1640
        CALL    FAR PTR PEEKMESSAGE               ; 0x0103 9a +st3 -> USER.109 PEEKMESSAGE
        DB 00bh, 0c0h, 074h, 002h, 0ebh, 062h, 0f7h, 0c6h, 004h, 000h, 074h, 01ah, 016h, 08dh, 046h, 0ech ; 0x1650
        DB 050h, 06ah, 000h, 068h, 002h, 002h, 068h, 002h, 002h, 06ah, 003h ; 0x1660
        CALL    FAR PTR PEEKMESSAGE               ; 0x0123 9a +st3 -> USER.109 PEEKMESSAGE
        DB 00bh, 0c0h, 074h, 002h, 0ebh, 042h, 0f7h, 0c6h, 008h, 000h, 074h, 01ah, 016h, 08dh, 046h, 0ech ; 0x1670
        DB 050h, 06ah, 000h, 068h, 000h, 001h, 068h, 000h, 001h, 06ah, 003h ; 0x1680
        CALL    FAR PTR PEEKMESSAGE               ; 0x0143 9a +st3 -> USER.109 PEEKMESSAGE
        DB 00bh, 0c0h, 074h, 002h, 0ebh, 022h, 0f7h, 0c6h, 010h, 000h, 074h, 01ah, 016h, 08dh, 046h, 0ech ; 0x1690
        DB 050h, 06ah, 000h, 068h, 001h, 001h, 068h, 001h, 001h, 06ah, 003h ; 0x16a0
        CALL    FAR PTR PEEKMESSAGE               ; 0x0163 9a +st3 -> USER.109 PEEKMESSAGE
        DB 00bh, 0c0h, 074h, 002h, 0ebh, 002h, 0ebh, 003h, 0e9h, 07bh, 0ffh, 05fh, 05eh, 08dh, 066h, 0feh ; 0x16b0
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x16c0
FN16c4:
@Op35_16c4$qnv:                          ; = FN16C4 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x16c4
        DB 000h                                        ; 0x16d0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0189 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 002h, 089h, 046h ; 0x16d6
        DB 0fah, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 089h, 046h, 0fch, 066h, 083h, 03eh, 098h, 014h, 000h ; 0x16e0
        DB 074h, 021h, 0ffh, 036h, 09ah, 014h, 0ffh, 036h, 098h, 014h ; 0x16f0
        CALL    FAR PTR @Op20_0c3f$qnv            ; 0x01b2 9a +st3 -> (20,0x0c3f) X2942
        DB 083h                                        ; 0x16ff
        DB 0c4h, 004h, 08bh, 0f0h, 00bh, 0f6h, 074h, 00bh, 056h, 016h, 08dh, 046h, 0fah, 050h ; 0x1700
        CALL    FAR PTR SCREENTOCLIENT            ; 0x01c6 9a +st3 -> USER.29 SCREENTOCLIENT
        DB 0c4h, 05eh, 006h, 08bh, 046h, 0fah, 026h, 089h, 047h, 002h, 0c4h, 05eh, 006h ; 0x1713
        DB 08bh, 046h, 0fch, 026h, 089h, 007h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h, 09ah, 014h ; 0x1720
        DB 0ffh, 036h, 098h, 014h                      ; 0x1730
        CALL    FAR PTR @Op20_1192$qnv                 ; 0x1734 9a +st3 -> (20,0x1192) EMITTED
        DB 083h, 0c4h, 008h, 05eh, 08dh, 066h, 0feh    ; 0x1739
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1740
FN1744:
@Op35_1744$qnv:                          ; = FN1744 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x1744
        DB 000h                                        ; 0x1750
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0209 9a +st3 -> (1,0x41cb) X2942
        DB 033h, 0c0h, 089h, 046h, 0fah, 089h, 046h, 0fch, 016h, 08dh ; 0x1756
        DB 046h, 0fah, 050h, 00eh, 0e8h, 05dh, 0ffh, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 08bh, 046h, 0fch ; 0x1760; e8 -> 0x16c4 intra-cell
        DB 026h, 029h, 047h, 002h, 0c4h, 05eh, 006h, 08bh, 046h, 0fah, 026h, 029h, 007h, 08dh, 066h, 0feh ; 0x1770
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1780
FN1784:
@Op35_1784$qnv:                          ; = FN1784 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x1784
        DB 000h                                        ; 0x1790
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0249 9a +st3 -> (1,0x41cb) X2942
        DB 00eh, 0e8h, 089h, 0fdh, 016h, 08dh, 046h, 0fah, 050h ; 0x1796; e8 -> 0x1523 cross-cell
        CALL    FAR PTR GETCURSORPOS              ; 0x0257 9a +st3 -> USER.17 GETCURSORPOS
        DB 0c4h, 05eh, 006h, 08bh, 046h, 0fah, 026h, 089h, 047h, 002h, 0c4h, 05eh ; 0x17a4
        DB 006h, 08bh, 046h, 0fch, 026h, 089h, 007h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 003h ; 0x17b0; e8 -> 0x16c4 intra-cell
        DB 0ffh, 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x17c0
FN17cb:
@Op35_17cb$qnv:                          ; = FN17CB (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x17cb
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x17d0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x028f 9a +st3 -> (1,0x41cb) X2942
        DB 00eh, 0e8h, 043h, 0fdh                      ; 0x17dc; e8 -> 0x1523 cross-cell
        DB 0a0h, 055h, 08ch, 01fh, 05dh, 04dh, 0cbh    ; 0x17e0
FN17e7:
@Op35_17e7$qnv:                          ; = FN17E7 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x17e7
        DB 0d8h, 033h, 0c0h                            ; 0x17f0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02ab 9a +st3 -> (1,0x41cb) X2942
        DB 00eh, 0e8h, 0cfh, 0ffh, 01fh, 05dh, 04dh, 0cbh ; 0x17f8; e8 -> 0x17cb intra-cell
FN1800:
@Op35_1800$qnv:                          ; = FN1800 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1800
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02c4 9a +st3 -> (1,0x41cb) X2942
        DB 080h, 03eh, 056h, 08ch, 000h, 074h, 01fh, 00eh, 0e8h, 007h, 0fdh, 06ah, 000h ; 0x1811; e8 -> 0x1523 cross-cell
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x02d6 9a +st3 -> (35,0x1c0d) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_1c0d$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 083h, 0c4h, 002h, 0a8h, 080h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h ; 0x1823
        DB 0c0h, 01fh, 05dh, 04dh, 0cbh, 0ebh, 015h, 06ah, 001h ; 0x1830
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x02f1 9a +st3 -> (35,0x1c0d) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_1c0d$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 083h, 0c4h                                  ; 0x183e
        DB 002h, 0a8h, 080h, 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x1840
FN1850:
@Op35_1850$qnv:                          ; = FN1850 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1850
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0314 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 068h, 050h, 0c3h, 000h, 000h, 066h, 068h, 0bdh, 00bh, 000h, 000h, 066h, 0ffh, 076h ; 0x1861
        DB 006h                                        ; 0x1870
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x0329 9a +st3 -> (35,0x187d) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_187d$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 083h, 0c4h, 00ch, 01fh, 05dh, 04dh, 0cbh    ; 0x1876
FN187d:
@Op35_187d$qnv:                          ; = FN187D (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x187d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x1880
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0342 9a +st3 -> (1,0x41cb) X2942
        DB 066h                                        ; 0x188f
        DB 08bh, 046h, 006h, 066h, 02bh, 006h, 086h, 037h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 006h ; 0x1890
        DB 066h, 0a3h, 086h, 037h, 066h, 08bh, 046h, 0fah, 066h, 00fh, 0afh, 046h, 00ah, 066h, 001h, 006h ; 0x18a0
        DB 08ah, 037h, 066h, 0a1h, 08ah, 037h, 066h, 099h, 066h, 0f7h, 07eh, 00eh, 066h, 089h, 046h, 0f6h ; 0x18b0
        DB 066h, 08bh, 046h, 0f6h, 066h, 001h, 006h, 082h, 037h, 066h, 08bh, 046h, 0f6h, 066h, 00fh, 0afh ; 0x18c0
        DB 046h, 00eh, 066h, 029h, 006h, 08ah, 037h, 08bh, 016h, 084h, 037h, 0a1h, 082h, 037h, 08dh, 066h ; 0x18d0
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x18e0
FN18e5:
@Op35_18e5$qnv:                          ; = FN18E5 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x18e5
        DB 004h, 000h                                  ; 0x18f0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03aa 9a +st3 -> (1,0x41cb) X2942
        DB 083h, 03eh, 034h, 088h, 000h, 074h, 01dh, 066h, 06ah ; 0x18f7
        DB 032h, 066h, 06ah, 003h                      ; 0x1900
        CALL    FAR PTR @Op29_27fc$qnv            ; 0x03bc 9a +st3 -> (29,0x27fc) X2942
        DB 052h, 050h, 00eh, 0e8h, 06eh, 0ffh, 083h    ; 0x1909; e8 -> 0x187d intra-cell
        DB 0c4h, 00ch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ebh, 016h ; 0x1910
        CALL    FAR PTR GETTICKCOUNT              ; 0x03d3 9a +st3 -> USER.13 GETTICKCOUNT
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 0ffh, 076h, 0fah, 00eh, 0e8h, 022h, 0ffh, 083h, 0c4h ; 0x1920; e8 -> 0x1850 intra-cell
        DB 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1930
FN1938:
@Op35_1938$qnv:                          ; = FN1938 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1938
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x1940
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03fc 9a +st3 -> (1,0x41cb) X2942
        DB 033h, 0d2h, 0b8h, 00fh, 000h, 01fh, 05dh    ; 0x1949
        DB 04dh, 0cbh                                  ; 0x1950
FN1952:
@Op35_1952$qnv:                          ; = FN1952 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1952
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0416 9a +st3 -> (1,0x41cb) X2942
        DB 056h                                        ; 0x1963
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x041c 9a +st3 -> (35,0x1c3e) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_1c3e$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 08bh, 0f0h, 0c4h, 05eh, 006h, 066h, 033h    ; 0x1969
        DB 0c0h, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh ; 0x1970
        DB 006h, 066h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 007h, 0f7h, 0c6h, 000h ; 0x1980
        DB 001h, 074h, 008h, 0c4h, 05eh, 006h, 026h, 080h, 04fh, 006h, 080h, 0f7h, 0c6h, 000h, 002h, 074h ; 0x1990
        DB 008h, 0c4h, 05eh, 006h, 026h, 080h, 04fh, 007h, 001h, 0f7h, 0c6h, 000h, 004h, 074h, 008h, 0c4h ; 0x19a0
        DB 05eh, 006h, 026h, 080h, 04fh, 007h, 002h, 0f7h, 0c6h, 000h, 008h, 074h, 008h, 0c4h, 05eh, 006h ; 0x19b0
        DB 026h, 080h, 04fh, 007h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x19c0

SEG35C  ENDS
        END
