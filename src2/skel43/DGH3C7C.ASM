; DGH3C7C.ASM - skel43 ord-43 (DGROUP) block 37 zone, [0x3c7c,0x3ec6) = 586 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 053h, 070h, 065h, 065h                      ; 0x3c7c
        DB 063h, 068h, 020h, 069h, 06eh, 069h, 074h, 069h, 061h, 06ch, 069h, 07ah, 061h, 074h, 069h, 06fh ; 0x3c80
        DB 06eh, 020h, 066h, 061h, 069h, 06ch, 065h, 064h, 02eh, 000h, 053h, 056h, 053h, 079h, 06eh, 063h ; 0x3c90
        DB 04dh, 065h, 073h, 073h, 061h, 067h, 065h, 073h, 000h, 073h, 06fh, 066h, 074h, 076h, 06fh, 069h ; 0x3ca0
        DB 063h, 065h, 000h, 06dh, 061h, 078h, 064h, 065h, 06ch, 061h, 079h, 000h, 02eh, 05ch, 065h, 06eh ; 0x3cb0
        DB 067h, 069h, 06eh, 065h, 02eh, 069h, 06eh, 069h, 000h, 053h, 056h, 054h, 054h, 053h, 02eh, 064h ; 0x3cc0
        DB 06ch, 06ch, 000h, 053h, 056h, 054h, 052h, 041h, 04eh, 02eh, 064h, 06ch, 06ch, 000h, 053h, 056h ; 0x3cd0
        DB 04fh, 070h, 065h, 06eh, 053h, 070h, 065h, 065h, 063h, 068h, 040h, 032h, 030h, 000h, 053h, 056h ; 0x3ce0
        DB 043h, 06ch, 06fh, 073h, 065h, 053h, 070h, 065h, 065h, 063h, 068h, 040h, 034h, 000h, 053h, 056h ; 0x3cf0
        DB 041h, 062h, 06fh, 072h, 074h, 040h, 034h, 000h, 053h, 056h, 054h, 065h, 078h, 074h, 054h, 06fh ; 0x3d00
        DB 050h, 068h, 06fh, 06eh, 040h, 032h, 034h, 000h, 053h, 056h, 04eh, 061h, 072h, 072h, 061h, 074h ; 0x3d10
        DB 065h, 040h, 032h, 030h, 000h, 053h, 056h, 047h, 065h, 074h, 045h, 072h, 072h, 06fh, 072h, 054h ; 0x3d20
        DB 065h, 078h, 074h, 040h, 031h, 032h, 000h, 053h, 056h, 050h, 061h, 075h, 073h, 065h, 040h, 034h ; 0x3d30
        DB 000h, 053h, 056h, 052h, 065h, 073h, 075h, 06dh, 065h, 040h, 034h, 000h, 053h, 056h, 053h, 065h ; 0x3d40
        DB 074h, 052h, 061h, 074h, 065h, 040h, 038h, 000h, 053h, 056h, 053h, 065h, 074h, 050h, 069h, 074h ; 0x3d50
        DB 063h, 068h, 040h, 038h, 000h, 053h, 056h, 053h, 065h, 074h, 046h, 030h, 050h, 065h, 072h, 074h ; 0x3d60
        DB 075h, 072h, 062h, 040h, 038h, 000h, 053h, 056h, 053h, 065h, 074h, 046h, 030h, 052h, 061h, 06eh ; 0x3d70
        DB 067h, 065h, 040h, 038h, 000h, 053h, 056h, 053h, 065h, 074h, 041h, 056h, 042h, 069h, 061h, 073h ; 0x3d80
        DB 040h, 038h, 000h, 053h, 056h, 053h, 065h, 074h, 056h, 06fh, 077h, 065h, 06ch, 046h, 061h, 063h ; 0x3d90
        DB 074h, 06fh, 072h, 040h, 038h, 000h, 053h, 056h, 053h, 065h, 074h, 050h, 065h, 072h, 073h, 06fh ; 0x3da0
        DB 06eh, 061h, 06ch, 069h, 074h, 079h, 040h, 038h, 000h, 053h, 056h, 053h, 065h, 074h, 056h, 06fh ; 0x3db0
        DB 069h, 063h, 069h, 06eh, 067h, 04dh, 06fh, 064h, 065h, 040h, 038h, 000h, 053h, 056h, 053h, 065h ; 0x3dc0
        DB 074h, 046h, 030h, 053h, 074h, 079h, 06ch, 065h, 040h, 038h, 000h, 053h, 070h, 065h, 065h, 063h ; 0x3dd0
        DB 068h, 03ah, 020h, 073h, 076h, 04fh, 070h, 065h, 06eh, 000h, 053h, 070h, 065h, 065h, 063h, 068h ; 0x3de0
        DB 03ah, 020h, 073h, 076h, 054h, 065h, 078h, 074h, 032h, 050h, 068h, 06fh, 06eh, 000h, 053h, 070h ; 0x3df0
        DB 065h, 065h, 063h, 068h, 03ah, 020h, 073h, 076h, 050h, 06ch, 061h, 079h, 053h, 070h, 065h, 065h ; 0x3e00
        DB 063h, 068h, 000h, 053h, 070h, 065h, 065h, 063h, 068h, 03ah, 020h, 073h, 076h, 050h, 06ch, 061h ; 0x3e10
        DB 079h, 053h, 070h, 065h, 065h, 063h, 068h, 020h, 078h, 06ch, 061h, 074h, 065h, 000h, 053h, 070h ; 0x3e20
        DB 065h, 065h, 063h, 068h, 03ah, 020h, 073h, 076h, 054h, 065h, 078h, 074h, 032h, 050h, 068h, 06fh ; 0x3e30
        DB 06eh, 000h, 064h, 072h, 06fh, 070h, 065h, 064h, 020h, 070h, 068h, 06fh, 06eh, 065h, 06dh, 065h ; 0x3e40
        DB 073h, 03ah, 020h, 025h, 064h, 020h, 06fh, 066h, 020h, 025h, 064h, 02ch, 020h, 06ch, 06fh, 073h ; 0x3e50
        DB 074h, 020h, 074h, 069h, 06dh, 065h, 020h, 025h, 06ch, 064h, 020h, 028h, 025h, 06ch, 064h, 029h ; 0x3e60
        DB 000h, 053h, 070h, 065h, 065h, 063h, 068h, 03ah, 020h, 073h, 076h, 050h, 061h, 075h, 073h, 065h ; 0x3e70
        DB 000h, 053h, 070h, 065h, 065h, 063h, 068h, 03ah, 020h, 073h, 076h, 052h, 065h, 073h, 075h, 06dh ; 0x3e80
        DB 065h, 000h, 053h, 070h, 065h, 065h, 063h, 068h, 03ah, 020h, 073h, 076h, 041h, 062h, 06fh, 072h ; 0x3e90
        DB 074h, 000h, 0ffh, 0ffh, 07fh, 07fh, 0ffh, 0ffh, 0ffh, 0ffh, 0ffh, 0ffh, 0efh, 07fh, 0ffh, 0ffh ; 0x3ea0
        DB 0ffh, 0ffh, 0ffh, 0ffh, 0ffh, 0ffh, 0feh, 07fh, 000h, 000h, 0c0h, 07fh, 000h, 000h, 000h, 000h ; 0x3eb0
        DB 000h, 000h, 000h, 080h, 001h, 000h          ; 0x3ec0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
