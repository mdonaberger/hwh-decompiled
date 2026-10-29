; U0D0AF43.ASM - UNLOCK.EXE ord-1 _TEXT band cell [0x0d0a,0x0f43) (569 B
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
; zone md5 bfa7291bd3bdc70cfa48b337c157f529 fixups 61 span 569 B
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
;         boundary); RSP graft in the cell-run before EXT43.OBJ; mints 5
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
; 054/062 FP CARRIER (61 x87 FP-hint sites, lane FPInject):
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

        EXTRN   @Op3_0000$qnv:FAR
        EXTRN   @Op4_0000$qnv:FAR
        EXTRN   @Op5_0000$qnv:FAR
        EXTRN   @Op6_0000$qnv:FAR

        .286

        PUBLIC  @Op1_0d0a$qnv
        PUBLIC  @Op1_0dd6$qnv
        PUBLIC  @Op1_0dd8$qnv
        PUBLIC  @Op1_0e00$qnv
        PUBLIC  @Op1_0e08$qnv
        PUBLIC  @Op1_0e4e$qnv
        PUBLIC  @Op1_0e18$qnv
        PUBLIC  @Op1_0ecd$qnv
        PUBLIC  @Op1_0ed4$qnv
        PUBLIC  @Op1_0ef4$qnv

_TEXT  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

FN0d0a:
@Op1_0d0a$qnv:                          ; = FN0D0A (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 08dh, 066h, 0fch                                                             ; 0x0d0a
        FP @Op5_0000$qnv 09bh, 0ddh, 07eh, 0fch                                                           ; 0x0d10 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0e3h, 003h                                                                                     ; 0x0d14
        FP @Op5_0000$qnv 09bh, 0d9h, 0c9h                                                                 ; 0x0d16 05 07 -> (5,0x0000) FP-HINT (054)
        DB 09bh, 08ah, 066h, 0fdh, 09eh, 072h, 010h, 075h, 029h                                           ; 0x0d19
        FP @Op5_0000$qnv 09bh, 0ddh, 0d8h                                                                 ; 0x0d22 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0e3h, 003h                                                                                     ; 0x0d25
        FP @Op5_0000$qnv 09bh, 0ddh, 0d8h                                                                 ; 0x0d27 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0e8h                                                                 ; 0x0d2a 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0e9h, 0a4h, 000h, 0e3h, 003h                                                                   ; 0x0d2d
        FP @Op5_0000$qnv 09bh, 0ddh, 0d8h                                                                 ; 0x0d32 05 07 -> (5,0x0000) FP-HINT (054)
        DB 074h, 00eh, 07bh, 00ch                                                                         ; 0x0d35
        FP @Op5_0000$qnv 09bh, 0ddh, 0d8h                                                                 ; 0x0d39 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op3_0000$qnv 09bh, 02eh, 0d9h, 006h, 011h, 00bh                                               ; 0x0d3c 05 07 -> (3,0x0000) FP-HINT (054)
        DB 0e9h, 084h, 000h                                                                               ; 0x0d42
        FP @Op5_0000$qnv 09bh, 0d9h, 0e4h                                                                 ; 0x0d45 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0e9h, 089h, 000h, 0e3h, 003h                                                                   ; 0x0d48
        FP @Op5_0000$qnv 09bh, 0deh, 0c9h                                                                 ; 0x0d4d 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0e1h                                                                 ; 0x0d50 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op3_0000$qnv 09bh, 02eh, 0d8h, 016h, 003h, 00bh                                               ; 0x0d53 05 07 -> (3,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 07eh, 0fch                                                           ; 0x0d59 05 07 -> (5,0x0000) FP-HINT (054)
        DB 09bh, 0f6h, 046h, 0fdh, 041h, 074h, 00bh                                                       ; 0x0d5d
        FP @Op5_0000$qnv 09bh, 0d9h, 0f0h                                                                 ; 0x0d64 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0e8h                                                                 ; 0x0d67 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0deh, 0c1h                                                                 ; 0x0d6a 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 05ah                                                                                     ; 0x0d6d
        FP @Op5_0000$qnv 09bh, 0d9h, 0e8h                                                                 ; 0x0d6f 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0c1h                                                                 ; 0x0d72 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 07eh, 0fch                                                           ; 0x0d75 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0fdh                                                                 ; 0x0d79 05 07 -> (5,0x0000) FP-HINT (054)
        DB 080h, 04eh, 0fdh, 00fh                                                                         ; 0x0d7c
        FP @Op5_0000$qnv 09bh, 0d9h, 06eh, 0fch                                                           ; 0x0d80 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0fch                                                                 ; 0x0d84 05 07 -> (5,0x0000) FP-HINT (054)
        DB 080h, 066h, 0fdh, 0f3h                                                                         ; 0x0d87
        FP @Op5_0000$qnv 09bh, 0d9h, 06eh, 0fch                                                           ; 0x0d8b 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0dfh, 056h, 0feh                                                           ; 0x0d8f 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0c9h                                                                 ; 0x0d93 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0e0h                                                                 ; 0x0d96 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0c9h                                                                 ; 0x0d99 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0fdh                                                                 ; 0x0d9c 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 0d9h                                                                 ; 0x0d9f 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0deh, 0e9h                                                                 ; 0x0da2 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0f0h                                                                 ; 0x0da5 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0e8h                                                                 ; 0x0da8 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0deh, 0c1h                                                                 ; 0x0dab 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0d1h, 06eh, 0feh, 073h, 009h                                                                   ; 0x0dae
        FP @Op3_0000$qnv 09bh, 02eh, 0dbh, 02eh, 007h, 00bh                                               ; 0x0db3 05 07 -> (3,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0deh, 0c9h                                                                 ; 0x0db9 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0dfh, 046h, 0feh                                                           ; 0x0dbc 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0c9h                                                                 ; 0x0dc0 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0fdh                                                                 ; 0x0dc3 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 0d9h                                                                 ; 0x0dc6 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0f6h, 0c4h, 002h, 074h, 006h                                                                   ; 0x0dc9
        FP @Op5_0000$qnv 09bh, 0d9h, 0e8h                                                                 ; 0x0dce 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0deh, 0f1h                                                                 ; 0x0dd1 05 07 -> (5,0x0000) FP-HINT (054)
        DB 08bh, 0e5h                                                                                     ; 0x0dd4
@Op1_0dd6$qnv:                           ; = iso 0x0dd6 (the 017 §2.2 label-round Tier B public)
        DB 05dh, 0c3h                                                                                     ; 0x0dd6
FN0dd8:
@Op1_0dd8$qnv:                          ; = FN0DD8 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 0c4h, 05eh, 006h, 026h, 083h, 03fh, 004h, 075h, 00eh                   ; 0x0dd8
        FP @Op5_0000$qnv 09bh, 0d9h, 0eeh                                                                 ; 0x0de5 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op4_0000$qnv 09bh, 026h, 0ddh, 05fh, 016h                                                     ; 0x0de8 05 07 -> (4,0x0000) FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x0ded 05 07 -> (6,0x0000) FP-HINT (054)
        DB 0ebh, 00bh, 0ebh, 009h, 0c4h, 05eh, 006h, 026h, 083h, 03fh, 005h, 075h, 005h, 0b8h, 001h, 000h ; 0x0def
        DB 0ebh                                                                                           ; 0x0dff
@Op1_0e00$qnv:                           ; = iso 0x0e00 (the 017 §2.2 label-round Tier B public)
        DB 004h, 033h, 0c0h, 0ebh, 000h, 05dh, 04dh, 0cbh                                                 ; 0x0e00
FN0e08:
@Op1_0e08$qnv:                          ; = FN0E08 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 0ffh, 076h, 006h, 0e8h, 000h, 003h, 0ebh, 000h, 05dh, 04dh, 0cbh, 000h ; 0x0e08
FN0e18:
@Op1_0e18$qnv:                          ; = FN0E18 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 06eh, 056h, 08bh, 076h, 006h, 089h, 076h, 0e2h, 08bh, 056h ; 0x0e18
        DB 00ah, 08bh, 046h, 008h, 089h, 056h, 0e6h, 089h, 046h, 0e4h, 08bh, 046h, 00ch, 00bh, 046h, 00eh ; 0x0e28
        DB 075h, 005h                                                                                     ; 0x0e38
        FP @Op5_0000$qnv 09bh, 0d9h, 0eeh                                                                 ; 0x0e3a 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 007h, 0c4h, 05eh, 00ch                                                                   ; 0x0e3d
        FP @Op4_0000$qnv 09bh, 026h, 0ddh, 007h                                                           ; 0x0e42 05 07 -> (4,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0e8h                                                           ; 0x0e46 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x0e4a 05 07 -> (6,0x0000) FP-HINT (054)
        DB 08bh, 046h                                                                                     ; 0x0e4c
@Op1_0e4e$qnv:                           ; = iso 0x0e4e (the 017 §2.2 label-round Tier B public)
        DB 010h, 00bh, 046h, 012h, 075h, 005h                                                             ; 0x0e4e
        FP @Op5_0000$qnv 09bh, 0d9h, 0eeh                                                                 ; 0x0e54 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 007h, 0c4h, 05eh, 010h                                                                   ; 0x0e57
        FP @Op4_0000$qnv 09bh, 026h, 0ddh, 007h                                                           ; 0x0e5c 05 07 -> (4,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0f0h                                                           ; 0x0e60 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 046h, 014h                                                           ; 0x0e64 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0f8h                                                           ; 0x0e68 05 07 -> (5,0x0000) FP-HINT (054)
        DB 016h                                                                                           ; 0x0e6c
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x0e6d 05 07 -> (6,0x0000) FP-HINT (054)
        DB 08dh, 046h, 0e2h, 050h, 090h, 00eh, 0e8h, 060h, 0ffh, 083h, 0c4h, 004h, 00bh, 0c0h, 075h, 04bh ; 0x0e6f
        DB 08bh, 0deh, 0c1h, 0e3h, 002h, 0ffh, 0b7h, 0d6h, 036h, 0ffh, 0b7h, 0d4h, 036h, 0ffh, 076h, 00ah ; 0x0e7f
        DB 0ffh, 076h, 008h, 01eh, 068h, 034h, 037h, 016h, 08dh, 046h, 092h, 050h, 090h, 00eh, 0e8h, 057h ; 0x0e8f
        DB 024h, 083h, 0c4h, 010h, 083h, 0feh, 003h, 074h, 00ah, 083h, 0feh, 004h, 074h, 005h, 083h, 0feh ; 0x0e9f
        DB 002h, 075h, 005h, 0b8h, 022h, 000h, 0ebh, 003h, 0b8h, 021h, 000h, 0a3h, 030h, 000h, 016h, 08dh ; 0x0eaf
        DB 046h, 092h, 050h, 090h, 00eh, 0e8h, 032h, 040h, 083h, 0c4h, 004h                               ; 0x0ebf
        FP @Op5_0000$qnv 09bh, 0ddh, 046h                                                                 ; 0x0eca 05 07 -> (5,0x0000) FP-HINT (054)
@Op1_0ecd$qnv:                           ; = iso 0x0ecd (the 017 §2.2 label-round Tier B public)
        DB 0f8h                                                                                           ; 0x0ecd
        DB 0ebh, 000h, 05eh, 0c9h, 04dh, 0cbh                                                             ; 0x0ece
FN0ed4:
@Op1_0ed4$qnv:                          ; = FN0ED4 (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 056h                                                                         ; 0x0ed4
        FP @Op5_0000$qnv 09bh, 0dbh, 06eh, 004h                                                           ; 0x0ed8 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0b8h, 0ffh, 07fh, 023h, 046h, 00ch, 03dh, 008h, 040h, 073h, 005h, 0e8h, 015h, 0feh, 0ebh, 052h ; 0x0edc
        DB 0b8h, 0ffh, 0ffh, 077h, 003h, 08bh, 046h, 00ah                                                 ; 0x0eec
@Op1_0ef4$qnv:                           ; = iso 0x0ef4 (the 017 §2.2 label-round Tier B public)
        DB 0f6h, 046h, 00dh, 080h, 075h, 00ah, 03dh, 072h, 0b1h, 072h, 0e8h, 0beh, 003h, 000h, 0ebh, 008h ; 0x0ef4
        DB 03dh, 072h, 0b1h, 072h, 0deh, 0beh, 004h, 000h                                                 ; 0x0f04
        FP @Op5_0000$qnv 09bh, 0ddh, 0d8h                                                                 ; 0x0f0c 05 07 -> (5,0x0000) FP-HINT (054)
        DB 083h, 0feh, 004h, 075h, 005h                                                                   ; 0x0f0f
        FP @Op5_0000$qnv 09bh, 0d9h, 0eeh                                                                 ; 0x0f14 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 005h                                                                                     ; 0x0f17
        FP @Op5_0000$qnv 09bh, 0ddh, 006h, 0b8h, 036h                                                     ; 0x0f19 05 07 -> (5,0x0000) FP-HINT (054)
        DB 083h, 0ech, 008h                                                                               ; 0x0f1e
        FP @Op5_0000$qnv 09bh, 0ddh, 05eh, 0f6h                                                           ; 0x0f21 05 07 -> (5,0x0000) FP-HINT (054)
        DB 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 01eh, 068h, 04ah, 037h, 056h                   ; 0x0f25
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x0f32 05 07 -> (6,0x0000) FP-HINT (054)
        DB 090h, 00eh, 0e8h, 0dfh, 0feh, 083h, 0c4h, 016h, 0ebh, 000h, 05eh, 05dh, 0c2h, 00ah, 000h       ; 0x0f34

; DEBT rows:
;   0x0d10 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d16 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d22 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d27 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d2a st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d32 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d39 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d3c st5 -> IMPORT#1:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d45 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d4d st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d50 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d53 st5 -> IMPORT#1:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d59 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d64 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d67 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d6a st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d6f st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d72 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d75 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d79 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d80 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d84 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d8b st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d8f st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d93 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d96 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d99 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d9c st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d9f st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0da2 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0da5 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0da8 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0dab st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0db3 st5 -> IMPORT#1:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0db9 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0dbc st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0dc0 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0dc3 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0dc6 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0dce st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0dd1 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0ded st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0de8 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0de5 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0eca st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0e6d st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0e68 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0e64 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0e60 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0e5c st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0e54 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0e4a st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0e46 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0e42 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0e3a st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0ed8 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0f0c st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0f14 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0f19 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0f21 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0f32 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)

_TEXT  ENDS
        END
