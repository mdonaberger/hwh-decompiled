; DG2CF9T.ASM - DGROUP wall-2b carrier: zero array B (spec block 7): the 258-B zero array, fixup-only consumers (o48:24 + o13/o18/o41 singles, all at anchor 0x2cfa = base+1).
; [0x2cf9,0x2dfb) = 258 B of MAIN16.DLL ord 57, bytes verbatim
; (ticket 005-task-dgroup-wall2b, org run 20261022-1753, 2026-10-22).
; Cut at the zero-run seams of the walk (seams >=8 B: 0x2cf9, 0x365f/0x3660,
; 0x38ca/0x38cb); no seam inside this span (largest zero run 2 B), so the
; span is ONE cell.
;
; RETIREMENT DISPOSITION (the DG3D28T law): staged period-TASM carrier for
; the app TUs whose _DATA lands here; when the owning BCC TUs compile
; (spec sec.8 step 3/5, the decomp owner map), their data replaces this
; cell at the same slot and DG2CF9T retires. ZERO fixup records originate
; here: measured, ord 57 has NO record with site offset in
; [0x2cf9,0x3d28) - blocks 7-15 carry no in-seg POINTER cells (spec
; sec.2/5). The 292 consumer records are all st2 OFFSET from 11 app
; segments (o13..o54), no ord-27 debt rows.
;
; UNLOCK PUBLICS (labels only at the t2s the records hit):
;   0x2cfa  ZB1              28 recs (o13:1 o18:2 o41:1 o48:24): zeros-B anchor, base+1
;
; WIRING: slots BETWEEN DG2C90T.OBJ and DG3D28T.OBJ in S27CUT-A.RSP (the
; link-order law, dgroup-main16-spec sec.8: C0D -> wall TUs -> ladder ->
; blocks 7-15 -> DG3D28T). Erases the last interim parity pad: DG3D28T
; returns to its FINAL even 0x3d28; predicted DGROUP 17,428 (0x4414).
; Start ODD -> BYTE SEGDEF (the MAAT law). TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT BYTE PUBLIC 'DATA'
        DB      000h                                           ; 0x2cf9
ZB1 LABEL BYTE
        PUBLIC  ZB1
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2cfa
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2d06
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2d12
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2d1e
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2d2a
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2d36
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2d42
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2d4e
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2d5a
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2d66
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2d72
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2d7e
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2d8a
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2d96
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2da2
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2dae
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2dba
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2dc6
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2dd2
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2dde
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2dea
        DB      000h,000h,000h,000h,000h                       ; 0x2df6
_DATA   ENDS
DGROUP  GROUP _DATA
        END
