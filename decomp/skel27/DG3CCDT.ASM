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
;
; RETIREMENT COMPLETE (009-m16-ladder T1, wired 20261027-1100, lane
; T1Wiring): the module is NOW the pre-Times piece ONLY - [0x3ccd,0x3cfc)
; = 47 B. The sTimes3CFC slice [0x3cfc,0x3d04) retired into O53T32Z
; (BCC boot-#5 byte-exact seat payload; the Z seat fills the hole at
; RSP line 18). aData3D04 [0x3d04,0x3d08) + __huge_dble [0x3d08,0x3d28)
; RE-HOMED verbatim into DG3D28T.ASM (prepended ahead of the matherr
; block): TLINK contributions are contiguous per module, so with the
; slice gone the tail could NOT stay here - Z (slotted after this OBJ)
; would land at 0x3d20 instead of the mandated 0x3cfc seat (kit line-18
; bullet: "Z's 8-B _DATA must land at DGROUP 0x3cfc = right after
; DG3CCDT's pre-Times piece ends"). The tail keeps its exact stream
; offsets and publics in DG3D28T (0x3d04 is even = the WORD SEGDEF pads
; nothing); all DGROUP bindings are offset-identical. Readout 028.
        .286
_DATA   SEGMENT BYTE PUBLIC 'DATA'
        DB      'TITLE: ',0                                   ; 0x3ccd
        DB      02Fh,000h,03Ch,03Ch,020h,025h,068h,064h,020h,025h,068h,064h ; 0x3cd5
        DB      020h,025h,073h,020h,025h,068h,064h,020h,03Eh,03Eh,000h,025h ; 0x3ce1
        DB      068h,064h,020h,025h,068h,064h,020h,025h,073h,020h,025h,068h ; 0x3ced
        DB      064h                                           ; 0x3cf9
        DB      000h,000h                                      ; 0x3cfa
_DATA   ENDS
DGROUP  GROUP _DATA
        END
