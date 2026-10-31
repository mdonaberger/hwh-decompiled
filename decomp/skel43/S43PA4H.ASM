; S43PA4H.ASM - skel43 HH16 link cushions SEG10C..SEG14C (5 placeholders;
; the SEG27A/SEG27B scaffold law). ord-9 re-split (ticket 003-task-wire9-exe,
; doc p2-mass3-2026-10-23): the real SEG09C cell group slots at DEF ordinal
; 9 by first appearance, so the former S43PA3H run SEG08C..SEG14C split into
; PA3 (SEG08C, ahead of the ord-9 cells) + this pad (SEG10C..SEG14C, behind
; them). Pad chain: PA2 -> SEG07C -> PA3 -> SEG09C -> PA4 -> SEG15C -> PB2
; -> SEG27C -> PB3 -> SEG38C -> PB4. Host-side only.
        .286

SEG10C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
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
