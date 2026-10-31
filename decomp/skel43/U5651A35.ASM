; U5651A35.ASM - UNLOCK.EXE ord-35 cell [0x1565,0x1a35) (1232 B of 7218; seg 35 gid 0x1110, relay band; the U-side chain, correspondence by chain index).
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
; zone md5 78762564d62ba2f4af5d950ebf0bfa85 fixups 36 span 1232 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x74, (11,*) x3, (12,*) x11, (17,*) x3, (18,*) x8, (19,*) x1, (20,*) x7, (21,*) x3, (22,*) x7, (25,*) x2, (29,*) x8, (36,*) x1, (37,*) x3, (38,*) x10, (39,*) x1, (4,*) x1, (6,*) x1, (8,*) x6, (IMP,*) x73 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op35_* set (x20)); IMP:x73 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; 14 self 9a far-call seats: FIXUPPs LANDED by ext35fix.py (readout 025; the fold law defeated the EMITTED route - G1-plus5 0-B + BandDrift43-117 - and every explicit loc3 form at a 9a prebyte; the landing rides the TLINK /f inhibitor + the fd02 disp16=+1 compensation); st5 x5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG35C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB3D pad was - between the SEG34C cells and the SEG36C cells; ticket 001-exe-w10a, the S43PB3D retirement - SEG35C was its only coverage since the W-8 split; DEF ordinal 35 by first appearance); BYTE SEGDEF at the 0x1565 start; mints 15 (the relay mint law: every walked fn start of this side; the EXT43 @Op35_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   GETASYNCKEYSTATE:FAR
        EXTRN   GETCURSORPOS:FAR
        EXTRN   GETKEYSTATE:FAR
        EXTRN   GETTICKCOUNT:FAR
        EXTRN   PEEKMESSAGE:FAR
        EXTRN   SCREENTOCLIENT:FAR
        EXTRN   SWAPMOUSEBUTTON:FAR

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op20_0c3f$qnv:FAR
        EXTRN   @Op20_1192$qnv:FAR
        EXTRN   @Op29_27fc$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR
        EXTRN   @Op35_1bf6$qnv:FAR
        EXTRN   @Op35_1bc5$qnv:FAR

        PUBLIC  @Op35_1565$qnv
        PUBLIC  @Op35_1592$qnv
        PUBLIC  @Op35_15bf$qnv
        PUBLIC  @Op35_167c$qnv
        PUBLIC  @Op35_16fc$qnv
        PUBLIC  @Op35_173c$qnv
        PUBLIC  @Op35_1783$qnv
        PUBLIC  @Op35_179f$qnv
        PUBLIC  @Op35_17b8$qnv
        PUBLIC  @Op35_1808$qnv
        PUBLIC  @Op35_1835$qnv
        PUBLIC  @Op35_189d$qnv
        PUBLIC  @Op35_18f0$qnv
        PUBLIC  @Op35_190a$qnv
        PUBLIC  @Op35_1982$qnv

SEG35C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG35C

FN1565:
@Op35_1565$qnv:                          ; = FN1565 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x1565
        DB 012h, 000h                                  ; 0x1570
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 016h, 08dh, 046h, 0ech, 050h, 06ah, 000h, 068h, 001h ; 0x1577
        DB 002h, 068h, 001h, 002h, 06ah, 000h          ; 0x1580
        CALL    FAR PTR PEEKMESSAGE               ; 0x0022 9a +st3 -> USER.109 PEEKMESSAGE
        DB 08dh, 066h, 0feh, 01fh, 05dh                ; 0x158b
        DB 04dh, 0cbh                                  ; 0x1590
FN1592:
@Op35_1592$qnv:                          ; = FN1592 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 012h, 000h ; 0x1592
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x003b 9a +st3 -> (1,0x41cb) X2942
        DB 016h, 08dh, 046h, 0ech, 050h, 06ah, 000h, 068h, 001h, 002h, 068h, 001h ; 0x15a4
        DB 002h, 06ah, 001h                            ; 0x15b0
        CALL    FAR PTR PEEKMESSAGE               ; 0x004f 9a +st3 -> USER.109 PEEKMESSAGE
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x15b8
FN15bf:
@Op35_15bf$qnv:                          ; = FN15BF (the SEG35C wiring public, relay mint law)
        DB 08ch                                        ; 0x15bf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 012h, 000h ; 0x15c0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0068 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 076h, 006h, 08bh, 07eh, 008h, 00bh, 0ffh, 074h, 011h, 057h, 01eh, 068h ; 0x15d1
        DB 0b9h, 02fh, 01eh, 068h, 0a0h, 02fh          ; 0x15e0
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x15e6 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 0f7h, 0c6h                ; 0x15eb
        DB 002h, 000h, 074h, 01ah, 016h, 08dh, 046h, 0ech, 050h, 06ah, 000h, 068h, 001h, 002h, 068h, 001h ; 0x15f0
        DB 002h, 06ah, 003h                            ; 0x1600
        CALL    FAR PTR PEEKMESSAGE               ; 0x009f 9a +st3 -> USER.109 PEEKMESSAGE
        DB 00bh, 0c0h, 074h, 002h, 0ebh, 062h, 0f7h, 0c6h ; 0x1608
        DB 004h, 000h, 074h, 01ah, 016h, 08dh, 046h, 0ech, 050h, 06ah, 000h, 068h, 002h, 002h, 068h, 002h ; 0x1610
        DB 002h, 06ah, 003h                            ; 0x1620
        CALL    FAR PTR PEEKMESSAGE               ; 0x00bf 9a +st3 -> USER.109 PEEKMESSAGE
        DB 00bh, 0c0h, 074h, 002h, 0ebh, 042h, 0f7h, 0c6h ; 0x1628
        DB 008h, 000h, 074h, 01ah, 016h, 08dh, 046h, 0ech, 050h, 06ah, 000h, 068h, 000h, 001h, 068h, 000h ; 0x1630
        DB 001h, 06ah, 003h                            ; 0x1640
        CALL    FAR PTR PEEKMESSAGE               ; 0x00df 9a +st3 -> USER.109 PEEKMESSAGE
        DB 00bh, 0c0h, 074h, 002h, 0ebh, 022h, 0f7h, 0c6h ; 0x1648
        DB 010h, 000h, 074h, 01ah, 016h, 08dh, 046h, 0ech, 050h, 06ah, 000h, 068h, 001h, 001h, 068h, 001h ; 0x1650
        DB 001h, 06ah, 003h                            ; 0x1660
        CALL    FAR PTR PEEKMESSAGE               ; 0x00ff 9a +st3 -> USER.109 PEEKMESSAGE
        DB 00bh, 0c0h, 074h, 002h, 0ebh, 002h, 0ebh, 003h ; 0x1668
        DB 0e9h, 07bh, 0ffh, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1670
FN167c:
@Op35_167c$qnv:                          ; = FN167C (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x167c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1680
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0125 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 0c4h                                  ; 0x168e
        DB 05eh, 006h, 026h, 08bh, 047h, 002h, 089h, 046h, 0fah, 0c4h, 05eh, 006h, 026h, 08bh, 007h, 089h ; 0x1690
        DB 046h, 0fch, 066h, 083h, 03eh, 08ch, 00dh, 000h, 074h, 021h, 0ffh, 036h, 08eh, 00dh, 0ffh, 036h ; 0x16a0
        DB 08ch, 00dh                                  ; 0x16b0
        CALL    FAR PTR @Op20_0c3f$qnv            ; 0x014e 9a +st3 -> (20,0x0c3f) X2942
        DB 083h, 0c4h, 004h, 08bh, 0f0h, 00bh, 0f6h, 074h, 00bh ; 0x16b7
        DB 056h, 016h, 08dh, 046h, 0fah, 050h          ; 0x16c0
        CALL    FAR PTR SCREENTOCLIENT            ; 0x0162 9a +st3 -> USER.29 SCREENTOCLIENT
        DB 0c4h, 05eh, 006h, 08bh, 046h                ; 0x16cb
        DB 0fah, 026h, 089h, 047h, 002h, 0c4h, 05eh, 006h, 08bh, 046h, 0fch, 026h, 089h, 007h, 0ffh, 076h ; 0x16d0
        DB 008h, 0ffh, 076h, 006h, 0ffh, 036h, 08eh, 00dh, 0ffh, 036h, 08ch, 00dh ; 0x16e0
        CALL    FAR PTR @Op20_1192$qnv                 ; 0x16ec 9a +st3 -> (20,0x1192) EMITTED
        DB 083h, 0c4h, 008h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x16f1
FN16fc:
@Op35_16fc$qnv:                          ; = FN16FC (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x16fc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1700
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01a5 9a +st3 -> (1,0x41cb) X2942
        DB 033h, 0c0h                                  ; 0x170e
        DB 089h, 046h, 0fah, 089h, 046h, 0fch, 016h, 08dh, 046h, 0fah, 050h, 00eh, 0e8h, 05dh, 0ffh, 083h ; 0x1710; e8 -> 0x167c intra-cell
        DB 0c4h, 004h, 0c4h, 05eh, 006h, 08bh, 046h, 0fch, 026h, 029h, 047h, 002h, 0c4h, 05eh, 006h, 08bh ; 0x1720
        DB 046h, 0fah, 026h, 029h, 007h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1730
FN173c:
@Op35_173c$qnv:                          ; = FN173C (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x173c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x1740
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01e5 9a +st3 -> (1,0x41cb) X2942
        DB 00eh, 0e8h                                  ; 0x174e; e8 -> 0x14db cross-cell
        DB 089h, 0fdh, 016h, 08dh, 046h, 0fah, 050h    ; 0x1750
        CALL    FAR PTR GETCURSORPOS              ; 0x01f3 9a +st3 -> USER.17 GETCURSORPOS
        DB 0c4h, 05eh, 006h, 08bh                      ; 0x175c
        DB 046h, 0fah, 026h, 089h, 047h, 002h, 0c4h, 05eh, 006h, 08bh, 046h, 0fch, 026h, 089h, 007h, 0ffh ; 0x1760
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 003h, 0ffh, 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh ; 0x1770; e8 -> 0x167c intra-cell
        DB 05dh, 04dh, 0cbh                            ; 0x1780
FN1783:
@Op35_1783$qnv:                          ; = FN1783 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1783
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x022b 9a +st3 -> (1,0x41cb) X2942
        DB 00eh, 0e8h, 043h, 0fdh, 0a0h, 03dh, 083h, 01fh, 05dh, 04dh, 0cbh ; 0x1794; e8 -> 0x14db cross-cell
FN179f:
@Op35_179f$qnv:                          ; = FN179F (the SEG35C wiring public, relay mint law)
        DB 08ch                                        ; 0x179f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x17a0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0247 9a +st3 -> (1,0x41cb) X2942
        DB 00eh, 0e8h, 0cfh, 0ffh, 01fh, 05dh, 04dh, 0cbh ; 0x17b0; e8 -> 0x1783 intra-cell
FN17b8:
@Op35_17b8$qnv:                          ; = FN17B8 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x17b8
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x17c0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0260 9a +st3 -> (1,0x41cb) X2942
        DB 080h, 03eh, 03eh, 083h, 000h, 074h, 01fh    ; 0x17c9
        DB 00eh, 0e8h, 007h, 0fdh, 06ah, 000h          ; 0x17d0; e8 -> 0x14db cross-cell
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x0272 9a +st3 -> (35,0x1bc5) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_1bc5$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 083h, 0c4h, 002h, 0a8h, 080h                ; 0x17db
        DB 075h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh, 0ebh, 015h, 06ah ; 0x17e0
        DB 001h                                        ; 0x17f0
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x028d 9a +st3 -> (35,0x1bc5) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_1bc5$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 083h, 0c4h, 002h, 0a8h, 080h, 075h, 005h, 0b8h, 001h, 000h ; 0x17f6
        DB 0ebh, 002h, 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh ; 0x1800
FN1808:
@Op35_1808$qnv:                          ; = FN1808 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1808
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x1810
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02b0 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 068h, 050h, 0c3h, 000h, 000h, 066h    ; 0x1819
        DB 068h, 0bdh, 00bh, 000h, 000h, 066h, 0ffh, 076h, 006h ; 0x1820
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x02c5 9a +st3 -> (35,0x1835) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_1835$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 083h, 0c4h                                  ; 0x182e
        DB 00ch, 01fh, 05dh, 04dh, 0cbh                ; 0x1830
FN1835:
@Op35_1835$qnv:                          ; = FN1835 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x1835
        DB 008h, 000h                                  ; 0x1840
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02de 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 08bh, 046h, 006h, 066h, 02bh, 006h, 098h, 02fh ; 0x1847
        DB 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 006h, 066h, 0a3h, 098h, 02fh, 066h, 08bh, 046h, 0fah ; 0x1850
        DB 066h, 00fh, 0afh, 046h, 00ah, 066h, 001h, 006h, 09ch, 02fh, 066h, 0a1h, 09ch, 02fh, 066h, 099h ; 0x1860
        DB 066h, 0f7h, 07eh, 00eh, 066h, 089h, 046h, 0f6h, 066h, 08bh, 046h, 0f6h, 066h, 001h, 006h, 094h ; 0x1870
        DB 02fh, 066h, 08bh, 046h, 0f6h, 066h, 00fh, 0afh, 046h, 00eh, 066h, 029h, 006h, 09ch, 02fh, 08bh ; 0x1880
        DB 016h, 096h, 02fh, 0a1h, 094h, 02fh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1890
FN189d:
@Op35_189d$qnv:                          ; = FN189D (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h                            ; 0x189d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x18a0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0346 9a +st3 -> (1,0x41cb) X2942
        DB 083h                                        ; 0x18af
        DB 03eh, 01ch, 07fh, 000h, 074h, 01dh, 066h, 06ah, 032h, 066h, 06ah, 003h ; 0x18b0
        CALL    FAR PTR @Op29_27fc$qnv            ; 0x0358 9a +st3 -> (29,0x27fc) X2942
        DB 052h, 050h, 00eh, 0e8h, 06eh, 0ffh, 083h, 0c4h, 00ch, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x18c1; e8 -> 0x1835 intra-cell
        DB 0cbh, 0ebh, 016h                            ; 0x18d0
        CALL    FAR PTR GETTICKCOUNT              ; 0x036f 9a +st3 -> USER.13 GETTICKCOUNT
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 0ffh ; 0x18d8
        DB 076h, 0fah, 00eh, 0e8h, 022h, 0ffh, 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x18e0; e8 -> 0x1808 intra-cell
FN18f0:
@Op35_18f0$qnv:                          ; = FN18F0 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x18f0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0398 9a +st3 -> (1,0x41cb) X2942
        DB 033h, 0d2h, 0b8h, 00fh, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x1901
FN190a:
@Op35_190a$qnv:                          ; = FN190A (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x190a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x1910
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x03b2 9a +st3 -> (1,0x41cb) X2942
        DB 056h                                        ; 0x191b
        DB      09ah, 0ffh, 0ffh, 000h, 000h   ; 0x03b8 9a +st3 -> (35,0x1bf6) X2942 (BandDrift43-117: was CALL FAR PTR @Op35_1bf6$qnv; iso placeholder; ROW LANDED by ext35fix.py loc3 sidecar (readout 025: TLINK /f + fd02 EXT+disp16=+1))
        DB 08bh, 0f0h, 0c4h, 05eh, 006h, 066h, 033h, 0c0h, 066h, 026h, 089h, 047h, 00ch, 0c4h, 05eh ; 0x1921
        DB 006h, 066h, 026h, 089h, 047h, 008h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 004h, 0c4h, 05eh ; 0x1930
        DB 006h, 066h, 026h, 089h, 007h, 0f7h, 0c6h, 000h, 001h, 074h, 008h, 0c4h, 05eh, 006h, 026h, 080h ; 0x1940
        DB 04fh, 006h, 080h, 0f7h, 0c6h, 000h, 002h, 074h, 008h, 0c4h, 05eh, 006h, 026h, 080h, 04fh, 007h ; 0x1950
        DB 001h, 0f7h, 0c6h, 000h, 004h, 074h, 008h, 0c4h, 05eh, 006h, 026h, 080h, 04fh, 007h, 002h, 0f7h ; 0x1960
        DB 0c6h, 000h, 008h, 074h, 008h, 0c4h, 05eh, 006h, 026h, 080h, 04fh, 007h, 004h, 05eh, 01fh, 05dh ; 0x1970
        DB 04dh, 0cbh                                  ; 0x1980
FN1982:
@Op35_1982$qnv:                          ; = FN1982 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x1982
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x042b 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 076h, 006h, 056h          ; 0x1994
        CALL    FAR PTR GETASYNCKEYSTATE          ; 0x0436 9a +st3 -> USER.249 GETASYNCKEYSTATE
        DB 08bh                                        ; 0x199f
        DB 0f8h, 080h, 07eh, 00ah, 000h, 074h, 033h, 083h, 0feh, 001h, 074h, 005h, 083h, 0feh, 002h, 075h ; 0x19a0
        DB 029h, 06ah, 000h                            ; 0x19b0
        CALL    FAR PTR SWAPMOUSEBUTTON           ; 0x044f 9a +st3 -> USER.186 SWAPMOUSEBUTTON
        DB 089h, 046h, 0fch, 083h, 07eh, 0fch, 000h, 074h ; 0x19b8
        DB 019h, 06ah, 001h                            ; 0x19c0
        CALL    FAR PTR SWAPMOUSEBUTTON           ; 0x045f 9a +st3 -> USER.186 SWAPMOUSEBUTTON
        DB 083h, 0feh, 001h, 075h, 005h, 0beh, 002h, 000h ; 0x19c8
        DB 0ebh, 008h, 083h, 0feh, 002h, 075h, 003h, 0beh, 001h, 000h, 00bh, 0f6h, 07ch, 04ch, 081h, 0feh ; 0x19d0
        DB 0ffh, 000h, 07fh, 046h, 0f6h, 084h, 03fh, 083h, 002h, 075h, 014h, 056h ; 0x19e0
        CALL    FAR PTR GETKEYSTATE               ; 0x0488 9a +st3 -> USER.106 GETKEYSTATE
        DB 089h, 046h, 0fch, 08ah, 046h, 0fch, 00ch, 002h, 088h, 084h, 03fh, 083h, 0ebh, 022h, 0f7h ; 0x19f1
        DB 0c7h, 001h, 000h, 074h, 005h, 080h, 0b4h, 03fh, 083h, 001h, 08ah, 084h, 03fh, 083h, 0b4h, 000h ; 0x1a00
        DB 025h, 001h, 000h, 089h, 046h, 0fch, 0f7h, 0c7h, 080h, 080h, 074h, 005h, 081h, 04eh, 0fch, 000h ; 0x1a10
        DB 080h, 080h, 07eh, 008h, 000h, 074h, 003h, 08bh, 07eh, 0fch, 08bh, 0c7h, 05fh, 05eh, 08dh, 066h ; 0x1a20
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x1a30

SEG35C  ENDS
        END
