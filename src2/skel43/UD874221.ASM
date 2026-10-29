; UD874221.ASM - UNLOCK.EXE ord-1 _TEXT band cell [0x3d87,0x4221) (1178 B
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
; zone md5 fd2429891cb2be5fe0ea057d63589584 fixups 43 span 1178 B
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

        EXTRN   @Dg43_43c4$qnv:FAR
        EXTRN   @Op40_03de$qnv:FAR
        EXTRN   @Op40_06d1$qnv:FAR
        EXTRN   @Op40_0778$qnv:FAR
        EXTRN   @Op40_18c9$qnv:FAR
        EXTRN   @Op40_3cb6$qnv:FAR
        EXTRN   @Op40_3cdd$qnv:FAR
        EXTRN   @Op40_3d4e$qnv:FAR
        EXTRN   @Op41_00e8$qnv:FAR
        EXTRN   @Op41_0304$qnv:FAR
        EXTRN   FREELIBRARY:FAR
        EXTRN   LOADLIBRARY:FAR
        EXTRN   __FPMATH:FAR

        PUBLIC  @Op1_3d87$qnv
        PUBLIC  @Op1_3e52$qnv
        PUBLIC  @Op1_3ebe$qnv
        PUBLIC  @Op1_3ed1$qnv
        PUBLIC  @Op1_3f8a$qnv
        PUBLIC  @Op1_3f3c$qnv
        PUBLIC  @Op1_3f95$qnv
        PUBLIC  @Op1_4036$qnv
        PUBLIC  @Op1_3fa4$qnv
        PUBLIC  @Op1_40be$qnv
        PUBLIC  @Op1_402a$qnv
        PUBLIC  @Op1_40d8$qnv
        PUBLIC  @Op1_4120$qnv
        PUBLIC  @Op1_40f2$qnv
        PUBLIC  @Op1_4134$qnv
        PUBLIC  @Op1_415e$qnv
        PUBLIC  @Op1_41cb$qnv
        PUBLIC  @Op1_41b4$qnv
        PUBLIC  @Op1_3dbd$qnv
        PUBLIC  @Op1_3e36$qnv
        PUBLIC  @Op1_3e44$qnv
        PUBLIC  @Op1_3f16$qnv
        PUBLIC  @Op1_3f2e$qnv
        PUBLIC  @Op1_3fba$qnv
        PUBLIC  @Op1_3ff4$qnv
        PUBLIC  @Op1_4085$qnv

_TEXT  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

FN3d87:
@Op1_3d87$qnv:                          ; = FN3D87 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0ffh, 076h, 008h ; 0x3d87
        DB 0ffh, 076h, 006h, 00eh, 0e8h, 079h, 0ffh, 083h, 0c4h, 004h, 05fh, 05eh, 05dh, 04dh, 0cbh, 0beh ; 0x3d90
        DB 08ah, 043h, 0bfh, 08fh, 043h, 01eh, 007h, 0b9h, 005h, 000h, 0f2h, 0a4h, 0bfh, 08fh, 043h, 0b8h ; 0x3da0
        DB 003h, 000h, 050h, 057h, 090h, 00eh, 0e8h, 0d9h, 011h, 083h, 0c4h, 004h, 0c3h ; 0x3db0
@Op1_3dbd$qnv:                          ; = iso 0x3dbd (the step-2b record-program public)
        DB 01eh, 050h, 090h ; 0x3dbd
        DB 00eh, 0e8h, 057h, 0c3h, 08eh, 0d8h, 090h, 00eh, 0e8h, 088h, 00fh, 058h, 01fh, 0cbh, 0bbh, 001h ; 0x3dc0
        DB 000h                                        ; 0x3dd0
        CALL    FAR PTR __FPMATH                 ; 0x3dd1 9a +st3 -> WIN87EM.1 RELIT (step 2b; was REVERT2LIT)
        DB 0cbh, 0bbh, 002h, 000h                      ; 0x3dd6
        CALL    FAR PTR __FPMATH                 ; 0x3dda 9a +st3 -> WIN87EM.1 RELIT (step 2b; was REVERT2LIT)
        DB 083h                                        ; 0x3ddf
        DB 03eh, 047h, 000h, 000h, 074h, 009h, 0a1h, 0c2h, 043h, 050h ; 0x3de0
        CALL    FAR PTR FREELIBRARY              ; 0x3dea 9a +st3 -> KERNEL.60 RELIT (step 2b; was REVERT2LIT)
        DB 0c3h                                        ; 0x3def
        DB 083h, 03eh, 047h, 000h, 000h, 074h, 00dh, 01eh, 0b8h, 0bah, 043h, 050h ; 0x3df0
        CALL    FAR PTR LOADLIBRARY              ; 0x3dfc 9a +st3 -> KERNEL.5f RELIT (step 2b; was REVERT2LIT)
        DB 0a3h, 0c2h, 043h, 0c7h, 006h, 066h, 046h ; 0x3e01
        DB      0ffh,0ffh                            ; 0x3e08 st5 imp -> WIN87EM.1 seg-half SIDECAR (TailSeat129: the DW-SEG row rendered st2 alg1 - swapped vs iso; the st5 fd56 imp law renders the iso 05 01 tuple)
        DB 0c7h, 006h, 068h, 046h ; 0x3e0a
        DW      SEG __FPMATH                         ; 0x3e0e st2 imp off-half -> NATIVE loc1 BASE (TailSeat129: TLINK renders the BASE-import as the iso 02 01 tuple exactly - the boot-20 render measured at 0x3e08; the DW-OFFSET row rendered st5 add1, swapped vs iso)
        DB 033h, 0dbh                                  ; 0x3e10
        CALL    FAR PTR __FPMATH                 ; 0x3e12 9a +st3 -> WIN87EM.1 RELIT (step 2b; was REVERT2LIT)
        DB 0bbh, 003h, 000h, 0bah ; 0x3e17
        DB      000h,000h                        ; 0x3e1b st2 +add1 -> (1,0x3dbd) SIDECAR (TailSeat129: the 117 E law, boot-20 falsifier img bd 3d baked)
        DB 0b8h ; 0x3e1d
        DB      0ffh,0ffh                        ; 0x3e1e st5 -> (1,0x3dbd) SIDECAR (TailSeat129: the st5 fd56 law; the DW-SEG row rendered OFFSET to the cell start 1:3d87)
        CALL    FAR PTR __FPMATH                 ; 0x3e20 9a +st3 -> WIN87EM.1 RELIT (step 2b; was REVERT2LIT)
        DB 0c3h, 0ffh, 026h, 06ah, 046h, 0ffh, 026h, 06eh, 046h, 0ffh, 026h ; 0x3e25
        DB 070h, 046h, 0ffh, 026h, 072h, 046h ; 0x3e30
@Op1_3e36$qnv:                          ; = iso 0x3e36 (the step-2b record-program public)
        DD      FAR PTR @Op1_3ff4$qnv            ; 0x3e36 st3 -> (1,0x3ff4) EMITTED (step 2b)
        DB 004h, 000h, 0fah, 0ffh, 000h, 000h ; 0x3e3a
        DB 000h, 000h, 000h, 000h ; 0x3e40
@Op1_3e44$qnv:                          ; = iso 0x3e44 (the step-2b record-program public)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x3e44
        DB      0ffh,0ffh                        ; 0x3e50 st5 -> (1,0x3e36) SIDECAR (TailSeat129: the st5 fd56 law)
FN3e52:
@Op1_3e52$qnv:                          ; = FN3E52 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 024h, 056h, 057h, 0b8h ; 0x3e52
        DB      0ffh,0ffh                        ; 0x3e5c st2 -> (1,0x3e36) SIDECAR (TailSeat129: the 117 A law - img ff ff + st2 fd56 + st2a0 restamp: fd50+segdisp (t2=base+disp-1 law) renders the iso 02 00 add=0 (021))
        DB 0bbh ; 0x3e5e
        DB      0ffh,0ffh                        ; 0x3e5f st5 -> (1,0x3e44) SIDECAR (TailSeat129: the st5 fd56 law)
        CALL    FAR PTR @Op40_3cdd$qnv                 ; 0x3e61 9a +st3 -> (40,0x3cdd) EMITTED
        DB 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h ; 0x3e66
; e8 -> 0x3e85 intra-cell (from 0x3e70)
        DB 068h ; 0x3e70
        DB      0ffh,0ffh                        ; 0x3e71 st2 -> (1,0x3e36) SIDECAR (TailSeat129: the 117 A law; st2a0 P0 restamp, 021)
        DB 068h ; 0x3e73
        DB      0ffh,0ffh                        ; 0x3e74 st5 -> (1,0x3ed1) SIDECAR (TailSeat129: the st5 fd56 law)
        DB 06ah, 000h, 06ah, 000h, 0c7h, 046h, 0e8h, 006h, 000h, 01eh ; 0x3e76
        DB 068h, 0c4h, 043h, 016h, 08dh, 046h, 0fah, 050h ; 0x3e80
        CALL    FAR PTR @Op40_06d1$qnv           ; 0x3e88 9a +st3 -> (40,0x06d1) RELIT (step 2b; was REVERT2LIT)
        DB 083h, 0c4h, 008h                            ; 0x3e8d
        DB 0a1h, 0c8h, 043h, 089h, 046h, 0feh          ; 0x3e90
        CALL    FAR PTR @Op40_3cb6$qnv                 ; 0x3e96 9a +st3 -> (40,0x3cb6) EMITTED
        DB 08bh, 0d8h, 08eh, 0c2h, 026h                ; 0x3e9b
        DB 083h, 007h, 001h, 026h, 083h, 057h, 002h, 000h, 08dh, 046h, 0fah, 016h, 050h, 00eh, 068h, 0f4h ; 0x3ea0
        DB 03fh                                        ; 0x3eb0
        CALL    FAR PTR @Op40_18c9$qnv                 ; 0x3eb1 9a +st3 -> (40,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 05fh, 05eh, 0c9h, 04dh, 0cbh ; 0x3eb6
@Op1_3ebe$qnv:                           ; = iso 0x3ebe (the 017 §2.2 label-round Tier B public)
        DB 056h, 057h ; 0x3ebe
; e8 -> 0x40f2 intra-cell (from 0x3ec0)
        DB 068h ; 0x3ec0
        DB      0ffh,0ffh                        ; 0x3ec1 st2 -> (1,0x3e36) SIDECAR (TailSeat129: the 117 A law; st2a0 P0 restamp, 021)
        DB 068h ; 0x3ec3
        DB      0ffh,0ffh                        ; 0x3ec4 st5 -> (1,0x3e52) SIDECAR (TailSeat129: the st5 fd56 law)
        DB 090h, 00eh, 0e8h, 027h, 002h, 083h, 0c4h, 004h, 05fh, 05eh ; 0x3ec6
        DB 0cbh                                        ; 0x3ed0
FN3ed1:
@Op1_3ed1$qnv:                          ; = FN3ED1 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h ; 0x3ed1
        DB 0ffh, 076h, 006h                            ; 0x3ee0
        CALL    FAR PTR @Op40_06d1$qnv           ; 0x3ee3 9a +st3 -> (40,0x06d1) RELIT (step 2b; was REVERT2LIT)
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 00ah, 026h, 08bh ; 0x3ee8
        DB 047h, 004h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 004h ; 0x3ef0
        CALL    FAR PTR @Op40_3cb6$qnv                 ; 0x3ef9 9a +st3 -> (40,0x3cb6) EMITTED
        DB 08bh, 0d8h                                  ; 0x3efe
        DB 08eh, 0c2h, 026h, 083h, 007h, 001h, 026h, 083h, 057h, 002h, 000h, 08bh, 056h, 008h, 08bh, 046h ; 0x3f00
        DB 006h, 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x3f10
@Op1_3f16$qnv:                          ; = iso 0x3f16 (the step-2b record-program public)
        DD      FAR PTR @Op1_3ff4$qnv            ; 0x3f16 st3 -> (1,0x3ff4) EMITTED (step 2b)
        DB 000h, 000h ; 0x3f1a
        DD      FAR PTR @Dg43_43c4$qnv           ; 0x3f1c st3 -> (43,0x43c4) TAILSEAT129 CEO co-label (the native loc3 render law)
        DD      FAR PTR @Op1_3fba$qnv            ; 0x3f20 st3 -> (1,0x3fba) EMITTED (step 2b)
        DB 004h, 000h, 0fch, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3f24
@Op1_3f2e$qnv:                          ; = iso 0x3f2e (the step-2b record-program public)
        DB 000h, 000h ; 0x3f2e
        DB 000h, 000h, 0deh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x3f30
        DB      0ffh,0ffh                        ; 0x3f3a st5 -> (1,0x3f16) SIDECAR (TailSeat129: the st5 fd56 law)
FN3f3c:
@Op1_3f3c$qnv:                          ; = FN3F3C (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech                      ; 0x3f3c
        DB 083h, 0ech, 022h, 056h, 057h, 0b8h ; 0x3f40
        DB      0ffh,0ffh                        ; 0x3f46 st2 -> (1,0x3e36) SIDECAR (TailSeat129: the 117 A law; st2a0 P0 restamp, 021)
        DB 0bbh ; 0x3f48
        DB      0ffh,0ffh                        ; 0x3f49 st5 -> (1,0x3f2e) SIDECAR (TailSeat129: the st5 fd56 law)
        CALL    FAR PTR @Op40_3cdd$qnv                 ; 0x3f4b 9a +st3 -> (40,0x3cdd) EMITTED
        DB 0c7h, 046h, 0eah, 006h, 000h, 06ah, 000h, 01eh, 068h, 0cah, 043h, 016h, 08dh, 046h, 0fch, 050h ; 0x3f50
        CALL    FAR PTR @Op41_00e8$qnv           ; 0x3f60 9a +st3 -> (41,0x00e8) RELIT (step 2b; was REVERT2LIT)
        DB 083h, 0c4h, 008h, 08dh, 046h, 0fch, 016h, 050h, 01eh, 068h, 0c4h ; 0x3f65
        DB 043h                                        ; 0x3f70
        CALL    FAR PTR @Op40_03de$qnv           ; 0x3f71 9a +st3 -> (40,0x03de) RELIT (step 2b; was REVERT2LIT)
        DB 083h, 0c4h, 00ah, 06ah, 002h, 016h, 08dh, 046h, 0fch, 050h ; 0x3f76
        CALL    FAR PTR @Op41_0304$qnv           ; 0x3f80 9a +st3 -> (41,0x0304) RELIT (step 2b; was REVERT2LIT)
        DB 083h, 0c4h, 006h, 0ffh, 076h ; 0x3f85
@Op1_3f8a$qnv:                           ; = iso 0x3f8a (the 017 §2.2 label-round Tier B public)
        DB 0deh ; 0x3f8a
        CALL    FAR PTR @Op40_3d4e$qnv                 ; 0x3f8b 9a +st3 -> (40,0x3d4e) EMITTED
        DB 05fh, 05eh, 0c9h, 04dh, 0cbh ; 0x3f90
@Op1_3f95$qnv:                           ; = iso 0x3f95 (the 017 §2.2 label-round Tier B public)
        DB 056h, 057h ; 0x3f95
        CALL    FAR PTR @Op40_3cb6$qnv                 ; 0x3f97 9a +st3 -> (40,0x3cb6) EMITTED
        DB 08bh, 0d8h, 08eh, 0c2h                      ; 0x3f9c
        DB 026h, 083h, 02fh, 001h ; 0x3fa0
@Op1_3fa4$qnv:                           ; = iso 0x3fa4 (the 017 §2.2 label-round Tier B public)
        DB 026h, 083h, 05fh, 002h, 000h, 06ah, 000h, 01eh, 068h, 0c4h, 043h ; 0x3fa4
        CALL    FAR PTR @Op40_0778$qnv           ; 0x3faf 9a +st3 -> (40,0x0778) RELIT (step 2b; was REVERT2LIT)
        DB 083h, 0c4h, 006h, 05fh, 05eh, 0cbh ; 0x3fb4
@Op1_3fba$qnv:                          ; = iso 0x3fba (the step-2b record-program public)
        DB 004h, 000h, 003h, 000h, 026h, 000h ; 0x3fba
        DB 0ffh, 0ffh, 003h, 000h, 02eh, 000h, 032h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3fc0
        DB 000h, 000h, 000h, 000h, 001h, 000h, 001h, 000h ; 0x3fd0
        DD      FAR PTR @Op41_0304$qnv           ; 0x3fd8 st3 -> (41,0x0304) EMITTED (step 2b)
        DB 005h, 000h, 036h, 000h ; 0x3fdc
        DB 073h, 074h, 072h, 069h, 06eh, 067h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3fe0
        DB 000h, 000h, 000h, 000h ; 0x3ff0
@Op1_3ff4$qnv:                          ; = iso 0x3ff4 (the step-2b record-program public)
        DB 006h, 000h, 003h, 000h, 026h, 000h, 0ffh, 0ffh, 007h, 000h, 02eh, 000h ; 0x3ff4
        DB 03ah, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 002h, 000h ; 0x4000
        DB 002h, 000h ; 0x4010
        DD      FAR PTR @Op1_4036$qnv            ; 0x4012 st3 -> (1,0x4036) EMITTED (step 2b)
        DB 005h, 000h, 03eh, 000h, 078h, 061h, 06ch, 06ch, 06fh, 063h ; 0x4016
        DB 000h, 000h ; 0x4020
        DD      FAR PTR @Op1_4085$qnv            ; 0x4022 st3 -> (1,0x4085) EMITTED (step 2b)
        DB 000h, 000h, 003h, 000h ; 0x4026
@Op1_402a$qnv:                           ; = iso 0x402a (the 017 §2.2 label-round Tier B public)
        DB 000h, 000h, 000h, 000h, 000h, 000h ; 0x402a
        DB 000h, 000h, 000h, 000h, 000h, 000h          ; 0x4030
FN4036:
@Op1_4036$qnv:                          ; = FN4036 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 08bh, 046h, 006h, 00bh ; 0x4036
        DB 046h, 008h, 074h, 03ah                      ; 0x4040
        CALL    FAR PTR @Op40_3cb6$qnv                 ; 0x4044 9a +st3 -> (40,0x3cb6) EMITTED
        DB 08bh, 0d8h, 08eh, 0c2h, 026h, 083h, 02fh    ; 0x4049
        DB 001h, 026h, 083h, 05fh, 002h, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x4050
        CALL    FAR PTR @Op40_0778$qnv           ; 0x405e 9a +st3 -> (40,0x0778) RELIT (step 2b; was REVERT2LIT)
        DB 083h, 0c4h, 006h, 0f6h, 046h, 00ah, 001h, 074h, 010h, 0ffh, 076h, 008h, 0ffh ; 0x4063
; e8 -> 0x40be intra-cell (from 0x4070)
        DB 076h, 006h, 090h, 00eh, 0e8h, 047h, 000h, 083h, 0c4h, 004h, 0ebh, 004h, 0ebh, 002h, 033h, 0c0h ; 0x4070
        DB 05fh, 05eh, 05dh, 04dh, 0cbh ; 0x4080
@Op1_4085$qnv:                          ; = iso 0x4085 (the step-2b record-program public)
        DB 004h, 000h, 003h, 000h, 026h, 000h, 0ffh, 0ffh, 003h, 000h, 02ch ; 0x4085
        DB 000h, 030h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 001h ; 0x4090
        DB 000h, 001h, 000h ; 0x40a0
        DD      FAR PTR @Op40_0778$qnv           ; 0x40a3 st3 -> (40,0x0778) EMITTED (step 2b)
        DB 005h, 000h, 034h, 000h, 078h, 06dh, 073h, 067h, 000h ; 0x40a7
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x40b0
FN40be:
@Op1_40be$qnv:                          ; = FN40BE (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h                                  ; 0x40be
        DB 08bh, 0ech, 056h, 057h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 028h, 005h, 083h ; 0x40c0
        DB 0c4h, 004h, 05fh, 05eh, 05dh, 04dh, 0cbh, 000h ; 0x40d0
FN40d8:
@Op1_40d8$qnv:                          ; = FN40D8 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0ffh, 076h ; 0x40d8
; e8 -> 0x40be intra-cell (from 0x40e0)
        DB 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0d5h, 0ffh, 083h, 0c4h, 004h, 05fh, 05eh, 05dh, 04dh ; 0x40e0
        DB 0cbh, 000h                                  ; 0x40f0
FN40f2:
@Op1_40f2$qnv:                          ; = FN40F2 (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h, 08bh, 0ech, 083h, 0ech, 004h, 056h, 057h, 08bh, 016h, 016h, 085h, 0a1h ; 0x40f2
        DB 014h, 085h, 089h, 056h, 0feh, 089h, 046h, 0fch, 08bh, 056h, 008h, 08bh, 046h, 006h, 089h, 016h ; 0x4100
        DB 016h, 085h, 0a3h, 014h, 085h, 08bh, 056h, 0feh, 08bh, 046h, 0fch, 05fh, 05eh, 0c9h, 04dh, 0cbh ; 0x4110
@Op1_4120$qnv:                           ; = iso 0x4120 (the 017 §2.2 label-round Tier B public)
        DB 056h, 057h, 06ah, 040h, 090h, 00eh, 0e8h, 06fh, 004h, 059h, 089h, 016h, 01ah, 085h, 0a3h, 018h ; 0x4120
        DB 085h, 05fh, 05eh, 0cbh ; 0x4130
@Op1_4134$qnv:                           ; = iso 0x4134 (the 017 §2.2 label-round Tier B public)
        DB 056h, 057h, 0a1h, 018h, 085h, 00bh, 006h, 01ah, 085h, 074h, 01ch, 0ffh ; 0x4134
        DB 036h, 01ah, 085h, 0ffh, 036h, 018h, 085h, 090h, 00eh, 0e8h, 0abh, 004h, 083h, 0c4h, 004h, 0c7h ; 0x4140
        DB 006h, 01ah, 085h, 000h, 000h, 0c7h, 006h, 018h, 085h, 000h, 000h, 05fh, 05eh, 0cbh ; 0x4150
FN415e:
@Op1_415e$qnv:                          ; = FN415E (the ord-1 band wiring public, the band mint law)
        DB 045h, 055h                                  ; 0x415e
        DB 08bh, 0ech, 083h, 0ech, 004h, 056h, 057h, 0c7h, 046h, 0feh, 000h, 000h, 0c7h, 046h, 0fch, 000h ; 0x4160
        DB 000h, 083h, 07eh, 006h, 000h, 074h, 005h, 08bh, 046h, 006h, 0ebh, 003h, 0b8h, 001h, 000h, 089h ; 0x4170
; e8 -> 0x4134 intra-cell (from 0x4180)
        DB 046h, 006h, 0ebh, 008h, 00eh, 0e8h, 0ach, 0ffh, 0ffh, 01eh, 014h, 085h, 0ffh, 076h, 006h, 090h ; 0x4180
        DB 00eh, 0e8h, 004h, 004h, 059h, 089h, 056h, 0feh, 089h, 046h, 0fch, 00bh, 0c2h, 075h, 009h, 0a1h ; 0x4190
        DB 014h, 085h, 00bh, 006h, 016h, 085h, 075h, 0dch, 08bh, 056h, 0feh, 08bh, 046h, 0fch, 05fh, 05eh ; 0x41a0
        DB 0c9h, 04dh, 0cbh, 000h                      ; 0x41b0
FN41b4:
@Op1_41b4$qnv:                          ; = FN41B4 (the ord-1 band wiring public, the band mint law)
; e8 -> 0x415e intra-cell (from 0x41b4)
        DB 045h, 055h, 08bh, 0ech, 056h, 057h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h ; 0x41b4
        DB 09ch, 0ffh, 059h, 05fh, 05eh, 05dh, 04dh, 0cbh, 05bh, 00eh, 053h ; 0x41c0
@Op1_41cb$qnv:                           ; = iso 0x41cb (the 017 §2.2 label-round Tier B public)
        DB 05bh, 05ah, 02bh, 0c4h, 073h ; 0x41cb
        DB 014h, 0f7h, 0d8h, 036h, 08bh, 00eh, 00ah, 000h, 081h, 0c1h, 040h, 004h, 03bh, 0c1h, 076h, 005h ; 0x41d0
        DB 08bh, 0e0h, 052h, 053h, 0cbh, 0b8h, 003h, 000h, 050h, 01eh, 0b8h, 0d8h, 043h, 050h, 090h, 00eh ; 0x41e0
        DB 0e8h, 09fh, 00dh, 000h, 056h, 057h, 08ch, 0dah, 0b8h, 01ch, 085h, 05fh, 05eh, 0cbh, 052h, 050h ; 0x41f0
; e8 -> 0x41f4 intra-cell; e8 -> 0x41fe intra-cell (from 0x4200)
        DB 090h, 00eh, 0e8h, 0efh, 0ffh, 08eh, 0c2h, 08bh, 0f8h, 058h, 05ah, 0c3h, 006h, 057h, 0e8h, 0edh ; 0x4200
        DB 0ffh, 033h, 0c0h, 026h, 089h, 005h, 026h, 089h, 045h, 002h, 026h, 089h, 045h, 004h, 05fh, 007h ; 0x4210
        DB 0cbh                                        ; 0x4220

; DEBT rows:
;   0x3e08 st5 -> IMPORT#3:1 EMITTED (step 2b record program)
;   0x3e0e st2 -> IMPORT#3:1 EMITTED (step 2b record program)
;   0x3e1b st2 -> (1,0x3dbd) EMITTED (step 2b record program)
;   0x3e1e st5 -> (1,0x3dbd) EMITTED (step 2b record program)
;   0x40a3 st3 -> (40,0x0778) EMITTED (step 2b record program)
;   0x4022 st3 -> (1,0x4085) EMITTED (step 2b record program)
;   0x4012 st3 -> (1,0x4036) EMITTED (step 2b record program)
;   0x3fd8 st3 -> (41,0x0304) EMITTED (step 2b record program)
;   0x3f49 st5 -> (1,0x3f2e) EMITTED (step 2b record program)
;   0x3f46 st2 -> (1,0x3e36) EMITTED (step 2b record program)
;   0x3f3a st5 -> (1,0x3f16) EMITTED (step 2b record program)
;   0x3f20 st3 -> (1,0x3fba) EMITTED (step 2b record program)
;   0x3f1c st3 -> (43,0x43c4) RAW (non-9a: st2/st5/imp ride DEBT, the kit law)
;   0x3f16 st3 -> (1,0x3ff4) EMITTED (step 2b record program)
;   0x3ec4 st5 -> (1,0x3e52) EMITTED (step 2b record program)
;   0x3ec1 st2 -> (1,0x3e36) EMITTED (step 2b record program)
;   0x3e74 st5 -> (1,0x3ed1) EMITTED (step 2b record program)
;   0x3e71 st2 -> (1,0x3e36) EMITTED (step 2b record program)
;   0x3e5f st5 -> (1,0x3e44) EMITTED (step 2b record program)
;   0x3e5c st2 -> (1,0x3e36) EMITTED (step 2b record program)
;   0x3e50 st5 -> (1,0x3e36) EMITTED (step 2b record program)
;   0x3e36 st3 -> (1,0x3ff4) EMITTED (step 2b record program)

_TEXT  ENDS
        END
