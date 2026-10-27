; DGH3BD5.ASM - skel43 ord-43 (DGROUP) block 36 zone, [0x3bd5,0x3c7c) = 167 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3bd5
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3be0
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 025h, 06ch, 064h, 000h, 025h, 06ch, 064h, 000h ; 0x3bf0
        DB 045h, 078h, 069h, 074h, 054h, 06fh, 053h, 068h, 065h, 06ch, 06ch, 000h, 044h, 065h, 062h, 075h ; 0x3c00
        DB 067h, 067h, 065h, 072h, 020h, 063h, 061h, 06ch, 06ch, 065h, 064h, 000h, 000h, 000h, 04dh, 061h ; 0x3c10
        DB 063h, 020h, 057h, 069h, 06eh, 064h, 06fh, 077h, 000h, 070h, 072h, 06fh, 067h, 069h, 063h, 06fh ; 0x3c20
        DB 06eh, 000h, 055h, 06eh, 074h, 069h, 074h, 06ch, 065h, 064h, 000h, 04dh, 065h, 06eh, 075h, 042h ; 0x3c30
        DB 061h, 072h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3c40
        DB 000h, 000h, 000h, 000h, 000h, 000h, 064h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 008h, 000h ; 0x3c50
        DB 00bh, 000h, 00fh, 000h, 00dh, 000h, 021h, 000h, 026h, 000h, 012h, 000h, 01bh, 000h, 017h, 000h ; 0x3c60
        DB 015h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3c70
_DATA   ENDS
DGROUP  GROUP _DATA
        END
