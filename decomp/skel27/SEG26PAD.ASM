; SEG26PAD.ASM - the ord-26 +8 fill (band-span 2026-10-21): EC1354's
; census slice is 976 B (p1-roll4 sec.1 fns 13-16 [0x1354,0x1790)) and
; the render is 968; the fill pads the SEG26C TAIL so the landed
; segment reads 976 = the target module span exactly. Linked AFTER
; EC1354.OBJ so the pad appends behind the BCC code (LEDATA order).
; FILL = 0CBh (retf, the G27FT scaffold convention - never executed).
        .286

SEG26C  SEGMENT WORD PUBLIC 'CODE'
        DB 8 dup(0CBh)                  ; the +8 fill (968 -> 976)
SEG26C  ENDS

        END
