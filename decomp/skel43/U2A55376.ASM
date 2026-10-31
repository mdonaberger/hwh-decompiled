; U2A55376.ASM - UNLOCK.EXE ord-1 _TEXT band cell [0x52a5,0x5376) (209 B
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
; zone md5 c2846cad432c7623e081f75d3957064c fixups 4 span 209 B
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
;         boundary); RSP graft in the cell-run before EXT43.OBJ; mints 4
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

        EXTRN   @Op40_0778$qnv:FAR
        EXTRN   @Op40_3cb6$qnv:FAR

        PUBLIC  @Op1_52a5$qnv
        PUBLIC  @Op1_52f4$qnv
        PUBLIC  @Op1_5344$qnv
        PUBLIC  @Op1_535d$qnv

_TEXT  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

FN52a5:
@Op1_52a5$qnv:                          ; = FN52A5 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 08bh, 046h, 006h, 00bh, 046h ; 0x52a5
        DB 008h, 074h, 03ah                            ; 0x52b0
        CALL    FAR PTR @Op40_3cb6$qnv                 ; 0x52b3 9a +st3 -> (40,0x3cb6) EMITTED
        DB 08bh, 0d8h, 08eh, 0c2h, 026h, 083h, 02fh, 001h ; 0x52b8
        DB 026h, 083h, 05fh, 002h, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x52c0
        CALL    FAR PTR @Op40_0778$qnv           ; 0x52cd 9a +st3 -> (40,0x0778) RELIT (step 2b; was REVERT2LIT)
        DB 083h, 0c4h, 006h, 0f6h, 046h, 00ah, 001h, 074h, 010h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x52d2
        DB 006h, 090h, 00eh, 0e8h, 0d8h, 0edh, 083h, 0c4h, 004h, 0ebh, 004h, 0ebh, 002h, 033h, 0c0h, 05fh ; 0x52e0
        DB 05eh, 05dh, 04dh, 0cbh                      ; 0x52f0
FN52f4:
@Op1_52f4$qnv:                          ; = FN52F4 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 08bh, 046h, 006h, 00bh, 046h, 008h ; 0x52f4
        DB 074h, 03ah                                  ; 0x5300
        CALL    FAR PTR @Op40_3cb6$qnv                 ; 0x5302 9a +st3 -> (40,0x3cb6) EMITTED
        DB 08bh, 0d8h, 08eh, 0c2h, 026h, 083h, 02fh, 001h, 026h ; 0x5307
        DB 083h, 05fh, 002h, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x5310
        CALL    FAR PTR @Op40_0778$qnv           ; 0x531c 9a +st3 -> (40,0x0778) RELIT (step 2b; was REVERT2LIT)
        DB 083h, 0c4h, 006h, 0f6h, 046h, 00ah, 001h, 074h, 010h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x5321
        DB 090h, 00eh, 0e8h, 089h, 0edh, 083h, 0c4h, 004h, 0ebh, 004h, 0ebh, 002h, 033h, 0c0h, 05fh, 05eh ; 0x5330
        DB 05dh, 04dh, 0cbh, 000h                      ; 0x5340
FN5344:
@Op1_5344$qnv:                          ; = FN5344 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0b4h, 02ah, 0cdh, 021h, 0c4h, 05eh ; 0x5344
        DB 006h, 026h, 089h, 00fh, 026h, 089h, 057h, 002h, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x5350
FN535d:
@Op1_535d$qnv:                          ; = FN535D (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh                            ; 0x535d
        DB 0ech, 056h, 057h, 0b4h, 02ch, 0cdh, 021h, 0c4h, 05eh, 006h, 026h, 089h, 00fh, 026h, 089h, 057h ; 0x5360
        DB 002h, 05fh, 05eh, 05dh, 04dh, 0cbh          ; 0x5370

_TEXT  ENDS
        END
