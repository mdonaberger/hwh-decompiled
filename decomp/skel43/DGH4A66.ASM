; DGH4A66.ASM - skel43 ord-43 (DGROUP) block 48 zone, [0x4a66,0x4b78) = 274 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; exact-offset provider publics published here (the MAIN16 seg-57 law: the public lands AT the target offset):
; @Op43_4a66$qnv @Op43_4a68$qnv @Op43_4a69$qnv @Op43_4a6a$qnv @Op43_4a6b$qnv @Op43_4a6c$qnv @Op43_4a6d$qnv
;   @Op43_4a6e$qnv @Op43_4a6f$qnv @Op43_4a70$qnv
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        PUBLIC  @Op43_4a66$qnv
        PUBLIC  @Op43_4a68$qnv
        PUBLIC  @Op43_4a69$qnv
        PUBLIC  @Op43_4a6a$qnv
        PUBLIC  @Op43_4a6b$qnv
        PUBLIC  @Op43_4a6c$qnv
        PUBLIC  @Op43_4a6d$qnv
        PUBLIC  @Op43_4a6e$qnv
        PUBLIC  @Op43_4a6f$qnv
        PUBLIC  @Op43_4a70$qnv
_DATA   SEGMENT WORD PUBLIC 'DATA'
@Op43_4a66$qnv:                                        ; 0x4a66 provider
        DB 02eh, 000h                                  ; 0x4a66
@Op43_4a68$qnv:                                        ; 0x4a68 provider
        DB 000h                                        ; 0x4a68
@Op43_4a69$qnv:                                        ; 0x4a69 provider
        DB 000h                                        ; 0x4a69
@Op43_4a6a$qnv:                                        ; 0x4a6a provider
        DB 000h                                        ; 0x4a6a
@Op43_4a6b$qnv:                                        ; 0x4a6b provider
        DB 000h                                        ; 0x4a6b
@Op43_4a6c$qnv:                                        ; 0x4a6c provider
        DB 000h                                        ; 0x4a6c
@Op43_4a6d$qnv:                                        ; 0x4a6d provider
        DB 000h                                        ; 0x4a6d
@Op43_4a6e$qnv:                                        ; 0x4a6e provider
        DB 000h                                        ; 0x4a6e
@Op43_4a6f$qnv:                                        ; 0x4a6f provider
        DB 000h                                        ; 0x4a6f
@Op43_4a70$qnv:                                        ; 0x4a70 provider
        DB 000h, 000h, 000h, 020h, 020h, 020h, 020h, 020h, 020h, 020h, 020h, 020h, 021h, 021h, 021h, 021h ; 0x4a70
        DB 021h, 020h, 020h, 020h, 020h, 020h, 020h, 020h, 020h, 020h, 020h, 020h, 020h, 020h, 020h, 020h ; 0x4a80
        DB 020h, 020h, 020h, 081h, 040h, 040h, 040h, 040h, 040h, 040h, 040h, 040h, 040h, 040h, 040h, 040h ; 0x4a90
        DB 040h, 040h, 040h, 012h, 012h, 012h, 012h, 012h, 012h, 012h, 012h, 012h, 012h, 040h, 040h, 040h ; 0x4aa0
        DB 040h, 040h, 040h, 040h, 014h, 014h, 014h, 014h, 014h, 014h, 004h, 004h, 004h, 004h, 004h, 004h ; 0x4ab0
        DB 004h, 004h, 004h, 004h, 004h, 004h, 004h, 004h, 004h, 004h, 004h, 004h, 004h, 004h, 040h, 040h ; 0x4ac0
        DB 040h, 040h, 040h, 040h, 018h, 018h, 018h, 018h, 018h, 018h, 008h, 008h, 008h, 008h, 008h, 008h ; 0x4ad0
        DB 008h, 008h, 008h, 008h, 008h, 008h, 008h, 008h, 008h, 008h, 008h, 008h, 008h, 008h, 040h, 040h ; 0x4ae0
        DB 040h, 040h, 020h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4af0
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4b00
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4b10
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4b20
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4b30
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4b40
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4b50
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4b60
        DB 000h, 000h, 000h, 000h, 001h, 000h, 000h, 000h ; 0x4b70
_DATA   ENDS
DGROUP  GROUP _DATA
        END
