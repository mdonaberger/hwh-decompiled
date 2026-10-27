; DGU0AEE.ASM - skel43 ord-43 (DGROUP) block 19a zone, [0x0aee,0x0c70) = 386 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -17300 vs the HH16 layout (measured sync; byte-verified shared).
; DD carriers (all sites ff ff 00 00 loader cells; TLINK emits the POINTER records; the cand DGDDE sites boot-prove
;   the same-OBJ self-DD emission):
;   site 0x0c66 -> (43,0x0c78)
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        EXTRN   @Op43_0c78$qnv:FAR
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 046h, 061h                                  ; 0x0aee
        DB 069h, 06ch, 075h, 072h, 065h, 020h, 077h, 069h, 074h, 068h, 020h, 06eh, 06fh, 020h, 063h, 061h ; 0x0af0
        DB 074h, 063h, 068h, 020h, 062h, 06ch, 06fh, 063h, 06bh, 020h, 061h, 063h, 074h, 069h, 076h, 065h ; 0x0b00
        DB 000h, 046h, 061h, 069h, 06ch, 075h, 072h, 065h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0b10
        DB 058h, 000h, 00dh, 000h, 001h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 072h, 06fh, 074h, 061h ; 0x0b20
        DB 074h, 065h, 043h, 075h, 072h, 073h, 06fh, 072h, 000h, 064h, 072h, 061h, 067h, 043h, 075h, 072h ; 0x0b30
        DB 073h, 06fh, 072h, 000h, 030h, 031h, 032h, 033h, 034h, 035h, 036h, 037h, 038h, 039h, 041h, 042h ; 0x0b40
        DB 043h, 044h, 045h, 046h, 069h, 064h, 025h, 068h, 064h, 000h, 000h, 000h, 041h, 073h, 073h, 065h ; 0x0b50
        DB 072h, 074h, 020h, 046h, 061h, 069h, 06ch, 065h, 064h, 03ah, 020h, 04ch, 069h, 06eh, 065h, 020h ; 0x0b60
        DB 025h, 064h, 020h, 069h, 06eh, 020h, 025h, 073h, 020h, 028h, 025h, 073h, 029h, 00ah, 00dh, 000h ; 0x0b70
        DB 062h, 061h, 064h, 020h, 072h, 065h, 067h, 069h, 06fh, 06eh, 000h, 053h, 063h, 061h, 06eh, 052h ; 0x0b80
        DB 067h, 06eh, 052h, 065h, 063h, 074h, 073h, 02eh, 031h, 000h, 062h, 061h, 064h, 020h, 072h, 065h ; 0x0b90
        DB 067h, 069h, 06fh, 06eh, 000h, 053h, 063h, 061h, 06eh, 052h, 067h, 06eh, 052h, 065h, 063h, 074h ; 0x0ba0
        DB 073h, 02eh, 032h, 000h, 062h, 061h, 064h, 020h, 072h, 065h, 067h, 069h, 06fh, 06eh, 000h, 053h ; 0x0bb0
        DB 063h, 061h, 06eh, 052h, 067h, 06eh, 052h, 065h, 063h, 074h, 073h, 02eh, 033h, 000h, 062h, 061h ; 0x0bc0
        DB 064h, 020h, 072h, 065h, 067h, 069h, 06fh, 06eh, 000h, 053h, 063h, 061h, 06eh, 052h, 067h, 06eh ; 0x0bd0
        DB 052h, 065h, 063h, 074h, 073h, 02eh, 034h, 000h, 072h, 065h, 067h, 069h, 06fh, 06eh, 020h, 06fh ; 0x0be0
        DB 076h, 065h, 072h, 066h, 06ch, 06fh, 077h, 000h, 053h, 063h, 061h, 06eh, 052h, 067h, 06eh, 052h ; 0x0bf0
        DB 065h, 063h, 074h, 073h, 000h, 000h, 000h, 000h, 000h, 000h, 004h, 000h, 000h, 000h, 000h, 000h ; 0x0c00
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 00dh, 000h, 000h ; 0x0c10
        DB 000h, 000h, 000h, 000h, 04dh, 069h, 073h, 073h, 069h, 06eh, 067h, 041h, 070h, 069h, 03ah, 000h ; 0x0c20
        DB 043h, 061h, 06ch, 06ch, 020h, 074h, 06fh, 020h, 06eh, 075h, 06ch, 06ch, 020h, 065h, 06eh, 067h ; 0x0c30
        DB 069h, 06eh, 065h, 020h, 061h, 070h, 069h, 02eh, 000h, 043h, 061h, 06ch, 06ch, 020h, 074h, 06fh ; 0x0c40
        DB 020h, 06eh, 075h, 06ch, 06ch, 020h, 065h, 06eh, 067h, 069h, 06eh, 065h, 020h, 061h, 070h, 069h ; 0x0c50
        DB 02eh, 000h, 000h, 000h, 000h, 000h          ; 0x0c60
        DD      FAR PTR @Op43_0c78$qnv                 ; 0x0c66 -> (43,0x0c78) EMITTED
        DB 000h, 000h, 000h, 000h, 02eh, 072h          ; 0x0c6a
_DATA   ENDS
DGROUP  GROUP _DATA
        END
