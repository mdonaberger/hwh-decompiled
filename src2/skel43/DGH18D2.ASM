; DGH18D2.ASM - skel43 ord-43 (DGROUP) block 21 zone, [0x18d2,0x1b8d) = 699 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
; FALSIFIER (026 sec7 candidate; 031 boot-5): segdef WORD->BYTE at this seam's
;   cell (paired flip with DGU11C6, twin seam). Payload DBs untouched; the OBJ
;   change is SEGDEF attr 0x48->0x28 only (A=2 WORD -> A=1 BYTE, repo TASM law).
_DATA   SEGMENT BYTE PUBLIC 'DATA'
        DB 074h, 068h, 078h, 000h, 02eh, 072h, 066h, 000h, 000h, 000h, 067h, 06ch, 06fh, 062h ; 0x18d2
        DB 061h, 06ch, 020h, 061h, 06ch, 072h, 065h, 061h, 064h, 079h, 020h, 061h, 06ch, 06ch, 06fh, 063h ; 0x18e0
        DB 061h, 074h, 065h, 064h, 000h, 04eh, 065h, 077h, 047h, 06ch, 06fh, 062h, 061h, 06ch, 000h, 067h ; 0x18f0
        DB 06ch, 06fh, 062h, 061h, 06ch, 020h, 069h, 06eh, 064h, 065h, 078h, 020h, 06fh, 075h, 074h, 020h ; 0x1900
        DB 06fh, 066h, 020h, 072h, 061h, 06eh, 067h, 065h, 000h, 04eh, 065h, 077h, 047h, 06ch, 06fh, 062h ; 0x1910
        DB 061h, 06ch, 000h, 000h, 0c7h, 000h, 000h, 000h, 000h, 00dh, 053h, 079h, 073h, 074h, 065h, 06dh ; 0x1920
        DB 020h, 045h, 072h, 072h, 06fh, 072h, 020h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x1930
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 001h, 001h, 0ffh, 0ffh ; 0x1940
        DB 0ffh, 0ffh, 0ffh, 0ffh, 04fh, 070h, 065h, 06eh, 041h, 063h, 074h, 069h, 076h, 069h, 074h, 079h ; 0x1950
        DB 052h, 065h, 073h, 046h, 069h, 06ch, 065h, 03ah, 020h, 04fh, 070h, 065h, 06eh, 052h, 065h, 073h ; 0x1960
        DB 046h, 069h, 06ch, 065h, 055h, 073h, 069h, 06eh, 067h, 050h, 061h, 074h, 068h, 020h, 066h, 061h ; 0x1970
        DB 069h, 06ch, 065h, 064h, 03ah, 000h, 050h, 06ch, 061h, 079h, 020h, 066h, 075h, 06eh, 063h, 074h ; 0x1980
        DB 069h, 06fh, 06eh, 020h, 072h, 065h, 074h, 075h, 072h, 06eh, 065h, 064h, 020h, 06bh, 053h, 074h ; 0x1990
        DB 061h, 074h, 075h, 073h, 045h, 072h, 072h, 06fh, 072h, 020h, 02dh, 02dh, 020h, 073h, 075h, 062h ; 0x19a0
        DB 073h, 074h, 069h, 074h, 075h, 074h, 069h, 06eh, 067h, 020h, 06bh, 053h, 074h, 061h, 074h, 075h ; 0x19b0
        DB 073h, 04eh, 06fh, 045h, 072h, 072h, 06fh, 072h, 000h, 050h, 06ch, 061h, 079h, 053h, 063h, 072h ; 0x19c0
        DB 069h, 070h, 074h, 000h, 04ch, 06fh, 061h, 064h, 053h, 063h, 072h, 069h, 070h, 074h, 03ah, 020h ; 0x19d0
        DB 04ch, 06fh, 061h, 064h, 04ch, 069h, 062h, 072h, 061h, 072h, 079h, 055h, 073h, 069h, 06eh, 067h ; 0x19e0
        DB 050h, 061h, 074h, 068h, 020h, 066h, 061h, 069h, 06ch, 065h, 064h, 03ah, 000h, 05fh, 053h, 043h ; 0x19f0
        DB 052h, 049h, 050h, 054h, 04dh, 041h, 049h, 04eh, 000h, 047h, 065h, 074h, 050h, 072h, 06fh, 063h ; 0x1a00
        DB 041h, 064h, 064h, 072h, 065h, 073h, 073h, 020h, 066h, 061h, 069h, 06ch, 065h, 064h, 000h, 047h ; 0x1a10
        DB 065h, 074h, 053h, 063h, 072h, 069h, 070h, 074h, 04dh, 061h, 069h, 06eh, 050h, 072h, 06fh, 063h ; 0x1a20
        DB 000h, 061h, 074h, 074h, 065h, 06dh, 070h, 074h, 020h, 074h, 06fh, 020h, 075h, 073h, 065h, 020h ; 0x1a30
        DB 073h, 063h, 072h, 069h, 070h, 074h, 020h, 022h, 025h, 073h, 022h, 020h, 068h, 061h, 076h, 069h ; 0x1a40
        DB 06eh, 067h, 020h, 061h, 070h, 069h, 056h, 065h, 072h, 073h, 069h, 06fh, 06eh, 020h, 025h, 06ch ; 0x1a50
        DB 064h, 020h, 077h, 069h, 074h, 068h, 020h, 065h, 06eh, 067h, 069h, 06eh, 065h, 020h, 061h, 070h ; 0x1a60
        DB 069h, 056h, 065h, 072h, 073h, 069h, 06fh, 06eh, 020h, 025h, 06ch, 064h, 000h, 061h, 074h, 074h ; 0x1a70
        DB 065h, 06dh, 070h, 074h, 020h, 074h, 06fh, 020h, 075h, 073h, 065h, 020h, 073h, 063h, 072h, 069h ; 0x1a80
        DB 070h, 074h, 020h, 022h, 025h, 073h, 022h, 020h, 068h, 061h, 076h, 069h, 06eh, 067h, 020h, 065h ; 0x1a90
        DB 06eh, 067h, 069h, 06eh, 065h, 041h, 070h, 069h, 053h, 069h, 07ah, 065h, 020h, 025h, 06ch, 064h ; 0x1aa0
        DB 020h, 077h, 069h, 074h, 068h, 020h, 065h, 06eh, 067h, 069h, 06eh, 065h, 020h, 065h, 06eh, 067h ; 0x1ab0
        DB 069h, 06eh, 065h, 041h, 070h, 069h, 053h, 069h, 07ah, 065h, 020h, 025h, 06ch, 064h, 000h, 061h ; 0x1ac0
        DB 074h, 074h, 065h, 06dh, 070h, 074h, 020h, 074h, 06fh, 020h, 075h, 073h, 065h, 020h, 073h, 063h ; 0x1ad0
        DB 072h, 069h, 070h, 074h, 020h, 022h, 025h, 073h, 022h, 020h, 068h, 061h, 076h, 069h, 06eh, 067h ; 0x1ae0
        DB 020h, 073h, 063h, 072h, 069h, 070h, 074h, 041h, 070h, 069h, 053h, 069h, 07ah, 065h, 020h, 025h ; 0x1af0
        DB 06ch, 064h, 020h, 077h, 069h, 074h, 068h, 020h, 065h, 06eh, 067h, 069h, 06eh, 065h, 020h, 073h ; 0x1b00
        DB 063h, 072h, 069h, 070h, 074h, 041h, 070h, 069h, 053h, 069h, 07ah, 065h, 020h, 025h, 06ch, 064h ; 0x1b10
        DB 000h, 073h, 063h, 072h, 069h, 070h, 074h, 020h, 022h, 025h, 073h, 022h, 020h, 068h, 061h, 073h ; 0x1b20
        DB 020h, 06eh, 06fh, 020h, 070h, 06ch, 061h, 079h, 020h, 066h, 075h, 06eh, 063h, 074h, 069h, 06fh ; 0x1b30
        DB 06eh, 000h, 043h, 068h, 065h, 063h, 06bh, 053h, 063h, 072h, 069h, 070h, 074h, 041h, 070h, 069h ; 0x1b40
        DB 000h, 061h, 06ch, 072h, 065h, 061h, 064h, 079h, 020h, 068h, 061h, 076h, 065h, 020h, 064h, 065h ; 0x1b50
        DB 066h, 065h, 072h, 072h, 065h, 064h, 020h, 075h, 06eh, 06ch, 06fh, 061h, 064h, 020h, 069h, 06eh ; 0x1b60
        DB 020h, 065h, 066h, 066h, 065h, 063h, 074h, 000h, 044h, 065h, 066h, 065h, 072h, 072h, 065h, 064h ; 0x1b70
        DB 053h, 063h, 072h, 069h, 070h, 074h, 055h, 06eh, 06ch, 06fh, 061h, 064h, 000h ; 0x1b80
_DATA   ENDS
DGROUP  GROUP _DATA
        END
