; DGH4B78.ASM - skel43 ord-43 (DGROUP) block 49 zone, [0x4b78,0x4c2f) = 183 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 070h, 072h, 069h, 06eh, 074h, 020h, 073h, 063h ; 0x4b78
        DB 061h, 06eh, 066h, 020h, 03ah, 020h, 066h, 06ch, 06fh, 061h, 074h, 069h, 06eh, 067h, 020h, 070h ; 0x4b80
        DB 06fh, 069h, 06eh, 074h, 020h, 066h, 06fh, 072h, 06dh, 061h, 074h, 073h, 020h, 06eh, 06fh, 074h ; 0x4b90
        DB 020h, 06ch, 069h, 06eh, 06bh, 065h, 064h, 000h, 057h, 049h, 04eh, 038h, 037h, 045h, 04dh, 000h ; 0x4ba0
        DB 000h, 000h ; 0x4bb0 (TailSeat129 CEO split: the @Dg43_4bb2$qnv co-label seat)
        PUBLIC  @Dg43_4bb2$qnv
@Dg43_4bb2$qnv:
        DB 000h, 000h, 000h, 000h, 000h, 000h, 04fh, 075h, 074h, 020h, 06fh, 066h, 020h, 06dh ; 0x4bb2
        DB 065h, 06dh, 06fh, 072h, 079h, 000h, 052h, 075h, 06eh, 074h, 069h, 06dh, 065h, 020h, 045h, 072h ; 0x4bc0
        DB 072h, 06fh, 072h, 03ah, 020h, 053h, 074h, 061h, 063h, 06bh, 020h, 04fh, 076h, 065h, 072h, 066h ; 0x4bd0
        DB 06ch, 06fh, 077h, 000h, 050h, 075h, 072h, 065h, 020h, 076h, 069h, 072h, 074h, 075h, 061h, 06ch ; 0x4be0
        DB 020h, 066h, 075h, 06eh, 063h, 074h, 069h, 06fh, 06eh, 020h, 063h, 061h, 06ch, 06ch, 065h, 064h ; 0x4bf0
        DB 000h, 050h, 075h, 072h, 065h, 020h, 076h, 069h, 072h, 074h, 075h, 061h, 06ch, 020h, 066h, 075h ; 0x4c00
        DB 06eh, 063h, 074h, 069h, 06fh, 06eh, 020h, 063h, 061h, 06ch, 06ch, 065h, 064h, 000h, 041h, 073h ; 0x4c10
        DB 073h, 065h, 072h, 074h, 069h, 06fh, 06eh, 020h, 066h, 061h, 069h, 06ch, 065h, 064h, 000h ; 0x4c20
_DATA   ENDS
DGROUP  GROUP _DATA
        END
