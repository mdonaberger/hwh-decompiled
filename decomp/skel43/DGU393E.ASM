; DGU393E.ASM - skel43 ord-43 (DGROUP) block 40 zone, [0x393e,0x39d3) = 149 B of UNLOCK.EXE ord 43, bytes verbatim.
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
        DB 04bh, 045h                                  ; 0x393e
        DB 052h, 04eh, 045h, 04ch, 000h, 047h, 06ch, 06fh, 062h, 061h, 06ch, 041h, 06ch, 06ch, 06fh, 063h ; 0x3940
        DB 000h, 047h, 06ch, 06fh, 062h, 061h, 06ch, 046h, 072h, 065h, 065h, 000h, 047h, 06ch, 06fh, 062h ; 0x3950
        DB 061h, 06ch, 04ch, 06fh, 063h, 06bh, 000h, 047h, 06ch, 06fh, 062h, 061h, 06ch, 055h, 06eh, 06ch ; 0x3960
        DB 06fh, 063h, 06bh, 000h, 047h, 06ch, 06fh, 062h, 061h, 06ch, 048h, 061h, 06eh, 064h, 06ch, 065h ; 0x3970
        DB 000h, 046h, 061h, 069h, 06ch, 075h, 072h, 065h, 020h, 074h, 06fh, 020h, 066h, 069h, 06eh, 064h ; 0x3980
        DB 020h, 047h, 06ch, 06fh, 062h, 061h, 06ch, 041h, 06ch, 06ch, 06fh, 063h, 02eh, 02eh, 02eh, 020h ; 0x3990
        DB 069h, 06eh, 020h, 045h, 048h, 049h, 04eh, 053h, 054h, 000h, 046h, 061h, 069h, 06ch, 075h, 072h ; 0x39a0
        DB 065h, 020h, 074h, 06fh, 020h, 066h, 069h, 06eh, 064h, 020h, 047h, 06ch, 06fh, 062h, 061h, 06ch ; 0x39b0
        DB 041h, 06ch, 06ch, 06fh, 063h, 02eh, 02eh, 02eh, 020h, 069h, 06eh, 020h, 045h, 048h, 049h, 04eh ; 0x39c0
        DB 053h, 054h, 000h                            ; 0x39d0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
