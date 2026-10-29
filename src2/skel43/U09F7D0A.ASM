; U09F7D0A.ASM - UNLOCK.EXE ord-1 _TEXT band cell [0x09f7,0x0d0a) (787 B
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
; zone md5 0191f88435a72d40b002f0248c836b12 fixups 77 span 787 B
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

; 054/062 FP-hint carrier macro: `FP <ext-sym> b0h, b1h, ...`
;         = the BCC FP-patch-hint carrier row.  TASM 4.1 has no FP
;         mnemonic (measured: 'Illegal instruction'); the macro makes
;         the row assemble to exactly the iso DB bytes (args split at
;         commas AND the whitespace after <ext-sym>, measured) with
;         NO fixup - the sidecar FIXUPP is injected host-side by
;         fp_sidecar.py between TASM and TLINK.  eval_asm skips this
;         definition block and parses the invocations.
; 054/062 FP CARRIER (77 x87 FP-hint sites, lane FPInject):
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

        PUBLIC  @Op1_0a0a$qnv
        PUBLIC  @Op1_0b22$qnv
        PUBLIC  @Op1_0c15$qnv
        PUBLIC  @Op1_0c8b$qnv

_TEXT  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

        DB 0d4h, 00ah, 0d2h, 0e4h, 00ah, 0e0h, 092h, 0d4h, 00ah, 0d2h, 0e4h, 00ah, 0c4h, 08ah, 0e6h, 0abh ; 0x09f7
        DB 059h, 058h, 0c3h                                                                               ; 0x0a07
FN0a0a:
@Op1_0a0a$qnv:                          ; = FN0A0A (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 056h, 057h, 0fch                                                             ; 0x0a0a
        FP @Op4_0000$qnv 09bh, 026h, 0dbh, 03dh                                                           ; 0x0a10 05 07 -> (4,0x0000) FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x0a14 05 07 -> (6,0x0000) FP-HINT (054)
        DB 026h, 08bh, 045h, 008h, 025h, 0ffh, 07fh, 02dh, 0feh, 03fh, 026h, 08bh, 01dh, 026h, 08bh, 04dh ; 0x0a16
        DB 002h, 026h, 08bh, 055h, 006h, 026h, 08bh, 075h, 004h, 03dh, 000h, 000h, 07ch, 038h, 02dh, 03ch ; 0x0a26
        DB 000h, 07ch, 01fh, 07fh, 033h, 081h, 0fah, 00bh, 0deh, 072h, 017h, 077h, 02bh, 081h, 0feh, 03ah ; 0x0a36
        DB 06bh, 072h, 00fh, 077h, 023h, 081h, 0f9h, 03fh, 076h, 072h, 007h, 077h, 01bh, 083h, 0fbh, 0f0h ; 0x0a46
        DB 077h, 016h, 0b4h, 000h, 02ch, 004h, 004h, 010h, 07fh, 010h, 08ah, 0e7h, 08bh, 0d9h, 08bh, 0ceh ; 0x0a56
        DB 08bh, 0f2h, 02bh, 0d2h, 0ebh, 0f0h, 0ebh, 068h, 0ebh, 06fh, 02ch, 010h, 07dh, 00eh, 0d1h, 0eah ; 0x0a66
        DB 0d1h, 0deh, 0d1h, 0d9h, 0d1h, 0dbh, 0d0h, 0dch, 0feh, 0c0h, 07ch, 0f2h, 002h, 0e4h, 083h, 0d3h ; 0x0a76
        DB 000h, 083h, 0d1h, 000h, 083h, 0d6h, 000h, 083h, 0d2h, 000h, 096h, 0beh, 010h, 027h, 0f7h, 0f6h ; 0x0a86
        DB 091h, 0f7h, 0f6h, 093h, 0f7h, 0f6h, 0e8h, 04dh, 0ffh, 02bh, 0d2h, 091h, 0f7h, 0f6h, 093h, 0f7h ; 0x0a96
        DB 0f6h, 091h, 0f7h, 0f6h, 0e8h, 03fh, 0ffh, 08bh, 0d3h, 091h, 0f7h, 0f6h, 091h, 0f7h, 0f6h, 0e8h ; 0x0aa6
        DB 034h, 0ffh, 08bh, 0d1h, 0f7h, 0f6h, 0e8h, 02dh, 0ffh, 0d4h, 00ah, 0b1h, 004h, 0d2h, 0e4h, 00ah ; 0x0ab6
        DB 0c4h, 0aah, 08bh, 076h, 0fch, 026h, 08ah, 044h, 009h, 024h, 080h, 0aah, 05fh, 05eh, 05dh, 0c3h ; 0x0ac6
        DB 0b0h, 000h, 0b9h, 009h, 000h, 0f3h, 0aah, 0ebh, 0e9h, 0b0h, 099h, 0ebh, 0f5h, 035h, 0c2h, 068h ; 0x0ad6
        DB 021h, 0a2h, 0dah, 00fh, 0c9h, 0feh, 03fh, 035h, 0c2h, 068h, 021h, 0a2h, 0dah, 00fh, 0c9h, 0ffh ; 0x0ae6
        DB 03fh, 000h, 042h, 0c0h, 0ffh, 000h, 048h, 0c0h, 0ffh, 000h, 04ah, 0c0h, 0ffh, 000h, 000h, 000h ; 0x0af6
        DB 03fh, 085h, 064h, 0deh, 0f9h, 033h, 0f3h, 004h, 0b5h, 0ffh, 03fh, 000h, 000h, 080h, 07fh, 0b1h ; 0x0b06
        DB 000h, 0ebh, 006h, 0b1h, 002h, 0ebh, 002h, 0b1h, 004h                                           ; 0x0b16
        FP @Op5_0000$qnv 09bh, 0d9h, 0e5h                                                                 ; 0x0b1f 05 07 -> (5,0x0000) FP-HINT (054)
FN0b22:
@Op1_0b22$qnv:                          ; = FN0B22 (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 08dh, 066h, 0feh                                                             ; 0x0b22
        FP @Op5_0000$qnv 09bh, 0ddh, 07eh, 0feh                                                           ; 0x0b28 05 07 -> (5,0x0000) FP-HINT (054)
        DB 09bh, 08ah, 066h, 0ffh, 09eh, 072h, 00fh, 075h, 02eh, 080h, 0f9h, 002h, 075h, 006h             ; 0x0b2c
        FP @Op5_0000$qnv 09bh, 0ddh, 0d8h                                                                 ; 0x0b3a 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0e8h                                                                 ; 0x0b3d 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 01eh, 074h, 00eh, 07bh, 00ch                                                             ; 0x0b40
        FP @Op5_0000$qnv 09bh, 0ddh, 0d8h                                                                 ; 0x0b46 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op3_0000$qnv 09bh, 02eh, 0d9h, 006h, 0f7h, 00ah                                               ; 0x0b49 05 07 -> (3,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0e4h                                                                 ; 0x0b4f 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 00ch                                                                                     ; 0x0b52
        FP @Op5_0000$qnv 09bh, 0deh, 0d9h                                                                 ; 0x0b54 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op3_0000$qnv 09bh, 02eh, 0d9h, 006h, 0f7h, 00ah                                               ; 0x0b57 05 07 -> (3,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0e4h                                                                 ; 0x0b5d 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0e9h, 0abh, 000h                                                                               ; 0x0b60
        FP @Op5_0000$qnv 09bh, 0d9h, 0e1h                                                                 ; 0x0b63 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op3_0000$qnv 09bh, 02eh, 0dbh, 02eh, 0e3h, 00ah                                               ; 0x0b66 05 07 -> (3,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0e5h                                                                 ; 0x0b6c 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0c9h                                                                 ; 0x0b6f 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0f8h                                                                 ; 0x0b72 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0b5h, 002h, 022h, 0ech, 0d0h, 0edh                                                             ; 0x0b75
        FP @Op5_0000$qnv 09bh, 0ddh, 07eh, 0feh                                                           ; 0x0b7b 05 07 -> (5,0x0000) FP-HINT (054)
        DB 09bh, 08ah, 066h, 0ffh, 09eh, 07ah, 0ceh, 0b0h, 003h, 022h, 0c4h, 0d0h, 0e4h, 0d0h, 0e4h, 0d0h ; 0x0b7f
        DB 0d0h, 004h, 0fch, 0d0h, 0d0h, 080h, 0f9h, 002h, 075h, 004h, 002h, 0c1h, 0b5h, 000h, 024h, 007h ; 0x0b8f
        DB 0a8h, 001h, 074h, 005h                                                                         ; 0x0b9f
        FP @Op5_0000$qnv 09bh, 0deh, 0e9h                                                                 ; 0x0ba3 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 003h                                                                                     ; 0x0ba6
        FP @Op5_0000$qnv 09bh, 0ddh, 0d9h                                                                 ; 0x0ba8 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0f2h                                                                 ; 0x0bab 05 07 -> (5,0x0000) FP-HINT (054)
        DB 080h, 0f9h, 004h, 074h, 029h, 0a8h, 003h, 07ah, 003h                                           ; 0x0bae
        FP @Op5_0000$qnv 09bh, 0d9h, 0c9h                                                                 ; 0x0bb7 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0c1h                                                                 ; 0x0bba 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d8h, 0c8h                                                                 ; 0x0bbd 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0c9h                                                                 ; 0x0bc0 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d8h, 0c8h                                                                 ; 0x0bc3 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0deh, 0c1h                                                                 ; 0x0bc6 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0fah                                                                 ; 0x0bc9 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0d0h, 0e8h, 0d0h, 0e8h, 032h, 0c5h, 074h, 003h                                                 ; 0x0bcc
        FP @Op5_0000$qnv 09bh, 0d9h, 0e0h                                                                 ; 0x0bd4 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0deh, 0f9h                                                                 ; 0x0bd7 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 032h, 08ah, 0e0h, 0d0h, 0ech, 080h, 0e4h, 001h, 032h, 0e5h, 074h, 003h                   ; 0x0bda
        FP @Op5_0000$qnv 09bh, 0d9h, 0e0h                                                                 ; 0x0be7 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0a8h, 003h, 07ah, 01dh                                                                         ; 0x0bea
        FP @Op5_0000$qnv 09bh, 0d9h, 0c9h                                                                 ; 0x0bee 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0e4h                                                                 ; 0x0bf1 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 07eh, 0feh                                                           ; 0x0bf4 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x0bf8 05 07 -> (6,0x0000) FP-HINT (054)
        DB 0f6h, 046h, 0ffh, 040h, 074h, 00bh                                                             ; 0x0bfa
        FP @Op5_0000$qnv 09bh, 0deh, 0d9h                                                                 ; 0x0c00 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op3_0000$qnv 09bh, 02eh, 0d9h, 006h, 011h, 00bh                                               ; 0x0c03 05 07 -> (3,0x0000) FP-HINT (054)
        DB 0ebh, 003h                                                                                     ; 0x0c09
        FP @Op5_0000$qnv 09bh, 0deh, 0f9h                                                                 ; 0x0c0b 05 07 -> (5,0x0000) FP-HINT (054)
        DB 08bh, 0e5h, 05dh, 0c3h                                                                         ; 0x0c0e
        FP @Op5_0000$qnv 09bh, 0d9h, 0e5h                                                                 ; 0x0c12 05 07 -> (5,0x0000) FP-HINT (054)
FN0c15:
@Op1_0c15$qnv:                          ; = FN0C15 (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech, 08dh, 066h, 0feh                                                             ; 0x0c15
        FP @Op5_0000$qnv 09bh, 0ddh, 07eh, 0feh                                                           ; 0x0c1b 05 07 -> (5,0x0000) FP-HINT (054)
        DB 09bh, 08ah, 066h, 0ffh, 09eh, 091h, 072h, 004h, 075h, 01ch, 0ebh, 04ch, 074h, 04ah, 07bh, 048h ; 0x0c1f
        FP @Op5_0000$qnv 09bh, 0ddh, 0d8h                                                                 ; 0x0c2f 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op3_0000$qnv 09bh, 02eh, 0dbh, 02eh, 0edh, 00ah                                               ; 0x0c32 05 07 -> (3,0x0000) FP-HINT (054)
        DB 0ebh, 035h                                                                                     ; 0x0c38
        FP @Op5_0000$qnv 09bh, 0deh, 0d9h                                                                 ; 0x0c3a 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op3_0000$qnv 09bh, 02eh, 0dbh, 02eh, 0e3h, 00ah                                               ; 0x0c3d 05 07 -> (3,0x0000) FP-HINT (054)
        DB 0ebh, 02ah                                                                                     ; 0x0c43
        FP @Op5_0000$qnv 09bh, 0d9h, 0e1h                                                                 ; 0x0c45 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0e8h                                                                 ; 0x0c48 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d8h, 0d1h                                                                 ; 0x0c4b 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0ddh, 07eh, 0feh                                                           ; 0x0c4e 05 07 -> (5,0x0000) FP-HINT (054)
        DB 09bh, 08ah, 066h, 0ffh, 09eh, 074h, 0e1h, 073h, 003h                                           ; 0x0c52
        FP @Op5_0000$qnv 09bh, 0d9h, 0c9h                                                                 ; 0x0c5b 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0f3h                                                                 ; 0x0c5e 05 07 -> (5,0x0000) FP-HINT (054)
        DB 073h, 00ch                                                                                     ; 0x0c61
        FP @Op3_0000$qnv 09bh, 02eh, 0dbh, 02eh, 0edh, 00ah                                               ; 0x0c63 05 07 -> (3,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0deh, 0e9h                                                                 ; 0x0c69 05 07 -> (5,0x0000) FP-HINT (054)
        DB 080h, 0f5h, 002h, 0f6h, 0c5h, 002h, 074h, 003h                                                 ; 0x0c6c
        FP @Op5_0000$qnv 09bh, 0d9h, 0e0h                                                                 ; 0x0c74 05 07 -> (5,0x0000) FP-HINT (054)
        DB 08bh, 0e5h, 05dh, 0c3h                                                                         ; 0x0c77
        FP @Op5_0000$qnv 09bh, 0d9h, 0e8h                                                                 ; 0x0c7b 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 008h                                                                                     ; 0x0c7e
        FP @Op5_0000$qnv 09bh, 0d9h, 0ech                                                                 ; 0x0c80 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 003h                                                                                     ; 0x0c83
        FP @Op5_0000$qnv 09bh, 0d9h, 0edh                                                                 ; 0x0c85 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0c9h                                                                 ; 0x0c88 05 07 -> (5,0x0000) FP-HINT (054)
FN0c8b:
@Op1_0c8b$qnv:                          ; = FN0C8B (the ord-1 band wiring public, the band mint law)
        DB 055h, 08bh, 0ech                                                                               ; 0x0c8b
        FP @Op5_0000$qnv 09bh, 0d9h, 0e5h                                                                 ; 0x0c8e 05 07 -> (5,0x0000) FP-HINT (054)
        DB 08dh, 066h, 0f6h                                                                               ; 0x0c91
        FP @Op5_0000$qnv 09bh, 0ddh, 07eh, 0f6h                                                           ; 0x0c94 05 07 -> (5,0x0000) FP-HINT (054)
        DB 09bh, 08ah, 066h, 0f7h, 09eh, 072h, 00ch, 074h, 005h, 0f6h, 0c4h, 002h, 074h, 022h             ; 0x0c98
        FP @Op5_0000$qnv 09bh, 0ddh, 0d8h                                                                 ; 0x0ca6 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 00fh, 074h, 016h                                                                         ; 0x0ca9
        FP @Op5_0000$qnv 09bh, 0ddh, 0d9h                                                                 ; 0x0cad 05 07 -> (5,0x0000) FP-HINT (054)
        DB 07bh, 011h                                                                                     ; 0x0cb0
        FP @Op5_0000$qnv 09bh, 0ddh, 0d9h                                                                 ; 0x0cb2 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0f6h, 0c4h, 002h, 074h, 033h                                                                   ; 0x0cb5
        FP @Op5_0000$qnv 09bh, 0ddh, 0d8h                                                                 ; 0x0cba 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op3_0000$qnv 09bh, 02eh, 0d9h, 006h, 0fbh, 00ah                                               ; 0x0cbd 05 07 -> (3,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0e4h                                                                 ; 0x0cc3 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 025h                                                                                     ; 0x0cc6
        FP @Op5_0000$qnv 09bh, 0d9h, 0c0h                                                                 ; 0x0cc8 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0dbh, 07eh, 0f6h                                                           ; 0x0ccb 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op6_0000$qnv 090h, 09bh                                                                       ; 0x0ccf 05 07 -> (6,0x0000) FP-HINT (054)
        DB 081h, 07eh, 0feh, 0ffh, 03fh, 075h, 012h, 081h, 07eh, 0fch, 000h, 080h, 075h, 00bh             ; 0x0cd1
        FP @Op5_0000$qnv 09bh, 0d9h, 0e8h                                                                 ; 0x0cdf 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0deh, 0e9h                                                                 ; 0x0ce2 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0f9h                                                                 ; 0x0ce5 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 003h                                                                                     ; 0x0ce8
        FP @Op5_0000$qnv 09bh, 0d9h, 0f1h                                                                 ; 0x0cea 05 07 -> (5,0x0000) FP-HINT (054)
        DB 08bh, 0e5h, 05dh, 0c3h, 02bh, 0c9h, 0ebh, 012h                                                 ; 0x0ced
        FP @Op5_0000$qnv 09bh, 0d9h, 0e9h                                                                 ; 0x0cf5 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0b1h, 001h                                                                                     ; 0x0cf8
        FP @Op5_0000$qnv 09bh, 0d9h, 0c9h                                                                 ; 0x0cfa 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0ebh, 008h                                                                                     ; 0x0cfd
        FP @Op5_0000$qnv 09bh, 0d9h, 0eah                                                                 ; 0x0cff 05 07 -> (5,0x0000) FP-HINT (054)
        DB 0b1h, 001h                                                                                     ; 0x0d02
        FP @Op5_0000$qnv 09bh, 0d9h, 0c9h                                                                 ; 0x0d04 05 07 -> (5,0x0000) FP-HINT (054)
        FP @Op5_0000$qnv 09bh, 0d9h, 0e5h                                                                 ; 0x0d07 05 07 -> (5,0x0000) FP-HINT (054)

; DEBT rows:
;   0x0a10 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0a14 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0b1f st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0b28 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0b3a st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0b3d st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0b46 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0b49 st5 -> IMPORT#1:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0b4f st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0b54 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0b57 st5 -> IMPORT#1:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0b5d st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0b63 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0b66 st5 -> IMPORT#1:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0b6c st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0b6f st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0b72 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0b7b st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0ba3 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0ba8 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0bab st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0bb7 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0bba st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0bbd st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0bc0 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0bc3 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0bc6 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0bc9 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0bd4 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0bd7 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0be7 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0bee st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0bf1 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0bf4 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0bf8 st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c00 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c03 st5 -> IMPORT#1:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c0b st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c12 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c1b st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c2f st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c32 st5 -> IMPORT#1:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c3a st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c3d st5 -> IMPORT#1:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c45 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c48 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c4b st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c4e st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c5b st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c5e st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c63 st5 -> IMPORT#1:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c69 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c74 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c7b st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c80 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c85 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c88 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c8e st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0c94 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0ca6 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0cad st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0cb2 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0cba st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0cbd st5 -> IMPORT#1:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0cc3 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0cc8 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0ccb st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0ccf st5 -> IMPORT#3:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0cdf st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0ce2 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0ce5 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0cea st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0cf5 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0cfa st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0cff st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d04 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x0d07 st5 -> IMPORT#2:0 RAW (non-9a: st2/st5/imp ride DEBT, the kit law)

_TEXT  ENDS
        END
