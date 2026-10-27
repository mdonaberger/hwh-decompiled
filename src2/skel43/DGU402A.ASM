; DGU402A.ASM - skel43 ord-43 (DGROUP) block 45 zone, [0x402a,0x41cd) = 419 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -2030 vs the HH16 layout (measured sync; byte-verified shared).
; exact-offset provider publics published here (the MAIN16 seg-57 law: the public lands AT the target offset):
; @Op43_402c$qnv @Op43_4034$qnv @Op43_404c$qnv @Op43_4066$qnv @Op43_4075$qnv @Op43_4089$qnv @Op43_409b$qnv
;   @Op43_40ab$qnv @Op43_40c0$qnv @Op43_40d2$qnv @Op43_40ef$qnv @Op43_4103$qnv @Op43_4112$qnv @Op43_4126$qnv
;   @Op43_4133$qnv @Op43_4134$qnv @Op43_4143$qnv @Op43_4169$qnv @Op43_4179$qnv @Op43_4187$qnv @Op43_4198$qnv
;   @Op43_41a9$qnv @Op43_41bb$qnv
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        PUBLIC  @Op43_402c$qnv
        PUBLIC  @Op43_4034$qnv
        PUBLIC  @Op43_404c$qnv
        PUBLIC  @Op43_4066$qnv
        PUBLIC  @Op43_4075$qnv
        PUBLIC  @Op43_4089$qnv
        PUBLIC  @Op43_409b$qnv
        PUBLIC  @Op43_40ab$qnv
        PUBLIC  @Op43_40c0$qnv
        PUBLIC  @Op43_40d2$qnv
        PUBLIC  @Op43_40ef$qnv
        PUBLIC  @Op43_4103$qnv
        PUBLIC  @Op43_4112$qnv
        PUBLIC  @Op43_4126$qnv
        PUBLIC  @Op43_4133$qnv
        PUBLIC  @Op43_4134$qnv
        PUBLIC  @Op43_4143$qnv
        PUBLIC  @Op43_4169$qnv
        PUBLIC  @Op43_4179$qnv
        PUBLIC  @Op43_4187$qnv
        PUBLIC  @Op43_4198$qnv
        PUBLIC  @Op43_41a9$qnv
        PUBLIC  @Op43_41bb$qnv
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 030h, 000h                                  ; 0x402a
@Op43_402c$qnv:                                        ; 0x402c provider
        DB 045h, 072h, 072h, 06fh                      ; 0x402c
        DB 072h, 020h, 030h, 000h                      ; 0x4030
@Op43_4034$qnv:                                        ; 0x4034 provider
        DB 049h, 06eh, 076h, 061h, 06ch, 069h, 064h, 020h, 066h, 075h, 06eh, 063h ; 0x4034
        DB 074h, 069h, 06fh, 06eh, 020h, 06eh, 075h, 06dh, 062h, 065h, 072h, 000h ; 0x4040
@Op43_404c$qnv:                                        ; 0x404c provider
        DB 04eh, 06fh, 020h, 073h                      ; 0x404c
        DB 075h, 063h, 068h, 020h, 066h, 069h, 06ch, 065h, 020h, 06fh, 072h, 020h, 064h, 069h, 072h, 065h ; 0x4050
        DB 063h, 074h, 06fh, 072h, 079h, 000h          ; 0x4060
@Op43_4066$qnv:                                        ; 0x4066 provider
        DB 050h, 061h, 074h, 068h, 020h, 06eh, 06fh, 074h, 020h, 066h ; 0x4066
        DB 06fh, 075h, 06eh, 064h, 000h                ; 0x4070
@Op43_4075$qnv:                                        ; 0x4075 provider
        DB 054h, 06fh, 06fh, 020h, 06dh, 061h, 06eh, 079h, 020h, 06fh, 070h ; 0x4075
        DB 065h, 06eh, 020h, 066h, 069h, 06ch, 065h, 073h, 000h ; 0x4080
@Op43_4089$qnv:                                        ; 0x4089 provider
        DB 050h, 065h, 072h, 06dh, 069h, 073h, 073h    ; 0x4089
        DB 069h, 06fh, 06eh, 020h, 064h, 065h, 06eh, 069h, 065h, 064h, 000h ; 0x4090
@Op43_409b$qnv:                                        ; 0x409b provider
        DB 042h, 061h, 064h, 020h, 066h                ; 0x409b
        DB 069h, 06ch, 065h, 020h, 06eh, 075h, 06dh, 062h, 065h, 072h, 000h ; 0x40a0
@Op43_40ab$qnv:                                        ; 0x40ab provider
        DB 04dh, 065h, 06dh, 06fh, 072h                ; 0x40ab
        DB 079h, 020h, 061h, 072h, 065h, 06eh, 061h, 020h, 074h, 072h, 061h, 073h, 068h, 065h, 064h, 000h ; 0x40b0
@Op43_40c0$qnv:                                        ; 0x40c0 provider
        DB 04eh, 06fh, 074h, 020h, 065h, 06eh, 06fh, 075h, 067h, 068h, 020h, 06dh, 065h, 06dh, 06fh, 072h ; 0x40c0
        DB 079h, 000h                                  ; 0x40d0
@Op43_40d2$qnv:                                        ; 0x40d2 provider
        DB 049h, 06eh, 076h, 061h, 06ch, 069h, 064h, 020h, 06dh, 065h, 06dh, 06fh, 072h, 079h ; 0x40d2
        DB 020h, 062h, 06ch, 06fh, 063h, 06bh, 020h, 061h, 064h, 064h, 072h, 065h, 073h, 073h, 000h ; 0x40e0
@Op43_40ef$qnv:                                        ; 0x40ef provider
        DB 049h                                        ; 0x40ef
        DB 06eh, 076h, 061h, 06ch, 069h, 064h, 020h, 065h, 06eh, 076h, 069h, 072h, 06fh, 06eh, 06dh, 065h ; 0x40f0
        DB 06eh, 074h, 000h                            ; 0x4100
@Op43_4103$qnv:                                        ; 0x4103 provider
        DB 049h, 06eh, 076h, 061h, 06ch, 069h, 064h, 020h, 066h, 06fh, 072h, 06dh, 061h ; 0x4103
        DB 074h, 000h                                  ; 0x4110
@Op43_4112$qnv:                                        ; 0x4112 provider
        DB 049h, 06eh, 076h, 061h, 06ch, 069h, 064h, 020h, 061h, 063h, 063h, 065h, 073h, 073h ; 0x4112
        DB 020h, 063h, 06fh, 064h, 065h, 000h          ; 0x4120
@Op43_4126$qnv:                                        ; 0x4126 provider
        DB 049h, 06eh, 076h, 061h, 06ch, 069h, 064h, 020h, 064h, 061h ; 0x4126
        DB 074h, 061h, 000h                            ; 0x4130
@Op43_4133$qnv:                                        ; 0x4133 provider
        DB 000h                                        ; 0x4133
@Op43_4134$qnv:                                        ; 0x4134 provider
        DB 04eh, 06fh, 020h, 073h, 075h, 063h, 068h, 020h, 064h, 065h, 076h, 069h ; 0x4134
        DB 063h, 065h, 000h                            ; 0x4140
@Op43_4143$qnv:                                        ; 0x4143 provider
        DB 041h, 074h, 074h, 065h, 06dh, 070h, 074h, 065h, 064h, 020h, 074h, 06fh, 020h ; 0x4143
        DB 072h, 065h, 06dh, 06fh, 076h, 065h, 020h, 063h, 075h, 072h, 072h, 065h, 06eh, 074h, 020h, 064h ; 0x4150
        DB 069h, 072h, 065h, 063h, 074h, 06fh, 072h, 079h, 000h ; 0x4160
@Op43_4169$qnv:                                        ; 0x4169 provider
        DB 04eh, 06fh, 074h, 020h, 073h, 061h, 06dh    ; 0x4169
        DB 065h, 020h, 064h, 065h, 076h, 069h, 063h, 065h, 000h ; 0x4170
@Op43_4179$qnv:                                        ; 0x4179 provider
        DB 04eh, 06fh, 020h, 06dh, 06fh, 072h, 065h    ; 0x4179
        DB 020h, 066h, 069h, 06ch, 065h, 073h, 000h    ; 0x4180
@Op43_4187$qnv:                                        ; 0x4187 provider
        DB 049h, 06eh, 076h, 061h, 06ch, 069h, 064h, 020h, 061h ; 0x4187
        DB 072h, 067h, 075h, 06dh, 065h, 06eh, 074h, 000h ; 0x4190
@Op43_4198$qnv:                                        ; 0x4198 provider
        DB 041h, 072h, 067h, 020h, 06ch, 069h, 073h, 074h ; 0x4198
        DB 020h, 074h, 06fh, 06fh, 020h, 062h, 069h, 067h, 000h ; 0x41a0
@Op43_41a9$qnv:                                        ; 0x41a9 provider
        DB 045h, 078h, 065h, 063h, 020h, 066h, 06fh    ; 0x41a9
        DB 072h, 06dh, 061h, 074h, 020h, 065h, 072h, 072h, 06fh, 072h, 000h ; 0x41b0
@Op43_41bb$qnv:                                        ; 0x41bb provider
        DB 043h, 072h, 06fh, 073h, 073h                ; 0x41bb
        DB 02dh, 064h, 065h, 076h, 069h, 063h, 065h, 020h, 06ch, 069h, 06eh, 06bh, 000h ; 0x41c0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
