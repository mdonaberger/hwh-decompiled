; S43PB2FU.ASM - skel43 UNLOCK link cushion SEG23C (1
; placeholder; the SEG27A/SEG27B scaffold law). W-8 tail shrink
; (ticket 001-exe-w8, run 20261024-1200): the SEG25C stanza retires -
; the real SEG25C chain (6 cells/side, 7,999 B) slots AFTER this pad,
; keeping DEF ordinal 25 by first appearance. The W-7 history: the old
; S43PB2B (SEG21C..SEG25C) split for the real SEG22C chain - this pad
; carried the SEG23C..SEG25C stanzas AFTER the chain; S43PB2E keeps
; SEG21C before it. S43PB2BH/U retire records. W-9 tail shrink
; (ticket 001-exe-w9, run 20261024-1400): the SEG24C stanza retires -
; the real SEG24C chain (6 cells/side, 8,103 B) slots AFTER this pad,
; so DEF ordinal 24 goes to the real chain by first appearance; this
; pad now covers SEG23C only. Host-side only.
        .286

SEG23C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG23C  ENDS
        END
