; DGH0C96.ASM - skel43 ord-43 (DGROUP) block 15 zone, [0x0c96,0x0f76) = 736 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; exact-offset provider publics published here (the MAIN16 seg-57 law: the public lands AT the target offset):
; @Op43_0c96$qnv @Op43_0ca5$qnv @Op43_0cb1$qnv @Op43_0cc0$qnv @Op43_0ccc$qnv @Op43_0cd9$qnv @Op43_0ced$qnv
;   @Op43_0d03$qnv @Op43_0d19$qnv @Op43_0d2f$qnv @Op43_0d47$qnv @Op43_0d5b$qnv @Op43_0d63$qnv @Op43_0d7c$qnv
;   @Op43_0d8a$qnv @Op43_0d98$qnv @Op43_0da6$qnv @Op43_0db6$qnv @Op43_0dca$qnv @Op43_0de2$qnv @Op43_0def$qnv
;   @Op43_0dfa$qnv @Op43_0e0d$qnv @Op43_0e1b$qnv @Op43_0e2d$qnv @Op43_0e3f$qnv @Op43_0e51$qnv @Op43_0e63$qnv
;   @Op43_0e6c$qnv @Op43_0e7e$qnv @Op43_0e8e$qnv @Op43_0e9f$qnv @Op43_0eb1$qnv @Op43_0ec2$qnv @Op43_0ed5$qnv
;   @Op43_0ee8$qnv
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        PUBLIC  @Op43_0c96$qnv
        PUBLIC  @Op43_0ca5$qnv
        PUBLIC  @Op43_0cb1$qnv
        PUBLIC  @Op43_0cc0$qnv
        PUBLIC  @Op43_0ccc$qnv
        PUBLIC  @Op43_0cd9$qnv
        PUBLIC  @Op43_0ced$qnv
        PUBLIC  @Op43_0d03$qnv
        PUBLIC  @Op43_0d19$qnv
        PUBLIC  @Op43_0d2f$qnv
        PUBLIC  @Op43_0d47$qnv
        PUBLIC  @Op43_0d5b$qnv
        PUBLIC  @Op43_0d63$qnv
        PUBLIC  @Op43_0d7c$qnv
        PUBLIC  @Op43_0d8a$qnv
        PUBLIC  @Op43_0d98$qnv
        PUBLIC  @Op43_0da6$qnv
        PUBLIC  @Op43_0db6$qnv
        PUBLIC  @Op43_0dca$qnv
        PUBLIC  @Op43_0de2$qnv
        PUBLIC  @Op43_0def$qnv
        PUBLIC  @Op43_0dfa$qnv
        PUBLIC  @Op43_0e0d$qnv
        PUBLIC  @Op43_0e1b$qnv
        PUBLIC  @Op43_0e2d$qnv
        PUBLIC  @Op43_0e3f$qnv
        PUBLIC  @Op43_0e51$qnv
        PUBLIC  @Op43_0e63$qnv
        PUBLIC  @Op43_0e6c$qnv
        PUBLIC  @Op43_0e7e$qnv
        PUBLIC  @Op43_0e8e$qnv
        PUBLIC  @Op43_0e9f$qnv
        PUBLIC  @Op43_0eb1$qnv
        PUBLIC  @Op43_0ec2$qnv
        PUBLIC  @Op43_0ed5$qnv
        PUBLIC  @Op43_0ee8$qnv
_DATA   SEGMENT WORD PUBLIC 'DATA'
@Op43_0c96$qnv:                                        ; 0x0c96 provider
        DB 044h, 049h, 041h, 04ch, 04fh, 047h, 020h, 046h, 041h, 049h ; 0x0c96
        DB 04ch, 055h, 052h, 045h, 000h                ; 0x0ca0
@Op43_0ca5$qnv:                                        ; 0x0ca5 provider
        DB 053h, 054h, 052h, 055h, 043h, 054h, 020h, 053h, 049h, 05ah, 045h ; 0x0ca5
        DB 000h                                        ; 0x0cb0
@Op43_0cb1$qnv:                                        ; 0x0cb1 provider
        DB 049h, 04eh, 049h, 054h, 049h, 041h, 04ch, 049h, 05ah, 041h, 054h, 049h, 04fh, 04eh, 000h ; 0x0cb1
@Op43_0cc0$qnv:                                        ; 0x0cc0 provider
        DB 04eh, 04fh, 020h, 054h, 045h, 04dh, 050h, 04ch, 041h, 054h, 045h, 000h ; 0x0cc0
@Op43_0ccc$qnv:                                        ; 0x0ccc provider
        DB 04eh, 04fh, 020h, 048h                      ; 0x0ccc
        DB 049h, 04eh, 053h, 054h, 041h, 04eh, 043h, 045h, 000h ; 0x0cd0
@Op43_0cd9$qnv:                                        ; 0x0cd9 provider
        DB 04ch, 04fh, 041h, 044h, 020h, 053h, 054h    ; 0x0cd9
        DB 052h, 049h, 04eh, 047h, 020h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h ; 0x0ce0
@Op43_0ced$qnv:                                        ; 0x0ced provider
        DB 046h, 049h, 04eh                            ; 0x0ced
        DB 044h, 020h, 052h, 045h, 053h, 04fh, 055h, 052h, 043h, 045h, 020h, 046h, 041h, 049h, 04ch, 055h ; 0x0cf0
        DB 052h, 045h, 000h                            ; 0x0d00
@Op43_0d03$qnv:                                        ; 0x0d03 provider
        DB 04ch, 04fh, 041h, 044h, 020h, 052h, 045h, 053h, 04fh, 055h, 052h, 043h, 045h ; 0x0d03
        DB 020h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h ; 0x0d10
@Op43_0d19$qnv:                                        ; 0x0d19 provider
        DB 04ch, 04fh, 043h, 04bh, 020h, 052h, 045h    ; 0x0d19
        DB 053h, 04fh, 055h, 052h, 043h, 045h, 020h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h ; 0x0d20
@Op43_0d2f$qnv:                                        ; 0x0d2f provider
        DB 04dh                                        ; 0x0d2f
        DB 045h, 04dh, 04fh, 052h, 059h, 020h, 041h, 04ch, 04ch, 04fh, 043h, 041h, 054h, 045h, 020h, 046h ; 0x0d30
        DB 041h, 049h, 04ch, 055h, 052h, 045h, 000h    ; 0x0d40
@Op43_0d47$qnv:                                        ; 0x0d47 provider
        DB 04dh, 045h, 04dh, 04fh, 052h, 059h, 020h, 04ch, 04fh ; 0x0d47
        DB 043h, 04bh, 020h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h ; 0x0d50
@Op43_0d5b$qnv:                                        ; 0x0d5b provider
        DB 04eh, 04fh, 020h, 048h, 04fh                ; 0x0d5b
        DB 04fh, 04bh, 000h                            ; 0x0d60
@Op43_0d63$qnv:                                        ; 0x0d63 provider
        DB 052h, 045h, 047h, 049h, 053h, 054h, 045h, 052h, 020h, 04dh, 045h, 053h, 053h ; 0x0d63
        DB 041h, 047h, 045h, 020h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h ; 0x0d70
@Op43_0d7c$qnv:                                        ; 0x0d7c provider
        DB 050h, 052h, 049h, 04eh                      ; 0x0d7c
        DB 054h, 045h, 052h, 020h, 043h, 04fh, 044h, 045h, 053h, 000h ; 0x0d80
@Op43_0d8a$qnv:                                        ; 0x0d8a provider
        DB 053h, 045h, 054h, 055h, 050h, 020h          ; 0x0d8a
        DB 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h ; 0x0d90
@Op43_0d98$qnv:                                        ; 0x0d98 provider
        DB 050h, 041h, 052h, 053h, 045h, 020h, 046h, 041h ; 0x0d98
        DB 049h, 04ch, 055h, 052h, 045h, 000h          ; 0x0da0
@Op43_0da6$qnv:                                        ; 0x0da6 provider
        DB 052h, 045h, 054h, 020h, 044h, 045h, 046h, 020h, 046h, 041h ; 0x0da6
        DB 049h, 04ch, 055h, 052h, 045h, 000h          ; 0x0db0
@Op43_0db6$qnv:                                        ; 0x0db6 provider
        DB 04ch, 04fh, 041h, 044h, 020h, 044h, 052h, 049h, 056h, 045h ; 0x0db6
        DB 052h, 020h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h ; 0x0dc0
@Op43_0dca$qnv:                                        ; 0x0dca provider
        DB 047h, 045h, 054h, 020h, 044h, 045h          ; 0x0dca
        DB 056h, 049h, 043h, 045h, 020h, 04dh, 04fh, 044h, 045h, 020h, 046h, 041h, 049h, 04ch, 055h, 052h ; 0x0dd0
        DB 045h, 000h                                  ; 0x0de0
@Op43_0de2$qnv:                                        ; 0x0de2 provider
        DB 049h, 04eh, 049h, 054h, 020h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h ; 0x0de2
@Op43_0def$qnv:                                        ; 0x0def provider
        DB 04eh                                        ; 0x0def
        DB 04fh, 020h, 044h, 045h, 056h, 049h, 043h, 045h, 053h, 000h ; 0x0df0
@Op43_0dfa$qnv:                                        ; 0x0dfa provider
        DB 04eh, 04fh, 020h, 044h, 045h, 046h          ; 0x0dfa
        DB 041h, 055h, 04ch, 054h, 020h, 050h, 052h, 049h, 04eh, 054h, 045h, 052h, 000h ; 0x0e00
@Op43_0e0d$qnv:                                        ; 0x0e0d provider
        DB 044h, 04eh, 044h                            ; 0x0e0d
        DB 04dh, 020h, 04dh, 049h, 053h, 04dh, 041h, 054h, 043h, 048h, 000h ; 0x0e10
@Op43_0e1b$qnv:                                        ; 0x0e1b provider
        DB 043h, 052h, 045h, 041h, 054h                ; 0x0e1b
        DB 045h, 020h, 049h, 043h, 020h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h ; 0x0e20
@Op43_0e2d$qnv:                                        ; 0x0e2d provider
        DB 050h, 052h, 049h                            ; 0x0e2d
        DB 04eh, 054h, 045h, 052h, 020h, 04eh, 04fh, 054h, 020h, 046h, 04fh, 055h, 04eh, 044h, 000h ; 0x0e30
@Op43_0e3f$qnv:                                        ; 0x0e3f provider
        DB 044h                                        ; 0x0e3f
        DB 045h, 046h, 041h, 055h, 04ch, 054h, 020h, 044h, 049h, 046h, 046h, 045h, 052h, 045h, 04eh, 054h ; 0x0e40
        DB 000h                                        ; 0x0e50
@Op43_0e51$qnv:                                        ; 0x0e51 provider
        DB 043h, 048h, 04fh, 04fh, 053h, 045h, 020h, 046h, 04fh, 04eh, 054h, 020h, 043h, 04fh, 044h ; 0x0e51
        DB 045h, 053h, 000h                            ; 0x0e60
@Op43_0e63$qnv:                                        ; 0x0e63 provider
        DB 04eh, 04fh, 020h, 046h, 04fh, 04eh, 054h, 053h, 000h ; 0x0e63
@Op43_0e6c$qnv:                                        ; 0x0e6c provider
        DB 04dh, 041h, 058h, 020h                      ; 0x0e6c
        DB 04ch, 045h, 053h, 053h, 020h, 054h, 048h, 041h, 04eh, 020h, 04dh, 049h, 04eh, 000h ; 0x0e70
@Op43_0e7e$qnv:                                        ; 0x0e7e provider
        DB 046h, 049h                                  ; 0x0e7e
        DB 04ch, 045h, 020h, 04eh, 041h, 04dh, 045h, 020h, 043h, 04fh, 044h, 045h, 053h, 000h ; 0x0e80
@Op43_0e8e$qnv:                                        ; 0x0e8e provider
        DB 053h, 055h                                  ; 0x0e8e
        DB 042h, 043h, 04ch, 041h, 053h, 053h, 020h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h ; 0x0e90
@Op43_0e9f$qnv:                                        ; 0x0e9f provider
        DB 049h                                        ; 0x0e9f
        DB 04eh, 056h, 041h, 04ch, 049h, 044h, 020h, 046h, 049h, 04ch, 045h, 020h, 04eh, 041h, 04dh, 045h ; 0x0ea0
        DB 000h                                        ; 0x0eb0
@Op43_0eb1$qnv:                                        ; 0x0eb1 provider
        DB 042h, 055h, 046h, 046h, 045h, 052h, 020h, 054h, 04fh, 04fh, 020h, 053h, 04dh, 041h, 04ch ; 0x0eb1
        DB 04ch, 000h                                  ; 0x0ec0
@Op43_0ec2$qnv:                                        ; 0x0ec2 provider
        DB 046h, 049h, 04eh, 044h, 020h, 052h, 045h, 050h, 04ch, 041h, 043h, 045h, 020h, 043h ; 0x0ec2
        DB 04fh, 044h, 045h, 053h, 000h                ; 0x0ed0
@Op43_0ed5$qnv:                                        ; 0x0ed5 provider
        DB 042h, 055h, 046h, 046h, 045h, 052h, 020h, 04ch, 045h, 04eh, 047h ; 0x0ed5
        DB 054h, 048h, 020h, 05ah, 045h, 052h, 04fh, 000h ; 0x0ee0
@Op43_0ee8$qnv:                                        ; 0x0ee8 provider
        DB 043h, 048h, 04fh, 04fh, 053h, 045h, 020h, 043h ; 0x0ee8
        DB 04fh, 04ch, 04fh, 052h, 020h, 043h, 04fh, 044h, 045h, 053h, 000h, 053h, 06fh, 072h, 072h, 079h ; 0x0ef0
        DB 02ch, 020h, 074h, 068h, 065h, 020h, 073h, 06fh, 066h, 074h, 077h, 061h, 072h, 065h, 020h, 066h ; 0x0f00
        DB 06fh, 072h, 020h, 079h, 06fh, 075h, 072h, 020h, 070h, 072h, 069h, 06eh, 074h, 065h, 072h, 00ah ; 0x0f10
        DB 069h, 073h, 020h, 068h, 061h, 076h, 069h, 06eh, 067h, 020h, 070h, 072h, 06fh, 062h, 06ch, 065h ; 0x0f20
        DB 06dh, 073h, 02eh, 00ah, 050h, 06ch, 065h, 061h, 073h, 065h, 020h, 063h, 06fh, 06eh, 074h, 061h ; 0x0f30
        DB 063h, 074h, 020h, 079h, 06fh, 075h, 072h, 020h, 070h, 072h, 069h, 06eh, 074h, 065h, 072h, 020h ; 0x0f40
        DB 06dh, 061h, 06eh, 075h, 066h, 061h, 063h, 074h, 075h, 072h, 065h, 072h, 02eh, 000h, 077h, 069h ; 0x0f50
        DB 06eh, 064h, 06fh, 077h, 073h, 000h, 064h, 065h, 076h, 069h, 063h, 065h, 000h, 000h, 02ch, 000h ; 0x0f60
        DB 02ch, 000h, 02ch, 000h, 0ffh, 0ffh          ; 0x0f70
_DATA   ENDS
DGROUP  GROUP _DATA
        END
