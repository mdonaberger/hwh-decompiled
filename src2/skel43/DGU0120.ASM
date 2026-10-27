; DGU0120.ASM - skel43 ord-43 (DGROUP) block 13 zone, [0x0120,0x045c) = 828 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -1810 vs the HH16 layout (measured sync; byte-verified shared).
; exact-offset provider publics published here (the MAIN16 seg-57 law: the public lands AT the target offset):
; @Op43_0120$qnv @Op43_0138$qnv @Op43_0152$qnv @Op43_0166$qnv @Op43_017c$qnv @Op43_0190$qnv @Op43_01a8$qnv
;   @Op43_01bc$qnv @Op43_01e3$qnv @Op43_01f8$qnv @Op43_0210$qnv @Op43_022c$qnv @Op43_0246$qnv @Op43_0275$qnv
;   @Op43_0293$qnv @Op43_02ae$qnv @Op43_02c8$qnv @Op43_02e1$qnv @Op43_02f9$qnv @Op43_030d$qnv @Op43_031d$qnv
;   @Op43_032c$qnv
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        PUBLIC  @Op43_0120$qnv
        PUBLIC  @Op43_0138$qnv
        PUBLIC  @Op43_0152$qnv
        PUBLIC  @Op43_0166$qnv
        PUBLIC  @Op43_017c$qnv
        PUBLIC  @Op43_0190$qnv
        PUBLIC  @Op43_01a8$qnv
        PUBLIC  @Op43_01bc$qnv
        PUBLIC  @Op43_01e3$qnv
        PUBLIC  @Op43_01f8$qnv
        PUBLIC  @Op43_0210$qnv
        PUBLIC  @Op43_022c$qnv
        PUBLIC  @Op43_0246$qnv
        PUBLIC  @Op43_0275$qnv
        PUBLIC  @Op43_0293$qnv
        PUBLIC  @Op43_02ae$qnv
        PUBLIC  @Op43_02c8$qnv
        PUBLIC  @Op43_02e1$qnv
        PUBLIC  @Op43_02f9$qnv
        PUBLIC  @Op43_030d$qnv
        PUBLIC  @Op43_031d$qnv
        PUBLIC  @Op43_032c$qnv
_DATA   SEGMENT WORD PUBLIC 'DATA'
@Op43_0120$qnv:                                        ; 0x0120 provider
        DB 04eh, 06fh, 074h, 020h, 061h, 020h, 057h, 069h, 06eh, 064h, 06fh, 077h, 073h, 020h, 044h, 049h ; 0x0120
        DB 042h, 020h, 066h, 069h, 06ch, 065h, 021h, 000h ; 0x0130
@Op43_0138$qnv:                                        ; 0x0138 provider
        DB 043h, 06fh, 075h, 06ch, 064h, 06eh, 027h, 074h ; 0x0138
        DB 020h, 061h, 06ch, 06ch, 06fh, 063h, 061h, 074h, 065h, 020h, 06dh, 065h, 06dh, 06fh, 072h, 079h ; 0x0140
        DB 021h, 000h                                  ; 0x0150
@Op43_0152$qnv:                                        ; 0x0152 provider
        DB 045h, 072h, 072h, 06fh, 072h, 020h, 072h, 065h, 061h, 064h, 069h, 06eh, 067h, 020h ; 0x0152
        DB 066h, 069h, 06ch, 065h, 021h, 000h          ; 0x0160
@Op43_0166$qnv:                                        ; 0x0166 provider
        DB 045h, 072h, 072h, 06fh, 072h, 020h, 06ch, 06fh, 063h, 06bh ; 0x0166
        DB 069h, 06eh, 067h, 020h, 06dh, 065h, 06dh, 06fh, 072h, 079h, 021h, 000h ; 0x0170
@Op43_017c$qnv:                                        ; 0x017c provider
        DB 045h, 072h, 072h, 06fh                      ; 0x017c
        DB 072h, 020h, 06fh, 070h, 065h, 06eh, 069h, 06eh, 067h, 020h, 066h, 069h, 06ch, 065h, 021h, 000h ; 0x0180
@Op43_0190$qnv:                                        ; 0x0190 provider
        DB 045h, 072h, 072h, 06fh, 072h, 020h, 063h, 072h, 065h, 061h, 074h, 069h, 06eh, 067h, 020h, 070h ; 0x0190
        DB 061h, 06ch, 065h, 074h, 074h, 065h, 021h, 000h ; 0x01a0
@Op43_01a8$qnv:                                        ; 0x01a8 provider
        DB 045h, 072h, 072h, 06fh, 072h, 020h, 067h, 065h ; 0x01a8
        DB 074h, 074h, 069h, 06eh, 067h, 020h, 061h, 020h, 044h, 043h, 021h, 000h ; 0x01b0
@Op43_01bc$qnv:                                        ; 0x01bc provider
        DB 045h, 072h, 072h, 06fh                      ; 0x01bc
        DB 072h, 020h, 063h, 072h, 065h, 061h, 074h, 069h, 06eh, 067h, 020h, 044h, 065h, 076h, 069h, 063h ; 0x01c0
        DB 065h, 020h, 044h, 065h, 070h, 065h, 06eh, 064h, 065h, 06eh, 074h, 020h, 042h, 069h, 074h, 06dh ; 0x01d0
        DB 061h, 070h, 000h                            ; 0x01e0
@Op43_01e3$qnv:                                        ; 0x01e3 provider
        DB 053h, 074h, 072h, 065h, 074h, 063h, 068h, 042h, 06ch, 074h, 028h, 029h, 020h ; 0x01e3
        DB 066h, 061h, 069h, 06ch, 065h, 064h, 021h, 000h ; 0x01f0
@Op43_01f8$qnv:                                        ; 0x01f8 provider
        DB 053h, 074h, 072h, 065h, 074h, 063h, 068h, 044h ; 0x01f8
        DB 049h, 042h, 069h, 074h, 073h, 028h, 029h, 020h, 066h, 061h, 069h, 06ch, 065h, 064h, 021h, 000h ; 0x0200
@Op43_0210$qnv:                                        ; 0x0210 provider
        DB 053h, 065h, 074h, 044h, 049h, 042h, 069h, 074h, 073h, 054h, 06fh, 044h, 065h, 076h, 069h, 063h ; 0x0210
        DB 065h, 028h, 029h, 020h, 066h, 061h, 069h, 06ch, 065h, 064h, 021h, 000h ; 0x0220
@Op43_022c$qnv:                                        ; 0x022c provider
        DB 050h, 072h, 069h, 06eh                      ; 0x022c
        DB 074h, 065h, 072h, 03ah, 020h, 053h, 074h, 061h, 072h, 074h, 044h, 06fh, 063h, 020h, 066h, 061h ; 0x0230
        DB 069h, 06ch, 065h, 064h, 021h, 000h          ; 0x0240
@Op43_0246$qnv:                                        ; 0x0246 provider
        DB 050h, 072h, 069h, 06eh, 074h, 069h, 06eh, 067h, 03ah, 020h ; 0x0246
        DB 047h, 065h, 074h, 04dh, 06fh, 064h, 075h, 06ch, 065h, 048h, 061h, 06eh, 064h, 06ch, 065h, 028h ; 0x0250
        DB 029h, 020h, 063h, 06fh, 075h, 06ch, 064h, 06eh, 027h, 074h, 020h, 066h, 069h, 06eh, 064h, 020h ; 0x0260
        DB 047h, 044h, 049h, 021h, 000h                ; 0x0270
@Op43_0275$qnv:                                        ; 0x0275 provider
        DB 050h, 072h, 069h, 06eh, 074h, 065h, 072h, 03ah, 020h, 053h, 065h ; 0x0275
        DB 074h, 041h, 062h, 06fh, 072h, 074h, 050h, 072h, 06fh, 063h, 020h, 066h, 061h, 069h, 06ch, 065h ; 0x0280
        DB 064h, 021h, 000h                            ; 0x0290
@Op43_0293$qnv:                                        ; 0x0293 provider
        DB 050h, 072h, 069h, 06eh, 074h, 065h, 072h, 03ah, 020h, 053h, 074h, 061h, 072h ; 0x0293
        DB 074h, 050h, 061h, 067h, 065h, 020h, 066h, 061h, 069h, 06ch, 065h, 064h, 021h, 000h ; 0x02a0
@Op43_02ae$qnv:                                        ; 0x02ae provider
        DB 050h, 072h                                  ; 0x02ae
        DB 069h, 06eh, 074h, 065h, 072h, 03ah, 020h, 04eh, 045h, 057h, 046h, 052h, 041h, 04dh, 045h, 020h ; 0x02b0
        DB 066h, 061h, 069h, 06ch, 065h, 064h, 021h, 000h ; 0x02c0
@Op43_02c8$qnv:                                        ; 0x02c8 provider
        DB 050h, 072h, 069h, 06eh, 074h, 065h, 072h, 03ah ; 0x02c8
        DB 020h, 045h, 06eh, 064h, 050h, 061h, 067h, 065h, 020h, 066h, 061h, 069h, 06ch, 065h, 064h, 021h ; 0x02d0
        DB 000h                                        ; 0x02e0
@Op43_02e1$qnv:                                        ; 0x02e1 provider
        DB 050h, 072h, 069h, 06eh, 074h, 065h, 072h, 03ah, 020h, 045h, 06eh, 064h, 044h, 06fh, 063h ; 0x02e1
        DB 020h, 066h, 061h, 069h, 06ch, 065h, 064h, 021h, 000h ; 0x02f0
@Op43_02f9$qnv:                                        ; 0x02f9 provider
        DB 053h, 065h, 074h, 044h, 049h, 042h, 069h    ; 0x02f9
        DB 074h, 073h, 028h, 029h, 020h, 066h, 061h, 069h, 06ch, 065h, 064h, 021h, 000h ; 0x0300
@Op43_030d$qnv:                                        ; 0x030d provider
        DB 046h, 069h, 06ch                            ; 0x030d
        DB 065h, 020h, 04eh, 06fh, 074h, 020h, 046h, 06fh, 075h, 06eh, 064h, 021h, 000h ; 0x0310
@Op43_031d$qnv:                                        ; 0x031d provider
        DB 049h, 06eh, 076h                            ; 0x031d
        DB 061h, 06ch, 069h, 064h, 020h, 048h, 061h, 06eh, 064h, 06ch, 065h, 000h ; 0x0320
@Op43_032c$qnv:                                        ; 0x032c provider
        DB 047h, 065h, 06eh, 065h                      ; 0x032c
        DB 072h, 061h, 06ch, 020h, 045h, 072h, 072h, 06fh, 072h, 020h, 06fh, 06eh, 020h, 063h, 061h, 06ch ; 0x0330
        DB 06ch, 020h, 074h, 06fh, 020h, 044h, 049h, 042h, 020h, 066h, 075h, 06eh, 063h, 074h, 069h, 06fh ; 0x0340
        DB 06eh, 000h, 055h, 06eh, 064h, 065h, 066h, 069h, 06eh, 065h, 064h, 020h, 045h, 072h, 072h, 06fh ; 0x0350
        DB 072h, 021h, 000h, 077h, 069h, 06eh, 064h, 06fh, 077h, 073h, 000h, 064h, 065h, 076h, 069h, 063h ; 0x0360
        DB 065h, 000h, 000h, 02ch, 000h, 02ch, 020h, 000h, 02ch, 020h, 000h, 044h, 049h, 053h, 050h, 04ch ; 0x0370
        DB 041h, 059h, 000h, 041h, 073h, 073h, 065h, 072h, 074h, 069h, 06fh, 06eh, 020h, 066h, 061h, 069h ; 0x0380
        DB 06ch, 065h, 064h, 03ah, 020h, 025h, 073h, 02ch, 020h, 066h, 069h, 06ch, 065h, 020h, 025h, 073h ; 0x0390
        DB 02ch, 020h, 06ch, 069h, 06eh, 065h, 020h, 025h, 064h, 000h, 06eh, 043h, 06fh, 06ch, 06fh, 072h ; 0x03a0
        DB 073h, 000h, 065h, 06eh, 067h, 069h, 06eh, 065h, 05ch, 074h, 068h, 065h, 061h, 074h, 064h, 069h ; 0x03b0
        DB 062h, 02eh, 063h, 000h, 050h, 072h, 069h, 06eh, 074h, 069h, 06eh, 067h, 020h, 042h, 061h, 06eh ; 0x03c0
        DB 064h, 020h, 04eh, 075h, 06dh, 062h, 065h, 072h, 020h, 025h, 064h, 000h, 053h, 065h, 06eh, 064h ; 0x03d0
        DB 069h, 06eh, 067h, 020h, 062h, 069h, 074h, 06dh, 061h, 070h, 020h, 074h, 06fh, 020h, 070h, 072h ; 0x03e0
        DB 069h, 06eh, 074h, 065h, 072h, 02eh, 02eh, 02eh, 000h, 050h, 072h, 069h, 06eh, 074h, 069h, 06eh ; 0x03f0
        DB 067h, 020h, 027h, 025h, 073h, 027h, 000h, 000h, 000h, 000h, 03fh, 06fh, 06eh, 020h, 025h, 073h ; 0x0400
        DB 020h, 06fh, 06eh, 020h, 025h, 073h, 000h, 043h, 061h, 06eh, 063h, 065h, 06ch, 06ch, 069h, 06eh ; 0x0410
        DB 067h, 020h, 070h, 072h, 069h, 06eh, 074h, 069h, 06eh, 067h, 02ch, 020h, 070h, 06ch, 065h, 061h ; 0x0420
        DB 073h, 065h, 020h, 077h, 061h, 069h, 074h, 02eh, 000h, 053h, 070h, 06fh, 06fh, 06ch, 069h, 06eh ; 0x0430
        DB 067h, 020h, 070h, 061h, 067h, 065h, 020h, 025h, 064h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0440
        DB 000h, 000h, 000h, 000h, 001h, 000h, 00fh, 027h, 0ffh, 0ffh, 000h, 000h ; 0x0450
_DATA   ENDS
DGROUP  GROUP _DATA
        END
