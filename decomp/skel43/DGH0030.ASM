; DGH0030.ASM - skel43 ord-43 (DGROUP) falsifier head cell (blocks 1-6; retires at wiring - C0WG.ASM owns this band,
;   boot-proven; gate includes the cross-binary twin-math check), [0x0030,0x004b) = 27 B of HH16.EXE ord 43, bytes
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
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0030
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 001h, 000h, 000h, 000h ; 0x0040
_DATA   ENDS
DGROUP  GROUP _DATA
        END
