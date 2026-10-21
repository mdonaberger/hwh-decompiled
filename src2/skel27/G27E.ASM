; G27E.ASM - in-band gap stub: span [0x160c,0x1698) = 140 B.
; Covers ?fn160c (140 B sub-peak; seg27-finish sec.5). SCAFFOLD.
        .286
SEG27   SEGMENT WORD PUBLIC 'CODE'
        DB 140 dup(0CBh)                ; retf fill - never called
SEG27   ENDS
        END
