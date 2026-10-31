; U89A1F52.ASM - UNLOCK.EXE ord-1 _TEXT band cell [0x189a,0x1f52) (1720 B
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
; zone md5 7de7f9fedf70289f3777b3465b440027 fixups 0 span 1720 B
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
;         boundary); RSP graft in the cell-run before EXT43.OBJ; mints 14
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

        PUBLIC  @Op1_189a$qnv
        PUBLIC  @Op1_1994$qnv
        PUBLIC  @Op1_1a11$qnv
        PUBLIC  @Op1_1b2b$qnv
        PUBLIC  @Op1_1c76$qnv
        PUBLIC  @Op1_1cb0$qnv
        PUBLIC  @Op1_1cce$qnv
        PUBLIC  @Op1_1ce6$qnv
        PUBLIC  @Op1_1e7c$qnv
        PUBLIC  @Op1_1e9a$qnv
        PUBLIC  @Op1_1ed8$qnv
        PUBLIC  @Op1_1eec$qnv
        PUBLIC  @Op1_1f04$qnv
        PUBLIC  @Op1_1f34$qnv
        PUBLIC  @Op1_1e62$qnv

_TEXT  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

FN189a:
@Op1_189a$qnv:                          ; = FN189A (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech          ; 0x189a
        DB 002h, 056h, 057h, 0ffh, 076h, 008h, 00eh, 0e8h, 03fh, 0ffh, 059h, 089h, 046h, 0feh, 083h, 07eh ; 0x18a0
        DB 0feh, 000h, 074h, 014h, 0ffh, 076h, 0feh, 00eh, 0e8h, 00fh, 0ffh, 059h, 00bh, 0c0h, 074h, 008h ; 0x18b0
        DB 0ffh, 076h, 0feh, 00eh, 0e8h, 0c5h, 0feh, 059h, 05fh, 05eh, 0c9h, 04dh, 0cbh, 056h, 057h, 08ch ; 0x18c0
        DB 016h, 038h, 039h, 06ah, 018h, 00eh, 0e8h, 02fh, 0ffh, 059h, 089h, 016h, 03ch, 039h, 0a3h, 03ah ; 0x18d0
        DB 039h, 0c4h, 01eh, 03ah, 039h, 026h, 0c7h, 047h, 016h, 0edh, 0feh, 036h, 081h, 03eh, 01ah, 000h ; 0x18e0
        DB 0edh, 0feh, 075h, 02bh, 0c4h, 01eh, 03ah, 039h, 026h, 08ch, 057h, 002h, 026h, 0c7h, 007h, 010h ; 0x18f0
        DB 000h, 0c4h, 01eh, 03ah, 039h, 026h, 08ch, 057h, 00ah, 026h, 0c7h, 047h, 008h, 016h, 000h, 0c4h ; 0x1900
        DB 01eh, 03ah, 039h, 026h, 08ch, 057h, 006h, 026h, 0c7h, 047h, 004h, 014h, 000h, 0ebh, 06bh, 08bh ; 0x1910
        DB 016h, 03ch, 039h, 0a1h, 03ah, 039h, 005h, 00ch, 000h, 0c4h, 01eh, 03ah, 039h, 026h, 089h, 057h ; 0x1920
        DB 002h, 026h, 089h, 007h, 08bh, 016h, 03ch, 039h, 0a1h, 03ah, 039h, 005h, 010h, 000h, 0c4h, 01eh ; 0x1930
        DB 03ah, 039h, 026h, 089h, 057h, 006h, 026h, 089h, 047h, 004h, 08bh, 016h, 03ch, 039h, 0a1h, 03ah ; 0x1940
        DB 039h, 005h, 012h, 000h, 0c4h, 01eh, 03ah, 039h, 026h, 089h, 057h, 00ah, 026h, 089h, 047h, 008h ; 0x1950
        DB 0c4h, 01eh, 03ah, 039h, 026h, 0c7h, 047h, 00eh, 000h, 000h, 026h, 0c7h, 047h, 00ch, 000h, 000h ; 0x1960
        DB 0c4h, 01eh, 03ah, 039h, 026h, 0c7h, 047h, 010h, 0ffh, 0ffh, 00eh, 0e8h, 0dch, 0feh, 0c4h, 01eh ; 0x1970
        DB 03ah, 039h, 026h, 089h, 057h, 014h, 026h, 089h, 047h, 012h, 08bh, 016h, 03ch, 039h, 0a1h, 03ah ; 0x1980
        DB 039h, 05fh, 05eh, 0cbh                      ; 0x1990
FN1994:
@Op1_1994$qnv:                          ; = FN1994 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 006h, 056h, 057h, 0a1h, 036h, 039h ; 0x1994
        DB 089h, 046h, 0feh, 08bh, 016h, 01ch, 039h, 0a1h, 01ah, 039h, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x19a0
        DB 08bh, 046h, 006h, 001h, 006h, 036h, 039h, 00eh, 0e8h, 06ch, 0feh, 089h, 016h, 01ch, 039h, 0a3h ; 0x19b0
        DB 01ah, 039h, 0a1h, 01ah, 039h, 00bh, 006h, 01ch, 039h, 075h, 006h, 033h, 0d2h, 033h, 0c0h, 0ebh ; 0x19c0
        DB 03bh, 08bh, 046h, 0feh, 06bh, 0c0h, 006h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 036h ; 0x19d0
        DB 01ch, 039h, 0ffh, 036h, 01ah, 039h, 090h, 00eh, 0e8h, 01fh, 0f8h, 083h, 0c4h, 00ah, 0ffh, 076h ; 0x19e0
; e8 -> 0x189a intra-cell (from 0x19f0)
        DB 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0a2h, 0feh, 083h, 0c4h, 004h, 08bh, 046h, 0feh, 06bh, 0c0h ; 0x19f0
        DB 006h, 08bh, 016h, 01ch, 039h, 050h, 0a1h, 01ah, 039h, 05bh, 003h, 0c3h, 05fh, 05eh, 0c9h, 04dh ; 0x1a00
        DB 0cbh                                        ; 0x1a10
FN1a11:
@Op1_1a11$qnv:                          ; = FN1A11 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 00eh, 056h, 057h, 0c7h, 046h, 0fah, 000h, 000h, 0c7h ; 0x1a11
        DB 046h, 0f8h, 000h, 000h, 08bh, 016h, 01ch, 039h, 0a1h, 01ah, 039h, 089h, 056h, 0feh, 089h, 046h ; 0x1a20
        DB 0fch, 0ebh, 02fh, 0c4h, 05eh, 0fch, 026h, 08bh, 007h, 03bh, 046h, 006h, 075h, 003h, 0e9h, 0cdh ; 0x1a30
        DB 000h, 08bh, 046h, 0f8h, 00bh, 046h, 0fah, 075h, 015h, 0c4h, 05eh, 0fch, 026h, 083h, 03fh, 000h ; 0x1a40
        DB 075h, 00ch, 08bh, 056h, 0feh, 08bh, 046h, 0fch, 089h, 056h, 0fah, 089h, 046h, 0f8h, 083h, 046h ; 0x1a50
        DB 0fch, 006h, 0a1h, 036h, 039h, 06bh, 0c0h, 006h, 08bh, 016h, 01ah, 039h, 003h, 0d0h, 03bh, 056h ; 0x1a60
        DB 0fch, 077h, 0c0h, 08bh, 046h, 0f8h, 00bh, 046h, 0fah, 074h, 01dh, 0c4h, 05eh, 0f8h, 08bh, 046h ; 0x1a70
        DB 006h, 026h, 089h, 007h, 0c4h, 05eh, 0f8h, 08bh, 056h, 00ah, 08bh, 046h, 008h, 026h, 089h, 057h ; 0x1a80
        DB 004h, 026h, 089h, 047h, 002h, 0e9h, 087h, 000h, 08bh, 016h, 01ch, 039h, 0a1h, 01ah, 039h, 089h ; 0x1a90
        DB 056h, 0feh, 089h, 046h, 0fch, 0ebh, 03ch, 0c4h, 05eh, 0fch, 026h, 08bh, 007h, 03bh, 046h, 006h ; 0x1aa0
        DB 075h, 02dh, 0c4h, 05eh, 0fch, 026h, 08bh, 057h, 004h, 026h, 08bh, 047h, 002h, 089h, 056h, 0f6h ; 0x1ab0
        DB 089h, 046h, 0f4h, 08bh, 046h, 0f6h, 089h, 046h, 0f2h, 075h, 012h, 025h, 000h, 008h, 075h, 00dh ; 0x1ac0
        DB 0c4h, 05eh, 0f4h, 026h, 081h, 07fh, 016h, 0edh, 0feh, 075h, 02ah, 0ebh, 002h, 0ebh, 026h, 083h ; 0x1ad0
        DB 046h, 0fch, 006h, 0a1h, 036h, 039h, 06bh, 0c0h, 006h, 08bh, 016h, 01ah, 039h, 003h, 0d0h, 03bh ; 0x1ae0
; e8 -> 0x1994 intra-cell (from 0x1af0)
        DB 056h, 0fch, 077h, 0b3h, 06ah, 00ah, 00eh, 0e8h, 09ah, 0feh, 059h, 089h, 056h, 0feh, 089h, 046h ; 0x1af0
        DB 0fch, 00bh, 0c2h, 074h, 01fh, 0c4h, 05eh, 0fch, 08bh, 046h, 006h, 026h, 089h, 007h, 0c4h, 05eh ; 0x1b00
        DB 0fch, 08bh, 056h, 00ah, 08bh, 046h, 008h, 026h, 089h, 057h, 004h, 026h, 089h, 047h, 002h, 0b8h ; 0x1b10
        DB 001h, 000h, 0ebh, 002h, 033h, 0c0h, 05fh, 05eh, 0c9h, 04dh, 0cbh ; 0x1b20
FN1b2b:
@Op1_1b2b$qnv:                          ; = FN1B2B (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h                ; 0x1b2b
        DB 0ech, 00ch, 056h, 057h, 08ch, 05eh, 0f8h, 090h, 00eh, 0e8h, 0dfh, 0e5h, 08eh, 0d8h, 08ch, 016h ; 0x1b30
        DB 038h, 039h, 0a1h, 01ah, 039h, 00bh, 006h, 01ch, 039h, 075h, 00bh, 00eh, 0e8h, 0d8h, 0fch, 089h ; 0x1b40
        DB 016h, 01ch, 039h, 0a3h, 01ah, 039h, 08bh, 016h, 01ch, 039h, 0a1h, 01ah, 039h, 089h, 056h, 0f6h ; 0x1b50
        DB 089h, 046h, 0f4h, 0ebh, 074h, 0c4h, 05eh, 0f4h, 026h, 08bh, 007h, 03bh, 046h, 006h, 075h, 065h ; 0x1b60
        DB 0c4h, 05eh, 0f4h, 026h, 08bh, 057h, 004h, 026h, 08bh, 047h, 002h, 089h, 056h, 0feh, 089h, 046h ; 0x1b70
        DB 0fch, 08bh, 046h, 0feh, 089h, 046h, 0fah, 075h, 01fh, 025h, 000h, 008h, 075h, 01ah, 0c4h, 05eh ; 0x1b80
        DB 0fch, 026h, 081h, 07fh, 016h, 0edh, 0feh, 075h, 00fh, 08bh, 056h, 0feh, 08bh, 046h, 0fch, 089h ; 0x1b90
; e8 -> 0x18cd intra-cell (from 0x1ba0)
        DB 016h, 03ch, 039h, 0a3h, 03ah, 039h, 0ebh, 06ch, 00eh, 0e8h, 021h, 0fdh, 089h, 056h, 0feh, 089h ; 0x1ba0
        DB 046h, 0fch, 08bh, 056h, 0feh, 08bh, 046h, 0fch, 089h, 016h, 03ch, 039h, 0a3h, 03ah, 039h, 0c4h ; 0x1bb0
        DB 05eh, 0f4h, 08bh, 056h, 0feh, 08bh, 046h, 0fch, 026h, 089h, 057h, 004h, 026h, 089h, 047h, 002h ; 0x1bc0
        DB 08eh, 05eh, 0f8h, 0ebh, 042h, 083h, 046h, 0f4h, 006h, 0a1h, 036h, 039h, 06bh, 0c0h, 006h, 08bh ; 0x1bd0
; e8 -> 0x18cd intra-cell (from 0x1be0)
        DB 016h, 01ah, 039h, 003h, 0d0h, 03bh, 056h, 0f4h, 076h, 003h, 0e9h, 078h, 0ffh, 00eh, 0e8h, 0dch ; 0x1be0
        DB 0fch, 089h, 056h, 0feh, 089h, 046h, 0fch, 08bh, 056h, 0feh, 08bh, 046h, 0fch, 089h, 016h, 03ch ; 0x1bf0
; e8 -> 0x1a11 intra-cell (from 0x1c00)
        DB 039h, 0a3h, 03ah, 039h, 0ffh, 076h, 0feh, 0ffh, 076h, 0fch, 0ffh, 076h, 006h, 00eh, 0e8h, 000h ; 0x1c00
        DB 0feh, 083h, 0c4h, 006h, 08eh, 05eh, 0f8h, 08bh, 056h, 0feh, 08bh, 046h, 0fch, 05fh, 05eh, 0c9h ; 0x1c10
        DB 04dh, 0cbh, 056h, 057h, 08ch, 016h, 020h, 039h, 0c7h, 006h, 01eh, 039h, 010h, 000h, 08ch, 016h ; 0x1c20
        DB 028h, 039h, 0c7h, 006h, 026h, 039h, 016h, 000h, 08ch, 016h, 024h, 039h, 0c7h, 006h, 022h, 039h ; 0x1c30
        DB 014h, 000h, 0c4h, 01eh, 01eh, 039h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h, 007h, 000h ; 0x1c40
        DB 000h, 0c4h, 01eh, 026h, 039h, 026h, 08ch, 05fh, 002h, 026h, 0c7h, 007h, 0e0h, 037h, 0c4h, 01eh ; 0x1c50
        DB 022h, 039h, 026h, 0c7h, 007h, 0ffh, 0ffh, 036h, 0c7h, 006h, 01ah, 000h, 0edh, 0feh, 08ch, 0dah ; 0x1c60
        DB 0b8h, 01eh, 039h, 05fh, 05eh, 0cbh          ; 0x1c70
FN1c76:
@Op1_1c76$qnv:                          ; = FN1C76 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 002h, 056h, 057h, 016h ; 0x1c76
; e8 -> 0x1ce6 intra-cell (from 0x1c80)
        DB 08dh, 046h, 0feh, 050h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 05ah, 000h, 083h, 0c4h, 006h, 016h ; 0x1c80
; e8 -> 0x1cce intra-cell (from 0x1c90)
        DB 08dh, 046h, 0feh, 050h, 090h, 00eh, 0e8h, 035h, 000h, 083h, 0c4h, 004h, 08bh, 046h, 0feh, 03bh ; 0x1c90
        DB 046h, 006h, 075h, 004h, 033h, 0c0h, 0ebh, 003h, 0b8h, 0ffh, 0ffh, 05fh, 05eh, 0c9h, 04dh, 0cbh ; 0x1ca0
FN1cb0:
@Op1_1cb0$qnv:                          ; = FN1CB0 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 002h, 056h, 057h, 016h, 08dh, 046h, 0feh, 050h, 090h, 00eh ; 0x1cb0
; e8 -> 0x1cce intra-cell (from 0x1cc0)
        DB 0e8h, 00bh, 000h, 083h, 0c4h, 004h, 08bh, 046h, 0feh, 05fh, 05eh, 0c9h, 04dh, 0cbh ; 0x1cc0
FN1cce:
@Op1_1cce$qnv:                          ; = FN1CCE (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h                                  ; 0x1cce
        DB 08bh, 0ech, 056h, 057h, 0b4h, 019h, 0cdh, 021h, 0b4h, 000h, 040h, 0c4h, 05eh, 006h, 026h, 089h ; 0x1cd0
        DB 007h, 05fh, 05eh, 05dh, 04dh, 0cbh          ; 0x1ce0
FN1ce6:
@Op1_1ce6$qnv:                          ; = FN1CE6 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 08ah, 056h, 006h, 0feh ; 0x1ce6
        DB 0cah, 0b4h, 00eh, 0cdh, 021h, 0b4h, 000h, 0c4h, 05eh, 008h, 026h, 089h, 007h, 05fh, 05eh, 05dh ; 0x1cf0
        DB 04dh, 0cbh, 056h, 057h, 0bah, 005h, 000h, 0ebh, 020h, 08bh, 0dah, 003h, 0dbh, 0c7h, 087h, 0beh ; 0x1d00
        DB 03dh, 000h, 000h, 08bh, 0dah, 06bh, 0dbh, 014h, 08bh, 0cbh, 0c6h, 087h, 0d8h, 039h, 0ffh, 08bh ; 0x1d10
        DB 0c1h, 005h, 0d4h, 039h, 089h, 087h, 0e6h, 039h, 042h, 03bh, 016h, 0bch, 03dh, 072h, 0dah, 0a0h ; 0x1d20
; e8 -> 0x1eec intra-cell (from 0x1d30)
        DB 0d8h, 039h, 098h, 050h, 090h, 00eh, 0e8h, 0b3h, 001h, 059h, 00bh, 0c0h, 075h, 006h, 081h, 026h ; 0x1d30
        DB 0d6h, 039h, 0ffh, 0fdh, 068h, 000h, 002h, 0f6h, 006h, 0d7h, 039h, 002h, 074h, 005h, 0b8h, 001h ; 0x1d40
        DB 000h, 0ebh, 002h, 033h, 0c0h, 050h, 06ah, 000h, 06ah, 000h, 01eh, 068h, 0d4h, 039h, 090h, 00eh ; 0x1d50
; e8 -> 0x1eec intra-cell (from 0x1d60)
        DB 0e8h, 029h, 014h, 083h, 0c4h, 00ch, 0a0h, 0ech, 039h, 098h, 050h, 090h, 00eh, 0e8h, 07ch, 001h ; 0x1d60
        DB 059h, 00bh, 0c0h, 075h, 006h, 081h, 026h, 0eah, 039h, 0ffh, 0fdh, 068h, 000h, 002h, 0f6h, 006h ; 0x1d70
        DB 0ebh, 039h, 002h, 074h, 005h, 0b8h, 002h, 000h, 0ebh, 002h, 033h, 0c0h, 050h, 06ah, 000h, 06ah ; 0x1d80
        DB 000h, 01eh, 068h, 0e8h, 039h, 090h, 00eh, 0e8h, 0f2h, 013h, 083h, 0c4h, 00ch, 05fh, 05eh, 0c3h ; 0x1d90
        DB 056h, 057h, 0f6h, 006h, 0d6h, 039h, 004h, 074h, 028h, 01eh, 068h, 0d4h, 039h, 090h, 00eh, 0e8h ; 0x1da0
        DB 07ah, 00bh, 083h, 0c4h, 004h, 0ffh, 036h, 0deh, 039h, 0ffh, 036h, 0dch, 039h, 090h, 00eh, 0e8h ; 0x1db0
        DB 035h, 028h, 083h, 0c4h, 004h, 0c7h, 006h, 0d4h, 039h, 000h, 000h, 0c7h, 006h, 0dah, 039h, 000h ; 0x1dc0
        DB 000h, 0f6h, 006h, 0eah, 039h, 004h, 074h, 028h, 01eh, 068h, 0e8h, 039h, 090h, 00eh, 0e8h, 04bh ; 0x1dd0
        DB 00bh, 083h, 0c4h, 004h, 0ffh, 036h, 0f2h, 039h, 0ffh, 036h, 0f0h, 039h, 090h, 00eh, 0e8h, 006h ; 0x1de0
; e8 -> 0x1e32 intra-cell (from 0x1df0)
        DB 028h, 083h, 0c4h, 004h, 0c7h, 006h, 0e8h, 039h, 000h, 000h, 0c7h, 006h, 0eeh, 039h, 000h, 000h ; 0x1df0
        DB 0f6h, 006h, 026h, 03ah, 004h, 074h, 028h, 01eh, 068h, 024h, 03ah, 090h, 00eh, 0e8h, 01ch, 00bh ; 0x1e00
        DB 083h, 0c4h, 004h, 0ffh, 036h, 02eh, 03ah, 0ffh, 036h, 02ch, 03ah, 090h, 00eh, 0e8h, 0d7h, 027h ; 0x1e10
        DB 083h, 0c4h, 004h, 0c7h, 006h, 024h, 03ah, 000h, 000h, 0c7h, 006h, 02ah, 03ah, 000h, 000h, 0f6h ; 0x1e20
        DB 006h, 0feh, 039h, 004h, 074h, 028h, 01eh, 068h, 0fch, 039h, 090h, 00eh, 0e8h, 0edh, 00ah, 083h ; 0x1e30
        DB 0c4h, 004h, 0ffh, 036h, 006h, 03ah, 0ffh, 036h, 004h, 03ah, 090h, 00eh, 0e8h, 0a8h, 027h, 083h ; 0x1e40
        DB 0c4h, 004h, 0c7h, 006h, 0fch, 039h, 000h, 000h, 0c7h, 006h, 002h, 03ah, 000h, 000h, 05fh, 05eh ; 0x1e50
        DB 0c3h, 000h ; 0x1e60
@Op1_1e62$qnv:                          ; = iso 0x1e62 (the step-2b record-program public)
        DB 056h, 057h, 0bah, 002h, 000h, 0ebh, 00ah, 08bh, 0dah, 003h, 0dbh, 083h, 0bfh, 0beh ; 0x1e62
        DB 03dh, 000h, 042h, 03bh, 016h, 0bch, 03dh, 072h, 0f0h, 05fh, 05eh, 0cbh ; 0x1e70
FN1e7c:
@Op1_1e7c$qnv:                          ; = FN1E7C (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech                      ; 0x1e7c
        DB 056h, 057h, 01eh, 0b4h, 03bh, 0c5h, 056h, 006h, 0cdh, 021h, 01fh, 072h, 004h, 033h, 0c0h, 0ebh ; 0x1e80
; e8 -> 0x1e9a intra-cell (from 0x1e90)
        DB 004h, 050h, 0e8h, 005h, 000h, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x1e90
FN1e9a:
@Op1_1e9a$qnv:                          ; = FN1E9A (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 056h, 057h, 08bh          ; 0x1e9a
        DB 056h, 004h, 00bh, 0d2h, 07ch, 017h, 083h, 0fah, 058h, 07eh, 003h, 0bah, 057h, 000h, 089h, 016h ; 0x1ea0
        DB 026h, 03eh, 08bh, 0dah, 08ah, 087h, 028h, 03eh, 098h, 08bh, 0d0h, 0ebh, 00eh, 0f7h, 0dah, 03bh ; 0x1eb0
        DB 016h, 02ah, 040h, 07fh, 0e6h, 0c7h, 006h, 026h, 03eh, 0ffh, 0ffh, 089h, 016h, 030h, 000h, 0b8h ; 0x1ec0
        DB 0ffh, 0ffh, 05fh, 05eh, 05dh, 0c2h, 002h, 000h ; 0x1ed0
FN1ed8:
@Op1_1ed8$qnv:                          ; = FN1ED8 (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 056h, 057h, 0ffh, 076h, 004h ; 0x1ed8
; e8 -> 0x1e9a intra-cell (from 0x1ee0)
        DB 0e8h, 0b7h, 0ffh, 08bh, 046h, 004h, 05fh, 05eh, 05dh, 0c2h, 002h, 000h ; 0x1ee0
FN1eec:
@Op1_1eec$qnv:                          ; = FN1EEC (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech                      ; 0x1eec
        DB 056h, 057h, 0b8h, 000h, 044h, 08bh, 05eh, 006h, 0cdh, 021h, 092h, 025h, 080h, 000h, 05fh, 05eh ; 0x1ef0
        DB 05dh, 04dh, 0cbh, 000h                      ; 0x1f00
FN1f04:
@Op1_1f04$qnv:                          ; = FN1F04 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 08bh, 05eh, 006h, 003h, 0dbh, 081h ; 0x1f04
        DB 0a7h, 0beh, 03dh, 0ffh, 0fdh, 0b4h, 042h, 08ah, 046h, 00ch, 08bh, 05eh, 006h, 08bh, 04eh, 00ah ; 0x1f10
; e8 -> 0x1e9a intra-cell (from 0x1f20)
        DB 08bh, 056h, 008h, 0cdh, 021h, 072h, 002h, 0ebh, 005h, 050h, 0e8h, 06dh, 0ffh, 099h, 05fh, 05eh ; 0x1f20
        DB 05dh, 04dh, 0cbh, 000h                      ; 0x1f30
FN1f34:
@Op1_1f34$qnv:                          ; = FN1F34 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 01eh, 0b4h, 039h, 0c5h, 056h, 006h ; 0x1f34
; e8 -> 0x1e9a intra-cell (from 0x1f40)
        DB 0cdh, 021h, 01fh, 072h, 004h, 033h, 0c0h, 0ebh, 004h, 050h, 0e8h, 04dh, 0ffh, 05fh, 05eh, 05dh ; 0x1f40
        DB 04dh, 0cbh                                  ; 0x1f50

_TEXT  ENDS
        END
