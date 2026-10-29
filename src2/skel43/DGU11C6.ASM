; DGU11C6.ASM - skel43 ord-43 (DGROUP) block 21 zone, [0x11c6,0x1481) = 699 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -1804 vs the HH16 layout (measured sync; byte-verified shared).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
; FALSIFIER (026 sec7 candidate; 031 boot-5): segdef WORD->BYTE at this seam's
;   cell (paired flip with DGH18D2, twin seam). Payload DBs untouched; the OBJ
;   change is SEGDEF attr 0x48->0x28 only (A=2 WORD -> A=1 BYTE, repo TASM law).
_DATA   SEGMENT BYTE PUBLIC 'DATA'
        DB 074h, 068h, 078h, 000h, 02eh, 072h, 066h, 000h, 000h, 000h ; 0x11c6
        DB 067h, 06ch, 06fh, 062h, 061h, 06ch, 020h, 061h, 06ch, 072h, 065h, 061h, 064h, 079h, 020h, 061h ; 0x11d0
        DB 06ch, 06ch, 06fh, 063h, 061h, 074h, 065h, 064h, 000h, 04eh, 065h, 077h, 047h, 06ch, 06fh, 062h ; 0x11e0
        DB 061h, 06ch, 000h, 067h, 06ch, 06fh, 062h, 061h, 06ch, 020h, 069h, 06eh, 064h, 065h, 078h, 020h ; 0x11f0
        DB 06fh, 075h, 074h, 020h, 06fh, 066h, 020h, 072h, 061h, 06eh, 067h, 065h, 000h, 04eh, 065h, 077h ; 0x1200
        DB 047h, 06ch, 06fh, 062h, 061h, 06ch, 000h, 000h, 0c7h, 000h, 000h, 000h, 000h, 00dh, 053h, 079h ; 0x1210
        DB 073h, 074h, 065h, 06dh, 020h, 045h, 072h, 072h, 06fh, 072h, 020h, 000h, 000h, 000h, 000h, 000h ; 0x1220
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1230
        DB 001h, 001h, 0ffh, 0ffh, 0ffh, 0ffh, 0ffh, 0ffh, 04fh, 070h, 065h, 06eh, 041h, 063h, 074h, 069h ; 0x1240
        DB 076h, 069h, 074h, 079h, 052h, 065h, 073h, 046h, 069h, 06ch, 065h, 03ah, 020h, 04fh, 070h, 065h ; 0x1250
        DB 06eh, 052h, 065h, 073h, 046h, 069h, 06ch, 065h, 055h, 073h, 069h, 06eh, 067h, 050h, 061h, 074h ; 0x1260
        DB 068h, 020h, 066h, 061h, 069h, 06ch, 065h, 064h, 03ah, 000h, 050h, 06ch, 061h, 079h, 020h, 066h ; 0x1270
        DB 075h, 06eh, 063h, 074h, 069h, 06fh, 06eh, 020h, 072h, 065h, 074h, 075h, 072h, 06eh, 065h, 064h ; 0x1280
        DB 020h, 06bh, 053h, 074h, 061h, 074h, 075h, 073h, 045h, 072h, 072h, 06fh, 072h, 020h, 02dh, 02dh ; 0x1290
        DB 020h, 073h, 075h, 062h, 073h, 074h, 069h, 074h, 075h, 074h, 069h, 06eh, 067h, 020h, 06bh, 053h ; 0x12a0
        DB 074h, 061h, 074h, 075h, 073h, 04eh, 06fh, 045h, 072h, 072h, 06fh, 072h, 000h, 050h, 06ch, 061h ; 0x12b0
        DB 079h, 053h, 063h, 072h, 069h, 070h, 074h, 000h, 04ch, 06fh, 061h, 064h, 053h, 063h, 072h, 069h ; 0x12c0
        DB 070h, 074h, 03ah, 020h, 04ch, 06fh, 061h, 064h, 04ch, 069h, 062h, 072h, 061h, 072h, 079h, 055h ; 0x12d0
        DB 073h, 069h, 06eh, 067h, 050h, 061h, 074h, 068h, 020h, 066h, 061h, 069h, 06ch, 065h, 064h, 03ah ; 0x12e0
        DB 000h, 05fh, 053h, 043h, 052h, 049h, 050h, 054h, 04dh, 041h, 049h, 04eh, 000h, 047h, 065h, 074h ; 0x12f0
        DB 050h, 072h, 06fh, 063h, 041h, 064h, 064h, 072h, 065h, 073h, 073h, 020h, 066h, 061h, 069h, 06ch ; 0x1300
        DB 065h, 064h, 000h, 047h, 065h, 074h, 053h, 063h, 072h, 069h, 070h, 074h, 04dh, 061h, 069h, 06eh ; 0x1310
        DB 050h, 072h, 06fh, 063h, 000h, 061h, 074h, 074h, 065h, 06dh, 070h, 074h, 020h, 074h, 06fh, 020h ; 0x1320
        DB 075h, 073h, 065h, 020h, 073h, 063h, 072h, 069h, 070h, 074h, 020h, 022h, 025h, 073h, 022h, 020h ; 0x1330
        DB 068h, 061h, 076h, 069h, 06eh, 067h, 020h, 061h, 070h, 069h, 056h, 065h, 072h, 073h, 069h, 06fh ; 0x1340
        DB 06eh, 020h, 025h, 06ch, 064h, 020h, 077h, 069h, 074h, 068h, 020h, 065h, 06eh, 067h, 069h, 06eh ; 0x1350
        DB 065h, 020h, 061h, 070h, 069h, 056h, 065h, 072h, 073h, 069h, 06fh, 06eh, 020h, 025h, 06ch, 064h ; 0x1360
        DB 000h, 061h, 074h, 074h, 065h, 06dh, 070h, 074h, 020h, 074h, 06fh, 020h, 075h, 073h, 065h, 020h ; 0x1370
        DB 073h, 063h, 072h, 069h, 070h, 074h, 020h, 022h, 025h, 073h, 022h, 020h, 068h, 061h, 076h, 069h ; 0x1380
        DB 06eh, 067h, 020h, 065h, 06eh, 067h, 069h, 06eh, 065h, 041h, 070h, 069h, 053h, 069h, 07ah, 065h ; 0x1390
        DB 020h, 025h, 06ch, 064h, 020h, 077h, 069h, 074h, 068h, 020h, 065h, 06eh, 067h, 069h, 06eh, 065h ; 0x13a0
        DB 020h, 065h, 06eh, 067h, 069h, 06eh, 065h, 041h, 070h, 069h, 053h, 069h, 07ah, 065h, 020h, 025h ; 0x13b0
        DB 06ch, 064h, 000h, 061h, 074h, 074h, 065h, 06dh, 070h, 074h, 020h, 074h, 06fh, 020h, 075h, 073h ; 0x13c0
        DB 065h, 020h, 073h, 063h, 072h, 069h, 070h, 074h, 020h, 022h, 025h, 073h, 022h, 020h, 068h, 061h ; 0x13d0
        DB 076h, 069h, 06eh, 067h, 020h, 073h, 063h, 072h, 069h, 070h, 074h, 041h, 070h, 069h, 053h, 069h ; 0x13e0
        DB 07ah, 065h, 020h, 025h, 06ch, 064h, 020h, 077h, 069h, 074h, 068h, 020h, 065h, 06eh, 067h, 069h ; 0x13f0
        DB 06eh, 065h, 020h, 073h, 063h, 072h, 069h, 070h, 074h, 041h, 070h, 069h, 053h, 069h, 07ah, 065h ; 0x1400
        DB 020h, 025h, 06ch, 064h, 000h, 073h, 063h, 072h, 069h, 070h, 074h, 020h, 022h, 025h, 073h, 022h ; 0x1410
        DB 020h, 068h, 061h, 073h, 020h, 06eh, 06fh, 020h, 070h, 06ch, 061h, 079h, 020h, 066h, 075h, 06eh ; 0x1420
        DB 063h, 074h, 069h, 06fh, 06eh, 000h, 043h, 068h, 065h, 063h, 06bh, 053h, 063h, 072h, 069h, 070h ; 0x1430
        DB 074h, 041h, 070h, 069h, 000h, 061h, 06ch, 072h, 065h, 061h, 064h, 079h, 020h, 068h, 061h, 076h ; 0x1440
        DB 065h, 020h, 064h, 065h, 066h, 065h, 072h, 072h, 065h, 064h, 020h, 075h, 06eh, 06ch, 06fh, 061h ; 0x1450
        DB 064h, 020h, 069h, 06eh, 020h, 065h, 066h, 066h, 065h, 063h, 074h, 000h, 044h, 065h, 066h, 065h ; 0x1460
        DB 072h, 072h, 065h, 064h, 053h, 063h, 072h, 069h, 070h, 074h, 055h, 06eh, 06ch, 06fh, 061h, 064h ; 0x1470
        DB 000h                                        ; 0x1480
_DATA   ENDS
DGROUP  GROUP _DATA
        END
