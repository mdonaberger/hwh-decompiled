; DGU41CD.ASM - skel43 ord-43 (DGROUP) block 46 zone, [0x41cd,0x4248) = 123 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -2030 vs the HH16 layout (measured sync; byte-verified shared).
; exact-offset provider publics published here (the MAIN16 seg-57 law: the public lands AT the target offset):
; @Op43_41cd$qnv @Op43_41ce$qnv @Op43_41cf$qnv @Op43_41d0$qnv @Op43_41d1$qnv @Op43_41d2$qnv @Op43_41d3$qnv
;   @Op43_41d4$qnv @Op43_41d5$qnv @Op43_41d6$qnv @Op43_41d7$qnv @Op43_41e5$qnv @Op43_41f6$qnv @Op43_420a$qnv
;   @Op43_421c$qnv @Op43_421d$qnv @Op43_421e$qnv @Op43_421f$qnv @Op43_4220$qnv @Op43_4221$qnv @Op43_4222$qnv
;   @Op43_4223$qnv @Op43_4224$qnv @Op43_4225$qnv @Op43_4226$qnv
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        PUBLIC  @Op43_41cd$qnv
        PUBLIC  @Op43_41ce$qnv
        PUBLIC  @Op43_41cf$qnv
        PUBLIC  @Op43_41d0$qnv
        PUBLIC  @Op43_41d1$qnv
        PUBLIC  @Op43_41d2$qnv
        PUBLIC  @Op43_41d3$qnv
        PUBLIC  @Op43_41d4$qnv
        PUBLIC  @Op43_41d5$qnv
        PUBLIC  @Op43_41d6$qnv
        PUBLIC  @Op43_41d7$qnv
        PUBLIC  @Op43_41e5$qnv
        PUBLIC  @Op43_41f6$qnv
        PUBLIC  @Op43_420a$qnv
        PUBLIC  @Op43_421c$qnv
        PUBLIC  @Op43_421d$qnv
        PUBLIC  @Op43_421e$qnv
        PUBLIC  @Op43_421f$qnv
        PUBLIC  @Op43_4220$qnv
        PUBLIC  @Op43_4221$qnv
        PUBLIC  @Op43_4222$qnv
        PUBLIC  @Op43_4223$qnv
        PUBLIC  @Op43_4224$qnv
        PUBLIC  @Op43_4225$qnv
        PUBLIC  @Op43_4226$qnv
_DATA   SEGMENT BYTE PUBLIC 'DATA'
@Op43_41cd$qnv:                                        ; 0x41cd provider
        DB 000h                                        ; 0x41cd
@Op43_41ce$qnv:                                        ; 0x41ce provider
        DB 000h                                        ; 0x41ce
@Op43_41cf$qnv:                                        ; 0x41cf provider
        DB 000h                                        ; 0x41cf
@Op43_41d0$qnv:                                        ; 0x41d0 provider
        DB 000h                                        ; 0x41d0
@Op43_41d1$qnv:                                        ; 0x41d1 provider
        DB 000h                                        ; 0x41d1
@Op43_41d2$qnv:                                        ; 0x41d2 provider
        DB 000h                                        ; 0x41d2
@Op43_41d3$qnv:                                        ; 0x41d3 provider
        DB 000h                                        ; 0x41d3
@Op43_41d4$qnv:                                        ; 0x41d4 provider
        DB 000h                                        ; 0x41d4
@Op43_41d5$qnv:                                        ; 0x41d5 provider
        DB 000h                                        ; 0x41d5
@Op43_41d6$qnv:                                        ; 0x41d6 provider
        DB 000h                                        ; 0x41d6
@Op43_41d7$qnv:                                        ; 0x41d7 provider
        DB 04dh, 061h, 074h, 068h, 020h, 061h, 072h, 067h, 075h ; 0x41d7
        DB 06dh, 065h, 06eh, 074h, 000h                ; 0x41e0
@Op43_41e5$qnv:                                        ; 0x41e5 provider
        DB 052h, 065h, 073h, 075h, 06ch, 074h, 020h, 074h, 06fh, 06fh, 020h ; 0x41e5
        DB 06ch, 061h, 072h, 067h, 065h, 000h          ; 0x41f0
@Op43_41f6$qnv:                                        ; 0x41f6 provider
        DB 046h, 069h, 06ch, 065h, 020h, 061h, 06ch, 072h, 065h, 061h ; 0x41f6
        DB 064h, 079h, 020h, 065h, 078h, 069h, 073h, 074h, 073h, 000h ; 0x4200
@Op43_420a$qnv:                                        ; 0x420a provider
        DB 050h, 06fh, 073h, 073h, 069h, 062h          ; 0x420a
        DB 06ch, 065h, 020h, 064h, 065h, 061h, 064h, 06ch, 06fh, 063h, 06bh, 000h ; 0x4210
@Op43_421c$qnv:                                        ; 0x421c provider
        DB 000h                                        ; 0x421c
@Op43_421d$qnv:                                        ; 0x421d provider
        DB 000h                                        ; 0x421d
@Op43_421e$qnv:                                        ; 0x421e provider
        DB 000h                                        ; 0x421e
@Op43_421f$qnv:                                        ; 0x421f provider
        DB 000h                                        ; 0x421f
@Op43_4220$qnv:                                        ; 0x4220 provider
        DB 000h                                        ; 0x4220
@Op43_4221$qnv:                                        ; 0x4221 provider
        DB 000h                                        ; 0x4221
@Op43_4222$qnv:                                        ; 0x4222 provider
        DB 000h                                        ; 0x4222
@Op43_4223$qnv:                                        ; 0x4223 provider
        DB 000h                                        ; 0x4223
@Op43_4224$qnv:                                        ; 0x4224 provider
        DB 000h                                        ; 0x4224
@Op43_4225$qnv:                                        ; 0x4225 provider
        DB 000h                                        ; 0x4225
@Op43_4226$qnv:                                        ; 0x4226 provider
        DB 000h, 055h, 06eh, 06bh, 06eh, 06fh, 077h, 06eh, 020h, 065h ; 0x4226
        DB 072h, 072h, 06fh, 072h, 000h, 03ah, 020h, 000h, 00ah, 000h, 00dh, 000h, 000h, 000h, 000h, 000h ; 0x4230
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4240
_DATA   ENDS
DGROUP  GROUP _DATA
        END
