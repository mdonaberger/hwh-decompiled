; S43PB3BU.ASM - skel43 UNLOCK link cushions SEG33C..SEG35C (3
; placeholders; the SEG27A/SEG27B scaffold law). W-7 split (ticket
; 001-exe-w7, run 20261024-1000): the old S43PB3 (SEG29C..SEG35C)
; splits for the real SEG29C/SEG30C/SEG32C chains - this pad carries
; the SEG33C..SEG35C stanzas AFTER the SEG32C chain; S43PB3A keeps
; SEG31C before it. S43PB3H/U retire records. Host-side only.
        .286

SEG33C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG33C  ENDS

SEG34C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG34C  ENDS

SEG35C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG35C  ENDS
        END
