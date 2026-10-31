; S43PB2BU.ASM - skel43 UNLOCK link cushions SEG21C..SEG25C (5
; placeholders; the SEG27A/SEG27B scaffold law). W-E1 split
; (ticket 004-exe-opens, doc exe19-26-wiring-2026-10-24): the
; real SEG26C (ord-26, 5 cells; W-E1); SEG19C slots in S43PB2A*
; cell groups slot at their DEF ordinals by first appearance.
; W-6 head shrink (ticket 003-exe-w6, run 20261024-0900): the real
; SEG20C chain (16,267 B, rank 9) slots BEFORE this pad (after the
; SEG19C cells), so DEF ordinal 20 goes to the real cells by first
; appearance; this pad now covers SEG21C..SEG25C only.
; Host-side only.
        .286

SEG21C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG21C  ENDS

SEG22C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG22C  ENDS

SEG23C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG23C  ENDS

SEG24C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG24C  ENDS

SEG25C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG25C  ENDS
        END
