; RECPRBD.ASM - record-debt probe, data-forms cell (ticket 004-record-probe).
; TASM /ml /t.  Throwaway scaffolding.
;
; ROWS (D1..D9; predictions in predictions.json):
;   D1  DD FAR PTR RB2PUB          cross-seg DD (DT27/L2 control): st3,
;                                  image ff ff 00 00.
;   D3  DW OFFSET RB2PUB2F         cross-seg DW OFFSET, NEAR-typed ext
;                                  (the POPFST __ZUMEND:NEAR form): loc1
;                                  fd 0x56 expected; NE st2 tuple + IMAGE
;                                  (00 00 stays vs resolved-vs-ff ff) is
;                                  the grammar-debt measurement.
;   D4  DW OFFSET RB1MID           second NEAR-ext offset row (map check).
;   D5  DW OFFSET DGPUB            same-seg offset-0: the FOLD row.  TASM
;                                  constant-folds (LAW: no record, 00 00);
;                                  OBJ-level proof, boot optional.
;   D6  DW OFFSET DGPUB4           same-seg offset-4 (C0D fd 0x54 class):
;                                  does TASM emit the segidx fixup AND
;                                  write the known 04 00 content?
;   D7  DD DGLCL                   DD to a local label (DG1F8BT fd 0x54
;                                  pointer32 class): NE st3 tuple
;                                  (RBDATA, DGLCL) + image?
;   D8  DW SEG RBTEXT2             SEG-of-segment (EXT27 base16 fd 0x54
;                                  class): NE st2/SELECTOR tuple + image?
;   D9  DW SEG DGROUP              the L9 control (base16; image 00 00
;                                  unpatched per the 001-r1 boot).
;
; The vs-target image flavors this cell discriminates:
;   - target 00 00-flavor st2 rows (the stamps-session12 "img-0000
;     records" class): CONVERTIBLE iff TLINK leaves our 00 00 alone;
;   - target ff ff-flavor armed rows (the L9 56 sites): TASM writes
;     00 00 under any fixup -> drift -> permanent debt unless the
;     probe shows TLINK writing placeholders for loc1/loc2.

        .286

        EXTRN   RB2PUB:FAR                      ; RECPRBB RBTEXT2+0 (D1)
        EXTRN   RB2PUB2:NEAR                    ; RECPRBB RBTEXT2+2 (D3)
        EXTRN   RB1MID:NEAR                     ; RECPRBA RBTEXT1+3

; zero-length DGROUP member + group def (the kit's BCC-TU form)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

RBDATA  SEGMENT WORD PUBLIC 'DATA'

        PUBLIC  DGPUB
        PUBLIC  DGPUB4
DGPUB:  DW      0000h                           ; 0x0000 (FOLD row target)
        DW      0000h                           ; 0x0002
DGPUB4: DW      0000h                           ; 0x0004

D1:     DD      FAR PTR RB2PUB                  ; cross-seg DD (control)
D3:     DW      OFFSET RB2PUB2                  ; cross-seg OFFSET (NEAR ext)
D4:     DW      OFFSET RB1MID                   ; cross-module OFFSET
D5:     DW      OFFSET DGPUB                    ; same-seg offset-0 (FOLD)
D6:     DW      OFFSET DGPUB4                   ; same-seg offset-4
D7:     DD      DGLCL                           ; local DD
D8:     DB      000h,000h                        ; rb-fix: SEG of a foreign segment is undeclarable in TASM (class C2 - already dispositioned permanent); literal control row
D9:     DW      SEG DGROUP                      ; SEG of DGROUP (L9 control)
DGLCL:  DB      0AAh                            ; local DD target
        DB      000h,000h,000h                  ; pad to even tail

RBDATA  ENDS
        END
