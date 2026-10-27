; DGU3F6A.ASM - skel43 ord-43 (DGROUP) block 44 zone, [0x3f6a,0x402a) = 192 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -2030 vs the HH16 layout (measured sync; byte-verified shared).
; DD carriers (all sites ff ff 00 00 loader cells; TLINK emits the POINTER records; the cand DGDDE sites boot-prove
;   the same-OBJ self-DD emission):
;   site 0x3f6a -> (43,0x402c)
;   site 0x3f6e -> (43,0x4034)
;   site 0x3f72 -> (43,0x404c)
;   site 0x3f76 -> (43,0x4066)
;   site 0x3f7a -> (43,0x4075)
;   site 0x3f7e -> (43,0x4089)
;   site 0x3f82 -> (43,0x409b)
;   site 0x3f86 -> (43,0x40ab)
;   site 0x3f8a -> (43,0x40c0)
;   site 0x3f8e -> (43,0x40d2)
;   site 0x3f92 -> (43,0x40ef)
;   site 0x3f96 -> (43,0x4103)
;   site 0x3f9a -> (43,0x4112)
;   site 0x3f9e -> (43,0x4126)
;   site 0x3fa2 -> (43,0x4133)
;   site 0x3fa6 -> (43,0x4134)
;   site 0x3faa -> (43,0x4143)
;   site 0x3fae -> (43,0x4169)
;   site 0x3fb2 -> (43,0x4179)
;   site 0x3fb6 -> (43,0x4187)
;   site 0x3fba -> (43,0x4198)
;   site 0x3fbe -> (43,0x41a9)
;   site 0x3fc2 -> (43,0x41bb)
;   site 0x3fc6 -> (43,0x41cd)
;   site 0x3fca -> (43,0x41ce)
;   site 0x3fce -> (43,0x41cf)
;   site 0x3fd2 -> (43,0x41d0)
;   site 0x3fd6 -> (43,0x41d1)
;   site 0x3fda -> (43,0x41d2)
;   site 0x3fde -> (43,0x41d3)
;   site 0x3fe2 -> (43,0x41d4)
;   site 0x3fe6 -> (43,0x41d5)
;   site 0x3fea -> (43,0x41d6)
;   site 0x3fee -> (43,0x41d7)
;   site 0x3ff2 -> (43,0x41e5)
;   site 0x3ff6 -> (43,0x41f6)
;   site 0x3ffa -> (43,0x420a)
;   site 0x3ffe -> (43,0x421c)
;   site 0x4002 -> (43,0x421d)
;   site 0x4006 -> (43,0x421e)
;   site 0x400a -> (43,0x421f)
;   site 0x400e -> (43,0x4220)
;   site 0x4012 -> (43,0x4221)
;   site 0x4016 -> (43,0x4222)
;   site 0x401a -> (43,0x4223)
;   site 0x401e -> (43,0x4224)
;   site 0x4022 -> (43,0x4225)
;   site 0x4026 -> (43,0x4226)
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        EXTRN   @Op43_402c$qnv:FAR
        EXTRN   @Op43_4034$qnv:FAR
        EXTRN   @Op43_404c$qnv:FAR
        EXTRN   @Op43_4066$qnv:FAR
        EXTRN   @Op43_4075$qnv:FAR
        EXTRN   @Op43_4089$qnv:FAR
        EXTRN   @Op43_409b$qnv:FAR
        EXTRN   @Op43_40ab$qnv:FAR
        EXTRN   @Op43_40c0$qnv:FAR
        EXTRN   @Op43_40d2$qnv:FAR
        EXTRN   @Op43_40ef$qnv:FAR
        EXTRN   @Op43_4103$qnv:FAR
        EXTRN   @Op43_4112$qnv:FAR
        EXTRN   @Op43_4126$qnv:FAR
        EXTRN   @Op43_4133$qnv:FAR
        EXTRN   @Op43_4134$qnv:FAR
        EXTRN   @Op43_4143$qnv:FAR
        EXTRN   @Op43_4169$qnv:FAR
        EXTRN   @Op43_4179$qnv:FAR
        EXTRN   @Op43_4187$qnv:FAR
        EXTRN   @Op43_4198$qnv:FAR
        EXTRN   @Op43_41a9$qnv:FAR
        EXTRN   @Op43_41bb$qnv:FAR
        EXTRN   @Op43_41cd$qnv:FAR
        EXTRN   @Op43_41ce$qnv:FAR
        EXTRN   @Op43_41cf$qnv:FAR
        EXTRN   @Op43_41d0$qnv:FAR
        EXTRN   @Op43_41d1$qnv:FAR
        EXTRN   @Op43_41d2$qnv:FAR
        EXTRN   @Op43_41d3$qnv:FAR
        EXTRN   @Op43_41d4$qnv:FAR
        EXTRN   @Op43_41d5$qnv:FAR
        EXTRN   @Op43_41d6$qnv:FAR
        EXTRN   @Op43_41d7$qnv:FAR
        EXTRN   @Op43_41e5$qnv:FAR
        EXTRN   @Op43_41f6$qnv:FAR
        EXTRN   @Op43_420a$qnv:FAR
        EXTRN   @Op43_421c$qnv:FAR
        EXTRN   @Op43_421d$qnv:FAR
        EXTRN   @Op43_421e$qnv:FAR
        EXTRN   @Op43_421f$qnv:FAR
        EXTRN   @Op43_4220$qnv:FAR
        EXTRN   @Op43_4221$qnv:FAR
        EXTRN   @Op43_4222$qnv:FAR
        EXTRN   @Op43_4223$qnv:FAR
        EXTRN   @Op43_4224$qnv:FAR
        EXTRN   @Op43_4225$qnv:FAR
        EXTRN   @Op43_4226$qnv:FAR
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DD      FAR PTR @Op43_402c$qnv                 ; 0x3f6a -> (43,0x402c) EMITTED
        DD      FAR PTR @Op43_4034$qnv                 ; 0x3f6e -> (43,0x4034) EMITTED
        DD      FAR PTR @Op43_404c$qnv                 ; 0x3f72 -> (43,0x404c) EMITTED
        DD      FAR PTR @Op43_4066$qnv                 ; 0x3f76 -> (43,0x4066) EMITTED
        DD      FAR PTR @Op43_4075$qnv                 ; 0x3f7a -> (43,0x4075) EMITTED
        DD      FAR PTR @Op43_4089$qnv                 ; 0x3f7e -> (43,0x4089) EMITTED
        DD      FAR PTR @Op43_409b$qnv                 ; 0x3f82 -> (43,0x409b) EMITTED
        DD      FAR PTR @Op43_40ab$qnv                 ; 0x3f86 -> (43,0x40ab) EMITTED
        DD      FAR PTR @Op43_40c0$qnv                 ; 0x3f8a -> (43,0x40c0) EMITTED
        DD      FAR PTR @Op43_40d2$qnv                 ; 0x3f8e -> (43,0x40d2) EMITTED
        DD      FAR PTR @Op43_40ef$qnv                 ; 0x3f92 -> (43,0x40ef) EMITTED
        DD      FAR PTR @Op43_4103$qnv                 ; 0x3f96 -> (43,0x4103) EMITTED
        DD      FAR PTR @Op43_4112$qnv                 ; 0x3f9a -> (43,0x4112) EMITTED
        DD      FAR PTR @Op43_4126$qnv                 ; 0x3f9e -> (43,0x4126) EMITTED
        DD      FAR PTR @Op43_4133$qnv                 ; 0x3fa2 -> (43,0x4133) EMITTED
        DD      FAR PTR @Op43_4134$qnv                 ; 0x3fa6 -> (43,0x4134) EMITTED
        DD      FAR PTR @Op43_4143$qnv                 ; 0x3faa -> (43,0x4143) EMITTED
        DD      FAR PTR @Op43_4169$qnv                 ; 0x3fae -> (43,0x4169) EMITTED
        DD      FAR PTR @Op43_4179$qnv                 ; 0x3fb2 -> (43,0x4179) EMITTED
        DD      FAR PTR @Op43_4187$qnv                 ; 0x3fb6 -> (43,0x4187) EMITTED
        DD      FAR PTR @Op43_4198$qnv                 ; 0x3fba -> (43,0x4198) EMITTED
        DD      FAR PTR @Op43_41a9$qnv                 ; 0x3fbe -> (43,0x41a9) EMITTED
        DD      FAR PTR @Op43_41bb$qnv                 ; 0x3fc2 -> (43,0x41bb) EMITTED
        DD      FAR PTR @Op43_41cd$qnv                 ; 0x3fc6 -> (43,0x41cd) EMITTED
        DD      FAR PTR @Op43_41ce$qnv                 ; 0x3fca -> (43,0x41ce) EMITTED
        DD      FAR PTR @Op43_41cf$qnv                 ; 0x3fce -> (43,0x41cf) EMITTED
        DD      FAR PTR @Op43_41d0$qnv                 ; 0x3fd2 -> (43,0x41d0) EMITTED
        DD      FAR PTR @Op43_41d1$qnv                 ; 0x3fd6 -> (43,0x41d1) EMITTED
        DD      FAR PTR @Op43_41d2$qnv                 ; 0x3fda -> (43,0x41d2) EMITTED
        DD      FAR PTR @Op43_41d3$qnv                 ; 0x3fde -> (43,0x41d3) EMITTED
        DD      FAR PTR @Op43_41d4$qnv                 ; 0x3fe2 -> (43,0x41d4) EMITTED
        DD      FAR PTR @Op43_41d5$qnv                 ; 0x3fe6 -> (43,0x41d5) EMITTED
        DD      FAR PTR @Op43_41d6$qnv                 ; 0x3fea -> (43,0x41d6) EMITTED
        DD      FAR PTR @Op43_41d7$qnv                 ; 0x3fee -> (43,0x41d7) EMITTED
        DD      FAR PTR @Op43_41e5$qnv                 ; 0x3ff2 -> (43,0x41e5) EMITTED
        DD      FAR PTR @Op43_41f6$qnv                 ; 0x3ff6 -> (43,0x41f6) EMITTED
        DD      FAR PTR @Op43_420a$qnv                 ; 0x3ffa -> (43,0x420a) EMITTED
        DD      FAR PTR @Op43_421c$qnv                 ; 0x3ffe -> (43,0x421c) EMITTED
        DD      FAR PTR @Op43_421d$qnv                 ; 0x4002 -> (43,0x421d) EMITTED
        DD      FAR PTR @Op43_421e$qnv                 ; 0x4006 -> (43,0x421e) EMITTED
        DD      FAR PTR @Op43_421f$qnv                 ; 0x400a -> (43,0x421f) EMITTED
        DD      FAR PTR @Op43_4220$qnv                 ; 0x400e -> (43,0x4220) EMITTED
        DD      FAR PTR @Op43_4221$qnv                 ; 0x4012 -> (43,0x4221) EMITTED
        DD      FAR PTR @Op43_4222$qnv                 ; 0x4016 -> (43,0x4222) EMITTED
        DD      FAR PTR @Op43_4223$qnv                 ; 0x401a -> (43,0x4223) EMITTED
        DD      FAR PTR @Op43_4224$qnv                 ; 0x401e -> (43,0x4224) EMITTED
        DD      FAR PTR @Op43_4225$qnv                 ; 0x4022 -> (43,0x4225) EMITTED
        DD      FAR PTR @Op43_4226$qnv                 ; 0x4026 -> (43,0x4226) EMITTED
_DATA   ENDS
DGROUP  GROUP _DATA
        END
