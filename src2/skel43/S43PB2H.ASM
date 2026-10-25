; S43PB2H.ASM - skel43 HH16 link cushions SEG16C..SEG26C (11
; placeholders; the SEG27A/SEG27B scaffold law). Batch-2 re-split
; (ticket 005-r2 / readout 007, doc p2-mass2-2026-10-23): the real
; SEG07C/SEG27C/SEG38C cell groups now slot at their DEF ordinals by first
; appearance, so the pad chain reads PA2 -> SEG07C -> PA3 -> SEG15C -> PB2 -> SEG27C -> PB3 -> SEG38C -> PB4. 
; Host-side only.
        .286

SEG16C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG16C  ENDS

SEG17C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG17C  ENDS

SEG18C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG18C  ENDS

SEG19C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG19C  ENDS

SEG20C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG20C  ENDS

SEG21C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG21C  ENDS

SEG22C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG22C  ENDS

SEG23C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG23C  ENDS

SEG24C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG24C  ENDS

SEG25C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG25C  ENDS

SEG26C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG26C  ENDS

        END
