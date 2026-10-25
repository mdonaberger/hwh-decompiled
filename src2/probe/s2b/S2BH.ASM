; S2BH.ASM - S2B probe, code cell E4: the push spelling.
; Ticket 004-s2bprobe.  TASM /ml /t.  Throwaway scaffolding.
;
; E4  push SEG PUB2F    the 4-row iso S2B push shape (`68 00 00`
;                       push-half rows).  Expected bytes 68 00 00,
;                       fixup site at +1.  Isolated cell: if TASM
;                       rejects push of a relocatable SEG expression,
;                       only this spelling closes - the readout must
;                       then split the 4 push rows from the 33 store
;                       rows in the verdict.

        .286

        EXTRN   PUB2F:FAR                     ; S2BP RB2TP+2

RB2TH   SEGMENT WORD USE16 PUBLIC 'CODE'
        ASSUME  cs:RB2TH

E4:     push    SEG PUB2F                     ; 68 00 00, site 0x0001

RB2TH   ENDS
        END
