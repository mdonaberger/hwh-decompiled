; S43PA2AU.ASM - skel43 UNLOCK link cushion SEG02C (1 placeholder; the
; SEG27A/SEG27B scaffold law). W-5 pad split (ticket 002-exe-w5, run
; 20261024-0800): the real SEG03C cell group (7 cells) slots between
; this cushion and the new S43PA2B pad (SEG04C..SEG06C), so DEF ordinal
; 3 goes to the real cells by first appearance. S43PA2H/U retire
; (files stay in src2/skel43/ as records, the S43PB2H precedent).
; Host-side only.
        .286

SEG02C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG02C  ENDS

        END
