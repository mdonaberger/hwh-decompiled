; DGU4248.ASM - skel43 ord-43 (DGROUP) block 47 zone, [0x4248,0x4278) = 48 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -2030 vs the HH16 layout (measured sync; byte-verified shared).
; DD carriers (all sites ff ff 00 00 loader cells; TLINK emits the POINTER records; the cand DGDDE sites boot-prove
;   the same-OBJ self-DD emission):
;   site 0x4248 -> (43,0x4278)
;   site 0x424c -> (43,0x427a)
;   site 0x4250 -> (43,0x427b)
;   site 0x4254 -> (43,0x427c)
;   site 0x4258 -> (43,0x427d)
;   site 0x425c -> (43,0x427e)
;   site 0x4260 -> (43,0x427f)
;   site 0x4264 -> (43,0x4280)
;   site 0x4268 -> (43,0x4281)
;   site 0x426c -> (43,0x4282)
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        EXTRN   @Op43_4278$qnv:FAR
        EXTRN   @Op43_427a$qnv:FAR
        EXTRN   @Op43_427b$qnv:FAR
        EXTRN   @Op43_427c$qnv:FAR
        EXTRN   @Op43_427d$qnv:FAR
        EXTRN   @Op43_427e$qnv:FAR
        EXTRN   @Op43_427f$qnv:FAR
        EXTRN   @Op43_4280$qnv:FAR
        EXTRN   @Op43_4281$qnv:FAR
        EXTRN   @Op43_4282$qnv:FAR
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DD      FAR PTR @Op43_4278$qnv                 ; 0x4248 -> (43,0x4278) EMITTED
        DD      FAR PTR @Op43_427a$qnv                 ; 0x424c -> (43,0x427a) EMITTED
        DD      FAR PTR @Op43_427b$qnv                 ; 0x4250 -> (43,0x427b) EMITTED
        DD      FAR PTR @Op43_427c$qnv                 ; 0x4254 -> (43,0x427c) EMITTED
        DD      FAR PTR @Op43_427d$qnv                 ; 0x4258 -> (43,0x427d) EMITTED
        DD      FAR PTR @Op43_427e$qnv                 ; 0x425c -> (43,0x427e) EMITTED
        DD      FAR PTR @Op43_427f$qnv                 ; 0x4260 -> (43,0x427f) EMITTED
        DD      FAR PTR @Op43_4280$qnv                 ; 0x4264 -> (43,0x4280) EMITTED
        DD      FAR PTR @Op43_4281$qnv                 ; 0x4268 -> (43,0x4281) EMITTED
        DD      FAR PTR @Op43_4282$qnv                 ; 0x426c -> (43,0x4282) EMITTED
        DB 07fh, 07fh, 07fh, 07fh, 07fh, 07fh, 07fh, 07fh ; 0x4270
_DATA   ENDS
DGROUP  GROUP _DATA
        END
