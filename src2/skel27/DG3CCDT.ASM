; DG3CCDT.ASM - DGROUP wall-2b carrier: 'TITLE: ' writer block (spec block 15: 'TITLE: ', the `<< %hd %hd %s %hd >>` writer, 'Times', the 0x7fff mask table).
; [0x3ccd,0x3d28) = 91 B of MAIN16.DLL ord 57, bytes verbatim
; (ticket 005-task-dgroup-wall2b, org run 20261022-1753, 2026-10-22).
; Cut at the zero-run seams of the walk (seams >=8 B: 0x2cf9, 0x365f/0x3660,
; 0x38ca/0x38cb); no seam inside this span (largest zero run 2 B), so the
; span is ONE cell.
;
; RETIREMENT DISPOSITION (the DG3D28T law): staged period-TASM carrier for
; the app TUs whose _DATA lands here; when the owning BCC TUs compile
; (spec sec.8 step 3/5, the decomp owner map), their data replaces this
; cell at the same slot and DG3CCDT retires. ZERO fixup records originate
; here: measured, ord 57 has NO record with site offset in
; [0x2cf9,0x3d28) - blocks 7-15 carry no in-seg POINTER cells (spec
; sec.2/5). The 292 consumer records are all st2 OFFSET from 11 app
; segments (o13..o54), no ord-27 debt rows.
;
; UNLOCK PUBLICS (labels only at the t2s the records hit):
;   0x3cfc  sTimes3CFC       33 recs (o53:8 o54:25): 'Times' (TITLE-block font name)
;   0x3d04  aData3D04        8 recs (o54:8): the 0x7fff/0x7fffffff mask table (22 B)
;
; WIRING: slots BETWEEN DG2C90T.OBJ and DG3D28T.OBJ in S27CUT-A.RSP (the
; link-order law, dgroup-main16-spec sec.8: C0D -> wall TUs -> ladder ->
; blocks 7-15 -> DG3D28T). Erases the last interim parity pad: DG3D28T
; returns to its FINAL even 0x3d28; predicted DGROUP 17,428 (0x4414).
; Start ODD -> BYTE SEGDEF (the MAAT law). TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT BYTE PUBLIC 'DATA'
        DB      'TITLE: ',0                                   ; 0x3ccd
        DB      02Fh,000h,03Ch,03Ch,020h,025h,068h,064h,020h,025h,068h,064h ; 0x3cd5
        DB      020h,025h,073h,020h,025h,068h,064h,020h,03Eh,03Eh,000h,025h ; 0x3ce1
        DB      068h,064h,020h,025h,068h,064h,020h,025h,073h,020h,025h,068h ; 0x3ced
        DB      064h                                           ; 0x3cf9
        DB      000h,000h                                      ; 0x3cfa
sTimes3CFC LABEL BYTE
        PUBLIC  sTimes3CFC
        DB      'Times',0                                     ; 0x3cfc
        DB      000h,000h                                      ; 0x3d02
aData3D04 LABEL BYTE
        PUBLIC  aData3D04
        DB      0FFh,0FFh,07Fh,07Fh                           ; 0x3d04
        PUBLIC  __huge_dble
__huge_dble LABEL BYTE                                 ; DGROUP 0x3d08
        DB      0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0EFh,07Fh ; 0x3d08 (DBL_MAX)
        DB      0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FEh,07Fh ; 0x3d10
        DB      000h,000h                                      ; 0x3d1a
        DB      0C0h,07Fh                                      ; 0x3d1c
        DB      000h,000h,000h,000h,000h,000h,000h             ; 0x3d1e
        DB      080h,001h,000h                                 ; 0x3d25
_DATA   ENDS
DGROUP  GROUP _DATA
        END
