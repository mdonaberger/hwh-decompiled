; DGH07CA.ASM - skel43 ord-43 (DGROUP) block 12 zone, [0x07ca,0x0832) = 104 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; DD carriers (all sites ff ff 00 00 loader cells; TLINK emits the POINTER records; the cand DGDDE sites boot-prove
;   the same-OBJ self-DD emission):
;   site 0x07d8 -> (43,0x0832)
;   site 0x07dc -> (43,0x084a)
;   site 0x07e0 -> (43,0x0864)
;   site 0x07e4 -> (43,0x0878)
;   site 0x07e8 -> (43,0x088e)
;   site 0x07ec -> (43,0x08a2)
;   site 0x07f0 -> (43,0x08ba)
;   site 0x07f4 -> (43,0x08ce)
;   site 0x07f8 -> (43,0x08f5)
;   site 0x07fc -> (43,0x090a)
;   site 0x0800 -> (43,0x0922)
;   site 0x0804 -> (43,0x093e)
;   site 0x0808 -> (43,0x0958)
;   site 0x080c -> (43,0x0987)
;   site 0x0810 -> (43,0x09a5)
;   site 0x0814 -> (43,0x09c0)
;   site 0x0818 -> (43,0x09da)
;   site 0x081c -> (43,0x09f3)
;   site 0x0820 -> (43,0x0a0b)
;   site 0x0824 -> (43,0x0a1f)
;   site 0x0828 -> (43,0x0a2f)
;   site 0x082c -> (43,0x0a3e)
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        EXTRN   @Op43_0832$qnv:FAR
        EXTRN   @Op43_084a$qnv:FAR
        EXTRN   @Op43_0864$qnv:FAR
        EXTRN   @Op43_0878$qnv:FAR
        EXTRN   @Op43_088e$qnv:FAR
        EXTRN   @Op43_08a2$qnv:FAR
        EXTRN   @Op43_08ba$qnv:FAR
        EXTRN   @Op43_08ce$qnv:FAR
        EXTRN   @Op43_08f5$qnv:FAR
        EXTRN   @Op43_090a$qnv:FAR
        EXTRN   @Op43_0922$qnv:FAR
        EXTRN   @Op43_093e$qnv:FAR
        EXTRN   @Op43_0958$qnv:FAR
        EXTRN   @Op43_0987$qnv:FAR
        EXTRN   @Op43_09a5$qnv:FAR
        EXTRN   @Op43_09c0$qnv:FAR
        EXTRN   @Op43_09da$qnv:FAR
        EXTRN   @Op43_09f3$qnv:FAR
        EXTRN   @Op43_0a0b$qnv:FAR
        EXTRN   @Op43_0a1f$qnv:FAR
        EXTRN   @Op43_0a2f$qnv:FAR
        EXTRN   @Op43_0a3e$qnv:FAR
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 000h, 000h, 050h, 072h, 069h, 06eh          ; 0x07ca
        DB 074h, 069h, 06eh, 067h, 000h, 000h, 000h, 000h ; 0x07d0
        DD      FAR PTR @Op43_0832$qnv                 ; 0x07d8 -> (43,0x0832) EMITTED
        DD      FAR PTR @Op43_084a$qnv                 ; 0x07dc -> (43,0x084a) EMITTED
        DD      FAR PTR @Op43_0864$qnv                 ; 0x07e0 -> (43,0x0864) EMITTED
        DD      FAR PTR @Op43_0878$qnv                 ; 0x07e4 -> (43,0x0878) EMITTED
        DD      FAR PTR @Op43_088e$qnv                 ; 0x07e8 -> (43,0x088e) EMITTED
        DD      FAR PTR @Op43_08a2$qnv                 ; 0x07ec -> (43,0x08a2) EMITTED
        DD      FAR PTR @Op43_08ba$qnv                 ; 0x07f0 -> (43,0x08ba) EMITTED
        DD      FAR PTR @Op43_08ce$qnv                 ; 0x07f4 -> (43,0x08ce) EMITTED
        DD      FAR PTR @Op43_08f5$qnv                 ; 0x07f8 -> (43,0x08f5) EMITTED
        DD      FAR PTR @Op43_090a$qnv                 ; 0x07fc -> (43,0x090a) EMITTED
        DD      FAR PTR @Op43_0922$qnv                 ; 0x0800 -> (43,0x0922) EMITTED
        DD      FAR PTR @Op43_093e$qnv                 ; 0x0804 -> (43,0x093e) EMITTED
        DD      FAR PTR @Op43_0958$qnv                 ; 0x0808 -> (43,0x0958) EMITTED
        DD      FAR PTR @Op43_0987$qnv                 ; 0x080c -> (43,0x0987) EMITTED
        DD      FAR PTR @Op43_09a5$qnv                 ; 0x0810 -> (43,0x09a5) EMITTED
        DD      FAR PTR @Op43_09c0$qnv                 ; 0x0814 -> (43,0x09c0) EMITTED
        DD      FAR PTR @Op43_09da$qnv                 ; 0x0818 -> (43,0x09da) EMITTED
        DD      FAR PTR @Op43_09f3$qnv                 ; 0x081c -> (43,0x09f3) EMITTED
        DD      FAR PTR @Op43_0a0b$qnv                 ; 0x0820 -> (43,0x0a0b) EMITTED
        DD      FAR PTR @Op43_0a1f$qnv                 ; 0x0824 -> (43,0x0a1f) EMITTED
        DD      FAR PTR @Op43_0a2f$qnv                 ; 0x0828 -> (43,0x0a2f) EMITTED
        DD      FAR PTR @Op43_0a3e$qnv                 ; 0x082c -> (43,0x0a3e) EMITTED
        DB 000h, 000h                                  ; 0x0830
_DATA   ENDS
DGROUP  GROUP _DATA
        END
