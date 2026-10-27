; DGH0702.ASM - skel43 ord-43 (DGROUP) block 11 zone, [0x0702,0x07ca) = 200 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; HH-ONLY Theatrix DDE/WWW block (EDGES: the 1,810-B HH-only cluster; no UNLOCK counterpart).
; exact-offset provider publics published here (the MAIN16 seg-57 law: the public lands AT the target offset):
;   @Op43_0702$qnv @Op43_070e$qnv
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        PUBLIC  @Op43_0702$qnv
        PUBLIC  @Op43_070e$qnv
_DATA   SEGMENT WORD PUBLIC 'DATA'
@Op43_0702$qnv:                                        ; 0x0702 provider
        DB 057h, 057h, 057h, 05fh, 04fh, 070h, 065h, 06eh, 055h, 052h, 04ch, 000h ; 0x0702
@Op43_070e$qnv:                                        ; 0x070e provider
        DB 057h, 057h                                  ; 0x070e
        DB 057h, 05fh, 041h, 063h, 074h, 069h, 076h, 061h, 074h, 065h, 000h, 044h, 044h, 045h, 020h, 000h ; 0x0710
        DB 041h, 044h, 056h, 049h, 053h, 045h, 020h, 000h, 055h, 04eh, 041h, 044h, 056h, 049h, 053h, 045h ; 0x0720
        DB 020h, 000h, 050h, 04fh, 04bh, 045h, 020h, 000h, 052h, 045h, 051h, 055h, 045h, 053h, 054h, 020h ; 0x0730
        DB 000h, 045h, 058h, 045h, 043h, 055h, 054h, 045h, 020h, 000h, 020h, 000h, 054h, 068h, 065h, 061h ; 0x0740
        DB 074h, 072h, 069h, 078h, 044h, 044h, 045h, 057h, 06eh, 064h, 043h, 06ch, 061h, 073h, 073h, 000h ; 0x0750
        DB 054h, 068h, 065h, 061h, 074h, 072h, 069h, 078h, 044h, 044h, 045h, 000h, 000h, 000h, 000h, 000h ; 0x0760
        DB 000h, 000h, 055h, 06eh, 061h, 062h, 06ch, 065h, 020h, 074h, 06fh, 020h, 061h, 06ch, 06ch, 06fh ; 0x0770
        DB 063h, 061h, 074h, 065h, 020h, 06dh, 065h, 06dh, 06fh, 072h, 079h, 020h, 066h, 06fh, 072h, 020h ; 0x0780
        DB 069h, 06eh, 074h, 065h, 072h, 06eh, 065h, 074h, 020h, 062h, 072h, 06fh, 077h, 073h, 065h, 072h ; 0x0790
        DB 02eh, 000h, 000h, 000h, 026h, 04fh, 06eh, 06ch, 069h, 06eh, 065h, 000h, 026h, 054h, 068h, 065h ; 0x07a0
        DB 061h, 074h, 072h, 069h, 078h, 020h, 06fh, 06eh, 020h, 074h, 068h, 065h, 020h, 057h, 057h, 057h ; 0x07b0
        DB 000h, 026h, 053h, 065h, 074h, 075h, 070h, 02eh, 02eh, 02eh ; 0x07c0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
