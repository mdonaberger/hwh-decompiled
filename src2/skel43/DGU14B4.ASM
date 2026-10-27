; DGU14B4.ASM - skel43 ord-43 (DGROUP) block 24 zone, [0x14b4,0x17f4) = 832 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -1812 vs the HH16 layout (measured sync; byte-verified shared).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 067h, 04eh, 075h, 06dh, 043h, 06fh, 06dh, 070h, 06fh, 073h, 069h, 074h ; 0x14b4
        DB 065h, 046h, 072h, 061h, 06dh, 065h, 020h, 061h, 062h, 06fh, 075h, 074h, 020h, 074h, 06fh, 020h ; 0x14c0
        DB 065h, 078h, 063h, 065h, 065h, 064h, 020h, 06bh, 04dh, 061h, 078h, 050h, 069h, 065h, 063h, 065h ; 0x14d0
        DB 052h, 065h, 063h, 074h, 073h, 02eh, 000h, 045h, 072h, 072h, 06fh, 072h, 020h, 069h, 06eh, 020h ; 0x14e0
        DB 04dh, 04fh, 056h, 049h, 053h, 074h, 061h, 072h, 074h, 03ah, 020h, 046h, 069h, 072h, 073h, 074h ; 0x14f0
        DB 020h, 062h, 061h, 06eh, 064h, 020h, 069h, 073h, 020h, 06eh, 06fh, 074h, 020h, 048h, 045h, 041h ; 0x1500
        DB 044h, 065h, 072h, 02eh, 000h, 045h, 072h, 072h, 06fh, 072h, 020h, 069h, 06eh, 020h, 04dh, 04fh ; 0x1510
        DB 056h, 049h, 053h, 074h, 061h, 072h, 074h, 03ah, 020h, 043h, 06fh, 075h, 06ch, 064h, 06eh, 027h ; 0x1520
        DB 074h, 020h, 061h, 06ch, 06ch, 06fh, 063h, 061h, 074h, 065h, 020h, 04dh, 04fh, 056h, 049h, 048h ; 0x1530
        DB 064h, 072h, 02eh, 000h, 045h, 072h, 072h, 06fh, 072h, 020h, 069h, 06eh, 020h, 04dh, 04fh, 056h ; 0x1540
        DB 049h, 053h, 074h, 061h, 072h, 074h, 03ah, 020h, 043h, 06fh, 075h, 06ch, 064h, 06eh, 027h, 074h ; 0x1550
        DB 020h, 067h, 065h, 074h, 020h, 06dh, 06fh, 076h, 069h, 020h, 072h, 065h, 073h, 06fh, 075h, 072h ; 0x1560
        DB 063h, 065h, 02eh, 000h, 045h, 072h, 072h, 06fh, 072h, 020h, 069h, 06eh, 020h, 027h, 04dh, 04fh ; 0x1570
        DB 056h, 049h, 027h, 020h, 066h, 069h, 06ch, 065h, 03ah, 020h, 055h, 06eh, 06bh, 06eh, 06fh, 077h ; 0x1580
        DB 06eh, 020h, 062h, 061h, 06eh, 064h, 020h, 074h, 079h, 070h, 065h, 02eh, 000h, 067h, 06fh, 074h ; 0x1590
        DB 020h, 061h, 06eh, 06fh, 074h, 068h, 065h, 072h, 020h, 048h, 045h, 041h, 044h, 065h, 072h, 000h ; 0x15a0
        DB 06eh, 06fh, 020h, 074h, 068h, 065h, 04dh, 04fh, 056h, 049h, 048h, 064h, 072h, 020h, 070h, 074h ; 0x15b0
        DB 072h, 000h, 04dh, 04fh, 056h, 049h, 020h, 076h, 065h, 072h, 073h, 069h, 06fh, 06eh, 020h, 06dh ; 0x15c0
        DB 069h, 073h, 06dh, 061h, 074h, 063h, 068h, 000h, 04dh, 04fh, 056h, 049h, 020h, 072h, 065h, 076h ; 0x15d0
        DB 020h, 06dh, 069h, 073h, 06dh, 061h, 074h, 063h, 068h, 000h, 067h, 06fh, 074h, 020h, 057h, 041h ; 0x15e0
        DB 056h, 045h, 020h, 062h, 061h, 06eh, 064h, 020h, 062h, 065h, 066h, 06fh, 072h, 065h, 020h, 048h ; 0x15f0
        DB 045h, 041h, 044h, 065h, 072h, 000h, 067h, 06fh, 074h, 020h, 042h, 04dh, 041h, 050h, 020h, 062h ; 0x1600
        DB 061h, 06eh, 064h, 020h, 062h, 065h, 066h, 06fh, 072h, 065h, 020h, 048h, 045h, 041h, 044h, 065h ; 0x1610
        DB 072h, 000h, 067h, 06fh, 074h, 020h, 04bh, 045h, 059h, 046h, 020h, 062h, 061h, 06eh, 064h, 020h ; 0x1620
        DB 062h, 065h, 066h, 06fh, 072h, 065h, 020h, 048h, 045h, 041h, 044h, 065h, 072h, 000h, 000h, 000h ; 0x1630
        DB 03ah, 000h, 041h, 072h, 069h, 061h, 06ch, 000h, 043h, 04fh, 04dh, 042h, 04fh, 042h, 04fh, 058h ; 0x1640
        DB 000h, 000h, 0ffh, 0ffh, 070h, 072h, 065h, 066h, 073h, 02eh, 069h, 06eh, 069h, 000h, 055h, 06eh ; 0x1650
        DB 061h, 062h, 06ch, 065h, 020h, 074h, 06fh, 020h, 063h, 072h, 065h, 061h, 074h, 065h, 020h, 06fh ; 0x1660
        DB 072h, 020h, 06fh, 070h, 065h, 06eh, 020h, 070h, 072h, 065h, 066h, 020h, 066h, 069h, 06ch, 065h ; 0x1670
        DB 000h, 047h, 065h, 074h, 050h, 072h, 065h, 066h, 049h, 064h, 000h, 063h, 06fh, 06eh, 066h, 069h ; 0x1680
        DB 067h, 075h, 072h, 061h, 074h, 069h, 06fh, 06eh, 000h, 063h, 06fh, 06eh, 066h, 069h, 067h, 075h ; 0x1690
        DB 072h, 061h, 074h, 069h, 06fh, 06eh, 000h, 063h, 06fh, 06eh, 066h, 069h, 067h, 075h, 072h, 061h ; 0x16a0
        DB 074h, 069h, 06fh, 06eh, 000h, 02ch, 000h, 000h, 053h, 06fh, 072h, 072h, 079h, 02ch, 020h, 061h ; 0x16b0
        DB 020h, 066h, 069h, 06ch, 065h, 020h, 06eh, 065h, 065h, 064h, 065h, 064h, 020h, 066h, 06fh, 072h ; 0x16c0
        DB 020h, 074h, 068h, 065h, 020h, 06fh, 070h, 065h, 06eh, 069h, 06eh, 067h, 020h, 061h, 063h, 074h ; 0x16d0
        DB 069h, 076h, 069h, 074h, 079h, 020h, 069h, 073h, 020h, 06dh, 069h, 073h, 073h, 069h, 06eh, 067h ; 0x16e0
        DB 02ch, 020h, 06fh, 072h, 020h, 074h, 068h, 065h, 020h, 022h, 04dh, 061h, 069h, 06eh, 020h, 041h ; 0x16f0
        DB 063h, 074h, 069h, 076h, 069h, 074h, 079h, 022h, 020h, 065h, 06eh, 074h, 072h, 079h, 020h, 069h ; 0x1700
        DB 06eh, 020h, 074h, 068h, 065h, 020h, 022h, 070h, 072h, 065h, 066h, 073h, 02eh, 069h, 06eh, 069h ; 0x1710
        DB 022h, 020h, 066h, 069h, 06ch, 065h, 020h, 069h, 073h, 020h, 06dh, 069h, 073h, 073h, 069h, 06eh ; 0x1720
        DB 067h, 020h, 06fh, 072h, 020h, 069h, 06eh, 063h, 06fh, 072h, 072h, 065h, 063h, 074h, 02eh, 020h ; 0x1730
        DB 020h, 050h, 06ch, 065h, 061h, 073h, 065h, 020h, 06dh, 061h, 06bh, 065h, 020h, 073h, 075h, 072h ; 0x1740
        DB 065h, 020h, 074h, 068h, 065h, 020h, 043h, 044h, 020h, 069h, 073h, 020h, 069h, 06eh, 020h, 074h ; 0x1750
        DB 068h, 065h, 020h, 043h, 044h, 02dh, 052h, 04fh, 04dh, 020h, 064h, 072h, 069h, 076h, 065h, 02ch ; 0x1760
        DB 020h, 06fh, 072h, 020h, 063h, 06fh, 072h, 072h, 065h, 063h, 074h, 020h, 074h, 068h, 065h, 020h ; 0x1770
        DB 022h, 070h, 072h, 065h, 066h, 073h, 02eh, 069h, 06eh, 069h, 022h, 020h, 066h, 069h, 06ch, 065h ; 0x1780
        DB 020h, 069h, 066h, 020h, 06eh, 065h, 063h, 065h, 073h, 073h, 061h, 072h, 079h, 02eh, 000h, 000h ; 0x1790
        DB 001h, 000h, 041h, 06ch, 06ch, 06fh, 063h, 061h, 074h, 065h, 043h, 061h, 063h, 068h, 065h, 044h ; 0x17a0
        DB 061h, 074h, 061h, 020h, 073h, 075h, 066h, 066h, 069h, 063h, 069h, 065h, 06eh, 074h, 020h, 063h ; 0x17b0
        DB 061h, 063h, 068h, 065h, 020h, 061h, 076h, 061h, 069h, 06ch, 062h, 06ch, 065h, 020h, 062h, 075h ; 0x17c0
        DB 074h, 020h, 06eh, 06fh, 020h, 073h, 06ch, 06fh, 074h, 020h, 02dh, 02dh, 020h, 069h, 06eh, 063h ; 0x17d0
        DB 072h, 065h, 061h, 073h, 065h, 020h, 04dh, 041h, 058h, 043h, 041h, 043h, 048h, 045h, 049h, 054h ; 0x17e0
        DB 045h, 04dh, 053h, 000h                      ; 0x17f0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
