; DGH4A36.ASM - skel43 ord-43 (DGROUP) block 47 zone, [0x4a36,0x4a66) = 48 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; DD carriers (all sites ff ff 00 00 loader cells; TLINK emits the POINTER records; the cand DGDDE sites boot-prove
;   the same-OBJ self-DD emission):
;   site 0x4a36 -> (43,0x4a66)
;   site 0x4a3a -> (43,0x4a68)
;   site 0x4a3e -> (43,0x4a69)
;   site 0x4a42 -> (43,0x4a6a)
;   site 0x4a46 -> (43,0x4a6b)
;   site 0x4a4a -> (43,0x4a6c)
;   site 0x4a4e -> (43,0x4a6d)
;   site 0x4a52 -> (43,0x4a6e)
;   site 0x4a56 -> (43,0x4a6f)
;   site 0x4a5a -> (43,0x4a70)
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        EXTRN   @Op43_4a66$qnv:FAR
        EXTRN   @Op43_4a68$qnv:FAR
        EXTRN   @Op43_4a69$qnv:FAR
        EXTRN   @Op43_4a6a$qnv:FAR
        EXTRN   @Op43_4a6b$qnv:FAR
        EXTRN   @Op43_4a6c$qnv:FAR
        EXTRN   @Op43_4a6d$qnv:FAR
        EXTRN   @Op43_4a6e$qnv:FAR
        EXTRN   @Op43_4a6f$qnv:FAR
        EXTRN   @Op43_4a70$qnv:FAR
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DD      FAR PTR @Op43_4a66$qnv                 ; 0x4a36 -> (43,0x4a66) EMITTED
        DD      FAR PTR @Op43_4a68$qnv                 ; 0x4a3a -> (43,0x4a68) EMITTED
        DD      FAR PTR @Op43_4a69$qnv                 ; 0x4a3e -> (43,0x4a69) EMITTED
        DD      FAR PTR @Op43_4a6a$qnv                 ; 0x4a42 -> (43,0x4a6a) EMITTED
        DD      FAR PTR @Op43_4a6b$qnv                 ; 0x4a46 -> (43,0x4a6b) EMITTED
        DD      FAR PTR @Op43_4a6c$qnv                 ; 0x4a4a -> (43,0x4a6c) EMITTED
        DD      FAR PTR @Op43_4a6d$qnv                 ; 0x4a4e -> (43,0x4a6d) EMITTED
        DD      FAR PTR @Op43_4a6e$qnv                 ; 0x4a52 -> (43,0x4a6e) EMITTED
        DD      FAR PTR @Op43_4a6f$qnv                 ; 0x4a56 -> (43,0x4a6f) EMITTED
        DD      FAR PTR @Op43_4a70$qnv                 ; 0x4a5a -> (43,0x4a70) EMITTED
        DB 07fh, 07fh                                  ; 0x4a5e
        DB 07fh, 07fh, 07fh, 07fh, 07fh, 07fh          ; 0x4a60
_DATA   ENDS
DGROUP  GROUP _DATA
        END
