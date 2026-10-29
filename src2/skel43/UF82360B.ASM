; UF82360B.ASM - UNLOCK.EXE ord-1 _TEXT band cell [0x2f82,0x360b) (1673 B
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
; zone md5 05bd6bd3716b70cd7fb4c185773abb3c fixups 2 span 1673 B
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
;         boundary); RSP graft in the cell-run before EXT43.OBJ; mints 16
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

        PUBLIC  @Op1_2f82$qnv
        PUBLIC  @Op1_318c$qnv
        PUBLIC  @Op1_326c$qnv
        PUBLIC  @Op1_32b2$qnv
        PUBLIC  @Op1_328d$qnv
        PUBLIC  @Op1_32f7$qnv
        PUBLIC  @Op1_331e$qnv
        PUBLIC  @Op1_3344$qnv
        PUBLIC  @Op1_336e$qnv
        PUBLIC  @Op1_337d$qnv
        PUBLIC  @Op1_33a4$qnv
        PUBLIC  @Op1_33cc$qnv
        PUBLIC  @Op1_3530$qnv
        PUBLIC  @Op1_357a$qnv
        PUBLIC  @Op1_359e$qnv
        PUBLIC  @Op1_35c2$qnv
        PUBLIC  @Op1_35d6$qnv
        PUBLIC  @Op1_35f5$qnv

_TEXT  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

FN2f82:
@Op1_2f82$qnv:                          ; = FN2F82 (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 083h, 0ech, 002h, 056h, 057h, 08bh, 046h, 008h, 089h, 046h, 0feh ; 0x2f82
        DB 0c4h, 05eh, 004h, 026h, 0f6h, 047h, 002h, 008h, 074h, 02fh, 0ebh, 020h, 0ffh, 076h, 006h, 0ffh ; 0x2f90
        DB 076h, 004h, 0c4h, 05eh, 00ah, 0ffh, 046h, 00ah, 026h, 08ah, 007h, 098h, 050h, 00eh, 0e8h, 027h ; 0x2fa0
        DB 0feh, 083h, 0c4h, 006h, 03dh, 0ffh, 0ffh, 075h, 003h, 0e9h, 0c3h, 001h, 08bh, 046h, 008h, 0ffh ; 0x2fb0
        DB 04eh, 008h, 00bh, 0c0h, 075h, 0d6h, 0e9h, 0bah, 001h, 0c4h, 05eh, 004h, 026h, 0f6h, 047h, 002h ; 0x2fc0
        DB 040h, 075h, 003h, 0e9h, 02dh, 001h, 026h, 083h, 07fh, 006h, 000h, 075h, 003h, 0e9h, 0d5h, 000h ; 0x2fd0
        DB 026h, 08bh, 047h, 006h, 03bh, 046h, 008h, 073h, 068h, 026h, 083h, 03fh, 000h, 074h, 013h, 0ffh ; 0x2fe0
        DB 076h, 006h, 053h, 090h, 00eh, 0e8h, 034h, 0f9h, 083h, 0c4h, 004h, 00bh, 0c0h, 074h, 003h, 0e9h ; 0x2ff0
        DB 07dh, 001h, 0c4h, 05eh, 004h, 026h, 08ah, 047h, 004h, 098h, 003h, 0c0h, 08bh, 0d8h, 0f6h, 087h ; 0x3000
        DB 0bfh, 03dh, 008h, 074h, 017h, 06ah, 002h, 06ah, 000h, 06ah, 000h, 0c4h, 05eh, 004h, 026h, 08ah ; 0x3010
        DB 047h, 004h, 098h, 050h, 090h, 00eh, 0e8h, 0dbh, 0eeh, 083h, 0c4h, 008h, 0ffh, 076h, 008h, 0ffh ; 0x3020
        DB 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 004h, 026h, 08ah, 047h, 004h, 098h, 050h, 090h, 00eh ; 0x3030
        DB 0e8h, 0c5h, 007h, 083h, 0c4h, 008h, 03bh, 046h, 008h, 075h, 003h, 0e9h, 035h, 001h, 0e9h, 02eh ; 0x3040
        DB 001h, 0c4h, 05eh, 004h, 026h, 08bh, 007h, 003h, 046h, 008h, 07ch, 027h, 026h, 083h, 03fh, 000h ; 0x3050
        DB 075h, 00ch, 0b8h, 0ffh, 0ffh, 026h, 02bh, 047h, 006h, 026h, 089h, 007h, 0ebh, 015h, 0ffh, 076h ; 0x3060
        DB 006h, 0ffh, 076h, 004h, 090h, 00eh, 0e8h, 0b3h, 0f8h, 083h, 0c4h, 004h, 00bh, 0c0h, 074h, 003h ; 0x3070
        DB 0e9h, 0fch, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 004h, 026h ; 0x3080
        DB 0ffh, 077h, 00eh, 026h, 0ffh, 077h, 00ch, 090h, 00eh, 0e8h, 026h, 0e3h, 083h, 0c4h, 00ah, 0c4h ; 0x3090
        DB 05eh, 004h, 026h, 08bh, 007h, 003h, 046h, 008h, 026h, 089h, 007h, 08bh, 046h, 008h, 026h, 001h ; 0x30a0
        DB 047h, 00ch, 0e9h, 0ceh, 000h, 0c4h, 05eh, 004h, 026h, 08ah, 047h, 004h, 098h, 003h, 0c0h, 08bh ; 0x30b0
        DB 0d8h, 0f6h, 087h, 0bfh, 03dh, 008h, 074h, 017h, 06ah, 002h, 06ah, 000h, 06ah, 000h, 0c4h, 05eh ; 0x30c0
        DB 004h, 026h, 08ah, 047h, 004h, 098h, 050h, 090h, 00eh, 0e8h, 028h, 0eeh, 083h, 0c4h, 008h, 0ffh ; 0x30d0
        DB 076h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 004h, 026h, 08ah, 047h, 004h, 098h ; 0x30e0
        DB 050h, 090h, 00eh, 0e8h, 012h, 007h, 083h, 0c4h, 008h, 03bh, 046h, 008h, 075h, 003h, 0e9h, 082h ; 0x30f0
        DB 000h, 0ebh, 07ch, 0c4h, 05eh, 004h, 026h, 083h, 07fh, 006h, 000h, 074h, 053h, 0ebh, 045h, 0c4h ; 0x3100
        DB 05eh, 004h, 026h, 0ffh, 007h, 07dh, 021h, 08bh, 05eh, 004h, 026h, 08bh, 057h, 00eh, 026h, 08bh ; 0x3110
        DB 077h, 00ch, 026h, 0ffh, 047h, 00ch, 0c4h, 05eh, 00ah, 0ffh, 046h, 00ah, 026h, 08ah, 007h, 08eh ; 0x3120
        DB 0c2h, 026h, 088h, 004h, 0b4h, 000h, 0ebh, 017h, 0ffh, 076h, 006h, 0ffh, 076h, 004h, 0c4h, 05eh ; 0x3130
        DB 00ah, 0ffh, 046h, 00ah, 026h, 08ah, 007h, 050h, 00eh, 0e8h, 068h, 0fch, 083h, 0c4h, 006h, 03dh ; 0x3140
        DB 0ffh, 0ffh, 074h, 02bh, 08bh, 046h, 008h, 0ffh, 04eh, 008h, 00bh, 0c0h, 075h, 0b1h, 0ebh, 023h ; 0x3150
        DB 0ffh, 076h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0c4h, 05eh, 004h, 026h, 08ah, 047h, 004h ; 0x3160
; e8 -> 0x33cc intra-cell (from 0x3170)
        DB 098h, 050h, 090h, 00eh, 0e8h, 055h, 002h, 083h, 0c4h, 008h, 03bh, 046h, 008h, 074h, 004h, 033h ; 0x3170
        DB 0c0h, 0ebh, 003h, 08bh, 046h, 0feh, 05fh, 05eh, 0c9h, 0c2h, 00ah, 000h ; 0x3180
FN318c:
@Op1_318c$qnv:                          ; = FN318C (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech                      ; 0x318c
        DB 056h, 057h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 012h, 03bh, 046h, 006h, 074h, 003h, 0e9h, 0d9h ; 0x3190
        DB 000h, 083h, 07eh, 00eh, 002h, 07eh, 003h, 0e9h, 0d0h, 000h, 081h, 07eh, 010h, 0ffh, 07fh, 076h ; 0x31a0
        DB 003h, 0e9h, 0c6h, 000h, 083h, 03eh, 03eh, 042h, 000h, 075h, 00fh, 081h, 07eh, 006h, 0e8h, 039h ; 0x31b0
        DB 075h, 008h, 0c7h, 006h, 03eh, 042h, 001h, 000h, 0ebh, 014h, 083h, 03eh, 03ch, 042h, 000h, 075h ; 0x31c0
        DB 00dh, 081h, 07eh, 006h, 0d4h, 039h, 075h, 006h, 0c7h, 006h, 03ch, 042h, 001h, 000h, 0c4h, 05eh ; 0x31d0
        DB 006h, 026h, 083h, 03fh, 000h, 074h, 012h, 06ah, 001h, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 008h ; 0x31e0
        DB 053h, 090h, 00eh, 0e8h, 0c9h, 0f9h, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h, 026h, 0f6h, 047h, 002h ; 0x31f0
        DB 004h, 074h, 010h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 090h, 00eh, 0e8h, 0e7h, 013h ; 0x3200
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 083h, 067h, 002h, 0f3h, 08bh, 05eh, 006h, 026h, 0c7h ; 0x3210
        DB 047h, 006h, 000h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 005h, 005h, 000h, 026h, 089h, 057h ; 0x3220
        DB 00ah, 026h, 089h, 047h, 008h, 026h, 089h, 057h, 00eh, 026h, 089h, 047h, 00ch, 083h, 07eh, 00eh ; 0x3230
        DB 002h, 074h, 067h, 083h, 07eh, 010h, 000h, 076h, 061h, 0c7h, 006h, 046h, 044h ; 0x3240
        DB      000h,000h                        ; 0x324d st2 +add1 -> (1,0x3530) SIDECAR (TailSeat129: the same-module DW-OFFSET row TASM-bakes 30 35 + the SEGDEF fixup TLINK re-folds; the 117 E law sidecar renders the iso 02 04 tuple)
        DB 0c7h ; 0x324f
        DB 006h, 044h, 044h ; 0x3250
        DB      0ffh,0ffh                        ; 0x3253 st5 -> (1,0x3530) SIDECAR (TailSeat129: the st5 fd56 law; the DW-SEG row rendered OFFSET to the cell start 1:2f82, the boot-20 falsifier)
        DB 08bh, 046h, 00ah, 00bh, 046h, 00ch, 075h, 022h, 0ffh, 076h, 010h ; 0x3255
        DB 090h, 00eh, 0e8h, 033h, 013h, 059h, 089h, 056h, 00ch, 089h, 046h, 00ah ; 0x3260
@Op1_326c$qnv:                           ; = iso 0x326c (the 017 §2.2 label-round Tier B public)
        DB 00bh, 0c2h, 074h, 00ah ; 0x326c
        DB 0c4h, 05eh, 006h, 026h, 083h, 04fh, 002h, 004h, 0ebh, 005h, 0b8h, 0ffh, 0ffh, 0ebh, 02dh, 0c4h ; 0x3270
        DB 05eh, 006h, 08bh, 056h, 00ch, 08bh, 046h, 00ah, 026h, 089h, 057h, 00eh, 026h ; 0x3280
@Op1_328d$qnv:                           ; = iso 0x328d (the 017 §2.2 label-round Tier B public)
        DB 089h, 047h, 00ch ; 0x328d
        DB 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h, 08bh, 046h, 010h, 026h, 089h, 047h, 006h, 083h ; 0x3290
        DB 07eh, 00eh, 001h, 075h, 005h, 026h, 083h, 04fh, 002h, 008h, 033h, 0c0h, 05fh, 05eh, 05dh, 04dh ; 0x32a0
        DB 0cbh, 000h                                  ; 0x32b0
FN32b2:
@Op1_32b2$qnv:                          ; = FN32B2 (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 056h, 057h, 0ffh, 076h, 008h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x32b2
        DB 0c4h, 05eh, 004h, 026h, 0ffh, 077h, 002h, 026h, 0ffh, 037h, 090h, 00eh, 0e8h, 0f3h, 0e0h, 083h ; 0x32c0
        DB 0c4h, 00ah, 08bh, 046h, 008h, 0c4h, 05eh, 004h, 026h, 001h, 007h, 053h, 006h, 026h, 08eh, 047h ; 0x32d0
        DB 002h, 08ch, 0c0h, 007h, 05bh, 026h, 08bh, 01fh, 08eh, 0c0h, 026h, 0c6h, 007h, 000h, 08bh, 046h ; 0x32e0
        DB 008h, 05fh, 05eh, 05dh, 0c2h, 00ah, 000h    ; 0x32f0
FN32f7:
@Op1_32f7$qnv:                          ; = FN32F7 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0c4h, 05eh, 006h ; 0x32f7
        DB 026h, 0c6h, 007h, 000h, 068h, 0b2h, 032h, 016h, 08dh, 046h, 006h, 050h, 0ffh, 076h, 00ch, 0ffh ; 0x3300
        DB 076h, 00ah, 08dh, 046h, 00eh, 050h, 0e8h, 051h, 0f1h, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x3310
FN331e:
@Op1_331e$qnv:                          ; = FN331E (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h                                  ; 0x331e
        DB 08bh, 0ech, 056h, 057h, 0c4h, 05eh, 006h, 026h, 0c6h, 007h, 000h, 068h, 0b2h, 032h, 016h, 08dh ; 0x3320
        DB 046h, 006h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 00eh, 0e8h, 02bh, 0f1h, 05fh ; 0x3330
        DB 05eh, 05dh, 04dh, 0cbh                      ; 0x3340
FN3344:
@Op1_3344$qnv:                          ; = FN3344 (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 056h, 057h, 0c4h, 05eh, 004h, 026h, 08bh, 057h, 002h ; 0x3344
        DB 026h, 08bh, 037h, 026h, 0ffh, 007h, 08eh, 0c2h, 026h, 08ah, 014h, 08ah, 0c2h, 00ah, 0c0h, 075h ; 0x3350
        DB 005h, 0b8h, 0ffh, 0ffh, 0ebh, 004h, 08ah, 0c2h, 0b4h, 000h, 05fh, 05eh, 05dh, 0c3h ; 0x3360
FN336e:
@Op1_336e$qnv:                          ; = FN336E (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh                                  ; 0x336e
        DB 0ech, 056h, 057h, 0c4h, 05eh, 006h, 026h, 0ffh, 00fh, 05fh, 05eh, 05dh, 0c3h ; 0x3370
FN337d:
@Op1_337d$qnv:                          ; = FN337D (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh                            ; 0x337d
        DB 0ech, 056h, 057h, 016h, 08dh, 046h, 00eh, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh ; 0x3380
        DB 046h, 006h, 050h, 068h, 06eh, 033h, 068h, 044h, 033h, 0e8h, 0b6h, 0ebh, 083h, 0c4h, 010h, 05fh ; 0x3390
        DB 05eh, 05dh, 04dh, 0cbh                      ; 0x33a0
FN33a4:
@Op1_33a4$qnv:                          ; = FN33A4 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x33a4
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 016h, 08dh, 046h, 006h, 050h, 068h, 06eh, 033h, 068h, 044h ; 0x33b0
        DB 033h, 0e8h, 08eh, 0ebh, 083h, 0c4h, 010h, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x33c0
FN33cc:
@Op1_33cc$qnv:                          ; = FN33CC (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech                      ; 0x33cc
        DB 081h, 0ech, 090h, 000h, 056h, 057h, 08bh, 046h, 006h, 03bh, 006h, 0bch, 03dh, 072h, 008h, 06ah ; 0x33d0
        DB 006h, 0e8h, 0b6h, 0eah, 0e9h, 044h, 001h, 08bh, 046h, 00ch, 040h, 03dh, 002h, 000h, 073h, 005h ; 0x33e0
        DB 033h, 0c0h, 0e9h, 036h, 001h, 08bh, 05eh, 006h, 003h, 0dbh, 0f6h, 087h, 0bfh, 03dh, 008h, 074h ; 0x33f0
        DB 011h, 06ah, 002h, 06ah, 000h, 06ah, 000h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0f5h, 0eah, 083h ; 0x3400
        DB 0c4h, 008h, 08bh, 05eh, 006h, 003h, 0dbh, 0f6h, 087h, 0bfh, 03dh, 040h, 075h, 017h, 0ffh, 076h ; 0x3410
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0d9h, 003h, 083h ; 0x3420
        DB 0c4h, 008h, 0e9h, 0f6h, 000h, 08bh, 05eh, 006h, 003h, 0dbh, 081h, 0a7h, 0beh, 03dh, 0ffh, 0fdh ; 0x3430
        DB 08bh, 056h, 00ah, 08bh, 046h, 008h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 08bh, 046h, 00ch, 089h ; 0x3440
        DB 046h, 0f8h, 0ebh, 07dh, 0ffh, 04eh, 0f8h, 0c4h, 05eh, 0f2h, 0ffh, 046h, 0f2h, 026h, 08ah, 007h ; 0x3450
        DB 088h, 046h, 0f7h, 03ch, 00ah, 075h, 00ah, 0c4h, 05eh, 0fah, 026h, 0c6h, 007h, 00dh, 0ffh, 046h ; 0x3460
        DB 0fah, 0c4h, 05eh, 0fah, 08ah, 046h, 0f7h, 026h, 088h, 007h, 0ffh, 046h, 0fah, 08dh, 086h, 070h ; 0x3470
        DB 0ffh, 08bh, 056h, 0fah, 033h, 0dbh, 02bh, 0d0h, 083h, 0dbh, 000h, 00bh, 0dbh, 07ch, 04ch, 075h ; 0x3480
        DB 006h, 081h, 0fah, 080h, 000h, 072h, 044h, 08dh, 086h, 070h, 0ffh, 08bh, 056h, 0fah, 033h, 0dbh ; 0x3490
        DB 02bh, 0d0h, 083h, 0dbh, 000h, 089h, 056h, 0feh, 052h, 016h, 050h, 0ffh, 076h, 006h, 090h, 00eh ; 0x34a0
        DB 0e8h, 055h, 003h, 083h, 0c4h, 008h, 08bh, 0d0h, 03bh, 046h, 0feh, 074h, 014h, 083h, 0fah, 0ffh ; 0x34b0
        DB 075h, 005h, 0b8h, 0ffh, 0ffh, 0ebh, 05fh, 08bh, 046h, 00ch, 02bh, 046h, 0f8h, 003h, 0c2h, 0ebh ; 0x34c0
        DB 052h, 08dh, 086h, 070h, 0ffh, 08ch, 056h, 0fch, 089h, 046h, 0fah, 083h, 07eh, 0f8h, 000h, 074h ; 0x34d0
        DB 003h, 0e9h, 070h, 0ffh, 08dh, 086h, 070h, 0ffh, 08bh, 056h, 0fah, 033h, 0dbh, 02bh, 0d0h, 083h ; 0x34e0
        DB 0dbh, 000h, 089h, 056h, 0feh, 08bh, 0c2h, 00bh, 0c0h, 076h, 02dh, 052h, 016h, 08dh, 086h, 070h ; 0x34f0
        DB 0ffh, 050h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0feh, 002h, 083h, 0c4h, 008h, 08bh, 0d0h, 03bh ; 0x3500
        DB 046h, 0feh, 074h, 014h, 083h, 0fah, 0ffh, 075h, 005h, 0b8h, 0ffh, 0ffh, 0ebh, 008h, 08bh, 046h ; 0x3510
        DB 00ch, 003h, 0c2h, 02bh, 046h, 0feh, 0ebh, 003h, 08bh, 046h, 00ch, 05fh, 05eh, 0c9h, 04dh, 0cbh ; 0x3520
FN3530:
@Op1_3530$qnv:                          ; = FN3530 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 006h, 056h, 057h, 0c7h, 046h, 0fah, 000h, 000h, 08ch, 05eh ; 0x3530
        DB 0feh, 0c7h, 046h, 0fch, 0d4h, 039h, 0ebh, 023h, 0c4h, 05eh, 0fch, 026h, 0f6h, 047h, 002h, 003h ; 0x3540
        DB 074h, 012h, 026h, 083h, 03fh, 000h, 07dh, 00ch, 0ffh, 076h, 0feh, 053h, 090h, 00eh, 0e8h, 0cbh ; 0x3550
        DB 0f3h, 083h, 0c4h, 004h, 083h, 046h, 0fch, 014h, 0ffh, 046h, 0fah, 08bh, 046h, 0fah, 03bh, 006h ; 0x3560
        DB 0bch, 03dh, 072h, 0d4h, 05fh, 05eh, 0c9h, 04dh, 0cbh, 000h ; 0x3570
FN357a:
@Op1_357a$qnv:                          ; = FN357A (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h          ; 0x357a
        DB 01eh, 08bh, 04eh, 00ch, 0b4h, 043h, 08ah, 046h, 00ah, 0c5h, 056h, 006h, 0cdh, 021h, 01fh, 072h ; 0x3580
        DB 003h, 091h, 0ebh, 004h, 050h, 0e8h, 002h, 0e9h, 05fh, 05eh, 05dh, 04dh, 0cbh, 000h ; 0x3590
FN359e:
@Op1_359e$qnv:                          ; = FN359E (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h                                  ; 0x359e
        DB 08bh, 0ech, 056h, 057h, 0b4h, 03eh, 08bh, 05eh, 006h, 0cdh, 021h, 072h, 00ch, 003h, 0dbh, 0c7h ; 0x35a0
        DB 087h, 0beh, 03dh, 000h, 000h, 033h, 0c0h, 0ebh, 004h, 050h, 0e8h, 0ddh, 0e8h, 05fh, 05eh, 05dh ; 0x35b0
        DB 04dh, 0cbh                                  ; 0x35c0
FN35c2:
@Op1_35c2$qnv:                          ; = FN35C2 (the ord-1 band wiring public, the band mint law)
; e8 -> 0x359e intra-cell (from 0x35c2)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0ffh, 076h, 006h, 00eh, 0e8h, 0cfh, 0ffh, 059h ; 0x35c2
        DB 05fh, 05eh, 05dh, 04dh, 0cbh, 000h          ; 0x35d0
FN35d6:
@Op1_35d6$qnv:                          ; = FN35D6 (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 056h, 057h, 01eh, 08bh, 04eh, 004h, 0b4h ; 0x35d6
        DB 03ch, 0c5h, 056h, 006h, 0cdh, 021h, 01fh, 072h, 002h, 0ebh, 004h, 050h, 0e8h, 0abh, 0e8h, 05fh ; 0x35e0
        DB 05eh, 05dh, 0c2h, 006h, 000h                ; 0x35f0
FN35f5:
@Op1_35f5$qnv:                          ; = FN35F5 (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 056h, 057h, 08bh, 05eh, 004h, 02bh, 0c9h, 02bh ; 0x35f5
        DB 0d2h, 0b4h, 040h, 0cdh, 021h, 05fh, 05eh, 05dh, 0c2h, 002h, 000h ; 0x3600

; DEBT rows:
;   0x3253 st5 -> (1,0x3530) EMITTED (step 2b record program)
;   0x324d st2 -> (1,0x3530) EMITTED (step 2b record program)

_TEXT  ENDS
        END
