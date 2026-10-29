; DGH35B5.ASM - skel43 ord-43 (DGROUP) block 32 zone, [0x35b5,0x368c) = 215 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; VARIANT block: per-binary EDGES body (bytes from this binary only; NO H==U byte identity).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT BYTE PUBLIC 'DATA'
        DB 04eh, 061h, 06dh, 065h, 000h, 045h, 072h, 072h, 06fh, 072h, 000h ; 0x35b5
        DB 074h, 068h, 069h, 073h, 020h, 061h, 070h, 070h, 06ch, 069h, 063h, 061h, 074h, 069h, 06fh, 06eh ; 0x35c0
        DB 020h, 063h, 06fh, 075h, 06ch, 064h, 020h, 06eh, 06fh, 074h, 020h, 066h, 069h, 06eh, 064h, 020h ; 0x35d0
        DB 074h, 068h, 065h, 020h, 022h, 070h, 072h, 065h, 066h, 073h, 02eh, 069h, 06eh, 069h, 022h, 020h ; 0x35e0
        DB 066h, 069h, 06ch, 065h, 02ch, 020h, 06fh, 072h, 020h, 074h, 068h, 065h, 020h, 022h, 04eh, 061h ; 0x35f0
        DB 06dh, 065h, 022h, 020h, 065h, 06eh, 074h, 072h, 079h, 020h, 069h, 06eh, 020h, 074h, 068h, 065h ; 0x3600
        DB 020h, 022h, 070h, 072h, 065h, 066h, 073h, 02eh, 069h, 06eh, 069h, 022h, 020h, 066h, 069h, 06ch ; 0x3610
        DB 065h, 020h, 069h, 073h, 020h, 06dh, 069h, 073h, 073h, 069h, 06eh, 067h, 02eh, 020h, 020h, 050h ; 0x3620
        DB 06ch, 065h, 061h, 073h, 065h, 020h, 06dh, 061h, 06bh, 065h, 020h, 073h, 075h, 072h, 065h, 020h ; 0x3630
        DB 074h, 068h, 065h, 020h, 043h, 044h, 020h, 069h, 073h, 020h, 069h, 06eh, 020h, 074h, 068h, 065h ; 0x3640
        DB 020h, 043h, 044h, 02dh, 052h, 04fh, 04dh, 020h, 064h, 072h, 069h, 076h, 065h, 020h, 06fh, 072h ; 0x3650
        DB 020h, 063h, 06fh, 072h, 072h, 065h, 063h, 074h, 020h, 074h, 068h, 065h, 020h, 022h, 070h, 072h ; 0x3660
        DB 065h, 066h, 073h, 02eh, 069h, 06eh, 069h, 022h, 020h, 066h, 069h, 06ch, 065h, 020h, 069h, 066h ; 0x3670
        DB 020h, 06eh, 065h, 063h, 065h, 073h, 073h, 061h, 072h, 079h, 02eh, 000h ; 0x3680
_DATA   ENDS
DGROUP  GROUP _DATA
        END
