; DGH0F82.ASM - skel43 ord-43 (DGROUP) block 17 zone, [0x0f82,0x11ea) = 616 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 072h, 065h, 066h ; 0x0f82
        DB 043h, 06fh, 075h, 06eh, 074h, 020h, 061h, 06ch, 072h, 065h, 061h, 064h, 079h, 020h, 07ah, 065h ; 0x0f90
        DB 072h, 06fh, 020h, 06fh, 072h, 020h, 06eh, 065h, 067h, 061h, 074h, 069h, 076h, 065h, 000h, 052h ; 0x0fa0
        DB 065h, 06dh, 06fh, 076h, 065h, 046h, 069h, 06ch, 065h, 052h, 065h, 066h, 065h, 072h, 065h, 06eh ; 0x0fb0
        DB 063h, 065h, 000h, 000h, 049h, 06eh, 063h, 072h, 065h, 061h, 073h, 065h, 020h, 06bh, 04dh, 041h ; 0x0fc0
        DB 058h, 049h, 044h, 04ch, 045h, 053h, 000h, 053h, 065h, 074h, 049h, 064h, 06ch, 065h, 02eh, 031h ; 0x0fd0
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0fe0
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 040h, 001h ; 0x0ff0
        DB 0e0h, 001h, 040h, 001h, 0f0h, 000h, 040h, 001h, 0f0h, 000h, 040h, 001h, 000h, 000h, 000h, 000h ; 0x1000
        DB 0e0h, 001h, 080h, 002h, 000h, 000h, 080h, 002h, 0e0h, 001h, 080h, 002h, 000h, 000h, 000h, 000h ; 0x1010
        DB 0e0h, 001h, 000h, 000h, 000h, 000h, 000h, 000h, 0e0h, 001h, 080h, 002h, 000h, 000h, 000h, 000h ; 0x1020
        DB 0e0h, 001h, 080h, 002h, 000h, 000h, 080h, 002h, 0e0h, 001h, 080h, 002h, 000h, 000h, 000h, 000h ; 0x1030
        DB 0e0h, 001h, 000h, 000h, 000h, 000h, 000h, 000h, 0e0h, 001h, 080h, 002h, 000h, 000h, 000h, 000h ; 0x1040
        DB 0e0h, 001h, 080h, 002h, 000h, 000h, 000h, 000h, 0e0h, 001h, 000h, 000h, 000h, 000h, 080h, 002h ; 0x1050
        DB 0e0h, 001h, 080h, 002h, 000h, 000h, 000h, 000h, 0e0h, 001h, 080h, 002h, 000h, 000h, 000h, 000h ; 0x1060
        DB 0e0h, 001h, 080h, 002h, 000h, 000h, 000h, 000h, 000h, 000h, 080h, 002h, 0e0h, 001h, 000h, 000h ; 0x1070
        DB 0e0h, 001h, 080h, 002h, 000h, 000h, 000h, 000h, 0e0h, 001h, 080h, 002h, 000h, 000h, 000h, 000h ; 0x1080
        DB 0e0h, 001h, 080h, 002h, 0e0h, 001h, 000h, 000h, 0e0h, 001h, 080h, 002h, 000h, 000h, 000h, 000h ; 0x1090
        DB 000h, 000h, 080h, 002h, 000h, 000h, 000h, 000h, 0e0h, 001h, 000h, 000h, 000h, 000h, 080h, 002h ; 0x10a0
        DB 0e0h, 001h, 080h, 002h, 000h, 000h, 080h, 002h, 0e0h, 001h, 080h, 002h, 000h, 000h, 000h, 000h ; 0x10b0
        DB 0e0h, 001h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 080h, 002h, 0e0h, 001h, 000h, 000h ; 0x10c0
        DB 0e0h, 001h, 080h, 002h, 0e0h, 001h, 000h, 000h, 0e0h, 001h, 080h, 002h, 000h, 000h, 000h, 000h ; 0x10d0
        DB 000h, 000h, 080h, 002h, 000h, 000h, 000h, 000h, 0e0h, 001h, 080h, 002h, 04eh, 06fh, 020h, 072h ; 0x10e0
        DB 06fh, 06fh, 06dh, 020h, 066h, 06fh, 072h, 020h, 061h, 06eh, 069h, 06dh, 061h, 074h, 069h, 06fh ; 0x10f0
        DB 06eh, 020h, 072h, 065h, 063h, 06fh, 072h, 064h, 000h, 04eh, 065h, 077h, 041h, 06eh, 069h, 06dh ; 0x1100
        DB 061h, 074h, 069h, 06fh, 06eh, 02eh, 031h, 000h, 054h, 06fh, 06fh, 020h, 06dh, 061h, 06eh, 079h ; 0x1110
        DB 020h, 072h, 065h, 063h, 074h, 073h, 020h, 069h, 06eh, 020h, 06fh, 06eh, 065h, 020h, 074h, 069h ; 0x1120
        DB 06dh, 065h, 020h, 073h, 06ch, 069h, 063h, 065h, 02eh, 020h, 061h, 06ch, 06ch, 06fh, 063h, 061h ; 0x1130
        DB 074h, 065h, 020h, 06dh, 06fh, 072h, 065h, 03fh, 03fh, 03fh, 000h, 041h, 06eh, 069h, 06dh, 061h ; 0x1140
        DB 074h, 065h, 049h, 064h, 06ch, 065h, 03ah, 020h, 021h, 028h, 02ah, 061h, 02dh, 03eh, 074h, 068h ; 0x1150
        DB 069h, 06eh, 067h, 073h, 029h, 000h, 074h, 068h, 069h, 06eh, 067h, 02dh, 03eh, 077h, 068h, 061h ; 0x1160
        DB 074h, 020h, 069h, 073h, 020h, 062h, 061h, 064h, 02eh, 000h, 041h, 06eh, 069h, 06dh, 061h, 074h ; 0x1170
        DB 065h, 049h, 064h, 06ch, 065h, 02eh, 031h, 000h, 043h, 06fh, 075h, 06ch, 064h, 06eh, 027h, 074h ; 0x1180
        DB 020h, 042h, 06ch, 074h, 053h, 065h, 074h, 048h, 061h, 06eh, 064h, 06ch, 065h, 053h, 069h, 07ah ; 0x1190
        DB 065h, 000h, 045h, 078h, 070h, 061h, 06eh, 064h, 049h, 066h, 04eh, 065h, 065h, 064h, 065h, 064h ; 0x11a0
        DB 02eh, 031h, 000h, 053h, 069h, 07ah, 065h, 073h, 020h, 061h, 072h, 065h, 020h, 064h, 069h, 066h ; 0x11b0
        DB 066h, 065h, 072h, 065h, 06eh, 074h, 000h, 045h, 078h, 070h, 061h, 06eh, 064h, 049h, 066h, 04eh ; 0x11c0
        DB 065h, 065h, 064h, 065h, 064h, 02eh, 032h, 000h, 000h, 000h, 041h, 070h, 070h, 045h, 076h, 065h ; 0x11d0
        DB 06eh, 074h, 04dh, 065h, 073h, 073h, 061h, 067h, 065h, 000h ; 0x11e0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
