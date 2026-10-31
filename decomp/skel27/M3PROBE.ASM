; M3PROBE.ASM - the M3 cell (eh-td-decision 2026-10-21 sec.6-M3; CMPWIN5
; boot 2026-10-22): does in-gate TASM emit st=5 PTR32 (OMF loc=5) and the
; 0x04-additive OFFSET class (loc=2, frame=TARGET, EXTIDX target - the
; measured fd=0x56 stamp form in G27B06D8.OBJ/GA025C.OBJ) where authored?
; DT27 proved `DD FAR PTR` -> loc=3 POINTER only. Census host-side
; (bc5m1_fixups.py convention, re-validated on DT27.OBJ this run):
; src2/target/cmpwin5-2026-10-22.md sec.M3. No OFFSET+SEG two-word
; spellings (the known SELECTOR failure mode, rtl8-adopt 2026-10-21).
        .286
        EXTRN MPEXTF:FAR                ; cross-module far symbol (EXTIDX target)
MPROBE  SEGMENT WORD PUBLIC 'DATA'
        PUBLIC MPSELF, MPNEAR
MPCELL3 LABEL WORD
        DD  FAR PTR MPEXTF              ; [C1] control: the DT27 law (loc=3)
        DD  MPEXTF                      ; [C2] bare far extern
MPSELF  LABEL WORD
        DD  FAR PTR MPSELF              ; [C3] same-seg SELF PTR32 candidate (BCC: loc=5)
                                        ; [C4] `DD OFFSET MPEXTF` was HERE in boots 1-2
                                        ;      and is RETIRED from the probe: it alone made
                                        ;      TASM 4.1 emit the module's fixup as FIXUPP32
                                        ;      (0x9D, site 0x0c, fd=0x56, image 0000) and
                                        ;      TLINK 7.1 rejected the module outright
                                        ;      (`Fatal: 32-bit record encountered`). The
                                        ;      spelling is dead twice over: no 16-bit link
                                        ;      product AND a constant-0000 image.
MPNEAR  LABEL WORD
        DW  OFFSET MPNEAR               ; [C5] near self OFFSET (BCC anchor class)
MPROBE  ENDS
MPROBEC SEGMENT WORD PUBLIC 'CODE'
        mov WORD PTR es:[bx+2], OFFSET MPEXTF ; [S1] the BCC c7 47 02 0000 stamp twin
        mov ax, OFFSET MPEXTF           ; [S2] OFFSET-to-register form
        mov bx, OFFSET MPNEAR           ; [S3] near self OFFSET in code
        mov ax, SEG MPNEAR              ; [C7] SEG-operator form (base/SELECTOR-class
                                        ;      candidate, ga0048-ladder residual) -
                                        ;      authored 2026-10-22 post-window; zero
                                        ;      boots spent here; measurement rides the
                                        ;      sec.4.4 recipe boot (read via the
                                        ;      bc5m1-convention census walker)
MPROBEC ENDS
        END
