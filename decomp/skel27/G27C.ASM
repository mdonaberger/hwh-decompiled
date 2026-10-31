; G27C.ASM - in-band gap stub: span [0x0cda,0x0dd4) = 186 B.
; Covers ?fn0cda (frame 0xc, the lea-emitter run; seg27-finish sec.2/5).
; SCAFFOLD: retires as that draft lands.
        .286
SEG27   SEGMENT WORD PUBLIC 'CODE'
        DB 186 dup(0CBh)                ; retf fill - never called
SEG27   ENDS
        END
