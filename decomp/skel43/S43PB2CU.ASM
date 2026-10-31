; S43PB2CU.ASM - skel43 UNLOCK link cushion SEG16C (1 placeholder; the
; SEG27A/SEG27B scaffold law). W-5 pad split (ticket 002-exe-w5, run
; 20261024-0800): the real SEG17C cell group (6 cells) slots between
; this cushion and the new S43PB2D pad (SEG18C), so DEF ordinal 17
; goes to the real cells by first appearance. S43PB2AH/U retire (files
; stay in src2/skel43/ as records, the S43PB2H precedent).
; Host-side only.
        .286

SEG16C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG16C  ENDS

        END
