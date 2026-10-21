; DT27.ASM - the menu method table at content (DgroupTicket landing,
; convergence-loop 2026-10-21 boot 5): 112 B [0x0dd4,0x0e44) =
;   [0x0dd4,0x0e34)  96 B  the 24 far method slots, verbatim target
;                          placeholder halves (ff ff 00 00 x24 — every
;                          slot is a fixup site in the target; the real
;                          method addresses are the method-table
;                          authoring ticket's land, phase3-viability-
;                          prep sec.8 q6)
;   [0x0e34,0x0e44)  16 B  the 0x18/0x5c/self-ref tail, verbatim
;                          target bytes (one far slot + 8 raw bytes)
; _MenuEntryMethods / _MenuMethods stay aliased publics (ACTR10D0
; externs _MenuEntryMethods, MNE075A externs _MenuMethods; the target
; has ONE table).
; RETIRED with the POP1AE2 render re-home (cutover-prep sec.5/6.7
; coupling): the 16-B _PopupTemplate stand-in — POP1AE2 now pushes the
; s27:0x1338 constant pair through ZUM27's end label (the target's
; template value IS band 0x1338 = the ZUM table end / MEI-B head).
        .286
SEG27   SEGMENT WORD PUBLIC 'CODE'
        PUBLIC _MenuEntryMethods
        PUBLIC _MenuMethods
_MenuEntryMethods LABEL WORD
_MenuMethods     LABEL WORD
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 0ffh,0ffh,000h,000h
        DB 018h,000h,05ch,000h,0ffh,0ffh,000h,000h
        DB 08bh,0dch,036h,083h,047h,004h,0e8h,0eah
SEG27   ENDS
        END
