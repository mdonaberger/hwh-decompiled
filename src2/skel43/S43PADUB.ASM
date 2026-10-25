; RETIRED FROM THE LINK (005-r2/batch-2 wiring): re-split into
; S43PUU.ASM files so SEG07C/SEG27C/SEG38C take their DEF
; ordinals by first appearance. This file stays as the record.
; S43PADUB.ASM - skel43 UNL-link ordinal cushions SEG16C..SEG39C (24
; placeholders; the SEG27A/SEG27B scaffold law). The second half of the
; S43PADU.ASM split (ticket 005-task-p2-wire43, org 20261022-2300): the
; SEG15C real cell group slots BETWEEN PADUA and this file so ordinal 15
; goes to the U15 cells by first appearance. SEG15C's cushion stanza is
; retired from the link (merge anchor: UNLOCK.DEF line 21).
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

SEG27C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG27C  ENDS

SEG28C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG28C  ENDS

SEG29C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG29C  ENDS

SEG30C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG30C  ENDS

SEG31C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG31C  ENDS

SEG32C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG32C  ENDS

SEG33C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG33C  ENDS

SEG34C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG34C  ENDS

SEG35C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG35C  ENDS

SEG36C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG36C  ENDS

SEG37C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG37C  ENDS

SEG38C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG38C  ENDS

SEG39C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG39C  ENDS

; SEG40C is BORN RETIRED in this link - the ten UNLOCK ord-40 cells own
; the physical (= 15,716). Its stanza lives in UNLOCK.DEF (the merge
; anchor). SEG41C is RETIRED likewise - the four UNLOCK ord-41 cells own
; the physical (= 3,128; ticket 002-task-unlock41).

        END
