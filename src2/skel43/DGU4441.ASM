; DGU4441.ASM - skel43 ord-43 (DGROUP) block 50 zone, [0x4441,0x44b6) = 117 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -2030 vs the HH16 layout (measured sync; byte-verified shared).
; DD carriers (all sites ff ff 00 00 loader cells; TLINK emits the POINTER records; the cand DGDDE sites boot-prove
;   the same-OBJ self-DD emission):
;   site 0x4444 -> (1,0x4986)
;   site 0x4448 -> (1,0x4986)
;   site 0x444c -> (1,0x4986)
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        EXTRN   @Op1_4986$qnv:FAR
_DATA   SEGMENT BYTE PUBLIC 'DATA'
        DB 000h, 000h, 000h                            ; 0x4441
        DD      FAR PTR @Op1_4986$qnv                  ; 0x4444 -> (1,0x4986) EMITTED
        DD      FAR PTR @Op1_4986$qnv                  ; 0x4448 -> (1,0x4986) EMITTED
        DD      FAR PTR @Op1_4986$qnv                  ; 0x444c -> (1,0x4986) EMITTED
        DB 000h, 000h, 041h, 062h, 06eh, 06fh, 072h, 06dh, 061h, 06ch, 020h, 070h, 072h, 06fh, 067h, 072h ; 0x4450
        DB 061h, 06dh, 020h, 074h, 065h, 072h, 06dh, 069h, 06eh, 061h, 074h, 069h, 06fh, 06eh, 00dh, 00ah ; 0x4460
        DB 000h, 000h, 000h, 000h, 000h, 000h, 04fh, 075h, 074h, 020h, 06fh, 066h, 020h, 06dh, 065h, 06dh ; 0x4470
        DB 06fh, 072h, 079h, 020h, 069h, 06eh, 020h, 05fh, 073h, 065h, 074h, 061h, 072h, 067h, 076h, 030h ; 0x4480
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4490
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 002h, 004h, 008h, 00bh, 00fh, 016h ; 0x44a0
        DB 000h, 015h, 08ch, 00bh, 000h, 000h          ; 0x44b0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
