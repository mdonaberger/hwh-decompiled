; DGU0584.ASM - skel43 ord-43 (DGROUP) block 15 zone, [0x0584,0x0864) = 736 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -1810 vs the HH16 layout (measured sync; byte-verified shared).
; exact-offset provider publics published here (the MAIN16 seg-57 law: the public lands AT the target offset):
; @Op43_0584$qnv @Op43_0593$qnv @Op43_059f$qnv @Op43_05ae$qnv @Op43_05ba$qnv @Op43_05c7$qnv @Op43_05db$qnv
;   @Op43_05f1$qnv @Op43_0607$qnv @Op43_061d$qnv @Op43_0635$qnv @Op43_0649$qnv @Op43_0651$qnv @Op43_066a$qnv
;   @Op43_0678$qnv @Op43_0686$qnv @Op43_0694$qnv @Op43_06a4$qnv @Op43_06b8$qnv @Op43_06d0$qnv @Op43_06dd$qnv
;   @Op43_06e8$qnv @Op43_06fb$qnv @Op43_0709$qnv @Op43_071b$qnv @Op43_072d$qnv @Op43_073f$qnv @Op43_0751$qnv
;   @Op43_075a$qnv @Op43_076c$qnv @Op43_077c$qnv @Op43_078d$qnv @Op43_079f$qnv @Op43_07b0$qnv @Op43_07c3$qnv
;   @Op43_07d6$qnv
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        PUBLIC  @Op43_0584$qnv
        PUBLIC  @Op43_0593$qnv
        PUBLIC  @Op43_059f$qnv
        PUBLIC  @Op43_05ae$qnv
        PUBLIC  @Op43_05ba$qnv
        PUBLIC  @Op43_05c7$qnv
        PUBLIC  @Op43_05db$qnv
        PUBLIC  @Op43_05f1$qnv
        PUBLIC  @Op43_0607$qnv
        PUBLIC  @Op43_061d$qnv
        PUBLIC  @Op43_0635$qnv
        PUBLIC  @Op43_0649$qnv
        PUBLIC  @Op43_0651$qnv
        PUBLIC  @Op43_066a$qnv
        PUBLIC  @Op43_0678$qnv
        PUBLIC  @Op43_0686$qnv
        PUBLIC  @Op43_0694$qnv
        PUBLIC  @Op43_06a4$qnv
        PUBLIC  @Op43_06b8$qnv
        PUBLIC  @Op43_06d0$qnv
        PUBLIC  @Op43_06dd$qnv
        PUBLIC  @Op43_06e8$qnv
        PUBLIC  @Op43_06fb$qnv
        PUBLIC  @Op43_0709$qnv
        PUBLIC  @Op43_071b$qnv
        PUBLIC  @Op43_072d$qnv
        PUBLIC  @Op43_073f$qnv
        PUBLIC  @Op43_0751$qnv
        PUBLIC  @Op43_075a$qnv
        PUBLIC  @Op43_076c$qnv
        PUBLIC  @Op43_077c$qnv
        PUBLIC  @Op43_078d$qnv
        PUBLIC  @Op43_079f$qnv
        PUBLIC  @Op43_07b0$qnv
        PUBLIC  @Op43_07c3$qnv
        PUBLIC  @Op43_07d6$qnv
_DATA   SEGMENT WORD PUBLIC 'DATA'
@Op43_0584$qnv:                                        ; 0x0584 provider
        DB 044h, 049h, 041h, 04ch, 04fh, 047h, 020h, 046h, 041h, 049h, 04ch, 055h ; 0x0584
        DB 052h, 045h, 000h                            ; 0x0590
@Op43_0593$qnv:                                        ; 0x0593 provider
        DB 053h, 054h, 052h, 055h, 043h, 054h, 020h, 053h, 049h, 05ah, 045h, 000h ; 0x0593
@Op43_059f$qnv:                                        ; 0x059f provider
        DB 049h                                        ; 0x059f
        DB 04eh, 049h, 054h, 049h, 041h, 04ch, 049h, 05ah, 041h, 054h, 049h, 04fh, 04eh, 000h ; 0x05a0
@Op43_05ae$qnv:                                        ; 0x05ae provider
        DB 04eh, 04fh                                  ; 0x05ae
        DB 020h, 054h, 045h, 04dh, 050h, 04ch, 041h, 054h, 045h, 000h ; 0x05b0
@Op43_05ba$qnv:                                        ; 0x05ba provider
        DB 04eh, 04fh, 020h, 048h, 049h, 04eh          ; 0x05ba
        DB 053h, 054h, 041h, 04eh, 043h, 045h, 000h    ; 0x05c0
@Op43_05c7$qnv:                                        ; 0x05c7 provider
        DB 04ch, 04fh, 041h, 044h, 020h, 053h, 054h, 052h, 049h ; 0x05c7
        DB 04eh, 047h, 020h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h ; 0x05d0
@Op43_05db$qnv:                                        ; 0x05db provider
        DB 046h, 049h, 04eh, 044h, 020h                ; 0x05db
        DB 052h, 045h, 053h, 04fh, 055h, 052h, 043h, 045h, 020h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h ; 0x05e0
        DB 000h                                        ; 0x05f0
@Op43_05f1$qnv:                                        ; 0x05f1 provider
        DB 04ch, 04fh, 041h, 044h, 020h, 052h, 045h, 053h, 04fh, 055h, 052h, 043h, 045h, 020h, 046h ; 0x05f1
        DB 041h, 049h, 04ch, 055h, 052h, 045h, 000h    ; 0x0600
@Op43_0607$qnv:                                        ; 0x0607 provider
        DB 04ch, 04fh, 043h, 04bh, 020h, 052h, 045h, 053h, 04fh ; 0x0607
        DB 055h, 052h, 043h, 045h, 020h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h ; 0x0610
@Op43_061d$qnv:                                        ; 0x061d provider
        DB 04dh, 045h, 04dh                            ; 0x061d
        DB 04fh, 052h, 059h, 020h, 041h, 04ch, 04ch, 04fh, 043h, 041h, 054h, 045h, 020h, 046h, 041h, 049h ; 0x0620
        DB 04ch, 055h, 052h, 045h, 000h                ; 0x0630
@Op43_0635$qnv:                                        ; 0x0635 provider
        DB 04dh, 045h, 04dh, 04fh, 052h, 059h, 020h, 04ch, 04fh, 043h, 04bh ; 0x0635
        DB 020h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h ; 0x0640
@Op43_0649$qnv:                                        ; 0x0649 provider
        DB 04eh, 04fh, 020h, 048h, 04fh, 04fh, 04bh    ; 0x0649
        DB 000h                                        ; 0x0650
@Op43_0651$qnv:                                        ; 0x0651 provider
        DB 052h, 045h, 047h, 049h, 053h, 054h, 045h, 052h, 020h, 04dh, 045h, 053h, 053h, 041h, 047h ; 0x0651
        DB 045h, 020h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h ; 0x0660
@Op43_066a$qnv:                                        ; 0x066a provider
        DB 050h, 052h, 049h, 04eh, 054h, 045h          ; 0x066a
        DB 052h, 020h, 043h, 04fh, 044h, 045h, 053h, 000h ; 0x0670
@Op43_0678$qnv:                                        ; 0x0678 provider
        DB 053h, 045h, 054h, 055h, 050h, 020h, 046h, 041h ; 0x0678
        DB 049h, 04ch, 055h, 052h, 045h, 000h          ; 0x0680
@Op43_0686$qnv:                                        ; 0x0686 provider
        DB 050h, 041h, 052h, 053h, 045h, 020h, 046h, 041h, 049h, 04ch ; 0x0686
        DB 055h, 052h, 045h, 000h                      ; 0x0690
@Op43_0694$qnv:                                        ; 0x0694 provider
        DB 052h, 045h, 054h, 020h, 044h, 045h, 046h, 020h, 046h, 041h, 049h, 04ch ; 0x0694
        DB 055h, 052h, 045h, 000h                      ; 0x06a0
@Op43_06a4$qnv:                                        ; 0x06a4 provider
        DB 04ch, 04fh, 041h, 044h, 020h, 044h, 052h, 049h, 056h, 045h, 052h, 020h ; 0x06a4
        DB 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h ; 0x06b0
@Op43_06b8$qnv:                                        ; 0x06b8 provider
        DB 047h, 045h, 054h, 020h, 044h, 045h, 056h, 049h ; 0x06b8
        DB 043h, 045h, 020h, 04dh, 04fh, 044h, 045h, 020h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h ; 0x06c0
@Op43_06d0$qnv:                                        ; 0x06d0 provider
        DB 049h, 04eh, 049h, 054h, 020h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h ; 0x06d0
@Op43_06dd$qnv:                                        ; 0x06dd provider
        DB 04eh, 04fh, 020h                            ; 0x06dd
        DB 044h, 045h, 056h, 049h, 043h, 045h, 053h, 000h ; 0x06e0
@Op43_06e8$qnv:                                        ; 0x06e8 provider
        DB 04eh, 04fh, 020h, 044h, 045h, 046h, 041h, 055h ; 0x06e8
        DB 04ch, 054h, 020h, 050h, 052h, 049h, 04eh, 054h, 045h, 052h, 000h ; 0x06f0
@Op43_06fb$qnv:                                        ; 0x06fb provider
        DB 044h, 04eh, 044h, 04dh, 020h                ; 0x06fb
        DB 04dh, 049h, 053h, 04dh, 041h, 054h, 043h, 048h, 000h ; 0x0700
@Op43_0709$qnv:                                        ; 0x0709 provider
        DB 043h, 052h, 045h, 041h, 054h, 045h, 020h    ; 0x0709
        DB 049h, 043h, 020h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h ; 0x0710
@Op43_071b$qnv:                                        ; 0x071b provider
        DB 050h, 052h, 049h, 04eh, 054h                ; 0x071b
        DB 045h, 052h, 020h, 04eh, 04fh, 054h, 020h, 046h, 04fh, 055h, 04eh, 044h, 000h ; 0x0720
@Op43_072d$qnv:                                        ; 0x072d provider
        DB 044h, 045h, 046h                            ; 0x072d
        DB 041h, 055h, 04ch, 054h, 020h, 044h, 049h, 046h, 046h, 045h, 052h, 045h, 04eh, 054h, 000h ; 0x0730
@Op43_073f$qnv:                                        ; 0x073f provider
        DB 043h                                        ; 0x073f
        DB 048h, 04fh, 04fh, 053h, 045h, 020h, 046h, 04fh, 04eh, 054h, 020h, 043h, 04fh, 044h, 045h, 053h ; 0x0740
        DB 000h                                        ; 0x0750
@Op43_0751$qnv:                                        ; 0x0751 provider
        DB 04eh, 04fh, 020h, 046h, 04fh, 04eh, 054h, 053h, 000h ; 0x0751
@Op43_075a$qnv:                                        ; 0x075a provider
        DB 04dh, 041h, 058h, 020h, 04ch, 045h          ; 0x075a
        DB 053h, 053h, 020h, 054h, 048h, 041h, 04eh, 020h, 04dh, 049h, 04eh, 000h ; 0x0760
@Op43_076c$qnv:                                        ; 0x076c provider
        DB 046h, 049h, 04ch, 045h                      ; 0x076c
        DB 020h, 04eh, 041h, 04dh, 045h, 020h, 043h, 04fh, 044h, 045h, 053h, 000h ; 0x0770
@Op43_077c$qnv:                                        ; 0x077c provider
        DB 053h, 055h, 042h, 043h                      ; 0x077c
        DB 04ch, 041h, 053h, 053h, 020h, 046h, 041h, 049h, 04ch, 055h, 052h, 045h, 000h ; 0x0780
@Op43_078d$qnv:                                        ; 0x078d provider
        DB 049h, 04eh, 056h                            ; 0x078d
        DB 041h, 04ch, 049h, 044h, 020h, 046h, 049h, 04ch, 045h, 020h, 04eh, 041h, 04dh, 045h, 000h ; 0x0790
@Op43_079f$qnv:                                        ; 0x079f provider
        DB 042h                                        ; 0x079f
        DB 055h, 046h, 046h, 045h, 052h, 020h, 054h, 04fh, 04fh, 020h, 053h, 04dh, 041h, 04ch, 04ch, 000h ; 0x07a0
@Op43_07b0$qnv:                                        ; 0x07b0 provider
        DB 046h, 049h, 04eh, 044h, 020h, 052h, 045h, 050h, 04ch, 041h, 043h, 045h, 020h, 043h, 04fh, 044h ; 0x07b0
        DB 045h, 053h, 000h                            ; 0x07c0
@Op43_07c3$qnv:                                        ; 0x07c3 provider
        DB 042h, 055h, 046h, 046h, 045h, 052h, 020h, 04ch, 045h, 04eh, 047h, 054h, 048h ; 0x07c3
        DB 020h, 05ah, 045h, 052h, 04fh, 000h          ; 0x07d0
@Op43_07d6$qnv:                                        ; 0x07d6 provider
        DB 043h, 048h, 04fh, 04fh, 053h, 045h, 020h, 043h, 04fh, 04ch ; 0x07d6
        DB 04fh, 052h, 020h, 043h, 04fh, 044h, 045h, 053h, 000h, 053h, 06fh, 072h, 072h, 079h, 02ch, 020h ; 0x07e0
        DB 074h, 068h, 065h, 020h, 073h, 06fh, 066h, 074h, 077h, 061h, 072h, 065h, 020h, 066h, 06fh, 072h ; 0x07f0
        DB 020h, 079h, 06fh, 075h, 072h, 020h, 070h, 072h, 069h, 06eh, 074h, 065h, 072h, 00ah, 069h, 073h ; 0x0800
        DB 020h, 068h, 061h, 076h, 069h, 06eh, 067h, 020h, 070h, 072h, 06fh, 062h, 06ch, 065h, 06dh, 073h ; 0x0810
        DB 02eh, 00ah, 050h, 06ch, 065h, 061h, 073h, 065h, 020h, 063h, 06fh, 06eh, 074h, 061h, 063h, 074h ; 0x0820
        DB 020h, 079h, 06fh, 075h, 072h, 020h, 070h, 072h, 069h, 06eh, 074h, 065h, 072h, 020h, 06dh, 061h ; 0x0830
        DB 06eh, 075h, 066h, 061h, 063h, 074h, 075h, 072h, 065h, 072h, 02eh, 000h, 077h, 069h, 06eh, 064h ; 0x0840
        DB 06fh, 077h, 073h, 000h, 064h, 065h, 076h, 069h, 063h, 065h, 000h, 000h, 02ch, 000h, 02ch, 000h ; 0x0850
        DB 02ch, 000h, 0ffh, 0ffh                      ; 0x0860
_DATA   ENDS
DGROUP  GROUP _DATA
        END
