; DGH4DC3.ASM - skel43 ord-43 (DGROUP) block 52 zone, [0x4dc3,0x4dfa) = 55 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT BYTE PUBLIC 'DATA'
        DB 000h, 000h, 000h, 000h, 000h, 025h, 030h, 032h, 064h, 02fh, 025h, 030h, 032h ; 0x4dc3
        DB 064h, 02fh, 025h, 030h, 034h, 064h, 020h, 025h, 032h, 064h, 03ah, 025h, 030h, 032h, 064h, 03ah ; 0x4dd0
        DB 025h, 030h, 032h, 064h, 02eh, 025h, 030h, 032h, 064h, 020h, 000h, 00ah, 000h, 000h, 001h, 000h ; 0x4de0
        DB 000h, 000h, 001h, 000h, 03fh, 000h, 040h, 000h, 03fh, 000h ; 0x4df0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
