; DGU2FD4.ASM - skel43 ord-43 (DGROUP) block 35b zone, [0x2fd4,0x33e7) = 1043 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -7854 vs the HH16 layout (measured sync; byte-verified shared).
; exact-offset provider publics published here (the MAIN16 seg-57 law: the public lands AT the target offset):
;   @Op43_2fd4$qnv
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        PUBLIC  @Op43_2fd4$qnv
_DATA   SEGMENT BYTE PUBLIC 'DATA'
@Op43_2fd4$qnv:                                        ; 0x2fd4 provider
        DB 07ch, 041h, 06ch, 06ch, 020h, 046h, 069h, 06ch, 065h, 073h, 020h, 028h ; 0x2fd4
        DB 02ah, 02eh, 02ah, 029h, 07ch, 02ah, 02eh, 02ah, 07ch, 000h, 03fh, 000h, 043h, 044h, 045h, 052h ; 0x2fe0
        DB 052h, 05fh, 044h, 049h, 041h, 04ch, 04fh, 047h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h ; 0x2ff0
        DB 043h, 044h, 045h, 052h, 052h, 05fh, 047h, 045h, 04eh, 045h, 052h, 041h, 04ch, 043h, 04fh, 044h ; 0x3000
        DB 045h, 053h, 000h, 043h, 044h, 045h, 052h, 052h, 05fh, 053h, 054h, 052h, 055h, 043h, 054h, 053h ; 0x3010
        DB 049h, 05ah, 045h, 000h, 043h, 044h, 045h, 052h, 052h, 05fh, 049h, 04eh, 049h, 054h, 049h, 041h ; 0x3020
        DB 04ch, 049h, 05ah, 041h, 054h, 049h, 04fh, 04eh, 000h, 043h, 044h, 045h, 052h, 052h, 05fh, 04eh ; 0x3030
        DB 04fh, 054h, 045h, 04dh, 050h, 04ch, 041h, 054h, 045h, 000h, 043h, 044h, 045h, 052h, 052h, 05fh ; 0x3040
        DB 04eh, 04fh, 048h, 049h, 04eh, 053h, 054h, 041h, 04eh, 043h, 045h, 000h, 043h, 044h, 045h, 052h ; 0x3050
        DB 052h, 05fh, 04ch, 04fh, 041h, 044h, 053h, 054h, 052h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h ; 0x3060
        DB 000h, 043h, 044h, 045h, 052h, 052h, 05fh, 046h, 049h, 04eh, 044h, 052h, 045h, 053h, 046h, 041h ; 0x3070
        DB 049h, 04ch, 055h, 052h, 045h, 000h, 043h, 044h, 045h, 052h, 052h, 05fh, 04ch, 04fh, 041h, 044h ; 0x3080
        DB 052h, 045h, 053h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h, 043h, 044h, 045h, 052h, 052h ; 0x3090
        DB 05fh, 04ch, 04fh, 043h, 04bh, 052h, 045h, 053h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h ; 0x30a0
        DB 043h, 044h, 045h, 052h, 052h, 05fh, 04dh, 045h, 04dh, 041h, 04ch, 04ch, 04fh, 043h, 046h, 041h ; 0x30b0
        DB 049h, 04ch, 055h, 052h, 045h, 000h, 043h, 044h, 045h, 052h, 052h, 05fh, 04dh, 045h, 04dh, 04ch ; 0x30c0
        DB 04fh, 043h, 04bh, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h, 043h, 044h, 045h, 052h, 052h ; 0x30d0
        DB 05fh, 04eh, 04fh, 048h, 04fh, 04fh, 04bh, 000h, 043h, 044h, 045h, 052h, 052h, 05fh, 052h, 045h ; 0x30e0
        DB 047h, 049h, 053h, 054h, 045h, 052h, 04dh, 053h, 047h, 046h, 041h, 049h, 04ch, 000h, 050h, 044h ; 0x30f0
        DB 045h, 052h, 052h, 05fh, 050h, 052h, 049h, 04eh, 054h, 045h, 052h, 043h, 04fh, 044h, 045h, 053h ; 0x3100
        DB 000h, 050h, 044h, 045h, 052h, 052h, 05fh, 053h, 045h, 054h, 055h, 050h, 046h, 041h, 049h, 04ch ; 0x3110
        DB 055h, 052h, 045h, 000h, 050h, 044h, 045h, 052h, 052h, 05fh, 050h, 041h, 052h, 053h, 045h, 046h ; 0x3120
        DB 041h, 049h, 04ch, 055h, 052h, 045h, 000h, 050h, 044h, 045h, 052h, 052h, 05fh, 052h, 045h, 054h ; 0x3130
        DB 044h, 045h, 046h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h, 050h, 044h, 045h, 052h, 052h ; 0x3140
        DB 05fh, 04ch, 04fh, 041h, 044h, 044h, 052h, 056h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h ; 0x3150
        DB 050h, 044h, 045h, 052h, 052h, 05fh, 047h, 045h, 054h, 044h, 045h, 056h, 04dh, 04fh, 044h, 045h ; 0x3160
        DB 046h, 041h, 049h, 04ch, 000h, 050h, 044h, 045h, 052h, 052h, 05fh, 049h, 04eh, 049h, 054h, 046h ; 0x3170
        DB 041h, 049h, 04ch, 055h, 052h, 045h, 000h, 050h, 044h, 045h, 052h, 052h, 05fh, 04eh, 04fh, 044h ; 0x3180
        DB 045h, 056h, 049h, 043h, 045h, 053h, 000h, 050h, 044h, 045h, 052h, 052h, 05fh, 04eh, 04fh, 044h ; 0x3190
        DB 045h, 046h, 041h, 055h, 04ch, 054h, 050h, 052h, 04eh, 000h, 050h, 044h, 045h, 052h, 052h, 05fh ; 0x31a0
        DB 044h, 04eh, 044h, 04dh, 04dh, 049h, 053h, 04dh, 041h, 054h, 043h, 048h, 000h, 050h, 044h, 045h ; 0x31b0
        DB 052h, 052h, 05fh, 043h, 052h, 045h, 041h, 054h, 045h, 049h, 043h, 046h, 041h, 049h, 04ch, 055h ; 0x31c0
        DB 052h, 045h, 000h, 050h, 044h, 045h, 052h, 052h, 05fh, 050h, 052h, 049h, 04eh, 054h, 045h, 052h ; 0x31d0
        DB 04eh, 04fh, 054h, 046h, 04fh, 055h, 04eh, 044h, 000h, 050h, 044h, 045h, 052h, 052h, 05fh, 044h ; 0x31e0
        DB 045h, 046h, 041h, 055h, 04ch, 054h, 044h, 049h, 046h, 046h, 045h, 052h, 045h, 04eh, 054h, 000h ; 0x31f0
        DB 043h, 046h, 045h, 052h, 052h, 05fh, 043h, 048h, 04fh, 04fh, 053h, 045h, 046h, 04fh, 04eh, 054h ; 0x3200
        DB 043h, 04fh, 044h, 045h, 053h, 000h, 043h, 046h, 045h, 052h, 052h, 05fh, 04eh, 04fh, 046h, 04fh ; 0x3210
        DB 04eh, 054h, 053h, 000h, 043h, 046h, 045h, 052h, 052h, 05fh, 04dh, 041h, 058h, 04ch, 045h, 053h ; 0x3220
        DB 053h, 054h, 048h, 041h, 04eh, 04dh, 049h, 04eh, 000h, 046h, 04eh, 045h, 052h, 052h, 05fh, 046h ; 0x3230
        DB 049h, 04ch, 045h, 04eh, 041h, 04dh, 045h, 043h, 04fh, 044h, 045h, 053h, 000h, 046h, 04eh, 045h ; 0x3240
        DB 052h, 052h, 05fh, 053h, 055h, 042h, 043h, 04ch, 041h, 053h, 053h, 046h, 041h, 049h, 04ch, 055h ; 0x3250
        DB 052h, 045h, 000h, 046h, 04eh, 045h, 052h, 052h, 05fh, 049h, 04eh, 056h, 041h, 04ch, 049h, 044h ; 0x3260
        DB 046h, 049h, 04ch, 045h, 04eh, 041h, 04dh, 045h, 000h, 046h, 04eh, 045h, 052h, 052h, 05fh, 042h ; 0x3270
        DB 055h, 046h, 046h, 045h, 052h, 054h, 04fh, 04fh, 053h, 04dh, 041h, 04ch, 04ch, 000h, 046h, 052h ; 0x3280
        DB 045h, 052h, 052h, 05fh, 046h, 049h, 04eh, 044h, 052h, 045h, 050h, 04ch, 041h, 043h, 045h, 043h ; 0x3290
        DB 04fh, 044h, 045h, 053h, 000h, 046h, 052h, 045h, 052h, 052h, 05fh, 042h, 055h, 046h, 046h, 045h ; 0x32a0
        DB 052h, 04ch, 045h, 04eh, 047h, 054h, 048h, 05ah, 045h, 052h, 04fh, 000h, 043h, 043h, 045h, 052h ; 0x32b0
        DB 052h, 05fh, 043h, 048h, 04fh, 04fh, 053h, 045h, 043h, 04fh, 04ch, 04fh, 052h, 043h, 04fh, 044h ; 0x32c0
        DB 045h, 053h, 000h, 043h, 06fh, 06dh, 06dh, 044h, 06ch, 067h, 045h, 078h, 074h, 065h, 06eh, 064h ; 0x32d0
        DB 065h, 064h, 045h, 072h, 072h, 06fh, 072h, 020h, 03dh, 020h, 025h, 06ch, 064h, 020h, 028h, 025h ; 0x32e0
        DB 073h, 029h, 000h, 000h, 000h, 054h, 068h, 065h, 020h, 066h, 069h, 06ch, 065h, 020h, 06eh, 061h ; 0x32f0
        DB 06dh, 065h, 020h, 079h, 06fh, 075h, 020h, 073h, 065h, 06ch, 065h, 063h, 074h, 065h, 064h, 020h ; 0x3300
        DB 069h, 073h, 020h, 074h, 06fh, 06fh, 020h, 06ch, 06fh, 06eh, 067h, 02eh, 020h, 050h, 06ch, 065h ; 0x3310
        DB 061h, 073h, 065h, 020h, 072h, 065h, 06eh, 061h, 06dh, 065h, 020h, 074h, 068h, 065h, 020h, 066h ; 0x3320
        DB 069h, 06ch, 065h, 020h, 06fh, 072h, 020h, 06dh, 06fh, 076h, 065h, 020h, 069h, 074h, 020h, 074h ; 0x3330
        DB 06fh, 020h, 061h, 020h, 073h, 068h, 06fh, 072h, 074h, 065h, 072h, 020h, 064h, 069h, 072h, 065h ; 0x3340
        DB 063h, 074h, 06fh, 072h, 079h, 020h, 070h, 061h, 074h, 068h, 02eh, 000h, 04fh, 070h, 065h, 06eh ; 0x3350
        DB 020h, 046h, 069h, 06ch, 065h, 000h, 047h, 065h, 074h, 04fh, 070h, 065h, 06eh, 046h, 069h, 06ch ; 0x3360
        DB 065h, 04eh, 061h, 06dh, 065h, 000h, 000h, 000h, 020h, 046h, 069h, 06ch, 065h, 073h, 000h, 02ah ; 0x3370
        DB 02eh, 000h, 054h, 068h, 065h, 020h, 066h, 069h, 06ch, 065h, 020h, 06eh, 061h, 06dh, 065h, 020h ; 0x3380
        DB 079h, 06fh, 075h, 020h, 065h, 06eh, 074h, 065h, 072h, 065h, 064h, 020h, 069h, 073h, 020h, 074h ; 0x3390
        DB 06fh, 06fh, 020h, 06ch, 06fh, 06eh, 067h, 02eh, 020h, 050h, 06ch, 065h, 061h, 073h, 065h, 020h ; 0x33a0
        DB 063h, 068h, 06fh, 06fh, 073h, 065h, 020h, 061h, 020h, 073h, 068h, 06fh, 072h, 074h, 065h, 072h ; 0x33b0
        DB 020h, 06eh, 061h, 06dh, 065h, 02eh, 000h, 053h, 061h, 076h, 065h, 020h, 046h, 069h, 06ch, 065h ; 0x33c0
        DB 020h, 041h, 073h, 02eh, 02eh, 02eh, 000h, 047h, 065h, 074h, 053h, 061h, 076h, 065h, 046h, 069h ; 0x33d0
        DB 06ch, 065h, 04eh, 061h, 06dh, 065h, 000h    ; 0x33e0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
