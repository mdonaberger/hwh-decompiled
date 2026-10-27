; UE0C52A5.ASM - UNLOCK.EXE ord-1 _TEXT band cell [0x4e0c,0x52a5) (1177 B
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
; zone md5 bd73c45067c2f50f1ff1e2ba3b6097cf fixups 56 span 1177 B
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

        EXTRN   @Op40_06d1$qnv:FAR
        EXTRN   @Op40_0778$qnv:FAR
        EXTRN   @Op40_3cb6$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

        PUBLIC  @Op1_4e0c$qnv
        PUBLIC  @Op1_4eab$qnv
        PUBLIC  @Op1_4ec2$qnv
        PUBLIC  @Op1_4ef9$qnv
        PUBLIC  @Op1_4f92$qnv
        PUBLIC  @Op1_4fcd$qnv
        PUBLIC  @Op1_5051$qnv
        PUBLIC  @Op1_50a0$qnv
        PUBLIC  @Op1_521f$qnv
        PUBLIC  @Op1_5256$qnv

_TEXT  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:_TEXT

FN4e0c:
@Op1_4e0c$qnv:                          ; = FN4E0C (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech                      ; 0x4e0c
        DB 083h, 0ech, 006h, 056h, 057h, 068h, 080h, 001h, 068h, 044h, 049h, 0ffh, 076h, 008h, 0ffh, 076h ; 0x4e10
        DB 006h, 090h, 00eh, 0e8h, 0e5h, 0e7h, 083h, 0c4h, 008h, 089h, 046h, 0feh, 03dh, 0ffh, 0ffh, 074h ; 0x4e20
        DB 075h, 00eh, 0e8h, 075h, 0ffh, 089h, 056h, 0fch, 089h, 046h, 0fah, 06ah, 002h, 06ah, 000h, 06ah ; 0x4e30
        DB 000h, 0ffh, 076h, 0feh, 090h, 00eh, 0e8h, 0bbh, 0d0h, 083h, 0c4h, 008h, 0ffh, 076h, 0fch, 0ffh ; 0x4e40
        DB 076h, 0fah, 090h, 00eh, 0e8h, 085h, 0c7h, 083h, 0c4h, 004h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x4e50
        DB 0fah, 0ffh, 076h, 0feh, 090h, 00eh, 0e8h, 09fh, 0e9h, 083h, 0c4h, 008h, 0ffh, 076h, 00ch, 0ffh ; 0x4e60
        DB 076h, 00ah, 090h, 00eh, 0e8h, 065h, 0c7h, 083h, 0c4h, 004h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x4e70
        DB 00ah, 0ffh, 076h, 0feh, 090h, 00eh, 0e8h, 07fh, 0e9h, 083h, 0c4h, 008h, 06ah, 001h, 01eh, 068h ; 0x4e80
        DB 0fdh, 045h, 0ffh, 076h, 0feh, 090h, 00eh, 0e8h, 06eh, 0e9h, 083h, 0c4h, 008h, 0ffh, 076h, 0feh ; 0x4e90
        DB 090h, 00eh, 0e8h, 0f9h, 0e6h, 059h, 05fh, 05eh, 0c9h, 04dh, 0cbh ; 0x4ea0
FN4eab:
@Op1_4eab$qnv:                          ; = FN4EAB (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h                ; 0x4eab
        DB 057h, 0c4h, 05eh, 006h, 026h, 0c7h, 007h, 001h, 000h, 033h, 0c0h, 05fh, 05eh, 05dh, 04dh, 0cah ; 0x4eb0
        DB 006h, 000h                                  ; 0x4ec0
FN4ec2:
@Op1_4ec2$qnv:                          ; = FN4EC2 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 002h, 056h, 057h, 0c7h, 046h, 0feh, 000h, 000h ; 0x4ec2
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x4ed0 9a +st3 -> IMPORT#2:36 EMITTED
        DB 050h, 068h, 0ffh, 0ffh, 068h, 0ffh, 0ffh, 08dh, 046h, 0feh, 016h ; 0x4ed5
        DB 050h                                        ; 0x4ee0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x4ee1 9a +st3 -> IMPORT#3:225 EMITTED
        DB 083h, 07eh, 0feh, 000h, 074h, 005h, 0b8h, 000h, 020h, 0ebh ; 0x4ee6
        DB 003h, 0b8h, 000h, 010h, 05fh, 05eh, 0c9h, 04dh, 0cbh ; 0x4ef0
FN4ef9:
@Op1_4ef9$qnv:                          ; = FN4EF9 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 004h    ; 0x4ef9
        DB 056h, 057h, 06ah, 05ch, 0ffh, 036h, 074h, 044h, 0ffh, 036h, 072h, 044h, 090h, 00eh, 0e8h, 06dh ; 0x4f00
        DB 0c3h, 083h, 0c4h, 006h, 089h, 056h, 0feh, 089h, 046h, 0fch, 00bh, 046h, 0feh, 075h, 00fh, 08bh ; 0x4f10
        DB 016h, 074h, 044h, 0a1h, 072h, 044h, 089h, 056h, 0feh, 089h, 046h, 0fch, 0ebh, 003h, 0ffh, 046h ; 0x4f20
        DB 0fch, 0a1h, 0d6h, 045h, 00bh, 006h, 0d8h, 045h, 075h, 01dh, 06ah, 000h, 0ffh, 076h, 008h, 0ffh ; 0x4f30
; e8 -> 0x4ec2 intra-cell (from 0x4f40)
        DB 076h, 006h, 0ffh, 076h, 0feh, 0ffh, 076h, 0fch, 00eh, 0e8h, 076h, 0ffh, 00dh, 010h, 000h, 050h ; 0x4f40
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x4f50 9a +st3 -> IMPORT#3:1 EMITTED
        DB 0ebh, 036h, 083h, 03eh, 0d8h, 045h, 0ffh, 075h, 007h, 083h, 03eh ; 0x4f55
        DB 0d6h, 045h, 0ffh, 074h, 028h, 0a1h, 0d6h, 045h, 00bh, 006h, 0d8h, 045h, 074h, 01fh, 0c4h, 01eh ; 0x4f60
        DB 0d6h, 045h, 026h, 080h, 03fh, 000h, 074h, 015h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 036h ; 0x4f70
; e8 -> 0x4e0c intra-cell (from 0x4f80)
        DB 0d8h, 045h, 0ffh, 036h, 0d6h, 045h, 00eh, 0e8h, 082h, 0feh, 083h, 0c4h, 008h, 05fh, 05eh, 0c9h ; 0x4f80
        DB 04dh, 0cbh                                  ; 0x4f90
FN4f92:
@Op1_4f92$qnv:                          ; = FN4F92 (the ord-1 band wiring public, the band mint law)
; e8 -> 0x4ef9 intra-cell (from 0x4f92)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x4f92
        DB 057h, 0ffh, 083h, 0c4h, 004h, 0ffh, 076h, 00ah, 090h, 00eh, 0e8h, 074h, 0fah, 059h, 05fh, 05eh ; 0x4fa0
        DB 05dh, 04dh, 0cbh, 000h, 056h, 057h, 05fh, 05eh, 0cbh, 000h, 056h, 057h, 05fh, 05eh, 0cbh, 0ffh ; 0x4fb0
        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0e2h, 0ffh ; 0x4fc0
FN4fcd:
@Op1_4fcd$qnv:                          ; = FN4FCD (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh                            ; 0x4fcd
        DB 0ech, 056h, 057h, 08bh, 046h, 006h, 00bh, 046h, 008h, 074h, 03ah ; 0x4fd0
        CALL    FAR PTR @Op40_3cb6$qnv                 ; 0x4fdb 9a +st3 -> (40,0x3cb6) EMITTED
        DB 08bh, 0d8h, 08eh, 0c2h, 026h, 083h, 02fh, 001h, 026h, 083h, 05fh, 002h, 000h, 06ah, 000h, 0ffh ; 0x4fe0
        DB 076h, 008h, 0ffh, 076h, 006h                ; 0x4ff0
        CALL    FAR PTR @Op40_0778$qnv                 ; 0x4ff5 9a +st3 -> (40,0x0778) EMITTED
        DB 083h, 0c4h, 006h, 0f6h, 046h, 00ah          ; 0x4ffa
        DB 001h, 074h, 010h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0b0h, 0f0h, 083h, 0c4h ; 0x5000
        DB 004h, 0ebh, 004h, 0ebh, 002h, 033h, 0c0h, 05fh, 05eh, 05dh, 04dh, 0cbh, 056h, 057h, 05fh, 05eh ; 0x5010
        DB 0cbh, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h ; 0x5020
        DB 000h, 087h, 020h, 0fch, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0deh ; 0x5030
        DB 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x5040
        DB 0ffh                                        ; 0x5050
FN5051:
@Op1_5051$qnv:                          ; = FN5051 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 08bh, 046h, 006h, 00bh, 046h, 008h, 074h, 03ah ; 0x5051
        CALL    FAR PTR @Op40_3cb6$qnv                 ; 0x505f 9a +st3 -> (40,0x3cb6) EMITTED
        DB 08bh, 0d8h, 08eh, 0c2h, 026h, 083h, 02fh, 001h, 026h, 083h, 05fh, 002h ; 0x5064
        DB 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x5070
        CALL    FAR PTR @Op40_0778$qnv                 ; 0x5079 9a +st3 -> (40,0x0778) EMITTED
        DB 083h, 0c4h                                  ; 0x507e
        DB 006h, 0f6h, 046h, 00ah, 001h, 074h, 010h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h ; 0x5080
        DB 02ch, 0f0h, 083h, 0c4h, 004h, 0ebh, 004h, 0ebh, 002h, 033h, 0c0h, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x5090
FN50a0:
@Op1_50a0$qnv:                          ; = FN50A0 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 08bh, 046h, 006h, 00bh, 046h, 008h, 074h, 03ah ; 0x50a0
        CALL    FAR PTR @Op40_3cb6$qnv                 ; 0x50ae 9a +st3 -> (40,0x3cb6) EMITTED
        DB 08bh, 0d8h, 08eh, 0c2h, 026h, 083h, 02fh, 001h, 026h, 083h, 05fh, 002h, 000h ; 0x50b3
        DB 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x50c0
        CALL    FAR PTR @Op40_0778$qnv                 ; 0x50c8 9a +st3 -> (40,0x0778) EMITTED
        DB 083h, 0c4h, 006h                            ; 0x50cd
        DB 0f6h, 046h, 00ah, 001h, 074h, 010h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0ddh ; 0x50d0
        DB 0efh, 083h, 0c4h, 004h, 0ebh, 004h, 0ebh, 002h, 033h, 0c0h, 05fh, 05eh, 05dh, 04dh, 0cbh, 000h ; 0x50e0
        DB 056h, 057h, 05fh, 05eh, 0cbh, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0e2h, 0ffh, 0ffh ; 0x50f0
        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0fch, 0ffh, 000h ; 0x5100
        DB 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0f8h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh ; 0x5110
        DB 0ffh, 000h, 000h, 000h, 001h, 001h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h ; 0x5120
        DB 000h, 0dah, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 001h ; 0x5130
        DB 000h, 0ffh, 0ffh, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h ; 0x5140
        DB 000h, 0fch, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0f8h, 0ffh, 000h, 000h, 000h ; 0x5150
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 001h, 001h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x5160
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0dah, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h ; 0x5170
        DB 000h, 005h, 000h, 001h, 000h, 0ffh, 0ffh, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh ; 0x5180
        DB 0ffh, 000h, 000h, 004h, 000h, 0fch, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0f8h ; 0x5190
        DB 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 001h, 001h, 000h, 000h ; 0x51a0
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0dah, 0ffh, 000h, 000h, 005h, 000h, 000h ; 0x51b0
        DB 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 001h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 0ffh ; 0x51c0
        DB 0ffh, 000h, 000h, 0e2h, 0ffh, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h ; 0x51d0
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0e2h, 0ffh, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0e2h ; 0x51e0
        DB 0ffh, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h ; 0x51f0
        DB 000h, 0e2h, 0ffh, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0e2h, 0ffh, 0ffh, 0ffh, 000h ; 0x5200
        DB 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0e2h, 0ffh ; 0x5210
FN521f:
@Op1_521f$qnv:                          ; = FN521F (the ord-1 band wiring public, the band mint law)
        DB 045h                                        ; 0x521f
        DB 055h, 08bh, 0ech, 056h, 057h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h ; 0x5220
        DB 006h                                        ; 0x5230
        CALL    FAR PTR @Op40_06d1$qnv                 ; 0x5231 9a +st3 -> (40,0x06d1) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x5236
        CALL    FAR PTR @Op40_3cb6$qnv                 ; 0x5239 9a +st3 -> (40,0x3cb6) EMITTED
        DB 08bh, 0d8h                                  ; 0x523e
        DB 08eh, 0c2h, 026h, 083h, 007h, 001h, 026h, 083h, 057h, 002h, 000h, 08bh, 056h, 008h, 08bh, 046h ; 0x5240
        DB 006h, 05fh, 05eh, 05dh, 04dh, 0cbh          ; 0x5250
FN5256:
@Op1_5256$qnv:                          ; = FN5256 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 08bh, 046h, 006h, 00bh ; 0x5256
        DB 046h, 008h, 074h, 03ah                      ; 0x5260
        CALL    FAR PTR @Op40_3cb6$qnv                 ; 0x5264 9a +st3 -> (40,0x3cb6) EMITTED
        DB 08bh, 0d8h, 08eh, 0c2h, 026h, 083h, 02fh    ; 0x5269
        DB 001h, 026h, 083h, 05fh, 002h, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x5270
        CALL    FAR PTR @Op40_0778$qnv                 ; 0x527e 9a +st3 -> (40,0x0778) EMITTED
        DB 083h, 0c4h, 006h, 0f6h, 046h, 00ah, 001h, 074h, 010h, 0ffh, 076h, 008h, 0ffh ; 0x5283
        DB 076h, 006h, 090h, 00eh, 0e8h, 027h, 0eeh, 083h, 0c4h, 004h, 0ebh, 004h, 0ebh, 002h, 033h, 0c0h ; 0x5290
        DB 05fh, 05eh, 05dh, 04dh, 0cbh                ; 0x52a0

; DEBT rows:
;   0x4eda st5 -> (1,0x4eab) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x4ed7 st2 -> (1,0x4daa) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x4fc7 st3 -> (1,0x4fbf) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x4fbf st3 -> (41,0x006d) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x504f st5 -> (1,0x502d) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x503b st3 -> (1,0x5021) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x502d st3 -> (41,0x01b0) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x5025 st3 -> (41,0x01c7) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x5021 st3 -> (41,0x0215) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x5219 st3 -> (1,0x520d) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x5211 st3 -> (41,0x0ae8) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x520d st3 -> (41,0x0b36) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x5207 st3 -> (1,0x5203) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x51fd st3 -> (1,0x51f1) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x51f5 st3 -> (41,0x0ae8) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x51f1 st3 -> (41,0x0b36) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x51eb st3 -> (1,0x51e7) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x51e1 st3 -> (1,0x51d5) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x51d9 st3 -> (41,0x0bea) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x51d5 st3 -> (41,0x0b36) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x51cf st3 -> (1,0x51cb) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x51c9 st5 -> (1,0x51a7) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x51c1 st5 -> (1,0x518f) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x51b5 st3 -> (1,0x5187) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x51a7 st3 -> (41,0x0b78) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x5199 st3 -> (41,0x0bea) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x518f st3 -> (41,0x0bb0) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x5187 st3 -> (41,0x0bea) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x5185 st5 -> (1,0x5163) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x517d st5 -> (1,0x514b) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x5171 st3 -> (1,0x5143) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x5163 st3 -> (41,0x0b78) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x5155 st3 -> (41,0x0bea) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x514b st3 -> (41,0x0bb0) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x5143 st3 -> (41,0x0bea) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x5141 st5 -> (1,0x511f) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x5139 st5 -> (1,0x5107) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x512d st3 -> (1,0x50ff) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x511f st3 -> (41,0x0b78) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x5111 st3 -> (41,0x0bea) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x5107 st3 -> (41,0x0bb0) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x50ff st3 -> (41,0x0bea) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x50f9 st3 -> (1,0x50f5) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)

_TEXT  ENDS
        END
