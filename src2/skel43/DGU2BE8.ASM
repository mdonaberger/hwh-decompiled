; DGU2BE8.ASM - skel43 ord-43 (DGROUP) block 28 zone, [0x2be8,0x2bf2) = 10 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; VARIANT block: per-binary EDGES body (bytes from this binary only; NO H==U byte identity).
; twin shift -1812 vs the HH16 layout (measured sync; byte-verified shared).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 057h, 049h, 04eh, 052h, 000h, 000h, 000h, 000h ; 0x2be8
        DB 000h, 000h                                  ; 0x2bf0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
