; DGU0870.ASM - skel43 ord-43 (DGROUP) block 17 zone, [0x0870,0x0ad8) = 616 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -1810 vs the HH16 layout (measured sync; byte-verified shared).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 072h, 065h, 066h, 043h, 06fh ; 0x0870
        DB 075h, 06eh, 074h, 020h, 061h, 06ch, 072h, 065h, 061h, 064h, 079h, 020h, 07ah, 065h, 072h, 06fh ; 0x0880
        DB 020h, 06fh, 072h, 020h, 06eh, 065h, 067h, 061h, 074h, 069h, 076h, 065h, 000h, 052h, 065h, 06dh ; 0x0890
        DB 06fh, 076h, 065h, 046h, 069h, 06ch, 065h, 052h, 065h, 066h, 065h, 072h, 065h, 06eh, 063h, 065h ; 0x08a0
        DB 000h, 000h, 049h, 06eh, 063h, 072h, 065h, 061h, 073h, 065h, 020h, 06bh, 04dh, 041h, 058h, 049h ; 0x08b0
        DB 044h, 04ch, 045h, 053h, 000h, 053h, 065h, 074h, 049h, 064h, 06ch, 065h, 02eh, 031h, 000h, 000h ; 0x08c0
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x08d0
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 040h, 001h, 0e0h, 001h ; 0x08e0
        DB 040h, 001h, 0f0h, 000h, 040h, 001h, 0f0h, 000h, 040h, 001h, 000h, 000h, 000h, 000h, 0e0h, 001h ; 0x08f0
        DB 080h, 002h, 000h, 000h, 080h, 002h, 0e0h, 001h, 080h, 002h, 000h, 000h, 000h, 000h, 0e0h, 001h ; 0x0900
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0e0h, 001h, 080h, 002h, 000h, 000h, 000h, 000h, 0e0h, 001h ; 0x0910
        DB 080h, 002h, 000h, 000h, 080h, 002h, 0e0h, 001h, 080h, 002h, 000h, 000h, 000h, 000h, 0e0h, 001h ; 0x0920
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0e0h, 001h, 080h, 002h, 000h, 000h, 000h, 000h, 0e0h, 001h ; 0x0930
        DB 080h, 002h, 000h, 000h, 000h, 000h, 0e0h, 001h, 000h, 000h, 000h, 000h, 080h, 002h, 0e0h, 001h ; 0x0940
        DB 080h, 002h, 000h, 000h, 000h, 000h, 0e0h, 001h, 080h, 002h, 000h, 000h, 000h, 000h, 0e0h, 001h ; 0x0950
        DB 080h, 002h, 000h, 000h, 000h, 000h, 000h, 000h, 080h, 002h, 0e0h, 001h, 000h, 000h, 0e0h, 001h ; 0x0960
        DB 080h, 002h, 000h, 000h, 000h, 000h, 0e0h, 001h, 080h, 002h, 000h, 000h, 000h, 000h, 0e0h, 001h ; 0x0970
        DB 080h, 002h, 0e0h, 001h, 000h, 000h, 0e0h, 001h, 080h, 002h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0980
        DB 080h, 002h, 000h, 000h, 000h, 000h, 0e0h, 001h, 000h, 000h, 000h, 000h, 080h, 002h, 0e0h, 001h ; 0x0990
        DB 080h, 002h, 000h, 000h, 080h, 002h, 0e0h, 001h, 080h, 002h, 000h, 000h, 000h, 000h, 0e0h, 001h ; 0x09a0
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 080h, 002h, 0e0h, 001h, 000h, 000h, 0e0h, 001h ; 0x09b0
        DB 080h, 002h, 0e0h, 001h, 000h, 000h, 0e0h, 001h, 080h, 002h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x09c0
        DB 080h, 002h, 000h, 000h, 000h, 000h, 0e0h, 001h, 080h, 002h, 04eh, 06fh, 020h, 072h, 06fh, 06fh ; 0x09d0
        DB 06dh, 020h, 066h, 06fh, 072h, 020h, 061h, 06eh, 069h, 06dh, 061h, 074h, 069h, 06fh, 06eh, 020h ; 0x09e0
        DB 072h, 065h, 063h, 06fh, 072h, 064h, 000h, 04eh, 065h, 077h, 041h, 06eh, 069h, 06dh, 061h, 074h ; 0x09f0
        DB 069h, 06fh, 06eh, 02eh, 031h, 000h, 054h, 06fh, 06fh, 020h, 06dh, 061h, 06eh, 079h, 020h, 072h ; 0x0a00
        DB 065h, 063h, 074h, 073h, 020h, 069h, 06eh, 020h, 06fh, 06eh, 065h, 020h, 074h, 069h, 06dh, 065h ; 0x0a10
        DB 020h, 073h, 06ch, 069h, 063h, 065h, 02eh, 020h, 061h, 06ch, 06ch, 06fh, 063h, 061h, 074h, 065h ; 0x0a20
        DB 020h, 06dh, 06fh, 072h, 065h, 03fh, 03fh, 03fh, 000h, 041h, 06eh, 069h, 06dh, 061h, 074h, 065h ; 0x0a30
        DB 049h, 064h, 06ch, 065h, 03ah, 020h, 021h, 028h, 02ah, 061h, 02dh, 03eh, 074h, 068h, 069h, 06eh ; 0x0a40
        DB 067h, 073h, 029h, 000h, 074h, 068h, 069h, 06eh, 067h, 02dh, 03eh, 077h, 068h, 061h, 074h, 020h ; 0x0a50
        DB 069h, 073h, 020h, 062h, 061h, 064h, 02eh, 000h, 041h, 06eh, 069h, 06dh, 061h, 074h, 065h, 049h ; 0x0a60
        DB 064h, 06ch, 065h, 02eh, 031h, 000h, 043h, 06fh, 075h, 06ch, 064h, 06eh, 027h, 074h, 020h, 042h ; 0x0a70
        DB 06ch, 074h, 053h, 065h, 074h, 048h, 061h, 06eh, 064h, 06ch, 065h, 053h, 069h, 07ah, 065h, 000h ; 0x0a80
        DB 045h, 078h, 070h, 061h, 06eh, 064h, 049h, 066h, 04eh, 065h, 065h, 064h, 065h, 064h, 02eh, 031h ; 0x0a90
        DB 000h, 053h, 069h, 07ah, 065h, 073h, 020h, 061h, 072h, 065h, 020h, 064h, 069h, 066h, 066h, 065h ; 0x0aa0
        DB 072h, 065h, 06eh, 074h, 000h, 045h, 078h, 070h, 061h, 06eh, 064h, 049h, 066h, 04eh, 065h, 065h ; 0x0ab0
        DB 064h, 065h, 064h, 02eh, 032h, 000h, 000h, 000h, 041h, 070h, 070h, 045h, 076h, 065h, 06eh, 074h ; 0x0ac0
        DB 04dh, 065h, 073h, 073h, 061h, 067h, 065h, 000h ; 0x0ad0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
