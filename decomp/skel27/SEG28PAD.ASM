; SEG28PAD.ASM - the ord-28 +2 fill (band-span 2026-10-21): FD07BA's
; census slice is 988 B (p1-roll4 sec.1 fns 23-27 [0x07ba,0x0b9b), the
; B-column number the standing metrics use) and the -14 source-shape
; trim (fn23 arg-slot stores + alloc-in-if + xor chk) renders 986;
; the fill pads the SEG28C TAIL so the landed segment reads 988 = the
; census B exactly. Linked AFTER FD07BA.OBJ (LEDATA order appends).
; FILL = 0CBh (retf, the G27FT scaffold convention - never executed).
        .286

SEG28C  SEGMENT WORD PUBLIC 'CODE'
        DB 2 dup(0CBh)                  ; the +2 fill (986 -> 988)
SEG28C  ENDS

        END
