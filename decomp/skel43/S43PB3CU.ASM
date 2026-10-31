; S43PB3CU.ASM - skel43 UNLOCK link cushion SEG33C (1 placeholder; the
; SEG27A/SEG27B scaffold law). W-8 split (ticket 001-exe-w8, run
; 20261024-1200): the old S43PB3B (SEG33C..SEG35C) splits for the real
; SEG34C chain (8 cells/side, 11,849 B) - this pad carries the SEG33C
; stanza BEFORE the chain; S43PB3D keeps SEG35C after it. S43PB3BH/U
; retire records. Host-side only.
        .286

SEG33C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG33C  ENDS
        END
