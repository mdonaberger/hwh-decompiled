; T33MINT.ASM - the seg-53 band-ladder T3-WAVE MINT module (readout
; 049-mint-wiring, org run 20261027-1100, lane MintWiring; RECONCILED
; 19:4x over the 19:27 colliding draft - see 049 sec.5 E7: that draft
; retf-minted _O53_1676/_Op53_1654, which TU O53T337C.C DEFINES
; (:255/:249) = LNK duplicate-public fatal, omitted _O1_47c9 (the one
; seat with no editable owner), and routed (c) the 20 names whose
; iso-true (b) label mints land in the owner cells). The EXT27AM/
; T32MINT retf-mint form: SEG53C carrier, one PUBLIC + label +
; DB 0CBh per demand root - used here ONLY for the 3 demands with no
; exact-spelled provider and no editable owner; the other 56 demands
; route seat-true per 049 sec.2 (44 zero-byte owner-cell label mints,
; 11 standing, 1 stem-provided, 1 same-seg fork).
;
; LINK-A-ONLY (the T32MINT law: S27CUT-B.RSP never references this
; module; link B keeps its pre-T3 evidence state). Rides the
; S27CUT-A.RSP TAIL immediately after T32MINT (row 209; itself after
; EXT27AV/EXT27AM row 208) - the carrier-tail law: no ordinal shifts,
; DGROUP stays cseg 57, SEG53C first appearance stays SEG27B.OBJ
; (row 43). NO GRPDEF - fold-neutral (050 law: the fold reads
; DGROUP-contributing rows only).
;
; CENSUS (exact-spelling publics in link A + the T3 PUBDEF set;
; kit-wide grep + boot-3 MAP + CUT-OBJ OMF parse, rc=0 - 049 sec.6):
;
;   _O1_47c9         the FSCOPY seat 1:0x47c9. The ISO bytes are owned
;                    by the CWL library member (MAP boot-3: F_SCOPY@
;                    AND SCOPY@ both @0001:47C9; gen_m16tail.py:91
;                    B1_PROVIDED (0x47C9,1) = "SCOPY@"), so an owner-
;                    cell label mint is impossible. Consumer:
;                    O53T333C.C:47 extern + :118 `call far ptr
;                    O1_47c9` (site 53:0x07f5; the retiring cell
;                    rendered the row iso-true via `DD FAR PTR SCOPY@`,
;                    O53_06FB.ASM:83). COST: +1 cand-only, +1
;                    target-only (row -> (53,0x1DEE)). ISO-TRUE FORK
;                    (CEO, stem edit): re-spell O53T333C.C:118 `call
;                    far ptr SCOPY@` (BASM @ precedent = T3c FORK
;                    SCOPY) + delete this mint row - tuple EQUAL, -1 B.
;
;   _Op53Free        the pilot fn2 seat 53:0x02f0. Consumer: O53T333G.C
;   _Op53Switch      :62-63 externs + :164-165 DD rows (@0x09af ->
;                    53:02f0, @0x09b3 -> 53:0349). The defining pilot
;                    (O53T25A.CPP:138/:177) publishes C++-mangled
;                    publics (@Op53Free$qnvus-form) - the .C EXTDEFs
;                    _Op53Free/_Op53Switch match NOTHING in link A,
;                    and a BCC-compiled module cannot carry added
;                    labels (the (b) law needs a TASM owner cell).
;                    COST: +2 cand-only, +2 target-only (rows ->
;                    (53,0x1DEF)/(53,0x1DF0)). ISO-TRUE FORK (CEO,
;                    pilot edit): declare both fns extern "C" in the
;                    pilot (.CPP) - the PUBDEFs become the C spellings
;                    at the EXACT seats; then delete these two mint
;                    rows - tuples EQUAL, -2 B.
;
; NOT MINTED here (the duplicate-public law):
;   _O53_1676, _Op53_1654, _Op53_16de
;                    O53T337C.C defines all three (:255, :249, and the
;                    tail object) - minting = duplicate-public fatal.
;   _O21_1884/18fa/1962/19ce, _O34_*, _O44_*, _O35_*, _O52_*,
;   _O54_*, _O55_18c9, _O55_30b, _O1_2c65, _O2_*, _O51_*, _O9_0c1a,
;   _O8_*             the 44 (b) demands: zero-byte label mints at the
;                    EXACT iso seats in their owner cells (049 sec.2
;                    table; the gen_m16tail.py:367 add_label law) -
;                    retf-minting them here would DUPLICATE those cell
;                    publics (fatal) or strand the rows at tail seats
;                    (cand-only, not iso-true).
;   F_CHKSTK@ + the 10 T32MINT names
;                    standing (a) mints; exact spellings already in
;                    link A (T32MINT.ASM:77-139, EXT27AM.ASM:557).
;
; SEAT PREDICTION (OMF arithmetic on T32MINT.OBJ, obj_gate.parse_obj:
; SEGDEF SEG53C len=22, 23 PUBDEFs; MAP _O55_0000 @0035:1DD8 = base,
; _O29_16ef @0035:1DED = last byte): T33MINT base = 0x1DEE (first
; offset after T32MINT's [0x1DD8,0x1DEE)); three mints at module
; offsets 0/1/2 -> seg-53 0x1DEE/0x1DEF/0x1DF0; SEG53C grows
; 0x1DEE -> 0x1DF1 (+3 B). Predicted MAP rows: `0035:1DEE _O1_47c9`,
; `0035:1DEF _Op53Free`, `0035:1DF0 _Op53Switch`. Predicted OBJ:
; SEGDEF SEG53C len=3; three PUBDEFs off=0/1/2.
;
; Wire point: S27CUT-A.RSP line 209 (insert D:\SKEL27\OBJ\T33MINT.OBJ
; before the comma); cut line S27CUT.BAT after :184, TASM /ml /t.

        .286

SEG53C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG53C
; ---- the FSCOPY-seat demand root (lib-owned seat; no editable owner)
        PUBLIC  _O1_47c9
_O1_47c9:
        DB 0CBh                         ; retf - mint (1:47c9 demand root)
; ---- the pilot-fn demand roots (BCC-compiled owner; no C-spelled public)
        PUBLIC  _Op53Free
_Op53Free:
        DB 0CBh                         ; retf - mint (53:02f0 demand root)
        PUBLIC  _Op53Switch
_Op53Switch:
        DB 0CBh                         ; retf - mint (53:0349 demand root)
SEG53C  ENDS

        END
