; DGH31F5.ASM - skel43 ord-43 (DGROUP) block 27 zone, [0x31f5,0x32fc) = 263 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT BYTE PUBLIC 'DATA'
        DB 000h, 000h, 000h, 000h, 0bfh, 000h, 000h, 000h, 0bfh, 000h, 0bfh ; 0x31f5
        DB 0bfh, 000h, 000h, 000h, 0bfh, 0bfh, 000h, 0bfh, 000h, 0bfh, 0bfh, 0c0h, 0c0h, 0c0h, 0c0h, 0dch ; 0x3200
        DB 0c0h, 0a4h, 0c8h, 0f0h, 0ffh, 0fbh, 0f0h, 0a0h, 0a0h, 0a4h, 080h, 080h, 080h, 0ffh, 000h, 000h ; 0x3210
        DB 000h, 0ffh, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 0ffh, 000h, 0ffh, 0ffh, 0ffh ; 0x3220
        DB 0ffh, 0ffh, 000h, 000h, 052h, 065h, 073h, 065h, 074h, 020h, 041h, 063h, 074h, 069h, 076h, 069h ; 0x3230
        DB 074h, 079h, 000h, 02dh, 000h, 052h, 065h, 066h, 072h, 065h, 073h, 068h, 020h, 057h, 069h, 06eh ; 0x3240
        DB 064h, 06fh, 077h, 000h, 052h, 065h, 066h, 072h, 065h, 073h, 068h, 020h, 067h, 046h, 069h, 06eh ; 0x3250
        DB 061h, 06ch, 020h, 02dh, 020h, 043h, 061h, 075h, 073h, 065h, 073h, 020h, 052h, 065h, 066h, 072h ; 0x3260
        DB 065h, 073h, 068h, 020h, 057h, 069h, 06eh, 064h, 06fh, 077h, 000h, 052h, 065h, 066h, 072h, 065h ; 0x3270
        DB 073h, 068h, 020h, 067h, 044h, 072h, 065h, 073h, 073h, 065h, 064h, 020h, 02dh, 020h, 043h, 061h ; 0x3280
        DB 075h, 073h, 065h, 073h, 020h, 052h, 065h, 066h, 072h, 065h, 073h, 068h, 020h, 067h, 046h, 069h ; 0x3290
        DB 06eh, 061h, 06ch, 000h, 02dh, 000h, 043h, 06fh, 070h, 079h, 020h, 067h, 046h, 069h, 06eh, 061h ; 0x32a0
        DB 06ch, 020h, 054h, 06fh, 020h, 057h, 069h, 06eh, 064h, 06fh, 077h, 000h, 043h, 06fh, 070h, 079h ; 0x32b0
        DB 020h, 067h, 044h, 072h, 065h, 073h, 073h, 065h, 064h, 020h, 054h, 06fh, 020h, 057h, 069h, 06eh ; 0x32c0
        DB 064h, 06fh, 077h, 000h, 02dh, 000h, 055h, 073h, 065h, 020h, 053h, 06fh, 075h, 06eh, 064h, 020h ; 0x32d0
        DB 053h, 070h, 06fh, 06fh, 06ch, 069h, 06eh, 067h, 000h, 04ch, 06fh, 067h, 020h, 04dh, 06fh, 076h ; 0x32e0
        DB 069h, 065h, 020h, 050h, 06ch, 061h, 079h, 062h, 061h, 063h, 06bh, 000h ; 0x32f0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
