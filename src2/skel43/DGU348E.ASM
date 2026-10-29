; DGU348E.ASM - skel43 ord-43 (DGROUP) block 37 zone, [0x348e,0x36d8) = 586 B of UNLOCK.EXE ord 43, bytes verbatim.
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
        DB 053h, 070h                                  ; 0x348e
        DB 065h, 065h, 063h, 068h, 020h, 069h, 06eh, 069h, 074h, 069h, 061h, 06ch, 069h, 07ah, 061h, 074h ; 0x3490
        DB 069h, 06fh, 06eh, 020h, 066h, 061h, 069h, 06ch, 065h, 064h, 02eh, 000h, 053h, 056h, 053h, 079h ; 0x34a0
        DB 06eh, 063h, 04dh, 065h, 073h, 073h, 061h, 067h, 065h, 073h, 000h, 073h, 06fh, 066h, 074h, 076h ; 0x34b0
        DB 06fh, 069h, 063h, 065h, 000h, 06dh, 061h, 078h, 064h, 065h, 06ch, 061h, 079h, 000h, 02eh, 05ch ; 0x34c0
        DB 065h, 06eh, 067h, 069h, 06eh, 065h, 02eh, 069h, 06eh, 069h, 000h, 053h, 056h, 054h, 054h, 053h ; 0x34d0
        DB 02eh, 064h, 06ch, 06ch, 000h, 053h, 056h, 054h, 052h, 041h, 04eh, 02eh, 064h, 06ch, 06ch, 000h ; 0x34e0
        DB 053h, 056h, 04fh, 070h, 065h, 06eh, 053h, 070h, 065h, 065h, 063h, 068h, 040h, 032h, 030h, 000h ; 0x34f0
        DB 053h, 056h, 043h, 06ch, 06fh, 073h, 065h, 053h, 070h, 065h, 065h, 063h, 068h, 040h, 034h, 000h ; 0x3500
        DB 053h, 056h, 041h, 062h, 06fh, 072h, 074h, 040h, 034h, 000h, 053h, 056h, 054h, 065h, 078h, 074h ; 0x3510
        DB 054h, 06fh, 050h, 068h, 06fh, 06eh, 040h, 032h, 034h, 000h, 053h, 056h, 04eh, 061h, 072h, 072h ; 0x3520
        DB 061h, 074h, 065h, 040h, 032h, 030h, 000h, 053h, 056h, 047h, 065h, 074h, 045h, 072h, 072h, 06fh ; 0x3530
        DB 072h, 054h, 065h, 078h, 074h, 040h, 031h, 032h, 000h, 053h, 056h, 050h, 061h, 075h, 073h, 065h ; 0x3540
        DB 040h, 034h, 000h, 053h, 056h, 052h, 065h, 073h, 075h, 06dh, 065h, 040h, 034h, 000h, 053h, 056h ; 0x3550
        DB 053h, 065h, 074h, 052h, 061h, 074h, 065h, 040h, 038h, 000h, 053h, 056h, 053h, 065h, 074h, 050h ; 0x3560
        DB 069h, 074h, 063h, 068h, 040h, 038h, 000h, 053h, 056h, 053h, 065h, 074h, 046h, 030h, 050h, 065h ; 0x3570
        DB 072h, 074h, 075h, 072h, 062h, 040h, 038h, 000h, 053h, 056h, 053h, 065h, 074h, 046h, 030h, 052h ; 0x3580
        DB 061h, 06eh, 067h, 065h, 040h, 038h, 000h, 053h, 056h, 053h, 065h, 074h, 041h, 056h, 042h, 069h ; 0x3590
        DB 061h, 073h, 040h, 038h, 000h, 053h, 056h, 053h, 065h, 074h, 056h, 06fh, 077h, 065h, 06ch, 046h ; 0x35a0
        DB 061h, 063h, 074h, 06fh, 072h, 040h, 038h, 000h, 053h, 056h, 053h, 065h, 074h, 050h, 065h, 072h ; 0x35b0
        DB 073h, 06fh, 06eh, 061h, 06ch, 069h, 074h, 079h, 040h, 038h, 000h, 053h, 056h, 053h, 065h, 074h ; 0x35c0
        DB 056h, 06fh, 069h, 063h, 069h, 06eh, 067h, 04dh, 06fh, 064h, 065h, 040h, 038h, 000h, 053h, 056h ; 0x35d0
        DB 053h, 065h, 074h, 046h, 030h, 053h, 074h, 079h, 06ch, 065h, 040h, 038h, 000h, 053h, 070h, 065h ; 0x35e0
        DB 065h, 063h, 068h, 03ah, 020h, 073h, 076h, 04fh, 070h, 065h, 06eh, 000h, 053h, 070h, 065h, 065h ; 0x35f0
        DB 063h, 068h, 03ah, 020h, 073h, 076h, 054h, 065h, 078h, 074h, 032h, 050h, 068h, 06fh, 06eh, 000h ; 0x3600
        DB 053h, 070h, 065h, 065h, 063h, 068h, 03ah, 020h, 073h, 076h, 050h, 06ch, 061h, 079h, 053h, 070h ; 0x3610
        DB 065h, 065h, 063h, 068h, 000h, 053h, 070h, 065h, 065h, 063h, 068h, 03ah, 020h, 073h, 076h, 050h ; 0x3620
        DB 06ch, 061h, 079h, 053h, 070h, 065h, 065h, 063h, 068h, 020h, 078h, 06ch, 061h, 074h, 065h, 000h ; 0x3630
        DB 053h, 070h, 065h, 065h, 063h, 068h, 03ah, 020h, 073h, 076h, 054h, 065h, 078h, 074h, 032h, 050h ; 0x3640
        DB 068h, 06fh, 06eh, 000h, 064h, 072h, 06fh, 070h, 065h, 064h, 020h, 070h, 068h, 06fh, 06eh, 065h ; 0x3650
        DB 06dh, 065h, 073h, 03ah, 020h, 025h, 064h, 020h, 06fh, 066h, 020h, 025h, 064h, 02ch, 020h, 06ch ; 0x3660
        DB 06fh, 073h, 074h, 020h, 074h, 069h, 06dh, 065h, 020h, 025h, 06ch, 064h, 020h, 028h, 025h, 06ch ; 0x3670
        DB 064h, 029h, 000h, 053h, 070h, 065h, 065h, 063h, 068h, 03ah, 020h, 073h, 076h, 050h, 061h, 075h ; 0x3680
        DB 073h, 065h, 000h, 053h, 070h, 065h, 065h, 063h, 068h, 03ah, 020h, 073h, 076h, 052h, 065h, 073h ; 0x3690
        DB 075h, 06dh, 065h, 000h, 053h, 070h, 065h, 065h, 063h, 068h, 03ah, 020h, 073h, 076h, 041h, 062h ; 0x36a0
        DB 06fh, 072h, 074h, 000h, 0ffh, 0ffh, 07fh, 07fh, 0ffh, 0ffh, 0ffh, 0ffh, 0ffh, 0ffh, 0efh, 07fh ; 0x36b0
        DB 0ffh, 0ffh, 0ffh, 0ffh, 0ffh, 0ffh, 0ffh, 0ffh, 0feh, 07fh, 000h, 000h, 0c0h, 07fh, 000h, 000h ; 0x36c0
        DB 000h, 000h, 000h, 000h, 000h, 080h, 001h, 000h ; 0x36d0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
