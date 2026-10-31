; DGU0C70.ASM - skel43 ord-43 (DGROUP) block 19b zone, [0x0c70,0x0e9f) = 559 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -16914 vs the HH16 layout (measured sync; byte-verified shared).
; exact-offset provider publics published here (the MAIN16 seg-57 law: the public lands AT the target offset):
;   @Op43_0c78$qnv
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        PUBLIC  @Op43_0c78$qnv
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 066h, 000h, 02eh, 064h, 06ch, 06ch, 000h, 000h ; 0x0c70
@Op43_0c78$qnv:                                        ; 0x0c78 provider
        DB 031h, 036h, 000h, 02eh, 077h, 06dh, 06fh, 000h ; 0x0c78
        DB 041h, 06ch, 074h, 065h, 072h, 06eh, 061h, 074h, 065h, 020h, 044h, 069h, 072h, 065h, 063h, 074h ; 0x0c80
        DB 06fh, 072h, 079h, 000h, 047h, 065h, 074h, 050h, 06fh, 070h, 075h, 070h, 049h, 064h, 020h, 072h ; 0x0c90
        DB 065h, 074h, 075h, 072h, 06eh, 065h, 064h, 020h, 069h, 06eh, 076h, 061h, 06ch, 069h, 064h, 020h ; 0x0ca0
        DB 069h, 064h, 000h, 044h, 069h, 073h, 070h, 06fh, 073h, 065h, 047h, 061h, 06dh, 065h, 050h, 06fh ; 0x0cb0
        DB 070h, 075h, 070h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 047h, 042h, 075h, 074h, 074h, 06fh ; 0x0cc0
        DB 06eh, 04fh, 070h, 046h, 06fh, 072h, 053h, 074h, 061h, 074h, 065h, 020h, 073h, 061h, 076h, 069h ; 0x0cd0
        DB 06eh, 067h, 020h, 062h, 069h, 074h, 073h, 020h, 061h, 06eh, 064h, 020h, 06fh, 072h, 070h, 068h ; 0x0ce0
        DB 061h, 06eh, 069h, 06eh, 067h, 020h, 065h, 078h, 069h, 073h, 074h, 069h, 06eh, 067h, 020h, 073h ; 0x0cf0
        DB 061h, 076h, 065h, 064h, 020h, 062h, 069h, 074h, 073h, 000h, 04dh, 065h, 06dh, 06fh, 072h, 079h ; 0x0d00
        DB 020h, 065h, 072h, 072h, 06fh, 072h, 021h, 000h, 04ch, 06fh, 061h, 064h, 047h, 061h, 06dh, 065h ; 0x0d10
        DB 042h, 075h, 074h, 074h, 06fh, 06eh, 049h, 06dh, 061h, 067h, 065h, 02eh, 031h, 000h, 042h, 045h ; 0x0d20
        DB 047h, 049h, 04eh, 020h, 04eh, 045h, 057h, 000h, 045h, 04eh, 044h, 020h, 020h, 020h, 04eh, 045h ; 0x0d30
        DB 057h, 000h, 042h, 045h, 047h, 049h, 04eh, 020h, 044h, 049h, 053h, 050h, 04fh, 053h, 045h, 000h ; 0x0d40
        DB 045h, 04eh, 044h, 020h, 020h, 020h, 044h, 049h, 053h, 050h, 04fh, 053h, 045h, 000h, 042h, 045h ; 0x0d50
        DB 047h, 049h, 04eh, 020h, 053h, 048h, 04fh, 057h, 000h, 042h, 045h, 047h, 049h, 04eh, 020h, 048h ; 0x0d60
        DB 049h, 044h, 045h, 000h, 045h, 04eh, 044h, 020h, 020h, 020h, 053h, 048h, 04fh, 057h, 000h, 045h ; 0x0d70
        DB 04eh, 044h, 020h, 020h, 020h, 048h, 049h, 044h, 045h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0d80
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0d90
        DB 000h, 000h, 000h, 000h, 041h, 064h, 06ah, 075h, 073h, 074h, 043h, 06fh, 06ch, 06fh, 072h, 054h ; 0x0da0
        DB 061h, 062h, 06ch, 065h, 020h, 069h, 06eh, 064h, 069h, 063h, 061h, 074h, 065h, 073h, 020h, 063h ; 0x0db0
        DB 074h, 062h, 06ch, 020h, 061h, 06ch, 072h, 065h, 061h, 064h, 079h, 020h, 061h, 064h, 06ah, 075h ; 0x0dc0
        DB 073h, 074h, 065h, 064h, 000h, 043h, 06fh, 06eh, 066h, 069h, 067h, 075h, 072h, 065h, 047h, 050h ; 0x0dd0
        DB 06fh, 072h, 074h, 04dh, 06fh, 064h, 075h, 06ch, 065h, 000h, 04dh, 06fh, 06eh, 061h, 063h, 06fh ; 0x0de0
        DB 000h, 047h, 065h, 06eh, 065h, 076h, 061h, 000h, 043h, 068h, 069h, 063h, 061h, 067h, 06fh, 000h ; 0x0df0
        DB 048h, 065h, 06ch, 076h, 065h, 074h, 069h, 063h, 061h, 000h, 04eh, 065h, 077h, 020h, 059h, 06fh ; 0x0e00
        DB 072h, 06bh, 000h, 054h, 069h, 06dh, 065h, 073h, 000h, 000h, 04dh, 053h, 020h, 053h, 061h, 06eh ; 0x0e10
        DB 073h, 020h, 053h, 065h, 072h, 069h, 066h, 000h, 043h, 06fh, 075h, 072h, 069h, 065h, 072h, 020h ; 0x0e20
        DB 04eh, 065h, 077h, 000h, 041h, 072h, 069h, 061h, 06ch, 000h, 04dh, 053h, 020h, 053h, 065h, 072h ; 0x0e30
        DB 069h, 066h, 000h, 000h, 000h, 090h, 042h, 000h, 001h, 000h, 001h, 04dh, 065h, 06eh, 075h, 042h ; 0x0e40
        DB 061h, 072h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0e50
        DB 000h, 000h, 000h, 000h, 000h, 000h, 065h, 06eh, 067h, 069h, 06eh, 065h, 02eh, 072h, 066h, 000h ; 0x0e60
        DB 065h, 06eh, 067h, 069h, 06eh, 065h, 02eh, 072h, 066h, 000h, 055h, 073h, 065h, 052h, 065h, 073h ; 0x0e70
        DB 046h, 069h, 06ch, 065h, 020h, 065h, 06dh, 075h, 06ch, 061h, 074h, 069h, 06fh, 06eh, 020h, 070h ; 0x0e80
        DB 061h, 073h, 073h, 065h, 064h, 020h, 072h, 065h, 066h, 04eh, 075h, 06dh, 020h, 02dh, 031h ; 0x0e90
_DATA   ENDS
DGROUP  GROUP _DATA
        END
