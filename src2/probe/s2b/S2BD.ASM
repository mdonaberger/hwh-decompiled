; S2BD.ASM - S2B probe, data cell: E1 (the construct) + E5 (the control).
; Ticket 004-s2bprobe.  TASM /ml /t.  Throwaway scaffolding.
;
; The decision riding on this boot: are the 37 iso `DW SEG p` rows
; (st2 OFFSET add=1 img 00 00, all t2!=0; ords 21/33) EMITTABLE from a
; TASM cell via construct #15 (`EXTRN p:FAR` + `SEG p`), or is the
; class TU-ONLY forever (see form2b readout section 4/5)?
;
; E1  DW SEG PUB2F    construct #15 - the ONLY unmeasured candidate
;                     (form2b candidate matrix row 15).  Predicted OMF:
;                     base16 fd56 extidx (the D9 family with an extidx
;                     target; D9 itself renders fd55 grpidx and is
;                     boot-proven NE-additive).  Predicted NE if
;                     EMITTABLE: (02 04) alg0 add=1 t1=RB2TP t2=0002
;                     img 00 00 kept - the exact iso S2B form.
;
; The E5 D9 CONTROL lives in its own cell (S2BG.ASM / RB2TG) so a TASM
; rejection here can never kill the control.

        .286

        EXTRN   PUB2F:FAR                     ; S2BP RB2TP+2 (t2 != 0)

; zero-length DGROUP member + group def (the kit's BCC-TU form; makes
; DGROUP a group symbol for E5 without adding a physical segment)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

RB2DATA SEGMENT WORD PUBLIC 'DATA'

E1:     DW      SEG PUB2F                     ; site 0x0000

RB2DATA ENDS
        END
