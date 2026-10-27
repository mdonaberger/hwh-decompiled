; DGU45D5.ASM - skel43 ord-43 (DGROUP) block 52 zone, [0x45d5,0x460c) = 55 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -2030 vs the HH16 layout (measured sync; byte-verified shared).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 000h, 000h, 000h, 000h, 000h, 025h, 030h, 032h, 064h, 02fh, 025h ; 0x45d5
        DB 030h, 032h, 064h, 02fh, 025h, 030h, 034h, 064h, 020h, 025h, 032h, 064h, 03ah, 025h, 030h, 032h ; 0x45e0
        DB 064h, 03ah, 025h, 030h, 032h, 064h, 02eh, 025h, 030h, 032h, 064h, 020h, 000h, 00ah, 000h, 000h ; 0x45f0
        DB 001h, 000h, 000h, 000h, 001h, 000h, 03fh, 000h, 040h, 000h, 03fh, 000h ; 0x4600
_DATA   ENDS
DGROUP  GROUP _DATA
        END
