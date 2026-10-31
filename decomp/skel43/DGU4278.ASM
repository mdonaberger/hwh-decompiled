; DGU4278.ASM - skel43 ord-43 (DGROUP) block 48 zone, [0x4278,0x438a) = 274 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -2030 vs the HH16 layout (measured sync; byte-verified shared).
; exact-offset provider publics published here (the MAIN16 seg-57 law: the public lands AT the target offset):
; @Op43_4278$qnv @Op43_427a$qnv @Op43_427b$qnv @Op43_427c$qnv @Op43_427d$qnv @Op43_427e$qnv @Op43_427f$qnv
;   @Op43_4280$qnv @Op43_4281$qnv @Op43_4282$qnv
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        PUBLIC  @Op43_4278$qnv
        PUBLIC  @Op43_427a$qnv
        PUBLIC  @Op43_427b$qnv
        PUBLIC  @Op43_427c$qnv
        PUBLIC  @Op43_427d$qnv
        PUBLIC  @Op43_427e$qnv
        PUBLIC  @Op43_427f$qnv
        PUBLIC  @Op43_4280$qnv
        PUBLIC  @Op43_4281$qnv
        PUBLIC  @Op43_4282$qnv
_DATA   SEGMENT WORD PUBLIC 'DATA'
@Op43_4278$qnv:                                        ; 0x4278 provider
        DB 02eh, 000h                                  ; 0x4278
@Op43_427a$qnv:                                        ; 0x427a provider
        DB 000h                                        ; 0x427a
@Op43_427b$qnv:                                        ; 0x427b provider
        DB 000h                                        ; 0x427b
@Op43_427c$qnv:                                        ; 0x427c provider
        DB 000h                                        ; 0x427c
@Op43_427d$qnv:                                        ; 0x427d provider
        DB 000h                                        ; 0x427d
@Op43_427e$qnv:                                        ; 0x427e provider
        DB 000h                                        ; 0x427e
@Op43_427f$qnv:                                        ; 0x427f provider
        DB 000h                                        ; 0x427f
@Op43_4280$qnv:                                        ; 0x4280 provider
        DB 000h                                        ; 0x4280
@Op43_4281$qnv:                                        ; 0x4281 provider
        DB 000h                                        ; 0x4281
@Op43_4282$qnv:                                        ; 0x4282 provider
        DB 000h, 000h, 000h, 020h, 020h, 020h, 020h, 020h, 020h, 020h, 020h, 020h, 021h, 021h ; 0x4282
        DB 021h, 021h, 021h, 020h, 020h, 020h, 020h, 020h, 020h, 020h, 020h, 020h, 020h, 020h, 020h, 020h ; 0x4290
        DB 020h, 020h, 020h, 020h, 020h, 081h, 040h, 040h, 040h, 040h, 040h, 040h, 040h, 040h, 040h, 040h ; 0x42a0
        DB 040h, 040h, 040h, 040h, 040h, 012h, 012h, 012h, 012h, 012h, 012h, 012h, 012h, 012h, 012h, 040h ; 0x42b0
        DB 040h, 040h, 040h, 040h, 040h, 040h, 014h, 014h, 014h, 014h, 014h, 014h, 004h, 004h, 004h, 004h ; 0x42c0
        DB 004h, 004h, 004h, 004h, 004h, 004h, 004h, 004h, 004h, 004h, 004h, 004h, 004h, 004h, 004h, 004h ; 0x42d0
        DB 040h, 040h, 040h, 040h, 040h, 040h, 018h, 018h, 018h, 018h, 018h, 018h, 008h, 008h, 008h, 008h ; 0x42e0
        DB 008h, 008h, 008h, 008h, 008h, 008h, 008h, 008h, 008h, 008h, 008h, 008h, 008h, 008h, 008h, 008h ; 0x42f0
        DB 040h, 040h, 040h, 040h, 020h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4300
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4310
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4320
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4330
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4340
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4350
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4360
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x4370
        DB 000h, 000h, 000h, 000h, 000h, 000h, 001h, 000h, 000h, 000h ; 0x4380
_DATA   ENDS
DGROUP  GROUP _DATA
        END
