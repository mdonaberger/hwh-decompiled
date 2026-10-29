; U3C2189A.ASM - UNLOCK.EXE ord-1 _TEXT band cell [0x13c2,0x189a) (1240 B
;         of 21366; band [0x09f7,0x5376) after the 2551-B C0W head; the
;         U-side chain, correspondence by chain index).
; ; BAND TWIN (re-measured this round, the exe_twin.py law + gt_f3b.py):
;         len 21,366 / 21,366 (delta +0, NO staircase - span and fixup
;         SITE tables equal per side); band fixups 355/355 sites EQUAL;
;         754 B differ in-band (737 outside fixup windows, in 199 small
;         in-place clusters) - PER-SIDE CELLS; the single fixup TARGET
;         diff: site 0x3f1c -> (43,0x4bb2) H / (43,0x43b4) U (DGROUP debt,
;         rides RAW).
; H bodies from HH16 bytes, U bodies from UNLOCK bytes (per-side cells,
;         DB-verbatim from each binary's own iso window; EMITTED
;         cross-segment rows carry that side's targets - the EXT43 union
;         covers H u U).
; Band census: band fn starts 148/148 EQUAL (seg total 157/157, 9
;         head-region); band fixups 355 H / 355 U; by-stype H st2 11 / st3
;         105 / st5 239; U st2 11 / st3 105 / st5 239. THE BAND LAW:
;         per-side cells + the zone gate (head + band = [0,21366) exact).
; zone md5 711c13ec1b58cc2018f5a99f725fa86a fixups 10 span 1240 B
; DEBT CLASSES (UNL side, band window): st3 -> (40,*) x31, (41,*) x2
;         (neighbor providers = the wired SEG40C/SEG41C cells + the
;         new-scaffold list in the demand JSON); IMP:x251 -> @OpIMP
;         umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB
;         rows); st2 x11 + st5 x239 imm/base lits ride RAW (target-true,
;         EXE DGROUP cutover rebind); ; ZERO self 9a far-calls in the band
;         (no fold sites)
; WIRING (CEO round, ticket 007-exe-f3-1): TASM /ml /t; the cell FOLDS
;         into _TEXT (directive identical to C0W's RULES.ASI law and
;         EXT43's; no inter-module pad, EXT43 proved at the odd 0x09f7
;         boundary); RSP graft in the cell-run before EXT43.OBJ; mints 22
;         (the band mint law: every walked fn start of this side in-band;
;         shadowed @Op1_* scaffolds retire per the demand JSON).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only;
;         gated by obj_gate.py --asm (TASM-truth). Ticket 007-exe-f3-1,
;         org run 20261027-1100, lane ExeF3. THE BAND LAW: per-side
;         cells folding into the C0W-head _TEXT segment (the EXT43
;         fold precedent, no inter-module pad); the head zone
;         [0,0x09f7) is C0W/DGMAIN/DGD scope, probe-closed. NO
;         wiring, NO BOOT (CEO round applies the RSP graft).

        .286


        EXTRN   @Op40_0060$qnv:FAR
        EXTRN   @Op40_01b9$qnv:FAR
        EXTRN   GETMODULEHANDLE:FAR
        EXTRN   GETPROCADDRESS:FAR

        PUBLIC  @Op1_13c2$qnv
        PUBLIC  @Op1_13e8$qnv
        PUBLIC  @Op1_1410$qnv
        PUBLIC  @Op1_1436$qnv
        PUBLIC  @Op1_148f$qnv
        PUBLIC  @Op1_14b6$qnv
        PUBLIC  @Op1_14db$qnv
        PUBLIC  @Op1_14f8$qnv
        PUBLIC  @Op1_15d2$qnv
        PUBLIC  @Op1_153a$qnv
        PUBLIC  @Op1_156c$qnv
        PUBLIC  @Op1_1598$qnv
        PUBLIC  @Op1_15dc$qnv
        PUBLIC  @Op1_1600$qnv
        PUBLIC  @Op1_1634$qnv
        PUBLIC  @Op1_16a2$qnv
        PUBLIC  @Op1_1767$qnv
        PUBLIC  @Op1_178c$qnv
        PUBLIC  @Op1_17ab$qnv
        PUBLIC  @Op1_17ca$qnv
        PUBLIC  @Op1_17e9$qnv
        PUBLIC  @Op1_1808$qnv
        PUBLIC  @Op1_1827$qnv
        PUBLIC  @Op1_185a$qnv

_TEXT  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

FN13c2:
@Op1_13c2$qnv:                          ; = FN13C2 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 08ch, 0dah, 0c4h, 07eh, 006h, 0c5h, 076h, 00ah ; 0x13c2
        DB 08bh, 04eh, 00eh, 0d1h, 0e9h, 0fch, 0f3h, 0a5h, 073h, 001h, 0a4h, 08eh, 0dah, 08bh, 056h, 008h ; 0x13d0
        DB 08bh, 046h, 006h, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x13e0
FN13e8:
@Op1_13e8$qnv:                          ; = FN13E8 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0c4h, 07eh ; 0x13e8
        DB 006h, 08bh, 04eh, 00ah, 08ah, 046h, 00ch, 08ah, 0e0h, 0fch, 0f7h, 0c7h, 001h, 000h, 074h, 004h ; 0x13f0
        DB 0e3h, 009h, 0aah, 049h, 0d1h, 0e9h, 0f3h, 0abh, 073h, 001h, 0aah, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x1400
FN1410:
@Op1_1410$qnv:                          ; = FN1410 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 08ah, 046h, 00ah, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 008h ; 0x1410
; e8 -> 0x13e8 intra-cell (from 0x1420)
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0c1h, 0ffh, 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h ; 0x1420
        DB 05fh, 05eh, 05dh, 04dh, 0cbh, 000h          ; 0x1430
FN1436:
@Op1_1436$qnv:                          ; = FN1436 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 01eh, 08bh, 04eh, 00ch ; 0x1436
        DB 08bh, 05eh, 00ah, 08bh, 056h, 008h, 08bh, 046h, 006h, 03bh, 0d1h, 077h, 00ch, 072h, 004h, 03bh ; 0x1440
        DB 0c3h, 073h, 006h, 0fdh, 0b8h, 001h, 000h, 0ebh, 003h, 0fch, 033h, 0c0h, 0c5h, 076h, 006h, 0c4h ; 0x1450
        DB 07eh, 00ah, 08bh, 04eh, 00eh, 00bh, 0c0h, 074h, 006h, 003h, 0f1h, 04eh, 003h, 0f9h, 04fh, 0f7h ; 0x1460
        DB 0c7h, 001h, 000h, 074h, 004h, 0e3h, 011h, 0a4h, 049h, 02bh, 0f0h, 02bh, 0f8h, 0d1h, 0e9h, 0f3h ; 0x1470
        DB 0a5h, 073h, 005h, 003h, 0f0h, 003h, 0f8h, 0a4h, 0fch, 01fh, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x1480
FN148f:
@Op1_148f$qnv:                          ; = FN148F (the ord-1 band wiring public, the band mint law)
        DB 045h                                        ; 0x148f
        DB 055h, 08bh, 0ech, 056h, 057h, 0ffh, 076h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h ; 0x1490
; e8 -> 0x1436 intra-cell (from 0x14a0)
        DB 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h, 08eh, 0ffh, 083h, 0c4h, 00ah, 08bh, 056h, 008h, 08bh, 046h ; 0x14a0
        DB 006h, 05fh, 05eh, 05dh, 04dh, 0cbh          ; 0x14b0
FN14b6:
@Op1_14b6$qnv:                          ; = FN14B6 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0fch, 01eh, 0c4h, 07eh ; 0x14b6
        DB 006h, 08bh, 0d7h, 032h, 0c0h, 0b9h, 0ffh, 0ffh, 0f2h, 0aeh, 006h, 08dh, 075h, 0ffh, 0c4h, 07eh ; 0x14c0
        DB 00ah, 0b9h, 0ffh, 0ffh, 0f2h, 0aeh, 0f7h, 0d1h, 02bh, 0f9h, 006h ; 0x14d0
@Op1_14db$qnv:                           ; = iso 0x14db (the 017 §2.2 label-round Tier B public)
        DB 01fh, 007h, 087h, 0f7h, 0f7h ; 0x14db
        DB 0c6h, 001h, 000h, 074h, 002h, 0a4h, 049h, 0d1h, 0e9h, 0f3h, 0a5h, 073h, 001h, 0a4h, 092h, 08ch ; 0x14e0
        DB 0c2h, 01fh, 05fh, 05eh, 05dh, 04dh, 0cbh, 000h ; 0x14f0
FN14f8:
@Op1_14f8$qnv:                          ; = FN14F8 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0fch, 01eh ; 0x14f8
        DB 0c5h, 076h, 006h, 08ah, 05eh, 00ah, 0f7h, 0c6h, 001h, 000h, 074h, 009h, 0ach, 03ah, 0c3h, 074h ; 0x1500
        DB 01ch, 022h, 0c0h, 074h, 011h, 0adh, 03ah, 0c3h, 074h, 014h, 022h, 0c0h, 074h, 008h, 03ah, 0e3h ; 0x1510
        DB 074h, 00bh, 022h, 0e4h, 075h, 0efh, 01fh, 033h, 0d2h, 033h, 0c0h, 0ebh, 007h, 046h, 08dh, 044h ; 0x1520
        DB 0feh, 08ch, 0dah, 01fh, 05fh, 05eh, 05dh, 04dh, 0cbh, 000h ; 0x1530
FN153a:
@Op1_153a$qnv:                          ; = FN153A (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h          ; 0x153a
        DB 08ch, 0dah, 0fch, 033h, 0c0h, 08bh, 0d8h, 0c4h, 07eh, 00ah, 08bh, 0f7h, 032h, 0c0h, 0b9h, 0ffh ; 0x1540
        DB 0ffh, 0f2h, 0aeh, 0f7h, 0d1h, 08bh, 0feh, 0c5h, 076h, 006h, 0f3h, 0a6h, 08ah, 044h, 0ffh, 026h ; 0x1550
        DB 08ah, 05dh, 0ffh, 02bh, 0c3h, 08eh, 0dah, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x1560
FN156c:
@Op1_156c$qnv:                          ; = FN156C (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech                      ; 0x156c
        DB 056h, 057h, 0fch, 0c4h, 07eh, 00ah, 08bh, 0f7h, 032h, 0c0h, 0b9h, 0ffh, 0ffh, 0f2h, 0aeh, 0f7h ; 0x1570
        DB 0d1h, 01eh, 08ch, 0c0h, 08eh, 0d8h, 0c4h, 07eh, 006h, 0f3h, 0a4h, 01fh, 08bh, 056h, 008h, 08bh ; 0x1580
        DB 046h, 006h, 05fh, 05eh, 05dh, 04dh, 0cbh, 000h ; 0x1590
FN1598:
@Op1_1598$qnv:                          ; = FN1598 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 08ch, 0dah ; 0x1598
        DB 0fch, 0c5h, 076h, 006h, 0c4h, 07eh, 00ah, 033h, 0c0h, 08bh, 0d8h, 0b9h, 07ah, 061h, 0ach, 026h ; 0x15a0
        DB 08ah, 01dh, 00ah, 0c0h, 074h, 01ch, 0aeh, 074h, 0f5h, 03ah, 0c5h, 072h, 006h, 03ah, 0c1h, 077h ; 0x15b0
        DB 002h, 02ch, 020h, 03ah, 0ddh, 072h, 007h, 03ah, 0d9h, 077h, 003h, 080h, 0ebh, 020h, 03ah, 0c3h ; 0x15c0
        DB 074h, 0dch ; 0x15d0
@Op1_15d2$qnv:                           ; = iso 0x15d2 (the 017 §2.2 label-round Tier B public)
        DB 02bh, 0c3h, 08eh, 0dah, 05fh, 05eh, 05dh, 04dh, 0cbh, 000h ; 0x15d2
FN15dc:
@Op1_15dc$qnv:                          ; = FN15DC (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech                      ; 0x15dc
        DB 056h, 057h, 0c4h, 07eh, 006h, 033h, 0c0h, 03bh, 046h, 008h, 075h, 004h, 03bh, 0c7h, 074h, 00ah ; 0x15e0
        DB 0fch, 0b9h, 0ffh, 0ffh, 0f2h, 0aeh, 091h, 0f7h, 0d0h, 048h, 05fh, 05eh, 05dh, 04dh, 0cbh, 000h ; 0x15f0
FN1600:
@Op1_1600$qnv:                          ; = FN1600 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0fch, 0c4h, 07eh, 00ah, 08bh, 0f7h, 032h, 0c0h, 08bh, 05eh ; 0x1600
        DB 00eh, 08bh, 0cbh, 0f2h, 0aeh, 02bh, 0d9h, 01eh, 08ch, 0c7h, 08eh, 0dfh, 0c4h, 07eh, 006h, 087h ; 0x1610
        DB 0cbh, 0f3h, 0a4h, 08bh, 0cbh, 0f3h, 0aah, 01fh, 08bh, 056h, 008h, 08bh, 046h, 006h, 05fh, 05eh ; 0x1620
        DB 05dh, 04dh, 0cbh, 000h                      ; 0x1630
FN1634:
@Op1_1634$qnv:                          ; = FN1634 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0c4h, 05eh, 00ah, 026h, 080h, 03fh ; 0x1634
        DB 000h, 075h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0ebh, 052h, 01eh, 0fch, 0c4h, 07eh, 006h ; 0x1640
        DB 006h, 08bh, 0dfh, 033h, 0c0h, 0b9h, 0ffh, 0ffh, 0f2h, 0aeh, 0f7h, 0d1h, 087h, 0cah, 0c4h, 07eh ; 0x1650
        DB 00ah, 006h, 08bh, 0efh, 033h, 0c0h, 0b9h, 0ffh, 0ffh, 0f2h, 0aeh, 041h, 0f7h, 0d1h, 01fh, 007h ; 0x1660
        DB 08bh, 0f5h, 0ach, 087h, 0fbh, 087h, 0cah, 0f2h, 0aeh, 08bh, 0dfh, 075h, 004h, 03bh, 0cah, 073h ; 0x1670
        DB 009h, 033h, 0dbh, 08eh, 0c3h, 0bbh, 001h, 000h, 0ebh, 00dh, 087h, 0cah, 0e3h, 009h, 08bh, 0c1h ; 0x1680
        DB 049h, 0f3h, 0a6h, 08bh, 0c8h, 075h, 0d9h, 01fh, 08bh, 0c3h, 048h, 08ch, 0c2h, 05fh, 05eh, 05dh ; 0x1690
        DB 04dh, 0cbh                                  ; 0x16a0
FN16a2:
@Op1_16a2$qnv:                          ; = FN16A2 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 002h, 056h, 057h, 01eh, 068h, 03eh, 039h ; 0x16a2
        CALL    FAR PTR GETMODULEHANDLE          ; 0x16af 9a +st3 -> KERNEL.2f RELIT (step 2b; was REVERT2LIT)
        DB 089h, 046h, 0feh, 083h, 07eh, 0feh, 000h, 075h, 003h, 0e9h, 094h, 000h ; 0x16b4
        DB 0ffh, 076h, 0feh, 01eh, 068h, 045h, 039h    ; 0x16c0
        CALL    FAR PTR GETPROCADDRESS           ; 0x16c7 9a +st3 -> KERNEL.32 RELIT (step 2b; was REVERT2LIT)
        DB 089h, 016h, 000h, 085h                      ; 0x16cc
        DB 0a3h, 0feh, 084h, 0ffh, 076h, 0feh, 01eh, 068h, 051h, 039h ; 0x16d0
        CALL    FAR PTR GETPROCADDRESS           ; 0x16da 9a +st3 -> KERNEL.32 RELIT (step 2b; was REVERT2LIT)
        DB 089h                                        ; 0x16df
        DB 016h, 004h, 085h, 0a3h, 002h, 085h, 0ffh, 076h, 0feh, 01eh, 068h, 05ch, 039h ; 0x16e0
        CALL    FAR PTR GETPROCADDRESS           ; 0x16ed 9a +st3 -> KERNEL.32 RELIT (step 2b; was REVERT2LIT)
        DB 089h, 016h, 008h, 085h, 0a3h, 006h, 085h, 0ffh, 076h, 0feh, 01eh, 068h, 067h, 039h ; 0x16f2
        CALL    FAR PTR GETPROCADDRESS           ; 0x1700 9a +st3 -> KERNEL.32 RELIT (step 2b; was REVERT2LIT)
        DB 089h, 016h, 00ch, 085h, 0a3h, 00ah, 085h, 0ffh, 076h, 0feh, 01eh ; 0x1705
        DB 068h, 074h, 039h                            ; 0x1710
        CALL    FAR PTR GETPROCADDRESS           ; 0x1713 9a +st3 -> KERNEL.32 RELIT (step 2b; was REVERT2LIT)
        DB 089h, 016h, 010h, 085h, 0a3h, 00eh, 085h, 0a1h ; 0x1718
        DB 0feh, 084h, 00bh, 006h, 000h, 085h, 074h, 024h, 0a1h, 002h, 085h, 00bh, 006h, 004h, 085h, 074h ; 0x1720
        DB 01bh, 0a1h, 006h, 085h, 00bh, 006h, 008h, 085h, 074h, 012h, 0a1h, 00ah, 085h, 00bh, 006h, 00ch ; 0x1730
        DB 085h, 074h, 009h, 0a1h, 00eh, 085h, 00bh, 006h, 010h, 085h, 075h, 016h, 06ah, 0ffh, 01eh, 068h ; 0x1740
        DB 081h, 039h, 0ebh, 006h, 06ah, 0ffh, 01eh, 068h, 0aah, 039h, 090h, 00eh, 0e8h, 033h, 038h, 083h ; 0x1750
        DB 0c4h, 006h, 05fh, 05eh, 0c9h, 04dh, 0cbh    ; 0x1760
FN1767:
@Op1_1767$qnv:                          ; = FN1767 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0a1h, 0feh, 084h ; 0x1767
; e8 -> 0x16a2 intra-cell (from 0x1770)
        DB 00bh, 006h, 000h, 085h, 075h, 004h, 00eh, 0e8h, 028h, 0ffh, 0ffh, 076h, 006h, 0ffh, 076h, 00ah ; 0x1770
        DB 0ffh, 076h, 008h, 0ffh, 01eh, 0feh, 084h, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x1780
FN178c:
@Op1_178c$qnv:                          ; = FN178C (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech                      ; 0x178c
; e8 -> 0x16a2 intra-cell (from 0x1790)
        DB 056h, 057h, 0a1h, 002h, 085h, 00bh, 006h, 004h, 085h, 075h, 004h, 00eh, 0e8h, 003h, 0ffh, 0ffh ; 0x1790
        DB 076h, 006h, 0ffh, 01eh, 002h, 085h, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x17a0
FN17ab:
@Op1_17ab$qnv:                          ; = FN17AB (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h                ; 0x17ab
; e8 -> 0x16a2 intra-cell (from 0x17b0)
        DB 057h, 0a1h, 006h, 085h, 00bh, 006h, 008h, 085h, 075h, 004h, 00eh, 0e8h, 0e4h, 0feh, 0ffh, 076h ; 0x17b0
        DB 006h, 0ffh, 01eh, 006h, 085h, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x17c0
FN17ca:
@Op1_17ca$qnv:                          ; = FN17CA (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h          ; 0x17ca
; e8 -> 0x16a2 intra-cell (from 0x17d0)
        DB 0a1h, 00ah, 085h, 00bh, 006h, 00ch, 085h, 075h, 004h, 00eh, 0e8h, 0c5h, 0feh, 0ffh, 076h, 006h ; 0x17d0
        DB 0ffh, 01eh, 00ah, 085h, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x17e0
FN17e9:
@Op1_17e9$qnv:                          ; = FN17E9 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0a1h    ; 0x17e9
; e8 -> 0x16a2 intra-cell (from 0x17f0)
        DB 00eh, 085h, 00bh, 006h, 010h, 085h, 075h, 004h, 00eh, 0e8h, 0a6h, 0feh, 0ffh, 076h, 006h, 0ffh ; 0x17f0
        DB 01eh, 00eh, 085h, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x1800
FN1808:
@Op1_1808$qnv:                          ; = FN1808 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 06ah, 000h ; 0x1808
; e8 -> 0x1767 intra-cell; e8 -> 0x17ab intra-cell (from 0x1810)
        DB 0ffh, 076h, 006h, 06ah, 042h, 00eh, 0e8h, 04eh, 0ffh, 083h, 0c4h, 006h, 050h, 00eh, 0e8h, 08ah ; 0x1810
        DB 0ffh, 059h, 05fh, 05eh, 05dh, 04dh, 0cbh    ; 0x1820
FN1827:
@Op1_1827$qnv:                          ; = FN1827 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 004h, 056h, 057h ; 0x1827
; e8 -> 0x1767 intra-cell (from 0x1830)
        DB 0a1h, 036h, 039h, 06bh, 0c0h, 006h, 06ah, 000h, 050h, 068h, 042h, 020h, 00eh, 0e8h, 027h, 0ffh ; 0x1830
; e8 -> 0x17ab intra-cell (from 0x1840)
        DB 083h, 0c4h, 006h, 050h, 00eh, 0e8h, 063h, 0ffh, 059h, 089h, 056h, 0feh, 089h, 046h, 0fch, 08bh ; 0x1840
        DB 056h, 0feh, 08bh, 046h, 0fch, 05fh, 05eh, 0c9h, 04dh, 0cbh ; 0x1850
FN185a:
@Op1_185a$qnv:                          ; = FN185A (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech          ; 0x185a
; e8 -> 0x1808 intra-cell (from 0x1860)
        DB 004h, 056h, 057h, 068h, 028h, 001h, 00eh, 0e8h, 09eh, 0ffh, 059h, 089h, 056h, 0feh, 089h, 046h ; 0x1860
        DB 0fch, 0c4h, 05eh, 0fch, 026h, 0c7h, 047h, 00ch ; 0x1870
        DB      000h,000h                        ; 0x1878 st2 +add1 -> (40,0x0060) SIDECAR (TailSeat129: the DW-OFFSET row TLINK71-folds, boot-20 falsifier img 60 00 no record; the 117 E law: img 00 00 + the st2 fd52+disp0 sidecar renders the iso 02 04 tuple)
        DB 026h, 0c7h, 047h, 00ah ; 0x187a
        DB      0ffh,0ffh                        ; 0x187e st5 -> (40,0x0060) SIDECAR (TailSeat129: the DW-SEG row renders OFFSET-add1, the 21-form class; the st5 fd56 law renders the iso 05 00 tuple)
        DB 0c4h, 05eh, 0fch, 026h, 0c7h, 047h, 010h ; 0x1880
        DB      000h,000h                        ; 0x1887 st2 +add1 -> (40,0x01b9) SIDECAR (TailSeat129: the 117 E law, same falsifier class as 0x1878)
        DB 026h, 0c7h, 047h, 00eh ; 0x1889
        DB      0ffh,0ffh                        ; 0x188d st5 -> (40,0x01b9) SIDECAR (TailSeat129: the st5 fd56 law)
        DB 08bh ; 0x188f
        DB 056h, 0feh, 08bh, 046h, 0fch, 05fh, 05eh, 0c9h, 04dh, 0cbh ; 0x1890

; DEBT rows:
;   0x188d st5 -> (40,0x01b9) EMITTED (step 2b record program)
;   0x1887 st2 -> (40,0x01b9) EMITTED (step 2b record program)
;   0x187e st5 -> (40,0x0060) EMITTED (step 2b record program)
;   0x1878 st2 -> (40,0x0060) EMITTED (step 2b record program)

_TEXT  ENDS
        END
