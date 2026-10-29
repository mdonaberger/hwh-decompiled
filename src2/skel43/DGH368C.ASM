; DGH368C.ASM - skel43 ord-43 (DGROUP) block 33 zone, [0x368c,0x377e) = 242 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT BYTE PUBLIC 'DATA'
        DB 020h, 069h, 073h, 020h                      ; 0x368c
        DB 075h, 06eh, 061h, 062h, 06ch, 065h, 020h, 074h, 06fh, 020h, 061h, 063h, 063h, 065h, 073h, 073h ; 0x3690
        DB 020h, 074h, 068h, 065h, 020h, 066h, 069h, 06ch, 065h, 020h, 022h, 000h, 022h, 02eh, 020h, 020h ; 0x36a0
        DB 050h, 06ch, 065h, 061h, 073h, 065h, 020h, 06dh, 061h, 06bh, 065h, 020h, 073h, 075h, 072h, 065h ; 0x36b0
        DB 020h, 074h, 068h, 061h, 074h, 020h, 074h, 068h, 065h, 020h, 043h, 044h, 020h, 069h, 073h, 020h ; 0x36c0
        DB 069h, 06eh, 020h, 074h, 068h, 065h, 020h, 043h, 044h, 02dh, 052h, 04fh, 04dh, 020h, 064h, 072h ; 0x36d0
        DB 069h, 076h, 065h, 02eh, 000h, 020h, 072h, 065h, 071h, 075h, 069h, 072h, 065h, 073h, 020h, 031h ; 0x36e0
        DB 036h, 020h, 062h, 069h, 074h, 020h, 073h, 06fh, 075h, 06eh, 064h, 02eh, 020h, 059h, 06fh, 075h ; 0x36f0
        DB 072h, 020h, 073h, 079h, 073h, 074h, 065h, 06dh, 020h, 064h, 06fh, 065h, 073h, 020h, 06eh, 06fh ; 0x3700
        DB 074h, 020h, 073h, 075h, 070h, 070h, 06fh, 072h, 074h, 020h, 031h, 036h, 020h, 062h, 069h, 074h ; 0x3710
        DB 020h, 073h, 06fh, 075h, 06eh, 064h, 02eh, 000h, 041h, 06ch, 06ch, 06fh, 063h, 061h, 074h, 069h ; 0x3720
        DB 06fh, 06eh, 020h, 062h, 065h, 066h, 06fh, 072h, 065h, 020h, 043h, 06ch, 065h, 061h, 06eh, 055h ; 0x3730
        DB 070h, 04dh, 065h, 06dh, 06fh, 072h, 079h, 04dh, 061h, 06eh, 061h, 067h, 065h, 072h, 000h, 041h ; 0x3740
        DB 06ch, 06ch, 06fh, 063h, 061h, 074h, 069h, 06fh, 06eh, 020h, 061h, 066h, 074h, 065h, 072h, 020h ; 0x3750
        DB 043h, 06ch, 065h, 061h, 06eh, 055h, 070h, 04dh, 065h, 06dh, 06fh, 072h, 079h, 04dh, 061h, 06eh ; 0x3760
        DB 061h, 067h, 065h, 072h, 000h, 051h, 075h, 069h, 074h, 074h, 069h, 06eh, 067h, 000h ; 0x3770
_DATA   ENDS
DGROUP  GROUP _DATA
        END
