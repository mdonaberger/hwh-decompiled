; S43PA3H.ASM - skel43 HH16 link cushion SEG08C (1 placeholder; the
; SEG27A/SEG27B scaffold law). Batch-2 re-split (ticket 005-r2 / readout
; 007, doc p2-mass2-2026-10-23): the real SEG07C/SEG27C/SEG38C cell groups
; slot at their DEF ordinals by first appearance. ord-9 re-split (ticket
; 003-task-wire9-exe, doc p2-mass3-2026-10-23): the real SEG09C group
; slots at DEF ordinal 9 - this pad now holds SEG08C ONLY; SEG10C..SEG14C
; moved to S43PA4H (behind the ord-9 cells). Pad chain: PA2 -> SEG07C ->
; PA3 -> SEG09C -> PA4 -> SEG15C -> PB2 -> SEG27C -> PB3 -> SEG38C -> PB4.
; Host-side only.
        .286

SEG08C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG08C  ENDS

        END
