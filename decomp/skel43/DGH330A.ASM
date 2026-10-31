; DGH330A.ASM - skel43 ord-43 (DGROUP) block 29 zone, [0x330a,0x34f5) = 491 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 062h, 06ch, 074h, 020h, 064h, 062h          ; 0x330a
        DB 020h, 077h, 069h, 06eh, 064h, 06fh, 077h, 020h, 063h, 06ch, 061h, 073h, 073h, 000h, 000h, 000h ; 0x3310
        DB 000h, 000h, 000h, 000h, 025h, 068h, 064h, 02ch, 025h, 068h, 064h, 02ch, 025h, 068h, 064h, 000h ; 0x3320
        DB 044h, 069h, 061h, 06ch, 06fh, 067h, 020h, 074h, 069h, 06dh, 065h, 072h, 020h, 06eh, 06fh, 074h ; 0x3330
        DB 020h, 073h, 065h, 074h, 000h, 044h, 04ch, 04fh, 047h, 000h, 041h, 072h, 069h, 061h, 06ch, 000h ; 0x3340
        DB 053h, 054h, 041h, 054h, 049h, 043h, 000h, 000h, 055h, 06eh, 061h, 062h, 06ch, 065h, 020h, 074h ; 0x3350
        DB 06fh, 020h, 061h, 06ch, 06ch, 06fh, 063h, 061h, 074h, 065h, 020h, 06dh, 065h, 06dh, 06fh, 072h ; 0x3360
        DB 079h, 020h, 028h, 073h, 044h, 06ch, 06fh, 067h, 043h, 072h, 065h, 061h, 074h, 065h, 029h, 000h ; 0x3370
        DB 050h, 04fh, 050h, 055h, 050h, 000h, 042h, 055h, 054h, 054h, 04fh, 04eh, 000h, 042h, 055h, 054h ; 0x3380
        DB 054h, 04fh, 04eh, 000h, 042h, 055h, 054h, 054h, 04fh, 04eh, 000h, 042h, 055h, 054h, 054h, 04fh ; 0x3390
        DB 04eh, 000h, 042h, 055h, 054h, 054h, 04fh, 04eh, 000h, 043h, 048h, 045h, 043h, 04bh, 042h, 04fh ; 0x33a0
        DB 058h, 000h, 042h, 055h, 054h, 054h, 04fh, 04eh, 000h, 052h, 041h, 044h, 049h, 04fh, 000h, 042h ; 0x33b0
        DB 055h, 054h, 054h, 04fh, 04eh, 000h, 04ch, 049h, 053h, 054h, 042h, 04fh, 058h, 000h, 04ch, 049h ; 0x33c0
        DB 053h, 054h, 042h, 04fh, 058h, 000h, 043h, 04fh, 04dh, 042h, 04fh, 042h, 04fh, 058h, 000h, 043h ; 0x33d0
        DB 04fh, 04dh, 042h, 04fh, 042h, 04fh, 058h, 000h, 054h, 045h, 058h, 054h, 000h, 053h, 054h, 041h ; 0x33e0
        DB 054h, 049h, 043h, 000h, 045h, 044h, 049h, 054h, 000h, 045h, 044h, 049h, 054h, 000h, 044h, 069h ; 0x33f0
        DB 061h, 06ch, 06fh, 067h, 020h, 074h, 069h, 06dh, 065h, 072h, 020h, 06eh, 06fh, 074h, 020h, 073h ; 0x3400
        DB 065h, 074h, 000h, 044h, 04ch, 04fh, 047h, 000h, 025h, 064h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3410
        DB 001h, 001h, 000h, 000h, 000h, 053h, 06fh, 072h, 072h, 079h, 02ch, 020h, 000h, 020h, 020h, 043h ; 0x3420
        DB 06ch, 069h, 063h, 06bh, 020h, 04fh, 04bh, 020h, 074h, 06fh, 020h, 072h, 065h, 074h, 075h, 072h ; 0x3430
        DB 06eh, 020h, 074h, 06fh, 020h, 057h, 069h, 06eh, 064h, 06fh, 077h, 073h, 02eh, 000h, 06fh, 070h ; 0x3440
        DB 065h, 06eh, 000h, 028h, 022h, 000h, 022h, 029h, 000h, 053h, 079h, 073h, 074h, 065h, 06dh, 000h ; 0x3450
        DB 073h, 079h, 073h, 074h, 065h, 06dh, 020h, 072h, 065h, 073h, 06fh, 075h, 072h, 063h, 065h, 073h ; 0x3460
        DB 020h, 068h, 061h, 076h, 065h, 020h, 062h, 065h, 065h, 06eh, 020h, 075h, 073h, 065h, 064h, 020h ; 0x3470
        DB 075h, 070h, 02eh, 000h, 020h, 063h, 061h, 06eh, 020h, 06fh, 06eh, 06ch, 079h, 020h, 072h, 075h ; 0x3480
        DB 06eh, 020h, 077h, 069h, 074h, 068h, 020h, 061h, 020h, 032h, 035h, 036h, 02dh, 063h, 06fh, 06ch ; 0x3490
        DB 06fh, 072h, 020h, 064h, 069h, 073h, 070h, 06ch, 061h, 079h, 020h, 064h, 072h, 069h, 076h, 065h ; 0x34a0
        DB 072h, 02eh, 000h, 020h, 063h, 061h, 06eh, 020h, 06fh, 06eh, 06ch, 079h, 020h, 072h, 075h, 06eh ; 0x34b0
        DB 020h, 077h, 069h, 074h, 068h, 020h, 061h, 020h, 032h, 035h, 036h, 02dh, 063h, 06fh, 06ch, 06fh ; 0x34c0
        DB 072h, 020h, 073h, 069h, 06eh, 067h, 06ch, 065h, 02dh, 063h, 06fh, 06ch, 06fh, 072h, 02dh, 070h ; 0x34d0
        DB 06ch, 061h, 06eh, 065h, 020h, 064h, 069h, 073h, 070h, 06ch, 061h, 079h, 020h, 064h, 072h, 069h ; 0x34e0
        DB 076h, 065h, 072h, 02eh, 000h                ; 0x34f0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
