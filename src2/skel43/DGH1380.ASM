; DGH1380.ASM - skel43 ord-43 (DGROUP) block 19b zone, [0x1380,0x15ab) = 555 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; exact-offset provider publics published here (the MAIN16 seg-57 law: the public lands AT the target offset):
;   @Op43_1384$qnv
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        PUBLIC  @Op43_1384$qnv
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 06ch, 06ch, 000h, 000h                      ; 0x1380
@Op43_1384$qnv:                                        ; 0x1384 provider
        DB 031h, 036h, 000h, 02eh, 077h, 06dh, 06fh, 000h, 041h, 06ch, 074h, 065h ; 0x1384
        DB 072h, 06eh, 061h, 074h, 065h, 020h, 044h, 069h, 072h, 065h, 063h, 074h, 06fh, 072h, 079h, 000h ; 0x1390
        DB 047h, 065h, 074h, 050h, 06fh, 070h, 075h, 070h, 049h, 064h, 020h, 072h, 065h, 074h, 075h, 072h ; 0x13a0
        DB 06eh, 065h, 064h, 020h, 069h, 06eh, 076h, 061h, 06ch, 069h, 064h, 020h, 069h, 064h, 000h, 044h ; 0x13b0
        DB 069h, 073h, 070h, 06fh, 073h, 065h, 047h, 061h, 06dh, 065h, 050h, 06fh, 070h, 075h, 070h, 000h ; 0x13c0
        DB 000h, 000h, 000h, 000h, 000h, 000h, 047h, 042h, 075h, 074h, 074h, 06fh, 06eh, 04fh, 070h, 046h ; 0x13d0
        DB 06fh, 072h, 053h, 074h, 061h, 074h, 065h, 020h, 073h, 061h, 076h, 069h, 06eh, 067h, 020h, 062h ; 0x13e0
        DB 069h, 074h, 073h, 020h, 061h, 06eh, 064h, 020h, 06fh, 072h, 070h, 068h, 061h, 06eh, 069h, 06eh ; 0x13f0
        DB 067h, 020h, 065h, 078h, 069h, 073h, 074h, 069h, 06eh, 067h, 020h, 073h, 061h, 076h, 065h, 064h ; 0x1400
        DB 020h, 062h, 069h, 074h, 073h, 000h, 04dh, 065h, 06dh, 06fh, 072h, 079h, 020h, 065h, 072h, 072h ; 0x1410
        DB 06fh, 072h, 021h, 000h, 04ch, 06fh, 061h, 064h, 047h, 061h, 06dh, 065h, 042h, 075h, 074h, 074h ; 0x1420
        DB 06fh, 06eh, 049h, 06dh, 061h, 067h, 065h, 02eh, 031h, 000h, 042h, 045h, 047h, 049h, 04eh, 020h ; 0x1430
        DB 04eh, 045h, 057h, 000h, 045h, 04eh, 044h, 020h, 020h, 020h, 04eh, 045h, 057h, 000h, 042h, 045h ; 0x1440
        DB 047h, 049h, 04eh, 020h, 044h, 049h, 053h, 050h, 04fh, 053h, 045h, 000h, 045h, 04eh, 044h, 020h ; 0x1450
        DB 020h, 020h, 044h, 049h, 053h, 050h, 04fh, 053h, 045h, 000h, 042h, 045h, 047h, 049h, 04eh, 020h ; 0x1460
        DB 053h, 048h, 04fh, 057h, 000h, 042h, 045h, 047h, 049h, 04eh, 020h, 048h, 049h, 044h, 045h, 000h ; 0x1470
        DB 045h, 04eh, 044h, 020h, 020h, 020h, 053h, 048h, 04fh, 057h, 000h, 045h, 04eh, 044h, 020h, 020h ; 0x1480
        DB 020h, 048h, 049h, 044h, 045h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1490
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x14a0
        DB 041h, 064h, 06ah, 075h, 073h, 074h, 043h, 06fh, 06ch, 06fh, 072h, 054h, 061h, 062h, 06ch, 065h ; 0x14b0
        DB 020h, 069h, 06eh, 064h, 069h, 063h, 061h, 074h, 065h, 073h, 020h, 063h, 074h, 062h, 06ch, 020h ; 0x14c0
        DB 061h, 06ch, 072h, 065h, 061h, 064h, 079h, 020h, 061h, 064h, 06ah, 075h, 073h, 074h, 065h, 064h ; 0x14d0
        DB 000h, 043h, 06fh, 06eh, 066h, 069h, 067h, 075h, 072h, 065h, 047h, 050h, 06fh, 072h, 074h, 04dh ; 0x14e0
        DB 06fh, 064h, 075h, 06ch, 065h, 000h, 04dh, 06fh, 06eh, 061h, 063h, 06fh, 000h, 047h, 065h, 06eh ; 0x14f0
        DB 065h, 076h, 061h, 000h, 043h, 068h, 069h, 063h, 061h, 067h, 06fh, 000h, 048h, 065h, 06ch, 076h ; 0x1500
        DB 065h, 074h, 069h, 063h, 061h, 000h, 04eh, 065h, 077h, 020h, 059h, 06fh, 072h, 06bh, 000h, 054h ; 0x1510
        DB 069h, 06dh, 065h, 073h, 000h, 000h, 04dh, 053h, 020h, 053h, 061h, 06eh, 073h, 020h, 053h, 065h ; 0x1520
        DB 072h, 069h, 066h, 000h, 043h, 06fh, 075h, 072h, 069h, 065h, 072h, 020h, 04eh, 065h, 077h, 000h ; 0x1530
        DB 041h, 072h, 069h, 061h, 06ch, 000h, 04dh, 053h, 020h, 053h, 065h, 072h, 069h, 066h, 000h, 000h ; 0x1540
        DB 000h, 090h, 042h, 000h, 001h, 000h, 001h, 04dh, 065h, 06eh, 075h, 042h, 061h, 072h, 000h, 000h ; 0x1550
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1560
        DB 000h, 000h, 065h, 06eh, 067h, 069h, 06eh, 065h, 02eh, 072h, 066h, 000h, 065h, 06eh, 067h, 069h ; 0x1570
        DB 06eh, 065h, 02eh, 072h, 066h, 000h, 055h, 073h, 065h, 052h, 065h, 073h, 046h, 069h, 06ch, 065h ; 0x1580
        DB 020h, 065h, 06dh, 075h, 06ch, 061h, 074h, 069h, 06fh, 06eh, 020h, 070h, 061h, 073h, 073h, 065h ; 0x1590
        DB 064h, 020h, 072h, 065h, 066h, 04eh, 075h, 06dh, 020h, 02dh, 031h ; 0x15a0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
