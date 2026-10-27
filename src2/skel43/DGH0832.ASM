; DGH0832.ASM - skel43 ord-43 (DGROUP) block 13 zone, [0x0832,0x0b6e) = 828 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; exact-offset provider publics published here (the MAIN16 seg-57 law: the public lands AT the target offset):
; @Op43_0832$qnv @Op43_084a$qnv @Op43_0864$qnv @Op43_0878$qnv @Op43_088e$qnv @Op43_08a2$qnv @Op43_08ba$qnv
;   @Op43_08ce$qnv @Op43_08f5$qnv @Op43_090a$qnv @Op43_0922$qnv @Op43_093e$qnv @Op43_0958$qnv @Op43_0987$qnv
;   @Op43_09a5$qnv @Op43_09c0$qnv @Op43_09da$qnv @Op43_09f3$qnv @Op43_0a0b$qnv @Op43_0a1f$qnv @Op43_0a2f$qnv
;   @Op43_0a3e$qnv
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        PUBLIC  @Op43_0832$qnv
        PUBLIC  @Op43_084a$qnv
        PUBLIC  @Op43_0864$qnv
        PUBLIC  @Op43_0878$qnv
        PUBLIC  @Op43_088e$qnv
        PUBLIC  @Op43_08a2$qnv
        PUBLIC  @Op43_08ba$qnv
        PUBLIC  @Op43_08ce$qnv
        PUBLIC  @Op43_08f5$qnv
        PUBLIC  @Op43_090a$qnv
        PUBLIC  @Op43_0922$qnv
        PUBLIC  @Op43_093e$qnv
        PUBLIC  @Op43_0958$qnv
        PUBLIC  @Op43_0987$qnv
        PUBLIC  @Op43_09a5$qnv
        PUBLIC  @Op43_09c0$qnv
        PUBLIC  @Op43_09da$qnv
        PUBLIC  @Op43_09f3$qnv
        PUBLIC  @Op43_0a0b$qnv
        PUBLIC  @Op43_0a1f$qnv
        PUBLIC  @Op43_0a2f$qnv
        PUBLIC  @Op43_0a3e$qnv
_DATA   SEGMENT WORD PUBLIC 'DATA'
@Op43_0832$qnv:                                        ; 0x0832 provider
        DB 04eh, 06fh, 074h, 020h, 061h, 020h, 057h, 069h, 06eh, 064h, 06fh, 077h, 073h, 020h ; 0x0832
        DB 044h, 049h, 042h, 020h, 066h, 069h, 06ch, 065h, 021h, 000h ; 0x0840
@Op43_084a$qnv:                                        ; 0x084a provider
        DB 043h, 06fh, 075h, 06ch, 064h, 06eh          ; 0x084a
        DB 027h, 074h, 020h, 061h, 06ch, 06ch, 06fh, 063h, 061h, 074h, 065h, 020h, 06dh, 065h, 06dh, 06fh ; 0x0850
        DB 072h, 079h, 021h, 000h                      ; 0x0860
@Op43_0864$qnv:                                        ; 0x0864 provider
        DB 045h, 072h, 072h, 06fh, 072h, 020h, 072h, 065h, 061h, 064h, 069h, 06eh ; 0x0864
        DB 067h, 020h, 066h, 069h, 06ch, 065h, 021h, 000h ; 0x0870
@Op43_0878$qnv:                                        ; 0x0878 provider
        DB 045h, 072h, 072h, 06fh, 072h, 020h, 06ch, 06fh ; 0x0878
        DB 063h, 06bh, 069h, 06eh, 067h, 020h, 06dh, 065h, 06dh, 06fh, 072h, 079h, 021h, 000h ; 0x0880
@Op43_088e$qnv:                                        ; 0x088e provider
        DB 045h, 072h                                  ; 0x088e
        DB 072h, 06fh, 072h, 020h, 06fh, 070h, 065h, 06eh, 069h, 06eh, 067h, 020h, 066h, 069h, 06ch, 065h ; 0x0890
        DB 021h, 000h                                  ; 0x08a0
@Op43_08a2$qnv:                                        ; 0x08a2 provider
        DB 045h, 072h, 072h, 06fh, 072h, 020h, 063h, 072h, 065h, 061h, 074h, 069h, 06eh, 067h ; 0x08a2
        DB 020h, 070h, 061h, 06ch, 065h, 074h, 074h, 065h, 021h, 000h ; 0x08b0
@Op43_08ba$qnv:                                        ; 0x08ba provider
        DB 045h, 072h, 072h, 06fh, 072h, 020h          ; 0x08ba
        DB 067h, 065h, 074h, 074h, 069h, 06eh, 067h, 020h, 061h, 020h, 044h, 043h, 021h, 000h ; 0x08c0
@Op43_08ce$qnv:                                        ; 0x08ce provider
        DB 045h, 072h                                  ; 0x08ce
        DB 072h, 06fh, 072h, 020h, 063h, 072h, 065h, 061h, 074h, 069h, 06eh, 067h, 020h, 044h, 065h, 076h ; 0x08d0
        DB 069h, 063h, 065h, 020h, 044h, 065h, 070h, 065h, 06eh, 064h, 065h, 06eh, 074h, 020h, 042h, 069h ; 0x08e0
        DB 074h, 06dh, 061h, 070h, 000h                ; 0x08f0
@Op43_08f5$qnv:                                        ; 0x08f5 provider
        DB 053h, 074h, 072h, 065h, 074h, 063h, 068h, 042h, 06ch, 074h, 028h ; 0x08f5
        DB 029h, 020h, 066h, 061h, 069h, 06ch, 065h, 064h, 021h, 000h ; 0x0900
@Op43_090a$qnv:                                        ; 0x090a provider
        DB 053h, 074h, 072h, 065h, 074h, 063h          ; 0x090a
        DB 068h, 044h, 049h, 042h, 069h, 074h, 073h, 028h, 029h, 020h, 066h, 061h, 069h, 06ch, 065h, 064h ; 0x0910
        DB 021h, 000h                                  ; 0x0920
@Op43_0922$qnv:                                        ; 0x0922 provider
        DB 053h, 065h, 074h, 044h, 049h, 042h, 069h, 074h, 073h, 054h, 06fh, 044h, 065h, 076h ; 0x0922
        DB 069h, 063h, 065h, 028h, 029h, 020h, 066h, 061h, 069h, 06ch, 065h, 064h, 021h, 000h ; 0x0930
@Op43_093e$qnv:                                        ; 0x093e provider
        DB 050h, 072h                                  ; 0x093e
        DB 069h, 06eh, 074h, 065h, 072h, 03ah, 020h, 053h, 074h, 061h, 072h, 074h, 044h, 06fh, 063h, 020h ; 0x0940
        DB 066h, 061h, 069h, 06ch, 065h, 064h, 021h, 000h ; 0x0950
@Op43_0958$qnv:                                        ; 0x0958 provider
        DB 050h, 072h, 069h, 06eh, 074h, 069h, 06eh, 067h ; 0x0958
        DB 03ah, 020h, 047h, 065h, 074h, 04dh, 06fh, 064h, 075h, 06ch, 065h, 048h, 061h, 06eh, 064h, 06ch ; 0x0960
        DB 065h, 028h, 029h, 020h, 063h, 06fh, 075h, 06ch, 064h, 06eh, 027h, 074h, 020h, 066h, 069h, 06eh ; 0x0970
        DB 064h, 020h, 047h, 044h, 049h, 021h, 000h    ; 0x0980
@Op43_0987$qnv:                                        ; 0x0987 provider
        DB 050h, 072h, 069h, 06eh, 074h, 065h, 072h, 03ah, 020h ; 0x0987
        DB 053h, 065h, 074h, 041h, 062h, 06fh, 072h, 074h, 050h, 072h, 06fh, 063h, 020h, 066h, 061h, 069h ; 0x0990
        DB 06ch, 065h, 064h, 021h, 000h                ; 0x09a0
@Op43_09a5$qnv:                                        ; 0x09a5 provider
        DB 050h, 072h, 069h, 06eh, 074h, 065h, 072h, 03ah, 020h, 053h, 074h ; 0x09a5
        DB 061h, 072h, 074h, 050h, 061h, 067h, 065h, 020h, 066h, 061h, 069h, 06ch, 065h, 064h, 021h, 000h ; 0x09b0
@Op43_09c0$qnv:                                        ; 0x09c0 provider
        DB 050h, 072h, 069h, 06eh, 074h, 065h, 072h, 03ah, 020h, 04eh, 045h, 057h, 046h, 052h, 041h, 04dh ; 0x09c0
        DB 045h, 020h, 066h, 061h, 069h, 06ch, 065h, 064h, 021h, 000h ; 0x09d0
@Op43_09da$qnv:                                        ; 0x09da provider
        DB 050h, 072h, 069h, 06eh, 074h, 065h          ; 0x09da
        DB 072h, 03ah, 020h, 045h, 06eh, 064h, 050h, 061h, 067h, 065h, 020h, 066h, 061h, 069h, 06ch, 065h ; 0x09e0
        DB 064h, 021h, 000h                            ; 0x09f0
@Op43_09f3$qnv:                                        ; 0x09f3 provider
        DB 050h, 072h, 069h, 06eh, 074h, 065h, 072h, 03ah, 020h, 045h, 06eh, 064h, 044h ; 0x09f3
        DB 06fh, 063h, 020h, 066h, 061h, 069h, 06ch, 065h, 064h, 021h, 000h ; 0x0a00
@Op43_0a0b$qnv:                                        ; 0x0a0b provider
        DB 053h, 065h, 074h, 044h, 049h                ; 0x0a0b
        DB 042h, 069h, 074h, 073h, 028h, 029h, 020h, 066h, 061h, 069h, 06ch, 065h, 064h, 021h, 000h ; 0x0a10
@Op43_0a1f$qnv:                                        ; 0x0a1f provider
        DB 046h                                        ; 0x0a1f
        DB 069h, 06ch, 065h, 020h, 04eh, 06fh, 074h, 020h, 046h, 06fh, 075h, 06eh, 064h, 021h, 000h ; 0x0a20
@Op43_0a2f$qnv:                                        ; 0x0a2f provider
        DB 049h                                        ; 0x0a2f
        DB 06eh, 076h, 061h, 06ch, 069h, 064h, 020h, 048h, 061h, 06eh, 064h, 06ch, 065h, 000h ; 0x0a30
@Op43_0a3e$qnv:                                        ; 0x0a3e provider
        DB 047h, 065h                                  ; 0x0a3e
        DB 06eh, 065h, 072h, 061h, 06ch, 020h, 045h, 072h, 072h, 06fh, 072h, 020h, 06fh, 06eh, 020h, 063h ; 0x0a40
        DB 061h, 06ch, 06ch, 020h, 074h, 06fh, 020h, 044h, 049h, 042h, 020h, 066h, 075h, 06eh, 063h, 074h ; 0x0a50
        DB 069h, 06fh, 06eh, 000h, 055h, 06eh, 064h, 065h, 066h, 069h, 06eh, 065h, 064h, 020h, 045h, 072h ; 0x0a60
        DB 072h, 06fh, 072h, 021h, 000h, 077h, 069h, 06eh, 064h, 06fh, 077h, 073h, 000h, 064h, 065h, 076h ; 0x0a70
        DB 069h, 063h, 065h, 000h, 000h, 02ch, 000h, 02ch, 020h, 000h, 02ch, 020h, 000h, 044h, 049h, 053h ; 0x0a80
        DB 050h, 04ch, 041h, 059h, 000h, 041h, 073h, 073h, 065h, 072h, 074h, 069h, 06fh, 06eh, 020h, 066h ; 0x0a90
        DB 061h, 069h, 06ch, 065h, 064h, 03ah, 020h, 025h, 073h, 02ch, 020h, 066h, 069h, 06ch, 065h, 020h ; 0x0aa0
        DB 025h, 073h, 02ch, 020h, 06ch, 069h, 06eh, 065h, 020h, 025h, 064h, 000h, 06eh, 043h, 06fh, 06ch ; 0x0ab0
        DB 06fh, 072h, 073h, 000h, 065h, 06eh, 067h, 069h, 06eh, 065h, 05ch, 074h, 068h, 065h, 061h, 074h ; 0x0ac0
        DB 064h, 069h, 062h, 02eh, 063h, 000h, 050h, 072h, 069h, 06eh, 074h, 069h, 06eh, 067h, 020h, 042h ; 0x0ad0
        DB 061h, 06eh, 064h, 020h, 04eh, 075h, 06dh, 062h, 065h, 072h, 020h, 025h, 064h, 000h, 053h, 065h ; 0x0ae0
        DB 06eh, 064h, 069h, 06eh, 067h, 020h, 062h, 069h, 074h, 06dh, 061h, 070h, 020h, 074h, 06fh, 020h ; 0x0af0
        DB 070h, 072h, 069h, 06eh, 074h, 065h, 072h, 02eh, 02eh, 02eh, 000h, 050h, 072h, 069h, 06eh, 074h ; 0x0b00
        DB 069h, 06eh, 067h, 020h, 027h, 025h, 073h, 027h, 000h, 000h, 000h, 000h, 03fh, 06fh, 06eh, 020h ; 0x0b10
        DB 025h, 073h, 020h, 06fh, 06eh, 020h, 025h, 073h, 000h, 043h, 061h, 06eh, 063h, 065h, 06ch, 06ch ; 0x0b20
        DB 069h, 06eh, 067h, 020h, 070h, 072h, 069h, 06eh, 074h, 069h, 06eh, 067h, 02ch, 020h, 070h, 06ch ; 0x0b30
        DB 065h, 061h, 073h, 065h, 020h, 077h, 061h, 069h, 074h, 02eh, 000h, 053h, 070h, 06fh, 06fh, 06ch ; 0x0b40
        DB 069h, 06eh, 067h, 020h, 070h, 061h, 067h, 065h, 020h, 025h, 064h, 000h, 000h, 000h, 000h, 000h ; 0x0b50
        DB 000h, 000h, 000h, 000h, 000h, 000h, 001h, 000h, 00fh, 027h, 0ffh, 0ffh, 000h, 000h ; 0x0b60
_DATA   ENDS
DGROUP  GROUP _DATA
        END
