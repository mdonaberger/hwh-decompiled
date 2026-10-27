; DGU4666.ASM - skel43 ord-43 (DGROUP) block 54 zone, [0x4666,0x467a) = 20 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; tail pre-zone (RTL binary + near-entry shapes); class _DATA.
; twin shift -2076 vs the HH16 layout (measured sync; byte-verified shared).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 000h, 000h, 000h, 000h, 07eh, 002h, 09fh, 03dh, 02ch, 004h ; 0x4666
        DB 04fh, 007h, 047h, 007h, 0ach, 03dh, 0ach, 03dh, 0ach, 03dh ; 0x4670
_DATA   ENDS
DGROUP  GROUP _DATA
        END
