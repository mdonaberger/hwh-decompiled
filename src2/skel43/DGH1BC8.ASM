; DGH1BC8.ASM - skel43 ord-43 (DGROUP) block 24 zone, [0x1bc8,0x1f08) = 832 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 067h, 04eh, 075h, 06dh, 043h, 06fh, 06dh, 070h ; 0x1bc8
        DB 06fh, 073h, 069h, 074h, 065h, 046h, 072h, 061h, 06dh, 065h, 020h, 061h, 062h, 06fh, 075h, 074h ; 0x1bd0
        DB 020h, 074h, 06fh, 020h, 065h, 078h, 063h, 065h, 065h, 064h, 020h, 06bh, 04dh, 061h, 078h, 050h ; 0x1be0
        DB 069h, 065h, 063h, 065h, 052h, 065h, 063h, 074h, 073h, 02eh, 000h, 045h, 072h, 072h, 06fh, 072h ; 0x1bf0
        DB 020h, 069h, 06eh, 020h, 04dh, 04fh, 056h, 049h, 053h, 074h, 061h, 072h, 074h, 03ah, 020h, 046h ; 0x1c00
        DB 069h, 072h, 073h, 074h, 020h, 062h, 061h, 06eh, 064h, 020h, 069h, 073h, 020h, 06eh, 06fh, 074h ; 0x1c10
        DB 020h, 048h, 045h, 041h, 044h, 065h, 072h, 02eh, 000h, 045h, 072h, 072h, 06fh, 072h, 020h, 069h ; 0x1c20
        DB 06eh, 020h, 04dh, 04fh, 056h, 049h, 053h, 074h, 061h, 072h, 074h, 03ah, 020h, 043h, 06fh, 075h ; 0x1c30
        DB 06ch, 064h, 06eh, 027h, 074h, 020h, 061h, 06ch, 06ch, 06fh, 063h, 061h, 074h, 065h, 020h, 04dh ; 0x1c40
        DB 04fh, 056h, 049h, 048h, 064h, 072h, 02eh, 000h, 045h, 072h, 072h, 06fh, 072h, 020h, 069h, 06eh ; 0x1c50
        DB 020h, 04dh, 04fh, 056h, 049h, 053h, 074h, 061h, 072h, 074h, 03ah, 020h, 043h, 06fh, 075h, 06ch ; 0x1c60
        DB 064h, 06eh, 027h, 074h, 020h, 067h, 065h, 074h, 020h, 06dh, 06fh, 076h, 069h, 020h, 072h, 065h ; 0x1c70
        DB 073h, 06fh, 075h, 072h, 063h, 065h, 02eh, 000h, 045h, 072h, 072h, 06fh, 072h, 020h, 069h, 06eh ; 0x1c80
        DB 020h, 027h, 04dh, 04fh, 056h, 049h, 027h, 020h, 066h, 069h, 06ch, 065h, 03ah, 020h, 055h, 06eh ; 0x1c90
        DB 06bh, 06eh, 06fh, 077h, 06eh, 020h, 062h, 061h, 06eh, 064h, 020h, 074h, 079h, 070h, 065h, 02eh ; 0x1ca0
        DB 000h, 067h, 06fh, 074h, 020h, 061h, 06eh, 06fh, 074h, 068h, 065h, 072h, 020h, 048h, 045h, 041h ; 0x1cb0
        DB 044h, 065h, 072h, 000h, 06eh, 06fh, 020h, 074h, 068h, 065h, 04dh, 04fh, 056h, 049h, 048h, 064h ; 0x1cc0
        DB 072h, 020h, 070h, 074h, 072h, 000h, 04dh, 04fh, 056h, 049h, 020h, 076h, 065h, 072h, 073h, 069h ; 0x1cd0
        DB 06fh, 06eh, 020h, 06dh, 069h, 073h, 06dh, 061h, 074h, 063h, 068h, 000h, 04dh, 04fh, 056h, 049h ; 0x1ce0
        DB 020h, 072h, 065h, 076h, 020h, 06dh, 069h, 073h, 06dh, 061h, 074h, 063h, 068h, 000h, 067h, 06fh ; 0x1cf0
        DB 074h, 020h, 057h, 041h, 056h, 045h, 020h, 062h, 061h, 06eh, 064h, 020h, 062h, 065h, 066h, 06fh ; 0x1d00
        DB 072h, 065h, 020h, 048h, 045h, 041h, 044h, 065h, 072h, 000h, 067h, 06fh, 074h, 020h, 042h, 04dh ; 0x1d10
        DB 041h, 050h, 020h, 062h, 061h, 06eh, 064h, 020h, 062h, 065h, 066h, 06fh, 072h, 065h, 020h, 048h ; 0x1d20
        DB 045h, 041h, 044h, 065h, 072h, 000h, 067h, 06fh, 074h, 020h, 04bh, 045h, 059h, 046h, 020h, 062h ; 0x1d30
        DB 061h, 06eh, 064h, 020h, 062h, 065h, 066h, 06fh, 072h, 065h, 020h, 048h, 045h, 041h, 044h, 065h ; 0x1d40
        DB 072h, 000h, 000h, 000h, 03ah, 000h, 041h, 072h, 069h, 061h, 06ch, 000h, 043h, 04fh, 04dh, 042h ; 0x1d50
        DB 04fh, 042h, 04fh, 058h, 000h, 000h, 0ffh, 0ffh, 070h, 072h, 065h, 066h, 073h, 02eh, 069h, 06eh ; 0x1d60
        DB 069h, 000h, 055h, 06eh, 061h, 062h, 06ch, 065h, 020h, 074h, 06fh, 020h, 063h, 072h, 065h, 061h ; 0x1d70
        DB 074h, 065h, 020h, 06fh, 072h, 020h, 06fh, 070h, 065h, 06eh, 020h, 070h, 072h, 065h, 066h, 020h ; 0x1d80
        DB 066h, 069h, 06ch, 065h, 000h, 047h, 065h, 074h, 050h, 072h, 065h, 066h, 049h, 064h, 000h, 063h ; 0x1d90
        DB 06fh, 06eh, 066h, 069h, 067h, 075h, 072h, 061h, 074h, 069h, 06fh, 06eh, 000h, 063h, 06fh, 06eh ; 0x1da0
        DB 066h, 069h, 067h, 075h, 072h, 061h, 074h, 069h, 06fh, 06eh, 000h, 063h, 06fh, 06eh, 066h, 069h ; 0x1db0
        DB 067h, 075h, 072h, 061h, 074h, 069h, 06fh, 06eh, 000h, 02ch, 000h, 000h, 053h, 06fh, 072h, 072h ; 0x1dc0
        DB 079h, 02ch, 020h, 061h, 020h, 066h, 069h, 06ch, 065h, 020h, 06eh, 065h, 065h, 064h, 065h, 064h ; 0x1dd0
        DB 020h, 066h, 06fh, 072h, 020h, 074h, 068h, 065h, 020h, 06fh, 070h, 065h, 06eh, 069h, 06eh, 067h ; 0x1de0
        DB 020h, 061h, 063h, 074h, 069h, 076h, 069h, 074h, 079h, 020h, 069h, 073h, 020h, 06dh, 069h, 073h ; 0x1df0
        DB 073h, 069h, 06eh, 067h, 02ch, 020h, 06fh, 072h, 020h, 074h, 068h, 065h, 020h, 022h, 04dh, 061h ; 0x1e00
        DB 069h, 06eh, 020h, 041h, 063h, 074h, 069h, 076h, 069h, 074h, 079h, 022h, 020h, 065h, 06eh, 074h ; 0x1e10
        DB 072h, 079h, 020h, 069h, 06eh, 020h, 074h, 068h, 065h, 020h, 022h, 070h, 072h, 065h, 066h, 073h ; 0x1e20
        DB 02eh, 069h, 06eh, 069h, 022h, 020h, 066h, 069h, 06ch, 065h, 020h, 069h, 073h, 020h, 06dh, 069h ; 0x1e30
        DB 073h, 073h, 069h, 06eh, 067h, 020h, 06fh, 072h, 020h, 069h, 06eh, 063h, 06fh, 072h, 072h, 065h ; 0x1e40
        DB 063h, 074h, 02eh, 020h, 020h, 050h, 06ch, 065h, 061h, 073h, 065h, 020h, 06dh, 061h, 06bh, 065h ; 0x1e50
        DB 020h, 073h, 075h, 072h, 065h, 020h, 074h, 068h, 065h, 020h, 043h, 044h, 020h, 069h, 073h, 020h ; 0x1e60
        DB 069h, 06eh, 020h, 074h, 068h, 065h, 020h, 043h, 044h, 02dh, 052h, 04fh, 04dh, 020h, 064h, 072h ; 0x1e70
        DB 069h, 076h, 065h, 02ch, 020h, 06fh, 072h, 020h, 063h, 06fh, 072h, 072h, 065h, 063h, 074h, 020h ; 0x1e80
        DB 074h, 068h, 065h, 020h, 022h, 070h, 072h, 065h, 066h, 073h, 02eh, 069h, 06eh, 069h, 022h, 020h ; 0x1e90
        DB 066h, 069h, 06ch, 065h, 020h, 069h, 066h, 020h, 06eh, 065h, 063h, 065h, 073h, 073h, 061h, 072h ; 0x1ea0
        DB 079h, 02eh, 000h, 000h, 001h, 000h, 041h, 06ch, 06ch, 06fh, 063h, 061h, 074h, 065h, 043h, 061h ; 0x1eb0
        DB 063h, 068h, 065h, 044h, 061h, 074h, 061h, 020h, 073h, 075h, 066h, 066h, 069h, 063h, 069h, 065h ; 0x1ec0
        DB 06eh, 074h, 020h, 063h, 061h, 063h, 068h, 065h, 020h, 061h, 076h, 061h, 069h, 06ch, 062h, 06ch ; 0x1ed0
        DB 065h, 020h, 062h, 075h, 074h, 020h, 06eh, 06fh, 020h, 073h, 06ch, 06fh, 074h, 020h, 02dh, 02dh ; 0x1ee0
        DB 020h, 069h, 06eh, 063h, 072h, 065h, 061h, 073h, 065h, 020h, 04dh, 041h, 058h, 043h, 041h, 043h ; 0x1ef0
        DB 048h, 045h, 049h, 054h, 045h, 04dh, 053h, 000h ; 0x1f00
_DATA   ENDS
DGROUP  GROUP _DATA
        END
