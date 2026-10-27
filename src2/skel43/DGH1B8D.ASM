; DGH1B8D.ASM - skel43 ord-43 (DGROUP) block 22 zone, [0x1b8d,0x1bc4) = 55 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; VARIANT block: per-binary EDGES body (bytes from this binary only; NO H==U byte identity).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 04dh, 061h, 069h                            ; 0x1b8d
        DB 06eh, 020h, 041h, 063h, 074h, 069h, 076h, 069h, 074h, 079h, 000h, 045h, 06eh, 067h, 069h, 06eh ; 0x1b90
        DB 065h, 020h, 068h, 061h, 073h, 020h, 06eh, 06fh, 020h, 061h, 063h, 074h, 069h, 076h, 065h, 020h ; 0x1ba0
        DB 073h, 063h, 072h, 069h, 070h, 074h, 02eh, 020h, 020h, 051h, 075h, 069h, 074h, 074h, 069h, 06eh ; 0x1bb0
        DB 067h, 02eh, 000h, 000h                      ; 0x1bc0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
