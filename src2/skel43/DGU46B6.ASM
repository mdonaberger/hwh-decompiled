; DGU46B6.ASM - skel43 ord-43 (DGROUP) block 57x zone, [0x46b6,0x46c8) = 18 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; SE-table exit zone: 3 far exit entries + the loader-cell lead pair; class EXITDATA.
; twin shift -1996 vs the HH16 layout (measured sync; byte-verified shared).
; DD carriers (all sites ff ff 00 00 loader cells; TLINK emits the POINTER records; the cand DGDDE sites boot-prove
;   the same-OBJ self-DD emission):
;   site 0x46b8 -> (1,0x3f95)
;   site 0x46be -> (1,0x4134)
;   site 0x46c4 -> (1,0x4b29)
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        EXTRN   @Op1_3f95$qnv:FAR
        EXTRN   @Op1_4134$qnv:FAR
        EXTRN   @Op1_4b29$qnv:FAR
_EXIT_  SEGMENT WORD PUBLIC 'EXITDATA'
        DB 001h, 020h                                  ; 0x46b6
        DD      FAR PTR @Op1_3f95$qnv                  ; 0x46b8 -> (1,0x3f95) EMITTED
        DB 001h, 014h                                  ; 0x46bc
        DD      FAR PTR @Op1_4134$qnv                  ; 0x46be -> (1,0x4134) EMITTED
        DB 001h, 002h                                  ; 0x46c2
        DD      FAR PTR @Op1_4b29$qnv                  ; 0x46c4 -> (1,0x4b29) EMITTED
_EXIT_  ENDS
DGROUP  GROUP _EXIT_
        END
