; DG3674T.ASM - DGROUP wall-2b carrier: WORD-table islands + STRING WALL 4 (spec blocks 12-13: '2BCD3FGH4JKLMN5PQRST67W8YZ', 'extensions', 'win.ini', 'theatrix.ini', the paren-writer block, '%d is an odd UpdateStageInstruction', 'atempt reset-maintain nil character').
; [0x3674,0x38cb) = 599 B of MAIN16.DLL ord 57, bytes verbatim
; (ticket 005-task-dgroup-wall2b, org run 20261022-1753, 2026-10-22).
; Cut at the zero-run seams of the walk (seams >=8 B: 0x2cf9, 0x365f/0x3660,
; 0x38ca/0x38cb); no seam inside this span (largest zero run 2 B), so the
; span is ONE cell.
;
; RETIREMENT DISPOSITION (the DG3D28T law): staged period-TASM carrier for
; the app TUs whose _DATA lands here; when the owning BCC TUs compile
; (spec sec.8 step 3/5, the decomp owner map), their data replaces this
; cell at the same slot and DG3674T retires. ZERO fixup records originate
; here: measured, ord 57 has NO record with site offset in
; [0x2cf9,0x3d28) - blocks 7-15 carry no in-seg POINTER cells (spec
; sec.2/5). The 292 consumer records are all st2 OFFSET from 11 app
; segments (o13..o54), no ord-27 debt rows.
;
; UNLOCK PUBLICS (labels only at the t2s the records hit):
;   0x3784  aData3784        20 recs (o51:20): data island head (' ' + WORD table into the 'needed to c...' literals)
;   0x37fc  sOddUpdIns       22 recs (o18:1 o52:21): '%d is an odd UpdateStageInstruction'
;   0x3820  sAtemptReset     24 recs (o41:1 o52:23): 'atempt reset-maintain nil character'
;
; WIRING: slots BETWEEN DG2C90T.OBJ and DG3D28T.OBJ in S27CUT-A.RSP (the
; link-order law, dgroup-main16-spec sec.8: C0D -> wall TUs -> ladder ->
; blocks 7-15 -> DG3D28T). Erases the last interim parity pad: DG3D28T
; returns to its FINAL even 0x3d28; predicted DGROUP 17,428 (0x4414).
; Start EVEN. TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB      005h,031h                                      ; 0x3674
        DB      000h,000h                                      ; 0x3676
        DB      054h                                           ; 0x3678
        DB      000h,000h,000h                                 ; 0x3679
        DB      009h,002h                                      ; 0x367c
        DB      000h,000h                                      ; 0x367e
        DB      074h,019h                                      ; 0x3680
        DB      000h,000h                                      ; 0x3682
        DB      014h,021h                                      ; 0x3684
        DB      000h,000h                                      ; 0x3686
        DB      06Bh,006h                                      ; 0x3688
        DB      000h,000h                                      ; 0x368a
        DB      067h,005h                                      ; 0x368c
        DB      000h,000h                                      ; 0x368e
        DB      01Dh,0AAh                                      ; 0x3690
        DB      000h,000h                                      ; 0x3692
        DB      0F3h,017h                                      ; 0x3694
        DB      000h,000h                                      ; 0x3696
        DB      05Ah,012h                                      ; 0x3698
        DB      000h,000h                                      ; 0x369a
        DB      0B9h,001h                                      ; 0x369c
        DB      000h,000h                                      ; 0x369e
        DB      033h,00Bh                                      ; 0x36a0
        DB      000h,000h                                      ; 0x36a2
        DB      088h,0FFh                                      ; 0x36a4
        DB      000h,000h                                      ; 0x36a6
        DB      04Ch,014h                                      ; 0x36a8
        DB      000h,000h                                      ; 0x36aa
        DB      04Ah,005h                                      ; 0x36ac
        DB      000h,000h                                      ; 0x36ae
        DB      06Bh,08Ah                                      ; 0x36b0
        DB      000h,000h                                      ; 0x36b2
        DB      048h,012h                                      ; 0x36b4
        DB      000h,000h                                      ; 0x36b6
        DB      040h                                           ; 0x36b8
        DB      000h,000h,000h                                 ; 0x36b9
        DB      060h,003h                                      ; 0x36bc
        DB      000h,000h                                      ; 0x36be
        DB      036h                                           ; 0x36c0
        DB      000h,000h,000h                                 ; 0x36c1
        DB      091h,006h                                      ; 0x36c4
        DB      000h,000h                                      ; 0x36c6
        DB      013h,018h                                      ; 0x36c8
        DB      000h,000h                                      ; 0x36ca
        DB      086h                                           ; 0x36cc
        DB      000h,000h,000h                                 ; 0x36cd
        DB      0F6h,01Fh                                      ; 0x36d0
        DB      000h,000h                                      ; 0x36d2
        DB      0B8h                                           ; 0x36d4
        DB      000h,000h,000h                                 ; 0x36d5
        DB      019h,01Fh                                      ; 0x36d8
        DB      000h,000h                                      ; 0x36da
        DB      08Bh,00Ch                                      ; 0x36dc
        DB      000h,000h                                      ; 0x36de
        DB      '^"',0                                        ; 0x36e0
        DB      000h                                           ; 0x36e3
        DB      0F9h,0A9h                                      ; 0x36e4
        DB      000h,000h                                      ; 0x36e6
        DB      03Bh,015h                                      ; 0x36e8
        DB      000h,000h                                      ; 0x36ea
        DB      06Eh,006h                                      ; 0x36ec
        DB      000h,000h                                      ; 0x36ee
        DB      0E1h,01Fh                                      ; 0x36f0
        DB      000h,000h                                      ; 0x36f2
        DB      02Fh,019h                                      ; 0x36f4
        DB      000h,000h                                      ; 0x36f6
        DB      0D7h,024h                                      ; 0x36f8
        DB      000h,000h                                      ; 0x36fa
        DB      055h,001h                                      ; 0x36fc
        DB      000h,000h                                      ; 0x36fe
        DB      0F5h,024h                                      ; 0x3700
        DB      000h,000h                                      ; 0x3702
        DB      086h,002h                                      ; 0x3704
        DB      000h,000h                                      ; 0x3706
        DB      049h,010h                                      ; 0x3708
        DB      000h,000h                                      ; 0x370a
        DB      0AAh,01Fh                                      ; 0x370c
        DB      000h,000h                                      ; 0x370e
        DB      017h                                           ; 0x3710
        DB      000h,000h,000h                                 ; 0x3711
        DB      '2BCD3FGH4JKLMN5PQRST67W8YZ',0                ; 0x3714
        DB      'extensions',0                                ; 0x372f
        DB      'sho',0                                       ; 0x373a
        DB      000h                                           ; 0x373e
        DB      'win.ini',0                                   ; 0x373f
        DB      'HOLLY',0                                     ; 0x3747
        DB      'ID%d',0                                      ; 0x374d
        DB      'CVPP',0                                      ; 0x3752
        DB      000h                                           ; 0x3757
        DB      'theatrix.ini',0                              ; 0x3758
        DB      'ID%d',0                                      ; 0x3765
        DB      'CVPP',0                                      ; 0x376a
        DB      'theatrix.ini',0                              ; 0x376f
        DB      'rite',0                                      ; 0x377c
        DB      020h                                           ; 0x3781
        DB      000h,000h                                      ; 0x3782
aData3784 LABEL BYTE
        PUBLIC  aData3784
        DB      020h,000h,020h,020h,000h,06Eh,065h,065h,064h,065h,064h,020h ; 0x3784
        DB      074h,06Fh,020h,063h,06Fh,06Eh,073h,074h,072h,075h,063h,074h ; 0x3790
        DB      020h,061h,020h,054h,06Fh,06Bh,065h,06Eh,020h,062h,075h,074h ; 0x379c
        DB      073h,020h,069h,074h,073h,020h,061h,06Eh,020h,061h,062h,073h ; 0x37a8
        DB      074h,072h,061h,063h,074h,020h,063h,06Ch,061h,073h,073h,000h ; 0x37b4
        DB      028h                                           ; 0x37c0
        DB      000h,000h                                      ; 0x37c1
        DB      028h,000h,029h,020h,020h,000h,03Bh,020h,000h,029h,020h,020h ; 0x37c3
        DB      000h,028h                                      ; 0x37cf
        DB      000h,000h                                      ; 0x37d1
        DB      028h,000h,028h,000h,029h,020h,020h,000h,03Bh,020h,000h,029h ; 0x37d3
        DB      020h,020h,000h,029h,020h,020h,000h,028h        ; 0x37df
        DB      000h,000h                                      ; 0x37e7
        DB      028h,000h,028h,000h,029h,020h,020h,000h,03Bh,020h,000h,029h ; 0x37e9
        DB      020h,020h,000h,029h,020h,020h,000h             ; 0x37f5
sOddUpdIns LABEL BYTE
        PUBLIC  sOddUpdIns
        DB      '%d is an odd UpdateStageInstruction',0       ; 0x37fc
sAtemptReset LABEL BYTE
        PUBLIC  sAtemptReset
        DB      061h,074h,065h,06Dh,070h,074h,020h,072h,065h,073h,065h,074h ; 0x3820
        DB      02Dh,06Dh,061h,069h,06Eh,074h,061h,069h,06Eh,020h,06Eh,069h ; 0x382c
        DB      06Ch,020h,063h,068h,061h,072h,061h,063h,074h,065h,072h,000h ; 0x3838
        DB      06Dh,069h,073h,073h,069h,06Eh,067h,020h,053h,065h,074h,074h ; 0x3844
        DB      069h,06Eh,067h,020h,074h,06Fh,06Bh,065h,06Eh,020h,066h,06Fh ; 0x3850
        DB      072h,020h,06Dh,06Fh,06Fh,064h,000h,06Dh,069h,073h,073h,069h ; 0x385c
        DB      06Eh,067h,020h,053h,065h,074h,074h,069h,06Eh,067h,020h,074h ; 0x3868
        DB      06Fh,06Bh,065h,06Eh,020h,066h,06Fh,072h,020h,070h,06Fh,073h ; 0x3874
        DB      065h,000h,06Dh,069h,073h,073h,069h,06Eh,067h,020h,053h,065h ; 0x3880
        DB      074h,074h,069h,06Eh,067h,020h,074h,06Fh,06Bh,065h,06Eh,020h ; 0x388c
        DB      066h,06Fh,072h,020h,070h,06Fh,073h,069h,074h,069h,06Fh,06Eh ; 0x3898
        DB      000h,06Dh,069h,073h,073h,069h,06Eh,067h,020h,053h,065h,074h ; 0x38a4
        DB      074h,069h,06Eh,067h,020h,074h,06Fh,06Bh,065h,06Eh,020h,066h ; 0x38b0
        DB      06Fh,072h,020h,06Fh,072h,069h,065h,06Eh,074h,061h,074h,069h ; 0x38bc
        DB      06Fh,06Eh,000h                                 ; 0x38c8
_DATA   ENDS
DGROUP  GROUP _DATA
        END
