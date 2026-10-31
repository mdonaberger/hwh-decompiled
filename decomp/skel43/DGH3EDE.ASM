; DGH3EDE.ASM - skel43 ord-43 (DGROUP) block 38b zone, [0x3ede,0x3fdc) = 254 B of HH16.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; DD carriers (all sites ff ff 00 00 loader cells; TLINK emits the POINTER records; the cand DGDDE sites boot-prove
;   the same-OBJ self-DD emission):
;   site 0x3fd8 -> (40,0x0060)
; exact-offset provider publics published here (the MAIN16 seg-57 law: the public lands AT the target offset):
;   @Op43_3ede$qnv @Op43_3ee5$qnv @Op43_3eea$qnv @Op43_3ef3$qnv @Op43_3efd$qnv @Op43_3f03$qnv
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        EXTRN   @Op40_0060$qnv:FAR
        PUBLIC  @Op43_3ede$qnv
        PUBLIC  @Op43_3ee5$qnv
        PUBLIC  @Op43_3eea$qnv
        PUBLIC  @Op43_3ef3$qnv
        PUBLIC  @Op43_3efd$qnv
        PUBLIC  @Op43_3f03$qnv
_DATA   SEGMENT WORD PUBLIC 'DATA'
@Op43_3ede$qnv:                                        ; 0x3ede provider
        DB 044h, 04fh                                  ; 0x3ede
        DB 04dh, 041h, 049h, 04eh, 000h                ; 0x3ee0
@Op43_3ee5$qnv:                                        ; 0x3ee5 provider
        DB 053h, 049h, 04eh, 047h, 000h                ; 0x3ee5
@Op43_3eea$qnv:                                        ; 0x3eea provider
        DB 04fh, 056h, 045h, 052h, 046h, 04ch          ; 0x3eea
        DB 04fh, 057h, 000h                            ; 0x3ef0
@Op43_3ef3$qnv:                                        ; 0x3ef3 provider
        DB 055h, 04eh, 044h, 045h, 052h, 046h, 04ch, 04fh, 057h, 000h ; 0x3ef3
@Op43_3efd$qnv:                                        ; 0x3efd provider
        DB 054h, 04ch, 04fh                            ; 0x3efd
        DB 053h, 053h, 000h                            ; 0x3f00
@Op43_3f03$qnv:                                        ; 0x3f03 provider
        DB 050h, 04ch, 04fh, 053h, 053h, 000h, 000h, 000h, 000h, 080h, 07fh, 000h, 000h ; 0x3f03
        DB 080h, 0ffh, 000h, 000h, 0c0h, 0ffh, 000h, 000h, 0c0h, 07fh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3f10
        DB 0f0h, 07fh, 025h, 073h, 03ah, 020h, 025h, 073h, 020h, 065h, 072h, 072h, 06fh, 072h, 00ah, 000h ; 0x3f20
        DB 000h, 000h, 000h, 000h, 080h, 004h, 0f8h, 0ffh, 070h, 06fh, 077h, 000h, 070h, 06fh, 077h, 000h ; 0x3f30
        DB 000h, 000h, 000h, 000h, 020h, 000h, 0f8h, 07fh, 073h, 071h, 072h, 074h, 000h, 000h, 000h, 000h ; 0x3f40
        DB 080h, 03fh, 000h, 000h, 020h, 041h, 000h, 000h, 0c8h, 042h, 000h, 000h, 07ah, 044h, 000h, 040h ; 0x3f50
        DB 01ch, 046h, 000h, 050h, 0c3h, 047h, 000h, 024h, 074h, 049h, 080h, 096h, 018h, 04bh, 020h, 0bch ; 0x3f60
        DB 0beh, 04ch, 000h, 080h, 0e0h, 037h, 079h, 0c3h, 041h, 043h, 09eh, 0b5h, 070h, 02bh, 0a8h, 0adh ; 0x3f70
        DB 0c5h, 09dh, 069h, 040h, 0d5h, 0a6h, 0cfh, 0ffh, 049h, 01fh, 078h, 0c2h, 0d3h, 040h, 0e0h, 08ch ; 0x3f80
        DB 0e9h, 080h, 0c9h, 047h, 0bah, 093h, 0a8h, 041h, 08eh, 0deh, 0f9h, 09dh, 0fbh, 0ebh, 07eh, 0aah ; 0x3f90
        DB 051h, 043h, 0c7h, 091h, 00eh, 0a6h, 0aeh, 0a0h, 019h, 0e3h, 0a3h, 046h, 017h, 00ch, 075h, 081h ; 0x3fa0
        DB 086h, 075h, 076h, 0c9h, 048h, 04dh, 0e5h, 05dh, 03dh, 0c5h, 05dh, 03bh, 08bh, 09eh, 092h, 05ah ; 0x3fb0
        DB 09bh, 097h, 020h, 08ah, 002h, 052h, 060h, 0c4h, 025h, 075h, 000h, 000h, 080h, 07fh, 000h, 000h ; 0x3fc0
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3fd0
        DD      FAR PTR @Op40_0060$qnv                 ; 0x3fd8 -> (40,0x0060) EMITTED
_DATA   ENDS
DGROUP  GROUP _DATA
        END
