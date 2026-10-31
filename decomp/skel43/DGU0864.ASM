; DGU0864.ASM - skel43 ord-43 (DGROUP) block 16 zone, [0x0864,0x0870) = 12 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -1810 vs the HH16 layout (measured sync; byte-verified shared).
; DD carriers (all sites ff ff 00 00 loader cells; TLINK emits the POINTER records; the cand DGDDE sites boot-prove
;   the same-OBJ self-DD emission):
;   site 0x0864 -> (43,0x0864)
;   site 0x0868 -> (43,0x0864)
; exact-offset provider publics published here (the MAIN16 seg-57 law: the public lands AT the target offset):
;   @Op43_0864$qnv
; SAME-CELL self-target(s) present (the block-16 self-anchored pair class): label + DD in one cell; the P2 fold law is
;   9A/EA-site-only and data DD sites emit (cand DGDDE boot proof); boot gate re-verifies record counts 144/140.
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        PUBLIC  @Op43_0864$qnv
_DATA   SEGMENT WORD PUBLIC 'DATA'
@Op43_0864$qnv:                                        ; 0x0864 provider
        DD      FAR PTR @Op43_0864$qnv                 ; 0x0864 -> (43,0x0864) EMITTED
        DD      FAR PTR @Op43_0864$qnv                 ; 0x0868 -> (43,0x0864) EMITTED
        DB 000h, 000h, 000h, 000h                      ; 0x086c
_DATA   ENDS
DGROUP  GROUP _DATA
        END
