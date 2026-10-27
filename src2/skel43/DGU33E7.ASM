; DGU33E7.ASM - skel43 ord-43 (DGROUP) block 36 zone, [0x33e7,0x348e) = 167 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -2030 vs the HH16 layout (measured sync; byte-verified shared).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x33e7
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x33f0
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 025h, 06ch, 064h, 000h, 025h, 06ch ; 0x3400
        DB 064h, 000h, 045h, 078h, 069h, 074h, 054h, 06fh, 053h, 068h, 065h, 06ch, 06ch, 000h, 044h, 065h ; 0x3410
        DB 062h, 075h, 067h, 067h, 065h, 072h, 020h, 063h, 061h, 06ch, 06ch, 065h, 064h, 000h, 000h, 000h ; 0x3420
        DB 04dh, 061h, 063h, 020h, 057h, 069h, 06eh, 064h, 06fh, 077h, 000h, 070h, 072h, 06fh, 067h, 069h ; 0x3430
        DB 063h, 06fh, 06eh, 000h, 055h, 06eh, 074h, 069h, 074h, 06ch, 065h, 064h, 000h, 04dh, 065h, 06eh ; 0x3440
        DB 075h, 042h, 061h, 072h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3450
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 064h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3460
        DB 008h, 000h, 00bh, 000h, 00fh, 000h, 00dh, 000h, 021h, 000h, 026h, 000h, 012h, 000h, 01bh, 000h ; 0x3470
        DB 017h, 000h, 015h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3480
_DATA   ENDS
DGROUP  GROUP _DATA
        END
