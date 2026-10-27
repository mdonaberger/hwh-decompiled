; DGU44B6.ASM - skel43 ord-43 (DGROUP) block 51 zone, [0x44b6,0x45d5) = 287 B of UNLOCK.EXE ord 43, bytes verbatim.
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
        DB 046h, 06ch, 06fh, 061h, 074h, 069h, 06eh, 067h, 020h, 050h ; 0x44b6
        DB 06fh, 069h, 06eh, 074h, 03ah, 020h, 053h, 071h, 075h, 061h, 072h, 065h, 020h, 052h, 06fh, 06fh ; 0x44c0
        DB 074h, 020h, 06fh, 066h, 020h, 04eh, 065h, 067h, 061h, 074h, 069h, 076h, 065h, 020h, 04eh, 075h ; 0x44d0
        DB 06dh, 062h, 065h, 072h, 000h, 049h, 06eh, 076h, 061h, 06ch, 069h, 064h, 000h, 044h, 065h, 04eh ; 0x44e0
        DB 06fh, 072h, 06dh, 061h, 06ch, 000h, 044h, 069h, 076h, 069h, 064h, 065h, 020h, 062h, 079h, 020h ; 0x44f0
        DB 05ah, 065h, 072h, 06fh, 000h, 04fh, 076h, 065h, 072h, 066h, 06ch, 06fh, 077h, 000h, 055h, 06eh ; 0x4500
        DB 064h, 065h, 072h, 066h, 06ch, 06fh, 077h, 000h, 049h, 06eh, 065h, 078h, 061h, 063h, 074h, 000h ; 0x4510
        DB 055h, 06eh, 065h, 06dh, 075h, 06ch, 061h, 074h, 065h, 064h, 000h, 053h, 074h, 061h, 063h, 06bh ; 0x4520
        DB 020h, 04fh, 076h, 065h, 072h, 066h, 06ch, 06fh, 077h, 000h, 053h, 074h, 061h, 063h, 06bh, 020h ; 0x4530
        DB 055h, 06eh, 064h, 065h, 072h, 066h, 06ch, 06fh, 077h, 000h, 045h, 078h, 063h, 065h, 070h, 074h ; 0x4540
        DB 069h, 06fh, 06eh, 020h, 052h, 061h, 069h, 073h, 065h, 064h, 000h, 050h, 072h, 06fh, 067h, 072h ; 0x4550
        DB 061h, 06dh, 020h, 041h, 062h, 06fh, 072h, 074h, 065h, 064h, 000h, 049h, 06ch, 06ch, 065h, 067h ; 0x4560
        DB 061h, 06ch, 020h, 049h, 06eh, 073h, 074h, 072h, 075h, 063h, 074h, 069h, 06fh, 06eh, 000h, 053h ; 0x4570
        DB 065h, 067h, 06dh, 065h, 06eh, 074h, 020h, 056h, 069h, 06fh, 06ch, 061h, 074h, 069h, 06fh, 06eh ; 0x4580
        DB 000h, 046h, 06ch, 06fh, 061h, 074h, 069h, 06eh, 067h, 020h, 050h, 06fh, 069h, 06eh, 074h, 020h ; 0x4590
        DB 054h, 072h, 061h, 070h, 000h, 050h, 072h, 06fh, 067h, 072h, 061h, 06dh, 020h, 054h, 065h, 072h ; 0x45a0
        DB 06dh, 069h, 06eh, 061h, 074h, 065h, 064h, 000h, 041h, 062h, 06eh, 06fh, 072h, 06dh, 061h, 06ch ; 0x45b0
        DB 020h, 050h, 072h, 06fh, 067h, 072h, 061h, 06dh, 020h, 054h, 065h, 072h, 06dh, 069h, 06eh, 061h ; 0x45c0
        DB 074h, 069h, 06fh, 06eh, 000h                ; 0x45d0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
