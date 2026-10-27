; DGU2AE1.ASM - skel43 ord-43 (DGROUP) block 27 zone, [0x2ae1,0x2be8) = 263 B of UNLOCK.EXE ord 43, bytes verbatim.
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
        DB 000h, 000h, 000h, 000h, 0bfh, 000h, 000h, 000h, 0bfh, 000h, 0bfh, 0bfh, 000h, 000h, 000h ; 0x2ae1
        DB 0bfh, 0bfh, 000h, 0bfh, 000h, 0bfh, 0bfh, 0c0h, 0c0h, 0c0h, 0c0h, 0dch, 0c0h, 0a4h, 0c8h, 0f0h ; 0x2af0
        DB 0ffh, 0fbh, 0f0h, 0a0h, 0a0h, 0a4h, 080h, 080h, 080h, 0ffh, 000h, 000h, 000h, 0ffh, 000h, 0ffh ; 0x2b00
        DB 0ffh, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 0ffh, 000h, 0ffh, 0ffh, 0ffh, 0ffh, 0ffh, 000h, 000h ; 0x2b10
        DB 052h, 065h, 073h, 065h, 074h, 020h, 041h, 063h, 074h, 069h, 076h, 069h, 074h, 079h, 000h, 02dh ; 0x2b20
        DB 000h, 052h, 065h, 066h, 072h, 065h, 073h, 068h, 020h, 057h, 069h, 06eh, 064h, 06fh, 077h, 000h ; 0x2b30
        DB 052h, 065h, 066h, 072h, 065h, 073h, 068h, 020h, 067h, 046h, 069h, 06eh, 061h, 06ch, 020h, 02dh ; 0x2b40
        DB 020h, 043h, 061h, 075h, 073h, 065h, 073h, 020h, 052h, 065h, 066h, 072h, 065h, 073h, 068h, 020h ; 0x2b50
        DB 057h, 069h, 06eh, 064h, 06fh, 077h, 000h, 052h, 065h, 066h, 072h, 065h, 073h, 068h, 020h, 067h ; 0x2b60
        DB 044h, 072h, 065h, 073h, 073h, 065h, 064h, 020h, 02dh, 020h, 043h, 061h, 075h, 073h, 065h, 073h ; 0x2b70
        DB 020h, 052h, 065h, 066h, 072h, 065h, 073h, 068h, 020h, 067h, 046h, 069h, 06eh, 061h, 06ch, 000h ; 0x2b80
        DB 02dh, 000h, 043h, 06fh, 070h, 079h, 020h, 067h, 046h, 069h, 06eh, 061h, 06ch, 020h, 054h, 06fh ; 0x2b90
        DB 020h, 057h, 069h, 06eh, 064h, 06fh, 077h, 000h, 043h, 06fh, 070h, 079h, 020h, 067h, 044h, 072h ; 0x2ba0
        DB 065h, 073h, 073h, 065h, 064h, 020h, 054h, 06fh, 020h, 057h, 069h, 06eh, 064h, 06fh, 077h, 000h ; 0x2bb0
        DB 02dh, 000h, 055h, 073h, 065h, 020h, 053h, 06fh, 075h, 06eh, 064h, 020h, 053h, 070h, 06fh, 06fh ; 0x2bc0
        DB 06ch, 069h, 06eh, 067h, 000h, 04ch, 06fh, 067h, 020h, 04dh, 06fh, 076h, 069h, 065h, 020h, 050h ; 0x2bd0
        DB 06ch, 061h, 079h, 062h, 061h, 063h, 06bh, 000h ; 0x2be0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
