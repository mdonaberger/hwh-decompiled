; DGH01C2.ASM - skel43 ord-43 (DGROUP) block 8 zone, [0x01c2,0x01ca) = 8 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; HH-ONLY Theatrix DDE/WWW block (EDGES: the 1,810-B HH-only cluster; no UNLOCK counterpart).
; DD carriers (all sites ff ff 00 00 loader cells; TLINK emits the POINTER records; the cand DGDDE sites boot-prove
;   the same-OBJ self-DD emission):
;   site 0x01c2 -> (43,0x027b)
;   site 0x01c6 -> (43,0x0531)
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        EXTRN   @Op43_027b$qnv:FAR
        EXTRN   @Op43_0531$qnv:FAR
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DD      FAR PTR @Op43_027b$qnv                 ; 0x01c2 -> (43,0x027b) EMITTED
        DD      FAR PTR @Op43_0531$qnv                 ; 0x01c6 -> (43,0x0531) EMITTED
_DATA   ENDS
DGROUP  GROUP _DATA
        END
