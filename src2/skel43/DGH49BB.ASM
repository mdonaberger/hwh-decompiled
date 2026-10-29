; DGH49BB.ASM - skel43 ord-43 (DGROUP) block 46 zone, [0x49bb,0x4a36) = 123 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; exact-offset provider publics published here (the MAIN16 seg-57 law: the public lands AT the target offset):
; @Op43_49bb$qnv @Op43_49bc$qnv @Op43_49bd$qnv @Op43_49be$qnv @Op43_49bf$qnv @Op43_49c0$qnv @Op43_49c1$qnv
;   @Op43_49c2$qnv @Op43_49c3$qnv @Op43_49c4$qnv @Op43_49c5$qnv @Op43_49d3$qnv @Op43_49e4$qnv @Op43_49f8$qnv
;   @Op43_4a0a$qnv @Op43_4a0b$qnv @Op43_4a0c$qnv @Op43_4a0d$qnv @Op43_4a0e$qnv @Op43_4a0f$qnv @Op43_4a10$qnv
;   @Op43_4a11$qnv @Op43_4a12$qnv @Op43_4a13$qnv @Op43_4a14$qnv
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        PUBLIC  @Op43_49bb$qnv
        PUBLIC  @Op43_49bc$qnv
        PUBLIC  @Op43_49bd$qnv
        PUBLIC  @Op43_49be$qnv
        PUBLIC  @Op43_49bf$qnv
        PUBLIC  @Op43_49c0$qnv
        PUBLIC  @Op43_49c1$qnv
        PUBLIC  @Op43_49c2$qnv
        PUBLIC  @Op43_49c3$qnv
        PUBLIC  @Op43_49c4$qnv
        PUBLIC  @Op43_49c5$qnv
        PUBLIC  @Op43_49d3$qnv
        PUBLIC  @Op43_49e4$qnv
        PUBLIC  @Op43_49f8$qnv
        PUBLIC  @Op43_4a0a$qnv
        PUBLIC  @Op43_4a0b$qnv
        PUBLIC  @Op43_4a0c$qnv
        PUBLIC  @Op43_4a0d$qnv
        PUBLIC  @Op43_4a0e$qnv
        PUBLIC  @Op43_4a0f$qnv
        PUBLIC  @Op43_4a10$qnv
        PUBLIC  @Op43_4a11$qnv
        PUBLIC  @Op43_4a12$qnv
        PUBLIC  @Op43_4a13$qnv
        PUBLIC  @Op43_4a14$qnv
_DATA   SEGMENT BYTE PUBLIC 'DATA'
@Op43_49bb$qnv:                                        ; 0x49bb provider
        DB 000h                                        ; 0x49bb
@Op43_49bc$qnv:                                        ; 0x49bc provider
        DB 000h                                        ; 0x49bc
@Op43_49bd$qnv:                                        ; 0x49bd provider
        DB 000h                                        ; 0x49bd
@Op43_49be$qnv:                                        ; 0x49be provider
        DB 000h                                        ; 0x49be
@Op43_49bf$qnv:                                        ; 0x49bf provider
        DB 000h                                        ; 0x49bf
@Op43_49c0$qnv:                                        ; 0x49c0 provider
        DB 000h                                        ; 0x49c0
@Op43_49c1$qnv:                                        ; 0x49c1 provider
        DB 000h                                        ; 0x49c1
@Op43_49c2$qnv:                                        ; 0x49c2 provider
        DB 000h                                        ; 0x49c2
@Op43_49c3$qnv:                                        ; 0x49c3 provider
        DB 000h                                        ; 0x49c3
@Op43_49c4$qnv:                                        ; 0x49c4 provider
        DB 000h                                        ; 0x49c4
@Op43_49c5$qnv:                                        ; 0x49c5 provider
        DB 04dh, 061h, 074h, 068h, 020h, 061h, 072h, 067h, 075h, 06dh, 065h ; 0x49c5
        DB 06eh, 074h, 000h                            ; 0x49d0
@Op43_49d3$qnv:                                        ; 0x49d3 provider
        DB 052h, 065h, 073h, 075h, 06ch, 074h, 020h, 074h, 06fh, 06fh, 020h, 06ch, 061h ; 0x49d3
        DB 072h, 067h, 065h, 000h                      ; 0x49e0
@Op43_49e4$qnv:                                        ; 0x49e4 provider
        DB 046h, 069h, 06ch, 065h, 020h, 061h, 06ch, 072h, 065h, 061h, 064h, 079h ; 0x49e4
        DB 020h, 065h, 078h, 069h, 073h, 074h, 073h, 000h ; 0x49f0
@Op43_49f8$qnv:                                        ; 0x49f8 provider
        DB 050h, 06fh, 073h, 073h, 069h, 062h, 06ch, 065h ; 0x49f8
        DB 020h, 064h, 065h, 061h, 064h, 06ch, 06fh, 063h, 06bh, 000h ; 0x4a00
@Op43_4a0a$qnv:                                        ; 0x4a0a provider
        DB 000h                                        ; 0x4a0a
@Op43_4a0b$qnv:                                        ; 0x4a0b provider
        DB 000h                                        ; 0x4a0b
@Op43_4a0c$qnv:                                        ; 0x4a0c provider
        DB 000h                                        ; 0x4a0c
@Op43_4a0d$qnv:                                        ; 0x4a0d provider
        DB 000h                                        ; 0x4a0d
@Op43_4a0e$qnv:                                        ; 0x4a0e provider
        DB 000h                                        ; 0x4a0e
@Op43_4a0f$qnv:                                        ; 0x4a0f provider
        DB 000h                                        ; 0x4a0f
@Op43_4a10$qnv:                                        ; 0x4a10 provider
        DB 000h                                        ; 0x4a10
@Op43_4a11$qnv:                                        ; 0x4a11 provider
        DB 000h                                        ; 0x4a11
@Op43_4a12$qnv:                                        ; 0x4a12 provider
        DB 000h                                        ; 0x4a12
@Op43_4a13$qnv:                                        ; 0x4a13 provider
        DB 000h                                        ; 0x4a13
@Op43_4a14$qnv:                                        ; 0x4a14 provider
        DB 000h, 055h, 06eh, 06bh, 06eh, 06fh, 077h, 06eh, 020h, 065h, 072h, 072h ; 0x4a14
        DB 06fh, 072h, 000h, 03ah, 020h, 000h, 00ah, 000h, 00dh, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4a20
        DB 000h, 000h, 000h, 000h, 000h, 000h          ; 0x4a30
_DATA   ENDS
DGROUP  GROUP _DATA
        END
