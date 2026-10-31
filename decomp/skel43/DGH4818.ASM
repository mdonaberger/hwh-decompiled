; DGH4818.ASM - skel43 ord-43 (DGROUP) block 45 zone, [0x4818,0x49bb) = 419 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; exact-offset provider publics published here (the MAIN16 seg-57 law: the public lands AT the target offset):
; @Op43_481a$qnv @Op43_4822$qnv @Op43_483a$qnv @Op43_4854$qnv @Op43_4863$qnv @Op43_4877$qnv @Op43_4889$qnv
;   @Op43_4899$qnv @Op43_48ae$qnv @Op43_48c0$qnv @Op43_48dd$qnv @Op43_48f1$qnv @Op43_4900$qnv @Op43_4914$qnv
;   @Op43_4921$qnv @Op43_4922$qnv @Op43_4931$qnv @Op43_4957$qnv @Op43_4967$qnv @Op43_4975$qnv @Op43_4986$qnv
;   @Op43_4997$qnv @Op43_49a9$qnv
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        PUBLIC  @Op43_481a$qnv
        PUBLIC  @Op43_4822$qnv
        PUBLIC  @Op43_483a$qnv
        PUBLIC  @Op43_4854$qnv
        PUBLIC  @Op43_4863$qnv
        PUBLIC  @Op43_4877$qnv
        PUBLIC  @Op43_4889$qnv
        PUBLIC  @Op43_4899$qnv
        PUBLIC  @Op43_48ae$qnv
        PUBLIC  @Op43_48c0$qnv
        PUBLIC  @Op43_48dd$qnv
        PUBLIC  @Op43_48f1$qnv
        PUBLIC  @Op43_4900$qnv
        PUBLIC  @Op43_4914$qnv
        PUBLIC  @Op43_4921$qnv
        PUBLIC  @Op43_4922$qnv
        PUBLIC  @Op43_4931$qnv
        PUBLIC  @Op43_4957$qnv
        PUBLIC  @Op43_4967$qnv
        PUBLIC  @Op43_4975$qnv
        PUBLIC  @Op43_4986$qnv
        PUBLIC  @Op43_4997$qnv
        PUBLIC  @Op43_49a9$qnv
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 030h, 000h                                  ; 0x4818
@Op43_481a$qnv:                                        ; 0x481a provider
        DB 045h, 072h, 072h, 06fh, 072h, 020h          ; 0x481a
        DB 030h, 000h                                  ; 0x4820
@Op43_4822$qnv:                                        ; 0x4822 provider
        DB 049h, 06eh, 076h, 061h, 06ch, 069h, 064h, 020h, 066h, 075h, 06eh, 063h, 074h, 069h ; 0x4822
        DB 06fh, 06eh, 020h, 06eh, 075h, 06dh, 062h, 065h, 072h, 000h ; 0x4830
@Op43_483a$qnv:                                        ; 0x483a provider
        DB 04eh, 06fh, 020h, 073h, 075h, 063h          ; 0x483a
        DB 068h, 020h, 066h, 069h, 06ch, 065h, 020h, 06fh, 072h, 020h, 064h, 069h, 072h, 065h, 063h, 074h ; 0x4840
        DB 06fh, 072h, 079h, 000h                      ; 0x4850
@Op43_4854$qnv:                                        ; 0x4854 provider
        DB 050h, 061h, 074h, 068h, 020h, 06eh, 06fh, 074h, 020h, 066h, 06fh, 075h ; 0x4854
        DB 06eh, 064h, 000h                            ; 0x4860
@Op43_4863$qnv:                                        ; 0x4863 provider
        DB 054h, 06fh, 06fh, 020h, 06dh, 061h, 06eh, 079h, 020h, 06fh, 070h, 065h, 06eh ; 0x4863
        DB 020h, 066h, 069h, 06ch, 065h, 073h, 000h    ; 0x4870
@Op43_4877$qnv:                                        ; 0x4877 provider
        DB 050h, 065h, 072h, 06dh, 069h, 073h, 073h, 069h, 06fh ; 0x4877
        DB 06eh, 020h, 064h, 065h, 06eh, 069h, 065h, 064h, 000h ; 0x4880
@Op43_4889$qnv:                                        ; 0x4889 provider
        DB 042h, 061h, 064h, 020h, 066h, 069h, 06ch    ; 0x4889
        DB 065h, 020h, 06eh, 075h, 06dh, 062h, 065h, 072h, 000h ; 0x4890
@Op43_4899$qnv:                                        ; 0x4899 provider
        DB 04dh, 065h, 06dh, 06fh, 072h, 079h, 020h    ; 0x4899
        DB 061h, 072h, 065h, 06eh, 061h, 020h, 074h, 072h, 061h, 073h, 068h, 065h, 064h, 000h ; 0x48a0
@Op43_48ae$qnv:                                        ; 0x48ae provider
        DB 04eh, 06fh                                  ; 0x48ae
        DB 074h, 020h, 065h, 06eh, 06fh, 075h, 067h, 068h, 020h, 06dh, 065h, 06dh, 06fh, 072h, 079h, 000h ; 0x48b0
@Op43_48c0$qnv:                                        ; 0x48c0 provider
        DB 049h, 06eh, 076h, 061h, 06ch, 069h, 064h, 020h, 06dh, 065h, 06dh, 06fh, 072h, 079h, 020h, 062h ; 0x48c0
        DB 06ch, 06fh, 063h, 06bh, 020h, 061h, 064h, 064h, 072h, 065h, 073h, 073h, 000h ; 0x48d0
@Op43_48dd$qnv:                                        ; 0x48dd provider
        DB 049h, 06eh, 076h                            ; 0x48dd
        DB 061h, 06ch, 069h, 064h, 020h, 065h, 06eh, 076h, 069h, 072h, 06fh, 06eh, 06dh, 065h, 06eh, 074h ; 0x48e0
        DB 000h                                        ; 0x48f0
@Op43_48f1$qnv:                                        ; 0x48f1 provider
        DB 049h, 06eh, 076h, 061h, 06ch, 069h, 064h, 020h, 066h, 06fh, 072h, 06dh, 061h, 074h, 000h ; 0x48f1
@Op43_4900$qnv:                                        ; 0x4900 provider
        DB 049h, 06eh, 076h, 061h, 06ch, 069h, 064h, 020h, 061h, 063h, 063h, 065h, 073h, 073h, 020h, 063h ; 0x4900
        DB 06fh, 064h, 065h, 000h                      ; 0x4910
@Op43_4914$qnv:                                        ; 0x4914 provider
        DB 049h, 06eh, 076h, 061h, 06ch, 069h, 064h, 020h, 064h, 061h, 074h, 061h ; 0x4914
        DB 000h                                        ; 0x4920
@Op43_4921$qnv:                                        ; 0x4921 provider
        DB 000h                                        ; 0x4921
@Op43_4922$qnv:                                        ; 0x4922 provider
        DB 04eh, 06fh, 020h, 073h, 075h, 063h, 068h, 020h, 064h, 065h, 076h, 069h, 063h, 065h ; 0x4922
        DB 000h                                        ; 0x4930
@Op43_4931$qnv:                                        ; 0x4931 provider
        DB 041h, 074h, 074h, 065h, 06dh, 070h, 074h, 065h, 064h, 020h, 074h, 06fh, 020h, 072h, 065h ; 0x4931
        DB 06dh, 06fh, 076h, 065h, 020h, 063h, 075h, 072h, 072h, 065h, 06eh, 074h, 020h, 064h, 069h, 072h ; 0x4940
        DB 065h, 063h, 074h, 06fh, 072h, 079h, 000h    ; 0x4950
@Op43_4957$qnv:                                        ; 0x4957 provider
        DB 04eh, 06fh, 074h, 020h, 073h, 061h, 06dh, 065h, 020h ; 0x4957
        DB 064h, 065h, 076h, 069h, 063h, 065h, 000h    ; 0x4960
@Op43_4967$qnv:                                        ; 0x4967 provider
        DB 04eh, 06fh, 020h, 06dh, 06fh, 072h, 065h, 020h, 066h ; 0x4967
        DB 069h, 06ch, 065h, 073h, 000h                ; 0x4970
@Op43_4975$qnv:                                        ; 0x4975 provider
        DB 049h, 06eh, 076h, 061h, 06ch, 069h, 064h, 020h, 061h, 072h, 067h ; 0x4975
        DB 075h, 06dh, 065h, 06eh, 074h, 000h          ; 0x4980
@Op43_4986$qnv:                                        ; 0x4986 provider
        DB 041h, 072h, 067h, 020h, 06ch, 069h, 073h, 074h, 020h, 074h ; 0x4986
        DB 06fh, 06fh, 020h, 062h, 069h, 067h, 000h    ; 0x4990
@Op43_4997$qnv:                                        ; 0x4997 provider
        DB 045h, 078h, 065h, 063h, 020h, 066h, 06fh, 072h, 06dh ; 0x4997
        DB 061h, 074h, 020h, 065h, 072h, 072h, 06fh, 072h, 000h ; 0x49a0
@Op43_49a9$qnv:                                        ; 0x49a9 provider
        DB 043h, 072h, 06fh, 073h, 073h, 02dh, 064h    ; 0x49a9
        DB 065h, 076h, 069h, 063h, 065h, 020h, 06ch, 069h, 06eh, 06bh, 000h ; 0x49b0
_DATA   ENDS
DGROUP  GROUP _DATA
        END
