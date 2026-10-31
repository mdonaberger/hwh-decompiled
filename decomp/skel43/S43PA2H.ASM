; S43PA2H.ASM - skel43 HH16 link cushions SEG02C..SEG06C (5
; placeholders; the SEG27A/SEG27B scaffold law). Batch-2 re-split
; (ticket 005-r2 / readout 007, doc p2-mass2-2026-10-23): the real
; SEG07C/SEG27C/SEG38C cell groups now slot at their DEF ordinals by first
; appearance, so the pad chain reads PA2 -> SEG07C -> PA3 -> SEG15C -> PB2 -> SEG27C -> PB3 -> SEG38C -> PB4. The old S43PADHA/S43PADUA files are retired records.
; Host-side only.
        .286

SEG02C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG02C  ENDS

SEG03C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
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

        END
