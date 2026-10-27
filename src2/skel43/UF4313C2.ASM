; UF4313C2.ASM - UNLOCK.EXE ord-1 _TEXT band cell [0x0f43,0x13c2) (1151 B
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
; zone md5 e453d00978790b54b49a38c9b99ce1d9 fixups 81 span 1151 B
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
;         boundary); RSP graft in the cell-run before EXT43.OBJ; mints 10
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

        PUBLIC  @Op1_0f43$qnv
        PUBLIC  @Op1_10ce$qnv
        PUBLIC  @Op1_1112$qnv
        PUBLIC  @Op1_11dd$qnv
        PUBLIC  @Op1_120a$qnv
        PUBLIC  @Op1_1230$qnv
        PUBLIC  @Op1_1258$qnv
        PUBLIC  @Op1_127e$qnv
        PUBLIC  @Op1_12cc$qnv
        PUBLIC  @Op1_1398$qnv

_TEXT  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:_TEXT

FN0f43:
@Op1_0f43$qnv:                          ; = FN0F43 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 00ch, 056h, 0c6h, 046h, 0f5h, 000h, 09bh ; 0x0f43
        DB 0ddh, 046h, 006h, 0bbh, 0f0h, 07fh, 08bh, 046h, 00ch, 023h, 0c3h, 074h, 049h, 03bh, 0c3h, 074h ; 0x0f50
        DB 018h, 09bh, 0ddh, 046h, 00eh, 08bh, 046h, 014h, 023h, 0c3h, 074h, 026h, 03bh, 0c3h, 074h, 003h ; 0x0f60
        DB 0e9h, 085h, 000h, 09bh, 0ddh, 05eh, 0f8h, 0ebh, 025h, 09bh, 0ddh, 05eh, 0f8h, 08bh, 046h, 014h ; 0x0f70
        DB 00bh, 0c0h, 07dh, 01dh, 0beh, 004h, 000h, 09bh, 0d9h, 0eeh, 09bh, 0ddh, 05eh, 0f8h, 090h, 09bh ; 0x0f80
        DB 0ebh, 039h, 09bh, 0ddh, 0d8h, 09bh, 0ddh, 0d8h, 09bh, 0d9h, 0e8h, 0e9h, 02bh, 001h, 09bh, 0ddh ; 0x0f90
        DB 0d8h, 0beh, 003h, 000h, 0ebh, 025h, 09bh, 0ddh, 0d8h, 08bh, 046h, 014h, 00bh, 0c0h, 07fh, 042h ; 0x0fa0
        DB 0beh, 001h, 000h, 074h, 00dh, 09bh, 0ddh, 006h, 0b8h, 036h, 09bh, 0ddh, 05eh, 0f8h, 090h, 09bh ; 0x0fb0
        DB 0ebh, 009h, 09bh, 0d9h, 0e8h, 09bh, 0ddh, 05eh, 0f8h, 090h, 09bh, 09bh, 0ddh, 046h, 0f8h, 083h ; 0x0fc0
        DB 0ech, 008h, 09bh, 0ddh, 05eh, 0eah, 016h, 090h, 09bh, 08dh, 046h, 00eh, 050h, 016h, 08dh, 046h ; 0x0fd0
        DB 006h, 050h, 01eh, 068h, 04eh, 037h, 056h, 090h, 00eh, 0e8h, 02ch, 0feh, 083h, 0c4h, 016h, 0e9h ; 0x0fe0
        DB 0d7h, 000h, 09bh, 0d9h, 0eeh, 0e9h, 0d1h, 000h, 09bh, 0dbh, 0e2h, 09bh, 0d9h, 0fch, 09bh, 0ddh ; 0x0ff0
        DB 07eh, 0f6h, 090h, 09bh, 0f6h, 046h, 0f6h, 020h, 074h, 043h, 09bh, 0ddh, 0d8h, 09bh, 0d9h, 0e4h ; 0x1000
        DB 09bh, 0ddh, 07eh, 0f6h, 090h, 09bh, 08bh, 046h, 0f6h, 09eh, 073h, 013h, 09bh, 0ddh, 0d8h, 09bh ; 0x1010
        DB 0ddh, 006h, 042h, 037h, 09bh, 0ddh, 05eh, 0f8h, 090h, 09bh, 0beh, 001h, 000h, 0ebh, 09ch, 0e8h ; 0x1020
        DB 053h, 0fch, 09bh, 0dch, 04eh, 00eh, 083h, 0ech, 00ah, 08bh, 0dch, 09bh, 036h, 0dbh, 03fh, 0e8h ; 0x1030
        DB 092h, 0feh, 080h, 07eh, 0f5h, 000h, 074h, 003h, 09bh, 0d9h, 0e0h, 0ebh, 07ch, 0b1h, 004h, 0d3h ; 0x1040
        DB 0c8h, 02dh, 0ffh, 003h, 03dh, 03fh, 000h, 072h, 005h, 09bh, 0ddh, 0d8h, 0ebh, 0afh, 03ch, 00ch ; 0x1050
        DB 072h, 019h, 09bh, 0dfh, 07eh, 0f8h, 0f6h, 046h, 00dh, 080h, 074h, 0a1h, 09bh, 0d9h, 0e0h, 0f6h ; 0x1060
        DB 046h, 0f8h, 001h, 074h, 098h, 0c6h, 046h, 0f5h, 001h, 0ebh, 092h, 08bh, 05eh, 00ch, 0d1h, 0e3h ; 0x1070
        DB 081h, 0ebh, 0e0h, 07fh, 08bh, 0d3h, 091h, 041h, 0d3h, 0e3h, 0d3h, 0fbh, 049h, 091h, 03bh, 0dah ; 0x1080
        DB 075h, 0d0h, 09bh, 0d9h, 0c1h, 08bh, 056h, 012h, 08ah, 05eh, 014h, 080h, 0e3h, 00fh, 080h, 0e2h ; 0x1090
        DB 0f0h, 00ah, 0d3h, 0d3h, 0cah, 0feh, 0c8h, 07ch, 00ch, 09bh, 0d8h, 0c8h, 0d1h, 0e2h, 073h, 0f5h ; 0x10a0
        DB 09bh, 0d8h, 0cah, 0ebh, 0f0h, 09bh, 0ddh, 0d9h, 0f6h, 046h, 015h, 080h, 09bh, 0ddh, 0d9h, 074h ; 0x10b0
        DB 006h, 09bh, 0d9h, 0e8h, 09bh, 0deh, 0f1h, 0ebh, 000h, 05eh, 0c9h, 04dh, 0cbh, 000h ; 0x10c0
FN10ce:
@Op1_10ce$qnv:                          ; = FN10CE (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h                                  ; 0x10ce
        DB 08bh, 0ech, 09bh, 0ddh, 046h, 006h, 08bh, 046h, 00ch, 0d1h, 0e0h, 074h, 005h, 072h, 005h, 09bh ; 0x10d0
        DB 0d9h, 0fah, 0ebh, 02ah, 09bh, 0ddh, 0d8h, 09bh, 0ddh, 006h, 052h, 037h, 083h, 0ech, 008h, 09bh ; 0x10e0
        DB 0ddh, 05eh, 0f8h, 06ah, 000h, 06ah, 000h, 016h, 090h, 09bh, 08dh, 046h, 006h, 050h, 01eh, 068h ; 0x10f0
        DB 05ah, 037h, 06ah, 001h, 090h, 00eh, 0e8h, 00fh, 0fdh, 083h, 0c4h, 016h, 0ebh, 000h, 05dh, 04dh ; 0x1100
        DB 0cbh, 000h                                  ; 0x1110
FN1112:
@Op1_1112$qnv:                          ; = FN1112 (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 056h, 08bh, 046h, 004h, 03dh, 0bch, 0ech, 07dh, 006h, 09bh, 0d9h ; 0x1112
        DB 0eeh, 0e9h, 0b2h, 000h, 03dh, 044h, 013h, 07eh, 008h, 09bh, 0d9h, 006h, 0dch, 037h, 0e9h, 0a5h ; 0x1120
        DB 000h, 00bh, 0c0h, 075h, 006h, 09bh, 0d9h, 0e8h, 0e9h, 09bh, 000h, 00bh, 0c0h, 07dh, 002h, 0f7h ; 0x1130
        DB 0d8h, 0beh, 007h, 000h, 023h, 0f0h, 0d1h, 0e6h, 0d1h, 0e6h, 09bh, 0d9h, 084h, 060h, 037h, 0d1h ; 0x1140
        DB 0e8h, 0d1h, 0e8h, 0d1h, 0e8h, 0d1h, 0e8h, 073h, 005h, 09bh, 0d8h, 00eh, 080h, 037h, 075h, 002h ; 0x1150
        DB 0ebh, 069h, 0d1h, 0e8h, 073h, 005h, 09bh, 0dch, 00eh, 084h, 037h, 0d1h, 0e8h, 073h, 008h, 09bh ; 0x1160
        DB 0dbh, 02eh, 08ch, 037h, 09bh, 0deh, 0c9h, 0d1h, 0e8h, 073h, 008h, 09bh, 0dbh, 02eh, 096h, 037h ; 0x1170
        DB 09bh, 0deh, 0c9h, 0d1h, 0e8h, 073h, 008h, 09bh, 0dbh, 02eh, 0a0h, 037h, 09bh, 0deh, 0c9h, 0d1h ; 0x1180
        DB 0e8h, 073h, 008h, 09bh, 0dbh, 02eh, 0aah, 037h, 09bh, 0deh, 0c9h, 0d1h, 0e8h, 073h, 008h, 09bh ; 0x1190
        DB 0dbh, 02eh, 0b4h, 037h, 09bh, 0deh, 0c9h, 0d1h, 0e8h, 073h, 008h, 09bh, 0dbh, 02eh, 0beh, 037h ; 0x11a0
        DB 09bh, 0deh, 0c9h, 0d1h, 0e8h, 073h, 008h, 09bh, 0dbh, 02eh, 0c8h, 037h, 09bh, 0deh, 0c9h, 0d1h ; 0x11b0
        DB 0e8h, 073h, 008h, 09bh, 0dbh, 02eh, 0d2h, 037h, 09bh, 0deh, 0c9h, 0f6h, 046h, 005h, 080h, 074h ; 0x11c0
        DB 005h, 09bh, 0d8h, 03eh, 060h, 037h, 0ebh, 000h, 05eh, 05dh, 0c2h, 002h, 000h ; 0x11d0
FN11dd:
@Op1_11dd$qnv:                          ; = FN11DD (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech                            ; 0x11dd
        DB 083h, 0ech, 00ah, 09bh, 0d9h, 07eh, 0feh, 090h, 09bh, 08ah, 046h, 0ffh, 080h, 04eh, 0ffh, 00ch ; 0x11e0
        DB 09bh, 0d9h, 06eh, 0feh, 09bh, 0dfh, 07eh, 0f6h, 088h, 046h, 0ffh, 09bh, 0d9h, 06eh, 0feh, 08bh ; 0x11f0
        DB 046h, 0f6h, 08bh, 056h, 0f8h, 08bh, 0e5h, 05dh, 0cbh, 000h ; 0x1200
FN120a:
@Op1_120a$qnv:                          ; = FN120A (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h          ; 0x120a
        DB 08ch, 0dah, 0c4h, 07eh, 006h, 0c5h, 076h, 00ah, 08bh, 04eh, 00eh, 0d1h, 0e9h, 0fch, 0f3h, 0a5h ; 0x1210
        DB 073h, 001h, 0a4h, 08eh, 0dah, 08bh, 056h, 008h, 08bh, 046h, 006h, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x1220
FN1230:
@Op1_1230$qnv:                          ; = FN1230 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0c4h, 07eh, 006h, 08bh, 04eh, 00ah, 08ah, 046h, 00ch, 08ah ; 0x1230
        DB 0e0h, 0fch, 0f7h, 0c7h, 001h, 000h, 074h, 004h, 0e3h, 009h, 0aah, 049h, 0d1h, 0e9h, 0f3h, 0abh ; 0x1240
        DB 073h, 001h, 0aah, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x1250
FN1258:
@Op1_1258$qnv:                          ; = FN1258 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 08ah, 046h ; 0x1258
; e8 -> 0x1230 intra-cell (from 0x1260)
        DB 00ah, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c1h, 0ffh, 083h ; 0x1260
        DB 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 05fh, 05eh, 05dh, 04dh, 0cbh, 000h ; 0x1270
FN127e:
@Op1_127e$qnv:                          ; = FN127E (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h                                  ; 0x127e
        DB 08bh, 0ech, 083h, 0ech, 004h, 056h, 057h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h ; 0x1280
        DB 04ah, 003h, 083h, 0c4h, 004h, 040h, 08bh, 0c8h, 08bh, 056h, 008h, 08bh, 046h, 006h, 003h, 0c1h ; 0x1290
        DB 089h, 056h, 0feh, 089h, 046h, 0fch, 0ebh, 017h, 0ffh, 04eh, 0fch, 0c4h, 05eh, 0fch, 026h, 08ah ; 0x12a0
        DB 007h, 03ah, 046h, 00ah, 075h, 008h, 08bh, 056h, 0feh, 08bh, 046h, 0fch, 0ebh, 009h, 049h, 00bh ; 0x12b0
        DB 0c9h, 075h, 0e5h, 033h, 0d2h, 033h, 0c0h, 05fh, 05eh, 0c9h, 04dh, 0cbh ; 0x12c0
FN12cc:
@Op1_12cc$qnv:                          ; = FN12CC (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech                      ; 0x12cc
        DB 083h, 0ech, 008h, 056h, 057h, 08bh, 046h, 006h, 00bh, 046h, 008h, 074h, 045h, 08bh, 056h, 008h ; 0x12d0
        DB 08bh, 046h, 006h, 089h, 016h, 0eeh, 084h, 0a3h, 0ech, 084h, 0ebh, 036h, 08bh, 056h, 00ch, 08bh ; 0x12e0
        DB 046h, 00ah, 089h, 056h, 0feh, 089h, 046h, 0fch, 0ebh, 012h, 0c4h, 05eh, 0fch, 026h, 08ah, 007h ; 0x12f0
        DB 0c4h, 01eh, 0ech, 084h, 026h, 03ah, 007h, 074h, 00ch, 0ffh, 046h, 0fch, 0c4h, 05eh, 0fch, 026h ; 0x1300
        DB 080h, 03fh, 000h, 075h, 0e5h, 0c4h, 05eh, 0fch, 026h, 080h, 03fh, 000h, 074h, 00eh, 0ffh, 006h ; 0x1310
        DB 0ech, 084h, 0c4h, 01eh, 0ech, 084h, 026h, 080h, 03fh, 000h, 075h, 0c0h, 0c4h, 01eh, 0ech, 084h ; 0x1320
        DB 026h, 080h, 03fh, 000h, 075h, 006h, 033h, 0d2h, 033h, 0c0h, 0ebh, 056h, 08bh, 016h, 0eeh, 084h ; 0x1330
        DB 0a1h, 0ech, 084h, 089h, 056h, 0fah, 089h, 046h, 0f8h, 0ebh, 037h, 08bh, 056h, 00ch, 08bh, 046h ; 0x1340
        DB 00ah, 089h, 056h, 0feh, 089h, 046h, 0fch, 0ebh, 01ch, 0c4h, 05eh, 0fch, 026h, 08ah, 007h, 0c4h ; 0x1350
        DB 01eh, 0ech, 084h, 026h, 03ah, 007h, 075h, 00ah, 026h, 0c6h, 007h, 000h, 0ffh, 006h, 0ech, 084h ; 0x1360
        DB 0ebh, 01ah, 0ffh, 046h, 0fch, 0c4h, 05eh, 0fch, 026h, 080h, 03fh, 000h, 075h, 0dbh, 0ffh, 006h ; 0x1370
        DB 0ech, 084h, 0c4h, 01eh, 0ech, 084h, 026h, 080h, 03fh, 000h, 075h, 0bfh, 08bh, 056h, 0fah, 08bh ; 0x1380
        DB 046h, 0f8h, 05fh, 05eh, 0c9h, 04dh, 0cbh, 000h ; 0x1390
FN1398:
@Op1_1398$qnv:                          ; = FN1398 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 01eh, 08bh ; 0x1398
        DB 046h, 00eh, 08bh, 0c8h, 0e3h, 014h, 0c5h, 076h, 006h, 0c4h, 07eh, 00ah, 0fch, 0f3h, 0a6h, 08ah ; 0x13a0
        DB 044h, 0ffh, 032h, 0e4h, 026h, 08ah, 04dh, 0ffh, 032h, 0edh, 01fh, 02bh, 0c1h, 05fh, 05eh, 05dh ; 0x13b0
        DB 04dh, 0cbh                                  ; 0x13c0

; DEBT rows:
;   0x0f4f st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0f61 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0f73 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0f79 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0f87 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0f8a st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0f8e st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0f92 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0f95 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0f98 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0f9e st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0fa6 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0fb5 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0fba st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0fbe st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0fc2 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0fc5 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0fc9 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0fcb st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0fd2 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0fd7 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0ff2 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0ff8 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0ffb st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0ffe st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x1002 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x100a st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x100d st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x1010 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x1014 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x101c st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x101f st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x1024 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x1028 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x1032 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x103b st5 -> IMPORT#1:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x1048 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x1059 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x1062 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x106c st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x1092 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x10a9 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x10b0 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x10b5 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x10bc st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x10c1 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x10c4 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x10d2 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x10df st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x10e4 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x10e7 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x10ef st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x10f8 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x111e st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x1129 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x1135 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x114a st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x1159 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x1166 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x116f st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x1174 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x117b st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x1180 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x1187 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x118c st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x1193 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x1198 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x119f st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x11a4 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x11ab st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x11b0 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x11b7 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x11bc st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x11c3 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x11c8 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x11d1 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x11e3 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x11e7 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x11f0 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x11f4 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x11fb st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)

_TEXT  ENDS
        END
