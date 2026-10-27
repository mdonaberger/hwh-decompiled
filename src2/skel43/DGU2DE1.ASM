; DGU2DE1.ASM - skel43 ord-43 (DGROUP) block 31 zone, [0x2de1,0x2e96) = 181 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -1823 vs the HH16 layout (measured sync; byte-verified shared).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 020h, 063h, 061h, 06eh, 020h, 06fh, 06eh, 06ch, 079h, 020h, 072h, 075h, 06eh, 020h, 077h ; 0x2de1
        DB 069h, 074h, 068h, 020h, 000h, 020h, 06fh, 072h, 020h, 06dh, 06fh, 072h, 065h, 020h, 062h, 079h ; 0x2df0
        DB 074h, 065h, 073h, 020h, 06fh, 066h, 020h, 061h, 076h, 061h, 069h, 06ch, 061h, 062h, 06ch, 065h ; 0x2e00
        DB 020h, 06dh, 065h, 06dh, 06fh, 072h, 079h, 02eh, 000h, 046h, 06ch, 06fh, 061h, 074h, 069h, 06eh ; 0x2e10
        DB 067h, 020h, 070h, 06fh, 069h, 06eh, 074h, 020h, 065h, 078h, 063h, 065h, 070h, 074h, 069h, 06fh ; 0x2e20
        DB 06eh, 02eh, 000h, 066h, 070h, 065h, 053h, 069h, 067h, 06eh, 061h, 06ch, 000h, 02eh, 065h, 078h ; 0x2e30
        DB 065h, 000h, 055h, 06eh, 061h, 062h, 06ch, 065h, 020h, 074h, 06fh, 020h, 061h, 06ch, 06ch, 06fh ; 0x2e40
        DB 063h, 061h, 074h, 065h, 020h, 06dh, 065h, 073h, 073h, 061h, 067h, 065h, 020h, 071h, 075h, 065h ; 0x2e50
        DB 075h, 065h, 021h, 000h, 055h, 06eh, 061h, 062h, 06ch, 065h, 020h, 074h, 06fh, 020h, 069h, 06eh ; 0x2e60
        DB 073h, 074h, 061h, 06ch, 06ch, 020h, 046h, 050h, 045h, 020h, 073h, 069h, 067h, 06eh, 061h, 06ch ; 0x2e70
        DB 000h, 057h, 069h, 06eh, 04dh, 061h, 069h, 06eh, 000h, 04dh, 065h, 06eh, 075h, 042h, 061h, 072h ; 0x2e80
        DB 041h, 063h, 063h, 065h, 06ch, 000h          ; 0x2e90
_DATA   ENDS
DGROUP  GROUP _DATA
        END
