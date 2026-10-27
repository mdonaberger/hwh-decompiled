; DGH4758.ASM - skel43 ord-43 (DGROUP) block 44 zone, [0x4758,0x4818) = 192 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; DD carriers (all sites ff ff 00 00 loader cells; TLINK emits the POINTER records; the cand DGDDE sites boot-prove
;   the same-OBJ self-DD emission):
;   site 0x4758 -> (43,0x481a)
;   site 0x475c -> (43,0x4822)
;   site 0x4760 -> (43,0x483a)
;   site 0x4764 -> (43,0x4854)
;   site 0x4768 -> (43,0x4863)
;   site 0x476c -> (43,0x4877)
;   site 0x4770 -> (43,0x4889)
;   site 0x4774 -> (43,0x4899)
;   site 0x4778 -> (43,0x48ae)
;   site 0x477c -> (43,0x48c0)
;   site 0x4780 -> (43,0x48dd)
;   site 0x4784 -> (43,0x48f1)
;   site 0x4788 -> (43,0x4900)
;   site 0x478c -> (43,0x4914)
;   site 0x4790 -> (43,0x4921)
;   site 0x4794 -> (43,0x4922)
;   site 0x4798 -> (43,0x4931)
;   site 0x479c -> (43,0x4957)
;   site 0x47a0 -> (43,0x4967)
;   site 0x47a4 -> (43,0x4975)
;   site 0x47a8 -> (43,0x4986)
;   site 0x47ac -> (43,0x4997)
;   site 0x47b0 -> (43,0x49a9)
;   site 0x47b4 -> (43,0x49bb)
;   site 0x47b8 -> (43,0x49bc)
;   site 0x47bc -> (43,0x49bd)
;   site 0x47c0 -> (43,0x49be)
;   site 0x47c4 -> (43,0x49bf)
;   site 0x47c8 -> (43,0x49c0)
;   site 0x47cc -> (43,0x49c1)
;   site 0x47d0 -> (43,0x49c2)
;   site 0x47d4 -> (43,0x49c3)
;   site 0x47d8 -> (43,0x49c4)
;   site 0x47dc -> (43,0x49c5)
;   site 0x47e0 -> (43,0x49d3)
;   site 0x47e4 -> (43,0x49e4)
;   site 0x47e8 -> (43,0x49f8)
;   site 0x47ec -> (43,0x4a0a)
;   site 0x47f0 -> (43,0x4a0b)
;   site 0x47f4 -> (43,0x4a0c)
;   site 0x47f8 -> (43,0x4a0d)
;   site 0x47fc -> (43,0x4a0e)
;   site 0x4800 -> (43,0x4a0f)
;   site 0x4804 -> (43,0x4a10)
;   site 0x4808 -> (43,0x4a11)
;   site 0x480c -> (43,0x4a12)
;   site 0x4810 -> (43,0x4a13)
;   site 0x4814 -> (43,0x4a14)
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        EXTRN   @Op43_481a$qnv:FAR
        EXTRN   @Op43_4822$qnv:FAR
        EXTRN   @Op43_483a$qnv:FAR
        EXTRN   @Op43_4854$qnv:FAR
        EXTRN   @Op43_4863$qnv:FAR
        EXTRN   @Op43_4877$qnv:FAR
        EXTRN   @Op43_4889$qnv:FAR
        EXTRN   @Op43_4899$qnv:FAR
        EXTRN   @Op43_48ae$qnv:FAR
        EXTRN   @Op43_48c0$qnv:FAR
        EXTRN   @Op43_48dd$qnv:FAR
        EXTRN   @Op43_48f1$qnv:FAR
        EXTRN   @Op43_4900$qnv:FAR
        EXTRN   @Op43_4914$qnv:FAR
        EXTRN   @Op43_4921$qnv:FAR
        EXTRN   @Op43_4922$qnv:FAR
        EXTRN   @Op43_4931$qnv:FAR
        EXTRN   @Op43_4957$qnv:FAR
        EXTRN   @Op43_4967$qnv:FAR
        EXTRN   @Op43_4975$qnv:FAR
        EXTRN   @Op43_4986$qnv:FAR
        EXTRN   @Op43_4997$qnv:FAR
        EXTRN   @Op43_49a9$qnv:FAR
        EXTRN   @Op43_49bb$qnv:FAR
        EXTRN   @Op43_49bc$qnv:FAR
        EXTRN   @Op43_49bd$qnv:FAR
        EXTRN   @Op43_49be$qnv:FAR
        EXTRN   @Op43_49bf$qnv:FAR
        EXTRN   @Op43_49c0$qnv:FAR
        EXTRN   @Op43_49c1$qnv:FAR
        EXTRN   @Op43_49c2$qnv:FAR
        EXTRN   @Op43_49c3$qnv:FAR
        EXTRN   @Op43_49c4$qnv:FAR
        EXTRN   @Op43_49c5$qnv:FAR
        EXTRN   @Op43_49d3$qnv:FAR
        EXTRN   @Op43_49e4$qnv:FAR
        EXTRN   @Op43_49f8$qnv:FAR
        EXTRN   @Op43_4a0a$qnv:FAR
        EXTRN   @Op43_4a0b$qnv:FAR
        EXTRN   @Op43_4a0c$qnv:FAR
        EXTRN   @Op43_4a0d$qnv:FAR
        EXTRN   @Op43_4a0e$qnv:FAR
        EXTRN   @Op43_4a0f$qnv:FAR
        EXTRN   @Op43_4a10$qnv:FAR
        EXTRN   @Op43_4a11$qnv:FAR
        EXTRN   @Op43_4a12$qnv:FAR
        EXTRN   @Op43_4a13$qnv:FAR
        EXTRN   @Op43_4a14$qnv:FAR
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DD      FAR PTR @Op43_481a$qnv                 ; 0x4758 -> (43,0x481a) EMITTED
        DD      FAR PTR @Op43_4822$qnv                 ; 0x475c -> (43,0x4822) EMITTED
        DD      FAR PTR @Op43_483a$qnv                 ; 0x4760 -> (43,0x483a) EMITTED
        DD      FAR PTR @Op43_4854$qnv                 ; 0x4764 -> (43,0x4854) EMITTED
        DD      FAR PTR @Op43_4863$qnv                 ; 0x4768 -> (43,0x4863) EMITTED
        DD      FAR PTR @Op43_4877$qnv                 ; 0x476c -> (43,0x4877) EMITTED
        DD      FAR PTR @Op43_4889$qnv                 ; 0x4770 -> (43,0x4889) EMITTED
        DD      FAR PTR @Op43_4899$qnv                 ; 0x4774 -> (43,0x4899) EMITTED
        DD      FAR PTR @Op43_48ae$qnv                 ; 0x4778 -> (43,0x48ae) EMITTED
        DD      FAR PTR @Op43_48c0$qnv                 ; 0x477c -> (43,0x48c0) EMITTED
        DD      FAR PTR @Op43_48dd$qnv                 ; 0x4780 -> (43,0x48dd) EMITTED
        DD      FAR PTR @Op43_48f1$qnv                 ; 0x4784 -> (43,0x48f1) EMITTED
        DD      FAR PTR @Op43_4900$qnv                 ; 0x4788 -> (43,0x4900) EMITTED
        DD      FAR PTR @Op43_4914$qnv                 ; 0x478c -> (43,0x4914) EMITTED
        DD      FAR PTR @Op43_4921$qnv                 ; 0x4790 -> (43,0x4921) EMITTED
        DD      FAR PTR @Op43_4922$qnv                 ; 0x4794 -> (43,0x4922) EMITTED
        DD      FAR PTR @Op43_4931$qnv                 ; 0x4798 -> (43,0x4931) EMITTED
        DD      FAR PTR @Op43_4957$qnv                 ; 0x479c -> (43,0x4957) EMITTED
        DD      FAR PTR @Op43_4967$qnv                 ; 0x47a0 -> (43,0x4967) EMITTED
        DD      FAR PTR @Op43_4975$qnv                 ; 0x47a4 -> (43,0x4975) EMITTED
        DD      FAR PTR @Op43_4986$qnv                 ; 0x47a8 -> (43,0x4986) EMITTED
        DD      FAR PTR @Op43_4997$qnv                 ; 0x47ac -> (43,0x4997) EMITTED
        DD      FAR PTR @Op43_49a9$qnv                 ; 0x47b0 -> (43,0x49a9) EMITTED
        DD      FAR PTR @Op43_49bb$qnv                 ; 0x47b4 -> (43,0x49bb) EMITTED
        DD      FAR PTR @Op43_49bc$qnv                 ; 0x47b8 -> (43,0x49bc) EMITTED
        DD      FAR PTR @Op43_49bd$qnv                 ; 0x47bc -> (43,0x49bd) EMITTED
        DD      FAR PTR @Op43_49be$qnv                 ; 0x47c0 -> (43,0x49be) EMITTED
        DD      FAR PTR @Op43_49bf$qnv                 ; 0x47c4 -> (43,0x49bf) EMITTED
        DD      FAR PTR @Op43_49c0$qnv                 ; 0x47c8 -> (43,0x49c0) EMITTED
        DD      FAR PTR @Op43_49c1$qnv                 ; 0x47cc -> (43,0x49c1) EMITTED
        DD      FAR PTR @Op43_49c2$qnv                 ; 0x47d0 -> (43,0x49c2) EMITTED
        DD      FAR PTR @Op43_49c3$qnv                 ; 0x47d4 -> (43,0x49c3) EMITTED
        DD      FAR PTR @Op43_49c4$qnv                 ; 0x47d8 -> (43,0x49c4) EMITTED
        DD      FAR PTR @Op43_49c5$qnv                 ; 0x47dc -> (43,0x49c5) EMITTED
        DD      FAR PTR @Op43_49d3$qnv                 ; 0x47e0 -> (43,0x49d3) EMITTED
        DD      FAR PTR @Op43_49e4$qnv                 ; 0x47e4 -> (43,0x49e4) EMITTED
        DD      FAR PTR @Op43_49f8$qnv                 ; 0x47e8 -> (43,0x49f8) EMITTED
        DD      FAR PTR @Op43_4a0a$qnv                 ; 0x47ec -> (43,0x4a0a) EMITTED
        DD      FAR PTR @Op43_4a0b$qnv                 ; 0x47f0 -> (43,0x4a0b) EMITTED
        DD      FAR PTR @Op43_4a0c$qnv                 ; 0x47f4 -> (43,0x4a0c) EMITTED
        DD      FAR PTR @Op43_4a0d$qnv                 ; 0x47f8 -> (43,0x4a0d) EMITTED
        DD      FAR PTR @Op43_4a0e$qnv                 ; 0x47fc -> (43,0x4a0e) EMITTED
        DD      FAR PTR @Op43_4a0f$qnv                 ; 0x4800 -> (43,0x4a0f) EMITTED
        DD      FAR PTR @Op43_4a10$qnv                 ; 0x4804 -> (43,0x4a10) EMITTED
        DD      FAR PTR @Op43_4a11$qnv                 ; 0x4808 -> (43,0x4a11) EMITTED
        DD      FAR PTR @Op43_4a12$qnv                 ; 0x480c -> (43,0x4a12) EMITTED
        DD      FAR PTR @Op43_4a13$qnv                 ; 0x4810 -> (43,0x4a13) EMITTED
        DD      FAR PTR @Op43_4a14$qnv                 ; 0x4814 -> (43,0x4a14) EMITTED
_DATA   ENDS
DGROUP  GROUP _DATA
        END
