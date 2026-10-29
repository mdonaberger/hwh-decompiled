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

; 054/062 FP-hint carrier macro: `FP <ext-sym> b0h, b1h, ...`
;         = the BCC FP-patch-hint carrier row.  TASM 4.1 has no FP
;         mnemonic (measured: 'Illegal instruction'); the macro makes
;         the row assemble to exactly the iso DB bytes (args split at
;         commas AND the whitespace after <ext-sym>, measured) with
;         NO fixup - the sidecar FIXUPP is injected host-side by
;         fp_sidecar.py between TASM and TLINK.  eval_asm skips this
;         definition block and parses the invocations.
; 054/062 FP CARRIER (81 x87 FP-hint sites, lane FPInject):
;         each site rides an FP-macro carrier row (see the FP MACRO
;         block below; TASM 4.1 has no FP mnemonic - measured); the
;         sidecar FIXUPPs are injected host-side by fp_sidecar.py
;         between TASM and TLINK, before the link).
FP      MACRO   s1,b1,b2,b3,b4,b5,b6
        DB      b1
        IFNB    <b2>
        DB      b2
        ENDIF
        IFNB    <b3>
        DB      b3
        ENDIF
        IFNB    <b4>
        DB      b4
        ENDIF
        IFNB    <b5>
        DB      b5
        ENDIF
        IFNB    <b6>
        DB      b6
        ENDIF
        ENDM

        EXTRN   @Op2_0000$qnv:FAR
        EXTRN   @Op5_0000$qnv:FAR
        EXTRN   @Op6_0000$qnv:FAR

        .286

        PUBLIC  @Op1_0f43$qnv
        PUBLIC  @Op1_0f52$qnv
        PUBLIC  @Op1_10ce$qnv
        PUBLIC  @Op1_11d7$qnv
        PUBLIC  @Op1_1112$qnv
        PUBLIC  @Op1_11dd$qnv
        PUBLIC  @Op1_120a$qnv
        PUBLIC  @Op1_1230$qnv
        PUBLIC  @Op1_1258$qnv
        PUBLIC  @Op1_127e$qnv
        PUBLIC  @Op1_12cc$qnv
        PUBLIC  @Op1_1398$qnv

_TEXT  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

FN0f43:
@Op1_0f43$qnv:                          ; = FN0F43 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 00ch, 056h, 0c6h, 046h, 0f5h, 000h                         ; 0x0f43
        FP @Op5_0000$qnv 09bh, 0ddh, 046h                                                                 ; 0x0f4f 05 07 -> (5,0x0000) FP-HINT (054)
@Op1_0f52$qnv:                           ; = iso 0x0f52 (the 017 §2.2 label-round Tier B public)
        DB 006h                                                                                           ; 0x0f52
        DB 0bbh, 0f0h, 07fh, 08bh, 046h, 00ch, 023h, 0c3h, 074h, 049h, 03bh, 0c3h, 074h, 018h             ; 0x0f53
        FP @Op5_0000$qnv 09bh, 0ddh, 046h, 00eh                                                           ; 0x0f61 05 07 -> (5,0x0000) FP-HINT (054)
        DB 08bh, 046h, 014h, 023h, 0c3h, 074h, 026h, 03bh, 0c3h, 074h, 003h, 0e9h, 085h, 000h             ; 0x0f65
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0f8h                                                           ; 0x0f73 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 025h                                                                                     ; 0x0f77
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0f8h                                                           ; 0x0f79 05 07 -> (5,0x0000) FP-HINT (054)
        DB 08bh, 046h, 014h, 00bh, 0c0h, 07dh, 01dh, 0beh, 004h, 000h                                     ; 0x0f7d
        FP @Op5_0000$qnv 09bh, 0d9h, 0eeh                                                                 ; 0x0f87 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0f8h                                                           ; 0x0f8a 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x0f8e 05 07 -> (6,0x0000) FP-HINT (054)
        DB 0ebh, 039h                                                                                     ; 0x0f90
        FP @Op5_0000$qnv 09bh, 0ddh, 0d8h                                                                 ; 0x0f92 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 0d8h                                                                 ; 0x0f95 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0e8h                                                                 ; 0x0f98 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0e9h, 02bh, 001h                                                                               ; 0x0f9b
        FP @Op5_0000$qnv 09bh, 0ddh, 0d8h                                                                 ; 0x0f9e 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0beh, 003h, 000h, 0ebh, 025h                                                                   ; 0x0fa1
        FP @Op5_0000$qnv 09bh, 0ddh, 0d8h                                                                 ; 0x0fa6 05 07 -> (5,0x0000) FP-HINT (054)
        DB 08bh, 046h, 014h, 00bh, 0c0h, 07fh, 042h, 0beh, 001h, 000h, 074h, 00dh                         ; 0x0fa9
        FP @Op5_0000$qnv 09bh, 0ddh, 006h, 0b8h, 036h                                                     ; 0x0fb5 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0f8h                                                           ; 0x0fba 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x0fbe 05 07 -> (6,0x0000) FP-HINT (054)
        DB 0ebh, 009h                                                                                     ; 0x0fc0
        FP @Op5_0000$qnv 09bh, 0d9h, 0e8h                                                                 ; 0x0fc2 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0f8h                                                           ; 0x0fc5 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x0fc9 05 07 -> (6,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 046h, 0f8h                                                           ; 0x0fcb 05 07 -> (5,0x0000) FP-HINT (054)
        DB 083h, 0ech, 008h                                                                               ; 0x0fcf
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0eah                                                           ; 0x0fd2 05 07 -> (5,0x0000) FP-HINT (054)
        DB 016h                                                                                           ; 0x0fd6
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x0fd7 05 07 -> (6,0x0000) FP-HINT (054)
        DB 08dh, 046h, 00eh, 050h, 016h, 08dh, 046h, 006h, 050h, 01eh, 068h, 04eh, 037h, 056h, 090h, 00eh ; 0x0fd9
        DB 0e8h, 02ch, 0feh, 083h, 0c4h, 016h, 0e9h, 0d7h, 000h                                           ; 0x0fe9
        FP @Op5_0000$qnv 09bh, 0d9h, 0eeh                                                                 ; 0x0ff2 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0e9h, 0d1h, 000h                                                                               ; 0x0ff5
        FP @Op5_0000$qnv 09bh, 0dbh, 0e2h                                                                 ; 0x0ff8 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0fch                                                                 ; 0x0ffb 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 07eh, 0f6h                                                           ; 0x0ffe 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x1002 05 07 -> (6,0x0000) FP-HINT (054)
        DB 0f6h, 046h, 0f6h, 020h, 074h, 043h                                                             ; 0x1004
        FP @Op5_0000$qnv 09bh, 0ddh, 0d8h                                                                 ; 0x100a 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0e4h                                                                 ; 0x100d 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 07eh, 0f6h                                                           ; 0x1010 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x1014 05 07 -> (6,0x0000) FP-HINT (054)
        DB 08bh, 046h, 0f6h, 09eh, 073h, 013h                                                             ; 0x1016
        FP @Op5_0000$qnv 09bh, 0ddh, 0d8h                                                                 ; 0x101c 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 006h, 042h, 037h                                                     ; 0x101f 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0f8h                                                           ; 0x1024 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x1028 05 07 -> (6,0x0000) FP-HINT (054)
        DB 0beh, 001h, 000h, 0ebh, 09ch, 0e8h, 053h, 0fch                                                 ; 0x102a
        FP @Op5_0000$qnv 09bh, 0dch, 04eh, 00eh                                                           ; 0x1032 05 07 -> (5,0x0000) FP-HINT (054)
        DB 083h, 0ech, 00ah, 08bh, 0dch                                                                   ; 0x1036
        FP @Op2_0000$qnv 09bh, 036h, 0dbh, 03fh                                                           ; 0x103b 05 07 -> (2,0x0000) FP-HINT (054)
        DB 0e8h, 092h, 0feh, 080h, 07eh, 0f5h, 000h, 074h, 003h                                           ; 0x103f
        FP @Op5_0000$qnv 09bh, 0d9h, 0e0h                                                                 ; 0x1048 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 07ch, 0b1h, 004h, 0d3h, 0c8h, 02dh, 0ffh, 003h, 03dh, 03fh, 000h, 072h, 005h             ; 0x104b
        FP @Op5_0000$qnv 09bh, 0ddh, 0d8h                                                                 ; 0x1059 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 0afh, 03ch, 00ch, 072h, 019h                                                             ; 0x105c
        FP @Op5_0000$qnv 09bh, 0dfh, 07eh, 0f8h                                                           ; 0x1062 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0f6h, 046h, 00dh, 080h, 074h, 0a1h                                                             ; 0x1066
        FP @Op5_0000$qnv 09bh, 0d9h, 0e0h                                                                 ; 0x106c 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0f6h, 046h, 0f8h, 001h, 074h, 098h, 0c6h, 046h, 0f5h, 001h, 0ebh, 092h, 08bh, 05eh, 00ch, 0d1h ; 0x106f
        DB 0e3h, 081h, 0ebh, 0e0h, 07fh, 08bh, 0d3h, 091h, 041h, 0d3h, 0e3h, 0d3h, 0fbh, 049h, 091h, 03bh ; 0x107f
        DB 0dah, 075h, 0d0h                                                                               ; 0x108f
        FP @Op5_0000$qnv 09bh, 0d9h, 0c1h                                                                 ; 0x1092 05 07 -> (5,0x0000) FP-HINT (054)
        DB 08bh, 056h, 012h, 08ah, 05eh, 014h, 080h, 0e3h, 00fh, 080h, 0e2h, 0f0h, 00ah, 0d3h, 0d3h, 0cah ; 0x1095
        DB 0feh, 0c8h, 07ch, 00ch                                                                         ; 0x10a5
        FP @Op5_0000$qnv 09bh, 0d8h, 0c8h                                                                 ; 0x10a9 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0d1h, 0e2h, 073h, 0f5h                                                                         ; 0x10ac
        FP @Op5_0000$qnv 09bh, 0d8h, 0cah                                                                 ; 0x10b0 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 0f0h                                                                                     ; 0x10b3
        FP @Op5_0000$qnv 09bh, 0ddh, 0d9h                                                                 ; 0x10b5 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0f6h, 046h, 015h, 080h                                                                         ; 0x10b8
        FP @Op5_0000$qnv 09bh, 0ddh, 0d9h                                                                 ; 0x10bc 05 07 -> (5,0x0000) FP-HINT (054)
        DB 074h, 006h                                                                                     ; 0x10bf
        FP @Op5_0000$qnv 09bh, 0d9h, 0e8h                                                                 ; 0x10c1 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0deh, 0f1h                                                                 ; 0x10c4 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 000h, 05eh, 0c9h, 04dh, 0cbh, 000h                                                       ; 0x10c7
FN10ce:
@Op1_10ce$qnv:                          ; = FN10CE (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech                                                                         ; 0x10ce
        FP @Op5_0000$qnv 09bh, 0ddh, 046h, 006h                                                           ; 0x10d2 05 07 -> (5,0x0000) FP-HINT (054)
        DB 08bh, 046h, 00ch, 0d1h, 0e0h, 074h, 005h, 072h, 005h                                           ; 0x10d6
        FP @Op5_0000$qnv 09bh, 0d9h, 0fah                                                                 ; 0x10df 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 02ah                                                                                     ; 0x10e2
        FP @Op5_0000$qnv 09bh, 0ddh, 0d8h                                                                 ; 0x10e4 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 006h, 052h, 037h                                                     ; 0x10e7 05 07 -> (5,0x0000) FP-HINT (054)
        DB 083h, 0ech, 008h                                                                               ; 0x10ec
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0f8h                                                           ; 0x10ef 05 07 -> (5,0x0000) FP-HINT (054)
        DB 06ah, 000h, 06ah, 000h, 016h                                                                   ; 0x10f3
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x10f8 05 07 -> (6,0x0000) FP-HINT (054)
        DB 08dh, 046h, 006h, 050h, 01eh, 068h, 05ah, 037h, 06ah, 001h, 090h, 00eh, 0e8h, 00fh, 0fdh, 083h ; 0x10fa
        DB 0c4h, 016h, 0ebh, 000h, 05dh, 04dh, 0cbh, 000h                                                 ; 0x110a
FN1112:
@Op1_1112$qnv:                          ; = FN1112 (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 056h, 08bh, 046h, 004h, 03dh, 0bch, 0ech, 07dh, 006h                         ; 0x1112
        FP @Op5_0000$qnv 09bh, 0d9h, 0eeh                                                                 ; 0x111e 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0e9h, 0b2h, 000h, 03dh, 044h, 013h, 07eh, 008h                                                 ; 0x1121
        FP @Op5_0000$qnv 09bh, 0d9h, 006h, 0dch, 037h                                                     ; 0x1129 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0e9h, 0a5h, 000h, 00bh, 0c0h, 075h, 006h                                                       ; 0x112e
        FP @Op5_0000$qnv 09bh, 0d9h, 0e8h                                                                 ; 0x1135 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0e9h, 09bh, 000h, 00bh, 0c0h, 07dh, 002h, 0f7h, 0d8h, 0beh, 007h, 000h, 023h, 0f0h, 0d1h, 0e6h ; 0x1138
        DB 0d1h, 0e6h                                                                                     ; 0x1148
        FP @Op5_0000$qnv 09bh, 0d9h, 084h, 060h, 037h                                                     ; 0x114a 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0d1h, 0e8h, 0d1h, 0e8h, 0d1h, 0e8h, 0d1h, 0e8h, 073h, 005h                                     ; 0x114f
        FP @Op5_0000$qnv 09bh, 0d8h, 00eh, 080h, 037h                                                     ; 0x1159 05 07 -> (5,0x0000) FP-HINT (054)
        DB 075h, 002h, 0ebh, 069h, 0d1h, 0e8h, 073h, 005h                                                 ; 0x115e
        FP @Op5_0000$qnv 09bh, 0dch, 00eh, 084h, 037h                                                     ; 0x1166 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0d1h, 0e8h, 073h, 008h                                                                         ; 0x116b
        FP @Op5_0000$qnv 09bh, 0dbh, 02eh, 08ch, 037h                                                     ; 0x116f 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0deh, 0c9h                                                                 ; 0x1174 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0d1h, 0e8h, 073h, 008h                                                                         ; 0x1177
        FP @Op5_0000$qnv 09bh, 0dbh, 02eh, 096h, 037h                                                     ; 0x117b 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0deh, 0c9h                                                                 ; 0x1180 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0d1h, 0e8h, 073h, 008h                                                                         ; 0x1183
        FP @Op5_0000$qnv 09bh, 0dbh, 02eh, 0a0h, 037h                                                     ; 0x1187 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0deh, 0c9h                                                                 ; 0x118c 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0d1h, 0e8h, 073h, 008h                                                                         ; 0x118f
        FP @Op5_0000$qnv 09bh, 0dbh, 02eh, 0aah, 037h                                                     ; 0x1193 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0deh, 0c9h                                                                 ; 0x1198 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0d1h, 0e8h, 073h, 008h                                                                         ; 0x119b
        FP @Op5_0000$qnv 09bh, 0dbh, 02eh, 0b4h, 037h                                                     ; 0x119f 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0deh, 0c9h                                                                 ; 0x11a4 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0d1h, 0e8h, 073h, 008h                                                                         ; 0x11a7
        FP @Op5_0000$qnv 09bh, 0dbh, 02eh, 0beh, 037h                                                     ; 0x11ab 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0deh, 0c9h                                                                 ; 0x11b0 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0d1h, 0e8h, 073h, 008h                                                                         ; 0x11b3
        FP @Op5_0000$qnv 09bh, 0dbh, 02eh, 0c8h, 037h                                                     ; 0x11b7 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0deh, 0c9h                                                                 ; 0x11bc 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0d1h, 0e8h, 073h, 008h                                                                         ; 0x11bf
        FP @Op5_0000$qnv 09bh, 0dbh, 02eh, 0d2h, 037h                                                     ; 0x11c3 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0deh, 0c9h                                                                 ; 0x11c8 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0f6h, 046h, 005h, 080h, 074h, 005h                                                             ; 0x11cb
        FP @Op5_0000$qnv 09bh, 0d8h, 03eh, 060h, 037h                                                     ; 0x11d1 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh                                                                                           ; 0x11d6
@Op1_11d7$qnv:                           ; = iso 0x11d7 (the 017 §2.2 label-round Tier B public)
        DB 000h, 05eh, 05dh, 0c2h, 002h, 000h                                                             ; 0x11d7
FN11dd:
@Op1_11dd$qnv:                          ; = FN11DD (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 083h, 0ech, 00ah                                                             ; 0x11dd
        FP @Op5_0000$qnv 09bh, 0d9h, 07eh, 0feh                                                           ; 0x11e3 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x11e7 05 07 -> (6,0x0000) FP-HINT (054)
        DB 08ah, 046h, 0ffh, 080h, 04eh, 0ffh, 00ch                                                       ; 0x11e9
        FP @Op5_0000$qnv 09bh, 0d9h, 06eh, 0feh                                                           ; 0x11f0 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0dfh, 07eh, 0f6h                                                           ; 0x11f4 05 07 -> (5,0x0000) FP-HINT (054)
        DB 088h, 046h, 0ffh                                                                               ; 0x11f8
        FP @Op5_0000$qnv 09bh, 0d9h, 06eh, 0feh                                                           ; 0x11fb 05 07 -> (5,0x0000) FP-HINT (054)
        DB 08bh, 046h, 0f6h, 08bh, 056h, 0f8h, 08bh, 0e5h, 05dh, 0cbh, 000h                               ; 0x11ff
FN120a:
@Op1_120a$qnv:                          ; = FN120A (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 08ch, 0dah, 0c4h, 07eh, 006h, 0c5h, 076h, 00ah, 08bh, 04eh ; 0x120a
        DB 00eh, 0d1h, 0e9h, 0fch, 0f3h, 0a5h, 073h, 001h, 0a4h, 08eh, 0dah, 08bh, 056h, 008h, 08bh, 046h ; 0x121a
        DB 006h, 05fh, 05eh, 05dh, 04dh, 0cbh                                                             ; 0x122a
FN1230:
@Op1_1230$qnv:                          ; = FN1230 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0c4h, 07eh, 006h, 08bh, 04eh, 00ah, 08ah, 046h, 00ch, 08ah ; 0x1230
        DB 0e0h, 0fch, 0f7h, 0c7h, 001h, 000h, 074h, 004h, 0e3h, 009h, 0aah, 049h, 0d1h, 0e9h, 0f3h, 0abh ; 0x1240
        DB 073h, 001h, 0aah, 05fh, 05eh, 05dh, 04dh, 0cbh                                                 ; 0x1250
FN1258:
@Op1_1258$qnv:                          ; = FN1258 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 08ah, 046h, 00ah, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 008h ; 0x1258
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 0c1h, 0ffh, 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h ; 0x1268
        DB 05fh, 05eh, 05dh, 04dh, 0cbh, 000h                                                             ; 0x1278
FN127e:
@Op1_127e$qnv:                          ; = FN127E (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 004h, 056h, 057h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h ; 0x127e
        DB 00eh, 0e8h, 04ah, 003h, 083h, 0c4h, 004h, 040h, 08bh, 0c8h, 08bh, 056h, 008h, 08bh, 046h, 006h ; 0x128e
        DB 003h, 0c1h, 089h, 056h, 0feh, 089h, 046h, 0fch, 0ebh, 017h, 0ffh, 04eh, 0fch, 0c4h, 05eh, 0fch ; 0x129e
        DB 026h, 08ah, 007h, 03ah, 046h, 00ah, 075h, 008h, 08bh, 056h, 0feh, 08bh, 046h, 0fch, 0ebh, 009h ; 0x12ae
        DB 049h, 00bh, 0c9h, 075h, 0e5h, 033h, 0d2h, 033h, 0c0h, 05fh, 05eh, 0c9h, 04dh, 0cbh             ; 0x12be
FN12cc:
@Op1_12cc$qnv:                          ; = FN12CC (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 008h, 056h, 057h, 08bh, 046h, 006h, 00bh, 046h, 008h, 074h ; 0x12cc
        DB 045h, 08bh, 056h, 008h, 08bh, 046h, 006h, 089h, 016h, 0eeh, 084h, 0a3h, 0ech, 084h, 0ebh, 036h ; 0x12dc
        DB 08bh, 056h, 00ch, 08bh, 046h, 00ah, 089h, 056h, 0feh, 089h, 046h, 0fch, 0ebh, 012h, 0c4h, 05eh ; 0x12ec
        DB 0fch, 026h, 08ah, 007h, 0c4h, 01eh, 0ech, 084h, 026h, 03ah, 007h, 074h, 00ch, 0ffh, 046h, 0fch ; 0x12fc
        DB 0c4h, 05eh, 0fch, 026h, 080h, 03fh, 000h, 075h, 0e5h, 0c4h, 05eh, 0fch, 026h, 080h, 03fh, 000h ; 0x130c
        DB 074h, 00eh, 0ffh, 006h, 0ech, 084h, 0c4h, 01eh, 0ech, 084h, 026h, 080h, 03fh, 000h, 075h, 0c0h ; 0x131c
        DB 0c4h, 01eh, 0ech, 084h, 026h, 080h, 03fh, 000h, 075h, 006h, 033h, 0d2h, 033h, 0c0h, 0ebh, 056h ; 0x132c
        DB 08bh, 016h, 0eeh, 084h, 0a1h, 0ech, 084h, 089h, 056h, 0fah, 089h, 046h, 0f8h, 0ebh, 037h, 08bh ; 0x133c
        DB 056h, 00ch, 08bh, 046h, 00ah, 089h, 056h, 0feh, 089h, 046h, 0fch, 0ebh, 01ch, 0c4h, 05eh, 0fch ; 0x134c
        DB 026h, 08ah, 007h, 0c4h, 01eh, 0ech, 084h, 026h, 03ah, 007h, 075h, 00ah, 026h, 0c6h, 007h, 000h ; 0x135c
        DB 0ffh, 006h, 0ech, 084h, 0ebh, 01ah, 0ffh, 046h, 0fch, 0c4h, 05eh, 0fch, 026h, 080h, 03fh, 000h ; 0x136c
        DB 075h, 0dbh, 0ffh, 006h, 0ech, 084h, 0c4h, 01eh, 0ech, 084h, 026h, 080h, 03fh, 000h, 075h, 0bfh ; 0x137c
        DB 08bh, 056h, 0fah, 08bh, 046h, 0f8h, 05fh, 05eh, 0c9h, 04dh, 0cbh, 000h                         ; 0x138c
FN1398:
@Op1_1398$qnv:                          ; = FN1398 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 01eh, 08bh, 046h, 00eh, 08bh, 0c8h, 0e3h, 014h, 0c5h, 076h ; 0x1398
        DB 006h, 0c4h, 07eh, 00ah, 0fch, 0f3h, 0a6h, 08ah, 044h, 0ffh, 032h, 0e4h, 026h, 08ah, 04dh, 0ffh ; 0x13a8
        DB 032h, 0edh, 01fh, 02bh, 0c1h, 05fh, 05eh, 05dh, 04dh, 0cbh                                     ; 0x13b8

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
