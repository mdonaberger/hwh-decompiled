; DGU467A.ASM - skel43 ord-43 (DGROUP) block 55/56/57i zone, [0x467a,0x46b6) = 60 B of UNLOCK.EXE ord 43, bytes
;   verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; SE-table init zone: 2 foreign far entries (seg 8 0x1484, seg 14 0x65C7) + 2 near + 4 far init entries; class
;   INITDATA per the MAIN16 DG4EB8A law (INITDATA then EXITDATA, RSP-order merge).
; the far-09 entry (site [0x46a6]) is the SETARGV-class RTL member slot: at the rtl cutover its 6 B retire to
;   SETARGV0.OBJ-class (MAIN16 DG4F06X law); until then this whole-band carrier holds the bytes.
; twin shift -2056 vs the HH16 layout (measured sync; byte-verified shared).
; DD carriers (all sites ff ff 00 00 loader cells; TLINK emits the POINTER records; the cand DGDDE sites boot-prove
;   the same-OBJ self-DD emission):
;   site 0x467c -> (8,0x1484)
;   site 0x4682 -> (14,0x65c7)
;   site 0x4694 -> (1,0x3ebe)
;   site 0x469a -> (1,0x3f3c)
;   site 0x46a0 -> (1,0x4120)
;   site 0x46a6 -> (1,0x4aee)
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        EXTRN   @Op14_65c7$qnv:FAR
        EXTRN   @Op1_3ebe$qnv:FAR
        EXTRN   @Op1_3f3c$qnv:FAR
        EXTRN   @Op1_4120$qnv:FAR
        EXTRN   @Op1_4aee$qnv:FAR
        EXTRN   @Op8_1484$qnv:FAR
_INIT_  SEGMENT WORD PUBLIC 'INITDATA'
        DB 001h, 020h                                  ; 0x467a
        DD      FAR PTR @Op8_1484$qnv                  ; 0x467c -> (8,0x1484) EMITTED
        DB 001h, 020h                                  ; 0x4680
        DD      FAR PTR @Op14_65c7$qnv                 ; 0x4682 -> (14,0x65c7) EMITTED
        DB 000h, 002h, 002h, 01dh, 000h, 000h, 000h, 001h, 0f0h, 03dh ; 0x4686
        DB 000h, 000h, 001h, 000h                      ; 0x4690
        DD      FAR PTR @Op1_3ebe$qnv                  ; 0x4694 -> (1,0x3ebe) EMITTED
        DB 001h, 020h                                  ; 0x4698
        DD      FAR PTR @Op1_3f3c$qnv                  ; 0x469a -> (1,0x3f3c) EMITTED
        DB 001h, 014h                                  ; 0x469e
        DD      FAR PTR @Op1_4120$qnv                  ; 0x46a0 -> (1,0x4120) EMITTED
        DB 001h, 009h                                  ; 0x46a4
        DD      FAR PTR @Op1_4aee$qnv                  ; 0x46a6 -> (1,0x4aee) EMITTED
        DB 000h, 002h, 0a0h, 01dh, 000h, 000h          ; 0x46aa
        DB 000h, 001h, 0d7h, 03dh, 000h, 000h          ; 0x46b0
_INIT_  ENDS
DGROUP  GROUP _INIT_
        END
