; DG3660T.ASM - DGROUP wall-2b carrier: zero gap (spec block 11): the 20-B zero array, o51 consumers at anchor 0x3660.
; [0x3660,0x3674) = 20 B of MAIN16.DLL ord 57, bytes verbatim
; (ticket 005-task-dgroup-wall2b, org run 20261022-1753, 2026-10-22).
; Cut at the zero-run seams of the walk (seams >=8 B: 0x2cf9, 0x365f/0x3660,
; 0x38ca/0x38cb); no seam inside this span (largest zero run 2 B), so the
; span is ONE cell.
;
; RETIREMENT DISPOSITION (the DG3D28T law): staged period-TASM carrier for
; the app TUs whose _DATA lands here; when the owning BCC TUs compile
; (spec sec.8 step 3/5, the decomp owner map), their data replaces this
; cell at the same slot and DG3660T retires. ZERO fixup records originate
; here: measured, ord 57 has NO record with site offset in
; [0x2cf9,0x3d28) - blocks 7-15 carry no in-seg POINTER cells (spec
; sec.2/5). The 292 consumer records are all st2 OFFSET from 11 app
; segments (o13..o54), no ord-27 debt rows.
;
; UNLOCK PUBLICS (labels only at the t2s the records hit):
;   0x3660  ZG1              26 recs (o51:26): zero-gap anchor (block 11 base)
;
; WIRING: slots BETWEEN DG2C90T.OBJ and DG3D28T.OBJ in S27CUT-A.RSP (the
; link-order law, dgroup-main16-spec sec.8: C0D -> wall TUs -> ladder ->
; blocks 7-15 -> DG3D28T). Erases the last interim parity pad: DG3D28T
; returns to its FINAL even 0x3d28; predicted DGROUP 17,428 (0x4414).
; Start EVEN. TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
ZG1 LABEL BYTE
        PUBLIC  ZG1
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x3660
        DB      000h,000h,000h,000h,000h,000h,000h,000h        ; 0x366c
_DATA   ENDS
DGROUP  GROUP _DATA
        END
