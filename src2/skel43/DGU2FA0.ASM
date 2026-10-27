; DGU2FA0.ASM - skel43 ord-43 (DGROUP) block 35a zone, [0x2fa0,0x2fd4) = 52 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -7906 vs the HH16 layout (measured sync; byte-verified shared).
; DD carriers (all sites ff ff 00 00 loader cells; TLINK emits the POINTER records; the cand DGDDE sites boot-prove
;   the same-OBJ self-DD emission):
;   site 0x2fce -> (43,0x2fd4)
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        EXTRN   @Op43_2fd4$qnv:FAR
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 073h, 074h, 06fh, 070h, 04dh, 061h, 073h, 06bh, 020h, 06eh, 06fh, 074h, 020h, 069h, 06dh, 070h ; 0x2fa0
        DB 06ch, 065h, 06dh, 065h, 06eh, 074h, 065h, 064h, 000h, 046h, 06ch, 075h, 073h, 068h, 045h, 076h ; 0x2fb0
        DB 065h, 06eh, 074h, 073h, 000h, 000h, 020h, 000h, 011h, 000h, 012h, 000h, 042h, 000h ; 0x2fc0
        DD      FAR PTR @Op43_2fd4$qnv                 ; 0x2fce -> (43,0x2fd4) EMITTED
        DB 05ch, 000h                                  ; 0x2fd2
_DATA   ENDS
DGROUP  GROUP _DATA
        END
