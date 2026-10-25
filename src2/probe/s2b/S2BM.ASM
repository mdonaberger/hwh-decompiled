; S2BM.ASM - S2B probe, code cell E2: the mov-imm spelling.
; Ticket 004-s2bprobe.  TASM /ml /t.  Throwaway scaffolding.
;
; E2  mov ax, SEG PUB2F    the mov-imm variant of construct #15 (same
;                          shape as the 12 boot-proven `mov ax, DGROUP`
;                          anchors, but with an extidx target).  Expected
;                          bytes b8 00 00, fixup site at +1.  Isolated in
;                          its own cell so a TASM rejection of one
;                          spelling cannot kill the other constructs'
;                          measurement (each E-cell = one TASM run).

        .286

        EXTRN   PUB2F:FAR                     ; S2BP RB2TP+2

RB2TM   SEGMENT WORD USE16 PUBLIC 'CODE'
        ASSUME  cs:RB2TM

E2:     mov     ax, SEG PUB2F                 ; b8 00 00, site 0x0001

RB2TM   ENDS
        END
