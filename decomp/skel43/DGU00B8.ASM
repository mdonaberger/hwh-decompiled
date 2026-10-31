; DGU00B8.ASM - skel43 ord-43 (DGROUP) block 12 zone, [0x00ba,0x0120) = 102 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2); dedup ticket 026-exe-f2-delta (lane F2Delta).
; twin shift -1810 vs the HH16 layout (measured sync; byte-verified shared).
; F2DELTA DEDUP (readout 026, boot-#3 measured): the authored window was [0x00b8,0x0120) = 104 B whose lead
;   `DB 000h,000h` duplicated the CGFail dw that C0W's 138-B _DATA already emits at [0x00b8,0x00ba) - the
;   boot-#3 U first-diff 0x00ba double-emit (readout 020; falsifier record vs [0x00b8,0x0120) stays THIS
;   comment). The lead dw is retired; the cell re-homes to [0x00ba,0x0120) = 102 B. DD fixup sites below are
;   target-true and shift -2 in the OBJ automatically (TASM recomputes site offsets at assembly); the
;   EXTRN/fixup targets (@Op43_XXXX publics in DGU0120+) are unchanged.
; DD carriers (all sites ff ff 00 00 loader cells; TLINK emits the POINTER records; the cand DGDDE sites boot-prove
;   the same-OBJ self-DD emission):
;   site 0x00c6 -> (43,0x0120)
;   site 0x00ca -> (43,0x0138)
;   site 0x00ce -> (43,0x0152)
;   site 0x00d2 -> (43,0x0166)
;   site 0x00d6 -> (43,0x017c)
;   site 0x00da -> (43,0x0190)
;   site 0x00de -> (43,0x01a8)
;   site 0x00e2 -> (43,0x01bc)
;   site 0x00e6 -> (43,0x01e3)
;   site 0x00ea -> (43,0x01f8)
;   site 0x00ee -> (43,0x0210)
;   site 0x00f2 -> (43,0x022c)
;   site 0x00f6 -> (43,0x0246)
;   site 0x00fa -> (43,0x0275)
;   site 0x00fe -> (43,0x0293)
;   site 0x0102 -> (43,0x02ae)
;   site 0x0106 -> (43,0x02c8)
;   site 0x010a -> (43,0x02e1)
;   site 0x010e -> (43,0x02f9)
;   site 0x0112 -> (43,0x030d)
;   site 0x0116 -> (43,0x031d)
;   site 0x011a -> (43,0x032c)
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        EXTRN   @Op43_0120$qnv:FAR
        EXTRN   @Op43_0138$qnv:FAR
        EXTRN   @Op43_0152$qnv:FAR
        EXTRN   @Op43_0166$qnv:FAR
        EXTRN   @Op43_017c$qnv:FAR
        EXTRN   @Op43_0190$qnv:FAR
        EXTRN   @Op43_01a8$qnv:FAR
        EXTRN   @Op43_01bc$qnv:FAR
        EXTRN   @Op43_01e3$qnv:FAR
        EXTRN   @Op43_01f8$qnv:FAR
        EXTRN   @Op43_0210$qnv:FAR
        EXTRN   @Op43_022c$qnv:FAR
        EXTRN   @Op43_0246$qnv:FAR
        EXTRN   @Op43_0275$qnv:FAR
        EXTRN   @Op43_0293$qnv:FAR
        EXTRN   @Op43_02ae$qnv:FAR
        EXTRN   @Op43_02c8$qnv:FAR
        EXTRN   @Op43_02e1$qnv:FAR
        EXTRN   @Op43_02f9$qnv:FAR
        EXTRN   @Op43_030d$qnv:FAR
        EXTRN   @Op43_031d$qnv:FAR
        EXTRN   @Op43_032c$qnv:FAR
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 050h, 072h, 069h, 06eh, 074h, 069h          ; 0x00ba
        DB 06eh, 067h, 000h, 000h, 000h, 000h          ; 0x00c0
        DD      FAR PTR @Op43_0120$qnv                 ; 0x00c6 -> (43,0x0120) EMITTED
        DD      FAR PTR @Op43_0138$qnv                 ; 0x00ca -> (43,0x0138) EMITTED
        DD      FAR PTR @Op43_0152$qnv                 ; 0x00ce -> (43,0x0152) EMITTED
        DD      FAR PTR @Op43_0166$qnv                 ; 0x00d2 -> (43,0x0166) EMITTED
        DD      FAR PTR @Op43_017c$qnv                 ; 0x00d6 -> (43,0x017c) EMITTED
        DD      FAR PTR @Op43_0190$qnv                 ; 0x00da -> (43,0x0190) EMITTED
        DD      FAR PTR @Op43_01a8$qnv                 ; 0x00de -> (43,0x01a8) EMITTED
        DD      FAR PTR @Op43_01bc$qnv                 ; 0x00e2 -> (43,0x01bc) EMITTED
        DD      FAR PTR @Op43_01e3$qnv                 ; 0x00e6 -> (43,0x01e3) EMITTED
        DD      FAR PTR @Op43_01f8$qnv                 ; 0x00ea -> (43,0x01f8) EMITTED
        DD      FAR PTR @Op43_0210$qnv                 ; 0x00ee -> (43,0x0210) EMITTED
        DD      FAR PTR @Op43_022c$qnv                 ; 0x00f2 -> (43,0x022c) EMITTED
        DD      FAR PTR @Op43_0246$qnv                 ; 0x00f6 -> (43,0x0246) EMITTED
        DD      FAR PTR @Op43_0275$qnv                 ; 0x00fa -> (43,0x0275) EMITTED
        DD      FAR PTR @Op43_0293$qnv                 ; 0x00fe -> (43,0x0293) EMITTED
        DD      FAR PTR @Op43_02ae$qnv                 ; 0x0102 -> (43,0x02ae) EMITTED
        DD      FAR PTR @Op43_02c8$qnv                 ; 0x0106 -> (43,0x02c8) EMITTED
        DD      FAR PTR @Op43_02e1$qnv                 ; 0x010a -> (43,0x02e1) EMITTED
        DD      FAR PTR @Op43_02f9$qnv                 ; 0x010e -> (43,0x02f9) EMITTED
        DD      FAR PTR @Op43_030d$qnv                 ; 0x0112 -> (43,0x030d) EMITTED
        DD      FAR PTR @Op43_031d$qnv                 ; 0x0116 -> (43,0x031d) EMITTED
        DD      FAR PTR @Op43_032c$qnv                 ; 0x011a -> (43,0x032c) EMITTED
        DB 000h, 000h                                  ; 0x011e
_DATA   ENDS
DGROUP  GROUP _DATA
        END
