; S43PB3DU.ASM - skel43 UNLOCK link cushion SEG35C (1 placeholder; the
; SEG27A/SEG27B scaffold law). W-8 split (ticket 001-exe-w8, run
; 20261024-1200): the old S43PB3B (SEG33C..SEG35C) splits for the real
; SEG34C chain (8 cells/side, 11,849 B) - this pad carries the SEG35C
; stanza AFTER the chain; S43PB3C keeps SEG33C before it. S43PB3BH/U
; retire records. Host-side only.
        .286

SEG35C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG35C  ENDS
        END
