; DGH4CA4.ASM - skel43 ord-43 (DGROUP) block 51 zone, [0x4ca4,0x4dc3) = 287 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 046h, 06ch, 06fh, 061h, 074h, 069h, 06eh, 067h, 020h, 050h, 06fh, 069h ; 0x4ca4
        DB 06eh, 074h, 03ah, 020h, 053h, 071h, 075h, 061h, 072h, 065h, 020h, 052h, 06fh, 06fh, 074h, 020h ; 0x4cb0
        DB 06fh, 066h, 020h, 04eh, 065h, 067h, 061h, 074h, 069h, 076h, 065h, 020h, 04eh, 075h, 06dh, 062h ; 0x4cc0
        DB 065h, 072h, 000h, 049h, 06eh, 076h, 061h, 06ch, 069h, 064h, 000h, 044h, 065h, 04eh, 06fh, 072h ; 0x4cd0
        DB 06dh, 061h, 06ch, 000h, 044h, 069h, 076h, 069h, 064h, 065h, 020h, 062h, 079h, 020h, 05ah, 065h ; 0x4ce0
        DB 072h, 06fh, 000h, 04fh, 076h, 065h, 072h, 066h, 06ch, 06fh, 077h, 000h, 055h, 06eh, 064h, 065h ; 0x4cf0
        DB 072h, 066h, 06ch, 06fh, 077h, 000h, 049h, 06eh, 065h, 078h, 061h, 063h, 074h, 000h, 055h, 06eh ; 0x4d00
        DB 065h, 06dh, 075h, 06ch, 061h, 074h, 065h, 064h, 000h, 053h, 074h, 061h, 063h, 06bh, 020h, 04fh ; 0x4d10
        DB 076h, 065h, 072h, 066h, 06ch, 06fh, 077h, 000h, 053h, 074h, 061h, 063h, 06bh, 020h, 055h, 06eh ; 0x4d20
        DB 064h, 065h, 072h, 066h, 06ch, 06fh, 077h, 000h, 045h, 078h, 063h, 065h, 070h, 074h, 069h, 06fh ; 0x4d30
        DB 06eh, 020h, 052h, 061h, 069h, 073h, 065h, 064h, 000h, 050h, 072h, 06fh, 067h, 072h, 061h, 06dh ; 0x4d40
        DB 020h, 041h, 062h, 06fh, 072h, 074h, 065h, 064h, 000h, 049h, 06ch, 06ch, 065h, 067h, 061h, 06ch ; 0x4d50
        DB 020h, 049h, 06eh, 073h, 074h, 072h, 075h, 063h, 074h, 069h, 06fh, 06eh, 000h, 053h, 065h, 067h ; 0x4d60
        DB 06dh, 065h, 06eh, 074h, 020h, 056h, 069h, 06fh, 06ch, 061h, 074h, 069h, 06fh, 06eh, 000h, 046h ; 0x4d70
        DB 06ch, 06fh, 061h, 074h, 069h, 06eh, 067h, 020h, 050h, 06fh, 069h, 06eh, 074h, 020h, 054h, 072h ; 0x4d80
        DB 061h, 070h, 000h, 050h, 072h, 06fh, 067h, 072h, 061h, 06dh, 020h, 054h, 065h, 072h, 06dh, 069h ; 0x4d90
        DB 06eh, 061h, 074h, 065h, 064h, 000h, 041h, 062h, 06eh, 06fh, 072h, 06dh, 061h, 06ch, 020h, 050h ; 0x4da0
        DB 072h, 06fh, 067h, 072h, 061h, 06dh, 020h, 054h, 065h, 072h, 06dh, 069h, 06eh, 061h, 074h, 069h ; 0x4db0
        DB 06fh, 06eh, 000h                            ; 0x4dc0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
