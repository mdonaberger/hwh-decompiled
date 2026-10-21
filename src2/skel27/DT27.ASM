; DT27.ASM - in-band DATA scaffold: the menu method table + popup template.
;   _MenuEntryMethods / _MenuMethods - aliased labels, one 188-B buffer =
;   the menu-table span [0x0dd4,0x0e90) (BASE fixup target seg27:0x0dd4;
;   node tag literals 0x0ddc/0xe38 are immediates in the C TUs, not
;   link items). Two publics because ACTR10D0 externs _MenuEntryMethods
;   and MNE075A externs _MenuMethods; the target has ONE table.
;   _PopupTemplate - 16-B stand-in for the create-packet template whose
;   target value is seg27:0x1338 (POP1AE2 pushes FP_OFF/FP_SEG of it).
; SCAFFOLD: byte content is fill; the tables' real content retires with
; the method-table authoring ticket (phase3-viability-prep sec.8 q6).
        .286
SEG27   SEGMENT WORD PUBLIC 'CODE'
        PUBLIC _MenuEntryMethods
        PUBLIC _MenuMethods
_MenuEntryMethods LABEL WORD
_MenuMethods     LABEL WORD
        DB 188 dup(0CBh)                ; menu-table span fill
        PUBLIC _PopupTemplate
_PopupTemplate   LABEL BYTE
        DB 16 dup(00h)                  ; template stand-in
SEG27   ENDS
        END
