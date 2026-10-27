; DGH0076.ASM - skel43 ord-43 (DGROUP) falsifier head cell (blocks 1-6; retires at wiring - C0WG.ASM owns this band,
;   boot-proven; gate includes the cross-binary twin-math check), [0x0076,0x00b8) = 66 B of HH16.EXE ord 43, bytes
;   verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 043h, 06fh, 064h, 065h, 047h, 075h, 061h, 072h, 064h, 020h ; 0x0076
        DB 063h, 061h, 06eh, 06eh, 06fh, 074h, 020h, 062h, 065h, 020h, 072h, 075h, 06eh, 020h, 077h, 069h ; 0x0080
        DB 074h, 068h, 020h, 06dh, 075h, 06ch, 074h, 069h, 070h, 06ch, 065h, 020h, 070h, 072h, 06fh, 063h ; 0x0090
        DB 065h, 073h, 073h, 065h, 073h, 000h, 043h, 06fh, 064h, 065h, 047h, 075h, 061h, 072h, 064h, 020h ; 0x00a0
        DB 04dh, 065h, 073h, 073h, 061h, 067h, 065h, 000h ; 0x00b0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
