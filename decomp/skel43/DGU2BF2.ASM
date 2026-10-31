; DGU2BF2.ASM - skel43 ord-43 (DGROUP) block 29 zone, [0x2bf2,0x2ddd) = 491 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -1816 vs the HH16 layout (measured sync; byte-verified shared).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 062h, 06ch, 074h, 020h, 064h, 062h, 020h, 077h, 069h, 06eh, 064h, 06fh, 077h, 020h ; 0x2bf2
        DB 063h, 06ch, 061h, 073h, 073h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 025h, 068h, 064h, 02ch ; 0x2c00
        DB 025h, 068h, 064h, 02ch, 025h, 068h, 064h, 000h, 044h, 069h, 061h, 06ch, 06fh, 067h, 020h, 074h ; 0x2c10
        DB 069h, 06dh, 065h, 072h, 020h, 06eh, 06fh, 074h, 020h, 073h, 065h, 074h, 000h, 044h, 04ch, 04fh ; 0x2c20
        DB 047h, 000h, 041h, 072h, 069h, 061h, 06ch, 000h, 053h, 054h, 041h, 054h, 049h, 043h, 000h, 000h ; 0x2c30
        DB 055h, 06eh, 061h, 062h, 06ch, 065h, 020h, 074h, 06fh, 020h, 061h, 06ch, 06ch, 06fh, 063h, 061h ; 0x2c40
        DB 074h, 065h, 020h, 06dh, 065h, 06dh, 06fh, 072h, 079h, 020h, 028h, 073h, 044h, 06ch, 06fh, 067h ; 0x2c50
        DB 043h, 072h, 065h, 061h, 074h, 065h, 029h, 000h, 050h, 04fh, 050h, 055h, 050h, 000h, 042h, 055h ; 0x2c60
        DB 054h, 054h, 04fh, 04eh, 000h, 042h, 055h, 054h, 054h, 04fh, 04eh, 000h, 042h, 055h, 054h, 054h ; 0x2c70
        DB 04fh, 04eh, 000h, 042h, 055h, 054h, 054h, 04fh, 04eh, 000h, 042h, 055h, 054h, 054h, 04fh, 04eh ; 0x2c80
        DB 000h, 043h, 048h, 045h, 043h, 04bh, 042h, 04fh, 058h, 000h, 042h, 055h, 054h, 054h, 04fh, 04eh ; 0x2c90
        DB 000h, 052h, 041h, 044h, 049h, 04fh, 000h, 042h, 055h, 054h, 054h, 04fh, 04eh, 000h, 04ch, 049h ; 0x2ca0
        DB 053h, 054h, 042h, 04fh, 058h, 000h, 04ch, 049h, 053h, 054h, 042h, 04fh, 058h, 000h, 043h, 04fh ; 0x2cb0
        DB 04dh, 042h, 04fh, 042h, 04fh, 058h, 000h, 043h, 04fh, 04dh, 042h, 04fh, 042h, 04fh, 058h, 000h ; 0x2cc0
        DB 054h, 045h, 058h, 054h, 000h, 053h, 054h, 041h, 054h, 049h, 043h, 000h, 045h, 044h, 049h, 054h ; 0x2cd0
        DB 000h, 045h, 044h, 049h, 054h, 000h, 044h, 069h, 061h, 06ch, 06fh, 067h, 020h, 074h, 069h, 06dh ; 0x2ce0
        DB 065h, 072h, 020h, 06eh, 06fh, 074h, 020h, 073h, 065h, 074h, 000h, 044h, 04ch, 04fh, 047h, 000h ; 0x2cf0
        DB 025h, 064h, 000h, 000h, 000h, 000h, 000h, 000h, 001h, 001h, 000h, 000h, 000h, 053h, 06fh, 072h ; 0x2d00
        DB 072h, 079h, 02ch, 020h, 000h, 020h, 020h, 043h, 06ch, 069h, 063h, 06bh, 020h, 04fh, 04bh, 020h ; 0x2d10
        DB 074h, 06fh, 020h, 072h, 065h, 074h, 075h, 072h, 06eh, 020h, 074h, 06fh, 020h, 057h, 069h, 06eh ; 0x2d20
        DB 064h, 06fh, 077h, 073h, 02eh, 000h, 06fh, 070h, 065h, 06eh, 000h, 028h, 022h, 000h, 022h, 029h ; 0x2d30
        DB 000h, 053h, 079h, 073h, 074h, 065h, 06dh, 000h, 073h, 079h, 073h, 074h, 065h, 06dh, 020h, 072h ; 0x2d40
        DB 065h, 073h, 06fh, 075h, 072h, 063h, 065h, 073h, 020h, 068h, 061h, 076h, 065h, 020h, 062h, 065h ; 0x2d50
        DB 065h, 06eh, 020h, 075h, 073h, 065h, 064h, 020h, 075h, 070h, 02eh, 000h, 020h, 063h, 061h, 06eh ; 0x2d60
        DB 020h, 06fh, 06eh, 06ch, 079h, 020h, 072h, 075h, 06eh, 020h, 077h, 069h, 074h, 068h, 020h, 061h ; 0x2d70
        DB 020h, 032h, 035h, 036h, 02dh, 063h, 06fh, 06ch, 06fh, 072h, 020h, 064h, 069h, 073h, 070h, 06ch ; 0x2d80
        DB 061h, 079h, 020h, 064h, 072h, 069h, 076h, 065h, 072h, 02eh, 000h, 020h, 063h, 061h, 06eh, 020h ; 0x2d90
        DB 06fh, 06eh, 06ch, 079h, 020h, 072h, 075h, 06eh, 020h, 077h, 069h, 074h, 068h, 020h, 061h, 020h ; 0x2da0
        DB 032h, 035h, 036h, 02dh, 063h, 06fh, 06ch, 06fh, 072h, 020h, 073h, 069h, 06eh, 067h, 06ch, 065h ; 0x2db0
        DB 02dh, 063h, 06fh, 06ch, 06fh, 072h, 02dh, 070h, 06ch, 061h, 06eh, 065h, 020h, 064h, 069h, 073h ; 0x2dc0
        DB 070h, 06ch, 061h, 079h, 020h, 064h, 072h, 069h, 076h, 065h, 072h, 02eh, 000h ; 0x2dd0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
