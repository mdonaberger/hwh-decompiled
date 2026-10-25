; S43PB2AU.ASM - skel43 UNLOCK link cushions SEG16C..SEG18C (3
; placeholders; the SEG27A/SEG27B scaffold law). W-E1 split
; (ticket 004-exe-opens, doc exe19-26-wiring-2026-10-24): the
; real SEG19C (ord-19, 8 cells; W-E1) + SEG26C (ord-26, 5 cells; W-E1)
; cell groups slot at their DEF ordinals by first appearance.
; Host-side only.
        .286

SEG16C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG16C  ENDS

SEG17C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG17C  ENDS

SEG18C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG18C  ENDS
        END
