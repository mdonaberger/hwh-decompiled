; S43PA4AU.ASM - skel43 UNLOCK link cushions SEG12C (1 placeholder; the
; SEG27A/SEG27B scaffold law). W-E2 split (ticket 003-exe-w2, run
; 20261024-0252): the real SEG10C (ord-10, 6 cells) + SEG14C (ord-14,
; 12 cells) cell groups slot at their DEF ordinals by first
; appearance; this pad slots BETWEEN the two bands. W-7 shrinks
; (ticket 001-exe-w7, run 20261024-1000): the SEG11C + SEG13C stanzas
; retired - the real SEG11C chain (5 cells) slots BEFORE this pad and
; the real SEG13C chain (16 cells) AFTER it, by first appearance.
; Host-side only.
        .286

SEG12C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG12C  ENDS
        END
