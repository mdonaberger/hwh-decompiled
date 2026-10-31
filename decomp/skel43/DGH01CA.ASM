; DGH01CA.ASM - skel43 ord-43 (DGROUP) block 9 zone, [0x01ca,0x06fa) = 1328 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; HH-ONLY Theatrix DDE/WWW block (EDGES: the 1,810-B HH-only cluster; no UNLOCK counterpart).
; exact-offset provider publics published here (the MAIN16 seg-57 law: the public lands AT the target offset):
;   @Op43_027b$qnv @Op43_0531$qnv
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        PUBLIC  @Op43_027b$qnv
        PUBLIC  @Op43_0531$qnv
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 063h, 06fh, 06eh, 066h, 069h, 067h          ; 0x01ca
        DB 033h, 000h, 062h, 072h, 06fh, 077h, 073h, 065h, 072h, 000h, 063h, 03ah, 05ch, 057h, 06fh, 072h ; 0x01d0
        DB 06ch, 064h, 04eh, 065h, 074h, 05ch, 06eh, 065h, 074h, 073h, 063h, 061h, 070h, 065h, 02eh, 065h ; 0x01e0
        DB 078h, 065h, 000h, 074h, 068h, 065h, 061h, 074h, 06eh, 065h, 074h, 02eh, 069h, 06eh, 069h, 000h ; 0x01f0
        DB 063h, 03ah, 05ch, 057h, 06fh, 072h, 06ch, 064h, 04eh, 065h, 074h, 05ch, 06eh, 065h, 074h, 073h ; 0x0200
        DB 063h, 061h, 070h, 065h, 02eh, 065h, 078h, 065h, 000h, 063h, 03ah, 05ch, 050h, 072h, 06fh, 067h ; 0x0210
        DB 072h, 061h, 07eh, 031h, 05ch, 057h, 06fh, 072h, 06ch, 064h, 04eh, 065h, 074h, 05ch, 050h, 072h ; 0x0220
        DB 06fh, 067h, 072h, 061h, 06dh, 05ch, 06eh, 065h, 074h, 073h, 063h, 061h, 070h, 065h, 02eh, 065h ; 0x0230
        DB 078h, 065h, 000h, 074h, 06fh, 06ch, 073h, 065h, 074h, 075h, 070h, 000h, 055h, 06eh, 061h, 062h ; 0x0240
        DB 06ch, 065h, 020h, 074h, 06fh, 020h, 072h, 075h, 06eh, 020h, 073h, 065h, 074h, 075h, 070h, 020h ; 0x0250
        DB 064h, 069h, 061h, 06ch, 06fh, 067h, 02eh, 000h, 054h, 068h, 065h, 061h, 074h, 072h, 069h, 078h ; 0x0260
        DB 020h, 04eh, 065h, 074h, 020h, 053h, 065h, 074h, 075h, 070h, 000h ; 0x0270
@Op43_027b$qnv:                                        ; 0x027b provider
        DB 053h, 065h, 074h, 02dh, 075h                ; 0x027b
        DB 070h, 020h, 061h, 06ch, 06ch, 06fh, 077h, 073h, 020h, 079h, 06fh, 075h, 020h, 074h, 06fh, 020h ; 0x0280
        DB 063h, 068h, 061h, 06eh, 067h, 065h, 020h, 074h, 068h, 065h, 020h, 062h, 072h, 06fh, 077h, 073h ; 0x0290
        DB 065h, 072h, 020h, 074h, 068h, 061h, 074h, 020h, 079h, 06fh, 075h, 020h, 075h, 073h, 065h, 020h ; 0x02a0
        DB 074h, 06fh, 020h, 061h, 063h, 063h, 065h, 073h, 073h, 020h, 074h, 068h, 065h, 020h, 054h, 068h ; 0x02b0
        DB 065h, 061h, 074h, 072h, 069h, 078h, 020h, 057h, 065h, 062h, 020h, 070h, 061h, 067h, 065h, 02eh ; 0x02c0
        DB 020h, 054h, 06fh, 020h, 067h, 06fh, 020h, 06fh, 06eh, 02dh, 06ch, 069h, 06eh, 065h, 020h, 079h ; 0x02d0
        DB 06fh, 075h, 020h, 077h, 069h, 06ch, 06ch, 020h, 06eh, 065h, 065h, 064h, 020h, 061h, 06eh, 020h ; 0x02e0
        DB 061h, 063h, 063h, 06fh, 075h, 06eh, 074h, 020h, 077h, 069h, 074h, 068h, 020h, 061h, 06eh, 020h ; 0x02f0
        DB 069h, 06eh, 074h, 065h, 072h, 06eh, 065h, 074h, 020h, 073h, 065h, 072h, 076h, 069h, 063h, 065h ; 0x0300
        DB 020h, 070h, 072h, 06fh, 076h, 069h, 064h, 065h, 072h, 02ch, 020h, 020h, 061h, 020h, 057h, 06fh ; 0x0310
        DB 072h, 06ch, 064h, 020h, 057h, 069h, 064h, 065h, 020h, 057h, 065h, 062h, 020h, 062h, 072h, 06fh ; 0x0320
        DB 077h, 073h, 065h, 072h, 02ch, 020h, 061h, 020h, 06dh, 06fh, 064h, 065h, 06dh, 020h, 061h, 06eh ; 0x0330
        DB 064h, 020h, 061h, 020h, 070h, 068h, 06fh, 06eh, 065h, 020h, 06ch, 069h, 06eh, 065h, 02eh, 00ah ; 0x0340
        DB 00ah, 046h, 06fh, 072h, 020h, 079h, 06fh, 075h, 072h, 020h, 063h, 06fh, 06eh, 076h, 069h, 065h ; 0x0350
        DB 06eh, 069h, 065h, 06eh, 063h, 065h, 02ch, 020h, 074h, 068h, 069h, 073h, 020h, 043h, 044h, 020h ; 0x0360
        DB 069h, 06eh, 063h, 06ch, 075h, 064h, 065h, 073h, 020h, 065h, 076h, 065h, 072h, 079h, 074h, 068h ; 0x0370
        DB 069h, 06eh, 067h, 020h, 074h, 068h, 061h, 074h, 020h, 079h, 06fh, 075h, 020h, 06eh, 065h, 065h ; 0x0380
        DB 064h, 020h, 074h, 06fh, 020h, 073h, 069h, 067h, 06eh, 020h, 075h, 070h, 020h, 066h, 06fh, 072h ; 0x0390
        DB 020h, 041h, 054h, 026h, 054h, 020h, 057h, 06fh, 072h, 06ch, 064h, 04eh, 065h, 074h, 020h, 053h ; 0x03a0
        DB 065h, 072h, 076h, 069h, 063h, 065h, 020h, 061h, 06eh, 064h, 020h, 074h, 068h, 065h, 020h, 04eh ; 0x03b0
        DB 065h, 074h, 073h, 063h, 061h, 070h, 065h, 020h, 062h, 072h, 06fh, 077h, 073h, 065h, 072h, 02eh ; 0x03c0
        DB 020h, 049h, 066h, 020h, 079h, 06fh, 075h, 020h, 068h, 061h, 076h, 065h, 020h, 06eh, 06fh, 074h ; 0x03d0
        DB 020h, 061h, 06ch, 072h, 065h, 061h, 064h, 079h, 020h, 069h, 06eh, 073h, 074h, 061h, 06ch, 06ch ; 0x03e0
        DB 065h, 064h, 020h, 041h, 054h, 026h, 054h, 020h, 057h, 06fh, 072h, 06ch, 064h, 04eh, 065h, 074h ; 0x03f0
        DB 020h, 053h, 065h, 072h, 076h, 069h, 063h, 065h, 02ch, 020h, 072h, 075h, 06eh, 020h, 074h, 068h ; 0x0400
        DB 065h, 020h, 069h, 06eh, 073h, 074h, 061h, 06ch, 06ch, 065h, 072h, 020h, 066h, 06fh, 072h, 020h ; 0x0410
        DB 074h, 068h, 069h, 073h, 020h, 070h, 072h, 06fh, 064h, 075h, 063h, 074h, 020h, 061h, 06eh, 064h ; 0x0420
        DB 020h, 063h, 068h, 06fh, 06fh, 073h, 065h, 020h, 079h, 065h, 073h, 020h, 077h, 068h, 065h, 06eh ; 0x0430
        DB 020h, 079h, 06fh, 075h, 020h, 061h, 072h, 065h, 020h, 061h, 073h, 06bh, 065h, 064h, 020h, 069h ; 0x0440
        DB 066h, 020h, 079h, 06fh, 075h, 020h, 077h, 069h, 073h, 068h, 020h, 074h, 06fh, 020h, 069h, 06eh ; 0x0450
        DB 073h, 074h, 061h, 06ch, 06ch, 020h, 041h, 054h, 026h, 054h, 020h, 057h, 06fh, 072h, 06ch, 064h ; 0x0460
        DB 04eh, 065h, 074h, 020h, 053h, 065h, 072h, 076h, 069h, 063h, 065h, 02eh, 00ah, 00ah, 054h, 068h ; 0x0470
        DB 069h, 073h, 020h, 073h, 06fh, 066h, 074h, 077h, 061h, 072h, 065h, 020h, 077h, 069h, 06ch, 06ch ; 0x0480
        DB 020h, 077h, 06fh, 072h, 06bh, 020h, 077h, 069h, 074h, 068h, 020h, 061h, 06ch, 06ch, 020h, 06dh ; 0x0490
        DB 061h, 06ah, 06fh, 072h, 020h, 057h, 065h, 062h, 020h, 062h, 072h, 06fh, 077h, 073h, 065h, 072h ; 0x04a0
        DB 073h, 02eh, 020h, 054h, 06fh, 020h, 073h, 065h, 074h, 020h, 075h, 070h, 020h, 06fh, 072h, 020h ; 0x04b0
        DB 063h, 068h, 061h, 06eh, 067h, 065h, 020h, 079h, 06fh, 075h, 072h, 020h, 062h, 072h, 06fh, 077h ; 0x04c0
        DB 073h, 065h, 072h, 020h, 073h, 06fh, 066h, 074h, 077h, 061h, 072h, 065h, 02ch, 020h, 063h, 06ch ; 0x04d0
        DB 069h, 063h, 06bh, 020h, 06fh, 06eh, 020h, 074h, 068h, 065h, 020h, 043h, 068h, 061h, 06eh, 067h ; 0x04e0
        DB 065h, 020h, 042h, 072h, 06fh, 077h, 073h, 065h, 072h, 020h, 062h, 075h, 074h, 074h, 06fh, 06eh ; 0x04f0
        DB 02eh, 020h, 057h, 068h, 065h, 06eh, 020h, 079h, 06fh, 075h, 020h, 068h, 061h, 076h, 065h, 020h ; 0x0500
        DB 073h, 065h, 06ch, 065h, 063h, 074h, 065h, 064h, 020h, 079h, 06fh, 075h, 072h, 020h, 062h, 072h ; 0x0510
        DB 06fh, 077h, 073h, 065h, 072h, 02ch, 020h, 063h, 06ch, 069h, 063h, 06bh, 020h, 04fh, 04bh, 02eh ; 0x0520
        DB 000h                                        ; 0x0530
@Op43_0531$qnv:                                        ; 0x0531 provider
        DB 049h, 066h, 020h, 079h, 06fh, 075h, 020h, 068h, 061h, 076h, 065h, 020h, 061h, 063h, 063h ; 0x0531
        DB 065h, 073h, 073h, 020h, 074h, 06fh, 020h, 074h, 068h, 065h, 020h, 069h, 06eh, 074h, 065h, 072h ; 0x0540
        DB 06eh, 065h, 074h, 020h, 066h, 072h, 06fh, 06dh, 020h, 079h, 06fh, 075h, 072h, 020h, 063h, 06fh ; 0x0550
        DB 06dh, 070h, 075h, 074h, 065h, 072h, 020h, 079h, 06fh, 075h, 020h, 063h, 061h, 06eh, 020h, 072h ; 0x0560
        DB 065h, 061h, 063h, 068h, 020h, 074h, 068h, 065h, 020h, 054h, 068h, 065h, 061h, 074h, 072h, 069h ; 0x0570
        DB 078h, 020h, 077h, 065h, 062h, 020h, 073h, 069h, 074h, 065h, 020h, 066h, 072h, 06fh, 06dh, 020h ; 0x0580
        DB 069h, 06eh, 073h, 069h, 064h, 065h, 020h, 074h, 068h, 069h, 073h, 020h, 070h, 072h, 06fh, 064h ; 0x0590
        DB 075h, 063h, 074h, 02eh, 020h, 043h, 06ch, 069h, 063h, 06bh, 020h, 043h, 068h, 061h, 06eh, 067h ; 0x05a0
        DB 065h, 020h, 042h, 072h, 06fh, 077h, 073h, 065h, 072h, 020h, 074h, 06fh, 020h, 069h, 064h, 065h ; 0x05b0
        DB 06eh, 074h, 069h, 066h, 079h, 020h, 074h, 068h, 065h, 020h, 06ch, 06fh, 063h, 061h, 074h, 069h ; 0x05c0
        DB 06fh, 06eh, 020h, 06fh, 066h, 020h, 079h, 06fh, 075h, 072h, 020h, 077h, 065h, 062h, 020h, 062h ; 0x05d0
        DB 072h, 06fh, 077h, 073h, 065h, 072h, 02eh, 000h, 057h, 065h, 062h, 020h, 042h, 072h, 06fh, 077h ; 0x05e0
        DB 073h, 065h, 072h, 020h, 073h, 070h, 065h, 063h, 069h, 066h, 069h, 065h, 064h, 020h, 064h, 06fh ; 0x05f0
        DB 065h, 073h, 020h, 06eh, 06fh, 074h, 020h, 065h, 078h, 069h, 073h, 074h, 02eh, 000h, 054h, 068h ; 0x0600
        DB 065h, 061h, 074h, 072h, 069h, 078h, 020h, 04eh, 065h, 074h, 020h, 053h, 065h, 074h, 075h, 070h ; 0x0610
        DB 000h, 063h, 06fh, 06eh, 066h, 069h, 067h, 033h, 000h, 062h, 072h, 06fh, 077h, 073h, 065h, 072h ; 0x0620
        DB 000h, 074h, 068h, 065h, 061h, 074h, 06eh, 065h, 074h, 02eh, 069h, 06eh, 069h, 000h, 050h, 072h ; 0x0630
        DB 06fh, 067h, 072h, 061h, 06dh, 020h, 046h, 069h, 06ch, 065h, 073h, 020h, 028h, 02ah, 02eh, 065h ; 0x0640
        DB 078h, 065h, 029h, 000h, 02ah, 02eh, 065h, 078h, 065h, 000h, 041h, 06ch, 06ch, 020h, 046h, 069h ; 0x0650
        DB 06ch, 065h, 073h, 020h, 028h, 02ah, 02eh, 02ah, 029h, 000h, 02ah, 02eh, 02ah, 000h, 000h, 000h ; 0x0660
        DB 053h, 065h, 06ch, 065h, 063h, 074h, 020h, 061h, 020h, 057h, 065h, 062h, 020h, 042h, 072h, 06fh ; 0x0670
        DB 077h, 073h, 065h, 072h, 000h, 065h, 078h, 065h, 000h, 054h, 068h, 065h, 061h, 074h, 072h, 069h ; 0x0680
        DB 078h, 020h, 04fh, 06eh, 02dh, 04ch, 069h, 06eh, 065h, 020h, 053h, 065h, 074h, 02dh, 055h, 070h ; 0x0690
        DB 000h, 000h, 054h, 068h, 065h, 061h, 074h, 072h, 069h, 078h, 044h, 044h, 045h, 057h, 06eh, 064h ; 0x06a0
        DB 043h, 06ch, 061h, 073h, 073h, 000h, 054h, 068h, 065h, 061h, 074h, 072h, 069h, 078h, 044h, 044h ; 0x06b0
        DB 045h, 057h, 06eh, 064h, 043h, 06ch, 061h, 073h, 073h, 000h, 057h, 057h, 057h, 05fh, 04fh, 070h ; 0x06c0
        DB 065h, 06eh, 055h, 052h, 04ch, 000h, 057h, 057h, 057h, 05fh, 04fh, 070h, 065h, 06eh, 055h, 052h ; 0x06d0
        DB 04ch, 000h, 022h, 025h, 073h, 022h, 02ch, 02ch, 030h, 078h, 046h, 046h, 046h, 046h, 046h, 046h ; 0x06e0
        DB 046h, 046h, 02ch, 030h, 000h, 020h, 000h, 000h, 000h, 000h ; 0x06f0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
