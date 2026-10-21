; SEG27AO.ASM - the ordinal-trim segment (SEG26C), isolated in its own
; OBJ so the +/-1 leading-stub lever is a one-line RSP edit:
;   S27-A.RSP keeps both SEG27A.OBJ + SEG27AO.OBJ (pre-band = 2 segs)
;   S27-B.RSP drops SEG27AO.OBJ            (pre-band = 3 segs)
; SCAFFOLD: never called; retires in Phase D.
        .286

SEG26C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG26C  ENDS

        END
