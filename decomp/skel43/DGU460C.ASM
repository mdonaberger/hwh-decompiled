; DGU460C.ASM - skel43 ord-43 (DGROUP) block 53 zone, [0x460c,0x4666) = 90 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -2030 vs the HH16 layout (measured sync; byte-verified shared).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT BYTE PUBLIC 'DATA'
        DB 053h, 074h, 072h, 069h                      ; 0x460c
        DB 06eh, 067h, 020h, 072h, 065h, 066h, 065h, 072h, 065h, 06eh, 063h, 065h, 020h, 06fh, 075h, 074h ; 0x4610
        DB 020h, 06fh, 066h, 020h, 072h, 061h, 06eh, 067h, 065h, 000h, 053h, 074h, 072h, 069h, 06eh, 067h ; 0x4620
        DB 020h, 072h, 065h, 066h, 065h, 072h, 065h, 06eh, 063h, 065h, 020h, 06fh, 075h, 074h, 020h, 06fh ; 0x4630
        DB 066h, 020h, 072h, 061h, 06eh, 067h, 065h, 000h, 053h, 074h, 072h, 069h, 06eh, 067h, 020h, 072h ; 0x4640
        DB 065h, 066h, 065h, 072h, 065h, 06eh, 063h, 065h, 020h, 06fh, 075h, 074h, 020h, 06fh, 066h, 020h ; 0x4650
        DB 072h, 061h, 06eh, 067h, 065h, 000h          ; 0x4660
_DATA   ENDS
DGROUP  GROUP _DATA
        END
