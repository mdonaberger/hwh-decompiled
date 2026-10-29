; UF52292C.ASM - UNLOCK.EXE ord-1 _TEXT band cell [0x1f52,0x292c) (2522 B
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
; zone md5 64de5d4b073c8ae6c21657429718bf39 fixups 0 span 2522 B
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
;         boundary); RSP graft in the cell-run before EXT43.OBJ; mints 2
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

        PUBLIC  @Op1_1f52$qnv
        PUBLIC  @Op1_22ee$qnv
        PUBLIC  @Op1_246a$qnv

_TEXT  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

FN1f52:
@Op1_1f52$qnv:                          ; = FN1F52 (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 083h, 0ech, 02ah, 056h, 057h, 0c7h, 046h, 0fch, 000h, 000h, 0c7h ; 0x1f52
        DB 046h, 0fah, 000h, 000h, 0ebh, 01bh, 0c4h, 07eh, 010h, 0f6h, 046h, 0ffh, 020h, 074h, 008h, 026h ; 0x1f60
        DB 0c4h, 03dh, 083h, 046h, 010h, 004h, 0c3h, 026h, 08bh, 03dh, 01eh, 007h, 083h, 046h, 010h, 002h ; 0x1f70
        DB 0c3h, 006h, 0fch, 08bh, 076h, 00ch, 08eh, 046h, 00eh, 026h, 0ach, 00ah, 0c0h, 074h, 070h, 03ch ; 0x1f80
        DB 025h, 074h, 06fh, 098h, 097h, 0ffh, 046h, 0fah, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 056h ; 0x1f90
        DB 004h, 083h, 0c4h, 004h, 00bh, 0c0h, 07ch, 02bh, 098h, 00bh, 0ffh, 078h, 03bh, 080h, 0bdh, 082h ; 0x1fa0
        DB 03eh, 001h, 075h, 034h, 093h, 00ah, 0dbh, 078h, 01dh, 080h, 0bfh, 082h, 03eh, 001h, 075h, 016h ; 0x1fb0
        DB 0ffh, 046h, 0fah, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 056h, 004h, 083h, 0c4h, 004h, 00bh ; 0x1fc0
        DB 0c0h, 07fh, 0e1h, 0e9h, 09fh, 003h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 053h, 0ffh, 056h, 006h ; 0x1fd0
        DB 083h, 0c4h, 006h, 0ffh, 04eh, 0fah, 0ebh, 09eh, 03bh, 0c7h, 074h, 09ah, 0ffh, 076h, 00ah, 0ffh ; 0x1fe0
        DB 076h, 008h, 050h, 0ffh, 056h, 006h, 083h, 0c4h, 006h, 0ffh, 04eh, 0fah, 0e9h, 08ch, 003h, 0e9h ; 0x1ff0
        DB 089h, 003h, 0c7h, 046h, 0f6h, 0ffh, 0ffh, 08eh, 046h, 00eh, 0c6h, 046h, 0ffh, 020h, 026h, 0ach ; 0x2000
        DB 098h, 089h, 076h, 00ch, 097h, 00bh, 0ffh, 07ch, 019h, 08ah, 09dh, 082h, 03eh, 032h, 0ffh, 083h ; 0x2010
        DB 0fbh, 015h, 076h, 003h, 0e9h, 04eh, 003h, 003h, 0dbh, 02eh, 0ffh, 0a7h, 026h, 024h, 097h, 0e9h ; 0x2020
        DB 061h, 0ffh, 0e9h, 056h, 003h, 080h, 04eh, 0ffh, 001h, 0ebh, 0d3h, 083h, 0efh, 030h, 087h, 07eh ; 0x2030
        DB 0f6h, 00bh, 0ffh, 07ch, 0c9h, 0b8h, 00ah, 000h, 0f7h, 0e7h, 001h, 046h, 0f6h, 0ebh, 0bfh, 080h ; 0x2040
        DB 04eh, 0ffh, 008h, 0ebh, 0b9h, 080h, 04eh, 0ffh, 004h, 0ebh, 0b3h, 080h, 04eh, 0ffh, 002h, 0ebh ; 0x2050
        DB 0adh, 080h, 066h, 0ffh, 0dfh, 0ebh, 0a7h, 080h, 04eh, 0ffh, 020h, 0ebh, 0a1h, 08bh, 046h, 0fah ; 0x2060
        DB 02bh, 0d2h, 0f6h, 046h, 0ffh, 001h, 074h, 056h, 0e9h, 008h, 0ffh, 0beh, 008h, 000h, 0ebh, 00ch ; 0x2070
        DB 0beh, 00ah, 000h, 0ebh, 007h, 0beh, 010h, 000h, 0ebh, 002h, 033h, 0f6h, 0f7h, 0c7h, 020h, 000h ; 0x2080
        DB 075h, 009h, 083h, 0ffh, 058h, 074h, 004h, 080h, 04eh, 0ffh, 004h, 016h, 08dh, 046h, 0f8h, 050h ; 0x2090
        DB 016h, 08dh, 046h, 0fah, 050h, 08bh, 046h, 0f6h, 025h, 0ffh, 07fh, 050h, 056h, 0ffh, 076h, 00ah ; 0x20a0
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 004h, 0e8h, 0adh, 01ah, 083h, 0c4h, 014h, 083h ; 0x20b0
; e8 -> 0x1f66 intra-cell (from 0x20c0)
        DB 07eh, 0f8h, 000h, 07eh, 018h, 0f6h, 046h, 0ffh, 001h, 075h, 00fh, 0ffh, 046h, 0fch, 0e8h, 095h ; 0x20c0
        DB 0feh, 0abh, 0f6h, 046h, 0ffh, 004h, 074h, 002h, 092h, 0abh, 0e9h, 0a6h, 0feh, 07ch, 003h, 0e9h ; 0x20d0
; e8 -> 0x20e8 intra-cell (from 0x20e0)
        DB 0a9h, 002h, 0e9h, 090h, 002h, 0e8h, 000h, 000h, 0e9h, 0a7h, 002h, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x20e0
        DB 008h, 050h, 0ffh, 056h, 006h, 083h, 0c4h, 006h, 0ffh, 04eh, 0fah, 081h, 066h, 0f6h, 0ffh, 07fh ; 0x20f0
; e8 -> 0x2103 intra-cell (from 0x2100)
        DB 0e8h, 000h, 000h, 0e9h, 0b7h, 002h, 052h, 03ch, 03ah, 074h, 019h, 00bh, 0c0h, 07eh, 010h, 0ffh ; 0x2100
        DB 076h, 00ah, 0ffh, 076h, 008h, 050h, 0ffh, 056h, 006h, 083h, 0c4h, 006h, 0ffh, 04eh, 0fah, 05ah ; 0x2110
; e8 -> 0x2127 intra-cell (from 0x2120)
        DB 08ch, 0dbh, 0ebh, 01fh, 0e8h, 000h, 000h, 0e9h, 093h, 002h, 05bh, 00bh, 0c0h, 07eh, 014h, 052h ; 0x2120
        DB 053h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 050h, 0ffh, 056h, 006h, 083h, 0c4h, 006h, 0ffh, 04eh ; 0x2130
; e8 -> 0x1f66 intra-cell (from 0x2140)
        DB 0fah, 05bh, 05ah, 0f6h, 046h, 0ffh, 001h, 075h, 010h, 0e8h, 01ah, 0feh, 0ffh, 046h, 0fch, 092h ; 0x2140
        DB 0abh, 0f6h, 046h, 0ffh, 020h, 074h, 002h, 093h, 0abh, 0e9h, 027h, 0feh, 0e9h, 016h, 002h, 016h ; 0x2150
        DB 08dh, 046h, 0f8h, 050h, 016h, 08dh, 046h, 0fah, 050h, 0b8h, 0ffh, 07fh, 023h, 046h, 0f6h, 050h ; 0x2160
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 004h, 0e8h, 0abh, 01ch, 083h ; 0x2170
        DB 0c4h, 012h, 083h, 07eh, 0f8h, 000h, 07eh, 041h, 08ah, 046h, 0ffh, 098h, 0a8h, 001h, 075h, 033h ; 0x2180
; e8 -> 0x1f66 intra-cell (from 0x2190)
        DB 0e8h, 0d3h, 0fdh, 0ffh, 046h, 0fch, 0f6h, 046h, 0ffh, 004h, 074h, 005h, 0b8h, 004h, 000h, 0ebh ; 0x2190
        DB 00dh, 0f6h, 046h, 0ffh, 008h, 074h, 005h, 0b8h, 008h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 0f6h ; 0x21a0
        DB 046h, 0ffh, 020h, 074h, 003h, 006h, 0ebh, 001h, 01eh, 057h, 0e8h, 071h, 01ch, 083h, 0c4h, 006h ; 0x21b0
        DB 0e9h, 0c0h, 0fdh, 0e8h, 06ch, 01ch, 0e9h, 0bah, 0fdh, 0e8h, 066h, 01ch, 07ch, 08eh, 0e9h, 0bah ; 0x21c0
; e8 -> 0x21d4 intra-cell; e8 -> 0x1f66 intra-cell (from 0x21d0)
        DB 001h, 0e8h, 000h, 000h, 0e9h, 0bbh, 001h, 0f6h, 046h, 0ffh, 001h, 075h, 006h, 0e8h, 086h, 0fdh ; 0x21d0
        DB 0ffh, 046h, 0fch, 081h, 066h, 0f6h, 0ffh, 07fh, 074h, 02eh, 0f6h, 046h, 0ffh, 001h, 075h, 001h ; 0x21e0
        DB 0aah, 0ffh, 046h, 0fah, 006h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 056h, 004h, 083h, 0c4h ; 0x21f0
        DB 004h, 007h, 00bh, 0c0h, 07eh, 012h, 00ah, 0c0h, 078h, 009h, 093h, 080h, 0bfh, 082h, 03eh, 001h ; 0x2200
        DB 093h, 07eh, 005h, 0ffh, 04eh, 0f6h, 07fh, 0d2h, 006h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 050h ; 0x2210
        DB 0ffh, 056h, 006h, 083h, 0c4h, 006h, 007h, 0ffh, 04eh, 0fah, 0f6h, 046h, 0ffh, 001h, 075h, 003h ; 0x2220
; e8 -> 0x1f66 intra-cell (from 0x2230)
        DB 0b0h, 000h, 0aah, 0e9h, 04dh, 0fdh, 0f6h, 046h, 0ffh, 001h, 075h, 003h, 0e8h, 027h, 0fdh, 08bh ; 0x2230
        DB 076h, 0f6h, 00bh, 0f6h, 07dh, 003h, 0beh, 001h, 000h, 074h, 01fh, 0ffh, 046h, 0fah, 006h, 0ffh ; 0x2240
        DB 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 056h, 004h, 083h, 0c4h, 004h, 007h, 00bh, 0c0h, 07ch, 016h ; 0x2250
        DB 0f6h, 046h, 0ffh, 001h, 075h, 001h, 0aah, 04eh, 07fh, 0e1h, 0f6h, 046h, 0ffh, 001h, 075h, 003h ; 0x2260
        DB 0ffh, 046h, 0fch, 0e9h, 00dh, 0fdh, 0e9h, 0fch, 000h, 006h, 02bh, 0c0h, 0fch, 016h, 007h, 08dh ; 0x2270
        DB 07eh, 0d6h, 0b9h, 010h, 000h, 0f3h, 0abh, 007h, 026h, 0ach, 080h, 066h, 0ffh, 0efh, 03ch, 05eh ; 0x2280
        DB 075h, 006h, 080h, 04eh, 0ffh, 010h, 026h, 0ach, 0b4h, 000h, 08ah, 0d0h, 08bh, 0f8h, 0b1h, 003h ; 0x2290
        DB 0d3h, 0efh, 0b9h, 007h, 001h, 022h, 0cah, 0d2h, 0e5h, 008h, 06bh, 0d6h, 026h, 0ach, 03ch, 000h ; 0x22a0
        DB 074h, 029h, 03ch, 05dh, 074h, 028h, 03ch, 02dh, 075h, 0e0h, 026h, 03ah, 014h, 077h, 0dbh, 026h ; 0x22b0
        DB 080h, 03ch, 05dh, 074h, 0d5h, 026h, 0ach, 02ah, 0c2h, 074h, 0e1h, 002h, 0d0h, 0d0h, 0c5h, 083h ; 0x22c0
        DB 0d7h, 000h, 008h, 06bh, 0d6h, 0feh, 0c8h, 075h, 0f4h, 0ebh, 0d1h, 0e9h, 0adh, 000h, 089h, 076h ; 0x22d0
; e8 -> 0x1f66 intra-cell (from 0x22e0)
        DB 00ch, 081h, 066h, 0f6h, 0ffh, 07fh, 08bh, 076h, 0f6h, 0f6h, 046h, 0ffh, 001h, 075h ; 0x22e0
@Op1_22ee$qnv:                           ; = iso 0x22ee (the 017 §2.2 label-round Tier B public)
        DB 003h, 0e8h ; 0x22ee
        DB 074h, 0fch, 04eh, 07ch, 059h, 0ffh, 046h, 0fah, 006h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh ; 0x22f0
        DB 056h, 004h, 083h, 0c4h, 004h, 007h, 00bh, 0c0h, 07ch, 059h, 096h, 08bh, 0deh, 0b1h, 003h, 0d3h ; 0x2300
        DB 0eeh, 0b9h, 007h, 001h, 022h, 0cbh, 0d2h, 0e5h, 084h, 06ah, 0d6h, 096h, 093h, 074h, 008h, 0f6h ; 0x2310
        DB 046h, 0ffh, 010h, 074h, 008h, 0ebh, 00fh, 0f6h, 046h, 0ffh, 010h, 074h, 009h, 0f6h, 046h, 0ffh ; 0x2320
        DB 001h, 075h, 0bfh, 0aah, 0ebh, 0bch, 006h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 050h, 0ffh, 056h ; 0x2330
        DB 006h, 083h, 0c4h, 006h, 007h, 0ffh, 04eh, 0fah, 046h, 03bh, 076h, 0f6h, 07dh, 009h, 0f6h, 046h ; 0x2340
        DB 0ffh, 001h, 075h, 00ch, 0ffh, 046h, 0fch, 0f6h, 046h, 0ffh, 001h, 075h, 003h, 0b0h, 000h, 0aah ; 0x2350
        DB 0e9h, 020h, 0fch, 046h, 03bh, 076h, 0f6h, 07dh, 00ch, 0f6h, 046h, 0ffh, 001h, 075h, 006h, 0b0h ; 0x2360
        DB 000h, 0aah, 0ffh, 046h, 0fch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 06ah, 0ffh, 0ffh, 056h, 006h ; 0x2370
        DB 083h, 0c4h, 006h, 083h, 07eh, 0fch, 001h, 083h, 05eh, 0fch, 000h, 007h, 08bh, 046h, 0fch, 0e9h ; 0x2380
        DB 090h, 000h, 0ffh, 046h, 0fah, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 056h, 004h, 083h, 0c4h ; 0x2390
        DB 004h, 00bh, 0c0h, 07eh, 013h, 00ah, 0c0h, 078h, 009h, 093h, 080h, 0bfh, 082h, 03eh, 001h, 093h ; 0x23a0
        DB 074h, 0e0h, 059h, 083h, 0c1h, 003h, 0ffh, 0e1h, 074h, 0f8h, 059h, 0ebh, 0b8h, 02bh, 0d2h, 0b9h ; 0x23b0
        DB 004h, 000h, 0ffh, 04eh, 0f6h, 07ch, 04ah, 052h, 051h, 0ffh, 046h, 0fah, 0ffh, 076h, 00ah, 0ffh ; 0x23c0
        DB 076h, 008h, 0ffh, 056h, 004h, 083h, 0c4h, 004h, 059h, 05ah, 00bh, 0c0h, 07eh, 035h, 0feh, 0c9h ; 0x23d0
        DB 07ch, 031h, 08ah, 0e8h, 080h, 0edh, 030h, 072h, 02ah, 080h, 0fdh, 00ah, 072h, 017h, 080h, 0edh ; 0x23e0
        DB 011h, 072h, 020h, 080h, 0fdh, 006h, 072h, 00ah, 080h, 0edh, 020h, 072h, 016h, 080h, 0fdh, 006h ; 0x23f0
        DB 073h, 011h, 080h, 0c5h, 00ah, 0d1h, 0e2h, 0d1h, 0e2h, 0d1h, 0e2h, 0d1h, 0e2h, 002h, 0d5h, 0ebh ; 0x2400
        DB 0b1h, 02bh, 0c0h, 080h, 0f9h, 004h, 074h, 006h, 059h, 083h, 0c1h, 003h, 0ffh, 0e1h, 059h, 0e9h ; 0x2410
        DB 053h, 0ffh, 05fh, 05eh, 0c9h, 0c3h, 08bh, 023h, 08bh, 023h, 08bh, 023h, 02eh, 020h, 035h, 020h ; 0x2420
        DB 03bh, 020h, 036h, 022h, 080h, 020h, 080h, 020h, 08ah, 020h, 05fh, 021h, 04fh, 020h, 05bh, 020h ; 0x2430
        DB 055h, 020h, 07bh, 020h, 0d1h, 021h, 079h, 022h, 06dh, 020h, 085h, 020h, 0e5h, 020h, 061h, 020h ; 0x2440
; e8 -> 0x2459 intra-cell; e8 -> 0x2462 intra-cell (from 0x2450)
        DB 067h, 020h, 08ah, 0c6h, 0e8h, 002h, 000h, 08ah, 0c2h, 0d4h, 010h, 086h, 0e0h, 0e8h, 002h, 000h ; 0x2450
        DB 086h, 0e0h, 004h, 090h, 027h, 014h, 040h, 027h, 0aah, 0c3h ; 0x2460
FN246a:
@Op1_246a$qnv:                          ; = FN246A (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 081h, 0ech, 096h          ; 0x246a
        DB 000h, 056h, 057h, 0c7h, 046h, 0eeh, 000h, 000h, 0c7h, 046h, 0ech, 050h, 000h, 0c7h, 046h, 0eah ; 0x2470
        DB 000h, 000h, 0ebh, 04ah, 057h, 0b9h, 0ffh, 0ffh, 032h, 0c0h, 0f2h, 0aeh, 0f7h, 0d1h, 049h, 05fh ; 0x2480
        DB 0c3h, 036h, 088h, 005h, 047h, 0feh, 04eh, 0ech, 075h, 033h, 053h, 051h, 052h, 006h, 08dh, 086h ; 0x2490
        DB 06ah, 0ffh, 02bh, 0f8h, 016h, 08dh, 086h, 06ah, 0ffh, 050h, 057h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x24a0
        DB 00ah, 0ffh, 056h, 00eh, 00bh, 0c0h, 075h, 005h, 0c7h, 046h, 0eah, 001h, 000h, 0c7h, 046h, 0ech ; 0x24b0
        DB 050h, 000h, 001h, 07eh, 0eeh, 08dh, 0beh, 06ah, 0ffh, 007h, 05ah, 059h, 05bh, 0c3h, 006h, 0fch ; 0x24c0
        DB 08dh, 0beh, 06ah, 0ffh, 089h, 07eh, 0fch, 08bh, 07eh, 0fch, 0c4h, 076h, 006h, 026h, 0ach, 00ah ; 0x24d0
        DB 0c0h, 074h, 012h, 03ch, 025h, 074h, 011h, 036h, 088h, 005h, 047h, 0feh, 04eh, 0ech, 07fh, 0edh ; 0x24e0
; e8 -> 0x249a intra-cell (from 0x24f0)
        DB 0e8h, 0a7h, 0ffh, 0ebh, 0e8h, 0e9h, 0e5h, 003h, 089h, 076h, 0f0h, 026h, 0ach, 03ch, 025h, 074h ; 0x24f0
        DB 0e6h, 089h, 07eh, 0fch, 033h, 0c9h, 089h, 04eh, 0f2h, 0c7h, 046h, 0feh, 020h, 000h, 088h, 04eh ; 0x2500
        DB 0f5h, 0c7h, 046h, 0f8h, 0ffh, 0ffh, 0c7h, 046h, 0f6h, 0ffh, 0ffh, 0ebh, 002h, 026h, 0ach, 032h ; 0x2510
        DB 0e4h, 08bh, 0d0h, 08bh, 0d8h, 080h, 0ebh, 020h, 080h, 0fbh, 060h, 073h, 013h, 08ah, 09fh, 009h ; 0x2520
        DB 03fh, 083h, 0fbh, 017h, 076h, 003h, 0e9h, 090h, 003h, 003h, 0dbh, 02eh, 0ffh, 0a7h, 0fbh, 028h ; 0x2530
        DB 0e9h, 086h, 003h, 080h, 0fdh, 000h, 077h, 0f8h, 083h, 04eh, 0feh, 001h, 0ebh, 0cfh, 080h, 0fdh ; 0x2540
        DB 000h, 077h, 0edh, 083h, 04eh, 0feh, 002h, 0ebh, 0c4h, 080h, 0fdh, 000h, 077h, 0e2h, 080h, 07eh ; 0x2550
        DB 0f5h, 02bh, 074h, 003h, 088h, 056h, 0f5h, 0ebh, 0b4h, 083h, 066h, 0feh, 0dfh, 0ebh, 004h, 083h ; 0x2560
        DB 04eh, 0feh, 020h, 0b5h, 005h, 0ebh, 0a6h, 080h, 0fdh, 000h, 077h, 04dh, 0f7h, 046h, 0feh, 002h ; 0x2570
        DB 000h, 075h, 029h, 083h, 04eh, 0feh, 008h, 0b5h, 001h, 0ebh, 092h, 0e9h, 03bh, 003h, 08bh, 07eh ; 0x2580
        DB 004h, 036h, 08bh, 005h, 083h, 046h, 004h, 002h, 080h, 0fdh, 002h, 073h, 012h, 00bh, 0c0h, 079h ; 0x2590
        DB 006h, 0f7h, 0d8h, 083h, 04eh, 0feh, 002h, 089h, 046h, 0f8h, 0b5h, 003h, 0e9h, 06eh, 0ffh, 080h ; 0x25a0
        DB 0fdh, 004h, 075h, 0d7h, 089h, 046h, 0f6h, 0feh, 0c5h, 0e9h, 061h, 0ffh, 080h, 0fdh, 004h, 073h ; 0x25b0
        DB 0cah, 0b5h, 004h, 0ffh, 046h, 0f6h, 0e9h, 054h, 0ffh, 092h, 02ch, 030h, 098h, 080h, 0fdh, 002h ; 0x25c0
        DB 077h, 019h, 0b5h, 002h, 087h, 046h, 0f8h, 00bh, 0c0h, 07ch, 0d1h, 0d1h, 0e0h, 08bh, 0d0h, 0d1h ; 0x25d0
        DB 0e0h, 0d1h, 0e0h, 003h, 0c2h, 001h, 046h, 0f8h, 0e9h, 032h, 0ffh, 080h, 0fdh, 004h, 075h, 09bh ; 0x25e0
        DB 087h, 046h, 0f6h, 00bh, 0c0h, 074h, 0b5h, 0d1h, 0e0h, 08bh, 0d0h, 0d1h, 0e0h, 0d1h, 0e0h, 003h ; 0x25f0
        DB 0c2h, 001h, 046h, 0f6h, 0e9h, 016h, 0ffh, 083h, 04eh, 0feh, 010h, 0e9h, 065h, 0ffh, 081h, 04eh ; 0x2600
        DB 0feh, 000h, 001h, 083h, 066h, 0feh, 0efh, 0e9h, 059h, 0ffh, 0b7h, 008h, 0ebh, 00ah, 0b7h, 00ah ; 0x2610
        DB 0ebh, 006h, 0b7h, 010h, 0b3h, 0e9h, 002h, 0dah, 0c6h, 046h, 0f5h, 000h, 088h, 056h, 0fbh, 033h ; 0x2620
        DB 0d2h, 088h, 056h, 0fah, 08bh, 07eh, 004h, 036h, 08bh, 005h, 0ebh, 010h, 0b7h, 00ah, 0c6h, 046h ; 0x2630
        DB 0fah, 001h, 088h, 056h, 0fbh, 08bh, 07eh, 004h, 036h, 08bh, 005h, 099h, 047h, 047h, 089h, 076h ; 0x2640
        DB 006h, 0f7h, 046h, 0feh, 010h, 000h, 074h, 005h, 036h, 08bh, 015h, 047h, 047h, 089h, 07eh, 004h ; 0x2650
        DB 08dh, 07eh, 0bbh, 00bh, 0c0h, 075h, 012h, 00bh, 0d2h, 075h, 00eh, 083h, 07eh, 0f6h, 000h, 075h ; 0x2660
        DB 00ch, 036h, 0c6h, 005h, 000h, 08bh, 0c7h, 0ebh, 014h, 083h, 04eh, 0feh, 004h, 052h, 050h, 016h ; 0x2670
        DB 057h, 08ah, 0c7h, 098h, 050h, 08ah, 046h, 0fah, 050h, 053h, 0e8h, 00dh, 014h, 016h, 007h, 08bh ; 0x2680
        DB 056h, 0f6h, 00bh, 0d2h, 07dh, 003h, 0e9h, 0f4h, 000h, 0e9h, 0ffh, 000h, 088h, 056h, 0fbh, 089h ; 0x2690
        DB 076h, 006h, 08dh, 07eh, 0bah, 08bh, 05eh, 004h, 036h, 0ffh, 037h, 043h, 043h, 089h, 05eh, 004h ; 0x26a0
        DB 0f7h, 046h, 0feh, 020h, 000h, 074h, 010h, 036h, 08bh, 017h, 043h, 043h, 089h, 05eh, 004h, 016h ; 0x26b0
; e8 -> 0x2452 intra-cell; e8 -> 0x2452 intra-cell (from 0x26c0)
        DB 007h, 0e8h, 08eh, 0fdh, 0b0h, 03ah, 0aah, 016h, 007h, 05ah, 0e8h, 085h, 0fdh, 036h, 0c6h, 005h ; 0x26c0
        DB 000h, 0c6h, 046h, 0fah, 000h, 083h, 066h, 0feh, 0fbh, 08dh, 04eh, 0bah, 02bh, 0f9h, 087h, 0cfh ; 0x26d0
        DB 08bh, 056h, 0f6h, 03bh, 0d1h, 07fh, 002h, 08bh, 0d1h, 0e9h, 0a1h, 000h, 089h, 076h, 006h, 088h ; 0x26e0
        DB 056h, 0fbh, 08bh, 07eh, 004h, 036h, 08bh, 005h, 083h, 046h, 004h, 002h, 016h, 007h, 08dh, 07eh ; 0x26f0
        DB 0bbh, 032h, 0e4h, 036h, 089h, 005h, 0b9h, 001h, 000h, 0e9h, 0c4h, 000h, 089h, 076h, 006h, 088h ; 0x2700
        DB 056h, 0fbh, 08bh, 07eh, 004h, 0f7h, 046h, 0feh, 020h, 000h, 075h, 00dh, 036h, 08bh, 03dh, 083h ; 0x2710
        DB 046h, 004h, 002h, 01eh, 007h, 00bh, 0ffh, 0ebh, 00bh, 036h, 0c4h, 03dh, 083h, 046h, 004h, 004h ; 0x2720
; e8 -> 0x2484 intra-cell (from 0x2730)
        DB 08ch, 0c0h, 00bh, 0c7h, 075h, 005h, 01eh, 007h, 0bfh, 002h, 03fh, 0e8h, 046h, 0fdh, 03bh, 04eh ; 0x2730
        DB 0f6h, 076h, 003h, 08bh, 04eh, 0f6h, 0e9h, 087h, 000h, 089h, 076h, 006h, 088h, 056h, 0fbh, 08bh ; 0x2740
        DB 07eh, 004h, 08bh, 04eh, 0f6h, 00bh, 0c9h, 07dh, 003h, 0b9h, 006h, 000h, 016h, 057h, 051h, 016h ; 0x2750
        DB 08dh, 05eh, 0bbh, 053h, 052h, 0b8h, 001h, 000h, 023h, 046h, 0feh, 050h, 08bh, 046h, 0feh, 0a9h ; 0x2760
        DB 000h, 001h, 074h, 009h, 0b8h, 008h, 000h, 083h, 046h, 004h, 00ah, 0ebh, 007h, 083h, 046h, 004h ; 0x2770
        DB 008h, 0b8h, 006h, 000h, 050h, 0e8h, 09eh, 016h, 016h, 007h, 08dh, 07eh, 0bbh, 0f7h, 046h, 0feh ; 0x2780
; e8 -> 0x2484 intra-cell (from 0x2790)
        DB 008h, 000h, 074h, 018h, 08bh, 056h, 0f8h, 00bh, 0d2h, 07eh, 011h, 0e8h, 0e6h, 0fch, 026h, 080h ; 0x2790
        DB 03dh, 02dh, 075h, 001h, 049h, 02bh, 0d1h, 07eh, 003h, 089h, 056h, 0f2h, 026h, 080h, 03dh, 02dh ; 0x27a0
        DB 074h, 00bh, 08ah, 046h, 0f5h, 00ah, 0c0h, 074h, 014h, 04fh, 026h, 088h, 005h, 083h, 07eh, 0f2h ; 0x27b0
; e8 -> 0x2484 intra-cell (from 0x27c0)
        DB 000h, 07eh, 00ah, 08bh, 04eh, 0f6h, 00bh, 0c9h, 07dh, 003h, 0ffh, 04eh, 0f2h, 0e8h, 0b4h, 0fch ; 0x27c0
        DB 08bh, 0f7h, 08bh, 07eh, 0fch, 08bh, 05eh, 0f8h, 0b8h, 005h, 000h, 023h, 046h, 0feh, 03dh, 005h ; 0x27d0
        DB 000h, 075h, 013h, 08ah, 066h, 0fbh, 080h, 0fch, 06fh, 075h, 00dh, 083h, 07eh, 0f2h, 000h, 07fh ; 0x27e0
        DB 005h, 0c7h, 046h, 0f2h, 001h, 000h, 0ebh, 01bh, 080h, 0fch, 078h, 074h, 005h, 080h, 0fch, 058h ; 0x27f0
        DB 075h, 011h, 083h, 04eh, 0feh, 040h, 04bh, 04bh, 083h, 06eh, 0f2h, 002h, 07dh, 005h, 0c7h, 046h ; 0x2800
        DB 0f2h, 000h, 000h, 003h, 04eh, 0f2h, 0f7h, 046h, 0feh, 002h, 000h, 075h, 00ch, 0ebh, 006h, 0b0h ; 0x2810
; e8 -> 0x2491 intra-cell (from 0x2820)
        DB 020h, 0e8h, 06dh, 0fch, 04bh, 03bh, 0d9h, 07fh, 0f6h, 0f7h, 046h, 0feh, 040h, 000h, 074h, 00bh ; 0x2820
; e8 -> 0x2491 intra-cell; e8 -> 0x2491 intra-cell (from 0x2830)
        DB 0b0h, 030h, 0e8h, 05ch, 0fch, 08ah, 046h, 0fbh, 0e8h, 056h, 0fch, 08bh, 056h, 0f2h, 00bh, 0d2h ; 0x2830
        DB 07eh, 027h, 02bh, 0cah, 02bh, 0dah, 026h, 08ah, 004h, 03ch, 02dh, 074h, 008h, 03ch, 020h, 074h ; 0x2840
; e8 -> 0x2491 intra-cell (from 0x2850)
        DB 004h, 03ch, 02bh, 075h, 007h, 026h, 0ach, 0e8h, 037h, 0fch, 049h, 04bh, 087h, 0cah, 0e3h, 007h ; 0x2850
; e8 -> 0x2491 intra-cell (from 0x2860)
        DB 0b0h, 030h, 0e8h, 02ch, 0fch, 0e2h, 0f9h, 087h, 0cah, 0e3h, 012h, 02bh, 0d9h, 026h, 0ach, 036h ; 0x2860
; e8 -> 0x249a intra-cell (from 0x2870)
        DB 088h, 005h, 047h, 0feh, 04eh, 0ech, 07fh, 003h, 0e8h, 01fh, 0fch, 0e2h, 0f0h, 00bh, 0dbh, 07eh ; 0x2870
; e8 -> 0x2491 intra-cell (from 0x2880)
        DB 009h, 08bh, 0cbh, 0b0h, 020h, 0e8h, 009h, 0fch, 0e2h, 0f9h, 0e9h, 04dh, 0fch, 089h, 076h, 006h ; 0x2880
        DB 08bh, 07eh, 004h, 0f7h, 046h, 0feh, 020h, 000h, 075h, 00bh, 036h, 08bh, 03dh, 083h, 046h, 004h ; 0x2890
        DB 002h, 01eh, 007h, 0ebh, 007h, 036h, 0c4h, 03dh, 083h, 046h, 004h, 004h, 0b8h, 050h, 000h, 02ah ; 0x28a0
        DB 046h, 0ech, 003h, 046h, 0eeh, 026h, 089h, 005h, 0f7h, 046h, 0feh, 010h, 000h, 074h, 007h, 047h ; 0x28b0
        DB 047h, 026h, 0c7h, 005h, 000h, 000h, 0e9h, 00eh, 0fch, 08bh, 076h, 0f0h, 08eh, 046h, 008h, 08bh ; 0x28c0
; e8 -> 0x2491 intra-cell (from 0x28d0)
        DB 07eh, 0fch, 0b0h, 025h, 0e8h, 0bah, 0fbh, 026h, 0ach, 00ah, 0c0h, 075h, 0f7h, 080h, 07eh, 0ech ; 0x28d0
; e8 -> 0x249a intra-cell (from 0x28e0)
        DB 050h, 07dh, 003h, 0e8h, 0b4h, 0fbh, 007h, 083h, 07eh, 0eah, 000h, 074h, 005h, 0b8h, 0ffh, 0ffh ; 0x28e0
        DB 0ebh, 003h, 08bh, 046h, 0eeh, 05fh, 05eh, 0c9h, 0c2h, 00ch, 000h, 059h, 025h, 043h, 025h, 08eh ; 0x28f0
        DB 025h, 04eh, 025h, 0bch, 025h, 0c9h, 025h, 007h, 026h, 00eh, 026h, 013h, 026h, 077h, 025h, 03ch ; 0x2900
        DB 026h, 01ah, 026h, 01eh, 026h, 022h, 026h, 09ch, 026h, 049h, 027h, 0ech, 026h, 00ch, 027h, 08dh ; 0x2910
        DB 028h, 0c9h, 028h, 0c9h, 028h, 0c9h, 028h, 069h, 025h, 06fh, 025h, 000h ; 0x2920

_TEXT  ENDS
        END
