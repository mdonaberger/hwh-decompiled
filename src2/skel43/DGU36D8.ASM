; DGU36D8.ASM - skel43 ord-43 (DGROUP) block 38a zone, [0x36d8,0x36f0) = 24 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -6058 vs the HH16 layout (measured sync; byte-verified shared).
; DD carriers (all sites ff ff 00 00 loader cells; TLINK emits the POINTER records; the cand DGDDE sites boot-prove
;   the same-OBJ self-DD emission):
;   site 0x36d8 -> (43,0x36f0)
;   site 0x36dc -> (43,0x36f7)
;   site 0x36e0 -> (43,0x36fc)
;   site 0x36e4 -> (43,0x3705)
;   site 0x36e8 -> (43,0x370f)
;   site 0x36ec -> (43,0x3715)
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        EXTRN   @Op43_36f0$qnv:FAR
        EXTRN   @Op43_36f7$qnv:FAR
        EXTRN   @Op43_36fc$qnv:FAR
        EXTRN   @Op43_3705$qnv:FAR
        EXTRN   @Op43_370f$qnv:FAR
        EXTRN   @Op43_3715$qnv:FAR
_DATA   SEGMENT BYTE PUBLIC 'DATA'
        DD      FAR PTR @Op43_36f0$qnv                 ; 0x36d8 -> (43,0x36f0) EMITTED
        DD      FAR PTR @Op43_36f7$qnv                 ; 0x36dc -> (43,0x36f7) EMITTED
        DD      FAR PTR @Op43_36fc$qnv                 ; 0x36e0 -> (43,0x36fc) EMITTED
        DD      FAR PTR @Op43_3705$qnv                 ; 0x36e4 -> (43,0x3705) EMITTED
        DD      FAR PTR @Op43_370f$qnv                 ; 0x36e8 -> (43,0x370f) EMITTED
        DD      FAR PTR @Op43_3715$qnv                 ; 0x36ec -> (43,0x3715) EMITTED
_DATA   ENDS
DGROUP  GROUP _DATA
        END
