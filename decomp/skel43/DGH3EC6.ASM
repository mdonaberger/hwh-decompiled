; DGH3EC6.ASM - skel43 ord-43 (DGROUP) block 38a zone, [0x3ec6,0x3ede) = 24 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; DD carriers (all sites ff ff 00 00 loader cells; TLINK emits the POINTER records; the cand DGDDE sites boot-prove
;   the same-OBJ self-DD emission):
;   site 0x3ec6 -> (43,0x3ede)
;   site 0x3eca -> (43,0x3ee5)
;   site 0x3ece -> (43,0x3eea)
;   site 0x3ed2 -> (43,0x3ef3)
;   site 0x3ed6 -> (43,0x3efd)
;   site 0x3eda -> (43,0x3f03)
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        EXTRN   @Op43_3ede$qnv:FAR
        EXTRN   @Op43_3ee5$qnv:FAR
        EXTRN   @Op43_3eea$qnv:FAR
        EXTRN   @Op43_3ef3$qnv:FAR
        EXTRN   @Op43_3efd$qnv:FAR
        EXTRN   @Op43_3f03$qnv:FAR
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DD      FAR PTR @Op43_3ede$qnv                 ; 0x3ec6 -> (43,0x3ede) EMITTED
        DD      FAR PTR @Op43_3ee5$qnv                 ; 0x3eca -> (43,0x3ee5) EMITTED
        DD      FAR PTR @Op43_3eea$qnv                 ; 0x3ece -> (43,0x3eea) EMITTED
        DD      FAR PTR @Op43_3ef3$qnv                 ; 0x3ed2 -> (43,0x3ef3) EMITTED
        DD      FAR PTR @Op43_3efd$qnv                 ; 0x3ed6 -> (43,0x3efd) EMITTED
        DD      FAR PTR @Op43_3f03$qnv                 ; 0x3eda -> (43,0x3f03) EMITTED
_DATA   ENDS
DGROUP  GROUP _DATA
        END
