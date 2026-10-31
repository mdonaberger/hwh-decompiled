; DGU36F0.ASM - skel43 ord-43 (DGROUP) block 38b zone, [0x36f0,0x37ee) = 254 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -6034 vs the HH16 layout (measured sync; byte-verified shared).
; DD carriers (all sites ff ff 00 00 loader cells; TLINK emits the POINTER records; the cand DGDDE sites boot-prove
;   the same-OBJ self-DD emission):
;   site 0x37ea -> (40,0x0060)
; exact-offset provider publics published here (the MAIN16 seg-57 law: the public lands AT the target offset):
;   @Op43_36f0$qnv @Op43_36f7$qnv @Op43_36fc$qnv @Op43_3705$qnv @Op43_370f$qnv @Op43_3715$qnv
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        EXTRN   @Op40_0060$qnv:FAR
        PUBLIC  @Op43_36f0$qnv
        PUBLIC  @Op43_36f7$qnv
        PUBLIC  @Op43_36fc$qnv
        PUBLIC  @Op43_3705$qnv
        PUBLIC  @Op43_370f$qnv
        PUBLIC  @Op43_3715$qnv
_DATA   SEGMENT WORD PUBLIC 'DATA'
@Op43_36f0$qnv:                                        ; 0x36f0 provider
        DB 044h, 04fh, 04dh, 041h, 049h, 04eh, 000h    ; 0x36f0
@Op43_36f7$qnv:                                        ; 0x36f7 provider
        DB 053h, 049h, 04eh, 047h, 000h                ; 0x36f7
@Op43_36fc$qnv:                                        ; 0x36fc provider
        DB 04fh, 056h, 045h, 052h                      ; 0x36fc
        DB 046h, 04ch, 04fh, 057h, 000h                ; 0x3700
@Op43_3705$qnv:                                        ; 0x3705 provider
        DB 055h, 04eh, 044h, 045h, 052h, 046h, 04ch, 04fh, 057h, 000h ; 0x3705
@Op43_370f$qnv:                                        ; 0x370f provider
        DB 054h                                        ; 0x370f
        DB 04ch, 04fh, 053h, 053h, 000h                ; 0x3710
@Op43_3715$qnv:                                        ; 0x3715 provider
        DB 050h, 04ch, 04fh, 053h, 053h, 000h, 000h, 000h, 000h, 080h, 07fh ; 0x3715
        DB 000h, 000h, 080h, 0ffh, 000h, 000h, 0c0h, 0ffh, 000h, 000h, 0c0h, 07fh, 000h, 000h, 000h, 000h ; 0x3720
        DB 000h, 000h, 0f0h, 07fh, 025h, 073h, 03ah, 020h, 025h, 073h, 020h, 065h, 072h, 072h, 06fh, 072h ; 0x3730
        DB 00ah, 000h, 000h, 000h, 000h, 000h, 080h, 004h, 0f8h, 0ffh, 070h, 06fh, 077h, 000h, 070h, 06fh ; 0x3740
        DB 077h, 000h, 000h, 000h, 000h, 000h, 020h, 000h, 0f8h, 07fh, 073h, 071h, 072h, 074h, 000h, 000h ; 0x3750
        DB 000h, 000h, 080h, 03fh, 000h, 000h, 020h, 041h, 000h, 000h, 0c8h, 042h, 000h, 000h, 07ah, 044h ; 0x3760
        DB 000h, 040h, 01ch, 046h, 000h, 050h, 0c3h, 047h, 000h, 024h, 074h, 049h, 080h, 096h, 018h, 04bh ; 0x3770
        DB 020h, 0bch, 0beh, 04ch, 000h, 080h, 0e0h, 037h, 079h, 0c3h, 041h, 043h, 09eh, 0b5h, 070h, 02bh ; 0x3780
        DB 0a8h, 0adh, 0c5h, 09dh, 069h, 040h, 0d5h, 0a6h, 0cfh, 0ffh, 049h, 01fh, 078h, 0c2h, 0d3h, 040h ; 0x3790
        DB 0e0h, 08ch, 0e9h, 080h, 0c9h, 047h, 0bah, 093h, 0a8h, 041h, 08eh, 0deh, 0f9h, 09dh, 0fbh, 0ebh ; 0x37a0
        DB 07eh, 0aah, 051h, 043h, 0c7h, 091h, 00eh, 0a6h, 0aeh, 0a0h, 019h, 0e3h, 0a3h, 046h, 017h, 00ch ; 0x37b0
        DB 075h, 081h, 086h, 075h, 076h, 0c9h, 048h, 04dh, 0e5h, 05dh, 03dh, 0c5h, 05dh, 03bh, 08bh, 09eh ; 0x37c0
        DB 092h, 05ah, 09bh, 097h, 020h, 08ah, 002h, 052h, 060h, 0c4h, 025h, 075h, 000h, 000h, 080h, 07fh ; 0x37d0
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x37e0
        DD      FAR PTR @Op40_0060$qnv                 ; 0x37ea -> (40,0x0060) EMITTED
_DATA   ENDS
DGROUP  GROUP _DATA
        END
