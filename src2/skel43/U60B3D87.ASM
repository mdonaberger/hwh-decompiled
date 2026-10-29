; U60B3D87.ASM - UNLOCK.EXE ord-1 _TEXT band cell [0x360b,0x3d87) (1916 B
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
; zone md5 d031a9faff5e07e7f3924ffbb9f2e23c fixups 2 span 1916 B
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
;         boundary); RSP graft in the cell-run before EXT43.OBJ; mints 12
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

        PUBLIC  @Op1_360b$qnv
        PUBLIC  @Op1_379a$qnv
        PUBLIC  @Op1_37ed$qnv
        PUBLIC  @Op1_3808$qnv
        PUBLIC  @Op1_3872$qnv
        PUBLIC  @Op1_3890$qnv
        PUBLIC  @Op1_392a$qnv
        PUBLIC  @Op1_395c$qnv
        PUBLIC  @Op1_3a5a$qnv
        PUBLIC  @Op1_3a24$qnv
        PUBLIC  @Op1_3a9a$qnv
        PUBLIC  @Op1_3a71$qnv
        PUBLIC  @Op1_3b1a$qnv
        PUBLIC  @Op1_3b69$qnv
        PUBLIC  @Op1_3d10$qnv

        EXTRN   @Op1_1e62$qnv:FAR
_TEXT  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

FN360b:
@Op1_360b$qnv:                          ; = FN360B (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h                ; 0x360b
        DB 0ech, 008h, 056h, 057h, 0f7h, 046h, 00ah, 000h, 0c0h, 075h, 009h, 0a1h, 022h, 03eh, 025h, 000h ; 0x3610
        DB 0c0h, 009h, 046h, 00ah, 0a1h, 030h, 000h, 089h, 046h, 0fah, 06ah, 000h, 0ffh, 076h, 008h, 0ffh ; 0x3620
        DB 076h, 006h, 090h, 00eh, 0e8h, 043h, 0ffh, 083h, 0c4h, 006h, 089h, 046h, 0feh, 083h, 07eh, 0feh ; 0x3630
        DB 0ffh, 075h, 00dh, 083h, 03eh, 026h, 03eh, 002h, 074h, 006h, 0ffh, 036h, 026h, 03eh, 0ebh, 058h ; 0x3640
        DB 08bh, 046h, 0fah, 0a3h, 030h, 000h, 0f6h, 046h, 00bh, 001h, 074h, 076h, 0a1h, 024h, 03eh, 021h ; 0x3650
        DB 046h, 00ch, 08bh, 046h, 00ch, 0a9h, 080h, 001h, 075h, 005h, 06ah, 001h, 0e8h, 02bh, 0e8h, 083h ; 0x3660
        DB 07eh, 0feh, 0ffh, 075h, 02bh, 0f6h, 046h, 00ch, 080h, 074h, 004h, 033h, 0c0h, 0ebh, 003h, 0b8h ; 0x3670
        DB 001h, 000h, 089h, 046h, 0feh, 0f6h, 046h, 00ah, 0f0h, 074h, 02eh, 0ffh, 076h, 008h, 0ffh, 076h ; 0x3680
        DB 006h, 06ah, 000h, 0e8h, 040h, 0ffh, 089h, 046h, 0f8h, 00bh, 0c0h, 07dh, 011h, 0e9h, 0f2h, 000h ; 0x3690
        DB 0f6h, 046h, 00bh, 004h, 074h, 02ch, 06ah, 050h, 0e8h, 0efh, 0e7h, 0e9h, 0e7h, 000h, 0ffh, 076h ; 0x36a0
        DB 0f8h, 090h, 00eh, 0e8h, 0e8h, 0feh, 059h, 0ebh, 019h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh ; 0x36b0
        DB 076h, 0feh, 0e8h, 011h, 0ffh, 089h, 046h, 0f8h, 00bh, 0c0h, 07ch, 003h, 0e9h, 081h, 000h, 0e9h ; 0x36c0
; e8 -> 0x379a intra-cell (from 0x36d0)
        DB 0c0h, 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0bah, 000h ; 0x36d0
; e8 -> 0x3890 intra-cell (from 0x36e0)
        DB 083h, 0c4h, 006h, 089h, 046h, 0f8h, 00bh, 0c0h, 07ch, 066h, 06ah, 000h, 050h, 090h, 00eh, 0e8h ; 0x36e0
        DB 09eh, 001h, 083h, 0c4h, 004h, 089h, 046h, 0fch, 0a8h, 080h, 074h, 024h, 081h, 04eh, 00ah, 000h ; 0x36f0
        DB 020h, 0f7h, 046h, 00ah, 000h, 080h, 074h, 024h, 025h, 0ffh, 000h, 00dh, 020h, 000h, 06ah, 000h ; 0x3700
; e8 -> 0x3890 intra-cell (from 0x3710)
        DB 050h, 06ah, 001h, 0ffh, 076h, 0f8h, 090h, 00eh, 0e8h, 075h, 001h, 083h, 0c4h, 008h, 0ebh, 00ch ; 0x3710
        DB 0f6h, 046h, 00bh, 002h, 074h, 006h, 0ffh, 076h, 0f8h, 0e8h, 0c9h, 0feh, 0f6h, 046h, 0feh, 001h ; 0x3720
        DB 074h, 01eh, 0f6h, 046h, 00bh, 001h, 074h, 018h, 0f6h, 046h, 00ah, 0f0h, 074h, 012h, 06ah, 001h ; 0x3730
        DB 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 02dh, 0feh, 083h, 0c4h, 008h ; 0x3740
        DB 083h, 07eh, 0f8h, 000h, 07ch, 03ch, 0c7h, 006h, 04eh, 044h ; 0x3750
        DB      000h,000h                        ; 0x375a st2 +add1 -> (1,0x1e62) SIDECAR (TailSeat129: the 117 E law, boot-20 falsifier img 62 1e baked)
        DB 0c7h, 006h, 04ch, 044h ; 0x375c
        DB      0ffh,0ffh                        ; 0x3760 st5 -> (1,0x1e62) SIDECAR (TailSeat129: the st5 fd56 law)
        DB 0f6h, 046h, 00bh, 003h, 074h, 005h, 0b8h, 000h, 010h, 0ebh, 002h, 033h, 0c0h, 08bh ; 0x3762
        DB 056h, 00ah, 081h, 0e2h, 0ffh, 0f8h, 00bh, 0c2h, 050h, 0f6h, 046h, 0feh, 001h, 074h, 004h, 033h ; 0x3770
        DB 0c0h, 0ebh, 003h, 0b8h, 000h, 001h, 05ah, 00bh, 0d0h, 08bh, 05eh, 0f8h, 003h, 0dbh, 089h, 097h ; 0x3780
        DB 0beh, 03dh, 08bh, 046h, 0f8h, 05fh, 05eh, 0c9h, 04dh, 0cbh ; 0x3790
FN379a:
@Op1_379a$qnv:                          ; = FN379A (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech          ; 0x379a
        DB 002h, 056h, 057h, 0b0h, 001h, 08bh, 04eh, 00ah, 0f7h, 0c1h, 002h, 000h, 075h, 00ah, 0b0h, 002h ; 0x37a0
        DB 0f7h, 0c1h, 004h, 000h, 075h, 002h, 0b0h, 000h, 01eh, 0c5h, 056h, 006h, 0b1h, 0f0h, 022h, 04eh ; 0x37b0
        DB 00ah, 00ah, 0c1h, 0b4h, 03dh, 0cdh, 021h, 01fh, 072h, 01ah, 089h, 046h, 0feh, 08bh, 046h, 00ah ; 0x37c0
        DB 025h, 0ffh, 0b8h, 00dh, 000h, 080h, 08bh, 05eh, 0feh, 003h, 0dbh, 089h, 087h, 0beh, 03dh, 08bh ; 0x37d0
        DB 046h, 0feh, 0ebh, 004h, 050h, 0e8h, 0b2h, 0e6h, 05fh, 05eh, 0c9h, 04dh, 0cbh ; 0x37e0
FN37ed:
@Op1_37ed$qnv:                          ; = FN37ED (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh                            ; 0x37ed
; e8 -> 0x379a intra-cell (from 0x37f0)
        DB 0ech, 056h, 057h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 09ah, 0ffh ; 0x37f0
        DB 083h, 0c4h, 006h, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x3800
FN3808:
@Op1_3808$qnv:                          ; = FN3808 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 08bh, 05eh ; 0x3808
        DB 006h, 003h, 0dbh, 0f6h, 087h, 0beh, 03dh, 001h, 074h, 004h, 06ah, 005h, 0ebh, 04ch, 0a1h, 044h ; 0x3810
        DB 042h, 00bh, 006h, 046h, 042h, 074h, 022h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0bdh, 0e6h, 059h ; 0x3820
        DB 00bh, 0c0h, 074h, 015h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 01eh, 044h ; 0x3830
        DB 042h, 083h, 0c4h, 006h, 08bh, 046h, 00ch, 0ebh, 024h, 01eh, 0b4h, 040h, 08bh, 05eh, 006h, 08bh ; 0x3840
        DB 04eh, 00ch, 0c5h, 056h, 008h, 0cdh, 021h, 01fh, 072h, 00fh, 050h, 08bh, 05eh, 006h, 003h, 0dbh ; 0x3850
        DB 081h, 08fh, 0beh, 03dh, 000h, 010h, 058h, 0ebh, 004h, 050h, 0e8h, 02dh, 0e6h, 05fh, 05eh, 05dh ; 0x3860
        DB 04dh, 0cbh                                  ; 0x3870
FN3872:
@Op1_3872$qnv:                          ; = FN3872 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x3872
; e8 -> 0x3808 intra-cell (from 0x3880)
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 080h, 0ffh, 083h, 0c4h, 008h, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x3880
FN3890:
@Op1_3890$qnv:                          ; = FN3890 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 002h, 056h, 057h, 08bh, 05eh, 008h, 083h, 0fbh, 00fh, 077h ; 0x3890
        DB 00eh, 003h, 0dbh, 02eh, 0ffh, 0a7h, 0ffh, 038h, 0c7h, 046h, 0feh, 000h, 000h, 0ebh, 005h, 0c7h ; 0x38a0
        DB 046h, 0feh, 001h, 000h, 083h, 07eh, 0feh, 000h, 074h, 01ah, 08bh, 046h, 00ch, 083h, 03eh, 032h ; 0x38b0
        DB 000h, 000h, 074h, 00ah, 00fh, 000h, 0e0h, 074h, 005h, 0b8h, 013h, 000h, 0ebh, 028h, 01eh, 08eh ; 0x38c0
        DB 0d8h, 08bh, 056h, 00ah, 0b4h, 044h, 08ah, 046h, 008h, 08bh, 05eh, 006h, 08bh, 04eh, 00eh, 0cdh ; 0x38d0
        DB 021h, 083h, 07eh, 0feh, 000h, 074h, 001h, 01fh, 072h, 00ch, 083h, 07eh, 008h, 000h, 075h, 004h ; 0x38e0
        DB 08bh, 0c2h, 0ebh, 006h, 0ebh, 004h, 050h, 0e8h, 0a0h, 0e5h, 05fh, 05eh, 0c9h, 04dh, 0cbh, 0a8h ; 0x38f0
        DB 038h, 0afh, 038h, 0afh, 038h, 0afh, 038h, 0afh, 038h, 0afh, 038h, 0a8h, 038h, 0a8h, 038h, 0a8h ; 0x3900
        DB 038h, 0a8h, 038h, 0a8h, 038h, 0afh, 038h, 0afh, 038h, 0afh, 038h, 0a8h, 038h, 0a8h, 038h, 000h ; 0x3910
        DB 056h, 057h, 08ch, 0dah, 0b8h, 048h, 042h, 05fh, 05eh, 0cbh ; 0x3920
FN392a:
@Op1_392a$qnv:                          ; = FN392A (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h          ; 0x392a
        DB 08bh, 056h, 006h, 083h, 0fah, 0ffh, 075h, 005h, 0b8h, 0ffh, 0ffh, 0ebh, 01ah, 08ah, 0c2h, 0b4h ; 0x3930
        DB 000h, 08bh, 0d8h, 0f6h, 087h, 085h, 042h, 008h, 074h, 009h, 08ah, 0c2h, 0b4h, 000h, 005h, 0e0h ; 0x3940
        DB 0ffh, 0ebh, 004h, 08ah, 0c2h, 0b4h, 000h, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x3950
@Op1_395c$qnv:                           ; = iso 0x395c (the 017 §2.2 label-round Tier B public)
        DB 056h, 096h, 092h, 085h ; 0x395c
        DB 0c0h, 074h, 002h, 0f7h, 0e3h, 0e3h, 005h, 091h, 0f7h, 0e6h, 003h, 0c1h, 096h, 0f7h, 0e3h, 003h ; 0x3960
        DB 0d6h, 05eh, 0cbh, 059h, 00eh, 051h, 033h, 0c9h, 0ebh, 016h, 059h, 00eh, 051h, 0b9h, 001h, 000h ; 0x3970
        DB 0ebh, 00eh, 059h, 00eh, 051h, 0b9h, 002h, 000h, 0ebh, 006h, 059h, 00eh, 051h, 0b9h, 003h, 000h ; 0x3980
        DB 055h, 056h, 057h, 08bh, 0ech, 08bh, 0f9h, 08bh, 046h, 00ah, 08bh, 056h, 00ch, 08bh, 05eh, 00eh ; 0x3990
        DB 08bh, 04eh, 010h, 00bh, 0c9h, 075h, 008h, 00bh, 0d2h, 074h, 069h, 00bh, 0dbh, 074h, 065h, 0f7h ; 0x39a0
        DB 0c7h, 001h, 000h, 075h, 01ch, 00bh, 0d2h, 079h, 00ah, 0f7h, 0dah, 0f7h, 0d8h, 083h, 0dah, 000h ; 0x39b0
        DB 083h, 0cfh, 00ch, 00bh, 0c9h, 079h, 00ah, 0f7h, 0d9h, 0f7h, 0dbh, 083h, 0d9h, 000h, 083h, 0f7h ; 0x39c0
        DB 004h, 08bh, 0e9h, 0b9h, 020h, 000h, 057h, 033h, 0ffh, 033h, 0f6h, 0d1h, 0e0h, 0d1h, 0d2h, 0d1h ; 0x39d0
        DB 0d6h, 0d1h, 0d7h, 03bh, 0fdh, 072h, 00bh, 077h, 004h, 03bh, 0f3h, 072h, 005h, 02bh, 0f3h, 01bh ; 0x39e0
        DB 0fdh, 040h, 0e2h, 0e7h, 05bh, 0f7h, 0c3h, 002h, 000h, 074h, 006h, 08bh, 0c6h, 08bh, 0d7h, 0d1h ; 0x39f0
        DB 0ebh, 0f7h, 0c3h, 004h, 000h, 074h, 007h, 0f7h, 0dah, 0f7h, 0d8h, 083h, 0dah, 000h, 05fh, 05eh ; 0x3a00
        DB 05dh, 0cah, 008h, 000h, 0f7h, 0f3h, 0f7h, 0c7h, 002h, 000h, 074h, 001h, 092h, 033h, 0d2h, 0ebh ; 0x3a10
        DB 0edh, 05bh, 00eh, 053h ; 0x3a20
@Op1_3a24$qnv:                           ; = iso 0x3a24 (the 017 §2.2 label-round Tier B public)
        DB 080h, 0f9h, 010h, 073h, 010h, 08bh, 0d8h, 0d3h, 0e0h, 0d3h, 0e2h, 0f6h ; 0x3a24
        DB 0d9h, 080h, 0c1h, 010h, 0d3h, 0ebh, 00bh, 0d3h, 0cbh, 080h, 0e9h, 010h, 092h, 033h, 0c0h, 0d3h ; 0x3a30
        DB 0e2h, 0cbh, 056h, 096h, 092h, 085h, 0c0h, 074h, 002h, 0f7h, 0e3h, 0e3h, 005h, 091h, 0f7h, 0e6h ; 0x3a40
        DB 003h, 0c1h, 096h, 0f7h, 0e3h, 003h, 0d6h, 05eh, 0c3h, 000h ; 0x3a50
FN3a5a:
@Op1_3a5a$qnv:                          ; = FN3A5A (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h          ; 0x3a5a
        DB 08bh, 046h, 006h, 0c7h, 006h, 088h, 043h, 000h, 000h, 0a3h, 086h, 043h, 05fh, 05eh, 05dh, 04dh ; 0x3a60
        DB 0cbh ; 0x3a70
@Op1_3a71$qnv:                           ; = iso 0x3a71 (the 017 §2.2 label-round Tier B public)
        DB 056h, 057h, 08bh, 00eh, 088h, 043h, 08bh, 01eh, 086h, 043h, 0bah, 05ah, 001h, 0b8h, 035h ; 0x3a71
; e8 -> 0x3a42 intra-cell (from 0x3a80)
        DB 04eh, 0e8h, 0beh, 0ffh, 005h, 001h, 000h, 083h, 0d2h, 000h, 089h, 016h, 088h, 043h, 0a3h, 086h ; 0x3a80
        DB 043h, 0a1h, 088h, 043h, 025h, 0ffh, 07fh, 05fh, 05eh, 0cbh ; 0x3a90
FN3a9a:
@Op1_3a9a$qnv:                          ; = FN3A9A (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 083h, 0ech, 022h          ; 0x3a9a
        DB 056h, 057h, 006h, 0c4h, 07eh, 00ah, 08bh, 05eh, 008h, 083h, 0fbh, 024h, 077h, 05ch, 080h, 0fbh ; 0x3aa0
        DB 002h, 072h, 057h, 08bh, 046h, 00eh, 08bh, 04eh, 010h, 00bh, 0c9h, 07dh, 012h, 080h, 07eh, 006h ; 0x3ab0
        DB 000h, 074h, 00ch, 026h, 0c6h, 005h, 02dh, 047h, 0f7h, 0d9h, 0f7h, 0d8h, 083h, 0d9h, 000h, 08dh ; 0x3ac0
        DB 076h, 0deh, 0e3h, 010h, 091h, 02bh, 0d2h, 0f7h, 0f3h, 091h, 0f7h, 0f3h, 036h, 088h, 014h, 046h ; 0x3ad0
        DB 0e3h, 00ah, 0ebh, 0f0h, 02bh, 0d2h, 0f7h, 0f3h, 036h, 088h, 014h, 046h, 00bh, 0c0h, 075h, 0f4h ; 0x3ae0
        DB 08dh, 04eh, 0deh, 0f7h, 0d9h, 003h, 0ceh, 0fch, 04eh, 036h, 08ah, 004h, 02ch, 00ah, 073h, 004h ; 0x3af0
        DB 004h, 03ah, 0ebh, 003h, 002h, 046h, 004h, 0aah, 0e2h, 0eeh, 0b0h, 000h, 0aah, 007h, 08bh, 056h ; 0x3b00
        DB 00ch, 08bh, 046h, 00ah, 05fh, 05eh, 0c9h, 0c2h, 00eh, 000h ; 0x3b10
FN3b1a:
@Op1_3b1a$qnv:                          ; = FN3B1A (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 056h, 057h, 06ah          ; 0x3b1a
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 004h, 06ah, 00ah, 06ah, 000h, 06ah, 061h ; 0x3b20
; e8 -> 0x3a9a intra-cell (from 0x3b30)
        DB 0e8h, 067h, 0ffh, 05fh, 05eh, 05dh, 0c2h, 006h, 000h, 000h, 056h, 057h, 053h, 080h, 0ebh, 030h ; 0x3b30
        DB 072h, 022h, 080h, 0fbh, 009h, 076h, 012h, 080h, 0fbh, 02ah, 077h, 005h, 080h, 0ebh, 007h, 0ebh ; 0x3b40
        DB 003h, 080h, 0ebh, 027h, 080h, 0fbh, 009h, 076h, 00bh, 03ah, 0d9h, 073h, 007h, 044h, 044h, 0f8h ; 0x3b50
        DB 0b7h, 000h, 0ebh, 002h, 05bh, 0f9h, 05fh, 05eh, 0c3h ; 0x3b60
FN3b69:
@Op1_3b69$qnv:                          ; = FN3B69 (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 083h, 0ech, 006h, 056h    ; 0x3b69
        DB 057h, 0c6h, 046h, 0ffh, 000h, 0c7h, 046h, 0fch, 000h, 000h, 0c7h, 046h, 0fah, 001h, 000h, 0ffh ; 0x3b70
        DB 046h, 0fch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 056h, 004h, 083h, 0c4h, 004h, 00bh, 0c0h ; 0x3b80
        DB 07ch, 073h, 098h, 093h, 0f6h, 0c3h, 080h, 075h, 008h, 0bfh, 085h, 042h, 0f6h, 001h, 001h, 075h ; 0x3b90
        DB 0deh, 093h, 0ffh, 04eh, 00eh, 07ch, 065h, 03ch, 02bh, 074h, 007h, 03ch, 02dh, 075h, 01bh, 0feh ; 0x3ba0
        DB 046h, 0ffh, 0ffh, 04eh, 00eh, 07ch, 055h, 0ffh, 046h, 0fch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x3bb0
        DB 0ffh, 056h, 004h, 083h, 0c4h, 004h, 00bh, 0c0h, 07ch, 03bh, 02bh, 0f6h, 08bh, 0feh, 08bh, 04eh ; 0x3bc0
        DB 00ch, 0e3h, 057h, 083h, 0f9h, 024h, 077h, 034h, 080h, 0f9h, 002h, 072h, 02fh, 03ch, 030h, 075h ; 0x3bd0
        DB 07ah, 080h, 0f9h, 010h, 075h, 073h, 0ffh, 04eh, 00eh, 07ch, 03ch, 0ffh, 046h, 0fch, 0ffh, 076h ; 0x3be0
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 056h, 004h, 083h, 0c4h, 004h, 03ch, 078h, 074h, 05bh, 03ch, 058h ; 0x3bf0
        DB 074h, 057h, 0e9h, 081h, 000h, 0c7h, 046h, 0fah, 0ffh, 0ffh, 0ebh, 005h, 0c7h, 046h, 0fah, 000h ; 0x3c00
        DB 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 050h, 0ffh, 056h, 006h, 083h, 0c4h, 006h, 0ffh, 04eh ; 0x3c10
        DB 0fch, 02bh, 0c0h, 099h, 0e9h, 0bah, 000h, 0e9h, 0a7h, 000h, 03ch, 030h, 0c7h, 046h, 00ch, 00ah ; 0x3c20
        DB 000h, 075h, 028h, 0ffh, 04eh, 00eh, 07ch, 0efh, 0ffh, 046h, 0fch, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x3c30
        DB 008h, 0ffh, 056h, 004h, 083h, 0c4h, 004h, 0c7h, 046h, 00ch, 008h, 000h, 03ch, 078h, 074h, 004h ; 0x3c40
; e8 -> 0x3b3a intra-cell (from 0x3c50)
        DB 03ch, 058h, 075h, 032h, 0c7h, 046h, 00ch, 010h, 000h, 0ebh, 017h, 08bh, 04eh, 00ch, 093h, 0e8h ; 0x3c50
        DB 0d8h, 0feh, 093h, 072h, 0a7h, 096h, 0ebh, 00ah, 096h, 0f7h, 066h, 00ch, 003h, 0f0h, 013h, 0fah ; 0x3c60
        DB 075h, 031h, 0ffh, 04eh, 00eh, 07ch, 05ah, 0ffh, 046h, 0fch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x3c70
; e8 -> 0x3b3a intra-cell (from 0x3c80)
        DB 0ffh, 056h, 004h, 083h, 0c4h, 004h, 08bh, 04eh, 00ch, 093h, 0e8h, 0adh, 0feh, 093h, 073h, 0d8h ; 0x3c80
        DB 0ebh, 02fh, 096h, 0f7h, 0e1h, 097h, 087h, 0cah, 0f7h, 0e2h, 003h, 0f7h, 013h, 0c1h, 097h, 012h ; 0x3c90
        DB 0d6h, 075h, 052h, 0ffh, 04eh, 00eh, 07ch, 029h, 0ffh, 046h, 0fch, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x3ca0
; e8 -> 0x3b3a intra-cell (from 0x3cb0)
        DB 008h, 0ffh, 056h, 004h, 083h, 0c4h, 004h, 08bh, 04eh, 00ch, 093h, 0e8h, 07ch, 0feh, 093h, 073h ; 0x3cb0
        DB 0d1h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 050h, 0ffh, 056h, 006h, 083h, 0c4h, 006h, 0ffh, 04eh ; 0x3cc0
        DB 0fch, 08bh, 0d7h, 096h, 080h, 07eh, 0ffh, 000h, 074h, 007h, 0f7h, 0dah, 0f7h, 0d8h, 083h, 0dah ; 0x3cd0
        DB 000h, 0c4h, 07eh, 010h, 08bh, 05eh, 0fch, 026h, 001h, 01dh, 0c4h, 07eh, 014h, 08bh, 05eh, 0fah ; 0x3ce0
        DB 026h, 089h, 01dh, 0ebh, 016h, 0b8h, 0ffh, 0ffh, 0bah, 0ffh, 07fh, 002h, 046h, 0ffh, 080h, 0d4h ; 0x3cf0
        DB 000h, 083h, 0d2h, 000h, 0c7h, 046h, 0fah, 002h, 000h, 0ebh, 0d6h, 05fh, 05eh, 0c9h, 0c3h, 000h ; 0x3d00
FN3d10:
@Op1_3d10$qnv:                          ; = FN3D10 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 006h, 055h, 0c4h, 076h, 006h, 0fch, 02bh, 0c0h, 099h, 0b9h ; 0x3d10
        DB 00ah, 000h, 0b7h, 000h, 0bfh, 085h, 042h, 026h, 08ah, 01ch, 046h, 0f6h, 001h, 001h, 075h, 0f7h ; 0x3d20
        DB 0bdh, 000h, 000h, 080h, 0fbh, 02bh, 074h, 006h, 080h, 0fbh, 02dh, 075h, 005h, 045h, 026h, 08ah ; 0x3d30
        DB 01ch, 046h, 080h, 0fbh, 039h, 077h, 02fh, 080h, 0ebh, 030h, 072h, 02ah, 0f7h, 0e1h, 003h, 0c3h ; 0x3d40
        DB 012h, 0d6h, 074h, 0eah, 0ebh, 012h, 08bh, 0fah, 0b9h, 00ah, 000h, 0f7h, 0e1h, 097h, 087h, 0d1h ; 0x3d50
        DB 0f7h, 0e2h, 092h, 097h, 003h, 0c3h, 013h, 0d1h, 026h, 08ah, 01ch, 046h, 080h, 0fbh, 039h, 077h ; 0x3d60
        DB 005h, 080h, 0ebh, 030h, 073h, 0e0h, 04dh, 07ch, 007h, 0f7h, 0dah, 0f7h, 0d8h, 083h, 0dah, 000h ; 0x3d70
        DB 05dh, 007h, 05fh, 05eh, 05dh, 04dh, 0cbh    ; 0x3d80

; DEBT rows:
;   0x375a st2 -> (1,0x1e62) EMITTED (step 2b record program)
;   0x3760 st5 -> (1,0x1e62) EMITTED (step 2b record program)

_TEXT  ENDS
        END
