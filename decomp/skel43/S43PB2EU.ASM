; S43PB2EU.ASM - skel43 UNLOCK link cushions SEG21C (1 placeholder; the
; SEG27A/SEG27B scaffold law). W-7 split (ticket 001-exe-w7, run
; 20261024-1000): the old S43PB2B (SEG21C..SEG25C; W-6 head shrink)
; splits for the real SEG22C chain (4 cells) - this pad keeps the
; SEG21C stanza BEFORE the chain; S43PB2F carries SEG23C..SEG25C after
; it. S43PB2BH/U retire records. Host-side only.
        .286

SEG21C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG21C  ENDS
        END
