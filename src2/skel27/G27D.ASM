; G27D.ASM - in-band gap stub: span [0x0e90,0x12da) = 1098 B.
; Covers unnamed fns 0x0e90, 0x0f62, 0x1021, 0x10a4, 0x1105, 0x115e,
; 0x120c, 0x1221, 0x123c, 0x12ae (seg27-finish sec.5; note per sec.5 the
; 0x10a4..0x12ae members are the MenuId/Z unit's earlier siblings - they
; land in THIS gap until their TU merge ticket runs). SCAFFOLD.
        .286
SEG27   SEGMENT WORD PUBLIC 'CODE'
        DB 1098 dup(0CBh)               ; retf fill - never called
SEG27   ENDS
        END
