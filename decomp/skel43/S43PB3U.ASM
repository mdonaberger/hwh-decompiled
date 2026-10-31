; S43PB3U.ASM - skel43 UNL link cushions SEG29C..SEG35C (7
; placeholders; the SEG27A/SEG27B scaffold law). Batch-2 re-split
; (ticket 005-r2 / readout 007, doc p2-mass2-2026-10-23): the real
; SEG07C/SEG27C/SEG38C cell groups now slot at their DEF ordinals by first
; appearance, so the pad chain reads PA2 -> SEG07C -> SEG15C -> PB2 -> SEG27C -> PB3 -> SEG38C -> PB4. 
; W-3 shrink (ticket 002-exe-w3, run 20261024-0401): the SEG28C stanza
; retired - the real SEG28C chain (U0000617/U0617B4D/U0B4DFAB) slots
; BEFORE this pad by first appearance.
; W-4 shrink (ticket 002-exe-w4, run 20261024-0705): the SEG36C+SEG37C
; stanzas retired - the real SEG36C/SEG37C chains (U0000457..UED511C8 +
; U00005E2..UCD91FCC) slot AFTER this pad by first appearance.
; Host-side only.
        .286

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

        END
