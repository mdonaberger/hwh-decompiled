; UFPINI43.ASM - FPKIT (067) the S1FPINI2 insurance cell, UNLOCK side (twin
; HFPINI43.ASM; content IDENTICAL both sides - definitions-only, zero
; segments, zero image bytes, F1-neutral). Law (REBUILD 2026-10-23 12:36
; session-26 boot 5b): a bare __FPMATH EXTDEF pulls the WIN87EM modref;
; with no WIN87EM modref TLINK DROPS every FP hint (boot-4 alg3=0). The
; D874221 rows (step 2b: 4 CALL FAR PTR __FPMATH at 0x3dd1/0x3dda/0x3e12/
; 0x3e20 + the 0x3e08/0x3e0e DW SEG/OFF store pair) arm the same modref;
; this cell is the STANDALONE carrier so the 219 x87 FP sidecar rows
; (062/067) never depend on another stem's authoring state. TLINK resolves
; the EXTDEF from IMPORT.LIB (WIN87EM.__FPMATH, IMPDEF-verified 053 Â§1)
; and mints modref row 7 - the alphabetical 7-row law (052 Â§4) is
; unchanged (WIN87EM already referenced post-2b: modrefs EQUAL 7v7, 056
; Â§2); the cell emits zero fixup records, so no NE record can move (F4/F5
; neutral). If TASM ever stops emitting EXTDEFs for unreferenced EXTRNs,
; the drop-in synthesized OBJ (THEADR+EXTDEF+MODEND, the S1FPINI2.OBJ
; exact form) replaces it byte-law-true - hex in readout 067 Â§5.
; WIRED (067 CEO-apply): S43.BAT TASM line after the UF4313C2 row +
; FAIL check; S43UNL.RSP OBJ row before U09F7D0A; STAGE43.SH SRC copy.
;
; FPKIT org run 20261027-1100, lane FPx87Kit, readout 067.

        EXTRN   __FPMATH:FAR

        END
