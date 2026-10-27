; U92C2F82.ASM - UNLOCK.EXE ord-1 _TEXT band cell [0x292c,0x2f82) (1622 B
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
; zone md5 f57db89e03e9ea6d3486deeab1f7c11e fixups 0 span 1622 B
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
;         boundary); RSP graft in the cell-run before EXT43.OBJ; mints 11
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

        PUBLIC  @Op1_292c$qnv
        PUBLIC  @Op1_2a06$qnv
        PUBLIC  @Op1_2a5a$qnv
        PUBLIC  @Op1_2ae2$qnv
        PUBLIC  @Op1_2b38$qnv
        PUBLIC  @Op1_2bbf$qnv
        PUBLIC  @Op1_2c47$qnv
        PUBLIC  @Op1_2d24$qnv
        PUBLIC  @Op1_2db4$qnv
        PUBLIC  @Op1_2dd8$qnv
        PUBLIC  @Op1_2f69$qnv

_TEXT  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:_TEXT

FN292c:
@Op1_292c$qnv:                          ; = FN292C (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech                      ; 0x292c
; e8 -> 0x2a5a intra-cell (from 0x2930)
        DB 083h, 0ech, 002h, 056h, 057h, 08bh, 046h, 006h, 00bh, 046h, 008h, 075h, 008h, 090h, 00eh, 0e8h ; 0x2930
        DB 018h, 001h, 0e9h, 0b9h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 012h, 03bh, 046h, 006h, 074h ; 0x2940
        DB 003h, 0e9h, 0a5h, 000h, 0c4h, 05eh, 006h, 026h, 083h, 03fh, 000h, 07ch, 051h, 026h, 0f6h, 047h ; 0x2950
        DB 002h, 008h, 075h, 01bh, 026h, 08bh, 057h, 00eh, 08bh, 046h, 006h, 005h, 005h, 000h, 03bh, 056h ; 0x2960
        DB 008h, 074h, 003h, 0e9h, 088h, 000h, 026h, 039h, 047h, 00ch, 074h, 003h, 0e9h, 07fh, 000h, 0c4h ; 0x2970
        DB 05eh, 006h, 026h, 0c7h, 007h, 000h, 000h, 026h, 08bh, 057h, 00eh, 08bh, 046h, 006h, 005h, 005h ; 0x2980
        DB 000h, 03bh, 056h, 008h, 075h, 068h, 026h, 039h, 047h, 00ch, 075h, 062h, 026h, 08bh, 057h, 00ah ; 0x2990
        DB 026h, 08bh, 047h, 008h, 026h, 089h, 057h, 00eh, 026h, 089h, 047h, 00ch, 0ebh, 050h, 0c4h, 05eh ; 0x29a0
        DB 006h, 026h, 08bh, 047h, 006h, 026h, 003h, 007h, 040h, 089h, 046h, 0feh, 026h, 029h, 007h, 0ffh ; 0x29b0
        DB 076h, 0feh, 08bh, 05eh, 006h, 026h, 08bh, 057h, 00ah, 026h, 08bh, 047h, 008h, 026h, 089h, 057h ; 0x29c0
        DB 00eh, 026h, 089h, 047h, 00ch, 052h, 050h, 026h, 08ah, 047h, 004h, 098h, 050h, 090h, 00eh, 0e8h ; 0x29d0
        DB 0eah, 009h, 083h, 0c4h, 008h, 03bh, 046h, 0feh, 074h, 014h, 0c4h, 05eh, 006h, 026h, 0f6h, 047h ; 0x29e0
        DB 003h, 002h, 075h, 00ah, 026h, 083h, 04fh, 002h, 010h, 0b8h, 0ffh, 0ffh, 0ebh, 002h, 033h, 0c0h ; 0x29f0
        DB 05fh, 05eh, 0c9h, 04dh, 0cbh, 000h          ; 0x2a00
FN2a06:
@Op1_2a06$qnv:                          ; = FN2A06 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 008h, 056h, 057h, 0c7h ; 0x2a06
        DB 046h, 0f8h, 000h, 000h, 0a1h, 0bch, 03dh, 089h, 046h, 0fah, 08ch, 05eh, 0feh, 0c7h, 046h, 0fch ; 0x2a10
        DB 0d4h, 039h, 0ebh, 023h, 0c4h, 05eh, 0fch, 026h, 0f6h, 047h, 002h, 003h, 074h, 015h, 026h, 083h ; 0x2a20
; e8 -> 0x292c intra-cell (from 0x2a30)
        DB 03fh, 000h, 074h, 00fh, 0ffh, 076h, 0feh, 053h, 090h, 00eh, 0e8h, 0efh, 0feh, 083h, 0c4h, 004h ; 0x2a30
        DB 0ffh, 046h, 0f8h, 083h, 046h, 0fch, 014h, 08bh, 046h, 0fah, 0ffh, 04eh, 0fah, 00bh, 0c0h, 075h ; 0x2a40
        DB 0d3h, 08bh, 046h, 0f8h, 05fh, 05eh, 0c9h, 04dh, 0cbh, 000h ; 0x2a50
FN2a5a:
@Op1_2a5a$qnv:                          ; = FN2A5A (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech          ; 0x2a5a
        DB 00ah, 056h, 057h, 0c7h, 046h, 0f8h, 000h, 000h, 0a1h, 0bch, 03dh, 089h, 046h, 0fah, 08ch, 05eh ; 0x2a60
        DB 0feh, 0c7h, 046h, 0fch, 0d4h, 039h, 0ebh, 058h, 0c4h, 05eh, 0fch, 026h, 083h, 03fh, 000h, 07dh ; 0x2a70
        DB 04bh, 026h, 08bh, 047h, 006h, 026h, 003h, 007h, 040h, 089h, 046h, 0f6h, 026h, 029h, 007h, 0ffh ; 0x2a80
        DB 076h, 0f6h, 08bh, 05eh, 0fch, 026h, 08bh, 057h, 00ah, 026h, 08bh, 047h, 008h, 026h, 089h, 057h ; 0x2a90
        DB 00eh, 026h, 089h, 047h, 00ch, 052h, 050h, 026h, 08ah, 047h, 004h, 098h, 050h, 090h, 00eh, 0e8h ; 0x2aa0
        DB 01ah, 009h, 083h, 0c4h, 008h, 03bh, 046h, 0f6h, 074h, 00fh, 0c4h, 05eh, 0fch, 026h, 0f6h, 047h ; 0x2ab0
        DB 003h, 002h, 075h, 005h, 026h, 083h, 04fh, 002h, 010h, 0ffh, 046h, 0f8h, 083h, 046h, 0fch, 014h ; 0x2ac0
        DB 08bh, 046h, 0fah, 0ffh, 04eh, 0fah, 00bh, 0c0h, 075h, 09eh, 08bh, 046h, 0f8h, 05fh, 05eh, 0c9h ; 0x2ad0
        DB 04dh, 0cbh                                  ; 0x2ae0
FN2ae2:
@Op1_2ae2$qnv:                          ; = FN2AE2 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 002h, 056h, 057h, 08bh, 046h, 006h, 00bh, 046h ; 0x2ae2
        DB 008h, 074h, 015h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0deh, 0eah, 083h, 0c4h ; 0x2af0
        DB 004h, 089h, 046h, 0feh, 00bh, 0c0h, 075h, 004h, 033h, 0c0h, 0ebh, 027h, 0ffh, 076h, 008h, 0ffh ; 0x2b00
        DB 076h, 006h, 0ffh, 076h, 0feh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0e8h, 064h, 004h, 00bh, 0c0h ; 0x2b10
        DB 074h, 00eh, 0c4h, 05eh, 006h, 003h, 05eh, 0feh, 026h, 08ah, 047h, 0ffh, 0b4h, 000h, 0ebh, 003h ; 0x2b20
        DB 0b8h, 0ffh, 0ffh, 05fh, 05eh, 0c9h, 04dh, 0cbh ; 0x2b30
FN2b38:
@Op1_2b38$qnv:                          ; = FN2B38 (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 083h, 0ech, 006h, 056h, 057h ; 0x2b38
        DB 0c4h, 05eh, 004h, 026h, 083h, 03fh, 000h, 07dh, 00ch, 026h, 08bh, 04fh, 006h, 026h, 003h, 00fh ; 0x2b40
        DB 041h, 08bh, 0c1h, 0ebh, 00dh, 0c4h, 05eh, 004h, 026h, 08bh, 007h, 099h, 033h, 0c2h, 02bh, 0c2h ; 0x2b50
        DB 08bh, 0c8h, 089h, 046h, 0feh, 0c4h, 05eh, 004h, 026h, 0f6h, 047h, 002h, 040h, 075h, 047h, 0c4h ; 0x2b60
        DB 05eh, 004h, 026h, 08bh, 057h, 00eh, 026h, 08bh, 047h, 00ch, 089h, 056h, 0fch, 089h, 046h, 0fah ; 0x2b70
        DB 026h, 083h, 03fh, 000h, 07dh, 029h, 0ebh, 00fh, 0ffh, 04eh, 0fah, 0c4h, 05eh, 0fah, 026h, 080h ; 0x2b80
        DB 03fh, 00ah, 075h, 003h, 0ffh, 046h, 0feh, 08bh, 0c1h, 049h, 00bh, 0c0h, 075h, 0eah, 0ebh, 016h ; 0x2b90
        DB 0c4h, 05eh, 0fah, 0ffh, 046h, 0fah, 026h, 080h, 03fh, 00ah, 075h, 003h, 0ffh, 046h, 0feh, 08bh ; 0x2ba0
        DB 0c1h, 049h, 00bh, 0c0h, 075h, 0eah, 08bh, 046h, 0feh, 05fh, 05eh, 0c9h, 0c2h, 004h, 000h ; 0x2bb0
FN2bbf:
@Op1_2bbf$qnv:                          ; = FN2BBF (the ord-1 band wiring public, the band mint law)
        DB 045h                                        ; 0x2bbf
; e8 -> 0x292c intra-cell (from 0x2bc0)
        DB 055h, 08bh, 0ech, 056h, 057h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 05ch, 0fdh ; 0x2bc0
        DB 083h, 0c4h, 004h, 00bh, 0c0h, 074h, 005h, 0b8h, 0ffh, 0ffh, 0ebh, 066h, 083h, 07eh, 00eh, 001h ; 0x2bd0
; e8 -> 0x2b38 intra-cell (from 0x2be0)
        DB 075h, 017h, 0c4h, 05eh, 006h, 026h, 083h, 03fh, 000h, 07eh, 00eh, 0ffh, 076h, 008h, 053h, 0e8h ; 0x2be0
        DB 046h, 0ffh, 099h, 029h, 046h, 00ah, 019h, 056h, 00ch, 0c4h, 05eh, 006h, 026h, 081h, 067h, 002h ; 0x2bf0
        DB 05fh, 0feh, 08bh, 05eh, 006h, 026h, 0c7h, 007h, 000h, 000h, 026h, 08bh, 057h, 00ah, 026h, 08bh ; 0x2c00
        DB 047h, 008h, 026h, 089h, 057h, 00eh, 026h, 089h, 047h, 00ch, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch ; 0x2c10
        DB 0ffh, 076h, 00ah, 026h, 08ah, 047h, 004h, 098h, 050h, 090h, 00eh, 0e8h, 0d6h, 0f2h, 083h, 0c4h ; 0x2c20
        DB 008h, 083h, 0fah, 0ffh, 075h, 00ah, 03dh, 0ffh, 0ffh, 075h, 005h, 0b8h, 0ffh, 0ffh, 0ebh, 002h ; 0x2c30
        DB 033h, 0c0h, 05fh, 05eh, 05dh, 04dh, 0cbh    ; 0x2c40
FN2c47:
@Op1_2c47$qnv:                          ; = FN2C47 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 008h, 056h, 057h ; 0x2c47
        DB 06ah, 001h, 06ah, 000h, 06ah, 000h, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 004h, 098h, 050h, 090h ; 0x2c50
        DB 00eh, 0e8h, 0a0h, 0f2h, 083h, 0c4h, 008h, 089h, 056h, 0feh, 089h, 046h, 0fch, 083h, 0fah, 0ffh ; 0x2c60
        DB 075h, 008h, 03dh, 0ffh, 0ffh, 075h, 003h, 0e9h, 09eh, 000h, 0c4h, 05eh, 006h, 026h, 083h, 03fh ; 0x2c70
        DB 000h, 07ch, 003h, 0e9h, 082h, 000h, 026h, 08ah, 047h, 004h, 098h, 003h, 0c0h, 08bh, 0d8h, 0f6h ; 0x2c80
        DB 087h, 0bfh, 03dh, 008h, 074h, 060h, 06ah, 002h, 06ah, 000h, 06ah, 000h, 0c4h, 05eh, 006h, 026h ; 0x2c90
        DB 08ah, 047h, 004h, 098h, 050h, 090h, 00eh, 0e8h, 05ah, 0f2h, 083h, 0c4h, 008h, 089h, 056h, 0fah ; 0x2ca0
        DB 089h, 046h, 0f8h, 083h, 0fah, 0ffh, 075h, 007h, 03dh, 0ffh, 0ffh, 075h, 002h, 0ebh, 05fh, 06ah ; 0x2cb0
        DB 000h, 0ffh, 076h, 0feh, 0ffh, 076h, 0fch, 0c4h, 05eh, 006h, 026h, 08ah, 047h, 004h, 098h, 050h ; 0x2cc0
        DB 090h, 00eh, 0e8h, 02fh, 0f2h, 083h, 0c4h, 008h, 083h, 0fah, 0ffh, 075h, 00dh, 03dh, 0ffh, 0ffh ; 0x2cd0
        DB 075h, 008h, 0bah, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh, 0ebh, 034h, 08bh, 056h, 0fah, 08bh, 046h, 0f8h ; 0x2ce0
; e8 -> 0x2b38 intra-cell (from 0x2cf0)
        DB 089h, 056h, 0feh, 089h, 046h, 0fch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0e8h, 039h, 0feh, 099h ; 0x2cf0
; e8 -> 0x2b38 intra-cell (from 0x2d00)
        DB 001h, 046h, 0fch, 011h, 056h, 0feh, 0ebh, 010h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0e8h, 027h ; 0x2d00
        DB 0feh, 099h, 029h, 046h, 0fch, 019h, 056h, 0feh, 08bh, 056h, 0feh, 08bh, 046h, 0fch, 05fh, 05eh ; 0x2d10
        DB 0c9h, 04dh, 0cbh, 000h                      ; 0x2d20
FN2d24:
@Op1_2d24$qnv:                          ; = FN2D24 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 004h, 056h, 057h, 0a1h, 030h, 000h ; 0x2d24
        DB 03bh, 006h, 02ah, 040h, 07dh, 01eh, 083h, 03eh, 030h, 000h, 000h, 07ch, 017h, 08bh, 01eh, 030h ; 0x2d30
        DB 000h, 0c1h, 0e3h, 002h, 08bh, 097h, 06ch, 03fh, 08bh, 087h, 06ah, 03fh, 089h, 056h, 0feh, 089h ; 0x2d40
        DB 046h, 0fch, 0ebh, 008h, 08ch, 05eh, 0feh, 0c7h, 046h, 0fch, 027h, 042h, 08bh, 046h, 006h, 00bh ; 0x2d50
        DB 046h, 008h, 074h, 029h, 0c4h, 05eh, 006h, 026h, 080h, 03fh, 000h, 074h, 020h, 01eh, 068h, 0fch ; 0x2d60
; e8 -> 0x2ae2 intra-cell (from 0x2d70)
        DB 039h, 0ffh, 076h, 008h, 053h, 090h, 00eh, 0e8h, 068h, 0fdh, 083h, 0c4h, 008h, 01eh, 068h, 0fch ; 0x2d70
; e8 -> 0x2ae2 intra-cell (from 0x2d80)
        DB 039h, 01eh, 068h, 035h, 042h, 090h, 00eh, 0e8h, 058h, 0fdh, 083h, 0c4h, 008h, 01eh, 068h, 0fch ; 0x2d80
; e8 -> 0x2ae2 intra-cell (from 0x2d90)
        DB 039h, 0ffh, 076h, 0feh, 0ffh, 076h, 0fch, 090h, 00eh, 0e8h, 046h, 0fdh, 083h, 0c4h, 008h, 01eh ; 0x2d90
; e8 -> 0x2ae2 intra-cell (from 0x2da0)
        DB 068h, 0fch, 039h, 01eh, 068h, 038h, 042h, 090h, 00eh, 0e8h, 036h, 0fdh, 083h, 0c4h, 008h, 05fh ; 0x2da0
        DB 05eh, 0c9h, 04dh, 0cbh                      ; 0x2db0
FN2db4:
@Op1_2db4$qnv:                          ; = FN2DB4 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0c4h, 05eh, 008h, 026h, 0ffh, 00fh ; 0x2db4
; e8 -> 0x2dd8 intra-cell (from 0x2dc0)
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 08ah, 046h, 006h, 098h, 050h, 090h, 00eh, 0e8h, 008h, 000h ; 0x2dc0
        DB 083h, 0c4h, 006h, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x2dd0
FN2dd8:
@Op1_2dd8$qnv:                          ; = FN2DD8 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 08ah, 046h ; 0x2dd8
        DB 006h, 0a2h, 012h, 085h, 0c4h, 05eh, 008h, 026h, 083h, 03fh, 0ffh, 07dh, 050h, 026h, 0ffh, 007h ; 0x2de0
        DB 08bh, 05eh, 008h, 026h, 08bh, 057h, 00eh, 026h, 08bh, 077h, 00ch, 026h, 0ffh, 047h, 00ch, 0a0h ; 0x2df0
        DB 012h, 085h, 08eh, 0c2h, 026h, 088h, 004h, 0c4h, 05eh, 008h, 026h, 0f6h, 047h, 002h, 008h, 075h ; 0x2e00
        DB 003h, 0e9h, 04bh, 001h, 080h, 03eh, 012h, 085h, 00ah, 074h, 00ah, 080h, 03eh, 012h, 085h, 00dh ; 0x2e10
; e8 -> 0x292c intra-cell (from 0x2e20)
        DB 074h, 003h, 0e9h, 03ah, 001h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 090h, 00eh, 0e8h, 0fch, 0fah ; 0x2e20
        DB 083h, 0c4h, 004h, 00bh, 0c0h, 075h, 003h, 0e9h, 025h, 001h, 0e9h, 01dh, 001h, 0c4h, 05eh, 008h ; 0x2e30
        DB 026h, 0f6h, 047h, 002h, 090h, 075h, 007h, 026h, 0f6h, 047h, 002h, 002h, 075h, 00bh, 0c4h, 05eh ; 0x2e40
        DB 008h, 026h, 083h, 04fh, 002h, 010h, 0e9h, 001h, 001h, 0c4h, 05eh, 008h, 026h, 081h, 04fh, 002h ; 0x2e50
        DB 000h, 001h, 08bh, 05eh, 008h, 026h, 083h, 07fh, 006h, 000h, 074h, 06fh, 026h, 083h, 03fh, 000h ; 0x2e60
; e8 -> 0x292c intra-cell (from 0x2e70)
        DB 074h, 013h, 0ffh, 076h, 00ah, 053h, 090h, 00eh, 0e8h, 0b1h, 0fah, 083h, 0c4h, 004h, 00bh, 0c0h ; 0x2e70
        DB 074h, 003h, 0e9h, 0d5h, 000h, 0c4h, 05eh, 008h, 026h, 08bh, 047h, 006h, 0f7h, 0d8h, 026h, 089h ; 0x2e80
        DB 007h, 026h, 08bh, 057h, 00eh, 026h, 08bh, 077h, 00ch, 026h, 0ffh, 047h, 00ch, 0a0h, 012h, 085h ; 0x2e90
        DB 08eh, 0c2h, 026h, 088h, 004h, 0c4h, 05eh, 008h, 026h, 0f6h, 047h, 002h, 008h, 075h, 003h, 0e9h ; 0x2ea0
        DB 0adh, 000h, 080h, 03eh, 012h, 085h, 00ah, 074h, 00ah, 080h, 03eh, 012h, 085h, 00dh, 074h, 003h ; 0x2eb0
; e8 -> 0x292c intra-cell (from 0x2ec0)
        DB 0e9h, 09ch, 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 090h, 00eh, 0e8h, 05eh, 0fah, 083h, 0c4h ; 0x2ec0
        DB 004h, 00bh, 0c0h, 075h, 003h, 0e9h, 087h, 000h, 0e9h, 07fh, 000h, 0c4h, 05eh, 008h, 026h, 08ah ; 0x2ed0
        DB 047h, 004h, 098h, 003h, 0c0h, 08bh, 0d8h, 0f6h, 087h, 0bfh, 03dh, 008h, 074h, 017h, 06ah, 002h ; 0x2ee0
        DB 06ah, 000h, 06ah, 000h, 0c4h, 05eh, 008h, 026h, 08ah, 047h, 004h, 098h, 050h, 090h, 00eh, 0e8h ; 0x2ef0
        DB 002h, 0f0h, 083h, 0c4h, 008h, 080h, 03eh, 012h, 085h, 00ah, 075h, 023h, 0c4h, 05eh, 008h, 026h ; 0x2f00
        DB 0f6h, 047h, 002h, 040h, 075h, 019h, 06ah, 001h, 01eh, 068h, 03ah, 042h, 026h, 08ah, 047h, 004h ; 0x2f10
        DB 098h, 050h, 090h, 00eh, 0e8h, 0e1h, 008h, 083h, 0c4h, 008h, 03dh, 001h, 000h, 075h, 01ch, 06ah ; 0x2f20
        DB 001h, 01eh, 068h, 012h, 085h, 0c4h, 05eh, 008h, 026h, 08ah, 047h, 004h, 098h, 050h, 090h, 00eh ; 0x2f30
        DB 0e8h, 0c5h, 008h, 083h, 0c4h, 008h, 03dh, 001h, 000h, 074h, 014h, 0c4h, 05eh, 008h, 026h, 0f6h ; 0x2f40
        DB 047h, 003h, 002h, 075h, 00ah, 026h, 083h, 04fh, 002h, 010h, 0b8h, 0ffh, 0ffh, 0ebh, 005h, 0a0h ; 0x2f50
        DB 012h, 085h, 0b4h, 000h, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x2f60
FN2f69:
@Op1_2f69$qnv:                          ; = FN2F69 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 01eh    ; 0x2f69
; e8 -> 0x2ead intra-cell; e8 -> 0x2dd8 intra-cell (from 0x2f70)
        DB 068h, 0e8h, 039h, 0ffh, 076h, 006h, 00eh, 0e8h, 05eh, 0feh, 083h, 0c4h, 006h, 05fh, 05eh, 05dh ; 0x2f70
        DB 04dh, 0cbh                                  ; 0x2f80

_TEXT  ENDS
        END
