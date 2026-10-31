; RETIRED FROM THE LINK (005-r2/batch-2 wiring): re-split into
; S43PUU.ASM files so SEG07C/SEG27C/SEG38C take their DEF
; ordinals by first appearance. This file stays as the record.
; S43PADUA.ASM - skel43 UNL-link ordinal cushions SEG02C..SEG14C (13
; placeholders; the SEG27A/SEG27B scaffold law). SPLIT OUT of
; S43PADU.ASM (ticket 005-task-p2-wire43, org 20261022-2300): the real
; SEG15C cells (U00002EF/U02EF463/U04636DE/U06DE918/U0918D0D, 3,341 B)
; must take ordinal 15 by first appearance, so the pad chain is read as
; PADUA (02..14) -> the SEG15C cell group -> PADUB (16..39). SEG15C's
; cushion stanza is retired from the link (merge anchor: UNLOCK.DEF
; line 21).
        .286

SEG02C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG02C  ENDS

SEG03C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG03C  ENDS

SEG04C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG04C  ENDS

SEG05C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG05C  ENDS

SEG06C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG06C  ENDS

SEG07C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG07C  ENDS

SEG08C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG08C  ENDS

SEG09C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG09C  ENDS

SEG10C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG10C  ENDS

SEG11C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG11C  ENDS

SEG12C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG12C  ENDS

SEG13C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG13C  ENDS

SEG14C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG14C  ENDS

        END
