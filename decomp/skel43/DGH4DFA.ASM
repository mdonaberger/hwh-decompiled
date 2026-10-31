; DGH4DFA.ASM - skel43 ord-43 (DGROUP) block 53 zone, [0x4dfa,0x4e54) = 90 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT BYTE PUBLIC 'DATA'
        DB 053h, 074h, 072h, 069h, 06eh, 067h          ; 0x4dfa
        DB 020h, 072h, 065h, 066h, 065h, 072h, 065h, 06eh, 063h, 065h, 020h, 06fh, 075h, 074h, 020h, 06fh ; 0x4e00
        DB 066h, 020h, 072h, 061h, 06eh, 067h, 065h, 000h, 053h, 074h, 072h, 069h, 06eh, 067h, 020h, 072h ; 0x4e10
        DB 065h, 066h, 065h, 072h, 065h, 06eh, 063h, 065h, 020h, 06fh, 075h, 074h, 020h, 06fh, 066h, 020h ; 0x4e20
        DB 072h, 061h, 06eh, 067h, 065h, 000h, 053h, 074h, 072h, 069h, 06eh, 067h, 020h, 072h, 065h, 066h ; 0x4e30
        DB 065h, 072h, 065h, 06eh, 063h, 065h, 020h, 06fh, 075h, 074h, 020h, 06fh, 066h, 020h, 072h, 061h ; 0x4e40
        DB 06eh, 067h, 065h, 000h                      ; 0x4e50
_DATA   ENDS
DGROUP  GROUP _DATA
        END
