; DGU39D3.ASM - skel43 ord-43 (DGROUP) block 41 zone, [0x39d3,0x3a38) = 101 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; dgRecTbl: 5 near self-words are OFFSET-BEARING st5 imm-lits (content-variant per binary - the truth-run proved H
;   0x41c2/U 0x39d4 spellings); rides DB-verbatim, EXE DGROUP cutover rebind law.
; twin shift -2030 vs the HH16 layout (measured sync; byte-verified shared).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT BYTE PUBLIC 'DATA'
        DB 000h, 000h, 000h, 009h, 002h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x39d3
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0d4h, 039h, 000h, 000h, 00ah, 002h, 001h, 000h, 000h, 000h ; 0x39e0
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0e8h, 039h, 000h, 000h, 002h, 002h ; 0x39f0
        DB 002h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0fch, 039h ; 0x3a00
        DB 000h, 000h, 043h, 002h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3a10
        DB 000h, 000h, 010h, 03ah, 000h, 000h, 042h, 002h, 004h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3a20
        DB 000h, 000h, 000h, 000h, 000h, 000h, 024h, 03ah ; 0x3a30
_DATA   ENDS
DGROUP  GROUP _DATA
        END
