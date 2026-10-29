; DGU438A.ASM - skel43 ord-43 (DGROUP) block 49 zone, [0x438a,0x4441) = 183 B of UNLOCK.EXE ord 43, bytes verbatim.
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
        DB 070h, 072h, 069h, 06eh, 074h, 020h          ; 0x438a
        DB 073h, 063h, 061h, 06eh, 066h, 020h, 03ah, 020h, 066h, 06ch, 06fh, 061h, 074h, 069h, 06eh, 067h ; 0x4390
        DB 020h, 070h, 06fh, 069h, 06eh, 074h, 020h, 066h, 06fh, 072h, 06dh, 061h, 074h, 073h, 020h, 06eh ; 0x43a0
        DB 06fh, 074h, 020h, 06ch, 069h, 06eh, 06bh, 065h, 064h, 000h, 057h, 049h, 04eh, 038h, 037h, 045h ; 0x43b0
        DB 04dh, 000h, 000h, 000h ; 0x43c0 (TailSeat129 CEO split: the @Dg43_43c4$qnv co-label seat)
        PUBLIC  @Dg43_43c4$qnv
@Dg43_43c4$qnv:
        DB 000h, 000h, 000h, 000h, 000h, 000h, 04fh, 075h, 074h, 020h, 06fh, 066h ; 0x43c4
        DB 020h, 06dh, 065h, 06dh, 06fh, 072h, 079h, 000h, 052h, 075h, 06eh, 074h, 069h, 06dh, 065h, 020h ; 0x43d0
        DB 045h, 072h, 072h, 06fh, 072h, 03ah, 020h, 053h, 074h, 061h, 063h, 06bh, 020h, 04fh, 076h, 065h ; 0x43e0
        DB 072h, 066h, 06ch, 06fh, 077h, 000h, 050h, 075h, 072h, 065h, 020h, 076h, 069h, 072h, 074h, 075h ; 0x43f0
        DB 061h, 06ch, 020h, 066h, 075h, 06eh, 063h, 074h, 069h, 06fh, 06eh, 020h, 063h, 061h, 06ch, 06ch ; 0x4400
        DB 065h, 064h, 000h, 050h, 075h, 072h, 065h, 020h, 076h, 069h, 072h, 074h, 075h, 061h, 06ch, 020h ; 0x4410
        DB 066h, 075h, 06eh, 063h, 074h, 069h, 06fh, 06eh, 020h, 063h, 061h, 06ch, 06ch, 065h, 064h, 000h ; 0x4420
        DB 041h, 073h, 073h, 065h, 072h, 074h, 069h, 06fh, 06eh, 020h, 066h, 061h, 069h, 06ch, 065h, 064h ; 0x4430
        DB 000h                                        ; 0x4440
_DATA   ENDS
DGROUP  GROUP _DATA
        END
