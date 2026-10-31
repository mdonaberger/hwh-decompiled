; S43PB3AU.ASM - skel43 UNLOCK link cushions SEG31C (1 placeholder; the
; SEG27A/SEG27B scaffold law). W-7 split (ticket 001-exe-w7, run
; 20261024-1000): the old S43PB3 (SEG29C..SEG35C; W-4 shrink) splits
; for the real SEG29C (9 cells) + SEG30C (2 cells) + SEG32C (5 cells)
; chains - this pad keeps the SEG31C stanza between the SEG30C and
; SEG32C chains; S43PB3B carries SEG33C..SEG35C after it.
; S43PB3H/U retire records. Host-side only.
        .286

SEG31C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG31C  ENDS
        END
